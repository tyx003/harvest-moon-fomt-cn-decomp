@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08070000 - 0x08080000
@  file offset: 0x070000 - 0x080000
@  functions : 120
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_08070634  @ ROM 0x070634  (42 bytes, 19 ins)  [Stan: func_080709D8 @ 080709D8]
@   refs: 0x080E6F1C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08070634
	.type func_08070634, %function
func_08070634:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08070650
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08070650:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6F1C
	.size func_08070634, .-func_08070634

@ ------------------------------------------------------------
@ func_08070664  @ ROM 0x070664  (360 bytes, 161 ins)  [Stan: func_08070A08 @ 08070A08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08070664
	.type func_08070664, %function
func_08070664:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	mov	sl, r0
	str	r0, [sp, #0x14]
	ldr	r6, [r1, #4]
	adds	r0, r6, #0
	bl	func_08008920
	add	r2, sp, #4
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	ldr	r3, [pc, #0x28]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	ldr	r3, [pc, #0x24]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	ldr	r3, [pc, #0x20]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r6, #0
	bl	func_0806E8F0
	adds	r0, r6, #0
	bl	func_0806E6D4
	add	r0, sp, #0xc
	mov	sb, r0
	b	.L08070776
	.word	0xDC400000
	.word	0xD8400000
	.word	0xD4400000
	.byte	0x00
	.byte	0x00
.L080706C0:
	adds	r0, r6, #0
	bl	func_080088CC
	adds	r3, r0, #0
	str	r3, [sp, #8]
	movs	r2, #0
	movs	r7, #0
	movs	r4, #0
	lsls	r1, r3, #0x18
	lsls	r0, r3, #0x19
	lsrs	r1, r1, #0x1f
	lsrs	r0, r0, #0x1f
	cmp	r1, r0
	beq	.L080706E6
	lsls	r1, r3, #0x1a
	lsls	r0, r3, #0x1b
	lsrs	r4, r1, #0x1f
	lsrs	r0, r0, #0x1f
	eors	r4, r0
.L080706E6:
	movs	r5, #0x80
	lsls	r5, r5, #3
	cmp	r4, #0
	beq	.L080706F2
	movs	r5, #0xb5
	lsls	r5, r5, #2
.L080706F2:
	add	r1, sp, #8
	ldrb	r3, [r1, #1]
	movs	r0, #1
	ands	r0, r3
	mov	r8, r1
	cmp	r0, #0
	beq	.L08070702
	lsls	r5, r5, #1
.L08070702:
	movs	r0, #2
	ands	r0, r3
	cmp	r0, #0
	beq	.L08070710
	lsrs	r0, r5, #0x1f
	adds	r0, r5, r0
	asrs	r5, r0, #1
.L08070710:
	ldrb	r1, [r1]
	movs	r0, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807071C
	adds	r7, r5, #0
.L0807071C:
	movs	r0, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L08070726
	subs	r7, r7, r5
.L08070726:
	movs	r0, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L08070730
	rsbs	r2, r5, #0
.L08070730:
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807073A
	adds	r2, r2, r5
.L0807073A:
	adds	r0, r6, #0
	adds	r1, r2, #0
	adds	r2, r7, #0
	bl	func_0806EC1C
	adds	r0, r6, #0
	adds	r0, #0xd0
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0807075E
.L08070750:
	adds	r0, r4, #0
	adds	r0, #8
	bl	func_0805E634
	adds	r4, #0x1c
	cmp	r4, r5
	bne	.L08070750
.L0807075E:
	mov	r3, r8
	ldrb	r1, [r3]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L08070770
	adds	r0, r6, #0
	bl	func_0806FD9C
.L08070770:
	adds	r0, r6, #0
	bl	func_080087D0
.L08070776:
	adds	r0, r6, #0
	bl	func_080088C0
	adds	r0, r6, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L080706C0
	adds	r0, r6, #0
	bl	func_0806E750
	ldr	r0, [r6, #0xc]
	movs	r2, #0
	str	r2, [r6, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #0xc]
	mov	r3, sb
	str	r0, [r3, #4]
	ldr	r1, [sp, #0xc]
	str	r2, [r1]
	ldr	r1, [sp, #0x14]
	str	r0, [r1]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080707BA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080707BA:
	mov	r0, sl
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08070664, .-func_08070664

@ ------------------------------------------------------------
@ func_080707CC  @ ROM 0x0707CC  (176 bytes, 86 ins)  [Stan: func_08070B70 @ 08070B70]
@   refs: 0x080E6F6C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080707CC
	.type func_080707CC, %function
func_080707CC:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r1, #0
	bl	func_08075AD8
	ldr	r0, [pc, #0xa0]
	str	r0, [r5, #4]
	movs	r1, #0x90
	lsls	r1, r1, #1
	adds	r0, r5, r1
	str	r4, [r0]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r3, r5, r0
	movs	r0, #0
	str	r0, [r3]
	mov	r1, sp
	str	r0, [sp]
	strh	r0, [r1, #4]
	str	r0, [sp]
	movs	r1, #0x94
	lsls	r1, r1, #1
	adds	r2, r5, r1
	cmp	r2, #0
	beq	.L0807080A
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0807080A:
	ldr	r0, [r3]
	adds	r1, r0, #1
	str	r1, [r3]
	movs	r0, #1
	str	r0, [sp]
	adds	r2, r3, #0
	cmp	r1, #9
	bhi	.L08070832
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r2, r2, r0
	cmp	r2, #0
	beq	.L0807082C
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0807082C:
	ldr	r0, [r3]
	adds	r0, #1
	str	r0, [r3]
.L08070832:
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r2, r5, r0
	ldr	r0, [r2]
	cmp	r0, #9
	bhi	.L0807085A
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	cmp	r3, #0
	beq	.L08070854
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L08070854:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0807085A:
	movs	r0, #0xbc
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #0
	str	r0, [r1]
	movs	r1, #0x94
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r1, [r0]
	adds	r0, r5, #0
	bl	func_080750F8
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E6F6C
	.size func_080707CC, .-func_080707CC

@ ------------------------------------------------------------
@ func_08070880  @ ROM 0x070880  (88 bytes, 43 ins)  [Stan: func_08070C24 @ 08070C24]
@   refs: 0x080E6F5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08070880
	.type func_08070880, %function
func_08070880:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [sp, #0x14]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_0807685C
	ldr	r0, [pc, #0x44]
	adds	r1, r4, r0
	ldr	r0, [pc, #0x44]
	str	r0, [r1]
	movs	r0, #0xb7
	lsls	r0, r0, #3
	adds	r1, r4, r0
	movs	r3, #0x77
	ldr	r0, [pc, #0x3c]
	adds	r6, r0, #0
	movs	r2, #0
	movs	r5, #1
	rsbs	r5, r5, #0
.L080708AA:
	ldrh	r0, [r1]
	orrs	r0, r6
	strh	r0, [r1]
	strb	r2, [r1, #4]
	str	r2, [r1, #0x24]
	adds	r0, r1, #0
	adds	r0, #0x28
	strb	r2, [r0]
	adds	r1, #0x2c
	subs	r3, #1
	cmp	r3, r5
	bne	.L080708AA
	movs	r0, #7
	movs	r1, #1
	rsbs	r1, r1, #0
.L080708C8:
	subs	r0, #1
	cmp	r0, r1
	bne	.L080708C8
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x000005B4
	.word	0x080E6F5C
	.word	0x0000FFFF
	.size func_08070880, .-func_08070880

@ ------------------------------------------------------------
@ func_080708E4  @ ROM 0x0708E4  (18 bytes, 8 ins)  [Stan: func_08070C88 @ 08070C88]
@   refs: 0x080E6F5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080708E4
	.type func_080708E4, %function
func_080708E4:
	push	{lr}
	ldr	r2, [pc, #0x10]
	adds	r3, r0, r2
	ldr	r2, [pc, #0x10]
	str	r2, [r3]
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.word	0x000005B4
	.word	0x080E6F5C
	.size func_080708E4, .-func_080708E4

@ ------------------------------------------------------------
@ func_08070900  @ ROM 0x070900  (318 bytes, 150 ins)  [Stan: func_08070CA4 @ 08070CA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08070900
	.type func_08070900, %function
func_08070900:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	movs	r0, #0
	mov	r8, r0
	movs	r1, #0xb7
	lsls	r1, r1, #3
	adds	r2, r6, r1
	movs	r3, #0
	ldrsh	r0, [r2, r3]
	cmp	r0, #0
	bge	.L08070922
	b	.L08070A26
.L08070922:
	adds	r0, #0x30
	subs	r1, #0x28
	adds	r4, r6, r1
	movs	r3, #0
	ldrsh	r1, [r4, r3]
	cmp	r0, r1
	bge	.L08070954
	movs	r7, #0xbc
	lsls	r7, r7, #3
	adds	r3, r6, r7
	movs	r5, #0
.L08070938:
	strb	r5, [r3]
	adds	r2, #0x2c
	adds	r3, #0x2c
	movs	r0, #1
	add	r8, r0
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	cmp	r0, #0
	blt	.L08070A26
	adds	r0, #0x30
	movs	r7, #0
	ldrsh	r1, [r4, r7]
	cmp	r0, r1
	blt	.L08070938
.L08070954:
	movs	r0, #0x2c
	mov	r1, r8
	muls	r1, r0, r1
	adds	r0, r1, #0
	adds	r0, r6, r0
	movs	r1, #0xb7
	lsls	r1, r1, #3
	adds	r0, r0, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	cmp	r0, #0
	blt	.L08070A26
	add	r3, sp, #4
	mov	sl, r3
	add	r7, sp, #8
	mov	sb, r7
.L08070974:
	movs	r0, #0x2c
	mov	r2, r8
	muls	r2, r0, r2
	adds	r5, r6, r2
	adds	r0, r5, r1
	movs	r3, #0
	ldrsh	r1, [r0, r3]
	movs	r7, #0xb2
	lsls	r7, r7, #3
	adds	r0, r6, r7
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	adds	r0, #0xa0
	cmp	r1, r0
	bgt	.L08070A00
	movs	r0, #0xbc
	lsls	r0, r0, #3
	adds	r7, r5, r0
	ldrb	r0, [r7]
	cmp	r0, #0
	bne	.L08070A0A
	ldr	r1, [pc, #0x54]
	adds	r0, r6, r1
	adds	r0, r0, r2
	ldr	r0, [r0]
	lsls	r4, r0, #2
	adds	r4, r4, r0
	lsls	r4, r4, #6
	adds	r4, r4, r0
	lsls	r4, r4, #2
	adds	r1, r4, r6
	ldr	r2, [pc, #0x44]
	adds	r1, r1, r2
	movs	r0, #0x14
	mov	r3, sl
	strh	r0, [r3]
	movs	r2, #2
	strh	r2, [r3, #2]
	ldr	r0, [sp, #4]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r3, [pc, #0x30]
	adds	r1, r5, r3
	adds	r4, r4, r6
	ldr	r0, [pc, #0x24]
	adds	r4, r4, r0
	movs	r3, #0x14
	mov	r2, sb
	strh	r3, [r2]
	movs	r0, #2
	strh	r0, [r2, #2]
	ldr	r0, [sp, #8]
	adds	r4, #4
	str	r1, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	movs	r0, #1
	strb	r0, [r7]
	b	.L08070A0A
	.word	0x000005DC
	.word	0x00001A58
	.word	0x000005BC
.L08070A00:
	movs	r2, #0xbc
	lsls	r2, r2, #3
	adds	r1, r5, r2
	movs	r0, #0
	strb	r0, [r1]
.L08070A0A:
	movs	r3, #1
	add	r8, r3
	movs	r0, #0x2c
	mov	r7, r8
	muls	r7, r0, r7
	adds	r0, r7, #0
	adds	r0, r6, r0
	movs	r1, #0xb7
	lsls	r1, r1, #3
	adds	r0, r0, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	cmp	r0, #0
	bge	.L08070974
.L08070A26:
	adds	r0, r6, #0
	bl	func_08076AE0
	movs	r0, #1
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08070900, .-func_08070900

@ ------------------------------------------------------------
@ func_08070A40  @ ROM 0x070A40  (1472 bytes, 681 ins)  [Stan: func_08070DE4 @ 08070DE4]
@   refs: 0x080E4E68, 0x080E6F4C, 0x080FB764, 0x080FB76C, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08070A40
	.type func_08070A40, %function
func_08070A40:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x11c
	str	r0, [sp, #0xd0]
	movs	r3, #0xd0
	lsls	r3, r3, #1
	ldr	r0, [pc, #0x70]
	str	r0, [sp]
	ldr	r0, [sp, #0xd0]
	bl	func_08070880
	ldr	r0, [sp, #0xd0]
	ldr	r2, [pc, #0x68]
	adds	r1, r0, r2
	ldr	r0, [pc, #0x68]
	str	r0, [r1]
	ldr	r2, [pc, #0x68]
	add	r0, sp, #0xa4
	movs	r1, #2
	strh	r1, [r0]
	strh	r1, [r0, #2]
	ldr	r0, [r0]
	ldr	r3, [sp, #0xd0]
	ldr	r5, [pc, #0x5c]
	adds	r4, r3, r5
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r6, [sp, #0xd0]
	ldr	r0, [r6]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	adds	r1, r4, #0
	ldr	r2, [pc, #0x44]
	movs	r3, #0x80
	bl	func_08008F14
	add	r7, sp, #8
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08070ADC
	cmp	r1, #0
	beq	.L08070AB6
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070AB6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	add	r5, sp, #0x18
	mov	sl, r5
	b	.L08070BA8
	.word	0xB7640000
	.word	0x05B4080F
	.word	0x6F4C0000
	.word	0xB76C080E
	.word	0x427C080F
	.word	0x07000000
	.byte	0x00
	.byte	0x06
.L08070ADC:
	str	r1, [sp, #0x110]
	movs	r0, #1
	add	r1, sp, #0xac
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x110]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08070AF8
	adds	r0, r1, #0
.L08070AF8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08070B16
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08070B1A
	mov	r0, r8
	bl	func_080D3378
	b	.L08070B1A
.L08070B16:
	movs	r0, #0
	mov	r8, r0
.L08070B1A:
	adds	r5, r0, #0
	str	r5, [sp, #0x114]
	ldr	r2, [r6]
	adds	r3, r5, #0
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [sp, #0x110]
	cmp	r2, r1
	beq	.L08070B46
.L08070B2C:
	cmp	r3, #0
	beq	.L08070B3C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070B3C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x110]
	cmp	r2, r0
	bne	.L08070B2C
.L08070B46:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xac]
	cmp	r1, #1
	bne	.L08070B62
	cmp	r5, #0
	beq	.L08070B5E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070B5E:
	adds	r5, #0x10
	b	.L08070B84
.L08070B62:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08070B82
.L08070B6A:
	cmp	r2, #0
	beq	.L08070B7A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070B7A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08070B6A
.L08070B82:
	adds	r5, r2, #0
.L08070B84:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08070B94
.L08070B8E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08070B8E
.L08070B94:
	cmp	r0, #0
	beq	.L08070B9C
	bl	func_080CFAE4
.L08070B9C:
	ldr	r0, [sp, #0x114]
	add	r0, r8
	ldr	r7, [sp, #0x114]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08070BA8:
	ldr	r1, [pc, #0xe0]
	mov	r0, sl
	bl	func_0805E410
	ldr	r0, [sp, #0xd0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #0xd4]
	movs	r1, #4
	str	r1, [sp, #0xd8]
	movs	r2, #0
	str	r2, [sp, #0xdc]
	movs	r3, #0
	str	r3, [sp, #0xe0]
.L08070BC2:
	ldr	r4, [sp, #0xe0]
	str	r4, [sp, #0xe4]
	ldr	r5, [sp, #0xd0]
	ldr	r6, [pc, #0xc4]
	adds	r0, r5, r6
	ldr	r0, [r0]
	adds	r0, #0x54
	adds	r1, r4, #0
	bl	func_0800B104
	lsls	r0, r0, #0x18
	ldr	r7, [sp, #0xe0]
	adds	r7, #1
	str	r7, [sp, #0x100]
	cmp	r0, #0
	bne	.L08070BE4
	b	.L08070FD2
.L08070BE4:
	add	r0, sp, #8
	ldr	r1, [sp, #0xd8]
	lsls	r6, r1, #3
	strh	r6, [r0]
	movs	r0, #8
	str	r0, [sp, #0xc]
	add	r4, sp, #0xb0
	adds	r0, r4, #0
	ldr	r1, [sp, #0xe0]
	bl	func_0800E0D8
	adds	r0, r4, #0
	bl	func_0800E1F4
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	add	r5, sp, #0x48
	ldr	r4, [sp, #0x18]
	add	r0, sp, #0xb4
	ldr	r3, [r4, #0xc]
	add	r1, sp, #0x18
	bl	func_080D30D0
	add	r0, sp, #0xb4
	ldr	r0, [r0]
	ldrh	r2, [r0]
	adds	r0, r5, #0
	ldr	r3, [r4, #0x10]
	add	r1, sp, #0x18
	bl	func_080D30D0
	ldr	r0, [sp, #0x50]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x58]
	str	r0, [sp, #0x14]
	ldr	r2, [sp, #0xd0]
	ldr	r3, [pc, #0x64]
	adds	r7, r2, r3
	mov	r4, sp
	adds	r4, #8
	str	r4, [sp, #0xe8]
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	str	r6, [sp, #0x108]
	cmp	r1, r0
	beq	.L08070C98
	cmp	r1, #0
	beq	.L08070C52
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070C52:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	mov	r3, sp
	adds	r3, #0x68
	str	r3, [sp, #0xec]
	add	r4, sp, #0x6c
	mov	sl, r4
	mov	r5, sp
	adds	r5, #0x90
	str	r5, [sp, #0xf0]
	mov	r6, sp
	adds	r6, #0xc4
	str	r6, [sp, #0xf4]
	add	r7, sp, #0x94
	mov	sb, r7
	ldr	r0, [sp, #0xd8]
	lsls	r0, r0, #6
	str	r0, [sp, #0x10c]
	ldr	r1, [sp, #0xd8]
	adds	r1, #2
	str	r1, [sp, #0xf8]
	ldr	r2, [sp, #0xd8]
	adds	r2, #4
	str	r2, [sp, #0x104]
	ldr	r3, [sp, #0xdc]
	adds	r3, #1
	str	r3, [sp, #0xfc]
	b	.L08070D9E
	.word	0x083ED9FC
	.word	0x0000058C
	.word	0x00000594
.L08070C98:
	str	r1, [sp, #0x118]
	movs	r0, #1
	add	r1, sp, #0xc0
	str	r0, [r1]
	ldr	r3, [r7]
	ldr	r4, [sp, #0x118]
	subs	r0, r4, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xbc
	str	r4, [r0]
	ldr	r2, [r1]
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08070CB6
	add	r0, sp, #0xc0
.L08070CB6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08070CD6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08070CD2
	mov	r0, r8
	bl	func_080D3378
.L08070CD2:
	ldr	r1, [r7]
	b	.L08070CDA
.L08070CD6:
	movs	r0, #0
	mov	r8, r0
.L08070CDA:
	adds	r5, r0, #0
	str	r5, [sp, #0x114]
	adds	r3, r1, #0
	adds	r2, r5, #0
	mov	r5, sp
	adds	r5, #0x68
	str	r5, [sp, #0xec]
	add	r6, sp, #0x6c
	mov	sl, r6
	mov	r0, sp
	adds	r0, #0x90
	str	r0, [sp, #0xf0]
	mov	r1, sp
	adds	r1, #0xc4
	str	r1, [sp, #0xf4]
	add	r4, sp, #0x94
	mov	sb, r4
	ldr	r5, [sp, #0xd8]
	lsls	r5, r5, #6
	str	r5, [sp, #0x10c]
	ldr	r6, [sp, #0xd8]
	adds	r6, #2
	str	r6, [sp, #0xf8]
	ldr	r0, [sp, #0xd8]
	adds	r0, #4
	str	r0, [sp, #0x104]
	ldr	r1, [sp, #0xdc]
	adds	r1, #1
	str	r1, [sp, #0xfc]
	ldr	r4, [sp, #0xe0]
	adds	r4, #1
	str	r4, [sp, #0x100]
	ldr	r5, [sp, #0x118]
	cmp	r3, r5
	beq	.L08070D3A
.L08070D20:
	cmp	r2, #0
	beq	.L08070D30
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070D30:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r6, [sp, #0x118]
	cmp	r3, r6
	bne	.L08070D20
.L08070D3A:
	adds	r5, r2, #0
	ldr	r1, [sp, #0xc0]
	cmp	r1, #1
	bne	.L08070D56
	cmp	r5, #0
	beq	.L08070D52
	adds	r0, r5, #0
	ldr	r1, [sp, #0xe8]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070D52:
	adds	r5, #0x10
	b	.L08070D78
.L08070D56:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08070D76
.L08070D5E:
	cmp	r2, #0
	beq	.L08070D6E
	adds	r0, r2, #0
	ldr	r1, [sp, #0xe8]
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070D6E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08070D5E
.L08070D76:
	adds	r5, r2, #0
.L08070D78:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08070D88
.L08070D82:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08070D82
.L08070D88:
	cmp	r1, #0
	beq	.L08070D92
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08070D92:
	ldr	r0, [sp, #0x114]
	add	r0, r8
	ldr	r6, [sp, #0x114]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08070D9E:
	ldr	r0, [sp, #0xec]
	ldr	r1, [pc, #0xf0]
	strh	r1, [r0]
	movs	r6, #0
	mov	r7, sl
	strb	r6, [r7]
	str	r6, [r0, #0x24]
	ldr	r1, [sp, #0xf0]
	strb	r6, [r1]
	movs	r7, #0
	add	r1, sp, #0x108
	ldrh	r1, [r1]
	strh	r1, [r0]
	ldr	r0, [sp, #0xf4]
	ldr	r1, [sp, #0xe4]
	bl	func_0800E0D8
	ldr	r0, [sp, #0xf4]
	bl	func_0800E1A0
	adds	r5, r0, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1c
	bls	.L08070DD4
	movs	r4, #0x1c
.L08070DD4:
	mov	r0, sl
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r2, sl
	adds	r0, r2, r4
	strb	r7, [r0]
	movs	r5, #7
	ldr	r3, [sp, #0xdc]
	ands	r5, r3
	ldr	r4, [sp, #0xec]
	str	r5, [r4, #0x24]
	movs	r0, #0x2c
	adds	r4, r3, #0
	muls	r4, r0, r4
	ldr	r7, [sp, #0xd0]
	adds	r4, r4, r7
	movs	r0, #0xb7
	lsls	r0, r0, #3
	adds	r4, r4, r0
	ldr	r1, [sp, #0xec]
	ldrh	r0, [r1]
	strh	r0, [r4]
	adds	r0, r4, #4
	mov	r1, sl
	bl	func_080D32E0
	ldr	r2, [sp, #0xec]
	ldr	r0, [r2, #0x24]
	str	r0, [r4, #0x24]
	ldr	r3, [sp, #0xf0]
	ldrb	r0, [r3]
	adds	r4, #0x28
	strb	r0, [r4]
	add	r4, sp, #0x108
	ldrh	r7, [r4]
	mov	r4, sb
	strh	r7, [r4]
	lsls	r4, r5, #2
	adds	r4, r4, r5
	lsls	r0, r4, #6
	adds	r0, r0, r5
	lsls	r0, r0, #2
	ldr	r5, [sp, #0xd0]
	adds	r0, r0, r5
	ldr	r7, [pc, #0x64]
	adds	r0, r0, r7
	mov	r1, sb
	str	r0, [r1, #4]
	lsls	r4, r4, #3
	movs	r2, #0xc0
	lsls	r2, r2, #1
	adds	r4, r4, r2
	ldr	r3, [sp, #0xd4]
	ldr	r0, [r3, #0x18]
	ldr	r5, [sp, #0x10c]
	adds	r0, r0, r5
	adds	r0, #8
	str	r6, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0x14
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r7, #0xc0
	lsls	r7, r7, #0x13
	adds	r4, r4, r7
	mov	r0, sb
	str	r4, [r0, #8]
	movs	r0, #0xa0
	lsls	r0, r0, #3
	mov	r1, sb
	str	r0, [r1, #0xc]
	ldr	r2, [sp, #0xd0]
	ldr	r3, [pc, #0x28]
	adds	r6, r2, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08070EA0
	cmp	r1, #0
	beq	.L08070E8C
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070E8C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08070F72
	.word	0x0000FFFF
	.word	0x00001A5C
	.word	0x000005A4
.L08070EA0:
	str	r1, [sp, #0x110]
	movs	r0, #1
	add	r1, sp, #0xcc
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r2, [sp, #0x110]
	subs	r0, r2, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xc8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08070EC0
	mov	r0, sl
.L08070EC0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08070EE0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08070EDC
	mov	r0, r8
	bl	func_080D3378
.L08070EDC:
	ldr	r1, [r6]
	b	.L08070EE4
.L08070EE0:
	movs	r0, #0
	mov	r8, r0
.L08070EE4:
	adds	r5, r0, #0
	str	r5, [sp, #0x114]
	adds	r3, r1, #0
	adds	r2, r5, #0
	ldr	r4, [sp, #0x110]
	cmp	r3, r4
	beq	.L08070F0C
.L08070EF2:
	cmp	r2, #0
	beq	.L08070F02
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070F02:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r5, [sp, #0x110]
	cmp	r3, r5
	bne	.L08070EF2
.L08070F0C:
	adds	r5, r2, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08070F2A
	cmp	r5, #0
	beq	.L08070F26
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070F26:
	adds	r5, #0x10
	b	.L08070F4C
.L08070F2A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08070F4A
.L08070F32:
	cmp	r2, #0
	beq	.L08070F42
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08070F42:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08070F32
.L08070F4A:
	adds	r5, r2, #0
.L08070F4C:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08070F5C
.L08070F56:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08070F56
.L08070F5C:
	cmp	r1, #0
	beq	.L08070F66
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08070F66:
	ldr	r0, [sp, #0x114]
	add	r0, r8
	ldr	r7, [sp, #0x114]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08070F72:
	movs	r5, #0
	ldr	r0, [sp, #0xd0]
	ldr	r1, [pc, #0x88]
	adds	r4, r0, r1
	ldr	r0, [r4]
	adds	r0, #0x54
	ldr	r1, [sp, #0xe4]
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08070F96
	ldr	r0, [r4]
	adds	r0, #0x54
	ldr	r1, [sp, #0xe4]
	bl	func_0800B120
	adds	r5, r0, #0
.L08070F96:
	ldr	r2, [sp, #0xd4]
	ldr	r1, [r2, #0x18]
	ldr	r3, [sp, #0xf8]
	lsls	r4, r3, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	movs	r6, #0x20
	str	r6, [sp]
	adds	r0, r5, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r7, [sp, #0xd4]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	str	r6, [sp, #4]
	movs	r1, #0x38
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0x104]
	str	r0, [sp, #0xd8]
	ldr	r1, [sp, #0xfc]
	str	r1, [sp, #0xdc]
.L08070FD2:
	ldr	r2, [sp, #0x100]
	str	r2, [sp, #0xe0]
	cmp	r2, #0x66
	bgt	.L08070FDC
	b	.L08070BC2
.L08070FDC:
	ldr	r3, [sp, #0xd0]
	ldr	r0, [r3, #4]
	ldr	r4, [sp, #0xd8]
	lsls	r1, r4, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [pc, #0x18]
	str	r0, [sp, #0x18]
	ldr	r0, [sp, #0xd0]
	add	sp, #0x11c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000058C
	.word	0x080E4E68
	.size func_08070A40, .-func_08070A40

@ ------------------------------------------------------------
@ func_08071008  @ ROM 0x071008  (12 bytes, 5 ins)  [Stan: func_080713AC @ 080713AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08071008
	.type func_08071008, %function
func_08071008:
	push	{lr}
	bl	func_08070900
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_08071008, .-func_08071008

@ ------------------------------------------------------------
@ func_08071014  @ ROM 0x071014  (3856 bytes, 1770 ins)  [Stan: func_080713B8 @ 080713B8]
@   refs: 0x080E4E68, 0x080E6F3C, 0x080FB76C, 0x080FB770, 0x080FB778, 0x080FB780, 0x080FB78C, 0x080FB794 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08071014
	.type func_08071014, %function
func_08071014:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x184
	str	r0, [sp, #0x100]
	ldr	r3, [pc, #0xc4]
	ldr	r0, [pc, #0xc4]
	str	r0, [sp]
	ldr	r0, [sp, #0x100]
	bl	func_08070880
	ldr	r0, [sp, #0x100]
	ldr	r2, [pc, #0xbc]
	adds	r1, r0, r2
	ldr	r0, [pc, #0xbc]
	str	r0, [r1]
	ldr	r3, [pc, #0xbc]
	add	r0, sp, #0x94
	movs	r1, #4
	movs	r2, #2
	strh	r1, [r0]
	strh	r2, [r0, #2]
	ldr	r0, [r0]
	ldr	r5, [sp, #0x100]
	ldr	r6, [pc, #0xb0]
	adds	r4, r5, r6
	str	r3, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	adds	r1, r4, #0
	ldr	r2, [pc, #0x94]
	bl	func_08008F14
	add	r7, sp, #8
	mov	sb, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08071118
	cmp	r1, #0
	beq	.L0807108A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807108A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r5, sp
	adds	r5, #0xa0
	str	r5, [sp, #0x128]
	ldr	r6, [sp, #0x100]
	movs	r7, #0x87
	lsls	r7, r7, #7
	adds	r6, r6, r7
	mov	sl, r6
	mov	r0, sp
	adds	r0, #0xac
	str	r0, [sp, #0x12c]
	ldr	r2, [pc, #0x5c]
	ldr	r1, [sp, #0x100]
	adds	r2, r1, r2
	str	r2, [sp, #0x168]
	mov	r3, sp
	adds	r3, #0xb8
	str	r3, [sp, #0x134]
	ldr	r4, [pc, #0x50]
	adds	r4, r1, r4
	str	r4, [sp, #0x170]
	adds	r5, #0x24
	str	r5, [sp, #0x138]
	ldr	r6, [pc, #0x4c]
	adds	r6, r1, r6
	str	r6, [sp, #0x130]
	mov	r7, sp
	adds	r7, #0xd0
	str	r7, [sp, #0x13c]
	ldr	r0, [pc, #0x44]
	adds	r0, r1, r0
	str	r0, [sp, #0x144]
	mov	r1, sp
	adds	r1, #0xdc
	str	r1, [sp, #0x140]
	ldr	r3, [pc, #0x3c]
	ldr	r2, [sp, #0x100]
	adds	r3, r2, r3
	str	r3, [sp, #0x164]
	mov	r4, sp
	adds	r4, #0x18
	str	r4, [sp, #0x16c]
	b	.L08071242
	.word	0x01A10000
	.word	0xB7700000
	.word	0x05B4080F
	.word	0x6F3C0000
	.word	0xB778080E
	.word	0x427C080F
	.word	0x07000000
	.word	0x46040600
	.word	0x47080000
	.word	0x478C0000
	.word	0x48100000
	.word	0x49140000
	.byte	0x00
	.byte	0x00
.L08071118:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x174]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08071134
	adds	r0, r1, #0
.L08071134:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08071152
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08071156
	mov	r0, r8
	bl	func_080D3378
	b	.L08071156
.L08071152:
	movs	r0, #0
	mov	r8, r0
.L08071156:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r7, sp
	adds	r7, #0xa0
	str	r7, [sp, #0x128]
	ldr	r0, [sp, #0x100]
	movs	r1, #0x87
	lsls	r1, r1, #7
	adds	r0, r0, r1
	mov	sl, r0
	mov	r4, sp
	adds	r4, #0xac
	str	r4, [sp, #0x12c]
	ldr	r7, [pc, #0x70]
	ldr	r5, [sp, #0x100]
	adds	r7, r5, r7
	str	r7, [sp, #0x168]
	mov	r0, sp
	adds	r0, #0xb8
	str	r0, [sp, #0x134]
	ldr	r1, [pc, #0x68]
	adds	r1, r5, r1
	str	r1, [sp, #0x170]
	adds	r4, #0x18
	str	r4, [sp, #0x138]
	ldr	r7, [pc, #0x60]
	adds	r7, r5, r7
	str	r7, [sp, #0x130]
	adds	r0, #0x18
	str	r0, [sp, #0x13c]
	ldr	r1, [pc, #0x5c]
	adds	r1, r5, r1
	str	r1, [sp, #0x144]
	adds	r4, #0x18
	str	r4, [sp, #0x140]
	ldr	r7, [pc, #0x54]
	adds	r7, r5, r7
	str	r7, [sp, #0x164]
	subs	r0, #0xb8
	str	r0, [sp, #0x16c]
	ldr	r1, [sp, #0x174]
	cmp	r2, r1
	beq	.L080711CA
.L080711B0:
	cmp	r3, #0
	beq	.L080711C0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080711C0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x174]
	cmp	r2, r0
	bne	.L080711B0
.L080711CA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L080711FC
	cmp	r5, #0
	beq	.L080711E2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080711E2:
	adds	r5, #0x10
	b	.L0807121E
	.word	0x46040000
	.word	0x47080000
	.word	0x478C0000
	.word	0x48100000
	.word	0x49140000
	.byte	0x00
	.byte	0x00
.L080711FC:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807121C
.L08071204:
	cmp	r2, #0
	beq	.L08071214
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071214:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08071204
.L0807121C:
	adds	r5, r2, #0
.L0807121E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807122E
.L08071228:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08071228
.L0807122E:
	cmp	r0, #0
	beq	.L08071236
	bl	func_080CFAE4
.L08071236:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08071242:
	ldr	r3, [pc, #0x58]
	movs	r1, #0xa
	movs	r2, #2
	add	r0, sp, #0xa0
	strh	r1, [r0]
	ldr	r1, [sp, #0x128]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r2, [sp, #0x100]
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0xa0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #8
	mov	r1, sl
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080712A4
	cmp	r1, #0
	beq	.L08071292
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071292:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08071370
	.word	0xB7800000
	.word	0x0800080F
	.byte	0x00
	.byte	0x06
.L080712A4:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xa8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x174]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa4
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080712C2
	mov	r0, sl
.L080712C2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080712E0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080712E4
	mov	r0, r8
	bl	func_080D3378
	b	.L080712E4
.L080712E0:
	movs	r0, #0
	mov	r8, r0
.L080712E4:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x174]
	cmp	r2, r4
	beq	.L0807130C
.L080712F2:
	cmp	r3, #0
	beq	.L08071302
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071302:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x174]
	cmp	r2, r5
	bne	.L080712F2
.L0807130C:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L0807132A
	cmp	r5, #0
	beq	.L08071326
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071326:
	adds	r5, #0x10
	b	.L0807134C
.L0807132A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807134A
.L08071332:
	cmp	r2, #0
	beq	.L08071342
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071342:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08071332
.L0807134A:
	adds	r5, r2, #0
.L0807134C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807135C
.L08071356:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08071356
.L0807135C:
	cmp	r0, #0
	beq	.L08071364
	bl	func_080CFAE4
.L08071364:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08071370:
	ldr	r3, [pc, #0x54]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0xac
	strh	r1, [r0]
	ldr	r1, [sp, #0x12c]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x168]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r2, [sp, #0x100]
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x168]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080713D0
	cmp	r1, #0
	beq	.L080713C0
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080713C0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807149C
	.word	0x080FB78C
	.word	0x06000A80
.L080713D0:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xb4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x174]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080713EE
	mov	r0, sl
.L080713EE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807140C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08071410
	mov	r0, r8
	bl	func_080D3378
	b	.L08071410
.L0807140C:
	movs	r0, #0
	mov	r8, r0
.L08071410:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x174]
	cmp	r2, r4
	beq	.L08071438
.L0807141E:
	cmp	r3, #0
	beq	.L0807142E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807142E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x174]
	cmp	r2, r5
	bne	.L0807141E
.L08071438:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L08071456
	cmp	r5, #0
	beq	.L08071452
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071452:
	adds	r5, #0x10
	b	.L08071478
.L08071456:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08071476
.L0807145E:
	cmp	r2, #0
	beq	.L0807146E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807146E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807145E
.L08071476:
	adds	r5, r2, #0
.L08071478:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08071488
.L08071482:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08071482
.L08071488:
	cmp	r0, #0
	beq	.L08071490
	bl	func_080CFAE4
.L08071490:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807149C:
	ldr	r2, [pc, #0x50]
	movs	r0, #2
	add	r1, sp, #0xb8
	strh	r0, [r1]
	ldr	r3, [sp, #0x134]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x170]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0x100]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x170]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080714F8
	cmp	r1, #0
	beq	.L080714E8
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080714E8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080715C4
	.word	0x080FB794
	.word	0x06000B80
.L080714F8:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xc0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x174]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xbc
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08071516
	mov	r0, sl
.L08071516:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08071534
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08071538
	mov	r0, r8
	bl	func_080D3378
	b	.L08071538
.L08071534:
	movs	r0, #0
	mov	r8, r0
.L08071538:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x174]
	cmp	r2, r5
	beq	.L08071560
.L08071546:
	cmp	r3, #0
	beq	.L08071556
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071556:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x174]
	cmp	r2, r7
	bne	.L08071546
.L08071560:
	adds	r5, r3, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L0807157E
	cmp	r5, #0
	beq	.L0807157A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807157A:
	adds	r5, #0x10
	b	.L080715A0
.L0807157E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807159E
.L08071586:
	cmp	r2, #0
	beq	.L08071596
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071596:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08071586
.L0807159E:
	adds	r5, r2, #0
.L080715A0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080715B0
.L080715AA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080715AA
.L080715B0:
	cmp	r0, #0
	beq	.L080715B8
	bl	func_080CFAE4
.L080715B8:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080715C4:
	ldr	r2, [pc, #0x50]
	movs	r0, #2
	add	r1, sp, #0xc4
	strh	r0, [r1]
	ldr	r3, [sp, #0x138]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x130]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0x100]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x130]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08071620
	cmp	r1, #0
	beq	.L08071610
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071610:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080716EC
	.word	0x080FB798
	.word	0x06000C00
.L08071620:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xcc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x174]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0807163E
	mov	r0, sl
.L0807163E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807165C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08071660
	mov	r0, r8
	bl	func_080D3378
	b	.L08071660
.L0807165C:
	movs	r0, #0
	mov	r8, r0
.L08071660:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x174]
	cmp	r2, r5
	beq	.L08071688
.L0807166E:
	cmp	r3, #0
	beq	.L0807167E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807167E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x174]
	cmp	r2, r7
	bne	.L0807166E
.L08071688:
	adds	r5, r3, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L080716A6
	cmp	r5, #0
	beq	.L080716A2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080716A2:
	adds	r5, #0x10
	b	.L080716C8
.L080716A6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080716C6
.L080716AE:
	cmp	r2, #0
	beq	.L080716BE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080716BE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080716AE
.L080716C6:
	adds	r5, r2, #0
.L080716C8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080716D8
.L080716D2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080716D2
.L080716D8:
	cmp	r0, #0
	beq	.L080716E0
	bl	func_080CFAE4
.L080716E0:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080716EC:
	ldr	r3, [pc, #0x54]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0xd0
	strh	r1, [r0]
	ldr	r1, [sp, #0x13c]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x144]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r2, [sp, #0x100]
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x144]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807174C
	cmp	r1, #0
	beq	.L0807173C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807173C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08071818
	.word	0x080FB79C
	.word	0x06000C80
.L0807174C:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xd8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x174]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd4
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L0807176A
	mov	r0, sl
.L0807176A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08071788
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807178C
	mov	r0, r8
	bl	func_080D3378
	b	.L0807178C
.L08071788:
	movs	r0, #0
	mov	r8, r0
.L0807178C:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x174]
	cmp	r2, r4
	beq	.L080717B4
.L0807179A:
	cmp	r3, #0
	beq	.L080717AA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080717AA:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x174]
	cmp	r2, r5
	bne	.L0807179A
.L080717B4:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L080717D2
	cmp	r5, #0
	beq	.L080717CE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080717CE:
	adds	r5, #0x10
	b	.L080717F4
.L080717D2:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080717F2
.L080717DA:
	cmp	r2, #0
	beq	.L080717EA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080717EA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080717DA
.L080717F2:
	adds	r5, r2, #0
.L080717F4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08071804
.L080717FE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080717FE
.L08071804:
	cmp	r0, #0
	beq	.L0807180C
	bl	func_080CFAE4
.L0807180C:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08071818:
	ldr	r2, [pc, #0x50]
	movs	r0, #2
	add	r1, sp, #0xdc
	strh	r0, [r1]
	ldr	r3, [sp, #0x140]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x164]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	ldr	r4, [sp, #0x100]
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x164]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08071874
	cmp	r1, #0
	beq	.L08071864
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071864:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08071940
	.word	0x080FB76C
	.word	0x06000D80
.L08071874:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xe4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x174]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08071892
	mov	r0, sl
.L08071892:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080718B0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080718B4
	mov	r0, r8
	bl	func_080D3378
	b	.L080718B4
.L080718B0:
	movs	r0, #0
	mov	r8, r0
.L080718B4:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x174]
	cmp	r2, r5
	beq	.L080718DC
.L080718C2:
	cmp	r3, #0
	beq	.L080718D2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080718D2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x174]
	cmp	r2, r7
	bne	.L080718C2
.L080718DC:
	adds	r5, r3, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L080718FA
	cmp	r5, #0
	beq	.L080718F6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080718F6:
	adds	r5, #0x10
	b	.L0807191C
.L080718FA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807191A
.L08071902:
	cmp	r2, #0
	beq	.L08071912
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071912:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08071902
.L0807191A:
	adds	r5, r2, #0
.L0807191C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807192C
.L08071926:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08071926
.L0807192C:
	cmp	r0, #0
	beq	.L08071934
	bl	func_080CFAE4
.L08071934:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08071940:
	ldr	r1, [pc, #0xc0]
	ldr	r0, [sp, #0x16c]
	bl	func_0805E410
	movs	r0, #4
	mov	r8, r0
	movs	r1, #0
	str	r1, [sp, #0x104]
	movs	r2, #0
	str	r2, [sp, #0x108]
	ldr	r4, [pc, #0xb0]
	ldr	r3, [sp, #0x100]
	adds	r4, r3, r4
	str	r4, [sp, #0x114]
.L0807195C:
	ldr	r5, [sp, #0x100]
	ldr	r5, [r5, #4]
	str	r5, [sp, #0x10c]
	ldr	r6, [sp, #0x108]
	str	r6, [sp, #0x110]
	ldr	r7, [sp, #0x114]
	ldr	r0, [r7]
	movs	r4, #0xb2
	lsls	r4, r4, #6
	adds	r0, r0, r4
	adds	r1, r6, #0
	bl	func_0809C854
	ldr	r1, [sp, #0x108]
	adds	r1, #1
	str	r1, [sp, #0x150]
	cmp	r0, #0
	bne	.L08071982
	b	.L08071EF6
.L08071982:
	ldr	r2, [sp, #0x108]
	cmp	r2, #0x34
	bgt	.L0807198A
	b	.L08071B14
.L0807198A:
	add	r0, sp, #8
	mov	r3, r8
	lsls	r6, r3, #3
	strh	r6, [r0]
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	ldr	r0, [r7]
	adds	r0, r0, r4
	ldr	r1, [sp, #0x108]
	bl	func_0809C868
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	add	r5, sp, #0x48
	ldr	r4, [sp, #0x18]
	add	r0, sp, #0xe8
	ldr	r3, [r4, #0xc]
	add	r1, sp, #0x18
	bl	func_080D30D0
	add	r0, sp, #0xe8
	ldr	r0, [r0]
	ldrh	r2, [r0]
	adds	r0, r5, #0
	ldr	r3, [r4, #0x10]
	add	r1, sp, #0x18
	bl	func_080D30D0
	ldr	r0, [sp, #0x50]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x58]
	str	r0, [sp, #0x14]
	ldr	r4, [sp, #0x100]
	ldr	r0, [pc, #0x3c]
	adds	r7, r4, r0
	mov	r1, sp
	adds	r1, #8
	str	r1, [sp, #0x118]
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	str	r6, [sp, #0x15c]
	str	r5, [sp, #0x11c]
	cmp	r1, r0
	beq	.L08071A10
	cmp	r1, #0
	beq	.L080719F4
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080719F4:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	mov	r5, r8
	lsls	r5, r5, #6
	str	r5, [sp, #0x160]
	b	.L08071B40
	.word	0xD9FC0000
	.word	0x058C083E
	.word	0x05940000
	.byte	0x00
	.byte	0x00
.L08071A10:
	str	r1, [sp, #0x17c]
	movs	r0, #1
	add	r1, sp, #0xf4
	str	r0, [r1]
	ldr	r3, [r7]
	ldr	r5, [sp, #0x17c]
	subs	r0, r5, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xf0
	str	r4, [r0]
	ldr	r2, [r1]
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08071A2E
	add	r0, sp, #0xf4
.L08071A2E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08071A4E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08071A4A
	mov	r0, sb
	bl	func_080D3378
.L08071A4A:
	ldr	r1, [r7]
	b	.L08071A52
.L08071A4E:
	movs	r0, #0
	mov	sb, r0
.L08071A52:
	adds	r4, r0, #0
	str	r4, [sp, #0x180]
	adds	r3, r1, #0
	adds	r2, r4, #0
	mov	r6, r8
	lsls	r6, r6, #6
	str	r6, [sp, #0x160]
	add	r0, sp, #0x68
	mov	sl, r0
	mov	r1, sp
	adds	r1, #0x6c
	str	r1, [sp, #0x120]
	mov	r4, sp
	adds	r4, #0x90
	str	r4, [sp, #0x124]
	mov	r5, r8
	adds	r5, #2
	str	r5, [sp, #0x148]
	mov	r6, r8
	adds	r6, #4
	str	r6, [sp, #0x154]
	mov	r0, r8
	adds	r0, #7
	str	r0, [sp, #0x158]
	ldr	r1, [sp, #0x104]
	adds	r1, #1
	str	r1, [sp, #0x14c]
	ldr	r4, [sp, #0x108]
	adds	r4, #1
	str	r4, [sp, #0x150]
	ldr	r5, [sp, #0x17c]
	cmp	r3, r5
	beq	.L08071AAE
.L08071A94:
	cmp	r2, #0
	beq	.L08071AA4
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071AA4:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r6, [sp, #0x17c]
	cmp	r3, r6
	bne	.L08071A94
.L08071AAE:
	adds	r4, r2, #0
	ldr	r1, [sp, #0xf4]
	cmp	r1, #1
	bne	.L08071ACA
	cmp	r4, #0
	beq	.L08071AC6
	adds	r0, r4, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071AC6:
	adds	r4, #0x10
	b	.L08071AEC
.L08071ACA:
	adds	r3, r1, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08071AEA
.L08071AD2:
	cmp	r2, #0
	beq	.L08071AE2
	adds	r0, r2, #0
	ldr	r1, [sp, #0x118]
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071AE2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08071AD2
.L08071AEA:
	adds	r4, r2, #0
.L08071AEC:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08071AFC
.L08071AF6:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08071AF6
.L08071AFC:
	cmp	r1, #0
	beq	.L08071B06
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08071B06:
	ldr	r0, [sp, #0x180]
	add	r0, sb
	ldr	r6, [sp, #0x180]
	str	r6, [r7]
	str	r4, [r7, #4]
	str	r0, [r7, #0xc]
	b	.L08071B68
.L08071B14:
	ldr	r7, [sp, #0x10c]
	ldr	r0, [r7, #0x18]
	mov	r1, r8
	lsls	r4, r1, #6
	adds	r0, r0, r4
	adds	r0, #4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #0x38
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	mov	r3, r8
	lsls	r3, r3, #3
	str	r3, [sp, #0x15c]
	mov	r5, sp
	adds	r5, #0x48
	str	r5, [sp, #0x11c]
	str	r4, [sp, #0x160]
.L08071B40:
	add	r6, sp, #0x68
	mov	sl, r6
	mov	r7, sp
	adds	r7, #0x6c
	str	r7, [sp, #0x120]
	mov	r0, sp
	adds	r0, #0x90
	str	r0, [sp, #0x124]
	mov	r1, r8
	adds	r1, #2
	str	r1, [sp, #0x148]
	mov	r2, r8
	adds	r2, #4
	str	r2, [sp, #0x154]
	mov	r3, r8
	adds	r3, #7
	str	r3, [sp, #0x158]
	ldr	r4, [sp, #0x104]
	adds	r4, #1
	str	r4, [sp, #0x14c]
.L08071B68:
	ldr	r0, [pc, #0x50]
	mov	r5, sl
	strh	r0, [r5]
	movs	r7, #0
	ldr	r6, [sp, #0x120]
	strb	r7, [r6]
	movs	r0, #0
	str	r0, [r5, #0x24]
	ldr	r1, [sp, #0x124]
	strb	r0, [r1]
	movs	r6, #0
	add	r2, sp, #0x15c
	ldrh	r2, [r2]
	strh	r2, [r5]
	ldr	r3, [sp, #0x114]
	ldr	r0, [r3]
	movs	r4, #0xb2
	lsls	r4, r4, #6
	adds	r0, r0, r4
	ldr	r1, [sp, #0x110]
	bl	func_0809C8B4
	adds	r5, r0, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x14
	bls	.L08071BA2
	movs	r4, #0x14
.L08071BA2:
	ldr	r0, [sp, #0x11c]
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	ldr	r5, [sp, #0x11c]
	adds	r0, r5, r4
	strb	r6, [r0]
	movs	r6, #0
	mov	sb, r6
	ldr	r7, [sp, #0x120]
	mov	r8, r7
	b	.L08071BF6
	.word	0x0000FFFF
.L08071BC0:
	ldr	r7, [pc, #0x124]
	mov	r0, r8
	bl	func_080D3330
	mov	r1, r8
	adds	r6, r1, r0
	movs	r1, #0x1c
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08071BF2
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08071BE2
	adds	r4, r5, #0
.L08071BE2:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	movs	r2, #0
	strb	r2, [r0]
.L08071BF2:
	movs	r3, #1
	add	sb, r3
.L08071BF6:
	add	r0, sp, #0x48
	bl	func_080D3330
	movs	r1, #0x11
	subs	r1, r1, r0
	cmp	sb, r1
	blo	.L08071BC0
	ldr	r4, [sp, #0x11c]
	ldr	r0, [sp, #0x120]
	bl	func_080D3330
	ldr	r5, [sp, #0x120]
	adds	r7, r5, r0
	movs	r1, #0x1c
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08071C36
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08071C26
	adds	r4, r5, #0
.L08071C26:
	adds	r0, r7, #0
	ldr	r1, [sp, #0x11c]
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r7, r4
	movs	r6, #0
	strb	r6, [r0]
.L08071C36:
	movs	r5, #7
	ldr	r7, [sp, #0x104]
	ands	r5, r7
	mov	r0, sl
	str	r5, [r0, #0x24]
	movs	r0, #0x2c
	adds	r4, r7, #0
	muls	r4, r0, r4
	ldr	r1, [sp, #0x100]
	adds	r4, r4, r1
	movs	r2, #0xb7
	lsls	r2, r2, #3
	adds	r4, r4, r2
	mov	r3, sl
	ldrh	r0, [r3]
	strh	r0, [r4]
	adds	r0, r4, #4
	add	r1, sp, #0x6c
	bl	func_080D32E0
	mov	r6, sl
	ldr	r0, [r6, #0x24]
	str	r0, [r4, #0x24]
	ldr	r7, [sp, #0x124]
	ldrb	r0, [r7]
	adds	r4, #0x28
	strb	r0, [r4]
	add	r0, sp, #8
	add	r1, sp, #0x15c
	ldrh	r1, [r1]
	strh	r1, [r0]
	lsls	r4, r5, #2
	adds	r4, r4, r5
	lsls	r0, r4, #6
	adds	r0, r0, r5
	lsls	r0, r0, #2
	ldr	r2, [sp, #0x100]
	adds	r0, r0, r2
	ldr	r3, [pc, #0x68]
	adds	r0, r0, r3
	str	r0, [sp, #0xc]
	lsls	r4, r4, #3
	movs	r5, #0xc0
	lsls	r5, r5, #1
	adds	r4, r4, r5
	ldr	r6, [sp, #0x10c]
	ldr	r0, [r6, #0x18]
	ldr	r7, [sp, #0x160]
	adds	r0, r0, r7
	adds	r0, #0x16
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	adds	r1, r4, #0
	movs	r2, #0x14
	movs	r3, #2
	bl	func_0804E81C
	lsls	r4, r4, #5
	movs	r2, #0xc0
	lsls	r2, r2, #0x13
	adds	r4, r4, r2
	str	r4, [sp, #0x10]
	movs	r0, #0xa0
	lsls	r0, r0, #3
	str	r0, [sp, #0x14]
	ldr	r3, [sp, #0x100]
	ldr	r4, [pc, #0x30]
	adds	r6, r3, r4
	add	r5, sp, #8
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08071CF4
	cmp	r1, #0
	beq	.L08071CDE
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071CDE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08071DC6
	.word	0xB7A40000
	.word	0x1A5C080F
	.word	0x05A40000
	.byte	0x00
	.byte	0x00
.L08071CF4:
	str	r1, [sp, #0x174]
	movs	r0, #1
	add	r1, sp, #0xfc
	str	r0, [r1]
	ldr	r3, [r6]
	ldr	r4, [sp, #0x174]
	subs	r0, r4, r3
	asrs	r4, r0, #4
	add	r0, sp, #0xf8
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	adds	r1, r3, #0
	cmp	r4, r2
	bhs	.L08071D14
	mov	r0, sl
.L08071D14:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08071D34
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08071D30
	mov	r0, r8
	bl	func_080D3378
.L08071D30:
	ldr	r1, [r6]
	b	.L08071D38
.L08071D34:
	movs	r0, #0
	mov	r8, r0
.L08071D38:
	adds	r5, r0, #0
	str	r5, [sp, #0x178]
	adds	r3, r1, #0
	adds	r2, r5, #0
	ldr	r5, [sp, #0x174]
	cmp	r3, r5
	beq	.L08071D60
.L08071D46:
	cmp	r2, #0
	beq	.L08071D56
	adds	r0, r2, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071D56:
	adds	r3, #0x10
	adds	r2, #0x10
	ldr	r7, [sp, #0x174]
	cmp	r3, r7
	bne	.L08071D46
.L08071D60:
	adds	r5, r2, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L08071D7E
	cmp	r5, #0
	beq	.L08071D7A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071D7A:
	adds	r5, #0x10
	b	.L08071DA0
.L08071D7E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08071D9E
.L08071D86:
	cmp	r2, #0
	beq	.L08071D96
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071D96:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08071D86
.L08071D9E:
	adds	r5, r2, #0
.L08071DA0:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08071DB0
.L08071DAA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L08071DAA
.L08071DB0:
	cmp	r1, #0
	beq	.L08071DBA
	adds	r0, r1, #0
	bl	func_080CFAE4
.L08071DBA:
	ldr	r0, [sp, #0x178]
	add	r0, r8
	ldr	r7, [sp, #0x178]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08071DC6:
	ldr	r1, [sp, #0x10c]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x148]
	lsls	r5, r2, #6
	adds	r0, r0, r5
	adds	r0, #4
	movs	r3, #0
	mov	r8, r3
	str	r3, [sp]
	movs	r6, #0x20
	str	r6, [sp, #4]
	movs	r1, #0x40
	movs	r2, #0xa
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x114]
	ldr	r0, [r4]
	movs	r7, #0xb2
	lsls	r7, r7, #6
	adds	r0, r0, r7
	ldr	r1, [sp, #0x110]
	bl	func_0809C85C
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08071E78
	movs	r7, #0x18
	movs	r1, #0x64
	bl	func_080D0706
	cmp	r0, #0
	beq	.L08071E36
	ldr	r2, [sp, #0x10c]
	ldr	r1, [r2, #0x18]
	adds	r1, r1, r5
	adds	r1, #0x2e
	str	r6, [sp]
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x10c]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x30
	mov	r7, r8
	str	r7, [sp]
	str	r6, [sp, #4]
	movs	r1, #0x64
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	movs	r7, #0x12
.L08071E36:
	adds	r0, r4, #0
	movs	r1, #0x64
	bl	func_080D0692
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L08071E78
	ldr	r0, [sp, #0x10c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	subs	r0, r7, #1
	lsls	r0, r0, #1
	adds	r1, r1, r0
	str	r6, [sp]
	adds	r0, r2, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x10c]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	lsls	r1, r7, #1
	adds	r0, r0, r1
	mov	r2, r8
	str	r2, [sp]
	str	r6, [sp, #4]
	movs	r1, #0x60
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L08071E78:
	ldr	r3, [sp, #0x10c]
	ldr	r0, [r3, #0x18]
	ldr	r5, [sp, #0x154]
	lsls	r4, r5, #6
	adds	r0, r0, r4
	adds	r0, #4
	movs	r7, #0
	str	r7, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r1, #0x54
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r6, [sp, #0x114]
	ldr	r0, [r6]
	movs	r1, #0xb2
	lsls	r1, r1, #6
	adds	r0, r0, r1
	ldr	r1, [sp, #0x110]
	bl	func_0809C854
	ldr	r2, [sp, #0x10c]
	ldr	r1, [r2, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	str	r5, [sp]
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x108]
	cmp	r3, #7
	bgt	.L08071ED8
	ldr	r6, [sp, #0x10c]
	ldr	r0, [r6, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	str	r7, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x6c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	b	.L08071EEE
.L08071ED8:
	ldr	r1, [sp, #0x10c]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	str	r7, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x5c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L08071EEE:
	ldr	r2, [sp, #0x158]
	mov	r8, r2
	ldr	r3, [sp, #0x14c]
	str	r3, [sp, #0x104]
.L08071EF6:
	ldr	r4, [sp, #0x150]
	str	r4, [sp, #0x108]
	cmp	r4, #0x3a
	bgt	.L08071F00
	b	.L0807195C
.L08071F00:
	ldr	r5, [sp, #0x100]
	ldr	r0, [r5, #4]
	mov	r6, r8
	lsls	r1, r6, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [pc, #0x14]
	str	r0, [sp, #0x18]
	ldr	r0, [sp, #0x100]
	add	sp, #0x184
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E68
	.size func_08071014, .-func_08071014

@ ------------------------------------------------------------
@ func_08071F28  @ ROM 0x071F28  (12 bytes, 5 ins)  [Stan: func_080722D0 @ 080722D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08071F28
	.type func_08071F28, %function
func_08071F28:
	push	{lr}
	bl	func_08070900
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_08071F28, .-func_08071F28

@ ------------------------------------------------------------
@ func_08071F34  @ ROM 0x071F34  (12086 bytes, 5482 ins)  [Stan: func_080722DC @ 080722DC]
@   refs: 0x080E4E68, 0x080E6F2C, 0x080FB76C, 0x080FB794, 0x080FB798, 0x080FB79C, 0x080FB7A8, 0x080FB7B0 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08071F34
	.type func_08071F34, %function
func_08071F34:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x1d0]
	add	sp, r4
	mov	sb, r0
	ldr	r0, [pc, #0x1cc]
	str	r0, [sp]
	mov	r0, sb
	movs	r3, #0x78
	bl	func_08070880
	ldr	r1, [pc, #0x1c4]
	add	r1, sb
	ldr	r0, [pc, #0x1c4]
	str	r0, [r1]
	mov	r0, sb
	ldr	r0, [r0, #4]
	str	r0, [sp, #0x208]
	movs	r1, #4
	str	r1, [sp, #0x20c]
	ldr	r3, [pc, #0x1bc]
	add	r0, sp, #0x98
	movs	r1, #0x1a
	movs	r2, #2
	strh	r1, [r0]
	strh	r2, [r0, #2]
	ldr	r0, [r0]
	ldr	r4, [pc, #0x1b0]
	add	r4, sb
	str	r3, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0xd0
	lsls	r3, r3, #3
	adds	r6, r0, #0
	add	r0, sp, #8
	adds	r1, r4, #0
	ldr	r2, [pc, #0x194]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	bne	.L08071FA6
	b	.L0807218C
.L08071FA6:
	cmp	r1, #0
	beq	.L08071FB6
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08071FB6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r0, sp
	adds	r0, #0xa4
	str	r0, [sp, #0x2e0]
	movs	r1, #0x92
	lsls	r1, r1, #7
	add	r1, sb
	str	r1, [sp, #0x2b4]
	mov	r2, sp
	adds	r2, #0xb0
	str	r2, [sp, #0x2e4]
	ldr	r3, [pc, #0x158]
	add	r3, sb
	str	r3, [sp, #0x2c4]
	mov	r4, sp
	adds	r4, #0xbc
	str	r4, [sp, #0x210]
	ldr	r5, [pc, #0x150]
	add	r5, sb
	str	r5, [sp, #0x2c8]
	mov	r6, sp
	adds	r6, #0xc8
	str	r6, [sp, #0x214]
	ldr	r7, [pc, #0x148]
	add	r7, sb
	str	r7, [sp, #0x244]
	adds	r0, #0x30
	str	r0, [sp, #0x218]
	ldr	r1, [pc, #0x144]
	add	r1, sb
	str	r1, [sp, #0x278]
	adds	r2, #0x30
	str	r2, [sp, #0x21c]
	ldr	r3, [pc, #0x13c]
	add	r3, sb
	str	r3, [sp, #0x284]
	adds	r4, #0x30
	str	r4, [sp, #0x220]
	ldr	r5, [pc, #0x138]
	add	r5, sb
	str	r5, [sp, #0x290]
	adds	r6, #0x30
	str	r6, [sp, #0x224]
	ldr	r7, [pc, #0x130]
	add	r7, sb
	str	r7, [sp, #0x2a0]
	subs	r0, #0xbc
	str	r0, [sp, #0x2d0]
	mov	r1, sp
	adds	r1, #0x48
	str	r1, [sp, #0x2d4]
	movs	r2, #0x82
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x228]
	ldr	r3, [pc, #0x11c]
	add	r3, sb
	str	r3, [sp, #0x2ac]
	movs	r4, #0x88
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x22c]
	ldr	r5, [pc, #0x114]
	add	r5, sb
	str	r5, [sp, #0x270]
	movs	r6, #0x8e
	lsls	r6, r6, #1
	add	r6, sp, r6
	str	r6, [sp, #0x230]
	ldr	r7, [pc, #0x108]
	add	r7, sb
	str	r7, [sp, #0x27c]
	movs	r0, #0x94
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x234]
	ldr	r1, [pc, #0x100]
	add	r1, sb
	str	r1, [sp, #0x2a4]
	movs	r2, #0x9a
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x238]
	ldr	r3, [pc, #0xf4]
	add	r3, sb
	str	r3, [sp, #0x2bc]
	movs	r4, #0xa0
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x23c]
	ldr	r5, [pc, #0xec]
	add	r5, sb
	str	r5, [sp, #0x2c0]
	movs	r6, #0xa6
	lsls	r6, r6, #1
	add	r6, sp, r6
	str	r6, [sp, #0x240]
	ldr	r7, [pc, #0xe0]
	add	r7, sb
	str	r7, [sp, #0x280]
	movs	r0, #0xac
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x248]
	ldr	r1, [pc, #0xd8]
	add	r1, sb
	str	r1, [sp, #0x28c]
	movs	r2, #0xb2
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x24c]
	ldr	r3, [pc, #0xcc]
	add	r3, sb
	str	r3, [sp, #0x298]
	movs	r4, #0xb8
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x250]
	ldr	r5, [pc, #0xc4]
	add	r5, sb
	str	r5, [sp, #0x29c]
	movs	r6, #0xbe
	lsls	r6, r6, #1
	add	r6, sp, r6
	str	r6, [sp, #0x254]
	ldr	r7, [pc, #0xb8]
	add	r7, sb
	str	r7, [sp, #0x2a8]
	movs	r0, #0xc4
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x258]
	ldr	r1, [pc, #0xb0]
	add	r1, sb
	str	r1, [sp, #0x2b0]
	movs	r2, #0xe2
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x25c]
	ldr	r3, [pc, #0xa4]
	add	r3, sb
	str	r3, [sp, #0x2b8]
	movs	r4, #0xe8
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x260]
	ldr	r5, [pc, #0x9c]
	add	r5, sb
	str	r5, [sp, #0x274]
	movs	r6, #0xee
	lsls	r6, r6, #1
	add	r6, sp, r6
	str	r6, [sp, #0x264]
	ldr	r7, [pc, #0x90]
	add	r7, sb
	str	r7, [sp, #0x288]
	movs	r0, #0xf4
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x268]
	ldr	r1, [pc, #0x88]
	add	r1, sb
	str	r1, [sp, #0x294]
	movs	r2, #0xfa
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x26c]
	ldr	r3, [pc, #0x7c]
	add	r3, sb
	str	r3, [sp, #0x2cc]
	b	.L0807240C
	.word	0xFFFFFD10
	.word	0x080FB7A8
	.word	0x000005B4
	.word	0x080E6F2C
	.word	0x080FB7B0
	.word	0x0000427C
	.word	0x06003000
	.word	0x00004A04
	.word	0x00004C08
	.word	0x00004D8C
	.word	0x00005010
	.word	0x00005094
	.word	0x00005118
	.word	0x0000521C
	.word	0x000052A0
	.word	0x00005924
	.word	0x00005B28
	.word	0x00005D2C
	.word	0x00005F30
	.word	0x00005FB4
	.word	0x00006638
	.word	0x000066BC
	.word	0x00006740
	.word	0x000067C4
	.word	0x00006848
	.word	0x0000694C
	.word	0x000069D0
	.word	0x00007054
	.word	0x00007158
	.word	0x000071DC
	.word	0x000077E0
.L0807218C:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xa0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x9c
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080721A8
	adds	r0, r1, #0
.L080721A8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080721C6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080721CA
	mov	r0, r8
	bl	func_080D3378
	b	.L080721CA
.L080721C6:
	movs	r0, #0
	mov	r8, r0
.L080721CA:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r5, sp
	adds	r5, #0xa4
	str	r5, [sp, #0x2e0]
	movs	r7, #0x92
	lsls	r7, r7, #7
	add	r7, sb
	str	r7, [sp, #0x2b4]
	mov	r0, sp
	adds	r0, #0xb0
	str	r0, [sp, #0x2e4]
	ldr	r1, [pc, #0x148]
	add	r1, sb
	str	r1, [sp, #0x2c4]
	mov	r4, sp
	adds	r4, #0xbc
	str	r4, [sp, #0x210]
	ldr	r5, [pc, #0x140]
	add	r5, sb
	str	r5, [sp, #0x2c8]
	mov	r7, sp
	adds	r7, #0xc8
	str	r7, [sp, #0x214]
	ldr	r0, [pc, #0x138]
	add	r0, sb
	str	r0, [sp, #0x244]
	mov	r1, sp
	adds	r1, #0xd4
	str	r1, [sp, #0x218]
	ldr	r4, [pc, #0x130]
	add	r4, sb
	str	r4, [sp, #0x278]
	mov	r5, sp
	adds	r5, #0xe0
	str	r5, [sp, #0x21c]
	ldr	r7, [pc, #0x128]
	add	r7, sb
	str	r7, [sp, #0x284]
	mov	r0, sp
	adds	r0, #0xec
	str	r0, [sp, #0x220]
	ldr	r1, [pc, #0x120]
	add	r1, sb
	str	r1, [sp, #0x290]
	mov	r4, sp
	adds	r4, #0xf8
	str	r4, [sp, #0x224]
	ldr	r5, [pc, #0x118]
	add	r5, sb
	str	r5, [sp, #0x2a0]
	mov	r7, sp
	adds	r7, #0x18
	str	r7, [sp, #0x2d0]
	subs	r0, #0xa4
	str	r0, [sp, #0x2d4]
	movs	r1, #0x82
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x228]
	ldr	r4, [pc, #0x104]
	add	r4, sb
	str	r4, [sp, #0x2ac]
	movs	r5, #0x88
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x22c]
	ldr	r7, [pc, #0xf8]
	add	r7, sb
	str	r7, [sp, #0x270]
	movs	r0, #0x8e
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x230]
	ldr	r1, [pc, #0xf0]
	add	r1, sb
	str	r1, [sp, #0x27c]
	movs	r4, #0x94
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x234]
	ldr	r5, [pc, #0xe4]
	add	r5, sb
	str	r5, [sp, #0x2a4]
	movs	r7, #0x9a
	lsls	r7, r7, #1
	add	r7, sp, r7
	str	r7, [sp, #0x238]
	ldr	r0, [pc, #0xdc]
	add	r0, sb
	str	r0, [sp, #0x2bc]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x23c]
	ldr	r4, [pc, #0xd0]
	add	r4, sb
	str	r4, [sp, #0x2c0]
	movs	r5, #0xa6
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x240]
	ldr	r7, [pc, #0xc8]
	add	r7, sb
	str	r7, [sp, #0x280]
	movs	r0, #0xac
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x248]
	ldr	r1, [pc, #0xbc]
	add	r1, sb
	str	r1, [sp, #0x28c]
	movs	r4, #0xb2
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x24c]
	ldr	r5, [pc, #0xb4]
	add	r5, sb
	str	r5, [sp, #0x298]
	movs	r7, #0xb8
	lsls	r7, r7, #1
	add	r7, sp, r7
	str	r7, [sp, #0x250]
	ldr	r0, [pc, #0xa8]
	add	r0, sb
	str	r0, [sp, #0x29c]
	movs	r1, #0xbe
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x254]
	ldr	r4, [pc, #0xa0]
	add	r4, sb
	str	r4, [sp, #0x2a8]
	movs	r5, #0xc4
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x258]
	ldr	r7, [pc, #0x94]
	add	r7, sb
	str	r7, [sp, #0x2b0]
	movs	r0, #0xe2
	lsls	r0, r0, #1
	add	r0, sp, r0
	str	r0, [sp, #0x25c]
	ldr	r1, [pc, #0x8c]
	add	r1, sb
	str	r1, [sp, #0x2b8]
	movs	r4, #0xe8
	lsls	r4, r4, #1
	add	r4, sp, r4
	str	r4, [sp, #0x260]
	ldr	r5, [pc, #0x80]
	add	r5, sb
	str	r5, [sp, #0x274]
	movs	r7, #0xee
	lsls	r7, r7, #1
	add	r7, sp, r7
	str	r7, [sp, #0x264]
	ldr	r0, [pc, #0x78]
	add	r0, sb
	str	r0, [sp, #0x288]
	movs	r1, #0xf4
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x268]
	ldr	r4, [pc, #0x6c]
	add	r4, sb
	str	r4, [sp, #0x294]
	movs	r5, #0xfa
	lsls	r5, r5, #1
	add	r5, sp, r5
	str	r5, [sp, #0x26c]
	ldr	r7, [pc, #0x64]
	add	r7, sb
	str	r7, [sp, #0x2cc]
	b	.L080723A4
	.word	0x4A040000
	.word	0x4C080000
	.word	0x4D8C0000
	.word	0x50100000
	.word	0x50940000
	.word	0x51180000
	.word	0x521C0000
	.word	0x52A00000
	.word	0x59240000
	.word	0x5B280000
	.word	0x5D2C0000
	.word	0x5F300000
	.word	0x5FB40000
	.word	0x66380000
	.word	0x66BC0000
	.word	0x67400000
	.word	0x67C40000
	.word	0x68480000
	.word	0x694C0000
	.word	0x69D00000
	.word	0x70540000
	.word	0x71580000
	.word	0x71DC0000
	.word	0x77E00000
	.byte	0x00
	.byte	0x00
.L08072390:
	cmp	r3, #0
	beq	.L080723A0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080723A0:
	adds	r2, #0x10
	adds	r3, #0x10
.L080723A4:
	ldr	r0, [sp, #0x2e8]
	cmp	r2, r0
	bne	.L08072390
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa0]
	cmp	r1, #1
	bne	.L080723C6
	cmp	r5, #0
	beq	.L080723C2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080723C2:
	adds	r5, #0x10
	b	.L080723E8
.L080723C6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080723E6
.L080723CE:
	cmp	r2, #0
	beq	.L080723DE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080723DE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080723CE
.L080723E6:
	adds	r5, r2, #0
.L080723E8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080723F8
.L080723F2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080723F2
.L080723F8:
	cmp	r0, #0
	beq	.L08072400
	bl	func_080CFAE4
.L08072400:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807240C:
	ldr	r3, [pc, #0x54]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0xa4
	strh	r1, [r0]
	ldr	r1, [sp, #0x2e0]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2b4]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2b4]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807246C
	cmp	r1, #0
	beq	.L0807245C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807245C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08072534
	.word	0x080FB7CC
	.word	0x06003980
.L0807246C:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xac
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08072488
	adds	r0, r1, #0
.L08072488:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080724A6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080724AA
	mov	r0, r8
	bl	func_080D3378
	b	.L080724AA
.L080724A6:
	movs	r0, #0
	mov	r8, r0
.L080724AA:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L080724D2
.L080724B8:
	cmp	r3, #0
	beq	.L080724C8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080724C8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	bne	.L080724B8
.L080724D2:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xac]
	cmp	r1, #1
	bne	.L080724EE
	cmp	r5, #0
	beq	.L080724EA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080724EA:
	adds	r5, #0x10
	b	.L08072510
.L080724EE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807250E
.L080724F6:
	cmp	r2, #0
	beq	.L08072506
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072506:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080724F6
.L0807250E:
	adds	r5, r2, #0
.L08072510:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072520
.L0807251A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807251A
.L08072520:
	cmp	r0, #0
	beq	.L08072528
	bl	func_080CFAE4
.L08072528:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08072534:
	ldr	r3, [pc, #0x54]
	movs	r1, #8
	movs	r2, #2
	add	r0, sp, #0xb0
	strh	r1, [r0]
	ldr	r4, [sp, #0x2e4]
	strh	r2, [r4, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2c4]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r5, sb
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2c4]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r7, sp, #8
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08072594
	cmp	r1, #0
	beq	.L08072584
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072584:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807265C
	.word	0x080FB7D4
	.word	0x06003A80
.L08072594:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xb8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x2e8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080725B0
	adds	r0, r1, #0
.L080725B0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080725CE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080725D2
	mov	r0, r8
	bl	func_080D3378
	b	.L080725D2
.L080725CE:
	movs	r0, #0
	mov	r8, r0
.L080725D2:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	beq	.L080725FA
.L080725E0:
	cmp	r3, #0
	beq	.L080725F0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080725F0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x2e8]
	cmp	r2, r0
	bne	.L080725E0
.L080725FA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb8]
	cmp	r1, #1
	bne	.L08072616
	cmp	r5, #0
	beq	.L08072612
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072612:
	adds	r5, #0x10
	b	.L08072638
.L08072616:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08072636
.L0807261E:
	cmp	r2, #0
	beq	.L0807262E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807262E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807261E
.L08072636:
	adds	r5, r2, #0
.L08072638:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072648
.L08072642:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08072642
.L08072648:
	cmp	r0, #0
	beq	.L08072650
	bl	func_080CFAE4
.L08072650:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807265C:
	ldr	r3, [pc, #0x54]
	movs	r1, #6
	movs	r2, #2
	add	r0, sp, #0xbc
	strh	r1, [r0]
	ldr	r1, [sp, #0x210]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2c8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2c8]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080726BC
	cmp	r1, #0
	beq	.L080726AC
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080726AC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08072784
	.word	0x080FB7E0
	.word	0x06003C80
.L080726BC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xc4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080726D8
	adds	r0, r1, #0
.L080726D8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080726F6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080726FA
	mov	r0, r8
	bl	func_080D3378
	b	.L080726FA
.L080726F6:
	movs	r0, #0
	mov	r8, r0
.L080726FA:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L08072722
.L08072708:
	cmp	r3, #0
	beq	.L08072718
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072718:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	bne	.L08072708
.L08072722:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc4]
	cmp	r1, #1
	bne	.L0807273E
	cmp	r5, #0
	beq	.L0807273A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807273A:
	adds	r5, #0x10
	b	.L08072760
.L0807273E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807275E
.L08072746:
	cmp	r2, #0
	beq	.L08072756
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072756:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08072746
.L0807275E:
	adds	r5, r2, #0
.L08072760:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072770
.L0807276A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807276A
.L08072770:
	cmp	r0, #0
	beq	.L08072778
	bl	func_080CFAE4
.L08072778:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08072784:
	ldr	r3, [pc, #0x54]
	movs	r1, #0xa
	movs	r2, #2
	add	r0, sp, #0xc8
	strh	r1, [r0]
	ldr	r4, [sp, #0x214]
	strh	r2, [r4, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x244]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r5, sb
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0xa0
	lsls	r3, r3, #2
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x244]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r7, sp, #8
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080727E4
	cmp	r1, #0
	beq	.L080727D4
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080727D4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080728AC
	.word	0x080FB7E8
	.word	0x06003E00
.L080727E4:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xd0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x2e8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xcc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08072800
	adds	r0, r1, #0
.L08072800:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807281E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08072822
	mov	r0, r8
	bl	func_080D3378
	b	.L08072822
.L0807281E:
	movs	r0, #0
	mov	r8, r0
.L08072822:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	beq	.L0807284A
.L08072830:
	cmp	r3, #0
	beq	.L08072840
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072840:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x2e8]
	cmp	r2, r0
	bne	.L08072830
.L0807284A:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xd0]
	cmp	r1, #1
	bne	.L08072866
	cmp	r5, #0
	beq	.L08072862
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072862:
	adds	r5, #0x10
	b	.L08072888
.L08072866:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08072886
.L0807286E:
	cmp	r2, #0
	beq	.L0807287E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807287E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807286E
.L08072886:
	adds	r5, r2, #0
.L08072888:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072898
.L08072892:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08072892
.L08072898:
	cmp	r0, #0
	beq	.L080728A0
	bl	func_080CFAE4
.L080728A0:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080728AC:
	ldr	r2, [pc, #0x50]
	movs	r0, #2
	add	r1, sp, #0xd4
	strh	r0, [r1]
	ldr	r3, [sp, #0x218]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x278]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x278]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08072908
	cmp	r1, #0
	beq	.L080728F8
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080728F8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080729D0
	.word	0x080FB76C
	.word	0x06000700
.L08072908:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xdc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08072924
	adds	r0, r1, #0
.L08072924:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08072942
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08072946
	mov	r0, r8
	bl	func_080D3378
	b	.L08072946
.L08072942:
	movs	r0, #0
	mov	r8, r0
.L08072946:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L0807296E
.L08072954:
	cmp	r3, #0
	beq	.L08072964
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072964:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08072954
.L0807296E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xdc]
	cmp	r1, #1
	bne	.L0807298A
	cmp	r5, #0
	beq	.L08072986
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072986:
	adds	r5, #0x10
	b	.L080729AC
.L0807298A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080729AA
.L08072992:
	cmp	r2, #0
	beq	.L080729A2
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080729A2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08072992
.L080729AA:
	adds	r5, r2, #0
.L080729AC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080729BC
.L080729B6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080729B6
.L080729BC:
	cmp	r0, #0
	beq	.L080729C4
	bl	func_080CFAE4
.L080729C4:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080729D0:
	ldr	r2, [pc, #0x50]
	movs	r0, #2
	add	r1, sp, #0xe0
	strh	r0, [r1]
	ldr	r3, [sp, #0x21c]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x284]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x284]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08072A2C
	cmp	r1, #0
	beq	.L08072A1C
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072A1C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08072AF4
	.word	0x080FB798
	.word	0x06000780
.L08072A2C:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xe8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xe4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08072A48
	adds	r0, r1, #0
.L08072A48:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08072A66
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08072A6A
	mov	r0, r8
	bl	func_080D3378
	b	.L08072A6A
.L08072A66:
	movs	r0, #0
	mov	r8, r0
.L08072A6A:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08072A92
.L08072A78:
	cmp	r3, #0
	beq	.L08072A88
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072A88:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08072A78
.L08072A92:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xe8]
	cmp	r1, #1
	bne	.L08072AAE
	cmp	r5, #0
	beq	.L08072AAA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072AAA:
	adds	r5, #0x10
	b	.L08072AD0
.L08072AAE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08072ACE
.L08072AB6:
	cmp	r2, #0
	beq	.L08072AC6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072AC6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08072AB6
.L08072ACE:
	adds	r5, r2, #0
.L08072AD0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072AE0
.L08072ADA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08072ADA
.L08072AE0:
	cmp	r0, #0
	beq	.L08072AE8
	bl	func_080CFAE4
.L08072AE8:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08072AF4:
	ldr	r3, [pc, #0x54]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0xec
	strh	r1, [r0]
	ldr	r1, [sp, #0x220]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x290]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x290]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08072B54
	cmp	r1, #0
	beq	.L08072B44
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072B44:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08072C1C
	.word	0x080FB79C
	.word	0x06000800
.L08072B54:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0xf4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xf0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08072B70
	adds	r0, r1, #0
.L08072B70:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08072B8E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08072B92
	mov	r0, r8
	bl	func_080D3378
	b	.L08072B92
.L08072B8E:
	movs	r0, #0
	mov	r8, r0
.L08072B92:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L08072BBA
.L08072BA0:
	cmp	r3, #0
	beq	.L08072BB0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072BB0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	bne	.L08072BA0
.L08072BBA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xf4]
	cmp	r1, #1
	bne	.L08072BD6
	cmp	r5, #0
	beq	.L08072BD2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072BD2:
	adds	r5, #0x10
	b	.L08072BF8
.L08072BD6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08072BF6
.L08072BDE:
	cmp	r2, #0
	beq	.L08072BEE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072BEE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08072BDE
.L08072BF6:
	adds	r5, r2, #0
.L08072BF8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072C08
.L08072C02:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08072C02
.L08072C08:
	cmp	r0, #0
	beq	.L08072C10
	bl	func_080CFAE4
.L08072C10:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08072C1C:
	ldr	r2, [pc, #0x50]
	movs	r0, #2
	add	r1, sp, #0xf8
	strh	r0, [r1]
	ldr	r3, [sp, #0x224]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x2a0]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2a0]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08072C78
	cmp	r1, #0
	beq	.L08072C68
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072C68:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08072D40
	.word	0x080FB7F4
	.word	0x06000900
.L08072C78:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x100
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xfc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08072C94
	adds	r0, r1, #0
.L08072C94:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08072CB2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08072CB6
	mov	r0, r8
	bl	func_080D3378
	b	.L08072CB6
.L08072CB2:
	movs	r0, #0
	mov	r8, r0
.L08072CB6:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08072CDE
.L08072CC4:
	cmp	r3, #0
	beq	.L08072CD4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072CD4:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08072CC4
.L08072CDE:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x100]
	cmp	r1, #1
	bne	.L08072CFA
	cmp	r5, #0
	beq	.L08072CF6
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072CF6:
	adds	r5, #0x10
	b	.L08072D1C
.L08072CFA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08072D1A
.L08072D02:
	cmp	r2, #0
	beq	.L08072D12
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08072D12:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08072D02
.L08072D1A:
	adds	r5, r2, #0
.L08072D1C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08072D2C
.L08072D26:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08072D26
.L08072D2C:
	cmp	r0, #0
	beq	.L08072D34
	bl	func_080CFAE4
.L08072D34:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08072D40:
	ldr	r1, [pc, #0x2f8]
	ldr	r0, [sp, #0x2d0]
	bl	func_0805E410
	ldr	r1, [pc, #0x2f4]
	ldr	r0, [sp, #0x2d4]
	bl	func_0805E410
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x20c]
	lsls	r1, r2, #6
	adds	r0, r0, r1
	adds	r0, #4
	movs	r1, #0xc0
	lsls	r1, r1, #1
	movs	r3, #0
	mov	sl, r3
	str	r3, [sp]
	movs	r4, #0x20
	mov	r8, r4
	str	r4, [sp, #4]
	movs	r2, #0x1a
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	mov	r0, sb
	movs	r1, #0
	bl	func_080750AC
	lsls	r2, r5, #3
	lsls	r0, r0, #3
	ldr	r5, [pc, #0x2bc]
	adds	r0, r0, r5
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	ldr	r6, [sp, #0x208]
	ldr	r0, [r6, #0x18]
	ldr	r7, [sp, #0x20c]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #8
	movs	r1, #0xe6
	lsls	r1, r1, #1
	mov	r2, sl
	str	r2, [sp]
	mov	r3, r8
	str	r3, [sp, #4]
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r6, [pc, #0x28c]
	add	r6, sb
	ldr	r0, [r6]
	bl	func_08010EEC
	ldr	r7, [sp, #0x208]
	ldr	r1, [r7, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, r8
	str	r2, [sp]
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	mov	r3, sl
	str	r3, [sp]
	mov	r4, r8
	str	r4, [sp, #4]
	movs	r1, #0x38
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r7, [sp, #0x20c]
	adds	r7, #2
	str	r7, [sp, #0x20c]
	mov	r0, sb
	movs	r1, #2
	bl	func_080750AC
	lsls	r2, r7, #3
	lsls	r0, r0, #3
	adds	r0, r0, r5
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #8
	movs	r1, #0xea
	lsls	r1, r1, #1
	mov	r2, sl
	str	r2, [sp]
	mov	r3, r8
	str	r3, [sp, #4]
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [r6]
	bl	func_08010EF4
	ldr	r7, [sp, #0x208]
	ldr	r1, [r7, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, r8
	str	r2, [sp]
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	mov	r3, sl
	str	r3, [sp]
	mov	r4, r8
	str	r4, [sp, #4]
	movs	r1, #0x38
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r7, [sp, #0x20c]
	adds	r7, #2
	str	r7, [sp, #0x20c]
	mov	r0, sb
	movs	r1, #1
	bl	func_080750AC
	lsls	r2, r7, #3
	lsls	r0, r0, #3
	adds	r0, r0, r5
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #8
	movs	r1, #0xf2
	lsls	r1, r1, #1
	mov	r2, sl
	str	r2, [sp]
	mov	r3, r8
	str	r3, [sp, #4]
	movs	r2, #6
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [r6]
	bl	func_08010EFC
	ldr	r5, [sp, #0x208]
	ldr	r1, [r5, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r7, r8
	str	r7, [sp]
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r5, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	mov	r1, sl
	str	r1, [sp]
	str	r7, [sp, #4]
	movs	r1, #0x38
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0x20c]
	adds	r2, #2
	str	r2, [sp, #0x20c]
	lsls	r2, r2, #3
	ldr	r3, [pc, #0x16c]
	ldr	r0, [pc, #0x16c]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	ldr	r0, [r5, #0x18]
	ldr	r3, [sp, #0x20c]
	lsls	r4, r3, #6
	adds	r0, r0, r4
	adds	r0, #8
	movs	r1, #0xf8
	lsls	r1, r1, #1
	mov	r5, sl
	str	r5, [sp]
	str	r7, [sp, #4]
	movs	r2, #0xa
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [r6]
	ldr	r6, [pc, #0x148]
	adds	r0, r0, r6
	ldrh	r1, [r0]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #1
	adds	r5, r0, #0
	ldr	r7, [sp, #0x208]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x32
	mov	r1, sl
	str	r1, [sp]
	mov	r2, r8
	str	r2, [sp, #4]
	movs	r1, #0x40
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [r7, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x30
	mov	r3, r8
	str	r3, [sp]
	adds	r0, r5, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	movs	r7, #0x19
	adds	r0, r5, #0
	movs	r1, #0x64
	bl	func_080D0706
	adds	r6, r0, #0
	cmp	r6, #0
	beq	.L08072F8E
	ldr	r7, [sp, #0x208]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x32
	mov	r1, sl
	str	r1, [sp]
	mov	r2, r8
	str	r2, [sp, #4]
	movs	r1, #0x40
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [r7, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x30
	mov	r3, r8
	str	r3, [sp]
	adds	r0, r6, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
	movs	r7, #0x13
.L08072F8E:
	adds	r0, r5, #0
	movs	r1, #0x64
	bl	func_080D0692
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L08072FD2
	ldr	r6, [sp, #0x208]
	ldr	r0, [r6, #0x18]
	adds	r0, r0, r4
	lsls	r1, r7, #1
	adds	r0, r0, r1
	mov	r1, sl
	str	r1, [sp]
	mov	r2, r8
	str	r2, [sp, #4]
	movs	r1, #0x3c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r1, [r6, #0x18]
	adds	r1, r1, r4
	subs	r0, r7, #1
	lsls	r0, r0, #1
	adds	r1, r1, r0
	mov	r3, r8
	str	r3, [sp]
	adds	r0, r5, #0
	movs	r2, #0x90
	lsls	r2, r2, #1
	movs	r3, #0
	bl	func_0804EB50
.L08072FD2:
	ldr	r4, [sp, #0x20c]
	adds	r4, #3
	str	r4, [sp, #0x20c]
	ldr	r3, [pc, #0x7c]
	movs	r1, #0x1a
	movs	r2, #2
	add	r0, sp, #0x104
	strh	r1, [r0]
	ldr	r5, [sp, #0x228]
	strh	r2, [r5, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2ac]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r6, sb
	ldr	r0, [r6]
	bl	func_08008918
	movs	r3, #0xd0
	lsls	r3, r3, #3
	adds	r5, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2ac]
	ldr	r2, [pc, #0x54]
	bl	func_08008F14
	add	r7, sp, #8
	mov	sl, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08073060
	cmp	r1, #0
	beq	.L08073028
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073028:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0x20c]
	lsls	r5, r5, #6
	str	r5, [sp, #0x2dc]
	ldr	r6, [sp, #0x20c]
	adds	r6, #2
	str	r6, [sp, #0x2d8]
	b	.L0807313A
	.word	0x08311B84
	.word	0x083ED9FC
	.word	0x080FB8B8
	.word	0x0000058C
	.word	0x084D7E18
	.word	0x084D7E98
	.word	0x00001C9C
	.word	0x080FB7F8
	.word	0x06004300
.L08073060:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x10c
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r7, [sp, #0x2e8]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x108
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x108
	cmp	r4, r0
	bhs	.L08073080
	adds	r1, r2, #0
.L08073080:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807309E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080730A2
	mov	r0, r8
	bl	func_080D3378
	b	.L080730A2
.L0807309E:
	movs	r0, #0
	mov	r8, r0
.L080730A2:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r0, [sp, #0x20c]
	lsls	r0, r0, #6
	str	r0, [sp, #0x2dc]
	ldr	r1, [sp, #0x20c]
	adds	r1, #2
	str	r1, [sp, #0x2d8]
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L080730D6
.L080730BC:
	cmp	r3, #0
	beq	.L080730CC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080730CC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	bne	.L080730BC
.L080730D6:
	adds	r6, r3, #0
	add	r0, sp, #0x10c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080730F4
	cmp	r6, #0
	beq	.L080730F0
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080730F0:
	adds	r6, #0x10
	b	.L08073116
.L080730F4:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L08073114
.L080730FC:
	cmp	r2, #0
	beq	.L0807310C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807310C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080730FC
.L08073114:
	adds	r6, r2, #0
.L08073116:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073126
.L08073120:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073120
.L08073126:
	cmp	r0, #0
	beq	.L0807312E
	bl	func_080CFAE4
.L0807312E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L0807313A:
	ldr	r3, [pc, #0x58]
	movs	r1, #8
	movs	r2, #2
	add	r0, sp, #0x110
	strh	r1, [r0]
	ldr	r4, [sp, #0x22c]
	strh	r2, [r4, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x270]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r5, sb
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r5, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x270]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r6, sp, #8
	mov	sl, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0807319C
	cmp	r1, #0
	beq	.L0807318A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807318A:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0807326A
	.word	0xB8140000
	.word	0x4980080F
	.byte	0x00
	.byte	0x06
.L0807319C:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x118
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x114
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x114
	cmp	r4, r0
	bhs	.L080731BC
	adds	r1, r2, #0
.L080731BC:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080731DA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080731DE
	mov	r0, r8
	bl	func_080D3378
	b	.L080731DE
.L080731DA:
	movs	r0, #0
	mov	r8, r0
.L080731DE:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	beq	.L08073206
.L080731EC:
	cmp	r3, #0
	beq	.L080731FC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080731FC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L080731EC
.L08073206:
	adds	r6, r3, #0
	add	r0, sp, #0x118
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073224
	cmp	r6, #0
	beq	.L08073220
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073220:
	adds	r6, #0x10
	b	.L08073246
.L08073224:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L08073244
.L0807322C:
	cmp	r2, #0
	beq	.L0807323C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807323C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807322C
.L08073244:
	adds	r6, r2, #0
.L08073246:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073256
.L08073250:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073250
.L08073256:
	cmp	r0, #0
	beq	.L0807325E
	bl	func_080CFAE4
.L0807325E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L0807326A:
	ldr	r3, [pc, #0x58]
	movs	r1, #8
	movs	r2, #2
	add	r0, sp, #0x11c
	strh	r1, [r0]
	ldr	r1, [sp, #0x230]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x27c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r5, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x27c]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080732CC
	cmp	r1, #0
	beq	.L080732BA
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080732BA:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0807339A
	.word	0xB8200000
	.word	0x4B80080F
	.byte	0x00
	.byte	0x06
.L080732CC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x124
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x120
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x120
	cmp	r4, r0
	bhs	.L080732EC
	adds	r1, r2, #0
.L080732EC:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807330A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807330E
	mov	r0, r8
	bl	func_080D3378
	b	.L0807330E
.L0807330A:
	movs	r0, #0
	mov	r8, r0
.L0807330E:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L08073336
.L0807331C:
	cmp	r3, #0
	beq	.L0807332C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807332C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	bne	.L0807331C
.L08073336:
	adds	r6, r3, #0
	add	r0, sp, #0x124
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073354
	cmp	r6, #0
	beq	.L08073350
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073350:
	adds	r6, #0x10
	b	.L08073376
.L08073354:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L08073374
.L0807335C:
	cmp	r2, #0
	beq	.L0807336C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807336C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807335C
.L08073374:
	adds	r6, r2, #0
.L08073376:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073386
.L08073380:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073380
.L08073386:
	cmp	r0, #0
	beq	.L0807338E
	bl	func_080CFAE4
.L0807338E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L0807339A:
	ldr	r3, [pc, #0x58]
	movs	r1, #8
	movs	r2, #2
	add	r0, sp, #0x128
	strh	r1, [r0]
	ldr	r4, [sp, #0x234]
	strh	r2, [r4, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2a4]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r5, sb
	ldr	r0, [r5]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r5, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2a4]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r6, sp, #8
	mov	sl, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080733FC
	cmp	r1, #0
	beq	.L080733EA
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080733EA:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080734CA
	.word	0xB82C0000
	.word	0x4D80080F
	.byte	0x00
	.byte	0x06
.L080733FC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x130
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x12c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x12c
	cmp	r4, r0
	bhs	.L0807341C
	adds	r1, r2, #0
.L0807341C:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807343A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807343E
	mov	r0, r8
	bl	func_080D3378
	b	.L0807343E
.L0807343A:
	movs	r0, #0
	mov	r8, r0
.L0807343E:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	beq	.L08073466
.L0807344C:
	cmp	r3, #0
	beq	.L0807345C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807345C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L0807344C
.L08073466:
	adds	r6, r3, #0
	add	r0, sp, #0x130
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073484
	cmp	r6, #0
	beq	.L08073480
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073480:
	adds	r6, #0x10
	b	.L080734A6
.L08073484:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080734A4
.L0807348C:
	cmp	r2, #0
	beq	.L0807349C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807349C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807348C
.L080734A4:
	adds	r6, r2, #0
.L080734A6:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080734B6
.L080734B0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080734B0
.L080734B6:
	cmp	r0, #0
	beq	.L080734BE
	bl	func_080CFAE4
.L080734BE:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080734CA:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x134
	strh	r0, [r1]
	ldr	r3, [sp, #0x238]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x2bc]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r5, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2bc]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r6, sp, #8
	mov	sl, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08073528
	cmp	r1, #0
	beq	.L08073516
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073516:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080735F6
	.word	0xB8380000
	.word	0x0980080F
	.byte	0x00
	.byte	0x06
.L08073528:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x13c
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x138
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x138
	cmp	r4, r0
	bhs	.L08073548
	adds	r1, r2, #0
.L08073548:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08073566
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807356A
	mov	r0, r8
	bl	func_080D3378
	b	.L0807356A
.L08073566:
	movs	r0, #0
	mov	r8, r0
.L0807356A:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	beq	.L08073592
.L08073578:
	cmp	r3, #0
	beq	.L08073588
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073588:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08073578
.L08073592:
	adds	r6, r3, #0
	add	r0, sp, #0x13c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080735B0
	cmp	r6, #0
	beq	.L080735AC
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080735AC:
	adds	r6, #0x10
	b	.L080735D2
.L080735B0:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080735D0
.L080735B8:
	cmp	r2, #0
	beq	.L080735C8
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080735C8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080735B8
.L080735D0:
	adds	r6, r2, #0
.L080735D2:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080735E2
.L080735DC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080735DC
.L080735E2:
	cmp	r0, #0
	beq	.L080735EA
	bl	func_080CFAE4
.L080735EA:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080735F6:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x2dc]
	adds	r0, r0, r2
	adds	r0, #4
	movs	r1, #0x86
	lsls	r1, r1, #2
	movs	r6, #0
	str	r6, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r2, #0x1a
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x2d8]
	str	r3, [sp, #0x20c]
	ldr	r5, [sp, #0x208]
	ldr	r1, [r5, #0x18]
	lsls	r5, r3, #6
	adds	r1, r1, r5
	adds	r1, #6
	movs	r7, #0x90
	lsls	r7, r7, #1
	mov	r8, r7
	str	r4, [sp]
	movs	r0, #1
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #8
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x68
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0x208]
	ldr	r0, [r2, #0x18]
	adds	r0, r0, r5
	adds	r0, #0xc
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x97
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x1c
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x93
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	ldr	r7, [pc, #0x268]
	add	r7, sb
	mov	sl, r7
	ldr	r0, [r7]
	ldr	r7, [pc, #0x264]
	adds	r0, r0, r7
	bl	func_0809AA94
	ldr	r2, [sp, #0x208]
	ldr	r1, [r2, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #0x32
	str	r4, [sp]
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x4c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	ldr	r0, [sp, #0x208]
	ldr	r1, [r0, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #6
	str	r4, [sp]
	movs	r0, #1
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #8
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x68
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0x208]
	ldr	r0, [r2, #0x18]
	adds	r0, r0, r5
	adds	r0, #0xc
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x9b
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x1c
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x93
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	mov	r1, sl
	ldr	r0, [r1]
	adds	r0, r0, r7
	bl	func_0809AABC
	ldr	r2, [sp, #0x208]
	ldr	r1, [r2, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #0x32
	str	r4, [sp]
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x4c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	ldr	r0, [sp, #0x208]
	ldr	r1, [r0, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #6
	str	r4, [sp]
	movs	r0, #1
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #8
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x60
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0x208]
	ldr	r0, [r2, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x10
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x97
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x20
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x93
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	mov	r1, sl
	ldr	r0, [r1]
	adds	r0, r0, r7
	bl	func_0809AAE8
	ldr	r2, [sp, #0x208]
	ldr	r1, [r2, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #0x32
	str	r4, [sp]
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x4c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	ldr	r0, [sp, #0x208]
	ldr	r1, [r0, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #6
	str	r4, [sp]
	movs	r0, #1
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	adds	r0, r0, r5
	adds	r0, #8
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x60
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r2, [sp, #0x208]
	ldr	r0, [r2, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x10
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x9b
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x20
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x93
	lsls	r1, r1, #2
	movs	r2, #8
	movs	r3, #2
	bl	func_0804E81C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
	mov	r1, sl
	ldr	r0, [r1]
	adds	r0, r0, r7
	bl	func_0809AB10
	ldr	r2, [sp, #0x208]
	ldr	r1, [r2, #0x18]
	lsls	r5, r5, #6
	adds	r1, r1, r5
	adds	r1, #0x32
	str	r4, [sp]
	mov	r2, r8
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	str	r6, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x4c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x20c]
	adds	r4, #3
	str	r4, [sp, #0x20c]
	ldr	r3, [pc, #0x5c]
	movs	r1, #0x1a
	movs	r2, #2
	add	r0, sp, #0x140
	strh	r1, [r0]
	ldr	r5, [sp, #0x23c]
	strh	r2, [r5, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2c0]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r6, sb
	ldr	r0, [r6]
	bl	func_08008918
	movs	r3, #0xd0
	lsls	r3, r3, #3
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2c0]
	ldr	r2, [pc, #0x34]
	bl	func_08008F14
	add	r7, sp, #8
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080738FC
	cmp	r1, #0
	beq	.L080738E4
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080738E4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080739CA
	.word	0x0000058C
	.word	0x00001AA8
	.word	0x080FB83C
	.word	0x06004F80
.L080738FC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x148
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x2e8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x144
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x144
	cmp	r4, r0
	bhs	.L0807391C
	adds	r1, r2, #0
.L0807391C:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807393A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807393E
	mov	r0, r8
	bl	func_080D3378
	b	.L0807393E
.L0807393A:
	movs	r0, #0
	mov	r8, r0
.L0807393E:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	beq	.L08073966
.L0807394C:
	cmp	r3, #0
	beq	.L0807395C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807395C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x2e8]
	cmp	r2, r0
	bne	.L0807394C
.L08073966:
	adds	r5, r3, #0
	add	r0, sp, #0x148
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073984
	cmp	r5, #0
	beq	.L08073980
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073980:
	adds	r5, #0x10
	b	.L080739A6
.L08073984:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080739A4
.L0807398C:
	cmp	r2, #0
	beq	.L0807399C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807399C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807398C
.L080739A4:
	adds	r5, r2, #0
.L080739A6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080739B6
.L080739B0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080739B0
.L080739B6:
	cmp	r0, #0
	beq	.L080739BE
	bl	func_080CFAE4
.L080739BE:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080739CA:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x14c
	strh	r0, [r1]
	ldr	r3, [sp, #0x240]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x280]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x280]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08073A28
	cmp	r1, #0
	beq	.L08073A16
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073A16:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08073AF6
	.word	0xB8580000
	.word	0x0A00080F
	.byte	0x00
	.byte	0x06
.L08073A28:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x154
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x150
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x150
	cmp	r4, r0
	bhs	.L08073A48
	adds	r1, r2, #0
.L08073A48:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08073A66
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08073A6A
	mov	r0, r8
	bl	func_080D3378
	b	.L08073A6A
.L08073A66:
	movs	r0, #0
	mov	r8, r0
.L08073A6A:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08073A92
.L08073A78:
	cmp	r3, #0
	beq	.L08073A88
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073A88:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08073A78
.L08073A92:
	adds	r5, r3, #0
	add	r0, sp, #0x154
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073AB0
	cmp	r5, #0
	beq	.L08073AAC
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073AAC:
	adds	r5, #0x10
	b	.L08073AD2
.L08073AB0:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08073AD0
.L08073AB8:
	cmp	r2, #0
	beq	.L08073AC8
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073AC8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08073AB8
.L08073AD0:
	adds	r5, r2, #0
.L08073AD2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073AE2
.L08073ADC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073ADC
.L08073AE2:
	cmp	r0, #0
	beq	.L08073AEA
	bl	func_080CFAE4
.L08073AEA:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08073AF6:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x158
	strh	r0, [r1]
	ldr	r3, [sp, #0x248]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x28c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x28c]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08073B54
	cmp	r1, #0
	beq	.L08073B42
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073B42:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08073C22
	.word	0xB85C0000
	.word	0x0A80080F
	.byte	0x00
	.byte	0x06
.L08073B54:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x160
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x15c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x15c
	cmp	r4, r0
	bhs	.L08073B74
	adds	r1, r2, #0
.L08073B74:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08073B92
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08073B96
	mov	r0, r8
	bl	func_080D3378
	b	.L08073B96
.L08073B92:
	movs	r0, #0
	mov	r8, r0
.L08073B96:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08073BBE
.L08073BA4:
	cmp	r3, #0
	beq	.L08073BB4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073BB4:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08073BA4
.L08073BBE:
	adds	r5, r3, #0
	add	r0, sp, #0x160
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073BDC
	cmp	r5, #0
	beq	.L08073BD8
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073BD8:
	adds	r5, #0x10
	b	.L08073BFE
.L08073BDC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08073BFC
.L08073BE4:
	cmp	r2, #0
	beq	.L08073BF4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073BF4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08073BE4
.L08073BFC:
	adds	r5, r2, #0
.L08073BFE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073C0E
.L08073C08:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073C08
.L08073C0E:
	cmp	r0, #0
	beq	.L08073C16
	bl	func_080CFAE4
.L08073C16:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08073C22:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x164
	strh	r0, [r1]
	ldr	r3, [sp, #0x24c]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x298]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x298]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08073C80
	cmp	r1, #0
	beq	.L08073C6E
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073C6E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08073D4E
	.word	0xB8600000
	.word	0x0B00080F
	.byte	0x00
	.byte	0x06
.L08073C80:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x16c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x168
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x168
	cmp	r4, r0
	bhs	.L08073CA0
	adds	r1, r2, #0
.L08073CA0:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08073CBE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08073CC2
	mov	r0, r8
	bl	func_080D3378
	b	.L08073CC2
.L08073CBE:
	movs	r0, #0
	mov	r8, r0
.L08073CC2:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08073CEA
.L08073CD0:
	cmp	r3, #0
	beq	.L08073CE0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073CE0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08073CD0
.L08073CEA:
	adds	r5, r3, #0
	add	r0, sp, #0x16c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073D08
	cmp	r5, #0
	beq	.L08073D04
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073D04:
	adds	r5, #0x10
	b	.L08073D2A
.L08073D08:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08073D28
.L08073D10:
	cmp	r2, #0
	beq	.L08073D20
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073D20:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08073D10
.L08073D28:
	adds	r5, r2, #0
.L08073D2A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073D3A
.L08073D34:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073D34
.L08073D3A:
	cmp	r0, #0
	beq	.L08073D42
	bl	func_080CFAE4
.L08073D42:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08073D4E:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x170
	strh	r0, [r1]
	ldr	r3, [sp, #0x250]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x29c]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x29c]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08073DAC
	cmp	r1, #0
	beq	.L08073D9A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073D9A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08073E7A
	.word	0xB8640000
	.word	0x0B80080F
	.byte	0x00
	.byte	0x06
.L08073DAC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x178
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x174
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x174
	cmp	r4, r0
	bhs	.L08073DCC
	adds	r1, r2, #0
.L08073DCC:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08073DEA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08073DEE
	mov	r0, r8
	bl	func_080D3378
	b	.L08073DEE
.L08073DEA:
	movs	r0, #0
	mov	r8, r0
.L08073DEE:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08073E16
.L08073DFC:
	cmp	r3, #0
	beq	.L08073E0C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073E0C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08073DFC
.L08073E16:
	adds	r5, r3, #0
	add	r0, sp, #0x178
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073E34
	cmp	r5, #0
	beq	.L08073E30
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073E30:
	adds	r5, #0x10
	b	.L08073E56
.L08073E34:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08073E54
.L08073E3C:
	cmp	r2, #0
	beq	.L08073E4C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073E4C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08073E3C
.L08073E54:
	adds	r5, r2, #0
.L08073E56:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073E66
.L08073E60:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073E60
.L08073E66:
	cmp	r0, #0
	beq	.L08073E6E
	bl	func_080CFAE4
.L08073E6E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08073E7A:
	ldr	r3, [pc, #0x58]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x17c
	strh	r1, [r0]
	ldr	r1, [sp, #0x254]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2a8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2a8]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08073EDC
	cmp	r1, #0
	beq	.L08073ECA
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073ECA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08073FAA
	.word	0xB8680000
	.word	0x0C00080F
	.byte	0x00
	.byte	0x06
.L08073EDC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x184
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x180
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x180
	cmp	r4, r0
	bhs	.L08073EFC
	adds	r1, r2, #0
.L08073EFC:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08073F1A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08073F1E
	mov	r0, r8
	bl	func_080D3378
	b	.L08073F1E
.L08073F1A:
	movs	r0, #0
	mov	r8, r0
.L08073F1E:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L08073F46
.L08073F2C:
	cmp	r3, #0
	beq	.L08073F3C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073F3C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	bne	.L08073F2C
.L08073F46:
	adds	r5, r3, #0
	add	r0, sp, #0x184
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08073F64
	cmp	r5, #0
	beq	.L08073F60
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073F60:
	adds	r5, #0x10
	b	.L08073F86
.L08073F64:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08073F84
.L08073F6C:
	cmp	r2, #0
	beq	.L08073F7C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073F7C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08073F6C
.L08073F84:
	adds	r5, r2, #0
.L08073F86:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08073F96
.L08073F90:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08073F90
.L08073F96:
	cmp	r0, #0
	beq	.L08073F9E
	bl	func_080CFAE4
.L08073F9E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08073FAA:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x188
	strh	r0, [r1]
	ldr	r3, [sp, #0x258]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x2b0]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2b0]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08074008
	cmp	r1, #0
	beq	.L08073FF6
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08073FF6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080740D6
	.word	0xB8700000
	.word	0x0D00080F
	.byte	0x00
	.byte	0x06
.L08074008:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x190
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x18c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x18c
	cmp	r4, r0
	bhs	.L08074028
	adds	r1, r2, #0
.L08074028:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08074046
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807404A
	mov	r0, r8
	bl	func_080D3378
	b	.L0807404A
.L08074046:
	movs	r0, #0
	mov	r8, r0
.L0807404A:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08074072
.L08074058:
	cmp	r3, #0
	beq	.L08074068
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074068:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08074058
.L08074072:
	adds	r5, r3, #0
	add	r0, sp, #0x190
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074090
	cmp	r5, #0
	beq	.L0807408C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807408C:
	adds	r5, #0x10
	b	.L080740B2
.L08074090:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080740B0
.L08074098:
	cmp	r2, #0
	beq	.L080740A8
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080740A8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08074098
.L080740B0:
	adds	r5, r2, #0
.L080740B2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080740C2
.L080740BC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080740BC
.L080740C2:
	cmp	r0, #0
	beq	.L080740CA
	bl	func_080CFAE4
.L080740CA:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080740D6:
	ldr	r4, [pc, #0x124]
	add	r4, sb
	ldr	r0, [r4]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C738
	cmp	r0, #0
	bne	.L0807410A
	ldr	r0, [r4]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800D1DC
	cmp	r0, #0
	bne	.L0807410A
	ldr	r0, [r4]
	movs	r3, #0xbe
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800D1E8
	cmp	r0, #0
	beq	.L0807412E
.L0807410A:
	ldr	r4, [sp, #0x208]
	ldr	r0, [r4, #0x18]
	ldr	r5, [sp, #0x20c]
	lsls	r1, r5, #6
	adds	r0, r0, r1
	adds	r0, #4
	movs	r1, #0x9f
	lsls	r1, r1, #2
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0x1a
	movs	r3, #2
	bl	func_0804E81C
	adds	r5, #2
	str	r5, [sp, #0x20c]
.L0807412E:
	ldr	r7, [pc, #0xcc]
	add	r7, sb
	ldr	r0, [r7]
	movs	r6, #0x82
	lsls	r6, r6, #3
	adds	r0, r0, r6
	bl	func_0800C738
	cmp	r0, #0
	bne	.L08074144
	b	.L08074326
.L08074144:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x20c]
	lsls	r2, r2, #6
	mov	r8, r2
	add	r0, r8
	adds	r0, #8
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #0x50
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x20c]
	lsls	r2, r3, #3
	ldr	r3, [pc, #0x94]
	ldr	r0, [pc, #0x98]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	add	r1, sp, #0x194
	movs	r5, #0xc
	movs	r6, #2
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [r0]
	ldr	r4, [pc, #0x80]
	add	r4, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [r7]
	movs	r7, #0x82
	lsls	r7, r7, #3
	adds	r0, r0, r7
	bl	func_0800C748
	adds	r2, r0, #0
	add	r1, sp, #0x198
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [r0]
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r5, r0, #0
	add	r0, sp, #8
	adds	r1, r4, #0
	ldr	r2, [pc, #0x44]
	bl	func_08008F14
	add	r2, sp, #8
	mov	sl, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	mov	r3, r8
	str	r3, [sp, #0x2dc]
	cmp	r1, r0
	beq	.L08074210
	cmp	r1, #0
	beq	.L080741EC
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080741EC:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r0, [sp, #0x20c]
	adds	r0, #2
	str	r0, [sp, #0x2d8]
	b	.L080742E4
	.word	0x058C0000
	.word	0x86380000
	.word	0x86B8084D
	.word	0x7864084D
	.word	0x62800000
	.byte	0x00
	.byte	0x06
.L08074210:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1a0
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x19c
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x19c
	cmp	r4, r0
	bhs	.L08074230
	adds	r1, r2, #0
.L08074230:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807424E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08074252
	mov	r0, r8
	bl	func_080D3378
	b	.L08074252
.L0807424E:
	movs	r0, #0
	mov	r8, r0
.L08074252:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x20c]
	adds	r4, #2
	str	r4, [sp, #0x2d8]
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	beq	.L08074280
.L08074266:
	cmp	r3, #0
	beq	.L08074276
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074276:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08074266
.L08074280:
	adds	r6, r3, #0
	add	r0, sp, #0x1a0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0807429E
	cmp	r6, #0
	beq	.L0807429A
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807429A:
	adds	r6, #0x10
	b	.L080742C0
.L0807429E:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080742BE
.L080742A6:
	cmp	r2, #0
	beq	.L080742B6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080742B6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080742A6
.L080742BE:
	adds	r6, r2, #0
.L080742C0:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080742D0
.L080742CA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080742CA
.L080742D0:
	cmp	r0, #0
	beq	.L080742D8
	bl	func_080CFAE4
.L080742D8:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080742E4:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x2dc]
	adds	r0, r0, r2
	adds	r0, #0x10
	movs	r1, #0xc5
	lsls	r1, r1, #2
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x2d8]
	str	r3, [sp, #0x20c]
	ldr	r0, [pc, #0xec]
	add	r0, sb
	ldr	r0, [r0]
	movs	r4, #0x82
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800C738
	adds	r1, r0, #0
	mov	r0, sb
	ldr	r2, [sp, #0x20c]
	bl	func_08074E7C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
.L08074326:
	ldr	r7, [pc, #0xcc]
	add	r7, sb
	ldr	r0, [r7]
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r0, r6
	bl	func_0800D1DC
	cmp	r0, #0
	bne	.L0807433C
	b	.L0807451E
.L0807433C:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x20c]
	lsls	r2, r2, #6
	mov	r8, r2
	add	r0, r8
	adds	r0, #8
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #0x54
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x20c]
	lsls	r2, r3, #3
	ldr	r3, [pc, #0x94]
	ldr	r0, [pc, #0x98]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	add	r1, sp, #0x1a4
	movs	r5, #0xc
	movs	r6, #2
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [r0]
	ldr	r4, [pc, #0x80]
	add	r4, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [r7]
	movs	r7, #0xbe
	lsls	r7, r7, #3
	adds	r0, r0, r7
	bl	func_0800D1E4
	adds	r2, r0, #0
	add	r1, sp, #0x1a8
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [r0]
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r5, r0, #0
	add	r0, sp, #8
	adds	r1, r4, #0
	ldr	r2, [pc, #0x44]
	bl	func_08008F14
	add	r2, sp, #8
	mov	sl, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	mov	r3, r8
	str	r3, [sp, #0x2dc]
	cmp	r1, r0
	beq	.L08074408
	cmp	r1, #0
	beq	.L080743E4
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080743E4:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r0, [sp, #0x20c]
	adds	r0, #2
	str	r0, [sp, #0x2d8]
	b	.L080744DC
	.word	0x058C0000
	.word	0x7AF80000
	.word	0x7B78084D
	.word	0x7B68084D
	.word	0x65800000
	.byte	0x00
	.byte	0x06
.L08074408:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1b0
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1ac
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1ac
	cmp	r4, r0
	bhs	.L08074428
	adds	r1, r2, #0
.L08074428:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08074446
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807444A
	mov	r0, r8
	bl	func_080D3378
	b	.L0807444A
.L08074446:
	movs	r0, #0
	mov	r8, r0
.L0807444A:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x20c]
	adds	r4, #2
	str	r4, [sp, #0x2d8]
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	beq	.L08074478
.L0807445E:
	cmp	r3, #0
	beq	.L0807446E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807446E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L0807445E
.L08074478:
	adds	r6, r3, #0
	add	r0, sp, #0x1b0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074496
	cmp	r6, #0
	beq	.L08074492
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074492:
	adds	r6, #0x10
	b	.L080744B8
.L08074496:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080744B6
.L0807449E:
	cmp	r2, #0
	beq	.L080744AE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080744AE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807449E
.L080744B6:
	adds	r6, r2, #0
.L080744B8:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080744C8
.L080744C2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080744C2
.L080744C8:
	cmp	r0, #0
	beq	.L080744D0
	bl	func_080CFAE4
.L080744D0:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080744DC:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x2dc]
	adds	r0, r0, r2
	adds	r0, #0x10
	movs	r1, #0xcb
	lsls	r1, r1, #2
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x2d8]
	str	r3, [sp, #0x20c]
	ldr	r0, [pc, #0xec]
	add	r0, sb
	ldr	r0, [r0]
	movs	r4, #0xbe
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800D1DC
	adds	r1, r0, #0
	mov	r0, sb
	ldr	r2, [sp, #0x20c]
	bl	func_08074E7C
	ldr	r5, [sp, #0x20c]
	adds	r5, #2
	str	r5, [sp, #0x20c]
.L0807451E:
	ldr	r7, [pc, #0xcc]
	add	r7, sb
	ldr	r0, [r7]
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r0, r6
	bl	func_0800D1E8
	cmp	r0, #0
	bne	.L08074534
	b	.L08074716
.L08074534:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x20c]
	lsls	r2, r2, #6
	mov	r8, r2
	add	r0, r8
	adds	r0, #8
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #0x58
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x20c]
	lsls	r2, r3, #3
	ldr	r3, [pc, #0x94]
	ldr	r0, [pc, #0x98]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	add	r1, sp, #0x1b4
	movs	r5, #0xc
	movs	r6, #2
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [r0]
	ldr	r4, [pc, #0x80]
	add	r4, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [r7]
	movs	r7, #0xbe
	lsls	r7, r7, #3
	adds	r0, r0, r7
	bl	func_0800D1F0
	adds	r2, r0, #0
	add	r1, sp, #0x1b8
	adds	r0, r1, #0
	strh	r5, [r0]
	strh	r6, [r1, #2]
	ldr	r0, [r0]
	str	r2, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r5, r0, #0
	add	r0, sp, #8
	adds	r1, r4, #0
	ldr	r2, [pc, #0x44]
	bl	func_08008F14
	add	r2, sp, #8
	mov	sl, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	mov	r3, r8
	str	r3, [sp, #0x2dc]
	cmp	r1, r0
	beq	.L08074600
	cmp	r1, #0
	beq	.L080745DC
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080745DC:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r0, [sp, #0x20c]
	adds	r0, #2
	str	r0, [sp, #0x2d8]
	b	.L080746D4
	.word	0x058C0000
	.word	0x91B80000
	.word	0x9238084D
	.word	0x7E6C084D
	.word	0x68800000
	.byte	0x00
	.byte	0x06
.L08074600:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1c0
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1bc
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1bc
	cmp	r4, r0
	bhs	.L08074620
	adds	r1, r2, #0
.L08074620:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807463E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08074642
	mov	r0, r8
	bl	func_080D3378
	b	.L08074642
.L0807463E:
	movs	r0, #0
	mov	r8, r0
.L08074642:
	adds	r6, r0, #0
	str	r6, [sp, #0x2ec]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x20c]
	adds	r4, #2
	str	r4, [sp, #0x2d8]
	ldr	r6, [sp, #0x2e8]
	cmp	r2, r6
	beq	.L08074670
.L08074656:
	cmp	r3, #0
	beq	.L08074666
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074666:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08074656
.L08074670:
	adds	r6, r3, #0
	add	r0, sp, #0x1c0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0807468E
	cmp	r6, #0
	beq	.L0807468A
	adds	r0, r6, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807468A:
	adds	r6, #0x10
	b	.L080746B0
.L0807468E:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080746AE
.L08074696:
	cmp	r2, #0
	beq	.L080746A6
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080746A6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08074696
.L080746AE:
	adds	r6, r2, #0
.L080746B0:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080746C0
.L080746BA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080746BA
.L080746C0:
	cmp	r0, #0
	beq	.L080746C8
	bl	func_080CFAE4
.L080746C8:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080746D4:
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	ldr	r2, [sp, #0x2dc]
	adds	r0, r0, r2
	adds	r0, #0x10
	movs	r1, #0xd1
	lsls	r1, r1, #2
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	ldr	r3, [sp, #0x2d8]
	str	r3, [sp, #0x20c]
	ldr	r0, [pc, #0x78]
	add	r0, sb
	ldr	r0, [r0]
	movs	r4, #0xbe
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800D1E8
	adds	r1, r0, #0
	mov	r0, sb
	ldr	r2, [sp, #0x20c]
	bl	func_08074E7C
	ldr	r5, [sp, #0x20c]
	adds	r5, #3
	str	r5, [sp, #0x20c]
.L08074716:
	ldr	r3, [pc, #0x5c]
	movs	r1, #0x1a
	movs	r2, #2
	add	r0, sp, #0x1c4
	strh	r1, [r0]
	ldr	r6, [sp, #0x25c]
	strh	r2, [r6, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x2b8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r7, sb
	ldr	r0, [r7]
	bl	func_08008918
	movs	r3, #0xd0
	lsls	r3, r3, #3
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2b8]
	ldr	r2, [pc, #0x30]
	bl	func_08008F14
	add	r0, sp, #8
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807477C
	cmp	r1, #0
	beq	.L08074766
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074766:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807484A
	.word	0x058C0000
	.word	0xB8740000
	.word	0x5600080F
	.byte	0x00
	.byte	0x06
.L0807477C:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1cc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x2e8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1c8
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1c8
	cmp	r4, r0
	bhs	.L0807479C
	adds	r1, r2, #0
.L0807479C:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080747BA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080747BE
	mov	r0, r8
	bl	func_080D3378
	b	.L080747BE
.L080747BA:
	movs	r0, #0
	mov	r8, r0
.L080747BE:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	beq	.L080747E6
.L080747CC:
	cmp	r3, #0
	beq	.L080747DC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080747DC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x2e8]
	cmp	r2, r0
	bne	.L080747CC
.L080747E6:
	adds	r5, r3, #0
	add	r0, sp, #0x1cc
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074804
	cmp	r5, #0
	beq	.L08074800
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074800:
	adds	r5, #0x10
	b	.L08074826
.L08074804:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08074824
.L0807480C:
	cmp	r2, #0
	beq	.L0807481C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807481C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807480C
.L08074824:
	adds	r5, r2, #0
.L08074826:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08074836
.L08074830:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08074830
.L08074836:
	cmp	r0, #0
	beq	.L0807483E
	bl	func_080CFAE4
.L0807483E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807484A:
	ldr	r3, [pc, #0x58]
	movs	r1, #4
	movs	r2, #2
	add	r0, sp, #0x1d0
	strh	r1, [r0]
	ldr	r1, [sp, #0x260]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x274]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x274]
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080748AC
	cmp	r1, #0
	beq	.L0807489A
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807489A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807497A
	.word	0xB8900000
	.word	0x0D80080F
	.byte	0x00
	.byte	0x06
.L080748AC:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1d8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1d4
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1d4
	cmp	r4, r0
	bhs	.L080748CC
	adds	r1, r2, #0
.L080748CC:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080748EA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080748EE
	mov	r0, r8
	bl	func_080D3378
	b	.L080748EE
.L080748EA:
	movs	r0, #0
	mov	r8, r0
.L080748EE:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L08074916
.L080748FC:
	cmp	r3, #0
	beq	.L0807490C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807490C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	bne	.L080748FC
.L08074916:
	adds	r5, r3, #0
	add	r0, sp, #0x1d8
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074934
	cmp	r5, #0
	beq	.L08074930
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074930:
	adds	r5, #0x10
	b	.L08074956
.L08074934:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08074954
.L0807493C:
	cmp	r2, #0
	beq	.L0807494C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807494C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807493C
.L08074954:
	adds	r5, r2, #0
.L08074956:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08074966
.L08074960:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08074960
.L08074966:
	cmp	r0, #0
	beq	.L0807496E
	bl	func_080CFAE4
.L0807496E:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807497A:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x1dc
	strh	r0, [r1]
	ldr	r3, [sp, #0x264]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x288]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x288]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080749D8
	cmp	r1, #0
	beq	.L080749C6
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080749C6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08074AA6
	.word	0xB8980000
	.word	0x0E80080F
	.byte	0x00
	.byte	0x06
.L080749D8:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1e4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1e0
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1e0
	cmp	r4, r0
	bhs	.L080749F8
	adds	r1, r2, #0
.L080749F8:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08074A16
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08074A1A
	mov	r0, r8
	bl	func_080D3378
	b	.L08074A1A
.L08074A16:
	movs	r0, #0
	mov	r8, r0
.L08074A1A:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08074A42
.L08074A28:
	cmp	r3, #0
	beq	.L08074A38
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074A38:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08074A28
.L08074A42:
	adds	r5, r3, #0
	add	r0, sp, #0x1e4
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074A60
	cmp	r5, #0
	beq	.L08074A5C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074A5C:
	adds	r5, #0x10
	b	.L08074A82
.L08074A60:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08074A80
.L08074A68:
	cmp	r2, #0
	beq	.L08074A78
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074A78:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08074A68
.L08074A80:
	adds	r5, r2, #0
.L08074A82:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08074A92
.L08074A8C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08074A8C
.L08074A92:
	cmp	r0, #0
	beq	.L08074A9A
	bl	func_080CFAE4
.L08074A9A:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08074AA6:
	ldr	r7, [pc, #0xe0]
	add	r7, sb
	ldr	r0, [r7]
	ldr	r1, [pc, #0xdc]
	adds	r0, r0, r1
	bl	func_0800E95C
	cmp	r0, #0
	beq	.L08074B30
	ldr	r2, [sp, #0x208]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x20c]
	lsls	r1, r3, #6
	adds	r0, r0, r1
	adds	r0, #4
	movs	r1, #0xac
	lsls	r1, r1, #2
	movs	r6, #0
	str	r6, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #0x1a
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x20c]
	adds	r4, #2
	str	r4, [sp, #0x20c]
	ldr	r1, [sp, #0x208]
	ldr	r0, [r1, #0x18]
	lsls	r4, r4, #6
	adds	r0, r0, r4
	adds	r0, #0x20
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x6c
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [r7]
	ldr	r2, [pc, #0x90]
	adds	r0, r0, r2
	bl	func_0800E95C
	ldr	r3, [sp, #0x208]
	ldr	r1, [r3, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r7, [sp, #0x208]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x74
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0x20c]
	adds	r0, #3
	str	r0, [sp, #0x20c]
.L08074B30:
	ldr	r3, [pc, #0x5c]
	movs	r1, #0x18
	movs	r2, #2
	add	r0, sp, #0x1e8
	strh	r1, [r0]
	ldr	r1, [sp, #0x268]
	strh	r2, [r1, #2]
	ldr	r0, [r0]
	str	r3, [sp]
	ldr	r1, [sp, #0x294]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_08008918
	movs	r3, #0xc0
	lsls	r3, r3, #3
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x294]
	ldr	r2, [pc, #0x34]
	bl	func_08008F14
	add	r3, sp, #8
	mov	sl, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08074B98
	cmp	r1, #0
	beq	.L08074B80
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074B80:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08074C66
	.word	0x0000058C
	.word	0x00001BD8
	.word	0x080FB89C
	.word	0x06005C80
.L08074B98:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1f0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x2e8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1ec
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1ec
	cmp	r4, r0
	bhs	.L08074BB8
	adds	r1, r2, #0
.L08074BB8:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08074BD6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08074BDA
	mov	r0, r8
	bl	func_080D3378
	b	.L08074BDA
.L08074BD6:
	movs	r0, #0
	mov	r8, r0
.L08074BDA:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2e8]
	cmp	r2, r4
	beq	.L08074C02
.L08074BE8:
	cmp	r3, #0
	beq	.L08074BF8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074BF8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	bne	.L08074BE8
.L08074C02:
	adds	r5, r3, #0
	add	r0, sp, #0x1f0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074C20
	cmp	r5, #0
	beq	.L08074C1C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074C1C:
	adds	r5, #0x10
	b	.L08074C42
.L08074C20:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08074C40
.L08074C28:
	cmp	r2, #0
	beq	.L08074C38
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074C38:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08074C28
.L08074C40:
	adds	r5, r2, #0
.L08074C42:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08074C52
.L08074C4C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08074C4C
.L08074C52:
	cmp	r0, #0
	beq	.L08074C5A
	bl	func_080CFAE4
.L08074C5A:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r1, [sp, #0x2ec]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08074C66:
	ldr	r2, [pc, #0x54]
	movs	r0, #2
	add	r1, sp, #0x1f4
	strh	r0, [r1]
	ldr	r3, [sp, #0x26c]
	strh	r0, [r3, #2]
	ldr	r0, [r1]
	str	r2, [sp]
	ldr	r1, [sp, #0x2cc]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r4, sb
	ldr	r0, [r4]
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #8
	ldr	r1, [sp, #0x2cc]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r5, sp, #8
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08074CC4
	cmp	r1, #0
	beq	.L08074CB2
	adds	r0, r1, #0
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074CB2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08074D92
	.word	0xB7940000
	.word	0x0F00080F
	.byte	0x00
	.byte	0x06
.L08074CC4:
	str	r1, [sp, #0x2e8]
	movs	r0, #1
	add	r1, sp, #0x1fc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0x2e8]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x1f8
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x1f8
	cmp	r4, r0
	bhs	.L08074CE4
	adds	r1, r2, #0
.L08074CE4:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08074D02
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08074D06
	mov	r0, r8
	bl	func_080D3378
	b	.L08074D06
.L08074D02:
	movs	r0, #0
	mov	r8, r0
.L08074D06:
	adds	r5, r0, #0
	str	r5, [sp, #0x2ec]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x2e8]
	cmp	r2, r5
	beq	.L08074D2E
.L08074D14:
	cmp	r3, #0
	beq	.L08074D24
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074D24:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x2e8]
	cmp	r2, r7
	bne	.L08074D14
.L08074D2E:
	adds	r5, r3, #0
	add	r0, sp, #0x1fc
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08074D4C
	cmp	r5, #0
	beq	.L08074D48
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074D48:
	adds	r5, #0x10
	b	.L08074D6E
.L08074D4C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08074D6C
.L08074D54:
	cmp	r2, #0
	beq	.L08074D64
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074D64:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08074D54
.L08074D6C:
	adds	r5, r2, #0
.L08074D6E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08074D7E
.L08074D78:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08074D78
.L08074D7E:
	cmp	r0, #0
	beq	.L08074D86
	bl	func_080CFAE4
.L08074D86:
	ldr	r0, [sp, #0x2ec]
	add	r0, r8
	ldr	r7, [sp, #0x2ec]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08074D92:
	ldr	r7, [pc, #0xd8]
	add	r7, sb
	ldr	r0, [r7]
	ldr	r1, [pc, #0xd4]
	adds	r0, r0, r1
	bl	func_0800E968
	cmp	r0, #0
	beq	.L08074E40
	ldr	r2, [sp, #0x208]
	ldr	r0, [r2, #0x18]
	ldr	r3, [sp, #0x20c]
	lsls	r1, r3, #6
	adds	r0, r0, r1
	adds	r0, #8
	movs	r1, #0xb9
	lsls	r1, r1, #2
	movs	r6, #0
	str	r6, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #0x18
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x18]
	add	r0, sp, #0x200
	ldr	r3, [r4, #0xc]
	add	r1, sp, #0x18
	ldr	r2, [pc, #0xa4]
	bl	func_080D30D0
	add	r0, sp, #0x200
	ldr	r0, [r0]
	ldrh	r2, [r0]
	add	r0, sp, #0x78
	ldr	r3, [r4, #0x10]
	add	r1, sp, #0x18
	bl	func_080D30D0
	add	r1, sp, #0x78
	adds	r0, r1, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r4, [sp, #0x20c]
	lsls	r2, r4, #3
	ldr	r3, [sp, #0x80]
	add	r0, sp, #0x88
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, sb
	movs	r1, #0x10
	bl	func_08074F90
	adds	r4, #2
	str	r4, [sp, #0x20c]
	ldr	r0, [r7]
	ldr	r7, [pc, #0x68]
	adds	r0, r0, r7
	bl	func_0800E968
	ldr	r2, [sp, #0x208]
	ldr	r1, [r2, #0x18]
	lsls	r4, r4, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r5, [sp]
	movs	r3, #0
	bl	func_0804EB50
	ldr	r3, [sp, #0x208]
	ldr	r0, [r3, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	str	r6, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x78
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r4, [sp, #0x20c]
	adds	r4, #3
	str	r4, [sp, #0x20c]
.L08074E40:
	mov	r5, sb
	ldr	r0, [r5, #4]
	ldr	r6, [sp, #0x20c]
	lsls	r1, r6, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #0x48]
	str	r0, [sp, #0x18]
	mov	r0, sb
	movs	r3, #0xbc
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000058C
	.word	0x00001BD8
	.word	0x0000086B
	.word	0x080E4E68
	.size func_08071F34, .-func_08071F34

@ ------------------------------------------------------------
@ func_08074E7C  @ ROM 0x074E7C  (264 bytes, 123 ins)  [Stan: func_08075220 @ 08075220]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08074E7C
	.type func_08074E7C, %function
func_08074E7C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	mov	sb, r1
	mov	sl, r2
	movs	r7, #0x1a
	ldr	r0, [r0, #4]
	mov	r8, r0
	cmp	r1, #0
	beq	.L08074F74
	mov	r0, sb
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r6, r0, #0
	cmp	r6, #0
	beq	.L08074EDA
	mov	r1, r8
	ldr	r0, [r1, #0x18]
	mov	r1, sl
	lsls	r5, r1, #6
	adds	r0, r0, r5
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x68
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, r8
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	adds	r1, #0x32
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_0804EB50
	movs	r7, #0x16
.L08074EDA:
	mov	r0, sb
	movs	r1, #0x1e
	bl	func_080D0692
	adds	r6, r0, #0
	movs	r0, #3
	ands	r6, r0
	cmp	r6, #0
	beq	.L08074F2A
	subs	r7, #4
	mov	r1, r8
	ldr	r0, [r1, #0x18]
	mov	r1, sl
	lsls	r5, r1, #6
	adds	r0, r0, r5
	lsls	r1, r7, #1
	adds	r0, r0, r1
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x60
	movs	r2, #4
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, r8
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	subs	r0, r7, #1
	lsls	r0, r0, #1
	adds	r1, r1, r0
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_0804EB50
	subs	r7, #2
.L08074F2A:
	mov	r0, sb
	movs	r1, #0x78
	bl	func_080D0692
	adds	r6, r0, #0
	cmp	r6, #0
	beq	.L08074F74
	subs	r7, #2
	mov	r1, r8
	ldr	r0, [r1, #0x18]
	mov	r1, sl
	lsls	r5, r1, #6
	adds	r0, r0, r5
	lsls	r1, r7, #1
	adds	r0, r0, r1
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x5c
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, r8
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	subs	r0, r7, #1
	lsls	r0, r0, #1
	adds	r1, r1, r0
	movs	r2, #0x90
	lsls	r2, r2, #1
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_0804EB50
.L08074F74:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08074E7C, .-func_08074E7C

@ ------------------------------------------------------------
@ func_08074F84  @ ROM 0x074F84  (12 bytes, 5 ins)  [Stan: func_08075328 @ 08075328]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08074F84
	.type func_08074F84, %function
func_08074F84:
	push	{lr}
	bl	func_08070900
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_08074F84, .-func_08074F84

@ ------------------------------------------------------------
@ func_08074F90  @ ROM 0x074F90  (282 bytes, 135 ins)  [Stan: func_08075334 @ 08075334]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08074F90
	.type func_08074F90, %function
func_08074F90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	ldr	r4, [sp, #0x3c]
	str	r1, [sp, #4]
	mov	r1, sp
	strh	r2, [r1]
	str	r3, [sp, #8]
	str	r4, [sp, #0xc]
	ldr	r1, [pc, #0x24]
	adds	r5, r0, r1
	mov	sb, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08074FD4
	cmp	r1, #0
	beq	.L08074FC6
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08074FC6:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0807509A
	.word	0x05940000
	.byte	0x00
	.byte	0x00
.L08074FD4:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r1, [r5]
	mov	r6, sl
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L08074FEE
	adds	r0, r2, #0
.L08074FEE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807500E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807500A
	mov	r0, r8
	bl	func_080D3378
.L0807500A:
	ldr	r1, [r5]
	b	.L08075012
.L0807500E:
	movs	r0, #0
	mov	r8, r0
.L08075012:
	adds	r4, r0, #0
	str	r4, [sp, #0x18]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L08075036
.L0807501E:
	cmp	r3, #0
	beq	.L0807502E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807502E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0807501E
.L08075036:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L08075052
	cmp	r4, #0
	beq	.L0807504E
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807504E:
	adds	r4, #0x10
	b	.L08075074
.L08075052:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08075072
.L0807505A:
	cmp	r2, #0
	beq	.L0807506A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807506A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807505A
.L08075072:
	adds	r4, r2, #0
.L08075074:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08075084
.L0807507E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0807507E
.L08075084:
	cmp	r1, #0
	beq	.L0807508E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0807508E:
	ldr	r0, [sp, #0x18]
	add	r0, r8
	ldr	r1, [sp, #0x18]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0807509A:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08074F90, .-func_08074F90

@ ------------------------------------------------------------
@ func_080750AC  @ ROM 0x0750AC  (68 bytes, 32 ins)  [Stan: func_08075450 @ 08075450]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080750AC
	.type func_080750AC, %function
func_080750AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	mov	r8, r0
	adds	r7, r1, #0
	movs	r5, #0
	movs	r6, #0
	movs	r4, #0
.L080750BC:
	ldr	r0, [pc, #0x30]
	add	r0, r8
	ldr	r0, [r0]
	ldr	r1, [pc, #0x30]
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0809FD54
	cmp	r0, #0
	beq	.L080750DE
	adds	r1, r7, #0
	bl	func_0809E0C0
	cmp	r5, r0
	bhs	.L080750DE
	adds	r6, r4, #0
	adds	r5, r0, #0
.L080750DE:
	adds	r4, #1
	cmp	r4, #6
	ble	.L080750BC
	adds	r0, r6, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000058C
	.word	0x00001CD4
	.size func_080750AC, .-func_080750AC

@ ------------------------------------------------------------
@ func_080750F8  @ ROM 0x0750F8  (182 bytes, 77 ins)  [Stan: func_0807549C @ 0807549C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080750F8
	.type func_080750F8, %function
func_080750F8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	movs	r0, #0
	str	r0, [sp]
	cmp	r1, #1
	beq	.L08075130
	cmp	r1, #1
	bgt	.L08075110
	cmp	r1, #0
	beq	.L08075116
	b	.L08075180
.L08075110:
	cmp	r1, #2
	beq	.L0807514C
	b	.L08075180
.L08075116:
	ldr	r0, [pc, #0x14]
	bl	func_080005D4
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r1, r4, r2
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	func_08070A40
	b	.L08075160
	.word	0x000042FC
.L08075130:
	ldr	r0, [pc, #0x14]
	bl	func_080005D4
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r1, r4, r2
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	func_08071014
	b	.L08075160
	.word	0x49940000
	.byte	0x00
	.byte	0x00
.L0807514C:
	ldr	r0, [pc, #0x60]
	bl	func_080005D4
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r1, r4, r2
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	func_08071F34
.L08075160:
	mov	r6, sp
	adds	r5, r0, #0
	ldr	r1, [sp]
	cmp	r5, r1
	beq	.L0807517E
	cmp	r1, #0
	beq	.L0807517E
	ldr	r2, [pc, #0x44]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807517E:
	str	r5, [r6]
.L08075180:
	ldr	r0, [sp]
	movs	r1, #0
	str	r1, [sp]
	str	r0, [sp, #4]
	add	r1, sp, #4
	adds	r0, r4, #0
	bl	func_080767F4
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080751A6
	ldr	r2, [pc, #0x1c]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080751A6:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000816C
	.word	0x000005B4
	.size func_080750F8, .-func_080750F8

@ ------------------------------------------------------------
@ func_080751B8  @ ROM 0x0751B8  (144 bytes, 68 ins)  [Stan: func_0807555C @ 0807555C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080751B8
	.type func_080751B8, %function
func_080751B8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r0, r0, r6
	mov	r8, r0
	movs	r1, #0xbc
	lsls	r1, r1, #1
	adds	r5, r6, r1
	ldr	r4, [r5]
	lsls	r4, r4, #3
	adds	r4, #4
	add	r4, r8
	adds	r0, r6, #0
	bl	func_0807684C
	strh	r0, [r4, #4]
	adds	r0, r6, #0
	bl	func_080767C4
	cmp	r7, #0
	beq	.L080751F0
	cmp	r7, #1
	beq	.L08075202
	b	.L08075210
.L080751F0:
	ldr	r0, [r5]
	adds	r0, #1
	str	r0, [r5]
	mov	r2, r8
	ldr	r1, [r2]
	cmp	r0, r1
	bne	.L08075210
	str	r7, [r5]
	b	.L08075210
.L08075202:
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L0807520C
	mov	r1, r8
	ldr	r0, [r1]
.L0807520C:
	subs	r0, #1
	str	r0, [r5]
.L08075210:
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r4, r6, r2
	movs	r0, #0xbc
	lsls	r0, r0, #1
	adds	r5, r6, r0
	ldr	r0, [r5]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r4, r0
	ldr	r1, [r0]
	adds	r0, r6, #0
	bl	func_080750F8
	ldr	r0, [r5]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r4, r4, r0
	movs	r2, #4
	ldrsh	r1, [r4, r2]
	adds	r0, r6, #0
	bl	func_08076840
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080751B8, .-func_080751B8

@ ------------------------------------------------------------
@ func_08075248  @ ROM 0x075248  (44 bytes, 20 ins)  [Stan: func_080755EC @ 080755EC]
@   refs: 0x080E6F7C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075248
	.type func_08075248, %function
func_08075248:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xbe
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080707CC
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6F7C
	.size func_08075248, .-func_08075248

@ ------------------------------------------------------------
@ func_08075278  @ ROM 0x075278  (60 bytes, 27 ins)  [Stan: func_0807561C @ 0807561C]
@   refs: 0x080E6F7C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075278
	.type func_08075278, %function
func_08075278:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08075294
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08075294:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080752A6
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080752A6:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6F7C
	.size func_08075278, .-func_08075278

@ ------------------------------------------------------------
@ func_080752B8  @ ROM 0x0752B8  (28 bytes, 13 ins)  [Stan: func_0807565C @ 0807565C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080752B8
	.type func_080752B8, %function
func_080752B8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08076600
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB081B510
	.word	0x691B689C
	.word	0x1C239300
	.word	0xFE56F7FF
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0xB081B510
	.word	0x4B0500DC
	.word	0x682318E4
	.word	0x94006864
	.word	0xFE48F7FF
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0x080FB8B8
	.size func_080752B8, .-func_080752B8

@ ------------------------------------------------------------
@ func_0807530C  @ ROM 0x07530C  (28 bytes, 12 ins)  [Stan: func_080756B0 @ 080756B0]
@   refs: 0x080E6F8C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807530C
	.type func_0807530C, %function
func_0807530C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #4]
	movs	r0, #0x28
	bl	func_080005D4
	bl	func_080E2568
	str	r0, [r4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6F8C
	.size func_0807530C, .-func_0807530C

@ ------------------------------------------------------------
@ func_0807532C  @ ROM 0x07532C  (280 bytes, 126 ins)  [Stan: func_080756D0 @ 080756D0]
@   refs: 0x080E6F8C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807532C
	.type func_0807532C, %function
func_0807532C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	mov	r8, r0
	mov	sl, r1
	ldr	r0, [pc, #0x14]
	mov	r1, r8
	str	r0, [r1, #4]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L08075424
	adds	r5, r0, #0
	ldr	r0, [r5, #8]
	ldr	r1, [r0, #8]
	str	r1, [sp]
	str	r0, [sp, #4]
	b	.L0807536C
	.word	0x080E6F8C
.L08075358:
	ldr	r0, [sp]
	ldr	r1, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_08007C30
	ldr	r0, [sp]
	bl	func_080E22C8
	str	r0, [sp]
	ldr	r1, [sp, #4]
.L0807536C:
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08075358
	adds	r0, r5, #0
	adds	r0, #0x18
	ldr	r1, [r0, #4]
	ldr	r2, [r1, #8]
	str	r2, [sp, #8]
	str	r1, [sp, #0xc]
	eors	r2, r1
	rsbs	r1, r2, #0
	orrs	r1, r2
	adds	r2, r5, #4
	mov	sb, r2
	adds	r7, r0, #0
	adds	r6, r5, #0
	adds	r6, #0x14
	cmp	r1, #0
	bge	.L080753B4
.L08075396:
	ldr	r0, [sp, #8]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080073E8
	ldr	r0, [sp, #8]
	bl	func_080E22C8
	str	r0, [sp, #8]
	ldr	r2, [sp, #0xc]
	eors	r2, r0
	rsbs	r1, r2, #0
	orrs	r1, r2
	cmp	r1, #0
	blt	.L08075396
.L080753B4:
	adds	r4, r7, #0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L080753D6
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	adds	r0, r4, #0
	bl	func_080E2328
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	movs	r1, #0
	str	r1, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	str	r1, [r4, #8]
.L080753D6:
	ldr	r0, [r7, #4]
	cmp	r0, #0
	beq	.L080753E0
	bl	func_080CFAE4
.L080753E0:
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_0800718C
	mov	r4, sb
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L0807540A
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	adds	r0, r4, #0
	bl	func_080E22FC
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	movs	r1, #0
	str	r1, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	str	r1, [r4, #8]
.L0807540A:
	mov	r1, sb
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L08075416
	bl	func_080CFAE4
.L08075416:
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	func_08000608
.L08075424:
	movs	r0, #1
	mov	r2, sl
	ands	r0, r2
	cmp	r0, #0
	beq	.L08075434
	mov	r0, r8
	bl	func_08000608
.L08075434:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0807532C, .-func_0807532C

@ ------------------------------------------------------------
@ func_08075444  @ ROM 0x075444  (550 bytes, 251 ins)  [Stan: func_080757E8 @ 080757E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075444
	.type func_08075444, %function
func_08075444:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x38
	ldr	r0, [r0]
	mov	sb, r0
	ldr	r0, [r1, #8]
	str	r0, [sp, #0x24]
	ldr	r2, [r1, #0x10]
	str	r2, [sp, #0x28]
	ldr	r7, [r1]
	movs	r0, #0
	cmp	r7, #0
	beq	.L08075466
	ldrh	r0, [r1, #4]
.L08075466:
	lsls	r0, r0, #3
	adds	r0, r7, r0
	str	r0, [sp, #0x2c]
	cmp	r7, r0
	bne	.L08075472
	b	.L0807565A
.L08075472:
	ldr	r1, [pc, #0x5c]
	ldrb	r0, [r7, #1]
	lsrs	r0, r0, #6
	cmp	r0, #0
	beq	.L0807547E
	ldr	r1, [pc, #0x54]
.L0807547E:
	ldrb	r0, [r7, #3]
	lsrs	r0, r0, #6
	lsls	r0, r0, #2
	adds	r6, r1, #0
	lsrs	r6, r0
	movs	r0, #0xf
	ands	r6, r0
	ldrh	r0, [r7, #4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x11
	ldr	r2, [sp, #0x24]
	adds	r1, r2, r0
	str	r1, [sp, #0x1c]
	mov	r5, sp
	mov	r0, sb
	adds	r0, #4
	ldr	r3, [r0, #4]
	ldr	r2, [r3, #4]
	mov	r8, r0
	movs	r0, #0x18
	add	r0, sb
	mov	sl, r0
	mov	r0, sp
	adds	r0, #0x20
	str	r0, [sp, #0x30]
	adds	r0, r7, #0
	adds	r0, #8
	str	r0, [sp, #0x34]
	cmp	r2, #0
	beq	.L080754DE
	adds	r4, r1, #0
.L080754BC:
	movs	r1, #0
	ldr	r0, [r2, #0x10]
	cmp	r0, r4
	bhs	.L080754C6
	movs	r1, #1
.L080754C6:
	cmp	r1, #0
	bne	.L080754D8
	adds	r3, r2, #0
	ldr	r2, [r3, #8]
	b	.L080754DA
	.word	0x53216420
	.word	0x00005321
.L080754D8:
	ldr	r2, [r2, #0xc]
.L080754DA:
	cmp	r2, #0
	bne	.L080754BC
.L080754DE:
	str	r3, [r5]
	movs	r3, #0
	mov	r1, r8
	ldr	r0, [r1, #4]
	str	r0, [sp, #4]
	movs	r2, #0
	ldr	r1, [sp]
	cmp	r1, r0
	bne	.L080754F2
	movs	r2, #1
.L080754F2:
	cmp	r2, #0
	bne	.L080754FE
	ldr	r1, [r1, #0x10]
	ldr	r0, [sp, #0x1c]
	cmp	r1, r0
	beq	.L08075500
.L080754FE:
	movs	r3, #1
.L08075500:
	cmp	r3, #0
	beq	.L08075544
	mov	r0, sb
	adds	r1, r6, #0
	bl	func_08007B5C
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L080755B2
	ldr	r1, [sp]
	str	r1, [sp, #0xc]
	ldr	r0, [sp, #0x1c]
	str	r0, [sp, #0x10]
	str	r5, [sp, #0x14]
	str	r1, [sp, #0x18]
	add	r0, sp, #8
	mov	r1, r8
	add	r2, sp, #0x18
	add	r3, sp, #0x10
	bl	func_080E1BE4
	ldr	r4, [sp, #0x1c]
	mov	r0, sb
	adds	r1, r5, #0
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r2, [pc, #4]
	adds	r1, r1, r2
	b	.L0807557A
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08075544:
	ldr	r0, [sp]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_08007DC0
	cmp	r0, r6
	bhs	.L080755B2
	ldr	r0, [sp]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_08007C30
	mov	r0, sb
	adds	r1, r6, #0
	bl	func_08007B5C
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L0807558C
	ldr	r4, [sp, #0x1c]
	mov	r0, sb
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x10]
	adds	r1, r1, r0
.L0807557A:
	movs	r2, #0x20
	lsls	r2, r6
	adds	r0, r4, #0
	bl	func_08008E6C
	b	.L080755B2
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L0807558C:
	ldr	r0, [sp]
	str	r0, [sp, #8]
	str	r0, [sp, #0xc]
	mov	r1, r8
	ldr	r3, [r1, #4]
	adds	r1, r3, #4
	adds	r2, r3, #0
	adds	r2, #8
	adds	r3, #0xc
	bl	func_080E1D9C
	cmp	r0, #0
	beq	.L080755AA
	bl	func_080CFAE4
.L080755AA:
	mov	r2, r8
	ldr	r0, [r2, #8]
	subs	r0, #1
	str	r0, [r2, #8]
.L080755B2:
	ldrb	r0, [r7, #5]
	lsrs	r0, r0, #4
	lsls	r0, r0, #5
	ldr	r1, [sp, #0x28]
	adds	r0, r1, r0
	str	r0, [sp, #0x20]
	mov	r5, sp
	mov	r2, sl
	ldr	r3, [r2, #4]
	ldr	r1, [r3, #4]
	cmp	r1, #0
	beq	.L080755E8
	ldr	r0, [sp, #0x30]
	ldr	r4, [r0]
.L080755CE:
	movs	r2, #0
	ldr	r0, [r1, #0x10]
	cmp	r0, r4
	bhs	.L080755D8
	movs	r2, #1
.L080755D8:
	cmp	r2, #0
	bne	.L080755E2
	adds	r3, r1, #0
	ldr	r1, [r3, #8]
	b	.L080755E4
.L080755E2:
	ldr	r1, [r1, #0xc]
.L080755E4:
	cmp	r1, #0
	bne	.L080755CE
.L080755E8:
	str	r3, [r5]
	movs	r3, #0
	mov	r1, sl
	ldr	r0, [r1, #4]
	str	r0, [sp, #4]
	movs	r2, #0
	ldr	r1, [sp]
	cmp	r1, r0
	bne	.L080755FC
	movs	r2, #1
.L080755FC:
	cmp	r2, #0
	bne	.L08075608
	ldr	r1, [r1, #0x10]
	ldr	r0, [sp, #0x20]
	cmp	r1, r0
	beq	.L0807560A
.L08075608:
	movs	r3, #1
.L0807560A:
	cmp	r3, #0
	beq	.L08075650
	mov	r6, sb
	adds	r6, #0x14
	adds	r0, r6, #0
	bl	func_08007374
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L08075650
	ldr	r1, [sp]
	str	r1, [sp, #0xc]
	ldr	r0, [sp, #0x20]
	str	r0, [sp, #0x10]
	str	r5, [sp, #0x14]
	str	r1, [sp, #0x18]
	add	r0, sp, #8
	mov	r1, sl
	add	r2, sp, #0x18
	add	r3, sp, #0x10
	bl	func_080E2110
	ldr	r4, [sp, #0x20]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080074C8
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r2, [pc, #0x24]
	adds	r1, r1, r2
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
.L08075650:
	ldr	r7, [sp, #0x34]
	ldr	r0, [sp, #0x2c]
	cmp	r7, r0
	beq	.L0807565A
	b	.L08075472
.L0807565A:
	add	sp, #0x38
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x05000200
	.word	0xB081B5F0
	.word	0x91006805
	.word	0x466F1D2E
	.word	0x68626874
	.word	0xD00B2A00
	.word	0x69102300
	.word	0xD2004288
	.word	0x2B002301
	.word	0x1C14D102
	.word	0xE7F368A2
	.word	0xE7F168D2
	.word	0x429C6873
	.word	0x2200D007
	.word	0x69206839
	.word	0xD2004281
	.word	0x2A002201
	.word	0x1C1CD000
	.word	0x406168A9
	.word	0x43084248
	.word	0xDA042800
	.word	0x1C286961
	.word	0xFB46F792
	.word	0x2001E001
	.word	0xB0014240
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_08075444, .-func_08075444

@ ------------------------------------------------------------
@ func_080756D8  @ ROM 0x0756D8  (106 bytes, 52 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080756D8
	.type func_080756D8, %function
func_080756D8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	ldr	r5, [r0]
	str	r1, [sp]
	adds	r6, r5, #0
	adds	r6, #0x18
	mov	r7, sp
	ldr	r4, [r6, #4]
	ldr	r2, [r4, #4]
.L080756EA:
	cmp	r2, #0
	beq	.L08075706
	movs	r3, #0
	ldr	r0, [r2, #0x10]
	cmp	r0, r1
	bhs	.L080756F8
	movs	r3, #1
.L080756F8:
	cmp	r3, #0
	bne	.L08075702
	adds	r4, r2, #0
	ldr	r2, [r4, #8]
	b	.L080756EA
.L08075702:
	ldr	r2, [r2, #0xc]
	b	.L080756EA
.L08075706:
	ldr	r3, [r6, #4]
	cmp	r4, r3
	beq	.L0807571C
	movs	r2, #0
	ldr	r1, [r7]
	ldr	r0, [r4, #0x10]
	cmp	r1, r0
	bhs	.L08075718
	movs	r2, #1
.L08075718:
	cmp	r2, #0
	beq	.L0807571E
.L0807571C:
	adds	r4, r3, #0
.L0807571E:
	ldr	r1, [r5, #0x1c]
	eors	r1, r4
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08075736
	adds	r0, r5, #0
	adds	r0, #0x14
	ldr	r1, [r4, #0x14]
	bl	func_080074C8
	b	.L0807573A
.L08075736:
	movs	r0, #1
	rsbs	r0, r0, #0
.L0807573A:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080756D8, .-func_080756D8

@ ------------------------------------------------------------
@ func_08075744  @ ROM 0x075744  (22 bytes, 10 ins)  [Stan: func_08075AE8 @ 08075AE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075744
	.type func_08075744, %function
func_08075744:
	push	{r4, lr}
	sub	sp, #4
	ldr	r4, [sp, #0xc]
	ldr	r0, [r0]
	str	r4, [sp]
	bl	func_080E2354
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08075744, .-func_08075744

@ ------------------------------------------------------------
@ func_0807575C  @ ROM 0x07575C  (192 bytes, 91 ins)  [Stan: func_08075B00 @ 08075B00]
@   refs: 0x080E6F98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807575C
	.type func_0807575C, %function
func_0807575C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	adds	r6, r0, #0
	adds	r5, r1, #0
	str	r2, [r6]
	str	r3, [r6, #0x14]
	adds	r7, r6, #0
	adds	r7, #0x18
	movs	r0, #0
	str	r0, [r6, #0x18]
	str	r0, [r7, #4]
	adds	r1, r6, #0
	adds	r1, #0x20
	str	r0, [r1, #4]
	cmp	r5, #0
	beq	.L0807579A
	lsls	r4, r5, #6
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807579E
	mov	r0, r8
	bl	func_080D3378
	b	.L0807579E
.L0807579A:
	movs	r0, #0
	mov	r8, r0
.L0807579E:
	str	r0, [r7]
	str	r0, [r7, #4]
	add	r0, r8
	str	r0, [r7, #0xc]
	add	r0, sp, #4
	movs	r1, #0
	movs	r2, #0x40
	bl	func_080D323C
	ldr	r4, [r7]
	movs	r0, #0x28
	adds	r0, r0, r6
	mov	sb, r0
	lsls	r1, r5, #3
	mov	sl, r1
	cmp	r5, #0
	beq	.L080757D6
.L080757C0:
	cmp	r4, #0
	beq	.L080757CE
	adds	r0, r4, #0
	add	r1, sp, #4
	movs	r2, #0x40
	bl	func_080D314C
.L080757CE:
	subs	r5, #1
	adds	r4, #0x40
	cmp	r5, #0
	bne	.L080757C0
.L080757D6:
	str	r4, [r7, #4]
	movs	r4, #0
	str	r4, [r6, #0x28]
	mov	r0, sb
	str	r4, [r0, #4]
	ldr	r0, [pc, #0x38]
	mov	r1, sb
	str	r0, [r1, #8]
	ldr	r0, [r6, #0x18]
	movs	r1, #0xff
	mov	r2, r8
	bl	func_080D323C
	mov	r0, sl
	strh	r0, [r6, #4]
	ldr	r0, [pc, #0x28]
	strh	r0, [r6, #6]
	strh	r4, [r6, #8]
	movs	r0, #1
	rsbs	r0, r0, #0
	strh	r0, [r6, #0xa]
	strh	r4, [r6, #0xc]
	movs	r0, #0xa0
	strh	r0, [r6, #0xe]
	ldr	r0, [sp, #0x64]
	str	r0, [r6, #0x10]
	adds	r0, r6, #0
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6F98
	.word	0x0000FFFF
	.size func_0807575C, .-func_0807575C

@ ------------------------------------------------------------
@ func_08075824  @ ROM 0x075824  (190 bytes, 93 ins)  [Stan: func_08075BC8 @ 08075BC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075824
	.type func_08075824, %function
func_08075824:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r6, r7, #0
	adds	r6, #0x28
	ldr	r1, [r7, #0x28]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080758DC
	cmp	r5, #0
	bne	.L08075840
	cmp	r2, #0
	beq	.L080758DC
.L08075840:
	subs	r0, r2, r5
	cmp	r0, #0x20
	ble	.L0807584A
	adds	r5, r2, #0
	adds	r5, #0x20
.L0807584A:
	movs	r0, #0x1f
	mov	ip, r0
	mov	r1, ip
	ands	r1, r2
	mov	ip, r1
	subs	r4, r2, r5
	cmp	ip, r4
	bhs	.L08075896
	cmp	r1, #0
	beq	.L08075896
	subs	r2, r4, r1
	ldr	r4, [r7, #0x18]
	lsls	r3, r5, #6
	adds	r3, r4, r3
	movs	r1, #0x20
	subs	r1, r1, r2
	adds	r0, r5, r2
	lsls	r0, r0, #6
	adds	r4, r4, r0
	lsls	r1, r1, #6
	ldr	r0, [r7, #0x10]
	adds	r1, r1, r0
	lsls	r2, r2, #6
	mov	r5, ip
	lsls	r5, r5, #6
	str	r3, [r6, #0xc]
	str	r1, [r6, #0x10]
	str	r2, [r6, #0x14]
	str	r4, [r6, #0x18]
	str	r0, [r6, #0x1c]
	str	r5, [r6, #0x20]
	ldr	r0, [r7]
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r6, #0
	bl	func_080D30CC
	b	.L080758C4
.L08075896:
	ldr	r3, [r7, #0x18]
	lsls	r0, r5, #6
	adds	r3, r3, r0
	movs	r0, #0x1f
	ands	r0, r5
	adds	r1, r7, #0
	adds	r1, #0x28
	lsls	r0, r0, #6
	ldr	r2, [r7, #0x10]
	adds	r0, r0, r2
	lsls	r4, r4, #6
	movs	r2, #0
	str	r3, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r4, [r1, #0x14]
	str	r2, [r1, #0x18]
	str	r2, [r1, #0x1c]
	str	r2, [r1, #0x20]
	ldr	r0, [r7]
	ldr	r2, [r0, #8]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L080758C4:
	movs	r1, #0xc
	ldrsh	r0, [r7, r1]
	adds	r1, r0, #0
	cmp	r0, #0
	bge	.L080758D0
	adds	r1, r0, #7
.L080758D0:
	asrs	r1, r1, #3
	lsls	r1, r1, #3
	subs	r1, r0, r1
	ldrh	r0, [r7, #0xc]
	subs	r0, r0, r1
	strh	r0, [r7, #0xa]
.L080758DC:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08075824, .-func_08075824

@ ------------------------------------------------------------
@ func_080758E4  @ ROM 0x0758E4  (304 bytes, 141 ins)  [Stan: func_08075C88 @ 08075C88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080758E4
	.type func_080758E4, %function
func_080758E4:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r3, r1, #0x10
	asrs	r2, r1, #0x10
	adds	r1, r2, #0
	adds	r1, #0xa0
	movs	r5, #0xe
	ldrsh	r0, [r4, r5]
	cmp	r1, r0
	ble	.L08075902
	movs	r0, #0x60
	strh	r0, [r4, #8]
	b	.L08075A0C
.L08075902:
	adds	r0, r2, #0
	cmp	r2, #0
	bge	.L0807590A
	adds	r0, #0xff
.L0807590A:
	asrs	r0, r0, #8
	lsls	r0, r0, #8
	subs	r0, r2, r0
	strh	r0, [r4, #8]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	movs	r2, #6
	ldrsh	r1, [r4, r2]
	cmp	r0, r1
	beq	.L08075936
	ldrh	r1, [r4, #8]
	ldr	r2, [r4, #0x14]
	cmp	r2, #0
	beq	.L0807592E
	mov	r0, sp
	strh	r1, [r0]
	strh	r1, [r2, #0x16]
	b	.L08075932
.L0807592E:
	ldr	r0, [pc, #0x28]
	strh	r1, [r0]
.L08075932:
	ldrh	r0, [r4, #8]
	strh	r0, [r4, #6]
.L08075936:
	lsls	r0, r3, #0x10
	asrs	r2, r0, #0x10
	adds	r3, r2, #0
	subs	r3, #0x30
	cmp	r3, #0
	ble	.L08075950
	ldrh	r5, [r4, #0xe]
	movs	r0, #0xe
	ldrsh	r1, [r4, r0]
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r1, r0
	bgt	.L0807595C
.L08075950:
	movs	r0, #0
	strh	r0, [r4, #0xc]
	b	.L08075976
	.word	0x00160000
	.byte	0x00
	.byte	0x04
.L0807595C:
	adds	r1, r2, #0
	adds	r1, #0xd0
	movs	r2, #0xe
	ldrsh	r0, [r4, r2]
	cmp	r1, r0
	blt	.L08075974
	ldr	r3, [pc, #4]
	adds	r0, r5, r3
	strh	r0, [r4, #0xc]
	b	.L08075976
	.word	0xFFFFFF00
.L08075974:
	strh	r3, [r4, #0xc]
.L08075976:
	movs	r5, #0xc
	ldrsh	r3, [r4, r5]
	movs	r1, #0xa
	ldrsh	r0, [r4, r1]
	cmp	r3, r0
	beq	.L08075A0C
	movs	r1, #0
	movs	r2, #0
	cmp	r0, #0
	bge	.L080759AC
	adds	r0, r3, #0
	adds	r1, r0, #0
	cmp	r0, #0
	bge	.L08075994
	adds	r1, r0, #7
.L08075994:
	asrs	r1, r1, #3
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r2, r0, r3
	cmp	r2, #0
	bge	.L080759D8
	ldr	r5, [pc, #4]
	adds	r2, r0, r5
	b	.L080759D8
	.word	0x01070000
	.byte	0x00
	.byte	0x00
.L080759AC:
	cmp	r3, r0
	ble	.L080759E0
	movs	r0, #0xc
	ldrsh	r5, [r4, r0]
	movs	r0, #0xa
	ldrsh	r3, [r4, r0]
	subs	r0, r5, r3
	cmp	r0, #7
	ble	.L08075A06
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r1, r3, r0
	cmp	r1, #0
	bge	.L080759CC
	ldr	r2, [pc, #0x10]
	adds	r1, r3, r2
.L080759CC:
	asrs	r1, r1, #3
	adds	r2, r5, r0
	cmp	r2, #0
	bge	.L080759D8
	ldr	r3, [pc, #4]
	adds	r2, r5, r3
.L080759D8:
	asrs	r2, r2, #3
	b	.L08075A06
	.word	0x00000107
.L080759E0:
	cmp	r0, r3
	ble	.L08075A06
	movs	r0, #0xa
	ldrsh	r5, [r4, r0]
	movs	r0, #0xc
	ldrsh	r3, [r4, r0]
	subs	r0, r5, r3
	cmp	r0, #7
	ble	.L08075A06
	adds	r1, r3, #0
	cmp	r1, #0
	bge	.L080759FA
	adds	r1, #7
.L080759FA:
	asrs	r1, r1, #3
	adds	r0, r5, #0
	cmp	r0, #0
	bge	.L08075A04
	adds	r0, #7
.L08075A04:
	asrs	r2, r0, #3
.L08075A06:
	adds	r0, r4, #0
	bl	func_08075824
.L08075A0C:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080758E4, .-func_080758E4

@ ------------------------------------------------------------
@ func_08075A14  @ ROM 0x075A14  (24 bytes, 11 ins)  [Stan: func_08075DB8 @ 08075DB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075A14
	.type func_08075A14, %function
func_08075A14:
	push	{lr}
	ldr	r2, [pc, #0x14]
	strh	r2, [r0, #6]
	movs	r2, #1
	rsbs	r2, r2, #0
	strh	r2, [r0, #0xa]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	bl	func_080758E4
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size func_08075A14, .-func_08075A14

@ ------------------------------------------------------------
@ func_08075A30  @ ROM 0x075A30  (24 bytes, 11 ins)  [Stan: func_08075DD4 @ 08075DD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075A30
	.type func_08075A30, %function
func_08075A30:
	push	{lr}
	ldr	r1, [r0, #0x18]
	ldr	r2, [r0, #0x1c]
	subs	r2, r2, r1
	asrs	r2, r2, #6
	lsls	r2, r2, #6
	adds	r0, r1, #0
	movs	r1, #0xff
	bl	func_080D323C
	pop	{r0}
	bx	r0
	.size func_08075A30, .-func_08075A30

@ ------------------------------------------------------------
@ func_08075A48  @ ROM 0x075A48  (14 bytes, 6 ins)  [Stan: func_08075DEC @ 08075DEC]
@   refs: 0x080E6F98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075A48
	.type func_08075A48, %function
func_08075A48:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #8]
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.word	0x080E6F98
	.word	0x1C04B510
	.word	0x692168E0
	.word	0xF7936962
	.word	0x69E1FA01
	.word	0xD0032900
	.word	0x6A2269A0
	.word	0xF9FAF793
	.word	0xBC102000
	.word	0x4708BC02
	.size func_08075A48, .-func_08075A48

@ ------------------------------------------------------------
@ func_08075A80  @ ROM 0x075A80  (44 bytes, 22 ins)  [Stan: func_08075E24 @ 08075E24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075A80
	.type func_08075A80, %function
func_08075A80:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r4, r1, #0x10
	asrs	r1, r1, #0x10
	ldrh	r3, [r2, #4]
	movs	r5, #4
	ldrsh	r0, [r2, r5]
	cmp	r1, r0
	bgt	.L08075A98
	strh	r4, [r2, #0xe]
	b	.L08075A9A
.L08075A98:
	strh	r3, [r2, #0xe]
.L08075A9A:
	movs	r1, #0xe
	ldrsh	r0, [r2, r1]
	cmp	r0, #0x9f
	bgt	.L08075AA6
	movs	r0, #0xa0
	strh	r0, [r2, #0xe]
.L08075AA6:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x9C04B570
	.word	0x9E069D05
	.word	0x610260C1
	.word	0x61846143
	.word	0x620661C5
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x60012100
	.word	0x49016041
	.word	0x47706081
	.word	0x080E6F98
	.size func_08075A80, .-func_08075A80

@ ------------------------------------------------------------
@ func_08075AD8  @ ROM 0x075AD8  (1044 bytes, 451 ins)  [Stan: func_08075E7C @ 08075E7C]
@   refs: 0x080E6FA8, 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x080FB916, 0x082AD1F0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075AD8
	.type func_08075AD8, %function
func_08075AD8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe8
	adds	r7, r0, #0
	lsls	r1, r1, #0x18
	mov	sl, r1
	mov	r0, sl
	lsrs	r0, r0, #0x18
	mov	sl, r0
	adds	r0, r7, #0
	bl	func_0800844C
	ldr	r0, [pc, #0x2c4]
	str	r0, [r7, #4]
	movs	r4, #0
	str	r4, [r7, #8]
	movs	r1, #0xc
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r1, [pc, #0x2b8]
	mov	r0, r8
	bl	func_0805E410
	movs	r6, #0xe8
	movs	r0, #0x18
	movs	r5, #0
	strh	r6, [r7, #0x3c]
	strh	r0, [r7, #0x3e]
	adds	r0, r7, #0
	adds	r0, #0x40
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x54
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
	adds	r0, #0x1c
	strb	r5, [r0]
	adds	r0, #4
	movs	r1, #0x98
	strh	r6, [r0]
	strh	r1, [r0, #2]
	adds	r0, #4
	mov	r1, r8
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x8c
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
	adds	r0, #0x1c
	strb	r5, [r0]
	adds	r0, #4
	movs	r2, #8
	mov	sb, r2
	strh	r6, [r0]
	mov	r3, sb
	strh	r3, [r0, #2]
	adds	r0, #4
	mov	r1, r8
	movs	r2, #2
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xc4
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
	adds	r0, #0x1c
	strb	r5, [r0]
	adds	r0, #4
	strh	r4, [r0]
	mov	r6, sb
	strh	r6, [r0, #2]
	adds	r0, #4
	mov	r1, r8
	movs	r2, #3
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xfc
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
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r0, r7, r1
	strb	r5, [r0]
	movs	r2, #0x8e
	lsls	r2, r2, #1
	adds	r0, r7, r2
	mov	r3, sl
	strb	r3, [r0]
	adds	r0, r7, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r5, [pc, #0x1c8]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r6, #0xea
	lsls	r6, r6, #5
	adds	r1, r6, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x1ac]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r5, [pc, #0x1a0]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #8]
	movs	r0, #1
	rsbs	r0, r0, #0
	ldr	r6, [pc, #0x198]
	movs	r2, #0x80
	lsls	r2, r2, #6
	adds	r1, r6, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x190]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xfa
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	ldr	r0, [pc, #0x178]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x174]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x170]
	ldr	r1, [pc, #0x170]
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r2, r5, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r0, [pc, #0x15c]
	movs	r1, #3
	str	r1, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1d
	movs	r3, #0x1e
	bl	func_080510AC
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xf4
	lsls	r3, r3, #1
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0x1a]
	ldr	r1, [pc, #0x13c]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r0, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x12c]
	str	r4, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r1, #1
	movs	r2, #0x16
	movs	r3, #2
	bl	func_0804E81C
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r4, [pc, #0x114]
	adds	r1, r4, #0
	strh	r1, [r2]
	strh	r1, [r0, #0x12]
	ldr	r0, [pc, #0x110]
	ldr	r4, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r1, [pc, #0x104]
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
	movs	r5, #0
	mov	r8, r5
	add	r6, sp, #0xc4
	mov	r0, sp
	adds	r0, #0x14
	str	r0, [sp, #0xdc]
	mov	r1, sp
	adds	r1, #0x94
	str	r1, [sp, #0xd0]
	mov	r2, sp
	adds	r2, #0xa4
	str	r2, [sp, #0xd4]
	mov	r3, sp
	adds	r3, #0xb4
	str	r3, [sp, #0xd8]
	movs	r4, #2
	mov	sl, r4
	mov	sb, r6
	ldr	r5, [pc, #0xdc]
	ldr	r4, [pc, #0xdc]
.L08075D26:
	ldrh	r1, [r4]
	mov	r2, sl
	mov	r0, sb
	strh	r2, [r0]
	strh	r2, [r6, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	add	r1, sp, #0x14
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E2D4
	ldr	r0, [sp, #0xdc]
	adds	r1, r5, #0
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r5, #0x80
	adds	r4, #2
	movs	r3, #1
	add	r8, r3
	mov	r0, r8
	cmp	r0, #9
	ble	.L08075D26
	adds	r0, r7, #0
	adds	r0, #0xe8
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	adds	r0, #4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0xd0]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r1, [sp, #0xd4]
	ldr	r0, [r1]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L08075D8A
	ldr	r4, [sp, #0xd4]
	ldrh	r3, [r4, #4]
.L08075D8A:
	str	r2, [sp, #0xe0]
	add	r0, sp, #0xb4
	ldr	r2, [pc, #0x6c]
	bl	func_08008F14
	ldr	r5, [sp, #0xd8]
	mov	sb, r5
	ldr	r6, [sp, #0xe0]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08075E08
	cmp	r1, #0
	beq	.L08075DB2
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08075DB2:
	ldr	r5, [sp, #0xe0]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08075EDA
	.word	0x080E6FA8
	.word	0x082AD1F0
	.word	0x00001E41
	.word	0x00003F42
	.word	0x00001C48
	.word	0x0600E000
	.word	0x06007FE0
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x0600F800
	.word	0x0600E800
	.word	0x06008000
	.word	0x0600E008
	.word	0x0000FFFC
	.word	0x080F97D4
	.word	0x05000200
	.word	0x06002400
	.word	0x080FB916
.L08075E08:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0xcc
	str	r0, [r1]
	ldr	r6, [sp, #0xe0]
	ldr	r0, [r6]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08075E26
	adds	r0, r1, #0
.L08075E26:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08075E44
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08075E48
	mov	r0, sl
	bl	func_080D3378
	b	.L08075E48
.L08075E44:
	movs	r0, #0
	mov	sl, r0
.L08075E48:
	adds	r5, r0, #0
	str	r5, [sp, #0xe4]
	ldr	r3, [sp, #0xe0]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08075E6E
.L08075E56:
	cmp	r3, #0
	beq	.L08075E66
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08075E66:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08075E56
.L08075E6E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xcc]
	cmp	r1, #1
	bne	.L08075E8A
	cmp	r5, #0
	beq	.L08075E86
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08075E86:
	adds	r5, #0x10
	b	.L08075EB2
.L08075E8A:
	mov	r8, r1
	adds	r2, r5, #0
	cmp	r1, #0
	beq	.L08075EB0
.L08075E92:
	cmp	r2, #0
	beq	.L08075EA2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08075EA2:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08075E92
.L08075EB0:
	adds	r5, r2, #0
.L08075EB2:
	ldr	r6, [sp, #0xe0]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08075EC4
.L08075EBE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08075EBE
.L08075EC4:
	cmp	r0, #0
	beq	.L08075ECC
	bl	func_080CFAE4
.L08075ECC:
	ldr	r0, [sp, #0xe4]
	add	r0, sl
	ldr	r1, [sp, #0xe4]
	ldr	r2, [sp, #0xe0]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08075EDA:
	adds	r0, r7, #0
	add	sp, #0xe8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08075AD8, .-func_08075AD8

@ ------------------------------------------------------------
@ func_08075EEC  @ ROM 0x075EEC  (1808 bytes, 858 ins)  [Stan: func_0807628C @ 0807628C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08075EEC
	.type func_08075EEC, %function
func_08075EEC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe4
	adds	r7, r0, #0
	ldr	r1, [r7, #8]
	ldr	r0, [r1, #4]
	movs	r2, #0xe
	ldrsh	r0, [r0, r2]
	subs	r0, #0xa0
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	movs	r2, #0
	movs	r3, #0xb2
	lsls	r3, r3, #3
	adds	r1, r1, r3
	movs	r4, #0
	ldrsh	r1, [r1, r4]
	cmp	r1, r0
	bge	.L08075F1A
	movs	r2, #1
.L08075F1A:
	adds	r0, r7, #0
	adds	r0, #0xa8
	movs	r6, #0
	strb	r2, [r0]
	ldr	r1, [r7, #8]
	movs	r2, #0
	adds	r1, r1, r3
	movs	r5, #0
	ldrsh	r1, [r1, r5]
	str	r0, [sp, #0xcc]
	cmp	r1, #0
	ble	.L08075F34
	movs	r2, #1
.L08075F34:
	adds	r5, r7, #0
	adds	r5, #0x70
	strb	r2, [r5]
	mov	r0, sp
	movs	r1, #0
	strh	r6, [r0]
	strh	r6, [r0, #2]
	strh	r6, [r0, #4]
	strh	r6, [r0, #6]
	strh	r6, [r0, #8]
	str	r6, [sp, #0xc]
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r6, [sp, #0x14]
	strb	r1, [r0, #0x18]
	adds	r4, r7, #0
	adds	r4, #0xe8
	adds	r0, r4, #0
	bl	func_0805E634
	add	r0, sp, #0x1c
	mov	r8, r0
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r7, #0
	adds	r0, #0xec
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0xfc
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0xe4
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0xe6
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	mov	r0, sp
	strh	r6, [r0, #4]
	strh	r6, [r0, #6]
	adds	r0, r7, #0
	bl	func_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	str	r5, [sp, #0xc4]
	cmp	r1, #0
	beq	.L08075FB8
	mov	r5, r8
	ldrh	r2, [r5, #4]
.L08075FB8:
	mov	r3, sp
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [sp, #0x24]
	add	r2, sp, #0x24
	movs	r3, #0
	cmp	r1, #0
	beq	.L08075FD0
	ldrh	r3, [r2, #4]
.L08075FD0:
	str	r0, [sp, #0xd8]
	add	r0, sp, #0x3c
	ldr	r2, [pc, #0x60]
	bl	func_08008F14
	add	r6, sp, #0x3c
	mov	sl, r6
	ldr	r0, [sp, #0xd8]
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L0807603C
	cmp	r1, #0
	beq	.L08075FF8
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08075FF8:
	ldr	r5, [sp, #0xd8]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	movs	r6, #0xb0
	adds	r6, r6, r7
	mov	r8, r6
	mov	r0, sp
	adds	r0, #0x4c
	str	r0, [sp, #0xb8]
	adds	r1, r7, #0
	adds	r1, #0xb4
	str	r1, [sp, #0xac]
	adds	r2, r7, #0
	adds	r2, #0xc4
	str	r2, [sp, #0xb0]
	adds	r3, r7, #0
	adds	r3, #0xac
	str	r3, [sp, #0xd0]
	adds	r4, r7, #0
	adds	r4, #0xae
	str	r4, [sp, #0xd4]
	mov	r5, sp
	adds	r5, #0x54
	str	r5, [sp, #0xc0]
	adds	r6, r7, #0
	adds	r6, #0x40
	str	r6, [sp, #0xbc]
	adds	r0, r7, #0
	adds	r0, #0x78
	str	r0, [sp, #0xc8]
	b	.L08076144
	.word	0x06010000
.L0807603C:
	str	r1, [sp, #0xdc]
	movs	r0, #1
	add	r1, sp, #0x90
	str	r0, [r1]
	ldr	r2, [sp, #0xd8]
	ldr	r0, [r2]
	ldr	r3, [sp, #0xdc]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x8c
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L0807605A
	adds	r0, r1, #0
.L0807605A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08076078
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	str	r4, [sp, #0xb4]
	cmp	r0, #0
	bne	.L0807607E
	adds	r0, r4, #0
	bl	func_080D3378
	b	.L0807607E
.L08076078:
	movs	r0, #0
	movs	r4, #0
	str	r4, [sp, #0xb4]
.L0807607E:
	adds	r4, r0, #0
	mov	sb, r4
	ldr	r5, [sp, #0xd8]
	ldr	r2, [r5]
	mov	r3, sb
	movs	r6, #0xb0
	adds	r6, r6, r7
	mov	r8, r6
	mov	r0, sp
	adds	r0, #0x4c
	str	r0, [sp, #0xb8]
	adds	r1, r7, #0
	adds	r1, #0xb4
	str	r1, [sp, #0xac]
	adds	r4, r7, #0
	adds	r4, #0xc4
	str	r4, [sp, #0xb0]
	adds	r5, r7, #0
	adds	r5, #0xac
	str	r5, [sp, #0xd0]
	adds	r6, r7, #0
	adds	r6, #0xae
	str	r6, [sp, #0xd4]
	adds	r0, #8
	str	r0, [sp, #0xc0]
	subs	r1, #0x74
	str	r1, [sp, #0xbc]
	subs	r4, #0x4c
	str	r4, [sp, #0xc8]
	ldr	r5, [sp, #0xdc]
	cmp	r2, r5
	beq	.L080760D8
.L080760BE:
	cmp	r3, #0
	beq	.L080760CE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080760CE:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0xdc]
	cmp	r2, r6
	bne	.L080760BE
.L080760D8:
	adds	r4, r3, #0
	ldr	r1, [sp, #0x90]
	cmp	r1, #1
	bne	.L080760F4
	cmp	r4, #0
	beq	.L080760F0
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080760F0:
	adds	r4, #0x10
	b	.L0807611C
.L080760F4:
	mov	ip, r1
	adds	r2, r4, #0
	cmp	r1, #0
	beq	.L0807611A
.L080760FC:
	cmp	r2, #0
	beq	.L0807610C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807610C:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r6, ip
	cmp	r6, #0
	bne	.L080760FC
.L0807611A:
	adds	r4, r2, #0
.L0807611C:
	ldr	r0, [sp, #0xd8]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807612E
.L08076128:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076128
.L0807612E:
	cmp	r0, #0
	beq	.L08076136
	bl	func_080CFAE4
.L08076136:
	ldr	r0, [sp, #0xb4]
	add	r0, sb
	mov	r1, sb
	ldr	r2, [sp, #0xd8]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L08076144:
	mov	r0, r8
	bl	func_0805E634
	mov	r3, r8
	ldr	r1, [r3]
	ldr	r3, [r1]
	mov	r4, r8
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r5, [sp, #0xac]
	ldr	r0, [r5]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0xb8]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	ldr	r0, [sp, #0xb0]
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r4, r5, r6}
	stm	r1!, {r4, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	ldr	r2, [sp, #0xd0]
	ldrh	r0, [r2]
	movs	r2, #0
	strh	r0, [r1]
	ldr	r3, [sp, #0xd4]
	ldrh	r0, [r3]
	strh	r0, [r1, #2]
	mov	r0, sp
	strh	r2, [r0, #4]
	movs	r4, #1
	strh	r4, [r0, #6]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x4c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080761A4
	ldr	r5, [sp, #0xb8]
	ldrh	r2, [r5, #4]
.L080761A4:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [sp, #0x54]
	movs	r3, #0
	cmp	r1, #0
	beq	.L080761BE
	ldr	r6, [sp, #0xc0]
	ldrh	r3, [r6, #4]
.L080761BE:
	str	r0, [sp, #0xdc]
	add	r0, sp, #0x3c
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r0, sp, #0x3c
	mov	sl, r0
	ldr	r2, [sp, #0xdc]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L080761F4
	cmp	r1, #0
	beq	.L080761E6
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080761E6:
	ldr	r6, [sp, #0xdc]
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080762C8
	.word	0x06010020
.L080761F4:
	str	r1, [sp, #0xd8]
	add	r1, sp, #0x98
	str	r4, [r1]
	ldr	r2, [sp, #0xdc]
	ldr	r0, [r2]
	ldr	r3, [sp, #0xd8]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x94
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08076210
	adds	r0, r1, #0
.L08076210:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807622E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08076232
	mov	r0, sb
	bl	func_080D3378
	b	.L08076232
.L0807622E:
	movs	r0, #0
	mov	sb, r0
.L08076232:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0xdc]
	ldr	r2, [r4]
	mov	r3, r8
	ldr	r5, [sp, #0xd8]
	cmp	r2, r5
	beq	.L0807625C
.L08076242:
	cmp	r3, #0
	beq	.L08076252
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076252:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0xd8]
	cmp	r2, r6
	bne	.L08076242
.L0807625C:
	adds	r4, r3, #0
	ldr	r1, [sp, #0x98]
	cmp	r1, #1
	bne	.L08076278
	cmp	r4, #0
	beq	.L08076274
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076274:
	adds	r4, #0x10
	b	.L080762A0
.L08076278:
	mov	ip, r1
	adds	r2, r4, #0
	cmp	r1, #0
	beq	.L0807629E
.L08076280:
	cmp	r2, #0
	beq	.L08076290
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076290:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r6, ip
	cmp	r6, #0
	bne	.L08076280
.L0807629E:
	adds	r4, r2, #0
.L080762A0:
	ldr	r0, [sp, #0xdc]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080762B2
.L080762AC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080762AC
.L080762B2:
	cmp	r0, #0
	beq	.L080762BA
	bl	func_080CFAE4
.L080762BA:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0xdc]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080762C8:
	ldr	r0, [sp, #0xbc]
	bl	func_0805E634
	ldr	r3, [sp, #0xc4]
	ldrb	r0, [r3]
	cmp	r0, #0
	bne	.L080762D8
	b	.L0807644E
.L080762D8:
	add	r4, sp, #0x6c
	ldr	r1, [r7, #0x40]
	ldr	r3, [r1]
	ldr	r5, [sp, #0xbc]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #0x44]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0x54
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	ldrh	r0, [r7, #0x3c]
	movs	r2, #0
	strh	r0, [r1]
	ldrh	r0, [r7, #0x3e]
	strh	r0, [r1, #2]
	mov	r0, sp
	strh	r2, [r0, #4]
	movs	r0, #2
	strh	r0, [r1, #6]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x6c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0807632C
	ldrh	r2, [r4, #4]
.L0807632C:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [sp, #0x74]
	add	r2, sp, #0x74
	movs	r3, #0
	cmp	r1, #0
	beq	.L08076346
	ldrh	r3, [r2, #4]
.L08076346:
	str	r0, [sp, #0xd8]
	add	r0, sp, #0x3c
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #0x3c
	mov	sl, r3
	ldr	r4, [sp, #0xd8]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L0807637C
	cmp	r1, #0
	beq	.L0807636E
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807636E:
	ldr	r3, [sp, #0xd8]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L0807644E
	.word	0x06010040
.L0807637C:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0xa0
	str	r0, [r1]
	ldr	r4, [sp, #0xd8]
	ldr	r0, [r4]
	mov	r5, r8
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x9c
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L0807639A
	adds	r0, r1, #0
.L0807639A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080763B8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080763BC
	mov	r0, sb
	bl	func_080D3378
	b	.L080763BC
.L080763B8:
	movs	r0, #0
	mov	sb, r0
.L080763BC:
	adds	r5, r0, #0
	str	r5, [sp, #0xe0]
	ldr	r6, [sp, #0xd8]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080763E2
.L080763CA:
	cmp	r3, #0
	beq	.L080763DA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080763DA:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080763CA
.L080763E2:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa0]
	cmp	r1, #1
	bne	.L080763FE
	cmp	r5, #0
	beq	.L080763FA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080763FA:
	adds	r5, #0x10
	b	.L08076426
.L080763FE:
	mov	r8, r1
	adds	r2, r5, #0
	cmp	r1, #0
	beq	.L08076424
.L08076406:
	cmp	r2, #0
	beq	.L08076416
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076416:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08076406
.L08076424:
	adds	r5, r2, #0
.L08076426:
	ldr	r6, [sp, #0xd8]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08076438
.L08076432:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076432
.L08076438:
	cmp	r0, #0
	beq	.L08076440
	bl	func_080CFAE4
.L08076440:
	ldr	r0, [sp, #0xe0]
	add	r0, sb
	ldr	r1, [sp, #0xe0]
	ldr	r2, [sp, #0xd8]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L0807644E:
	ldr	r0, [sp, #0xc8]
	bl	func_0805E634
	ldr	r3, [sp, #0xcc]
	ldrb	r0, [r3]
	cmp	r0, #0
	bne	.L0807645E
	b	.L080765DE
.L0807645E:
	add	r4, sp, #0x6c
	ldr	r1, [r7, #0x78]
	ldr	r3, [r1]
	ldr	r5, [sp, #0xc8]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #0x7c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0x8c
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0x74
	ldrh	r0, [r0]
	movs	r2, #0
	strh	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x76
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	mov	r0, sp
	strh	r2, [r0, #4]
	movs	r0, #3
	strh	r0, [r1, #6]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x6c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080764BA
	ldrh	r2, [r4, #4]
.L080764BA:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r1, [sp, #0x74]
	add	r2, sp, #0x74
	movs	r3, #0
	cmp	r1, #0
	beq	.L080764D4
	ldrh	r3, [r2, #4]
.L080764D4:
	str	r0, [sp, #0xd8]
	add	r0, sp, #0x3c
	ldr	r2, [pc, #0x2c]
	bl	func_08008F14
	add	r3, sp, #0x3c
	mov	sb, r3
	ldr	r4, [sp, #0xd8]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L0807650C
	cmp	r1, #0
	beq	.L080764FC
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080764FC:
	ldr	r3, [sp, #0xd8]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080765DE
	.word	0x00600000
	.byte	0x01
	.byte	0x06
.L0807650C:
	mov	r8, r1
	movs	r0, #1
	add	r1, sp, #0xa8
	str	r0, [r1]
	ldr	r4, [sp, #0xd8]
	ldr	r0, [r4]
	mov	r5, r8
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L0807652A
	adds	r0, r1, #0
.L0807652A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08076548
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0807654C
	mov	r0, sl
	bl	func_080D3378
	b	.L0807654C
.L08076548:
	movs	r0, #0
	mov	sl, r0
.L0807654C:
	adds	r5, r0, #0
	str	r5, [sp, #0xe0]
	ldr	r6, [sp, #0xd8]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08076572
.L0807655A:
	cmp	r3, #0
	beq	.L0807656A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807656A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L0807655A
.L08076572:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa8]
	cmp	r1, #1
	bne	.L0807658E
	cmp	r5, #0
	beq	.L0807658A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807658A:
	adds	r5, #0x10
	b	.L080765B6
.L0807658E:
	mov	r8, r1
	adds	r2, r5, #0
	cmp	r1, #0
	beq	.L080765B4
.L08076596:
	cmp	r2, #0
	beq	.L080765A6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080765A6:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08076596
.L080765B4:
	adds	r5, r2, #0
.L080765B6:
	ldr	r6, [sp, #0xd8]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080765C8
.L080765C2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080765C2
.L080765C8:
	cmp	r0, #0
	beq	.L080765D0
	bl	func_080CFAE4
.L080765D0:
	ldr	r0, [sp, #0xe0]
	add	r0, sl
	ldr	r1, [sp, #0xe0]
	ldr	r2, [sp, #0xd8]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080765DE:
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x18]
	adds	r1, r0, r3
	ldr	r1, [r1]
	ldr	r1, [r1, #0xc]
	bl	func_080D30C8
	add	sp, #0xe4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000005B4
	.size func_08075EEC, .-func_08075EEC

@ ------------------------------------------------------------
@ func_08076600  @ ROM 0x076600  (452 bytes, 196 ins)  [Stan: func_080769A0 @ 080769A0]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08076600
	.type func_08076600, %function
func_08076600:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x18
	adds	r6, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x94]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009308
	ldr	r1, [pc, #0x8c]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	movs	r0, #0
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_0807684C
	lsls	r5, r0, #4
	mov	sb, r4
.L0807665E:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	adds	r0, r6, #0
	bl	func_080088CC
	str	r0, [sp, #0x14]
	adds	r0, r6, #0
	bl	func_080088D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_080088DC
	adds	r7, r0, #0
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080766FC
	mov	r1, r8
	cmp	r1, #0
	beq	.L08076694
	b	.L080767AE
.L08076694:
	movs	r0, #2
	ands	r0, r4
	cmp	r0, #0
	beq	.L080766C8
	movs	r0, #1
	mov	r8, r0
	add	r0, sp, #0x10
	ldr	r1, [pc, #0x20]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	mov	r1, sb
	bl	func_080D30CC
	b	.L080766FC
	.word	0x4FC00000
	.word	0x0889080E
	.byte	0x00
	.byte	0x00
.L080766C8:
	movs	r1, #0x8e
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080766FC
	movs	r0, #4
	ands	r0, r4
	cmp	r0, #0
	beq	.L080766FC
	movs	r0, #1
	mov	r8, r0
	add	r0, sp, #0x10
	ldr	r1, [pc, #0x38]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	mov	r1, sb
	bl	func_080D30CC
.L080766FC:
	add	r3, sp, #0x14
	ldrb	r1, [r3]
	movs	r0, #0x40
	ands	r0, r1
	adds	r2, r3, #0
	cmp	r0, #0
	beq	.L08076736
	cmp	r5, #0
	ble	.L0807672E
	ldrb	r1, [r2, #1]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08076720
	subs	r5, #0x80
	b	.L0807672E
	.word	0x00000889
.L08076720:
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807672C
	subs	r5, #8
	b	.L0807672E
.L0807672C:
	subs	r5, #0x40
.L0807672E:
	cmp	r5, #0
	bge	.L08076776
	movs	r5, #0
	b	.L08076776
.L08076736:
	movs	r0, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L08076780
	ldr	r0, [r6, #8]
	ldr	r0, [r0, #4]
	movs	r1, #0xe
	ldrsh	r0, [r0, r1]
	subs	r0, #0xa0
	lsls	r0, r0, #0x10
	asrs	r2, r0, #0x10
	asrs	r0, r5, #4
	cmp	r0, r2
	bge	.L0807676E
	ldrb	r1, [r3, #1]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08076760
	adds	r5, #0x80
	b	.L0807676E
.L08076760:
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807676C
	adds	r5, #8
	b	.L0807676E
.L0807676C:
	adds	r5, #0x40
.L0807676E:
	asrs	r0, r5, #4
	cmp	r0, r2
	ble	.L08076776
	lsls	r5, r2, #4
.L08076776:
	asrs	r1, r5, #4
	adds	r0, r6, #0
	bl	func_08076840
	b	.L080767A6
.L08076780:
	lsls	r1, r7, #0x1b
	lsls	r0, r7, #0x1a
	lsrs	r1, r1, #0x1f
	lsrs	r0, r0, #0x1f
	cmp	r1, r0
	beq	.L080767A6
	ldr	r2, [r6, #4]
	lsls	r0, r7, #0x18
	lsrs	r0, r0, #0x1c
	movs	r1, #1
	bics	r1, r0
	ldr	r2, [r2, #0xc]
	adds	r0, r6, #0
	bl	func_080D30CC
	adds	r0, r6, #0
	bl	func_0807684C
	lsls	r5, r0, #4
.L080767A6:
	adds	r0, r6, #0
	bl	func_08075EEC
	b	.L0807665E
.L080767AE:
	mov	r0, sb
	movs	r1, #2
	bl	func_080094C0
	add	sp, #0x18
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08076600, .-func_08076600

@ ------------------------------------------------------------
@ func_080767C4  @ ROM 0x0767C4  (42 bytes, 20 ins)  [Stan: func_08076B64 @ 08076B64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080767C4
	.type func_080767C4, %function
func_080767C4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r4, #8
	movs	r5, #0
	ldr	r1, [r0, #8]
	cmp	r5, r1
	beq	.L080767E6
	cmp	r1, #0
	beq	.L080767E6
	ldr	r2, [pc, #0x18]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080767E6:
	str	r5, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000005B4
	.size func_080767C4, .-func_080767C4

@ ------------------------------------------------------------
@ func_080767F4  @ ROM 0x0767F4  (72 bytes, 34 ins)  [Stan: func_08076B94 @ 08076B94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080767F4
	.type func_080767F4, %function
func_080767F4:
	push	{r4, r5, r6, lr}
	adds	r4, r1, #0
	adds	r6, r0, #0
	adds	r6, #8
	ldr	r2, [r4]
	movs	r1, #0
	str	r1, [r4]
	adds	r5, r2, #0
	ldr	r1, [r0, #8]
	cmp	r5, r1
	beq	.L0807681E
	cmp	r1, #0
	beq	.L0807681E
	ldr	r2, [pc, #0x2c]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807681E:
	str	r5, [r6]
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L08076836
	ldr	r2, [pc, #0x14]
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08076836:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000005B4
	.size func_080767F4, .-func_080767F4

@ ------------------------------------------------------------
@ func_08076840  @ ROM 0x076840  (12 bytes, 6 ins)  [Stan: func_08076BE0 @ 08076BE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08076840
	.type func_08076840, %function
func_08076840:
	ldr	r0, [r0, #8]
	movs	r2, #0xb2
	lsls	r2, r2, #3
	adds	r0, r0, r2
	strh	r1, [r0]
	bx	lr
	.size func_08076840, .-func_08076840

@ ------------------------------------------------------------
@ func_0807684C  @ ROM 0x07684C  (16 bytes, 8 ins)  [Stan: func_08076BEC @ 08076BEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807684C
	.type func_0807684C, %function
func_0807684C:
	ldr	r0, [r0, #8]
	movs	r1, #0xb2
	lsls	r1, r1, #3
	adds	r0, r0, r1
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	bx	lr
	movs	r0, r0
	.size func_0807684C, .-func_0807684C

@ ------------------------------------------------------------
@ func_0807685C  @ ROM 0x07685C  (488 bytes, 214 ins)  [Stan: func_08076BFC @ 08076BFC]
@   refs: 0x080E6FB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807685C
	.type func_0807685C, %function
func_0807685C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	mov	sl, r0
	mov	r8, r1
	mov	sb, r2
	adds	r6, r3, #0
	ldr	r7, [sp, #0x54]
	ldr	r1, [pc, #0xd4]
	add	r1, sl
	ldr	r0, [pc, #0xd4]
	str	r0, [r1]
	mov	r0, r8
	mov	r1, sl
	str	r0, [r1]
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r5, r0, #0
	mov	r0, r8
	bl	func_08008948
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_08008920
	adds	r3, r0, #0
	ldr	r0, [pc, #0xb4]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_0807575C
	mov	r2, sl
	str	r0, [r2, #4]
	ldr	r0, [pc, #0xa8]
	add	r0, sl
	mov	r3, sb
	str	r3, [r0]
	movs	r1, #0xb2
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #0
	strh	r0, [r1]
	ldr	r1, [pc, #0x98]
	add	r1, sl
	str	r0, [r1]
	str	r0, [r1, #4]
	ldr	r1, [pc, #0x94]
	add	r1, sl
	str	r0, [r1, #4]
	ldr	r1, [pc, #0x94]
	add	r1, sl
	str	r0, [r1]
	str	r0, [r1, #4]
	ldr	r1, [pc, #0x90]
	add	r1, sl
	str	r0, [r1, #4]
	add	r0, sp, #0x1c
	movs	r4, #0x16
	movs	r6, #2
	strh	r4, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x1c]
	mov	r5, sl
	adds	r5, #0xc
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_0804E5C8
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r2, r0, #0
	subs	r2, r4, r2
	lsls	r2, r2, #2
	add	r0, sp, #0x20
	strh	r4, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x20]
	str	r7, [sp]
	adds	r1, r5, #0
	movs	r3, #0
	bl	func_0804E718
	mov	r0, r8
	bl	func_08008918
	movs	r3, #0xb0
	lsls	r3, r3, #3
	adds	r6, r0, #0
	add	r0, sp, #0xc
	adds	r1, r5, #0
	ldr	r2, [pc, #0x48]
	bl	func_08008F14
	add	r4, sp, #0xc
	mov	r8, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807696C
	cmp	r1, #0
	beq	.L08076940
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076940:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08076A32
	.word	0x000005B4
	.word	0x080E6FB8
	.word	0x0600F000
	.word	0x0000058C
	.word	0x00000594
	.word	0x0000059C
	.word	0x000005A4
	.word	0x000005AC
	.word	0x06008020
.L0807696C:
	str	r1, [sp, #0x2c]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r0, [r6]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r1, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L08076986
	adds	r0, r1, #0
.L08076986:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080769A4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080769A8
	mov	r0, sb
	bl	func_080D3378
	b	.L080769A8
.L080769A4:
	movs	r0, #0
	mov	sb, r0
.L080769A8:
	adds	r5, r0, #0
	str	r5, [sp, #0x30]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x2c]
	cmp	r2, r4
	beq	.L080769D0
.L080769B6:
	cmp	r3, #0
	beq	.L080769C6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080769C6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x2c]
	cmp	r2, r5
	bne	.L080769B6
.L080769D0:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080769EC
	cmp	r5, #0
	beq	.L080769E8
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080769E8:
	adds	r5, #0x10
	b	.L08076A0E
.L080769EC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08076A0C
.L080769F4:
	cmp	r2, #0
	beq	.L08076A04
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076A04:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080769F4
.L08076A0C:
	adds	r5, r2, #0
.L08076A0E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08076A1E
.L08076A18:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076A18
.L08076A1E:
	cmp	r0, #0
	beq	.L08076A26
	bl	func_080CFAE4
.L08076A26:
	ldr	r0, [sp, #0x30]
	add	r0, sb
	ldr	r1, [sp, #0x30]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08076A32:
	mov	r0, sl
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0807685C, .-func_0807685C

@ ------------------------------------------------------------
@ func_08076A44  @ ROM 0x076A44  (140 bytes, 64 ins)  [Stan: func_08076E0C @ 08076E0C]
@   refs: 0x080E6FB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08076A44
	.type func_08076A44, %function
func_08076A44:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x84]
	adds	r1, r5, r0
	ldr	r0, [pc, #0x84]
	str	r0, [r1]
	ldr	r1, [pc, #0x84]
	adds	r0, r5, r1
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	cmp	r1, r2
	beq	.L08076A64
.L08076A5E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076A5E
.L08076A64:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08076A6E
	bl	func_080CFAE4
.L08076A6E:
	ldr	r1, [pc, #0x6c]
	adds	r0, r5, r1
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	cmp	r1, r2
	beq	.L08076A80
.L08076A7A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076A7A
.L08076A80:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08076A8A
	bl	func_080CFAE4
.L08076A8A:
	ldr	r0, [r5, #4]
	cmp	r0, #0
	beq	.L08076ABC
	adds	r4, r0, #0
	adds	r0, #0x28
	movs	r1, #2
	bl	func_08075A48
	adds	r0, r4, #0
	adds	r0, #0x18
	ldr	r2, [r0, #4]
	ldr	r1, [r4, #0x18]
	cmp	r1, r2
	beq	.L08076AAC
.L08076AA6:
	adds	r1, #0x40
	cmp	r1, r2
	bne	.L08076AA6
.L08076AAC:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08076AB6
	bl	func_080CFAE4
.L08076AB6:
	adds	r0, r4, #0
	bl	func_08000608
.L08076ABC:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08076ACA
	adds	r0, r5, #0
	bl	func_08000608
.L08076ACA:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000005B4
	.word	0x080E6FB8
	.word	0x000005A4
	.word	0x00000594
	.size func_08076A44, .-func_08076A44

@ ------------------------------------------------------------
@ func_08076AE0  @ ROM 0x076AE0  (1308 bytes, 622 ins)  [Stan: func_08076EA8 @ 08076EA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08076AE0
	.type func_08076AE0, %function
func_08076AE0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x74
	mov	sl, r0
	movs	r0, #0
	mov	r8, r0
	ldr	r1, [pc, #0x1c]
	add	r1, sl
	ldr	r0, [r1, #4]
	ldr	r2, [r1]
	subs	r0, r0, r2
	asrs	r4, r0, #4
	cmp	r4, #0
	beq	.L08076B2C
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	adds	r0, #0x30
	movs	r3, #0xb2
	lsls	r3, r3, #3
	add	r3, sl
	b	.L08076B24
	.word	0x00000594
.L08076B14:
	adds	r2, #0x10
	movs	r6, #1
	add	r8, r6
	cmp	r4, #0
	beq	.L08076B2C
	movs	r7, #0
	ldrsh	r0, [r2, r7]
	adds	r0, #0x30
.L08076B24:
	movs	r5, #0
	ldrsh	r1, [r3, r5]
	cmp	r0, r1
	blt	.L08076B14
.L08076B2C:
	movs	r6, #0
	str	r6, [sp, #0x40]
	ldr	r0, [pc, #0xa4]
	add	r0, sl
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	subs	r1, r1, r0
	asrs	r1, r1, #4
	cmp	r8, r1
	blo	.L08076B42
	b	.L08076E36
.L08076B42:
	ldr	r7, [pc, #0x94]
	add	r7, sl
	str	r7, [sp, #0x44]
.L08076B48:
	ldr	r1, [sp, #0x44]
	ldr	r0, [r1]
	mov	r2, r8
	lsls	r1, r2, #4
	adds	r0, r0, r1
	movs	r3, #0
	ldrsh	r2, [r0, r3]
	movs	r0, #0xb2
	lsls	r0, r0, #3
	add	r0, sl
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	adds	r0, #0xa0
	mov	r5, r8
	adds	r5, #1
	str	r5, [sp, #0x5c]
	str	r1, [sp, #0x60]
	cmp	r2, r0
	ble	.L08076B70
	b	.L08076E22
.L08076B70:
	ldr	r6, [sp, #0x40]
	lsls	r0, r6, #2
	adds	r0, #0x20
	str	r0, [sp, #0x48]
	adds	r6, #2
	str	r6, [sp, #0x4c]
	mov	r7, sl
	ldr	r0, [r7]
	bl	func_08008918
	ldr	r2, [sp, #0x44]
	ldr	r1, [r2]
	ldr	r3, [sp, #0x60]
	adds	r1, r1, r3
	adds	r5, r0, #0
	ldr	r1, [r1, #8]
	ldr	r4, [sp, #0x48]
	lsls	r2, r4, #5
	ldr	r6, [pc, #0x44]
	adds	r2, r2, r6
	add	r0, sp, #0x10
	movs	r3, #0x80
	bl	func_08008F14
	mov	r7, sp
	adds	r7, #0x10
	str	r7, [sp, #0x50]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08076BE0
	cmp	r1, #0
	beq	.L08076BBE
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076BBE:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0x4c]
	lsls	r5, r5, #5
	mov	r8, r5
	mov	r6, sp
	adds	r6, #0x30
	str	r6, [sp, #0x64]
	ldr	r7, [sp, #0x40]
	adds	r7, #1
	str	r7, [sp, #0x68]
	b	.L08076CBC
	.word	0x00000594
	.word	0x06010000
.L08076BE0:
	str	r1, [sp, #0x6c]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L08076BF8
	adds	r0, r1, #0
.L08076BF8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08076C16
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08076C1A
	mov	r0, sb
	bl	func_080D3378
	b	.L08076C1A
.L08076C16:
	movs	r0, #0
	mov	sb, r0
.L08076C1A:
	adds	r4, r0, #0
	str	r4, [sp, #0x70]
	ldr	r2, [r5]
	adds	r3, r4, #0
	mov	r4, r8
	adds	r4, #1
	str	r4, [sp, #0x5c]
	ldr	r6, [sp, #0x4c]
	lsls	r6, r6, #5
	mov	r8, r6
	mov	r7, sp
	adds	r7, #0x30
	str	r7, [sp, #0x64]
	ldr	r0, [sp, #0x40]
	adds	r0, #1
	str	r0, [sp, #0x68]
	ldr	r1, [sp, #0x6c]
	cmp	r2, r1
	beq	.L08076C5A
.L08076C40:
	cmp	r3, #0
	beq	.L08076C50
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076C50:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x6c]
	cmp	r2, r0
	bne	.L08076C40
.L08076C5A:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L08076C76
	cmp	r4, #0
	beq	.L08076C72
	adds	r0, r4, #0
	ldr	r1, [sp, #0x50]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076C72:
	adds	r4, #0x10
	b	.L08076C98
.L08076C76:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08076C96
.L08076C7E:
	cmp	r2, #0
	beq	.L08076C8E
	adds	r0, r2, #0
	ldr	r1, [sp, #0x50]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076C8E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08076C7E
.L08076C96:
	adds	r4, r2, #0
.L08076C98:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08076CA8
.L08076CA2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076CA2
.L08076CA8:
	cmp	r0, #0
	beq	.L08076CB0
	bl	func_080CFAE4
.L08076CB0:
	ldr	r0, [sp, #0x70]
	add	r0, sb
	ldr	r7, [sp, #0x70]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08076CBC:
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_08008918
	ldr	r2, [sp, #0x44]
	ldr	r1, [r2]
	ldr	r3, [sp, #0x60]
	adds	r1, r1, r3
	adds	r5, r0, #0
	ldr	r1, [r1, #0xc]
	ldr	r2, [pc, #0x2c]
	add	r2, r8
	add	r0, sp, #0x10
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #0x10
	mov	sb, r4
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08076D04
	cmp	r1, #0
	beq	.L08076CF8
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076CF8:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08076DCA
	.word	0x05000200
.L08076D04:
	str	r1, [sp, #0x6c]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r0, [r5]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L08076D1E
	adds	r0, r1, #0
.L08076D1E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08076D3C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08076D40
	mov	r0, r8
	bl	func_080D3378
	b	.L08076D40
.L08076D3C:
	movs	r0, #0
	mov	r8, r0
.L08076D40:
	adds	r4, r0, #0
	str	r4, [sp, #0x70]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r4, [sp, #0x6c]
	cmp	r2, r4
	beq	.L08076D68
.L08076D4E:
	cmp	r3, #0
	beq	.L08076D5E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076D5E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x6c]
	cmp	r2, r6
	bne	.L08076D4E
.L08076D68:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L08076D84
	cmp	r4, #0
	beq	.L08076D80
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076D80:
	adds	r4, #0x10
	b	.L08076DA6
.L08076D84:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08076DA4
.L08076D8C:
	cmp	r2, #0
	beq	.L08076D9C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076D9C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08076D8C
.L08076DA4:
	adds	r4, r2, #0
.L08076DA6:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08076DB6
.L08076DB0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076DB0
.L08076DB6:
	cmp	r0, #0
	beq	.L08076DBE
	bl	func_080CFAE4
.L08076DBE:
	ldr	r0, [sp, #0x70]
	add	r0, r8
	ldr	r1, [sp, #0x70]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08076DCA:
	mov	r2, sl
	ldr	r0, [r2]
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r3, [sp, #0x44]
	ldr	r1, [r3]
	ldr	r5, [sp, #0x60]
	adds	r1, r1, r5
	movs	r6, #0
	ldrsh	r2, [r1, r6]
	movs	r0, #0xb2
	lsls	r0, r0, #3
	add	r0, sl
	movs	r7, #0
	ldrsh	r0, [r0, r7]
	subs	r2, r2, r0
	ldr	r1, [r1, #4]
	ldr	r0, [sp, #0x4c]
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	movs	r0, #0
	str	r0, [sp, #0xc]
	ldr	r0, [sp, #0x64]
	ldr	r3, [sp, #0x48]
	bl	func_0804E8BC
	ldrb	r2, [r4]
	cmp	r2, #0x7f
	bhi	.L08076E1E
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r4, r1
	ldr	r0, [sp, #0x30]
	str	r0, [r1]
	ldr	r3, [sp, #0x64]
	ldrh	r0, [r3, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r4]
.L08076E1E:
	ldr	r4, [sp, #0x68]
	str	r4, [sp, #0x40]
.L08076E22:
	ldr	r5, [sp, #0x5c]
	mov	r8, r5
	ldr	r6, [sp, #0x44]
	ldr	r0, [r6, #4]
	ldr	r1, [r6]
	subs	r0, r0, r1
	asrs	r0, r0, #4
	cmp	r8, r0
	bhs	.L08076E36
	b	.L08076B48
.L08076E36:
	movs	r7, #0
	mov	r8, r7
	ldr	r1, [pc, #0x20]
	add	r1, sl
	ldr	r0, [r1, #4]
	ldr	r2, [r1]
	subs	r0, r0, r2
	asrs	r4, r0, #4
	cmp	r8, r4
	blo	.L08076E4C
	b	.L08076FD8
.L08076E4C:
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	adds	r0, #0x30
	movs	r3, #0xb2
	lsls	r3, r3, #3
	add	r3, sl
	b	.L08076E70
	.word	0x05A40000
	.byte	0x00
	.byte	0x00
.L08076E60:
	adds	r2, #0x10
	movs	r6, #1
	add	r8, r6
	cmp	r8, r4
	bhs	.L08076E78
	movs	r7, #0
	ldrsh	r0, [r2, r7]
	adds	r0, #0x30
.L08076E70:
	movs	r5, #0
	ldrsh	r1, [r3, r5]
	cmp	r0, r1
	blt	.L08076E60
.L08076E78:
	ldr	r0, [pc, #0x7c]
	add	r0, sl
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	subs	r1, r1, r0
	asrs	r1, r1, #4
	cmp	r8, r1
	blo	.L08076E8A
	b	.L08076FD8
.L08076E8A:
	ldr	r6, [pc, #0x6c]
	add	r6, sl
	str	r6, [sp, #0x54]
.L08076E90:
	ldr	r7, [sp, #0x54]
	ldr	r0, [r7]
	mov	r1, r8
	lsls	r4, r1, #4
	adds	r0, r0, r4
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	movs	r0, #0xb2
	lsls	r0, r0, #3
	add	r0, sl
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	adds	r0, #0xa0
	mov	r5, r8
	adds	r5, #1
	str	r5, [sp, #0x5c]
	cmp	r1, r0
	ble	.L08076EB6
	b	.L08076FC4
.L08076EB6:
	mov	r6, sl
	ldr	r0, [r6]
	bl	func_08008918
	ldr	r3, [r7]
	adds	r3, r3, r4
	adds	r5, r0, #0
	ldr	r1, [r3, #4]
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #0xc]
	add	r0, sp, #0x10
	bl	func_08008F14
	mov	r7, sp
	adds	r7, #0x10
	str	r7, [sp, #0x58]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08076EFC
	cmp	r1, #0
	beq	.L08076EEE
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076EEE:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08076FC4
	.word	0x05A40000
	.byte	0x00
	.byte	0x00
.L08076EFC:
	str	r1, [sp, #0x6c]
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L08076F16
	adds	r0, r1, #0
.L08076F16:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08076F34
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08076F38
	mov	r0, sb
	bl	func_080D3378
	b	.L08076F38
.L08076F34:
	movs	r0, #0
	mov	sb, r0
.L08076F38:
	adds	r4, r0, #0
	str	r4, [sp, #0x70]
	ldr	r2, [r5]
	adds	r3, r4, #0
	mov	r7, r8
	adds	r7, #1
	str	r7, [sp, #0x5c]
	b	.L08076F5C
.L08076F48:
	cmp	r3, #0
	beq	.L08076F58
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076F58:
	adds	r2, #0x10
	adds	r3, #0x10
.L08076F5C:
	ldr	r0, [sp, #0x6c]
	cmp	r2, r0
	bne	.L08076F48
	adds	r4, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L08076F7E
	cmp	r4, #0
	beq	.L08076F7A
	adds	r0, r4, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076F7A:
	adds	r4, #0x10
	b	.L08076FA0
.L08076F7E:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08076F9E
.L08076F86:
	cmp	r2, #0
	beq	.L08076F96
	adds	r0, r2, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08076F96:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08076F86
.L08076F9E:
	adds	r4, r2, #0
.L08076FA0:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08076FB0
.L08076FAA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08076FAA
.L08076FB0:
	cmp	r0, #0
	beq	.L08076FB8
	bl	func_080CFAE4
.L08076FB8:
	ldr	r0, [sp, #0x70]
	add	r0, sb
	ldr	r7, [sp, #0x70]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08076FC4:
	ldr	r0, [sp, #0x5c]
	mov	r8, r0
	ldr	r1, [sp, #0x54]
	ldr	r0, [r1, #4]
	ldr	r1, [r1]
	subs	r0, r0, r1
	asrs	r0, r0, #4
	cmp	r8, r0
	bhs	.L08076FD8
	b	.L08076E90
.L08076FD8:
	mov	r2, sl
	ldr	r0, [r2, #4]
	movs	r1, #0xb2
	lsls	r1, r1, #3
	add	r1, sl
	movs	r3, #0
	ldrsh	r1, [r1, r3]
	bl	func_080758E4
	movs	r0, #1
	add	sp, #0x74
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00D222B2
	.word	0x80011880
	.word	0x00004770
	.word	0x210E6840
	.word	0x38A05E40
	.word	0x14000400
	.word	0x00004770
	.word	0x47706840
	.word	0x47706800
	.size func_08076AE0, .-func_08076AE0

@ ------------------------------------------------------------
@ func_08077020  @ ROM 0x077020  (144 bytes, 68 ins)  [Stan: func_080773E8 @ 080773E8]
@   refs: 0x080E6FC8, 0x080FBC88
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077020
	.type func_08077020, %function
func_08077020:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	mov	r3, sp
	movs	r1, #0x1e
	movs	r2, #1
	movs	r5, #0
	mov	r0, sp
	strh	r1, [r0]
	movs	r6, #1
	strh	r2, [r3, #2]
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_080084E4
	ldr	r0, [pc, #0x70]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r4, #0
	adds	r0, #0xc
	movs	r1, #1
	bl	func_08008B5C
	add	r2, sp, #4
	movs	r0, #0x1c
	movs	r1, #2
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp, #4]
	adds	r1, r4, #0
	adds	r1, #0x14
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [pc, #0x44]
	adds	r1, r4, r0
	ldr	r0, [pc, #0x44]
	strh	r0, [r1]
	ldr	r1, [pc, #0x44]
	adds	r0, r4, r1
	strh	r5, [r0]
	adds	r1, #2
	adds	r0, r4, r1
	strh	r5, [r0]
	adds	r1, #4
	adds	r0, r4, r1
	str	r5, [r0]
	adds	r1, #4
	adds	r0, r4, r1
	str	r5, [r0]
	adds	r1, #4
	adds	r0, r4, r1
	str	r5, [r0]
	adds	r1, #4
	adds	r0, r4, r1
	strb	r6, [r0]
	adds	r1, #2
	adds	r0, r4, r1
	strh	r5, [r0]
	ldr	r0, [pc, #0x20]
	adds	r1, r4, r0
	ldr	r0, [pc, #0x20]
	str	r0, [r1]
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6FC8
	.word	0x00000714
	.word	0x0000FFA0
	.word	0x00000716
	.word	0x0000072C
	.word	0x080FBC88
	.size func_08077020, .-func_08077020

@ ------------------------------------------------------------
@ func_080770C8  @ ROM 0x0770C8  (728 bytes, 126 ins)  [Stan: func_08077490 @ 08077490]
@   refs: 0x08077184, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080770C8
	.type func_080770C8, %function
func_080770C8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r5, r1, #0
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
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x6c]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	adds	r0, r5, #0
	bl	func_080773A8
	adds	r0, r5, #0
	bl	func_0807753C
	adds	r0, r5, #0
	adds	r0, #8
	movs	r1, #0x24
	bl	func_08008B74
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x4c]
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
	movs	r7, #0
	add	r0, sp, #8
	mov	r8, r0
	add	r1, sp, #0xc
	mov	sl, r1
.L08077150:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	cmp	r0, #6
	bls	.L0807716A
	b	.L0807732E
.L0807716A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0000072A
	.word	0x08077184
	.word	0x080771A0
	.word	0x080771D0
	.word	0x080771EC
	.word	0x08077260
	.word	0x080772D0
	.word	0x080772F0
	.word	0x08077320
	.word	0x192A4C09
	.word	0x80112100
	.word	0x00F626E3
	.word	0x800119A8
	.word	0x00C020E4
	.word	0x88101829
	.word	0x60080400
	.word	0x18A94A03
	.word	0x80082001
	.word	0x0000E0B3
	.word	0x00000716
	.word	0x0000072A
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x4B02E0A7
	.word	0x200218E9
	.word	0xE0A28008
	.word	0x0000072A
	.word	0x192B4C16
	.word	0x4C168819
	.word	0x40081C20
	.word	0x00F626E3
	.word	0x801019AA
	.word	0x00C020E4
	.word	0x68081829
	.word	0x02362680
	.word	0x60081980
	.word	0x80181400
	.word	0x40208811
	.word	0xD0024281
	.word	0xF0001C28
	.word	0x490BF9C1
	.word	0x68001868
	.word	0xDC00287F
	.word	0x4A09E07F
	.word	0x4B0918A9
	.word	0x880018E8
	.word	0x60080400
	.word	0x19294C07
	.word	0x80082003
	.word	0x0000E073
	.word	0x00000716
	.word	0x0000FFF0
	.word	0x0000071C
	.word	0x00000724
	.word	0x00000714
	.word	0x0000072A
	.word	0x19AA4E16
	.word	0x4B168811
	.word	0x40081C18
	.word	0x00E424E3
	.word	0x80081929
	.word	0x19AC360A
	.word	0x26806820
	.word	0x19800236
	.word	0x14006020
	.word	0x88098010
	.word	0x42814018
	.word	0x1C28D002
	.word	0xF988F000
	.word	0x1868490B
	.word	0x19896801
	.word	0x14096001
	.word	0x18A84A09
	.word	0x04098001
	.word	0xD1402900
	.word	0x00402096
	.word	0x4B066020
	.word	0x200418E9
	.word	0xE0388008
	.word	0x00000716
	.word	0x0000FFF0
	.word	0x00000724
	.word	0x00000714
	.word	0x0000072A
	.word	0x00E424E4
	.word	0x68081929
	.word	0x60083801
	.word	0xDA262800
	.word	0x19A94E02
	.word	0x80082005
	.word	0x0000E021
	.word	0x0000072A
	.word	0x49099801
	.word	0x2201300C
	.word	0xF7922300
	.word	0x1C28F841
	.word	0xFB22F791
	.word	0x99016882
	.word	0xF05B6912
	.word	0x4803FEDF
	.word	0x20061829
	.word	0xE00A8008
	.word	0x00000889
	.word	0x0000072A
	.word	0x68019801
	.word	0x43084248
	.word	0xDB002800
	.byte	0x01
	.byte	0x27
.L0807732E:
	adds	r0, r5, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x68]
	adds	r1, r5, r3
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x16]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r4, [pc, #0x58]
	adds	r1, r5, r4
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x1a]
	cmp	r7, #1
	beq	.L08077358
	b	.L08077150
.L08077358:
	movs	r0, #0
	str	r0, [sp, #8]
	mov	r6, r8
	str	r6, [sp, #0xc]
	mov	r1, sl
	str	r0, [r1, #4]
	str	r0, [r6]
	mov	r2, sb
	str	r0, [r2]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L0807737C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807737C:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0807738E
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807738E:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000716
	.word	0x00000714
	.size func_080770C8, .-func_080770C8

@ ------------------------------------------------------------
@ func_080773A8  @ ROM 0x0773A8  (348 bytes, 157 ins)  [Stan: func_08077810 @ 08077810]
@   refs: 0x084D4DDC, 0x084D529C, 0x084D52BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080773A8
	.type func_080773A8, %function
func_080773A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x150]
	add	sp, r4
	adds	r5, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r1, [pc, #0x104]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r6, #1
	rsbs	r6, r6, #0
	ldr	r0, [pc, #0xfc]
	mov	sb, r0
	movs	r1, #0x80
	lsls	r1, r1, #4
	mov	r8, r1
	adds	r0, r6, #0
	mov	r1, sb
	mov	r2, r8
	bl	func_08008EC0
	ldr	r1, [pc, #0xec]
	adds	r0, r6, #0
	mov	r2, r8
	bl	func_08008EC0
	adds	r0, r5, #0
	bl	func_08008920
	mov	r1, sp
	movs	r3, #0xc8
	lsls	r3, r3, #3
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r7, #0
	mov	sl, r7
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0xc8]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r5, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r7, [pc, #0xbc]
	adds	r1, r7, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	ldr	r0, [pc, #0xb8]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0xb0]
	movs	r4, #0xa0
	lsls	r4, r4, #0x13
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0xa8]
	mov	r1, sb
	bl	func_080D07E4
	mov	r0, sl
	strh	r0, [r4]
	ldr	r1, [pc, #0xa0]
	ldr	r2, [pc, #0xa0]
	adds	r0, r2, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r3, [pc, #0x9c]
	adds	r0, r3, #0
	strh	r0, [r1]
	add	r4, sp, #4
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_08008EC0
	ldr	r6, [pc, #0x90]
	movs	r2, #0
	mov	sb, r4
	movs	r7, #6
	add	r7, sp, r7
	mov	r8, r7
.L080774AE:
	movs	r5, #0
	lsls	r1, r2, #7
	lsls	r0, r2, #1
	adds	r4, r6, #0
	adds	r4, #0x38
	adds	r2, #1
	mov	sl, r2
	adds	r0, #1
	lsls	r0, r0, #6
	adds	r3, r6, #0
	adds	r3, #0x1c
	mov	r7, r8
	adds	r2, r0, r7
	add	r1, r8
.L080774CA:
	adds	r0, r6, r5
	strh	r0, [r1]
	strh	r3, [r2]
	adds	r3, #1
	adds	r2, #2
	adds	r1, #2
	adds	r5, #1
	cmp	r5, #0x1b
	ble	.L080774CA
	lsls	r0, r4, #0x10
	lsrs	r6, r0, #0x10
	mov	r2, sl
	cmp	r2, #0xf
	ble	.L080774AE
	ldr	r1, [pc, #0x28]
	movs	r2, #0x80
	lsls	r2, r2, #4
	mov	r0, sb
	bl	func_08008E6C
	ldr	r3, [pc, #0x44]
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFF7FC
	.word	0x06007FE0
	.word	0x0600E800
	.word	0x0600F000
	.word	0x00001D42
	.word	0x00001E42
	.word	0x084D4DDC
	.word	0x084D529C
	.word	0x084D52BC
	.word	0x05000042
	.word	0x00007BDE
	.word	0x00003DEF
	.word	0x00002060
	.word	0x00000804
	.size func_080773A8, .-func_080773A8

@ ------------------------------------------------------------
@ func_0807753C  @ ROM 0x07753C  (96 bytes, 45 ins)  [Stan: func_080779B4 @ 080779B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807753C
	.type func_0807753C, %function
func_0807753C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r1, [pc, #0x50]
	movs	r2, #0xe0
	lsls	r2, r2, #4
	movs	r0, #0
	bl	func_08008EC0
	mov	r5, sp
	movs	r0, #0x1c
	mov	sb, r0
	movs	r0, #2
	mov	r8, r0
	adds	r4, #0x14
	ldr	r7, [pc, #0x3c]
	movs	r6, #8
.L08077564:
	mov	r0, sb
	strh	r0, [r5]
	mov	r0, r8
	strh	r0, [r5, #2]
	ldr	r0, [sp]
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	adds	r0, r4, #0
	adds	r1, r7, #0
	movs	r2, #0xe0
	lsls	r2, r2, #3
	bl	func_08008E6C
	movs	r0, #0xe0
	lsls	r0, r0, #3
	adds	r7, r7, r0
	subs	r6, #1
	cmp	r6, #0
	bge	.L08077564
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06000C00
	.word	0x06001A00
	.size func_0807753C, .-func_0807753C

@ ------------------------------------------------------------
@ func_080775A4  @ ROM 0x0775A4  (548 bytes, 258 ins)  [Stan: func_08077A1C @ 08077A1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080775A4
	.type func_080775A4, %function
func_080775A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x54
	adds	r5, r0, #0
	ldr	r0, [pc, #0xe0]
	adds	r4, r5, r0
	ldr	r0, [r4]
	adds	r0, #0xb
	mov	r8, r0
	movs	r0, #0xf
	mov	r1, r8
	ands	r1, r0
	mov	r8, r1
	add	r2, sp, #0x40
	movs	r0, #0x1c
	movs	r1, #2
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp, #0x40]
	adds	r1, r5, #0
	adds	r1, #0x14
	movs	r2, #0
	bl	func_0804E5C8
	movs	r3, #0xe5
	lsls	r3, r3, #3
	adds	r2, r5, r3
	ldrb	r0, [r2]
	add	r7, sp, #0x30
	cmp	r0, #0
	beq	.L080776A0
	ldr	r0, [r4]
	ldr	r4, [pc, #0xac]
	adds	r1, r5, r4
	ldr	r1, [r1]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L0807769C
	add	r2, sp, #0x2c
	add	r6, sp, #0x44
	mov	sb, r6
	movs	r1, #0x20
	mov	r0, sp
	adds	r0, #0x2a
.L08077606:
	strb	r1, [r0]
	subs	r0, #1
	add	r3, sp, #0xc
	cmp	r0, r3
	bge	.L08077606
	movs	r0, #0
	strb	r0, [r2]
	movs	r3, #0
	ldr	r4, [pc, #0x7c]
	adds	r0, r5, r4
	ldr	r0, [r0]
	ldr	r6, [pc, #0x78]
	adds	r1, r5, r6
	ldr	r1, [r1]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r1, [r0]
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L08077638
.L0807762E:
	adds	r3, #1
	adds	r0, r1, r3
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0807762E
.L08077638:
	cmp	r3, #0
	ble	.L0807766E
	movs	r0, #0x1c
	subs	r0, r0, r3
	asrs	r6, r0, #1
	movs	r2, #0
	cmp	r2, r3
	bge	.L0807766E
	ldr	r1, [pc, #0x48]
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r4, [pc, #0x48]
	adds	r1, r5, r4
	ldr	r1, [r1]
	lsls	r0, r0, #2
	adds	r4, r0, r1
	adds	r1, r6, #0
	add	r1, sp, r1
	adds	r1, #0xc
.L0807765E:
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	strb	r0, [r1]
	adds	r1, #1
	adds	r2, #1
	cmp	r2, r3
	blt	.L0807765E
.L0807766E:
	movs	r3, #0
	movs	r4, #1
	movs	r1, #0x1c
	movs	r2, #2
	add	r0, sp, #0x44
	strh	r1, [r0]
	mov	r6, sb
	strh	r2, [r6, #2]
	ldr	r0, [sp, #0x44]
	adds	r1, r5, #0
	adds	r1, #0x14
	add	r2, sp, #0xc
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r4, [sp, #8]
	movs	r2, #0
	bl	func_0804E780
	b	.L080776A0
	.word	0x0000071C
	.word	0x0000072C
.L0807769C:
	movs	r0, #0
	strb	r0, [r2]
.L080776A0:
	ldr	r3, [pc, #0x4c]
	adds	r1, r5, r3
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
	adds	r0, r5, #0
	bl	func_08008918
	adds	r1, r5, #0
	adds	r1, #0x14
	adds	r5, r0, #0
	mov	r4, r8
	lsls	r2, r4, #3
	subs	r2, r2, r4
	lsls	r2, r2, #8
	ldr	r6, [pc, #0x34]
	adds	r2, r2, r6
	add	r0, sp, #0x30
	movs	r3, #0xe0
	lsls	r3, r3, #3
	bl	func_08008F14
	mov	r8, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080776F8
	cmp	r1, #0
	beq	.L080776E6
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080776E6:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080777B8
	.word	0x071C0000
	.word	0x0C000000
	.byte	0x00
	.byte	0x06
.L080776F8:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L08077710
	adds	r0, r1, #0
.L08077710:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807772E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08077732
	mov	r0, sb
	bl	func_080D3378
	b	.L08077732
.L0807772E:
	movs	r0, #0
	mov	sb, r0
.L08077732:
	adds	r4, r0, #0
	str	r4, [sp, #0x50]
	ldr	r2, [r5]
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L08077756
.L0807773E:
	cmp	r3, #0
	beq	.L0807774E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807774E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0807773E
.L08077756:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x4c]
	cmp	r0, #1
	bne	.L08077772
	cmp	r4, #0
	beq	.L0807776E
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807776E:
	adds	r4, #0x10
	b	.L08077794
.L08077772:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08077792
.L0807777A:
	cmp	r2, #0
	beq	.L0807778A
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807778A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807777A
.L08077792:
	adds	r4, r2, #0
.L08077794:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080777A4
.L0807779E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807779E
.L080777A4:
	cmp	r0, #0
	beq	.L080777AC
	bl	func_080CFAE4
.L080777AC:
	ldr	r0, [sp, #0x50]
	add	r0, sb
	ldr	r7, [sp, #0x50]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080777B8:
	add	sp, #0x54
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080775A4, .-func_080775A4

@ ------------------------------------------------------------
@ func_080777C8  @ ROM 0x0777C8  (40 bytes, 18 ins)  [Stan: func_08077C40 @ 08077C40]
@   refs: 0x080E6FD4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080777C8
	.type func_080777C8, %function
func_080777C8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xe6
	lsls	r0, r0, #3
	bl	func_080005D4
	bl	func_08077020
	str	r0, [r4, #4]
	ldr	r1, [r5]
	movs	r0, #0
	str	r0, [r5]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E6FD4
	.word	0x1C04B530
	.word	0x480D1C0D
	.word	0x68A16020
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFC5EF05B
	.word	0x29006861
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF05B2103
	.word	0x1C20FC55
	.word	0xF7881C29
	.word	0xBC30FFE1
	.word	0x4700BC01
	.word	0x080E6FD4
	.word	0xB081B530
	.word	0x1C0C1C05
	.word	0x46686861
	.word	0xFC42F7FF
	.word	0x29009900
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF05B2103
	.word	0x68A1FC3B
	.word	0x60A02000
	.word	0x1C286029
	.word	0xBC30B001
	.word	0x4708BC02
	.size func_080777C8, .-func_080777C8

@ ------------------------------------------------------------
@ func_08077868  @ ROM 0x077868  (122 bytes, 48 ins)  [Stan: func_08077CE0 @ 08077CE0]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077868
	.type func_08077868, %function
func_08077868:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009308
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	b	.L080778C8
	.word	0x080E4FC0
	.word	0x00000889
.L080778BC:
	adds	r0, r5, #0
	bl	func_08078150
	adds	r0, r5, #0
	bl	func_080087D0
.L080778C8:
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080778BC
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080094C0
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08077868, .-func_08077868

@ ------------------------------------------------------------
@ func_080778E4  @ ROM 0x0778E4  (122 bytes, 48 ins)  [Stan: func_08077D5C @ 08077D5C]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080778E4
	.type func_080778E4, %function
func_080778E4:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	adds	r0, r5, #0
	bl	func_08008920
	adds	r1, r0, #0
	add	r4, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #0xc]
	add	r0, sp, #0x10
	bl	func_08009308
	ldr	r1, [pc, #0x20]
	add	r0, sp, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	b	.L08077944
	.word	0x080E4FC0
	.word	0x00000889
.L08077938:
	adds	r0, r5, #0
	bl	func_08078150
	adds	r0, r5, #0
	bl	func_080087D0
.L08077944:
	ldr	r1, [sp, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08077938
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080094C0
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080778E4, .-func_080778E4

@ ------------------------------------------------------------
@ func_08077960  @ ROM 0x077960  (90 bytes, 39 ins)  [Stan: func_08077DD8 @ 08077DD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077960
	.type func_08077960, %function
func_08077960:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x30
	adds	r4, r0, #0
	movs	r0, #0
	mov	sb, r0
	add	r0, sp, #0xc
	movs	r1, #0
	bl	func_080091F0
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
	adds	r4, #0x18
	str	r5, [sp]
	str	r0, [sp, #4]
	mov	r0, sb
	str	r0, [sp, #8]
	adds	r0, r4, #0
	add	r1, sp, #0xc
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
	add	sp, #0x30
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08077960, .-func_08077960

@ ------------------------------------------------------------
@ func_080779BC  @ ROM 0x0779BC  (46 bytes, 23 ins)  [Stan: func_08077E34 @ 08077E34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080779BC
	.type func_080779BC, %function
func_080779BC:
	push	{r4, r5, r6, lr}
	movs	r3, #0
	lsls	r5, r1, #0xb
	movs	r6, #0xc0
	lsls	r6, r6, #0x13
.L080779C6:
	movs	r1, #0
	lsls	r0, r3, #6
	adds	r4, r3, #1
	adds	r0, r0, r6
	adds	r3, r5, r0
.L080779D0:
	ldrh	r0, [r2]
	strh	r0, [r3]
	adds	r2, #2
	adds	r3, #2
	adds	r1, #1
	cmp	r1, #0x1d
	bls	.L080779D0
	adds	r3, r4, #0
	cmp	r3, #0xc
	bls	.L080779C6
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080779BC, .-func_080779BC

@ ------------------------------------------------------------
@ func_080779EC  @ ROM 0x0779EC  (90 bytes, 45 ins)  [Stan: func_08077E64 @ 08077E64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080779EC
	.type func_080779EC, %function
func_080779EC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r4, r1, #0
	adds	r6, r2, #0
	ldr	r0, [sp, #0x1c]
	ldr	r1, [sp, #0x20]
	ldr	r2, [sp, #0x24]
	adds	r5, r6, r0
	adds	r1, r1, r3
	mov	sb, r1
	cmp	r3, sb
	bhs	.L08077A3A
	lsls	r0, r6, #1
	mov	r8, r0
	lsls	r4, r4, #0xb
	mov	ip, r4
.L08077A10:
	adds	r1, r6, #0
	adds	r4, r3, #1
	cmp	r1, r5
	bhs	.L08077A34
	lsls	r0, r3, #6
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r0, r0, r3
	add	r0, ip
	mov	r7, r8
	adds	r3, r7, r0
.L08077A26:
	ldrh	r0, [r2]
	strh	r0, [r3]
	adds	r2, #2
	adds	r3, #2
	adds	r1, #1
	cmp	r1, r5
	blo	.L08077A26
.L08077A34:
	adds	r3, r4, #0
	cmp	r3, sb
	blo	.L08077A10
.L08077A3A:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080779EC, .-func_080779EC

@ ------------------------------------------------------------
@ func_08077A48  @ ROM 0x077A48  (384 bytes, 142 ins)  [Stan: func_08077EC0 @ 08077EC0]
@   refs: 0x084DB1DC, 0x084DB4E8, 0x084DB7F4, 0x084DDA8C, 0x084DDB4C, 0x084DDB58, 0x084DDB78, 0x084DDB84 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077A48
	.type func_08077A48, %function
func_08077A48:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r0, [r4, #8]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r6, r0, #0
	movs	r0, #0
	cmp	r6, #3
	bne	.L08077A60
	movs	r0, #1
.L08077A60:
	adds	r5, r0, #0
	ldr	r0, [pc, #0x5c]
	cmp	r5, #0
	beq	.L08077A6A
	ldr	r0, [pc, #0x58]
.L08077A6A:
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0x54]
	cmp	r5, #0
	beq	.L08077A7A
	ldr	r0, [pc, #0x50]
.L08077A7A:
	ldr	r1, [pc, #0x54]
	movs	r2, #0xc0
	bl	func_08008E6C
	ldr	r2, [pc, #0x50]
	cmp	r5, #0
	beq	.L08077A8A
	ldr	r2, [pc, #0x4c]
.L08077A8A:
	adds	r0, r4, #0
	movs	r1, #0x1e
	bl	func_080779BC
	ldr	r2, [pc, #0x48]
	cmp	r5, #0
	beq	.L08077A9A
	ldr	r2, [pc, #0x44]
.L08077A9A:
	adds	r0, r4, #0
	movs	r1, #0x1d
	bl	func_080779BC
	cmp	r6, #0
	bne	.L08077AE8
	movs	r0, #5
	str	r0, [sp]
	movs	r0, #3
	str	r0, [sp, #4]
	ldr	r0, [pc, #0x34]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0x1e
	movs	r2, #0xa
	movs	r3, #0xa
	bl	func_080779EC
	b	.L08077B04
	.word	0x084DB7F4
	.word	0x084DE1D8
	.word	0x084DDA8C
	.word	0x084E0304
	.word	0x05000020
	.word	0x084DB1DC
	.word	0x084DDBC0
	.word	0x084DB4E8
	.word	0x084DDECC
	.word	0x084DDB84
.L08077AE8:
	cmp	r6, #2
	bne	.L08077B04
	movs	r0, #5
	str	r0, [sp]
	movs	r0, #3
	str	r0, [sp, #4]
	ldr	r0, [pc, #0x44]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0x1e
	movs	r2, #0xa
	movs	r3, #0xa
	bl	func_080779EC
.L08077B04:
	cmp	r6, #1
	bne	.L08077B20
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #2
	str	r0, [sp, #4]
	ldr	r0, [pc, #0x2c]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0x1d
	movs	r2, #0x18
	movs	r3, #7
	bl	func_080779EC
.L08077B20:
	ldr	r0, [r4, #8]
	bl	func_08010E28
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077B58
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #2
	str	r0, [sp, #4]
	cmp	r5, #0
	beq	.L08077B48
	ldr	r0, [pc, #8]
	b	.L08077B4A
	.word	0x084DDB58
	.word	0x084DDB78
	.word	0x084E03C4
.L08077B48:
	ldr	r0, [pc, #0x28]
.L08077B4A:
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0x1d
	movs	r2, #0
	movs	r3, #5
	bl	func_080779EC
.L08077B58:
	ldr	r0, [r4, #8]
	bl	func_08010E30
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077B8C
	movs	r0, #2
	str	r0, [sp]
	str	r0, [sp, #4]
	cmp	r5, #0
	beq	.L08077B7C
	ldr	r0, [pc, #8]
	b	.L08077B7E
	.word	0xDB4C0000
	.word	0x03E4084D
	.byte	0x4E
	.byte	0x08
.L08077B7C:
	ldr	r0, [pc, #0x28]
.L08077B7E:
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0x1d
	movs	r2, #0xe
	movs	r3, #5
	bl	func_080779EC
.L08077B8C:
	ldr	r0, [r4, #8]
	bl	func_08010E38
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077BC0
	movs	r0, #3
	str	r0, [sp]
	str	r0, [sp, #4]
	cmp	r5, #0
	beq	.L08077BB0
	ldr	r0, [pc, #8]
	b	.L08077BB2
	.word	0xDBB80000
	.word	0x03D0084D
	.byte	0x4E
	.byte	0x08
.L08077BB0:
	ldr	r0, [pc, #0x14]
.L08077BB2:
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0x1d
	movs	r2, #0x1b
	movs	r3, #6
	bl	func_080779EC
.L08077BC0:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x084DDBA4
	.size func_08077A48, .-func_08077A48

@ ------------------------------------------------------------
@ func_08077BCC  @ ROM 0x077BCC  (630 bytes, 268 ins)  [Stan: func_08078044 @ 08078044]
@   refs: 0x080FC5EC, 0x080FC7E8, 0x080FC7FC, 0x080FC810, 0x080FCCB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077BCC
	.type func_08077BCC, %function
func_08077BCC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	adds	r7, r0, #0
	mov	sl, r1
	str	r2, [sp, #0x24]
	adds	r0, #0x8c
	ldr	r0, [r0]
	adds	r3, r0, r1
	movs	r0, #0xe8
	lsls	r0, r0, #8
	cmp	r3, r0
	ble	.L08077BF0
	adds	r3, r0, #0
	b	.L08077BFA
.L08077BF0:
	ldr	r0, [pc, #0x1c]
	cmp	r3, r0
	bgt	.L08077BFA
	movs	r3, #0x80
	lsls	r3, r3, #4
.L08077BFA:
	adds	r1, r7, #0
	adds	r1, #0x90
	ldr	r0, [r1]
	ldr	r4, [sp, #0x24]
	adds	r2, r0, r4
	movs	r0, #0xc0
	lsls	r0, r0, #7
	cmp	r2, r0
	ble	.L08077C14
	adds	r2, r0, #0
	b	.L08077C1E
	.word	0x000007FF
.L08077C14:
	ldr	r0, [pc, #0x78]
	cmp	r2, r0
	bgt	.L08077C1E
	movs	r2, #0x80
	lsls	r2, r2, #3
.L08077C1E:
	adds	r0, r7, #0
	adds	r0, #0x8c
	str	r3, [r0]
	str	r2, [r1]
	adds	r0, r3, #0
	cmp	r0, #0
	bge	.L08077C2E
	adds	r0, #0xff
.L08077C2E:
	asrs	r0, r0, #8
	mov	sb, r0
	adds	r0, r2, #0
	cmp	r0, #0
	bge	.L08077C3A
	adds	r0, #0xff
.L08077C3A:
	asrs	r0, r0, #8
	mov	r8, r0
	mov	r0, sl
	cmp	r0, #0
	bne	.L08077C94
	ldr	r1, [sp, #0x24]
	cmp	r1, #0
	bne	.L08077C94
	adds	r4, r7, #0
	adds	r4, #0x78
	adds	r0, r4, #0
	bl	func_0805E634
	adds	r0, r7, #0
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r1, [r7, #0x78]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #0x7c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #4
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r7, #0
	adds	r0, #0x20
	mov	r3, r8
	str	r3, [sp]
	adds	r1, r5, #0
	add	r2, sp, #4
	mov	r3, sb
	bl	func_08075744
	b	.L08077CAE
	.word	0x000003FF
.L08077C94:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r1, r0, #0
	adds	r0, r7, #0
	adds	r0, #0x20
	adds	r2, r7, #0
	adds	r2, #0x58
	mov	r4, r8
	str	r4, [sp]
	mov	r3, sb
	bl	func_08075744
.L08077CAE:
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r6, [r0]
	str	r0, [sp, #0x28]
	mov	r0, sl
	cmp	r0, #0
	bne	.L08077CC2
	ldr	r1, [sp, #0x24]
	cmp	r1, #0
	beq	.L08077D7E
.L08077CC2:
	movs	r6, #0x28
	ldr	r0, [r7, #8]
	bl	func_08010E28
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077CEC
	ldr	r3, [pc, #0x14]
	adds	r0, r7, #0
	mov	r1, sb
	mov	r2, r8
	bl	func_08077E4C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077CEC
	movs	r6, #0
	b	.L08077D7A
	.word	0xC7E80000
	.byte	0x0F
	.byte	0x08
.L08077CEC:
	ldr	r0, [r7, #8]
	bl	func_08010E30
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077D14
	ldr	r3, [pc, #0x14]
	adds	r0, r7, #0
	mov	r1, sb
	mov	r2, r8
	bl	func_08077E4C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077D14
	movs	r6, #2
	b	.L08077D7A
	.word	0xC8100000
	.byte	0x0F
	.byte	0x08
.L08077D14:
	ldr	r0, [r7, #8]
	bl	func_08010E38
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077D3C
	ldr	r3, [pc, #0x14]
	adds	r0, r7, #0
	mov	r1, sb
	mov	r2, r8
	bl	func_08077E4C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077D3C
	movs	r6, #1
	b	.L08077D7A
	.word	0xC7FC0000
	.byte	0x0F
	.byte	0x08
.L08077D3C:
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x18]
	adds	r0, r0, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	movs	r1, #9
	cmp	r0, #0
	bge	.L08077D4E
	movs	r1, #3
.L08077D4E:
	adds	r4, r1, #0
	lsls	r0, r4, #2
	adds	r0, r0, r4
	lsls	r5, r0, #2
	b	.L08077D60
	.word	0x00002210
.L08077D5C:
	adds	r5, #0x14
	adds	r4, #1
.L08077D60:
	cmp	r4, #0x27
	bgt	.L08077D7A
	ldr	r3, [pc, #0x24]
	adds	r3, r5, r3
	adds	r0, r7, #0
	mov	r1, sb
	mov	r2, r8
	bl	func_08077E4C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08077D5C
	adds	r6, r4, #0
.L08077D7A:
	ldr	r4, [sp, #0x28]
	str	r6, [r4]
.L08077D7E:
	cmp	r6, #0x1d
	beq	.L08077D9C
	cmp	r6, #0x1d
	bgt	.L08077D90
	cmp	r6, #0xa
	beq	.L08077DB0
	b	.L08077DEC
	.word	0x080FC7E8
.L08077D90:
	cmp	r6, #0x28
	bne	.L08077DEC
	ldr	r4, [pc, #0]
	b	.L08077E10
	.word	0x080FC5EC
.L08077D9C:
	ldrb	r0, [r7, #0x14]
	cmp	r0, #0
	beq	.L08077DAA
	movs	r0, #0x8c
	lsls	r0, r0, #1
	adds	r4, r7, r0
	b	.L08077E10
.L08077DAA:
	adds	r4, r7, #0
	adds	r4, #0x98
	b	.L08077E10
.L08077DB0:
	ldrb	r0, [r7, #0x14]
	cmp	r0, #0
	beq	.L08077DE0
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L08077DD0
	ldr	r4, [pc, #4]
	b	.L08077E10
	.word	0x00001E28
	.word	0x080FCCB8
.L08077DD0:
	ldrb	r0, [r7, #0x14]
	cmp	r0, #0
	beq	.L08077DE0
	ldr	r0, [pc, #4]
	adds	r0, #0xcc
	b	.L08077E0E
	.word	0x080FC7E8
.L08077DE0:
	ldr	r0, [pc, #4]
	adds	r0, #0xc8
	b	.L08077E0E
	.word	0xC7E80000
	.byte	0x0F
	.byte	0x08
.L08077DEC:
	ldrb	r0, [r7, #0x14]
	cmp	r0, #0
	beq	.L08077E04
	ldr	r1, [pc, #0xc]
	lsls	r0, r6, #2
	adds	r0, r0, r6
	lsls	r0, r0, #2
	adds	r1, #4
	b	.L08077E0C
	.word	0xC7E80000
	.byte	0x0F
	.byte	0x08
.L08077E04:
	ldr	r1, [pc, #0x3c]
	lsls	r0, r6, #2
	adds	r0, r0, r6
	lsls	r0, r0, #2
.L08077E0C:
	adds	r0, r0, r1
.L08077E0E:
	ldr	r4, [r0]
.L08077E10:
	cmp	r4, #0
	bne	.L08077E16
	ldr	r4, [pc, #0x30]
.L08077E16:
	movs	r3, #0xcc
	lsls	r3, r3, #1
	adds	r5, r7, r3
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L08077E32
	adds	r0, r7, #0
	adds	r0, #0x18
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	str	r4, [r5]
.L08077E32:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FC7E8
	.word	0x080FC5EC
	.size func_08077BCC, .-func_08077BCC

@ ------------------------------------------------------------
@ func_08077E4C  @ ROM 0x077E4C  (38 bytes, 19 ins)  [Stan: func_080782C4 @ 080782C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077E4C
	.type func_08077E4C, %function
func_08077E4C:
	push	{r4, lr}
	movs	r4, #0
	ldrb	r0, [r3, #0x10]
	cmp	r0, r1
	bhi	.L08077E6A
	ldrb	r0, [r3, #0x12]
	cmp	r1, r0
	bhi	.L08077E6A
	ldrb	r0, [r3, #0x11]
	cmp	r0, r2
	bhi	.L08077E6A
	ldrb	r3, [r3, #0x13]
	cmp	r2, r3
	bhi	.L08077E6A
	movs	r4, #1
.L08077E6A:
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08077E4C, .-func_08077E4C

@ ------------------------------------------------------------
@ func_08077E74  @ ROM 0x077E74  (730 bytes, 345 ins)  [Stan: func_080782EC @ 080782EC]
@   refs: 0x080FCB08, 0x080FCCA8, 0x080FCCB0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08077E74
	.type func_08077E74, %function
func_08077E74:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x4c
	mov	sl, r0
	adds	r3, r1, #0
	str	r2, [sp, #0x40]
	movs	r0, #0xce
	lsls	r0, r0, #1
	add	r0, sl
	ldrh	r0, [r0, #0x20]
	cmp	r2, r0
	blo	.L08077E94
	b	.L0807813E
.L08077E94:
	movs	r6, #0
	ldrh	r0, [r3]
	lsls	r0, r0, #0x16
	lsrs	r1, r0, #0x16
	cmp	r1, #0x33
	bhi	.L08077F22
	lsls	r1, r1, #3
	ldr	r0, [pc, #0x70]
	adds	r7, r1, r0
	ldr	r5, [r7, #4]
	cmp	r5, #0
	beq	.L08077F0A
	ldrb	r1, [r3, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #2]
	ldr	r2, [pc, #0x64]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r4, r0, #0x10
	ldrb	r1, [r3, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #4]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r1, r0, #0x10
	adds	r2, r5, #0
	ldrh	r0, [r2]
	ldrh	r3, [r2, #4]
	cmp	r0, r3
	bhs	.L08077F0A
	ldrh	r0, [r2, #2]
	ldrh	r5, [r2, #6]
	cmp	r0, r5
	bhs	.L08077F0A
.L08077EE0:
	ldrh	r0, [r2]
	cmp	r0, r4
	bgt	.L08077EF8
	ldrh	r0, [r2, #4]
	cmp	r4, r0
	bge	.L08077EF8
	ldrh	r0, [r2, #2]
	cmp	r0, r1
	bgt	.L08077EF8
	ldrh	r3, [r2, #6]
	cmp	r1, r3
	blt	.L08077F1C
.L08077EF8:
	adds	r2, #0xc
	ldrh	r0, [r2]
	ldrh	r5, [r2, #4]
	cmp	r0, r5
	bhs	.L08077F0A
	ldrh	r0, [r2, #2]
	ldrh	r3, [r2, #6]
	cmp	r0, r3
	blo	.L08077EE0
.L08077F0A:
	cmp	r6, #0
	bne	.L08077F44
	adds	r6, r7, #0
	b	.L08077F3E
	.word	0xCB080000
	.word	0x03FF080F
	.byte	0x00
	.byte	0x00
.L08077F1C:
	adds	r6, r2, #0
	adds	r6, #8
	b	.L08077F0A
.L08077F22:
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r0, #0xff
	bhi	.L08077F34
	ldr	r6, [pc, #4]
	b	.L08077F3E
	.word	0xCCA80000
	.byte	0x0F
	.byte	0x08
.L08077F34:
	ldr	r4, [pc, #0x48]
	adds	r0, r1, r4
	cmp	r0, #0xff
	bhi	.L08077F3E
	ldr	r6, [pc, #0x44]
.L08077F3E:
	cmp	r6, #0
	bne	.L08077F44
	b	.L0807813E
.L08077F44:
	mov	sb, sp
	movs	r7, #0xee
	lsls	r7, r7, #1
	add	r7, sl
	add	r5, sp, #0x1c
	mov	r8, r5
	ldr	r3, [r7, #4]
	ldr	r1, [r3, #4]
	cmp	r1, #0
	beq	.L08077F8E
	ldrb	r4, [r6]
.L08077F5A:
	adds	r2, r1, #0
	adds	r2, #0x10
	movs	r5, #0
	ldrb	r0, [r1, #0x10]
	cmp	r0, r4
	blo	.L08077F72
	cmp	r4, r0
	blo	.L08077F74
	ldrb	r0, [r2, #1]
	ldrb	r2, [r6, #1]
	cmp	r0, r2
	bhs	.L08077F74
.L08077F72:
	movs	r5, #1
.L08077F74:
	cmp	r5, #0
	bne	.L08077F88
	adds	r3, r1, #0
	ldr	r1, [r3, #8]
	b	.L08077F8A
	.word	0xFECC0000
	.word	0xCCB0FFFF
	.byte	0x0F
	.byte	0x08
.L08077F88:
	ldr	r1, [r1, #0xc]
.L08077F8A:
	cmp	r1, #0
	bne	.L08077F5A
.L08077F8E:
	mov	r4, r8
	str	r3, [r4]
	movs	r5, #0
	ldr	r0, [r7, #4]
	str	r0, [sp, #0x20]
	movs	r2, #0
	ldr	r1, [sp, #0x1c]
	cmp	r1, r0
	bne	.L08077FA2
	movs	r2, #1
.L08077FA2:
	cmp	r2, #0
	bne	.L08077FC6
	adds	r3, r1, #0
	adds	r3, #0x10
	movs	r4, #0
	ldrb	r2, [r6]
	ldrb	r0, [r1, #0x10]
	cmp	r2, r0
	blo	.L08077FC0
	cmp	r0, r2
	blo	.L08077FC2
	ldrb	r0, [r6, #1]
	ldrb	r3, [r3, #1]
	cmp	r0, r3
	bhs	.L08077FC2
.L08077FC0:
	movs	r4, #1
.L08077FC2:
	cmp	r4, #0
	beq	.L08077FC8
.L08077FC6:
	movs	r5, #1
.L08077FC8:
	cmp	r5, #0
	beq	.L08077FEC
	ldr	r0, [sp, #0x1c]
	str	r0, [sp, #0x28]
	movs	r1, #0
	add	r3, sp, #0x2c
	ldr	r0, [r6]
	str	r0, [sp, #0x2c]
	strb	r1, [r3, #4]
	add	r2, sp, #0x34
	ldr	r0, [sp, #0x28]
	str	r0, [sp, #0x34]
	add	r0, sp, #0x24
	adds	r1, r7, #0
	bl	func_080E27F4
	ldr	r0, [sp, #0x24]
	str	r0, [sp, #0x1c]
.L08077FEC:
	ldr	r1, [sp, #0x1c]
	ldrb	r2, [r6]
	ldrb	r4, [r1, #0x14]
	adds	r0, r4, #1
	strb	r0, [r1, #0x14]
	lsls	r4, r4, #0x18
	ldrb	r5, [r6, #1]
	lsrs	r4, r4, #0x15
	adds	r4, r4, r2
	movs	r1, #0xce
	lsls	r1, r1, #1
	add	r1, sl
	movs	r3, #0x80
	lsls	r3, r3, #1
	add	r0, sp, #0x1c
	ldr	r2, [sp, #0x40]
	bl	func_0805E568
	mov	r7, sb
	str	r4, [r7]
	str	r5, [r7, #4]
	mov	r1, sb
	adds	r1, #8
	add	r0, sp, #0x1c
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	movs	r6, #0xe6
	lsls	r6, r6, #1
	add	r6, sl
	mov	sb, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08078050
	cmp	r1, #0
	beq	.L08078048
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08078048:
	ldr	r0, [r6, #4]
	adds	r0, #0x1c
	str	r0, [r6, #4]
	b	.L0807813E
.L08078050:
	str	r1, [sp, #0x44]
	movs	r0, #1
	str	r0, [sp, #0x3c]
	ldr	r2, [r6]
	adds	r3, r1, #0
	subs	r1, r3, r2
	ldr	r0, [pc, #0x38]
	muls	r0, r1, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x38]
	add	r3, sp, #0x3c
	add	r0, sp, #0x38
	adds	r1, r2, #0
	cmp	r4, #1
	bhs	.L08078070
	adds	r0, r3, #0
.L08078070:
	ldr	r0, [r0]
	adds	r4, r4, r0
	mov	r8, r4
	cmp	r4, #0
	beq	.L0807809C
	lsls	r4, r4, #3
	mov	r5, r8
	subs	r0, r4, r5
	lsls	r5, r0, #2
	adds	r0, r5, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L08078094
	adds	r0, r5, #0
	bl	func_080D3378
.L08078094:
	ldr	r1, [r6]
	b	.L080780A0
	.word	0xB6DB6DB7
.L0807809C:
	movs	r0, #0
	mov	sl, r0
.L080780A0:
	adds	r5, r0, #0
	str	r5, [sp, #0x48]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r7, [sp, #0x44]
	cmp	r2, r7
	beq	.L080780CC
.L080780AE:
	cmp	r3, #0
	beq	.L080780C2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080780C2:
	adds	r2, #0x1c
	adds	r3, #0x1c
	ldr	r0, [sp, #0x44]
	cmp	r2, r0
	bne	.L080780AE
.L080780CC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080780EC
	cmp	r5, #0
	beq	.L080780E8
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080780E8:
	adds	r5, #0x1c
	b	.L08078112
.L080780EC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08078110
.L080780F4:
	cmp	r2, #0
	beq	.L08078108
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08078108:
	subs	r3, #1
	adds	r2, #0x1c
	cmp	r3, #0
	bne	.L080780F4
.L08078110:
	adds	r5, r2, #0
.L08078112:
	ldr	r3, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r3
	beq	.L08078122
.L0807811C:
	adds	r0, #0x1c
	cmp	r0, r3
	bne	.L0807811C
.L08078122:
	cmp	r1, #0
	beq	.L0807812C
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0807812C:
	mov	r1, sl
	mov	r2, r8
	subs	r0, r1, r2
	lsls	r0, r0, #2
	ldr	r3, [sp, #0x48]
	adds	r0, r0, r3
	str	r3, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807813E:
	add	sp, #0x4c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08077E74, .-func_08077E74

@ ------------------------------------------------------------
@ func_08078150  @ ROM 0x078150  (142 bytes, 63 ins)  [Stan: func_080785C8 @ 080785C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08078150
	.type func_08078150, %function
func_08078150:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x24
	adds	r6, r0, #0
	bl	func_08077960
	movs	r1, #0xe6
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r5, [r0]
	ldr	r7, [r0, #4]
	cmp	r5, r7
	beq	.L080781A8
.L08078168:
	adds	r0, r6, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r1, [r5, #8]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x14]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0xc]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r0, sp, #4
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r3, [r5]
	ldr	r0, [r5, #4]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r0, #0x20
	adds	r1, r4, #0
	add	r2, sp, #4
	bl	func_08075744
	adds	r5, #0x1c
	cmp	r5, r7
	bne	.L08078168
.L080781A8:
	ldr	r0, [r6, #8]
	ldr	r1, [pc, #0x34]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080781D6
	adds	r0, r6, #0
	bl	func_08008928
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008948
	adds	r1, r6, #0
	adds	r1, #0x1c
	str	r0, [sp]
	adds	r0, r1, #0
	movs	r1, #0x98
	movs	r2, #0x50
	adds	r3, r4, #0
	bl	func_0803C58C
.L080781D6:
	add	sp, #0x24
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00002210
	.size func_08078150, .-func_08078150

@ ------------------------------------------------------------
@ func_080781E4  @ ROM 0x0781E4  (1158 bytes, 492 ins)  [Stan: func_0807865C @ 0807865C]
@   refs: 0x080E6FE4, 0x080E6FF0, 0x080FBE92, 0x080FBE9C, 0x080FBEA4, 0x080FBEB8, 0x084AE370, 0x084D977C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080781E4
	.type func_080781E4, %function
func_080781E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x90
	str	r0, [sp, #0x78]
	adds	r4, r1, #0
	str	r2, [sp, #0x7c]
	adds	r6, r3, #0
	ldr	r0, [pc, #0x384]
	ldr	r1, [sp, #0x78]
	str	r0, [r1]
	movs	r0, #0xf6
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r1, r0, #0
	ldr	r2, [sp, #0x7c]
	ldr	r0, [r2]
	movs	r3, #0
	mov	r8, r3
	str	r3, [r2]
	str	r0, [sp, #0xc]
	add	r5, sp, #0x10
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_0800844C
	ldr	r0, [pc, #0x364]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	ldr	r0, [sp, #0xc]
	mov	r1, r8
	str	r1, [sp, #0xc]
	str	r0, [r7, #0xc]
	str	r6, [r7, #0x10]
	strb	r1, [r7, #0x14]
	adds	r0, r5, #0
	bl	func_08008364
	add	r0, sp, #0x14
	bl	func_08007714
	add	r4, sp, #0x14
	adds	r0, r7, #0
	adds	r0, #0x18
	mov	r2, r8
	str	r2, [sp]
	str	r5, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0xf
	bl	func_08050A4C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0800836C
	adds	r0, r7, #0
	adds	r0, #0x1c
	bl	func_0803C344
	adds	r0, r7, #0
	adds	r0, #0x20
	bl	func_0807530C
	adds	r5, r7, #0
	adds	r5, #0x28
	ldr	r1, [pc, #0x30c]
	adds	r0, r5, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x58
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_0805E4D4
	adds	r0, r7, #0
	adds	r0, #0x78
	adds	r1, r5, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x8c
	mov	r3, r8
	str	r3, [r0]
	adds	r0, #4
	str	r3, [r0]
	adds	r1, r7, #0
	adds	r1, #0x94
	movs	r0, #0x28
	str	r0, [r1]
	movs	r0, #0x98
	adds	r0, r0, r7
	mov	sl, r0
	strb	r3, [r0]
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	sb, r1
	mov	r2, r8
	strb	r2, [r1]
	movs	r3, #0xcc
	lsls	r3, r3, #1
	adds	r0, r7, r3
	mov	r1, r8
	str	r1, [r0]
	movs	r2, #0xce
	lsls	r2, r2, #1
	adds	r6, r7, r2
	ldr	r1, [pc, #0x2b4]
	adds	r0, r6, #0
	bl	func_0805E410
	movs	r3, #0xe6
	lsls	r3, r3, #1
	adds	r0, r7, r3
	mov	r1, r8
	str	r1, [r0]
	str	r1, [r0, #4]
	movs	r2, #0xea
	lsls	r2, r2, #1
	adds	r0, r7, r2
	str	r1, [r0, #4]
	adds	r3, #0x10
	adds	r4, r7, r3
	str	r1, [r4, #4]
	movs	r0, #0x18
	bl	func_080CFA7C
	cmp	r0, #0
	bne	.L08078306
	movs	r0, #0x18
	bl	func_080D3378
.L08078306:
	str	r0, [r4, #4]
	mov	r1, r8
	str	r1, [r4, #8]
	str	r1, [r4, #0xc]
	strb	r1, [r0]
	str	r1, [r0, #4]
	ldr	r0, [r4, #4]
	str	r0, [r0, #8]
	ldr	r0, [r4, #4]
	str	r0, [r0, #0xc]
	movs	r4, #0
	ldrh	r5, [r5, #0x22]
	mov	r2, sl
	str	r2, [sp, #0x8c]
	mov	r3, sb
	str	r3, [sp, #0x84]
	mov	sb, r6
	mov	r0, sp
	adds	r0, #0x24
	str	r0, [sp, #0x80]
	mov	r1, sp
	adds	r1, #0x64
	str	r1, [sp, #0x88]
	add	r2, sp, #0x6c
	mov	sl, r2
	cmp	r4, r5
	bhs	.L08078358
.L0807833C:
	add	r0, sp, #0x24
	adds	r1, r7, #0
	adds	r1, #0x28
	adds	r2, r4, #0
	bl	func_0805E4D4
	adds	r0, r7, #0
	adds	r0, #0x20
	add	r1, sp, #0x24
	bl	func_08075444
	adds	r4, #1
	cmp	r4, r5
	blo	.L0807833C
.L08078358:
	ldr	r1, [pc, #0x234]
	add	r0, sp, #0x24
	movs	r2, #8
	bl	func_080D314C
	movs	r6, #0
	mov	r8, sl
.L08078366:
	lsls	r0, r6, #1
	ldr	r3, [sp, #0x80]
	adds	r0, r3, r0
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x88]
	mov	r1, sb
	bl	func_0805E4A4
	ldr	r0, [sp, #0x64]
	ldr	r1, [sp, #0x68]
	str	r0, [sp, #0x6c]
	str	r1, [sp, #0x70]
	movs	r4, #0
	ldr	r0, [sp, #0x6c]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0807838C
	mov	r0, sl
	ldrh	r1, [r0, #4]
.L0807838C:
	adds	r5, r1, #0
	adds	r6, #1
	cmp	r4, r5
	bhs	.L080783B6
.L08078394:
	lsls	r0, r4, #2
	mov	r2, r8
	ldr	r1, [r2]
	adds	r1, r1, r0
	ldrh	r2, [r1]
	add	r0, sp, #0x44
	mov	r1, sb
	bl	func_0805E4D4
	adds	r0, r7, #0
	adds	r0, #0x20
	add	r1, sp, #0x44
	bl	func_08075444
	adds	r4, #1
	cmp	r4, r5
	blo	.L08078394
.L080783B6:
	cmp	r6, #3
	bls	.L08078366
	ldr	r0, [r7, #8]
	adds	r0, #0x14
	bl	func_08009AFC
	mov	sb, r0
	ldr	r6, [sp, #0x8c]
	mov	r4, sb
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r3, r6, r0
	mov	r8, r3
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080783FA
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080783E8
	adds	r4, r5, #0
.L080783E8:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080783FA:
	ldr	r1, [pc, #0x198]
	mov	sb, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r2, r6, r0
	mov	r8, r2
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08078430
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0807841E
	adds	r4, r5, #0
.L0807841E:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r3, r8
	adds	r1, r3, r4
	movs	r0, #0
	strb	r0, [r1]
.L08078430:
	ldr	r0, [pc, #0x164]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08078462
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08078452
	adds	r4, r5, #0
.L08078452:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08078462:
	ldr	r0, [r7, #8]
	adds	r0, #0x14
	bl	func_08009AFC
	mov	sb, r0
	ldr	r6, [sp, #0x84]
	mov	r4, sb
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080784A2
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08078490
	adds	r4, r5, #0
.L08078490:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r2, r8
	adds	r1, r2, r4
	movs	r0, #0
	strb	r0, [r1]
.L080784A2:
	ldr	r3, [pc, #0xf8]
	mov	r8, r3
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	movs	r1, #0x7f
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080784D4
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080784C4
	adds	r4, r5, #0
.L080784C4:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080784D4:
	ldr	r4, [r7, #8]
	ldr	r0, [pc, #0xc8]
	adds	r5, r4, r0
	add	r0, sp, #0x2c
	adds	r1, r5, #0
	bl	func_0800E904
	adds	r0, r7, #0
	add	r1, sp, #0x2c
	movs	r2, #0
	bl	func_08077E74
	ldr	r1, [r7, #8]
	ldr	r2, [pc, #0xb4]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	blt	.L0807850E
	ldr	r3, [pc, #0xac]
	adds	r1, r1, r3
	add	r0, sp, #0x2c
	bl	func_0809AB4C
	adds	r0, r7, #0
	add	r1, sp, #0x2c
	movs	r2, #1
	bl	func_08077E74
.L0807850E:
	adds	r0, r5, #0
	bl	func_0800E914
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807854C
	ldr	r0, [pc, #0x90]
	adds	r4, r4, r0
	adds	r0, r4, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08078534
	adds	r0, r4, #0
	bl	func_0800F1E4
	cmp	r0, #4
	beq	.L0807854C
.L08078534:
	ldr	r1, [r7, #8]
	movs	r2, #0xe5
	lsls	r2, r2, #5
	adds	r1, r1, r2
	add	r0, sp, #0x2c
	bl	func_0800FFC0
	adds	r0, r7, #0
	add	r1, sp, #0x2c
	movs	r2, #3
	bl	func_08077E74
.L0807854C:
	adds	r0, r5, #0
	bl	func_0800E920
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807862E
	adds	r4, r5, #0
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080785BA
	adds	r0, r4, #0
	bl	func_0800F1E4
	cmp	r0, #1
	bne	.L080785BA
	adds	r0, r4, #0
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x74
	b	.L080785B0
	.word	0x6FF00000
	.word	0x6FE4080E
	.word	0xE370080E
	.word	0x977C084A
	.word	0xBE92084D
	.word	0xBE9C080F
	.word	0xBEA4080F
	.word	0xBEB8080F
	.word	0x1BD8080F
	.word	0x219C0000
	.word	0x1C700000
	.word	0x1C2C0000
	.byte	0x00
	.byte	0x00
.L080785B0:
	strb	r1, [r0]
	bl	func_0800DF34
	cmp	r0, #0x35
	beq	.L0807862E
.L080785BA:
	adds	r0, r5, #0
	adds	r0, #0x60
	movs	r1, #0x35
	bl	func_0800F6F4
	cmp	r0, #0
	bge	.L0807862E
	ldr	r0, [r7, #8]
	movs	r3, #0xfa
	lsls	r3, r3, #1
	adds	r0, r0, r3
	bl	func_0800BF14
	cmp	r0, #0
	beq	.L080785E2
	movs	r1, #0x35
	bl	func_0800BA24
	cmp	r0, #0
	bge	.L080785F8
.L080785E2:
	ldr	r1, [r7, #8]
	ldr	r0, [pc, #0xc]
	adds	r1, r1, r0
	adds	r0, r7, #0
	movs	r2, #2
	bl	func_08077E74
	b	.L0807862E
	.word	0x1CCC0000
	.byte	0x00
	.byte	0x00
.L080785F8:
	add	r1, sp, #0x2c
	movs	r4, #0x1d
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x6c]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r4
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
	adds	r0, r7, #0
	movs	r2, #2
	bl	func_08077E74
.L0807862E:
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08078640
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08078640:
	ldr	r1, [sp, #0x78]
	str	r7, [r1, #4]
	ldr	r2, [sp, #0x7c]
	ldr	r1, [r2]
	cmp	r1, #0
	beq	.L08078658
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08078658:
	ldr	r0, [sp, #0x78]
	add	sp, #0x90
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x1C04B530
	.word	0x48091C0D
	.word	0x68616020
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFD20F05A
	.word	0x1C291C20
	.word	0xF8ACF788
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x080E6FF0
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB091B4E0
	.word	0x900E900D
	.word	0x1C38684F
	.word	0xF934F790
	.word	0x1C151C02
	.word	0x23E2A904
	.word	0x1C18015B
	.word	0x80108008
	.word	0x4B3068B8
	.word	0x780018C0
	.word	0x28000780
	.word	0x20F2DA02
	.word	0x80100140
	.word	0x014921F2
	.word	0x466A1C08
	.word	0x81E88210
	.word	0x015B23EA
	.word	0x82101C18
	.word	0x1C3881A8
	.word	0xF9A8F7FF
	.word	0x1C084925
	.word	0x8210466A
	.word	0x48248168
	.word	0x49246800
	.word	0x4924680A
	.word	0xFBAEF790
	.word	0x49232000
	.word	0xF7902220
	.word	0x2001FBD3
	.word	0x49214240
	.word	0x01122280
	.word	0xFBCCF790
	.word	0x90002003
	.word	0x90012000
	.word	0x9002200F
	.word	0x2113481B
	.word	0x230B220A
	.word	0xFCB6F7D8
	.word	0x341C1C3C
	.word	0x311068B9
	.word	0x22011C20
	.word	0xF9E0F7C4
	.word	0x688168B8
	.word	0xF7C41C20
	.word	0x1C38FC5D
	.word	0xF7D83018
	.word	0x8928F9C9
	.word	0x43082140
	.word	0x1C388128
	.word	0x01C921F0
	.word	0x019222C8
	.word	0xFA2AF7FF
	.word	0xF7FF1C38
	.word	0x466BF875
	.word	0x930F3324
	.word	0x302C4668
	.word	0xE0E09010
	.word	0x00002210
	.word	0x00001C48
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x06008000
	.word	0x0600FFE0
	.word	0x0600E000
	.word	0x20012401
	.word	0x28004008
	.word	0x693ED07A
	.word	0xD1712E01
	.word	0x35941C3D
	.word	0x29286829
	.word	0x4A30D068
	.word	0x00884690
	.word	0x00801840
	.word	0x31084641
	.word	0x68011840
	.word	0x4281482C
	.word	0x20B1DC5C
	.word	0xFAE8F790
	.word	0x1C20AC07
	.word	0xF7902100
	.word	0x1C20F9B9
	.word	0xF7902102
	.word	0x6828FA07
	.word	0x18120082
	.word	0x44420092
	.word	0x710668F8
	.word	0x300668F8
	.word	0x5ED6230C
	.word	0x5ED1230E
	.word	0xA9054689
	.word	0x4A1E6893
	.word	0x46524692
	.word	0x880C4013
	.word	0x46904A1C
	.word	0x431A4022
	.word	0x0436800A
	.word	0x223F0C33
	.word	0x40134694
	.word	0x784D009B
	.word	0x1C222403
	.word	0x431A402A
	.word	0x0DB6704A
	.word	0x401E4653
	.word	0x4642884B
	.word	0x4332401A
	.word	0x464A804A
	.word	0x46910412
	.word	0x46630C12
	.word	0x0092401A
	.word	0x401C78CB
	.word	0x70CC4314
	.word	0x0D92464A
	.word	0x401A4653
	.word	0x888A4691
	.word	0x40134643
	.word	0x4313464A
	.word	0x2206808B
	.word	0xFC66F05A
	.word	0x0000E071
	.word	0x080FC7E8
	.word	0x00000233
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0xF79020C7
	.word	0xE005FA8B
	.word	0xF79020CA
	.word	0x7D38FA87
	.word	0x75384060
	.word	0xF7901C38
	.word	0x1C03F80F
	.word	0x25009308
	.word	0x24002200
	.word	0x06580619
	.word	0x0FC00FC9
	.word	0xD0044281
	.word	0x06D80699
	.word	0x0FC00FCC
	.word	0x23804044
	.word	0x2C00009B
	.word	0x3B96D000
	.word	0x7861AC08
	.word	0x40082001
	.word	0xD0002800
	.word	0x2002005B
	.word	0x28004008
	.word	0x0FD8D002
	.word	0x10431818
	.word	0x20807821
	.word	0x28004008
	.word	0x1C1AD000
	.word	0x40082040
	.word	0xD0002800
	.word	0x20201AD2
	.word	0x28004008
	.word	0x425DD000
	.word	0x40082010
	.word	0xD0002800
	.word	0x1C3818ED
	.word	0xF7FF1C29
	.word	0x23E6F953
	.word	0x18F8005B
	.word	0x68456804
	.word	0xD00642AC
	.word	0x30081C20
	.word	0xFE7CF7E5
	.word	0x42AC341C
	.word	0x1C38D1F8
	.word	0xFC04F7FF
	.word	0xF78F1C38
	.word	0x1C38FF41
	.word	0xFFB6F78F
	.word	0xF78F1C38
	.word	0x1C01FFBD
	.word	0x40082002
	.word	0xD1002800
	.word	0x1C38E720
	.word	0xFFBCF7FE
	.word	0x240068F8
	.word	0x900460FC
	.word	0x9109A904
	.word	0x60509A0F
	.word	0x90039404
	.word	0x29001C21
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF05A2103
	.word	0x9903FB9D
	.word	0x930BAB03
	.word	0x60419810
	.word	0x6004980B
	.word	0x60119A0E
	.word	0x29009903
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF05A2103
	.word	0x980DFB8B
	.word	0xBC38B011
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4708BC02
	.size func_080781E4, .-func_080781E4

@ ------------------------------------------------------------
@ func_080789C8  @ ROM 0x0789C8  (664 bytes, 271 ins)  [Stan: func_08078E40 @ 08078E40]
@   refs: 0x080E7000, 0x08107DAC, 0x082AD1F0, 0x084AE370
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080789C8
	.type func_080789C8, %function
func_080789C8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r4, r1, #0
	mov	sb, r2
	add	r1, sp, #4
	movs	r0, #0x1e
	movs	r2, #1
	movs	r3, #0
	mov	r8, r3
	movs	r7, #0
	strh	r0, [r1]
	movs	r0, #1
	mov	sl, r0
	strh	r2, [r1, #2]
	adds	r0, r6, #0
	bl	func_080084E4
	ldr	r0, [pc, #0x19c]
	str	r0, [r6, #4]
	str	r4, [r6, #8]
	adds	r0, r6, #0
	adds	r0, #0xc
	movs	r1, #1
	bl	func_08008B5C
	add	r2, sp, #8
	movs	r0, #0x1c
	movs	r1, #2
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp, #8]
	adds	r1, r6, #0
	adds	r1, #0x14
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0x17c]
	adds	r4, r6, r1
	ldr	r1, [pc, #0x17c]
	adds	r0, r4, #0
	bl	func_0805E410
	ldr	r3, [pc, #0x178]
	adds	r5, r6, r3
	ldr	r1, [pc, #0x178]
	adds	r0, r5, #0
	bl	func_0805E410
	ldr	r1, [pc, #0x174]
	adds	r0, r6, r1
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r3, #0xf1
	lsls	r3, r3, #3
	adds	r0, r6, r3
	strh	r7, [r0]
	strh	r7, [r0, #2]
	strh	r7, [r0, #4]
	strh	r7, [r0, #6]
	strh	r7, [r0, #8]
	str	r7, [r0, #0xc]
	mov	r1, r8
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r7, [r0, #0x14]
	strb	r1, [r0, #0x18]
	adds	r3, #0x1c
	adds	r0, r6, r3
	strb	r1, [r0]
	movs	r1, #0xf5
	lsls	r1, r1, #3
	adds	r0, r6, r1
	adds	r1, r4, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r3, [pc, #0x134]
	adds	r0, r6, r3
	strh	r7, [r0]
	strh	r7, [r0, #2]
	strh	r7, [r0, #4]
	strh	r7, [r0, #6]
	strh	r7, [r0, #8]
	str	r7, [r0, #0xc]
	mov	r1, r8
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r7, [r0, #0x14]
	strb	r1, [r0, #0x18]
	adds	r3, #0x1c
	adds	r0, r6, r3
	strb	r1, [r0]
	ldr	r1, [pc, #0x118]
	adds	r0, r6, r1
	adds	r1, r5, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r3, #0xfe
	lsls	r3, r3, #3
	adds	r0, r6, r3
	strh	r7, [r0]
	strh	r7, [r0, #2]
	strh	r7, [r0, #4]
	strh	r7, [r0, #6]
	strh	r7, [r0, #8]
	str	r7, [r0, #0xc]
	mov	r1, r8
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r7, [r0, #0x14]
	strb	r1, [r0, #0x18]
	adds	r3, #0x1c
	adds	r0, r6, r3
	strb	r1, [r0]
	movs	r0, #0x81
	lsls	r0, r0, #4
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r1, [pc, #0xd4]
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r3, #0x82
	lsls	r3, r3, #4
	adds	r4, r6, r3
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xb0]
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0x83
	lsls	r1, r1, #4
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r3, [pc, #0x8c]
	adds	r4, r6, r3
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0xa6
	lsls	r1, r1, #4
	adds	r0, r6, r1
	str	r7, [r0]
	str	r7, [r0, #4]
	ldr	r3, [pc, #0x74]
	adds	r0, r6, r3
	str	r7, [r0, #4]
	movs	r1, #0x84
	lsls	r1, r1, #4
	adds	r0, r6, r1
	strh	r7, [r0]
	ldr	r3, [pc, #0x68]
	adds	r0, r6, r3
	strh	r7, [r0]
	adds	r1, #0x16
	adds	r0, r6, r1
	strh	r7, [r0]
	adds	r3, #2
	adds	r0, r6, r3
	str	r7, [r0]
	subs	r1, #0xa
	adds	r0, r6, r1
	strh	r7, [r0]
	adds	r3, #0xa
	adds	r0, r6, r3
	strh	r7, [r0]
	movs	r0, #0x80
	lsls	r0, r0, #5
	cmp	sb, r0
	bne	.L08078BD0
	ldr	r1, [pc, #0x48]
	adds	r0, r6, r1
	mov	r3, r8
	strb	r3, [r0]
	adds	r1, #1
	adds	r0, r6, r1
	strb	r3, [r0]
	ldr	r3, [pc, #0x3c]
	adds	r0, r6, r3
	str	r7, [r0]
	b	.L08078C4E
	.word	0x080E7000
	.word	0x00000714
	.word	0x082AD1F0
	.word	0x00000744
	.word	0x084AE370
	.word	0x00000774
	.word	0x000007BC
	.word	0x000007DC
	.word	0x00000818
	.word	0x00000828
	.word	0x00000838
	.word	0x00000A68
	.word	0x00000842
	.word	0x00000A56
	.word	0x00000A58
.L08078BD0:
	ldr	r0, [pc, #0x18]
	cmp	sb, r0
	bne	.L08078BF4
	ldr	r1, [pc, #0x18]
	adds	r0, r6, r1
	mov	r3, r8
	strb	r3, [r0]
	adds	r1, #1
	adds	r0, r6, r1
	mov	r3, sl
	strb	r3, [r0]
	adds	r1, #1
	b	.L08078C0A
	.word	0x10010000
	.word	0x0A560000
	.byte	0x00
	.byte	0x00
.L08078BF4:
	ldr	r0, [pc, #0x18]
	cmp	sb, r0
	bne	.L08078C1C
	ldr	r3, [pc, #0x18]
	adds	r0, r6, r3
	mov	r1, r8
	strb	r1, [r0]
	adds	r3, #1
	adds	r0, r6, r3
	strb	r1, [r0]
	ldr	r1, [pc, #0xc]
.L08078C0A:
	adds	r0, r6, r1
	str	r7, [r0]
	b	.L08078C4E
	.word	0x00001002
	.word	0x00000A56
	.word	0x00000A58
.L08078C1C:
	movs	r3, #0xa7
	lsls	r3, r3, #4
	adds	r0, r6, r3
	mov	r1, sb
	strh	r1, [r0]
	subs	r3, #0x14
	adds	r2, r6, r3
	ldr	r1, [pc, #0x34]
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [r2]
	ldr	r1, [pc, #0x28]
	adds	r0, r6, r1
	mov	r3, sl
	strb	r3, [r0]
	adds	r1, #1
	adds	r0, r6, r1
	strb	r3, [r0]
	ldr	r3, [pc, #0x20]
	adds	r1, r6, r3
	movs	r0, #7
	str	r0, [r1]
.L08078C4E:
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x08107DAC
	.word	0x00000A56
	.word	0x00000A58
	.size func_080789C8, .-func_080789C8

@ ------------------------------------------------------------
@ func_08078C6C  @ ROM 0x078C6C  (1912 bytes, 248 ins)  [Stan: func_080790E4 @ 080790E4]
@   refs: 0x08078D60, 0x080790F8, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08078C6C
	.type func_08078C6C, %function
func_08078C6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	mov	sl, r0
	adds	r5, r1, #0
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
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x9c]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	str	r4, [sp, #4]
	adds	r0, r5, #0
	bl	func_080793E8
	adds	r0, r5, #0
	bl	func_0807A420
	movs	r0, #0
	mov	r8, r0
	add	r1, sp, #8
	mov	sb, r1
	mov	r2, sp
	adds	r2, #0x14
	str	r2, [sp, #0x1c]
.L08078CD0:
	ldr	r3, [pc, #0x78]
	adds	r0, r5, r3
	ldr	r0, [r0]
	cmp	r0, #6
	ble	.L08078CDC
	b	.L0807908C
.L08078CDC:
	adds	r0, r5, #0
	bl	func_0800872C
	ldr	r4, [pc, #0x6c]
	adds	r0, r5, r4
	ldrh	r1, [r0]
	movs	r6, #0x84
	lsls	r6, r6, #4
	adds	r2, r5, r6
	strh	r1, [r2]
	ldr	r3, [pc, #0x60]
	adds	r0, r5, r3
	strh	r1, [r0]
	subs	r4, #0x12
	adds	r1, r5, r4
	ldrh	r0, [r2]
	lsls	r0, r0, #0x10
	str	r0, [r1]
	adds	r0, r5, #0
	bl	func_080795EC
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x4c]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
.L08078D26:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	ldr	r6, [pc, #0x18]
	adds	r0, r5, r6
	ldr	r0, [r0]
	cmp	r0, #6
	bhi	.L08078D7C
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E4FC0
	.word	0x00000A58
	.word	0x00000856
	.word	0x00000842
	.word	0x00000889
	.word	0x08078D60
	.word	0x08078D7C
	.word	0x08078D94
	.word	0x08078DA4
	.word	0x08078F58
	.word	0x08078F98
	.word	0x08078FE4
	.word	0x08079014
.L08078D7C:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	movs	r1, #1
	strb	r1, [r0]
	ldr	r2, [pc, #8]
	adds	r0, r5, r2
	str	r1, [r0]
	b	.L0807903E
	.word	0x0000080C
	.word	0x00000A58
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0xE113E14D
	.word	0xF78F1C28
	.word	0x2140FD99
	.word	0x28004008
	.word	0x1C28D03A
	.word	0x21CB300C
	.word	0xFEDCF78F
	.word	0x19A94E05
	.word	0x2300880A
	.word	0x28005EC8
	.word	0x1E50DD06
	.word	0x1C018008
	.word	0x0000E003
	.word	0x0000084C
	.word	0x4E0E2100
	.word	0x800119A8
	.word	0x182A480D
	.word	0x14090409
	.word	0x26008813
	.word	0x42815F90
	.word	0xE124DB00
	.word	0x80101E58
	.word	0x01092184
	.word	0x88011868
	.word	0x40084806
	.word	0x18A94A06
	.word	0x4B068008
	.word	0x200318E9
	.word	0xE1146008
	.word	0x0000084C
	.word	0x0000084E
	.word	0x0000FFF0
	.word	0x00000842
	.word	0x00000A58
	.word	0xF78F1C28
	.word	0x2180FD57
	.word	0x28004008
	.word	0x1C28D040
	.word	0x21CB300C
	.word	0xFE9AF78F
	.word	0x19AB4E07
	.word	0x5E192000
	.word	0x19AA3604
	.word	0x5F902600
	.word	0x42813801
	.word	0x8818DA06
	.word	0x80183001
	.word	0xE0031C01
	.word	0x0000084C
	.word	0x1E418810
	.word	0x18A84A0E
	.word	0x23008001
	.word	0x4E0D5EC1
	.word	0x230019AA
	.word	0x1A095ED0
	.word	0xDC002907
	.word	0x8810E0DD
	.word	0x80103001
	.word	0x19A83E0E
	.word	0x48078801
	.word	0x4A074008
	.word	0x800818A9
	.word	0x18E94B06
	.word	0x60082004
	.word	0x0000E0CD
	.word	0x0000084C
	.word	0x0000084E
	.word	0x0000FFF0
	.word	0x00000842
	.word	0x00000A58
	.word	0xF78F1C28
	.word	0x2101FD0B
	.word	0x28004008
	.word	0x1C28D02C
	.word	0x21C5300C
	.word	0xFE52F78F
	.word	0x01362684
	.word	0x880119A8
	.word	0x18A84A0D
	.word	0x4B0D8001
	.word	0x260018E8
	.word	0x00495F81
	.word	0x18A83202
	.word	0x88011840
	.word	0x011B23A7
	.word	0x800118E8
	.word	0x19AA4E07
	.word	0x23004907
	.word	0x00805EC0
	.word	0x68001840
	.word	0x3E046010
	.word	0xE01B19A9
	.word	0x00000856
	.word	0x0000084C
	.word	0x00000A5C
	.word	0x08107DAC
	.word	0xF78F1C28
	.word	0x2102FCD7
	.word	0x28004008
	.word	0xE086D100
	.word	0x300C1C28
	.word	0xF78F21C6
	.word	0x20A7FE1D
	.word	0x18290100
	.word	0x80084803
	.word	0x18A94A03
	.word	0x60082005
	.word	0x0000E077
	.word	0x0000FFFF
	.word	0x00000A58
	.word	0x18E94B0C
	.word	0x4E0C6808
	.word	0x60081980
	.word	0xDA012800
	.word	0x60082000
	.word	0x5E882202
	.word	0x011B2384
	.word	0x800818E9
	.word	0x4008210F
	.word	0xD15E2800
	.word	0xF0001C28
	.word	0x4E03FCEB
	.word	0xE02119A9
	.word	0x00000844
	.word	0xFFFC0000
	.word	0x00000A58
	.word	0x182A480F
	.word	0x23806811
	.word	0x18C902DB
	.word	0x4E0D6011
	.word	0x680019A8
	.word	0xDD004281
	.word	0x21026010
	.word	0x22845E50
	.word	0x18A90112
	.word	0x210F8008
	.word	0x28004008
	.word	0x1C28D13B
	.word	0xFCC8F000
	.word	0x18E94B04
	.word	0x60082002
	.word	0x0000E033
	.word	0x00000844
	.word	0x00000848
	.word	0x00000A58
	.word	0x49099801
	.word	0x2201300C
	.word	0xF7902301
	.word	0x1C28F9C7
	.word	0xFCA8F78F
	.word	0x99016882
	.word	0xF05A6912
	.word	0x4E03F865
	.word	0x200619A9
	.word	0xE0186008
	.word	0x00000889
	.word	0x00000A58
	.word	0x68019801
	.word	0x43084248
	.word	0xDB0E2800
	.word	0x010921A7
	.word	0x22001868
	.word	0x28005E80
	.word	0x2301DA02
	.word	0xE0034698
	.word	0x19294C29
	.word	0x60082007
	.byte	0x01
	.byte	0x24
.L0807903E:
	adds	r0, r5, #0
	bl	func_08008920
	mov	r2, sp
	movs	r6, #0x84
	lsls	r6, r6, #4
	adds	r1, r5, r6
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x16]
	ldr	r0, [pc, #0x8c]
	adds	r1, r5, r0
	movs	r0, #0xc
	strh	r0, [r1]
	ldr	r1, [pc, #0x88]
	adds	r0, r5, r1
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	lsls	r1, r1, #4
	ldr	r3, [pc, #0x80]
	adds	r0, r5, r3
	movs	r6, #0
	ldrsh	r0, [r0, r6]
	lsls	r0, r0, #4
	subs	r0, #0x28
	subs	r1, r1, r0
	ldr	r2, [pc, #0x78]
	adds	r0, r5, r2
	strh	r1, [r0]
	adds	r0, r5, #0
	bl	func_0807A534
	cmp	r4, #1
	beq	.L08079084
	b	.L08078D26
.L08079084:
	mov	r3, r8
	cmp	r3, #0
	beq	.L0807908C
	b	.L08079394
.L0807908C:
	adds	r0, r5, #0
	bl	func_0800872C
	adds	r0, r5, #0
	bl	func_08079B28
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #0x54]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r7, #0
.L080790B8:
	adds	r0, r5, #0
	bl	func_080087D0
	adds	r0, r5, #0
	bl	func_080088C0
	ldr	r4, [pc, #0x14]
	adds	r0, r5, r4
	ldr	r0, [r0]
	subs	r0, #7
	cmp	r0, #7
	bhi	.L08079118
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x20]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000A58
	.word	0x00000852
	.word	0x0000084C
	.word	0x0000084E
	.word	0x00000854
	.word	0x00000889
	.word	0x080790F8
	.word	0x08079118
	.word	0x08079150
	.word	0x08079160
	.word	0x08079266
	.word	0x080792A0
	.word	0x080792EC
	.word	0x08079318
	.word	0x08079348
.L08079118:
	movs	r6, #0x84
	lsls	r6, r6, #4
	adds	r2, r5, r6
	movs	r3, #0
	movs	r1, #0
	strh	r1, [r2]
	ldr	r4, [pc, #0x1c]
	adds	r0, r5, r4
	strh	r1, [r0]
	adds	r6, #4
	adds	r1, r5, r6
	ldrh	r0, [r2]
	lsls	r0, r0, #0x10
	str	r0, [r1]
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	strb	r3, [r0]
	ldr	r2, [pc, #0x10]
	adds	r1, r5, r2
	movs	r0, #8
	str	r0, [r1]
	b	.L08079374
	.word	0x00000842
	.word	0x0000080C
	.word	0x00000A58
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0xE0D4E10A
	.word	0xF78F1C28
	.word	0x9003FBB3
	.word	0xF78F1C28
	.word	0x1C03FBB3
	.word	0x40182003
	.word	0xD00B2800
	.word	0x300C1C28
	.word	0xF78F21C6
	.word	0x4C02FCF9
	.word	0x200D1929
	.word	0xE0F36008
	.word	0x00000A58
	.word	0x06419803
	.word	0x0FC90600
	.word	0x42810FC0
	.word	0xE0E9D100
	.word	0x7842A803
	.word	0x40112102
	.word	0x29001C06
	.word	0x21A6D03E
	.word	0x18680109
	.word	0x68042100
	.word	0x42946842
	.word	0x2101D100
	.word	0xD1332900
	.word	0x008020B0
	.word	0x28004018
	.word	0xE0D1D100
	.word	0x011B2384
	.word	0x880018E8
	.word	0x78310903
	.word	0x40082040
	.word	0xD0172800
	.word	0x4E081C1A
	.word	0x680019A8
	.word	0x40084907
	.word	0xD0002800
	.word	0x68201C5A
	.word	0xD8004282
	.word	0x4804E0BA
	.word	0x200A1829
	.word	0xE0B56008
	.word	0x00000844
	.word	0x000FFFFF
	.word	0x00000A58
	.word	0x68001F10
	.word	0xD3004283
	.word	0x4A02E0AA
	.word	0x200B18A9
	.word	0xE0A56008
	.word	0x00000A58
	.word	0x20017871
	.word	0x22804008
	.word	0x280002D2
	.word	0x2280D001
	.word	0x78310312
	.word	0x40082040
	.word	0xD0042800
	.word	0x1C284251
	.word	0xFC66F001
	.word	0x2080E090
	.word	0x28004008
	.word	0xE08BD100
	.word	0x1C111C28
	.word	0xFC5CF001
	.word	0x4B0BE086
	.word	0x682218EC
	.word	0x480A1E51
	.word	0x1A894001
	.word	0xF0011C28
	.word	0x6820FC51
	.word	0xD0052800
	.word	0xF0011C28
	.word	0x0600FC89
	.word	0xD0732800
	.word	0x19294C03
	.word	0x0000E020
	.word	0x00000844
	.word	0xFFF00000
	.word	0x00000A58
	.word	0x19AC4E0E
	.word	0x20806822
	.word	0x18110340
	.word	0x4001480C
	.word	0x1C281A89
	.word	0xFC32F001
	.word	0x1868490A
	.word	0x68006821
	.word	0xD0054281
	.word	0xF0011C28
	.word	0x0600FC67
	.word	0xD0512800
	.word	0x18A94A05
	.word	0x6008200C
	.word	0x0000E04C
	.word	0x00000844
	.word	0xFFF00000
	.word	0x00000848
	.word	0x00000A58
	.word	0xF78F1C28
	.word	0x9004FAED
	.word	0x7811AA04
	.word	0x400820C0
	.word	0xD0042800
	.word	0x20027851
	.word	0x28004008
	.word	0x4B02D134
	.word	0x200918E9
	.word	0xE02F6008
	.word	0x00000A58
	.word	0x49099801
	.word	0x2201300C
	.word	0xF7902301
	.word	0x1C28F82D
	.word	0xFB0EF78F
	.word	0x99016882
	.word	0xF0596912
	.word	0x4C03FECB
	.word	0x200E1929
	.word	0xE0196008
	.word	0x00000889
	.word	0x00000A58
	.word	0x68019801
	.word	0x43084248
	.word	0x29000FC1
	.word	0x4E04D10E
	.word	0x780019A8
	.word	0xD1052801
	.word	0x46802001
	.word	0x0000E005
	.word	0x00000A56
	.word	0x18A84A1D
	.word	0x27016001
.L08079374:
	adds	r0, r5, #0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0x84
	lsls	r3, r3, #4
	adds	r1, r5, r3
	ldrh	r1, [r1]
	strh	r1, [r2]
	strh	r1, [r0, #0x16]
	adds	r0, r5, #0
	bl	func_0807A534
	cmp	r7, #1
	beq	.L08079394
	b	.L080790B8
.L08079394:
	mov	r4, r8
	cmp	r4, #1
	beq	.L0807939C
	b	.L08078CD0
.L0807939C:
	movs	r0, #0
	str	r0, [sp, #8]
	mov	r6, sb
	str	r6, [sp, #0x14]
	ldr	r1, [sp, #0x1c]
	str	r0, [r1, #4]
	str	r0, [r6]
	mov	r2, sl
	str	r0, [r2]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080793C0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080793C0:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080793D2
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080793D2:
	mov	r0, sl
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000A58
	.size func_08078C6C, .-func_08078C6C

@ ------------------------------------------------------------
@ func_080793E8  @ ROM 0x0793E8  (440 bytes, 198 ins)  [Stan: func_08079860 @ 08079860]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080793E8
	.type func_080793E8, %function
func_080793E8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x1ac]
	add	sp, r4
	adds	r5, r0, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	adds	r0, r5, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r5, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r5, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r5, #0
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r1, [pc, #0x160]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r0, #1
	rsbs	r0, r0, #0
	mov	sl, r0
	ldr	r4, [pc, #0x154]
	movs	r1, #0x80
	lsls	r1, r1, #4
	mov	r8, r1
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_08008EC0
	ldr	r6, [pc, #0x148]
	mov	r0, sl
	adds	r1, r6, #0
	mov	r2, r8
	bl	func_08008EC0
	ldr	r1, [pc, #0x140]
	mov	r0, sl
	mov	r2, r8
	bl	func_08008EC0
	adds	r0, r5, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x134]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r5, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r7, [pc, #0x128]
	adds	r1, r7, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r5, #0
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x11c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	ldr	r0, [pc, #0x118]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x114]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x110]
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_08008EC0
	movs	r0, #3
	str	r0, [sp]
	movs	r4, #0
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080510AC
	ldr	r0, [pc, #0xf4]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0xe8]
	movs	r7, #0xf8
	lsls	r7, r7, #2
	adds	r6, r7, #0
	strh	r6, [r0]
	adds	r0, #2
	strh	r4, [r0]
	adds	r0, #2
	ldr	r1, [pc, #0xdc]
	mov	sb, r1
	strh	r1, [r0]
	ldr	r3, [pc, #0xdc]
	adds	r5, r5, r3
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r7, [pc, #0xd0]
	adds	r0, r0, r7
	strh	r6, [r0]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xc4]
	adds	r0, r0, r1
	strh	r4, [r0]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0xb8]
	adds	r0, r0, r3
	mov	r7, sb
	strh	r7, [r0]
	add	r4, sp, #0x10
	mov	r0, sl
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_08008EC0
	ldr	r6, [pc, #0xa8]
	movs	r2, #0
	mov	sb, r4
	movs	r0, #0x12
	add	r0, sp, r0
	mov	r8, r0
.L08079548:
	movs	r5, #0
	lsls	r1, r2, #7
	lsls	r0, r2, #1
	adds	r4, r6, #0
	adds	r4, #0x38
	adds	r2, #1
	mov	sl, r2
	adds	r0, #1
	lsls	r0, r0, #6
	adds	r3, r6, #0
	adds	r3, #0x1c
	mov	r7, r8
	adds	r2, r0, r7
	add	r1, r8
.L08079564:
	adds	r0, r6, r5
	strh	r0, [r1]
	strh	r3, [r2]
	adds	r3, #1
	adds	r2, #2
	adds	r1, #2
	adds	r5, #1
	cmp	r5, #0x1b
	ble	.L08079564
	lsls	r0, r4, #0x10
	lsrs	r6, r0, #0x10
	mov	r2, sl
	cmp	r2, #0xf
	ble	.L08079548
	ldr	r1, [pc, #0x2c]
	movs	r2, #0x80
	lsls	r2, r2, #4
	mov	r0, sb
	bl	func_08008E6C
	movs	r3, #0x81
	lsls	r3, r3, #4
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFF7F0
	.word	0x06007FE0
	.word	0x0600E000
	.word	0x0600E800
	.word	0x0600F000
	.word	0x00001C43
	.word	0x00001D41
	.word	0x00001E42
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x05000040
	.word	0x00004218
	.word	0x00000828
	.word	0x05000200
	.word	0x05000202
	.word	0x05000204
	.word	0x00002060
	.size func_080793E8, .-func_080793E8

@ ------------------------------------------------------------
@ func_080795EC  @ ROM 0x0795EC  (846 bytes, 396 ins)  [Stan: func_08079A64 @ 08079A64]
@   refs: 0x080FD090, 0x080FD0B0, 0x08107DAC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080795EC
	.type func_080795EC, %function
func_080795EC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc8
	adds	r4, r0, #0
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r1, r4, r0
	movs	r0, #0
	strh	r0, [r1]
	ldr	r2, [pc, #0x134]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08079610
	b	.L08079748
.L08079610:
	movs	r3, #0
	mov	r0, sp
	adds	r0, #0xb0
	str	r0, [sp, #0xc4]
	movs	r2, #0x14
	adds	r2, r2, r4
	mov	sl, r2
	adds	r2, r1, #0
	ldr	r0, [pc, #0x11c]
	adds	r5, r4, r0
	ldr	r6, [pc, #0x11c]
.L08079626:
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	adds	r0, r5, r0
	ldm	r6!, {r1}
	strh	r1, [r0]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
	adds	r3, #1
	cmp	r3, #7
	bls	.L08079626
	ldr	r0, [r4, #8]
	movs	r5, #0xfa
	lsls	r5, r5, #1
	adds	r0, r0, r5
	bl	func_0800BF7C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807966C
	movs	r3, #0x85
	lsls	r3, r3, #4
	adds	r2, r4, r3
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	adds	r3, #8
	adds	r1, r4, r3
	adds	r1, r1, r0
	movs	r0, #0x4a
	strh	r0, [r1]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
.L0807966C:
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	bl	func_0800C028
	cmp	r0, #0
	beq	.L08079694
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r2, r4, r0
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0xb8]
	adds	r1, r4, r3
	adds	r1, r1, r0
	movs	r0, #0x4b
	strh	r0, [r1]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
.L08079694:
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	bl	func_0800C040
	cmp	r0, #0
	beq	.L080796BC
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r2, r4, r0
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x90]
	adds	r1, r4, r3
	adds	r1, r1, r0
	movs	r0, #0x4c
	strh	r0, [r1]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
.L080796BC:
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	bl	func_0800BFAC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080796E6
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r2, r4, r0
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x68]
	adds	r1, r4, r3
	adds	r1, r1, r0
	movs	r0, #0xc
	strh	r0, [r1]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
.L080796E6:
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	bl	func_0800BF64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08079710
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r2, r4, r0
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x3c]
	adds	r1, r4, r3
	adds	r1, r1, r0
	movs	r0, #0x49
	strh	r0, [r1]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
.L08079710:
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	bl	func_0800C05C
	cmp	r0, #0
	beq	.L0807978A
	movs	r0, #0x85
	lsls	r0, r0, #4
	adds	r2, r4, r0
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x14]
	adds	r1, r4, r3
	adds	r1, r1, r0
	movs	r0, #0x48
	strh	r0, [r1]
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
	b	.L0807978A
	.word	0x0A570000
	.word	0x08580000
	.word	0xD0900000
	.byte	0x0F
	.byte	0x08
.L08079748:
	movs	r6, #0x4d
	mov	r0, sp
	adds	r0, #0xb0
	str	r0, [sp, #0xc4]
	movs	r1, #0x14
	adds	r1, r1, r4
	mov	sl, r1
	movs	r2, #0x85
	lsls	r2, r2, #4
	adds	r5, r4, r2
.L0807975C:
	ldr	r0, [r4, #8]
	movs	r3, #0x80
	lsls	r3, r3, #3
	adds	r0, r0, r3
	adds	r1, r6, #0
	bl	func_0800BD20
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08079784
	movs	r1, #0
	ldrsh	r0, [r5, r1]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x2c]
	adds	r1, r4, r2
	adds	r1, r1, r0
	strh	r6, [r1]
	ldrh	r0, [r5]
	adds	r0, #1
	strh	r0, [r5]
.L08079784:
	adds	r6, #1
	cmp	r6, #0x88
	ble	.L0807975C
.L0807978A:
	movs	r3, #0x85
	lsls	r3, r3, #4
	adds	r0, r4, r3
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	adds	r0, r2, #2
	cmp	r0, #0xa
	ble	.L080797A8
	subs	r3, #8
	adds	r1, r4, r3
	subs	r0, #0xa
	lsls	r0, r0, #0x14
	b	.L080797AE
	.word	0x00000858
.L080797A8:
	ldr	r0, [pc, #0x190]
	adds	r1, r4, r0
	movs	r0, #0
.L080797AE:
	str	r0, [r1]
	movs	r5, #0
	movs	r1, #0x1c
	mov	r8, r1
	movs	r7, #2
	mov	r6, sl
	ldr	r2, [pc, #0x184]
	adds	r2, r2, r4
	mov	sb, r2
.L080797C0:
	add	r0, sp, #0xb0
	mov	r3, r8
	strh	r3, [r0]
	ldr	r1, [sp, #0xc4]
	strh	r7, [r1, #2]
	ldr	r0, [r0]
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r2, [pc, #0x16c]
	adds	r0, r4, r2
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	adds	r1, r0, r5
	cmp	r1, #1
	ble	.L08079836
	adds	r2, #2
	adds	r0, r4, r2
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	adds	r0, #2
	cmp	r1, r0
	bge	.L08079836
	subs	r1, #2
	lsls	r1, r1, #1
	adds	r2, #8
	adds	r0, r4, r2
	adds	r0, r0, r1
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x144]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	r2, sb
	str	r0, [r2]
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08079836
	adds	r0, r4, #0
	add	r2, sp, #0xc
	bl	func_0807A2B0
	add	r0, sp, #0xb4
	mov	r3, r8
	strh	r3, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	add	r1, sp, #0xc
	str	r1, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	adds	r1, r6, #0
	movs	r3, #0
	bl	func_0804E780
.L08079836:
	movs	r1, #0x84
	lsls	r1, r1, #4
	adds	r0, r4, r1
	ldrh	r0, [r0]
	lsrs	r0, r0, #4
	adds	r0, r0, r5
	movs	r1, #0xf
	ands	r0, r1
	lsls	r1, r0, #3
	subs	r1, r1, r0
	lsls	r1, r1, #8
	ldr	r2, [pc, #0xfc]
	adds	r1, r1, r2
	mov	r0, sl
	movs	r2, #0xe0
	lsls	r2, r2, #3
	bl	func_08008E6C
	adds	r5, #1
	cmp	r5, #0xa
	ble	.L080797C0
	movs	r3, #0x82
	lsls	r3, r3, #4
	adds	r0, r4, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0xdc]
	adds	r1, r1, r0
	movs	r2, #0xe0
	lsls	r2, r2, #3
	movs	r0, #0
	bl	func_08008EC0
	movs	r6, #0
	add	r5, sp, #0xc
	ldr	r1, [pc, #0xd0]
	mov	sl, r1
	add	r2, sp, #0xb8
	mov	r8, r2
	movs	r3, #2
	mov	sb, r3
	add	r7, sp, #0xbc
	mov	r0, sp
	adds	r0, #0x30
	str	r0, [sp, #0xc0]
.L08079896:
	lsls	r2, r6, #1
	ldr	r1, [pc, #0xbc]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	movs	r0, #1
	ands	r0, r1
	lsls	r1, r0, #3
	adds	r1, r1, r0
	adds	r0, r2, r1
	add	r0, sl
	ldrb	r0, [r0]
	strb	r0, [r5]
	cmp	r0, #0
	beq	.L08079918
	adds	r0, r1, #1
	adds	r0, r2, r0
	add	r0, sl
	ldrb	r0, [r0]
	strb	r0, [r5, #1]
	mov	r3, sb
	mov	r2, r8
	strh	r3, [r2]
	strh	r3, [r2, #2]
	ldr	r0, [r2]
	add	r1, sp, #0x30
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r5]
	lsls	r0, r0, #8
	ldrb	r1, [r5, #1]
	orrs	r1, r0
	mov	r0, sb
	strh	r0, [r7]
	strh	r0, [r7, #2]
	ldr	r0, [r7]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	add	r1, sp, #0x30
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	movs	r3, #0x82
	lsls	r3, r3, #4
	adds	r0, r4, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r0, r6, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x48]
	adds	r1, r1, r0
	ldr	r0, [sp, #0xc0]
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r6, #1
	cmp	r6, #8
	ble	.L08079896
.L08079918:
	adds	r0, r4, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	add	sp, #0xc8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000848
	.word	0x00000A5C
	.word	0x0000084E
	.word	0x08107DAC
	.word	0x06000C00
	.word	0x06010000
	.word	0x080FD0B0
	.word	0x00000A57
	.size func_080795EC, .-func_080795EC

@ ------------------------------------------------------------
@ func_0807995C  @ ROM 0x07995C  (460 bytes, 212 ins)  [Stan: func_08079DC0 @ 08079DC0]
@   refs: 0x08107DAC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807995C
	.type func_0807995C, %function
func_0807995C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x40
	adds	r6, r0, #0
	movs	r1, #0x84
	lsls	r1, r1, #4
	adds	r0, r6, r1
	ldr	r2, [pc, #0x18]
	adds	r1, r6, r2
	ldrh	r0, [r0]
	lsls	r2, r0, #0x10
	ldrh	r1, [r1]
	cmp	r0, r1
	bls	.L08079990
	lsrs	r0, r2, #0x14
	adds	r7, r0, #0
	adds	r7, #8
	adds	r5, r0, #0
	adds	r5, #0xa
	movs	r0, #0xf
	b	.L08079996
	.word	0x00000842
.L08079990:
	lsrs	r0, r2, #0x14
	subs	r7, r0, #2
	movs	r5, #0xf
.L08079996:
	ands	r5, r0
	add	r0, sp, #0x2c
	movs	r3, #0x1c
	mov	r8, r3
	movs	r4, #2
	mov	sb, r4
	mov	r1, r8
	strh	r1, [r0]
	mov	r2, sb
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x2c]
	adds	r4, r6, #0
	adds	r4, #0x14
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	cmp	r7, #0
	blt	.L08079A06
	ldr	r0, [pc, #0x88]
	adds	r3, r6, r0
	ldr	r2, [pc, #0x88]
	lsls	r1, r7, #1
	ldr	r7, [pc, #0x88]
	adds	r0, r6, r7
	adds	r0, r0, r1
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	lsls	r0, r0, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	str	r0, [r3]
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08079A06
	adds	r0, r6, #0
	add	r2, sp, #0xc
	bl	func_0807A2B0
	movs	r2, #1
	add	r0, sp, #0x30
	mov	r3, r8
	strh	r3, [r0]
	mov	r7, sb
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x30]
	add	r1, sp, #0xc
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L08079A06:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r6, r0, #0
	lsls	r2, r5, #3
	subs	r2, r2, r5
	lsls	r2, r2, #8
	ldr	r3, [pc, #0x3c]
	adds	r2, r2, r3
	add	r0, sp, #0xc
	adds	r1, r4, #0
	movs	r3, #0xe0
	lsls	r3, r3, #3
	bl	func_08008F14
	add	r4, sp, #0xc
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08079A58
	cmp	r1, #0
	beq	.L08079A40
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08079A40:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08079B18
	.word	0x00000A5C
	.word	0x08107DAC
	.word	0x00000858
	.word	0x06000C00
.L08079A58:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L08079A70
	adds	r0, r1, #0
.L08079A70:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08079A8E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08079A92
	mov	r0, r8
	bl	func_080D3378
	b	.L08079A92
.L08079A8E:
	movs	r0, #0
	mov	r8, r0
.L08079A92:
	adds	r4, r0, #0
	str	r4, [sp, #0x3c]
	ldr	r2, [r6]
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L08079AB6
.L08079A9E:
	cmp	r3, #0
	beq	.L08079AAE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08079AAE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08079A9E
.L08079AB6:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L08079AD2
	cmp	r4, #0
	beq	.L08079ACE
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08079ACE:
	adds	r4, #0x10
	b	.L08079AF4
.L08079AD2:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08079AF2
.L08079ADA:
	cmp	r2, #0
	beq	.L08079AEA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08079AEA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08079ADA
.L08079AF2:
	adds	r4, r2, #0
.L08079AF4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08079B04
.L08079AFE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08079AFE
.L08079B04:
	cmp	r0, #0
	beq	.L08079B0C
	bl	func_080CFAE4
.L08079B0C:
	ldr	r0, [sp, #0x3c]
	add	r0, r8
	ldr	r7, [sp, #0x3c]
	str	r7, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L08079B18:
	add	sp, #0x40
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0807995C, .-func_0807995C

@ ------------------------------------------------------------
@ func_08079B28  @ ROM 0x079B28  (794 bytes, 366 ins)  [Stan: func_08079F8C @ 08079F8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08079B28
	.type func_08079B28, %function
func_08079B28:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe8
	mov	sb, r0
	movs	r5, #0
	ldr	r2, [pc, #0x9c]
	adds	r0, r0, r2
	ldr	r0, [r0]
	ldr	r0, [r0]
	mov	r1, sp
	adds	r1, #0xc4
	str	r1, [sp, #0xd8]
	cmp	r0, #0
	beq	.L08079BBE
	add	r4, sp, #0xc
.L08079B4C:
	lsls	r1, r5, #0x10
	mov	r3, sb
	adds	r0, r3, r2
	ldr	r0, [r0]
	asrs	r1, r1, #0xe
	adds	r1, r1, r0
	ldr	r1, [r1]
	ldrb	r0, [r1]
	cmp	r0, #0x3c
	bne	.L08079BA2
	adds	r3, r1, #0
	ldrb	r0, [r3, #1]
	subs	r0, #0x30
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bhi	.L08079BA2
	movs	r2, #0
.L08079B70:
	mov	r1, sp
	adds	r1, r1, r2
	adds	r1, #0xc
	adds	r0, r2, r3
	ldrb	r0, [r0, #1]
	subs	r0, #0x30
	strb	r0, [r1]
	adds	r2, #1
	cmp	r2, #2
	ble	.L08079B70
	ldrb	r1, [r4]
	movs	r0, #0x64
	muls	r1, r0, r1
	ldrb	r2, [r4, #1]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	lsls	r0, r0, #1
	adds	r1, r1, r0
	ldrb	r0, [r4, #2]
	adds	r1, r1, r0
	mov	r0, sb
	bl	func_08079E54
	cmp	r0, #1
	beq	.L08079BBE
.L08079BA2:
	lsls	r0, r5, #0x10
	movs	r1, #0x80
	lsls	r1, r1, #9
	adds	r0, r0, r1
	lsrs	r5, r0, #0x10
	ldr	r2, [pc, #0x28]
	mov	r3, sb
	adds	r1, r3, r2
	ldr	r1, [r1]
	asrs	r0, r0, #0xe
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L08079B4C
.L08079BBE:
	lsls	r0, r5, #0x10
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	lsrs	r5, r0, #0x10
	asrs	r2, r0, #0x10
	adds	r0, r2, #2
	cmp	r0, #0xa
	ble	.L08079BE4
	ldr	r1, [pc, #0x10]
	add	r1, sb
	subs	r0, #0xa
	lsls	r0, r0, #0x14
	b	.L08079BEA
	.word	0x00000A5C
	.word	0xFFFF0000
	.word	0x00000848
.L08079BE4:
	ldr	r1, [pc, #0x5c]
	add	r1, sb
	movs	r0, #0
.L08079BEA:
	str	r0, [r1]
	movs	r0, #0xa6
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r1, [r0]
	str	r1, [r0, #4]
	lsls	r0, r5, #0x10
	movs	r3, #0
	str	r0, [sp, #0xe0]
	mov	r2, sb
	adds	r2, #0x14
	str	r2, [sp, #0xdc]
	cmp	r0, #0
	ble	.L08079CE4
.L08079C06:
	ldr	r0, [pc, #0x40]
	add	r0, sb
	ldr	r1, [r0]
	lsls	r0, r3, #2
	adds	r0, r0, r1
	ldr	r0, [r0, #4]
	ldrb	r1, [r0]
	lsls	r1, r1, #8
	ldrb	r0, [r0, #1]
	orrs	r1, r0
	ldr	r0, [pc, #0x30]
	adds	r7, r3, #1
	cmp	r1, r0
	bne	.L08079CDA
	add	r0, sp, #0xb8
	str	r3, [r0]
	movs	r5, #0xa6
	lsls	r5, r5, #4
	add	r5, sb
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L08079C50
	cmp	r4, #0
	beq	.L08079C3A
	str	r3, [r4]
.L08079C3A:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L08079CDA
	.word	0x08480000
	.word	0x0A5C0000
	.word	0x819A0000
	.byte	0x00
	.byte	0x00
.L08079C50:
	adds	r7, r4, #0
	movs	r0, #1
	add	r1, sp, #0xc0
	str	r0, [r1]
	ldr	r0, [r5]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	add	r0, sp, #0xbc
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L08079C6C
	mov	r0, sl
.L08079C6C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08079C90
	lsls	r4, r0, #2
	adds	r0, r4, #0
	str	r3, [sp, #0xe4]
	bl	func_080CFA7C
	mov	r8, r4
	ldr	r3, [sp, #0xe4]
	cmp	r0, #0
	bne	.L08079C94
	mov	r0, r8
	bl	func_080D3378
	ldr	r3, [sp, #0xe4]
	b	.L08079C94
.L08079C90:
	movs	r0, #0
	mov	r8, r0
.L08079C94:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r7, r1
	beq	.L08079CAC
	subs	r4, r7, r1
	adds	r2, r4, #0
	str	r3, [sp, #0xe4]
	bl	func_080D31B0
	adds	r0, r0, r4
	ldr	r3, [sp, #0xe4]
	b	.L08079CAE
.L08079CAC:
	adds	r0, r6, #0
.L08079CAE:
	adds	r4, r0, #0
	mov	r0, sl
	ldr	r1, [r0]
	ldr	r2, [r5]
	adds	r7, r3, #1
	cmp	r1, #0
	beq	.L08079CC6
.L08079CBC:
	ldr	r0, [sp, #0xb8]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L08079CBC
.L08079CC6:
	cmp	r2, #0
	beq	.L08079CD0
	adds	r0, r2, #0
	bl	func_080CFAE4
.L08079CD0:
	mov	r1, r8
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08079CDA:
	adds	r3, r7, #0
	ldr	r2, [sp, #0xe0]
	asrs	r0, r2, #0x10
	cmp	r3, r0
	blt	.L08079C06
.L08079CE4:
	ldr	r1, [pc, #0x15c]
	movs	r2, #0xe0
	lsls	r2, r2, #4
	movs	r0, #0
	bl	func_08008EC0
	movs	r5, #0
	ldr	r3, [sp, #0xdc]
	mov	r8, r3
	ldr	r0, [pc, #0x150]
	mov	sl, r0
	add	r7, sp, #0xc4
	add	r6, sp, #0x10
	add	r4, sp, #0xc8
.L08079D00:
	movs	r1, #0x1c
	strh	r1, [r7]
	movs	r3, #2
	ldr	r2, [sp, #0xd8]
	strh	r3, [r2, #2]
	ldr	r0, [r7]
	mov	r1, r8
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [sp, #0xe0]
	asrs	r0, r1, #0x10
	cmp	r5, r0
	bge	.L08079D52
	ldr	r0, [pc, #0x12c]
	add	r0, sb
	ldr	r1, [r0]
	lsls	r0, r5, #2
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.L08079D52
	mov	r0, sb
	adds	r2, r6, #0
	bl	func_0807A2B0
	movs	r2, #0x1c
	strh	r2, [r4]
	movs	r3, #2
	strh	r3, [r4, #2]
	ldr	r0, [r4]
	str	r6, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L08079D52:
	ldr	r0, [sp, #0xdc]
	mov	r1, sl
	movs	r2, #0xe0
	lsls	r2, r2, #3
	bl	func_08008E6C
	movs	r3, #0xe0
	lsls	r3, r3, #3
	add	sl, r3
	adds	r5, #1
	cmp	r5, #8
	ble	.L08079D00
	movs	r0, #0x82
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0xd4]
	adds	r1, r1, r0
	movs	r2, #0xe0
	lsls	r2, r2, #3
	movs	r0, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0xc0]
	add	r0, sb
	ldr	r0, [r0]
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08079E20
	mov	r0, sb
	add	r2, sp, #0xc
	bl	func_0807A2B0
	movs	r1, #0
	mov	sl, r1
	add	r5, sp, #0xb4
	add	r7, sp, #0xcc
	movs	r2, #2
	mov	r8, r2
	add	r6, sp, #0xd0
	add	r4, sp, #0xc
	mov	r3, sp
	adds	r3, #0x34
	str	r3, [sp, #0xd4]
.L08079DB2:
	ldrb	r0, [r4]
	strb	r0, [r5]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08079E20
	ldrb	r0, [r4, #1]
	strb	r0, [r5, #1]
	mov	r0, r8
	strh	r0, [r7]
	strh	r0, [r7, #2]
	ldr	r0, [r7]
	add	r1, sp, #0x34
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r5]
	lsls	r0, r0, #8
	ldrb	r1, [r5, #1]
	orrs	r1, r0
	mov	r2, r8
	strh	r2, [r6]
	strh	r2, [r6, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r3, #0
	str	r3, [sp, #4]
	movs	r1, #1
	str	r1, [sp, #8]
	add	r1, sp, #0x34
	movs	r2, #0
	bl	func_0804E3D4
	movs	r0, #0x82
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	mov	r2, sl
	lsls	r0, r2, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r3, [pc, #0x44]
	adds	r1, r1, r3
	ldr	r0, [sp, #0xd4]
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r4, #2
	movs	r0, #1
	add	sl, r0
	mov	r1, sl
	cmp	r1, #0xd
	ble	.L08079DB2
.L08079E20:
	mov	r0, sb
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	add	sp, #0xe8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06000C00
	.word	0x06001A00
	.word	0x00000A5C
	.word	0x06010000
	.size func_08079B28, .-func_08079B28

@ ------------------------------------------------------------
@ func_08079E54  @ ROM 0x079E54  (680 bytes, 26 ins)  [Stan: func_0807A2AC @ 0807A2AC]
@   refs: 0x08079E78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08079E54
	.type func_08079E54, %function
func_08079E54:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r6, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0692
	cmp	r0, #0x24
	bls	.L08079E6A
	b	.L0807A0E4
.L08079E6A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08079E78
	.word	0x08079F0C
	.word	0x08079F18
	.word	0x08079F24
	.word	0x08079F30
	.word	0x08079F3C
	.word	0x08079F48
	.word	0x08079F54
	.word	0x08079F60
	.word	0x08079F6C
	.word	0x08079F78
	.word	0x08079F84
	.word	0x08079F90
	.word	0x08079F9C
	.word	0x08079FA8
	.word	0x08079FB4
	.word	0x08079FC0
	.word	0x08079FCC
	.word	0x08079FD8
	.word	0x08079FE4
	.word	0x08079FF0
	.word	0x08079FFC
	.word	0x0807A008
	.word	0x0807A014
	.word	0x0807A020
	.word	0x0807A02C
	.word	0x0807A038
	.word	0x0807A044
	.word	0x0807A050
	.word	0x0807A05C
	.word	0x0807A068
	.word	0x0807A074
	.word	0x0807A080
	.word	0x0807A08C
	.word	0x0807A09C
	.word	0x0807A0B0
	.word	0x0807A0C4
	.word	0x0807A0D0
	.word	0x490168A0
	.word	0x0000E0C6
	.word	0x000021AC
	.word	0x490168A0
	.word	0x0000E0CA
	.word	0x000021AC
	.word	0x490168A0
	.word	0x0000E0D4
	.word	0x000021AC
	.word	0x490168A0
	.word	0x0000E0AC
	.word	0x000021AC
	.word	0x490168A0
	.word	0x0000E0AE
	.word	0x000021AD
	.word	0x490168A0
	.word	0x0000E0B2
	.word	0x000021AD
	.word	0x490168A0
	.word	0x0000E0BC
	.word	0x000021AD
	.word	0x490168A0
	.word	0x0000E094
	.word	0x000021AD
	.word	0x490168A0
	.word	0x0000E096
	.word	0x000021AE
	.word	0x490168A0
	.word	0x0000E09A
	.word	0x000021AE
	.word	0x490168A0
	.word	0x0000E0A4
	.word	0x000021AE
	.word	0x490168A0
	.word	0x0000E07C
	.word	0x000021AE
	.word	0x490168A0
	.word	0x0000E07E
	.word	0x000021AF
	.word	0x490168A0
	.word	0x0000E082
	.word	0x000021AF
	.word	0x490168A0
	.word	0x0000E08C
	.word	0x000021AF
	.word	0x490168A0
	.word	0x0000E064
	.word	0x000021AF
	.word	0x490168A0
	.word	0x0000E066
	.word	0x000021B0
	.word	0x490168A0
	.word	0x0000E06A
	.word	0x000021B0
	.word	0x490168A0
	.word	0x0000E074
	.word	0x000021B0
	.word	0x490168A0
	.word	0x0000E04C
	.word	0x000021B0
	.word	0x490168A0
	.word	0x0000E04E
	.word	0x000021B1
	.word	0x490168A0
	.word	0x0000E052
	.word	0x000021B1
	.word	0x490168A0
	.word	0x0000E05C
	.word	0x000021B1
	.word	0x490168A0
	.word	0x0000E034
	.word	0x000021B1
	.word	0x490168A0
	.word	0x0000E036
	.word	0x000021B2
	.word	0x490168A0
	.word	0x0000E03A
	.word	0x000021B2
	.word	0x490168A0
	.word	0x0000E044
	.word	0x000021B2
	.word	0x490168A0
	.word	0x0000E01C
	.word	0x000021B2
	.word	0x490168A0
	.word	0x0000E01E
	.word	0x000021B3
	.word	0x490168A0
	.word	0x0000E022
	.word	0x000021B3
	.word	0x490168A0
	.word	0x0000E02C
	.word	0x000021B3
	.word	0x490168A0
	.word	0x0000E004
	.word	0x000021B3
	.word	0x490268A0
	.word	0x78001840
	.word	0xE0260984
	.word	0x000021AB
	.word	0x490368A0
	.word	0x78001840
	.word	0x0F840780
	.word	0x0000E01D
	.word	0x000021B4
	.word	0x490368A0
	.word	0x78001840
	.word	0x0F840700
	.word	0x0000E013
	.word	0x000021B4
	.word	0x490168A0
	.word	0x0000E004
	.word	0x000021B4
	.word	0x490368A0
	.word	0x78001840
	.word	0x0F840680
	.word	0x0000E003
	.word	0x000021AB
.L0807A0E4:
	movs	r4, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0706
	cmp	r4, r0
	bhi	.L0807A0F4
	movs	r6, #1
.L0807A0F4:
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_08079E54, .-func_08079E54

@ ------------------------------------------------------------
@ func_0807A0FC  @ ROM 0x07A0FC  (436 bytes, 204 ins)  [Stan: func_0807A554 @ 0807A554]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807A0FC
	.type func_0807A0FC, %function
func_0807A0FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x40
	adds	r7, r0, #0
	movs	r1, #0x84
	lsls	r1, r1, #4
	adds	r0, r7, r1
	ldr	r2, [pc, #0x18]
	adds	r1, r7, r2
	ldrh	r0, [r0]
	lsls	r2, r0, #0x10
	ldrh	r1, [r1]
	cmp	r0, r1
	bls	.L0807A130
	lsrs	r0, r2, #0x14
	adds	r6, r0, #0
	adds	r6, #8
	adds	r5, r0, #0
	adds	r5, #0xa
	movs	r0, #0xf
	b	.L0807A136
	.word	0x00000842
.L0807A130:
	lsrs	r0, r2, #0x14
	subs	r6, r0, #2
	movs	r5, #0xf
.L0807A136:
	ands	r5, r0
	add	r0, sp, #0x2c
	movs	r3, #0x1c
	mov	r8, r3
	movs	r4, #2
	mov	sb, r4
	mov	r1, r8
	strh	r1, [r0]
	mov	r2, sb
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x2c]
	adds	r4, r7, #0
	adds	r4, #0x14
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	cmp	r6, #0
	blt	.L0807A196
	ldr	r3, [pc, #0x78]
	adds	r0, r7, r3
	ldr	r1, [r0]
	lsls	r0, r6, #2
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.L0807A196
	adds	r0, r7, #0
	add	r2, sp, #0xc
	bl	func_0807A2B0
	movs	r2, #1
	add	r0, sp, #0x30
	mov	r1, r8
	strh	r1, [r0]
	mov	r3, sb
	strh	r3, [r0, #2]
	ldr	r0, [sp, #0x30]
	add	r1, sp, #0xc
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L0807A196:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	lsls	r2, r5, #3
	subs	r2, r2, r5
	lsls	r2, r2, #8
	ldr	r3, [pc, #0x34]
	adds	r2, r2, r3
	add	r0, sp, #0xc
	adds	r1, r4, #0
	movs	r3, #0xe0
	lsls	r3, r3, #3
	bl	func_08008F14
	add	r4, sp, #0xc
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807A1E0
	cmp	r1, #0
	beq	.L0807A1D0
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A1D0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807A2A0
	.word	0x00000A5C
	.word	0x06000C00
.L0807A1E0:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L0807A1F8
	adds	r0, r1, #0
.L0807A1F8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807A216
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0807A21A
	mov	r0, r8
	bl	func_080D3378
	b	.L0807A21A
.L0807A216:
	movs	r0, #0
	mov	r8, r0
.L0807A21A:
	adds	r4, r0, #0
	str	r4, [sp, #0x3c]
	ldr	r2, [r6]
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L0807A23E
.L0807A226:
	cmp	r3, #0
	beq	.L0807A236
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A236:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L0807A226
.L0807A23E:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L0807A25A
	cmp	r4, #0
	beq	.L0807A256
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A256:
	adds	r4, #0x10
	b	.L0807A27C
.L0807A25A:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0807A27A
.L0807A262:
	cmp	r2, #0
	beq	.L0807A272
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A272:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807A262
.L0807A27A:
	adds	r4, r2, #0
.L0807A27C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807A28C
.L0807A286:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807A286
.L0807A28C:
	cmp	r0, #0
	beq	.L0807A294
	bl	func_080CFAE4
.L0807A294:
	ldr	r0, [sp, #0x3c]
	add	r0, r8
	ldr	r7, [sp, #0x3c]
	str	r7, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L0807A2A0:
	add	sp, #0x40
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0807A0FC, .-func_0807A0FC

@ ------------------------------------------------------------
@ func_0807A2B0  @ ROM 0x07A2B0  (368 bytes, 173 ins)  [Stan: func_0807A708 @ 0807A708]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807A2B0
	.type func_0807A2B0, %function
func_0807A2B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	adds	r3, r1, #0
	adds	r5, r2, #0
	movs	r0, #0
	mov	ip, r0
	mov	r1, sp
	ldrb	r0, [r3]
	strb	r0, [r1]
	ldrb	r0, [r3, #1]
	strb	r0, [r1, #1]
	mov	r0, sp
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0807A2D8
	b	.L0807A40E
.L0807A2D8:
	mov	sb, sp
.L0807A2DA:
	mov	r1, sb
	ldrb	r0, [r1]
	cmp	r0, #0x3c
	beq	.L0807A2E4
	b	.L0807A3E4
.L0807A2E4:
	ldrb	r1, [r1, #1]
	adds	r0, r1, #0
	subs	r0, #0x30
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bhi	.L0807A2F6
	adds	r3, #5
	b	.L0807A3F0
.L0807A2F6:
	adds	r0, r1, #0
	cmp	r0, #0x70
	bne	.L0807A33C
	movs	r4, #0
	adds	r7, r3, #3
	mov	r6, ip
	adds	r6, #1
	b	.L0807A31C
.L0807A306:
	mov	r2, r8
	ldr	r0, [r2, #8]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_0800E4C0
	adds	r0, r0, r4
	ldrb	r0, [r0]
	strb	r0, [r5]
	adds	r5, #1
	adds	r4, #1
.L0807A31C:
	cmp	r4, #0xc
	bgt	.L0807A374
	mov	r2, r8
	ldr	r0, [r2, #8]
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	bl	func_0800E4C0
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0807A306
	b	.L0807A374
	.word	0x1BD80000
	.byte	0x00
	.byte	0x00
.L0807A33C:
	cmp	r0, #0x66
	bne	.L0807A378
	movs	r4, #0
	adds	r7, r3, #3
	mov	r6, ip
	adds	r6, #1
	b	.L0807A35E
.L0807A34A:
	mov	r2, r8
	ldr	r0, [r2, #8]
	adds	r0, #0x14
	bl	func_08009AFC
	adds	r0, r0, r4
	ldrb	r0, [r0]
	strb	r0, [r5]
	adds	r5, #1
	adds	r4, #1
.L0807A35E:
	cmp	r4, #0xc
	bgt	.L0807A374
	mov	r1, r8
	ldr	r0, [r1, #8]
	adds	r0, #0x14
	bl	func_08009AFC
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0807A34A
.L0807A374:
	adds	r3, r7, #0
	b	.L0807A3F4
.L0807A378:
	mov	r6, ip
	adds	r6, #1
	cmp	r0, #0x63
	bne	.L0807A3F4
	ldrb	r0, [r3, #2]
	mov	r2, sb
	strb	r0, [r2, #2]
	movs	r2, #0
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x70
	bne	.L0807A39C
	mov	r1, r8
	ldr	r0, [r1, #8]
	ldr	r1, [pc, #0]
	b	.L0807A3B8
	.word	0x000021F0
.L0807A39C:
	cmp	r0, #0x66
	bne	.L0807A3AC
	mov	r2, r8
	ldr	r0, [r2, #8]
	ldr	r1, [pc, #0]
	b	.L0807A3B8
	.word	0x000021E0
.L0807A3AC:
	cmp	r0, #0x73
	bne	.L0807A3BA
	mov	r2, r8
	ldr	r0, [r2, #8]
	movs	r1, #0x88
	lsls	r1, r1, #6
.L0807A3B8:
	adds	r2, r0, r1
.L0807A3BA:
	adds	r1, r3, #4
	mov	r6, ip
	adds	r6, #1
	cmp	r2, #0
	beq	.L0807A3E0
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L0807A3E0
	adds	r3, r2, #0
	adds	r3, #0x10
.L0807A3CE:
	ldrb	r0, [r2]
	strb	r0, [r5]
	adds	r5, #1
	adds	r2, #1
	cmp	r2, r3
	bgt	.L0807A3E0
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L0807A3CE
.L0807A3E0:
	adds	r3, r1, #0
	b	.L0807A3F4
.L0807A3E4:
	strb	r0, [r5]
	mov	r2, sb
	ldrb	r0, [r2, #1]
	strb	r0, [r5, #1]
	adds	r5, #2
	adds	r3, #2
.L0807A3F0:
	mov	r6, ip
	adds	r6, #1
.L0807A3F4:
	mov	ip, r6
	cmp	r6, #0xd
	bgt	.L0807A40E
	ldrb	r1, [r3]
	mov	r0, sb
	strb	r1, [r0]
	ldrb	r0, [r3, #1]
	mov	r2, sb
	strb	r0, [r2, #1]
	lsls	r1, r1, #0x18
	cmp	r1, #0
	beq	.L0807A40E
	b	.L0807A2DA
.L0807A40E:
	movs	r0, #0
	strb	r0, [r5]
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0807A2B0, .-func_0807A2B0

@ ------------------------------------------------------------
@ func_0807A420  @ ROM 0x07A420  (250 bytes, 116 ins)  [Stan: func_0807A878 @ 0807A878]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807A420
	.type func_0807A420, %function
func_0807A420:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x40
	adds	r5, r0, #0
	mov	r1, sp
	movs	r0, #0
	str	r0, [sp]
	strh	r0, [r1, #4]
	add	r1, sp, #8
	mov	sb, r1
	str	r0, [sp, #8]
	strh	r0, [r1, #4]
	add	r7, sp, #0x10
	str	r0, [sp, #0x10]
	strh	r0, [r7, #4]
	add	r1, sp, #0x18
	str	r0, [sp, #0x18]
	strh	r0, [r1, #4]
	ldr	r2, [pc, #0xd0]
	adds	r0, r5, r2
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r4, #0xef
	lsls	r4, r4, #3
	adds	r0, r5, r4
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
	ldr	r6, [sp, #0x10]
	ldr	r3, [pc, #0x98]
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0x90]
	mov	r8, r1
	adds	r1, r0, r1
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0807A4A2
	ldrh	r2, [r7, #4]
.L0807A4A2:
	adds	r0, r6, #0
	bl	func_08008E6C
	ldr	r2, [pc, #0x7c]
	adds	r1, r5, r2
	adds	r0, r4, #0
	movs	r2, #0
	bl	func_0805E4D4
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r4, [sp, #0x10]
	ldr	r3, [pc, #0x64]
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	mov	r6, r8
	adds	r1, r0, r6
	ldr	r0, [sp, #0x10]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0807A4E0
	ldrh	r2, [r7, #4]
.L0807A4E0:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #8]
	movs	r1, #0x83
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x38]
	adds	r1, r0, r2
	ldr	r0, [sp, #8]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0807A506
	mov	r3, sb
	ldrh	r2, [r3, #4]
.L0807A506:
	adds	r0, r4, #0
	bl	func_08008E6C
	add	sp, #0x40
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000774
	.word	0x00000818
	.word	0x05000200
	.word	0x00000744
	.word	0x00000838
	.word	0x06010000
	.size func_0807A420, .-func_0807A420

@ ------------------------------------------------------------
@ func_0807A534  @ ROM 0x07A534  (1490 bytes, 659 ins)  [Stan: func_0807A98C @ 0807A98C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807A534
	.type func_0807A534, %function
func_0807A534:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x80
	mov	r8, r0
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
	add	r6, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r6, #4]
	add	r5, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r5, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	ldr	r1, [pc, #0x1b0]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	ldr	r4, [pc, #0x1b0]
	ands	r0, r4
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	ldr	r1, [pc, #0x1a8]
	ands	r0, r1
	ldr	r1, [pc, #0x1a8]
	ands	r0, r1
	ldr	r1, [pc, #0x1a8]
	ands	r0, r1
	ldr	r1, [pc, #0x1a8]
	ands	r0, r1
	ldr	r1, [pc, #0x1a8]
	ands	r0, r1
	ldr	r1, [pc, #0x1a8]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	ldr	r0, [pc, #0x1a4]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x194]
	add	r3, sp, #0x5c
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18c]
	ands	r1, r0
	ands	r1, r4
	movs	r0, #0x80
	lsls	r0, r0, #3
	orrs	r1, r0
	str	r1, [r3, #4]
	ldr	r1, [pc, #0x184]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	movs	r1, #4
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	movs	r4, #0
	mov	sb, r3
	movs	r5, #0x82
	lsls	r5, r5, #4
	add	r5, r8
	movs	r7, #8
	mov	sl, sb
.L0807A5E8:
	ldr	r1, [pc, #0x16c]
	ands	r1, r7
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x16c]
	ldr	r0, [sp, #0x5c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	lsls	r1, r4, #2
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x154]
	mov	r3, sl
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0807A636
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x5c]
	str	r0, [r1]
	mov	r6, sb
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0807A636:
	adds	r7, #0x10
	adds	r4, #1
	cmp	r4, #0xd
	ble	.L0807A5E8
	ldr	r0, [pc, #0x124]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #0
	bgt	.L0807A64A
	b	.L0807A854
.L0807A64A:
	ldr	r4, [pc, #0x11c]
	add	r4, r8
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r0, #0xef
	lsls	r0, r0, #3
	add	r0, r8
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
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r1, sp
	movs	r0, #0xf1
	lsls	r0, r0, #3
	add	r0, r8
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x1a
	strh	r0, [r1, #2]
	movs	r4, #0x81
	lsls	r4, r4, #4
	add	r4, r8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r0, [pc, #0xac]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r6, #1
	mov	sb, r6
	mov	r1, sb
	strb	r1, [r0, #0x18]
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0807A6F8
	mov	r4, sp
	ldrh	r3, [r4, #0x28]
.L0807A6F8:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x74]
	adds	r2, r2, r0
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_08008F14
	mov	sl, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0807A774
	cmp	r1, #0
	beq	.L0807A720
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A720:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0807A836
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0x00000828
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFC00
	.word	0x00000844
	.word	0x00000774
	.word	0x00000818
	.word	0x06010000
.L0807A774:
	str	r1, [sp, #0x74]
	mov	r6, sb
	str	r6, [sp, #0x68]
	ldr	r0, [r5]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L0807A78E
	adds	r0, r1, #0
.L0807A78E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807A7AC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0807A7B0
	mov	r0, sb
	bl	func_080D3378
	b	.L0807A7B0
.L0807A7AC:
	movs	r0, #0
	mov	sb, r0
.L0807A7B0:
	adds	r4, r0, #0
	str	r4, [sp, #0x78]
	ldr	r2, [r5]
	adds	r3, r4, #0
	b	.L0807A7CE
.L0807A7BA:
	cmp	r3, #0
	beq	.L0807A7CA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A7CA:
	adds	r2, #0x10
	adds	r3, #0x10
.L0807A7CE:
	ldr	r0, [sp, #0x74]
	cmp	r2, r0
	bne	.L0807A7BA
	adds	r4, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L0807A7F0
	cmp	r4, #0
	beq	.L0807A7EC
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A7EC:
	adds	r4, #0x10
	b	.L0807A812
.L0807A7F0:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0807A810
.L0807A7F8:
	cmp	r2, #0
	beq	.L0807A808
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A808:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807A7F8
.L0807A810:
	adds	r4, r2, #0
.L0807A812:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807A822
.L0807A81C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807A81C
.L0807A822:
	cmp	r0, #0
	beq	.L0807A82A
	bl	func_080CFAE4
.L0807A82A:
	ldr	r0, [sp, #0x78]
	add	r0, sb
	ldr	r7, [sp, #0x78]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0807A836:
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0807A84C
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L0807A84C:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0807A854:
	ldr	r0, [pc, #0xec]
	add	r0, r8
	ldr	r1, [pc, #0xec]
	add	r1, r8
	ldr	r2, [r0]
	ldr	r0, [r1]
	cmp	r2, r0
	blt	.L0807A866
	b	.L0807AA40
.L0807A866:
	movs	r4, #0xf5
	lsls	r4, r4, #3
	add	r4, r8
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r0, [pc, #0xd0]
	add	r0, r8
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
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r1, sp
	ldr	r0, [pc, #0xa4]
	add	r0, r8
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x98
	strh	r0, [r1, #2]
	movs	r4, #0x81
	lsls	r4, r4, #4
	add	r4, r8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	adds	r0, #4
	strh	r0, [r1, #6]
	ldr	r0, [pc, #0x78]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r6, #1
	strb	r6, [r0, #0x18]
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0x24]
	mov	sb, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0807A912
	mov	r1, sp
	ldrh	r3, [r1, #0x28]
.L0807A912:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x40]
	adds	r2, r2, r4
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_08008F14
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807A95C
	cmp	r1, #0
	beq	.L0807A93C
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A93C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807AA22
	.word	0x00000844
	.word	0x00000848
	.word	0x000007AC
	.word	0x000007BC
	.word	0x00000818
	.word	0x06010080
.L0807A95C:
	str	r1, [sp, #0x78]
	movs	r3, #1
	str	r3, [sp, #0x70]
	ldr	r0, [r6]
	adds	r4, r1, #0
	subs	r0, r4, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r1, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L0807A976
	adds	r0, r1, #0
.L0807A976:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807A994
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0807A998
	mov	r0, sb
	bl	func_080D3378
	b	.L0807A998
.L0807A994:
	movs	r0, #0
	mov	sb, r0
.L0807A998:
	adds	r5, r0, #0
	str	r5, [sp, #0x7c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x78]
	cmp	r2, r5
	beq	.L0807A9C0
.L0807A9A6:
	cmp	r3, #0
	beq	.L0807A9B6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A9B6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x78]
	cmp	r2, r7
	bne	.L0807A9A6
.L0807A9C0:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L0807A9DC
	cmp	r5, #0
	beq	.L0807A9D8
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A9D8:
	adds	r5, #0x10
	b	.L0807A9FE
.L0807A9DC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807A9FC
.L0807A9E4:
	cmp	r2, #0
	beq	.L0807A9F4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807A9F4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807A9E4
.L0807A9FC:
	adds	r5, r2, #0
.L0807A9FE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807AA0E
.L0807AA08:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807AA08
.L0807AA0E:
	cmp	r0, #0
	beq	.L0807AA16
	bl	func_080CFAE4
.L0807AA16:
	ldr	r0, [sp, #0x7c]
	add	r0, sb
	ldr	r7, [sp, #0x7c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807AA22:
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0807AA38
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L0807AA38:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0807AA40:
	ldr	r0, [pc, #0xc4]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0807AAF6
	ldr	r4, [pc, #0xc0]
	add	r4, r8
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r0, #0xfc
	lsls	r0, r0, #3
	add	r0, r8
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
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	mov	r1, sp
	movs	r0, #0xfe
	lsls	r0, r0, #3
	add	r0, r8
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	ldr	r0, [pc, #0x6c]
	add	r0, r8
	ldrh	r0, [r0]
	strh	r0, [r1]
	ldr	r0, [pc, #0x68]
	add	r0, r8
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	movs	r0, #0x83
	lsls	r0, r0, #4
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	ldr	r0, [pc, #0x54]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	mov	r0, sp
	strb	r2, [r0, #0x18]
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L0807AAEE
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L0807AAEE:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L0807AAF6:
	add	sp, #0x80
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000080C
	.word	0x000007DC
	.word	0x00000852
	.word	0x00000854
	.word	0x00000838
	.size func_0807A534, .-func_0807A534

@ ------------------------------------------------------------
@ func_0807AB1C  @ ROM 0x07AB1C  (106 bytes, 46 ins)  [Stan: func_0807AF78 @ 0807AF78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AB1C
	.type func_0807AB1C, %function
func_0807AB1C:
	push	{r4, lr}
	adds	r3, r0, #0
	movs	r2, #0x84
	lsls	r2, r2, #4
	adds	r0, r3, r2
	ldrh	r2, [r0]
	ldr	r0, [pc, #0x18]
	ands	r0, r2
	ldr	r4, [pc, #0x18]
	adds	r2, r3, r4
	strh	r0, [r2]
	ldr	r0, [pc, #0x18]
	adds	r2, r3, r0
	ldr	r0, [r2]
	adds	r1, r0, r1
	str	r1, [r2]
	cmp	r1, #0
	bge	.L0807AB50
	movs	r0, #0
	b	.L0807AB5A
	.word	0x0000FFF0
	.word	0x00000842
	.word	0x00000844
.L0807AB50:
	ldr	r4, [pc, #0x34]
	adds	r0, r3, r4
	ldr	r0, [r0]
	cmp	r1, r0
	ble	.L0807AB5C
.L0807AB5A:
	str	r0, [r2]
.L0807AB5C:
	ldr	r1, [pc, #0x2c]
	adds	r0, r3, r1
	movs	r2, #2
	ldrsh	r1, [r0, r2]
	movs	r4, #0x84
	lsls	r4, r4, #4
	adds	r0, r3, r4
	strh	r1, [r0]
	ldr	r2, [pc, #0x20]
	adds	r0, r3, r2
	ldr	r2, [pc, #0x20]
	ldrh	r0, [r0]
	ands	r1, r2
	cmp	r0, r1
	beq	.L0807AB80
	adds	r0, r3, #0
	bl	func_0807A0FC
.L0807AB80:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00000848
	.word	0x00000844
	.word	0x00000842
	.word	0x0000FFF0
	.size func_0807AB1C, .-func_0807AB1C

@ ------------------------------------------------------------
@ func_0807AB98  @ ROM 0x07AB98  (68 bytes, 33 ins)  [Stan: func_0807AFF4 @ 0807AFF4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AB98
	.type func_0807AB98, %function
func_0807AB98:
	push	{r4, lr}
	sub	sp, #8
	movs	r2, #0xa6
	lsls	r2, r2, #4
	adds	r1, r0, r2
	ldr	r2, [r1]
	ldr	r4, [r1, #4]
	movs	r1, #0x84
	lsls	r1, r1, #4
	adds	r0, r0, r1
	ldrh	r0, [r0]
	lsrs	r0, r0, #4
	str	r0, [sp, #4]
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r2, #0
	adds	r1, r4, #0
	add	r2, sp, #4
	movs	r3, #0
	bl	func_080E2B38
	movs	r2, #0
	cmp	r0, r4
	beq	.L0807ABD2
	ldr	r1, [sp, #4]
	ldr	r0, [r0]
	cmp	r1, r0
	blo	.L0807ABD2
	movs	r2, #1
.L0807ABD2:
	adds	r0, r2, #0
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0807AB98, .-func_0807AB98

@ ------------------------------------------------------------
@ func_0807ABDC  @ ROM 0x07ABDC  (58 bytes, 27 ins)  [Stan: func_0807B038 @ 0807B038]
@   refs: 0x080E700C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807ABDC
	.type func_0807ABDC, %function
func_0807ABDC:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r4, r0, #0
	mov	r8, r1
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [r4]
	ldr	r0, [pc, #0x2c]
	bl	func_080005D4
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080789C8
	str	r0, [r4, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E700C
	.word	0x00000A74
	.size func_0807ABDC, .-func_0807ABDC

@ ------------------------------------------------------------
@ func_0807AC20  @ ROM 0x07AC20  (60 bytes, 27 ins)
@   refs: 0x080E700C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AC20
	.type func_0807AC20, %function
func_0807AC20:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0807AC3C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807AC3C:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0807AC4E
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807AC4E:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E700C
	.word	0xB081B530
	.word	0x1C0C1C05
	.word	0x46686861
	.word	0xFFFEF7FD
	.word	0x29009900
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF0582103
	.word	0x68A1FA25
	.word	0x60A02000
	.word	0x1C286029
	.word	0xBC30B001
	.word	0x4708BC02
	.size func_0807AC20, .-func_0807AC20

@ ------------------------------------------------------------
@ func_0807AC94  @ ROM 0x07AC94  (116 bytes, 51 ins)  [Stan: func_0807B0F0 @ 0807B0F0]
@   refs: 0x080E701C, 0x080FD150
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AC94
	.type func_0807AC94, %function
func_0807AC94:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r4, r2, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #4]
	ldr	r0, [pc, #0x10]
	adds	r1, r5, r0
	cmp	r4, #0
	beq	.L0807ACB8
	movs	r0, #4
	str	r0, [r1]
	b	.L0807ACBA
	.word	0x080E701C
	.word	0x000006A4
.L0807ACB8:
	str	r4, [r1]
.L0807ACBA:
	movs	r1, #0xd5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	movs	r1, #0
	strb	r1, [r0]
	ldr	r2, [pc, #0x40]
	adds	r0, r5, r2
	str	r1, [r0]
	movs	r0, #8
	ldr	r7, [pc, #0x3c]
	subs	r1, #1
.L0807ACD0:
	subs	r0, #1
	cmp	r0, r1
	bne	.L0807ACD0
	ldr	r0, [pc, #0x38]
	adds	r6, r5, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x7f
	bls	.L0807ACE8
	movs	r4, #0x7f
.L0807ACE8:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	ldr	r2, [pc, #0x18]
	adds	r1, r5, r2
	movs	r0, #0
	strb	r0, [r1]
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000006EC
	.word	0x080FD150
	.word	0x00002234
	.word	0x000022B4
	.size func_0807AC94, .-func_0807AC94

@ ------------------------------------------------------------
@ func_0807AD18  @ ROM 0x07AD18  (14 bytes, 6 ins)
@   refs: 0x080E701C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AD18
	.type func_0807AD18, %function
func_0807AD18:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E701C
	.size func_0807AD18, .-func_0807AD18

@ ------------------------------------------------------------
@ func_0807AD2C  @ ROM 0x07AD2C  (546 bytes, 257 ins)  [Stan: func_0807B188 @ 0807B188]
@   refs: 0x080E4E68, 0x080FD0EC, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AD2C
	.type func_0807AD2C, %function
func_0807AD2C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xec
	adds	r6, r0, #0
	movs	r0, #4
	str	r0, [sp, #0xd8]
	adds	r3, r6, #0
	adds	r3, #0x20
	adds	r5, r6, #0
	adds	r5, #0x24
	ldr	r0, [r6, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r3, r0
	adds	r2, r0, #0
	adds	r1, r5, #0
	ldr	r4, [r3]
	cmp	r1, r2
	beq	.L0807AD5E
.L0807AD58:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807AD58
.L0807AD5E:
	subs	r0, r0, r5
	asrs	r0, r0, #4
	subs	r0, r4, r0
	str	r0, [r3]
	movs	r1, #0
	str	r1, [sp, #0xdc]
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldr	r0, [r0]
	cmp	r1, r0
	blo	.L0807AD78
	b	.L0807AF3C
.L0807AD78:
	mov	r3, sp
	adds	r3, #0x1c
	str	r3, [sp, #0xe4]
	movs	r5, #0
	movs	r4, #4
	str	r4, [sp, #0xe8]
.L0807AD84:
	movs	r7, #0xa9
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldr	r1, [sp, #0xe8]
	adds	r0, r0, r1
	ldr	r3, [r0]
	lsls	r1, r3, #2
	adds	r1, r1, r3
	lsls	r1, r1, #2
	ldr	r2, [pc, #0x9c]
	add	r0, sp, #8
	adds	r1, r1, r2
	ldm	r1!, {r2, r4, r7}
	stm	r0!, {r2, r4, r7}
	ldm	r1!, {r2, r4}
	stm	r0!, {r2, r4}
	lsls	r0, r3, #1
	adds	r0, r0, r3
	lsls	r0, r0, #3
	adds	r0, #0xd0
	str	r0, [sp, #0xe0]
	ldr	r0, [sp, #0x18]
	cmp	r0, #1
	bls	.L0807ADB6
	b	.L0807AEBE
.L0807ADB6:
	movs	r0, #0x10
	ldr	r7, [sp, #0xe4]
	str	r0, [r7, #4]
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	ldr	r1, [pc, #0x74]
	bl	func_0805E410
	add	r0, sp, #0x5c
	strh	r5, [r0]
	strh	r5, [r0, #2]
	add	r0, sp, #0x60
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x74
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	movs	r1, #0
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r1, [r0, #0x18]
	add	r0, sp, #0x90
	strb	r1, [r0]
	add	r3, sp, #0x94
	str	r5, [r3]
	strh	r5, [r3, #4]
	add	r2, sp, #0x9c
	str	r5, [r2]
	strh	r5, [r2, #4]
	add	r1, sp, #0xa4
	str	r5, [r1]
	strh	r5, [r1, #4]
	add	r0, sp, #0xac
	str	r5, [r0]
	strh	r5, [r0, #4]
	ldr	r4, [sp, #0xd8]
	lsls	r0, r4, #3
	strh	r0, [r7]
	ldr	r0, [sp, #0x18]
	add	r7, sp, #0x1c
	mov	r8, r3
	mov	sb, r2
	mov	sl, r1
	cmp	r0, #0
	bne	.L0807AE3C
	add	r4, sp, #0xd4
	ldr	r1, [sp, #8]
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
	b	.L0807AE4E
	.word	0x080FD0EC
	.word	0x083ED9FC
.L0807AE3C:
	mov	r4, sp
	adds	r4, #0xd5
	ldr	r1, [sp, #8]
	adds	r0, r4, #0
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB40
.L0807AE4E:
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	add	r4, sp, #0x60
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [sp, #0x60]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x64]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xb4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xb4
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	mov	r3, sb
	ldr	r0, [r3]
	str	r0, [r7, #8]
	mov	r4, sl
	ldr	r0, [r4]
	str	r0, [r7, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x20
	ldr	r0, [r6, #0x20]
	cmp	r0, #0x27
	bhi	.L0807AEBA
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0807AEB4
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x28]
	str	r1, [r0]
.L0807AEB4:
	ldr	r0, [r6, #0x20]
	adds	r0, #1
	str	r0, [r6, #0x20]
.L0807AEBA:
	ldr	r0, [pc, #0x94]
	str	r0, [sp, #0x2c]
.L0807AEBE:
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r7, [sp, #0xd8]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #4
	ldr	r2, [sp, #0xe0]
	lsls	r1, r2, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #0
	mov	sb, r3
	str	r3, [sp]
	movs	r7, #0x20
	str	r7, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r0, r0, r6
	mov	r8, r0
	ldr	r0, [sp, #0xe8]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #2
	bhi	.L0807AF20
	ldr	r0, [r6, #0x1c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	ldr	r0, [sp, #0x10]
	str	r7, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	mov	r1, sb
	str	r1, [sp]
	str	r7, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L0807AF20:
	ldr	r2, [sp, #0xd8]
	adds	r2, #2
	str	r2, [sp, #0xd8]
	ldr	r3, [sp, #0xe8]
	adds	r3, #4
	str	r3, [sp, #0xe8]
	ldr	r4, [sp, #0xdc]
	adds	r4, #1
	str	r4, [sp, #0xdc]
	mov	r7, r8
	ldr	r0, [r7]
	cmp	r4, r0
	bhs	.L0807AF3C
	b	.L0807AD84
.L0807AF3C:
	ldr	r0, [sp, #0xd8]
	add	sp, #0xec
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E68
	.size func_0807AD2C, .-func_0807AD2C

@ ------------------------------------------------------------
@ func_0807AF54  @ ROM 0x07AF54  (1342 bytes, 631 ins)  [Stan: func_0807B3B0 @ 0807B3B0]
@   refs: 0x084D7918, 0x084D7998, 0x084D84F8, 0x084D8578, 0x084D8638, 0x084D86B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807AF54
	.type func_0807AF54, %function
func_0807AF54:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	mov	r8, r0
	movs	r0, #4
	str	r0, [sp, #0x4c]
	mov	r4, r8
	adds	r4, #0x20
	mov	r6, r8
	adds	r6, #0x24
	mov	r1, r8
	ldr	r0, [r1, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	adds	r2, r0, #0
	adds	r1, r6, #0
	ldr	r5, [r4]
	mov	r7, r8
	ldr	r3, [r7, #8]
	cmp	r1, r2
	beq	.L0807AF8C
.L0807AF86:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807AF86
.L0807AF8C:
	subs	r0, r0, r6
	asrs	r0, r0, #4
	subs	r0, r5, r0
	str	r0, [r4]
	movs	r0, #0
	str	r0, [sp, #0x54]
	b	.L0807B45C
.L0807AF9A:
	mov	r2, r8
	ldr	r0, [r2, #8]
	movs	r3, #0x82
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800C874
	str	r0, [sp, #0x50]
	movs	r0, #0x10
	str	r0, [sp, #0x10]
	add	r1, sp, #0xc
	ldr	r4, [sp, #0x4c]
	lsls	r0, r4, #3
	strh	r0, [r1]
	ldr	r0, [pc, #0x130]
	str	r0, [sp, #0x14]
	ldr	r0, [pc, #0x130]
	str	r0, [sp, #0x18]
	mov	r1, r8
	adds	r1, #0x20
	mov	r5, r8
	ldr	r0, [r5, #0x20]
	adds	r4, r1, #0
	cmp	r0, #0x27
	bhi	.L0807AFE8
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0807AFE0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807AFE0:
	mov	r5, r8
	ldr	r0, [r5, #0x20]
	adds	r0, #1
	str	r0, [r5, #0x20]
.L0807AFE8:
	ldr	r0, [sp, #0x50]
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807B024
	movs	r0, #0x20
	str	r0, [sp, #0x10]
	ldr	r0, [pc, #0xf4]
	str	r0, [sp, #0x14]
	ldr	r0, [pc, #0xf4]
	str	r0, [sp, #0x18]
	mov	r7, r8
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L0807B024
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807B01C
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B01C:
	mov	r5, r8
	ldr	r0, [r5, #0x20]
	adds	r0, #1
	str	r0, [r5, #0x20]
.L0807B024:
	ldr	r7, [sp, #0x54]
	lsls	r4, r7, #1
	adds	r4, r4, r7
	lsls	r4, r4, #6
	adds	r4, r4, r7
	lsls	r4, r4, #2
	mov	r0, r8
	adds	r1, r4, r0
	movs	r2, #0xe2
	lsls	r2, r2, #3
	adds	r1, r1, r2
	add	r0, sp, #0x2c
	movs	r5, #0xc
	movs	r6, #2
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x2c]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0x50]
	bl	func_0809AC2C
	adds	r2, r0, #0
	mov	r3, r8
	adds	r1, r4, r3
	movs	r7, #0xe2
	lsls	r7, r7, #3
	adds	r1, r1, r7
	add	r0, sp, #0x30
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x30]
	adds	r1, #4
	str	r2, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	ldr	r1, [sp, #0x54]
	adds	r1, #4
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #0xd0
	mov	sb, r0
	mov	r0, r8
	bl	func_08008918
	add	r4, r8
	adds	r4, r4, r7
	adds	r4, #4
	adds	r6, r0, #0
	mov	r5, sb
	lsls	r2, r5, #5
	movs	r7, #0xc0
	lsls	r7, r7, #0x13
	adds	r2, r2, r7
	add	r0, sp, #0x1c
	adds	r1, r4, #0
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F14
	add	r0, sp, #0x1c
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807B0F8
	cmp	r1, #0
	beq	.L0807B0C8
	adds	r0, r1, #0
	add	r1, sp, #0x1c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B0C8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x4c]
	lsls	r5, r5, #6
	str	r5, [sp, #0x60]
	mov	r7, sb
	lsls	r7, r7, #0x10
	mov	sb, r7
	ldr	r0, [sp, #0x4c]
	adds	r0, #2
	str	r0, [sp, #0x5c]
	ldr	r1, [sp, #0x54]
	adds	r1, #1
	str	r1, [sp, #0x58]
	b	.L0807B1D8
	.word	0x084D8638
	.word	0x084D86B8
	.word	0x084D7918
	.word	0x084D7998
.L0807B0F8:
	str	r1, [sp, #0x68]
	movs	r2, #1
	str	r2, [sp, #0x38]
	ldr	r0, [r6]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L0807B112
	adds	r0, r1, #0
.L0807B112:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807B130
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	str	r4, [sp, #0x64]
	cmp	r0, #0
	bne	.L0807B136
	adds	r0, r4, #0
	bl	func_080D3378
	b	.L0807B136
.L0807B130:
	movs	r0, #0
	movs	r4, #0
	str	r4, [sp, #0x64]
.L0807B136:
	adds	r5, r0, #0
	str	r5, [sp, #0x6c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0x4c]
	lsls	r5, r5, #6
	str	r5, [sp, #0x60]
	mov	r7, sb
	lsls	r7, r7, #0x10
	mov	sb, r7
	ldr	r0, [sp, #0x4c]
	adds	r0, #2
	str	r0, [sp, #0x5c]
	ldr	r1, [sp, #0x54]
	adds	r1, #1
	str	r1, [sp, #0x58]
	ldr	r4, [sp, #0x68]
	cmp	r2, r4
	beq	.L0807B176
.L0807B15C:
	cmp	r3, #0
	beq	.L0807B16C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B16C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x68]
	cmp	r2, r5
	bne	.L0807B15C
.L0807B176:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L0807B192
	cmp	r5, #0
	beq	.L0807B18E
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B18E:
	adds	r5, #0x10
	b	.L0807B1B4
.L0807B192:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807B1B2
.L0807B19A:
	cmp	r2, #0
	beq	.L0807B1AA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B1AA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807B19A
.L0807B1B2:
	adds	r5, r2, #0
.L0807B1B4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807B1C4
.L0807B1BE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807B1BE
.L0807B1C4:
	cmp	r0, #0
	beq	.L0807B1CC
	bl	func_080CFAE4
.L0807B1CC:
	ldr	r1, [sp, #0x64]
	ldr	r2, [sp, #0x6c]
	adds	r0, r1, r2
	str	r2, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807B1D8:
	mov	r3, r8
	ldr	r0, [r3, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r4, [sp, #0x60]
	adds	r0, r0, r4
	adds	r0, #0xc
	mov	r5, sb
	lsrs	r1, r5, #0x10
	movs	r7, #0
	str	r7, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, r8
	bl	func_08008918
	adds	r6, r0, #0
	movs	r0, #0xf8
	lsls	r0, r0, #1
	lsls	r2, r0, #5
	add	r0, sp, #0x1c
	ldr	r1, [pc, #0x30]
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r2, r2, r3
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #0x1c
	mov	sl, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807B240
	cmp	r1, #0
	beq	.L0807B232
	adds	r0, r1, #0
	add	r1, sp, #0x1c
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B232:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807B30A
	.word	0x84F80000
	.byte	0x4D
	.byte	0x08
.L0807B240:
	str	r1, [sp, #0x68]
	movs	r0, #1
	str	r0, [sp, #0x40]
	ldr	r1, [r6]
	ldr	r3, [sp, #0x68]
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x3c]
	add	r2, sp, #0x40
	add	r0, sp, #0x3c
	cmp	r4, #1
	bhs	.L0807B25A
	adds	r0, r2, #0
.L0807B25A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807B27A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0807B276
	mov	r0, sb
	bl	func_080D3378
.L0807B276:
	ldr	r1, [r6]
	b	.L0807B27E
.L0807B27A:
	movs	r0, #0
	mov	sb, r0
.L0807B27E:
	adds	r5, r0, #0
	str	r5, [sp, #0x6c]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x68]
	cmp	r2, r4
	beq	.L0807B2A6
.L0807B28C:
	cmp	r3, #0
	beq	.L0807B29C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B29C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x68]
	cmp	r2, r5
	bne	.L0807B28C
.L0807B2A6:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x40]
	cmp	r0, #1
	bne	.L0807B2C2
	cmp	r5, #0
	beq	.L0807B2BE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B2BE:
	adds	r5, #0x10
	b	.L0807B2E4
.L0807B2C2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807B2E2
.L0807B2CA:
	cmp	r2, #0
	beq	.L0807B2DA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B2DA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807B2CA
.L0807B2E2:
	adds	r5, r2, #0
.L0807B2E4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0807B2F4
.L0807B2EE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0807B2EE
.L0807B2F4:
	cmp	r1, #0
	beq	.L0807B2FE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0807B2FE:
	ldr	r0, [sp, #0x6c]
	add	r0, sb
	ldr	r1, [sp, #0x6c]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807B30A:
	mov	r0, r8
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #0x1c
	ldr	r1, [pc, #0x2c]
	ldr	r2, [pc, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r2, sp, #0x1c
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807B34C
	cmp	r1, #0
	beq	.L0807B33A
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B33A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L0807B412
	.word	0x85780000
	.word	0x0020084D
	.byte	0x00
	.byte	0x05
.L0807B34C:
	str	r1, [sp, #0x68]
	movs	r0, #1
	str	r0, [sp, #0x48]
	ldr	r1, [r6]
	ldr	r7, [sp, #0x68]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x44]
	add	r2, sp, #0x48
	add	r0, sp, #0x44
	cmp	r4, #1
	bhs	.L0807B366
	adds	r0, r2, #0
.L0807B366:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807B386
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0807B382
	mov	r0, sb
	bl	func_080D3378
.L0807B382:
	ldr	r1, [r6]
	b	.L0807B38A
.L0807B386:
	movs	r0, #0
	mov	sb, r0
.L0807B38A:
	adds	r5, r0, #0
	str	r5, [sp, #0x6c]
	adds	r2, r1, #0
	adds	r3, r5, #0
	b	.L0807B3A8
.L0807B394:
	cmp	r3, #0
	beq	.L0807B3A4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B3A4:
	adds	r2, #0x10
	adds	r3, #0x10
.L0807B3A8:
	ldr	r0, [sp, #0x68]
	cmp	r2, r0
	bne	.L0807B394
	adds	r5, r3, #0
	ldr	r0, [sp, #0x48]
	cmp	r0, #1
	bne	.L0807B3CA
	cmp	r5, #0
	beq	.L0807B3C6
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B3C6:
	adds	r5, #0x10
	b	.L0807B3EC
.L0807B3CA:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0807B3EA
.L0807B3D2:
	cmp	r2, #0
	beq	.L0807B3E2
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807B3E2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0807B3D2
.L0807B3EA:
	adds	r5, r2, #0
.L0807B3EC:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0807B3FC
.L0807B3F6:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0807B3F6
.L0807B3FC:
	cmp	r1, #0
	beq	.L0807B406
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0807B406:
	ldr	r0, [sp, #0x6c]
	add	r0, sb
	ldr	r7, [sp, #0x6c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807B412:
	movs	r5, #0
	ldr	r0, [sp, #0x4c]
	adds	r0, #1
	lsls	r7, r0, #6
	movs	r4, #0x26
	movs	r0, #0xf8
	lsls	r0, r0, #1
	lsls	r6, r0, #0x10
	b	.L0807B444
.L0807B424:
	mov	r1, r8
	ldr	r0, [r1, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r7
	adds	r0, r0, r4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r6, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r5, #1
.L0807B444:
	mov	r0, r8
	ldr	r1, [sp, #0x50]
	bl	func_0807B498
	cmp	r5, r0
	blo	.L0807B424
	ldr	r2, [sp, #0x5c]
	str	r2, [sp, #0x4c]
	ldr	r3, [sp, #0x58]
	str	r3, [sp, #0x54]
	mov	r4, r8
	ldr	r3, [r4, #8]
.L0807B45C:
	movs	r5, #0x82
	lsls	r5, r5, #3
	adds	r0, r3, r5
	bl	func_0800C550
	ldr	r7, [sp, #0x54]
	cmp	r7, r0
	bhs	.L0807B480
	lsls	r0, r7, #3
	ldr	r1, [pc, #0x24]
	add	r1, r8
	adds	r1, r1, r0
	ldr	r1, [r1]
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	beq	.L0807B480
	b	.L0807AF9A
.L0807B480:
	ldr	r0, [sp, #0x4c]
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000006AC
	.size func_0807AF54, .-func_0807AF54

@ ------------------------------------------------------------
@ func_0807B498  @ ROM 0x07B498  (42 bytes, 19 ins)  [Stan: func_0807B8F4 @ 0807B8F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807B498
	.type func_0807B498, %function
func_0807B498:
	push	{lr}
	sub	sp, #8
	adds	r0, r1, #0
	movs	r1, #0xa
	str	r1, [sp]
	bl	func_0809AC60
	movs	r1, #0x19
	bl	func_080D0692
	str	r0, [sp, #4]
	add	r2, sp, #4
	ldr	r1, [sp]
	mov	r3, sp
	cmp	r1, r0
	bls	.L0807B4BA
	adds	r3, r2, #0
.L0807B4BA:
	ldr	r0, [r3]
	add	sp, #8
	pop	{r1}
	bx	r1
	.size func_0807B498, .-func_0807B498

@ ------------------------------------------------------------
@ func_0807B4C4  @ ROM 0x07B4C4  (1340 bytes, 50 ins)  [Stan: func_0807B920 @ 0807B920]
@   refs: 0x0807B52C, 0x080FD0D0, 0x080FD0EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807B4C4
	.type func_0807B4C4, %function
func_0807B4C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	mov	r8, r0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x40]
	mov	r1, sp
	adds	r0, r0, r2
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r5, [pc, #0x38]
	add	r5, r8
	ldr	r6, [pc, #0x38]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x7f
	bls	.L0807B4FA
	movs	r4, #0x7f
.L0807B4FA:
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r5, r4
	movs	r0, #0
	strb	r0, [r1]
	ldr	r0, [sp, #0x10]
	cmp	r0, #4
	bls	.L0807B512
	b	.L0807B9F0
.L0807B512:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080FD0EC
	.word	0x00002234
	.word	0x080FD0D0
	.word	0x0807B52C
	.word	0x0807B540
	.word	0x0807B554
	.word	0x0807B56A
	.word	0x0807B56A
	.word	0x0807B574
	.word	0x9900AC0A
	.word	0xF7921C20
	.word	0x1C20FCF3
	.word	0xFD32F792
	.word	0xE00B1C01
	.word	0x3429466C
	.word	0x1C209900
	.word	0xFAD6F792
	.word	0xF7921C20
	.word	0x1C01FB03
	.word	0x9903E000
	.word	0xF04E4640
	.word	0xE23DFF45
	.word	0x68A04644
	.word	0x00C92182
	.word	0x69221840
	.word	0x491400D2
	.word	0x18894441
	.word	0xF7916809
	.word	0x4682F973
	.word	0xFCD8F01F
	.word	0x0E000600
	.word	0x28004681
	.word	0x4C0ED020
	.word	0x4F0E4444
	.word	0xF0571C20
	.word	0x1826FEC3
	.word	0x1A0D217F
	.word	0xD0552D00
	.word	0xF0571C38
	.word	0x1C04FEBB
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFDC0F057
	.word	0x20001931
	.word	0xE0457008
	.word	0x000006AC
	.word	0x00002234
	.word	0x080FD154
	.word	0xF01F4650
	.word	0x0600FCAB
	.word	0x2F000E07
	.word	0x4C0DD01E
	.word	0x4F0D4444
	.word	0xF0571C20
	.word	0x1826FE9B
	.word	0x1A0D217F
	.word	0xD02D2D00
	.word	0xF0571C38
	.word	0x1C04FE93
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFD98F057
	.word	0x464A1930
	.word	0xE01D7002
	.word	0x00002234
	.word	0x080FD16C
	.word	0x44444C42
	.word	0x46994B42
	.word	0xF0571C20
	.word	0x1826FE7B
	.word	0x1A0D217F
	.word	0xD00D2D00
	.word	0xF0574648
	.word	0x1C04FE73
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224649
	.word	0xFD78F057
	.word	0x70071930
	.word	0xF01F4650
	.word	0x2178FAF9
	.word	0xF813F055
	.word	0x2E091C06
	.word	0x4C31DC1A
	.word	0x48324444
	.word	0x1C204681
	.word	0xFE58F057
	.word	0x217F1827
	.word	0x2D001A0D
	.word	0x4648D00E
	.word	0xFE50F057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46491C38
	.word	0xF0571C22
	.word	0x1939FD55
	.word	0x70082000
	.word	0x1C30AC05
	.word	0x22001C21
	.word	0xF96CF7D3
	.word	0x44464E20
	.word	0xF0571C30
	.word	0x1837FE39
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF057A805
	.word	0x1C04FE31
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xFD36F057
	.word	0x20001939
	.word	0x4F177008
	.word	0xF0571C30
	.word	0x1836FE21
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF0571C38
	.word	0x1C04FE19
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFD1EF057
	.word	0x20001931
	.word	0x46507008
	.word	0xFA9EF01F
	.word	0x46411C04
	.word	0x7C416888
	.word	0x302A4668
	.word	0x1C067001
	.word	0xD80B2C1D
	.word	0x24001C25
	.word	0x0000E012
	.word	0x00002234
	.word	0x080FD184
	.word	0x080FD19C
	.word	0x080FD1A0
	.word	0x211E1C20
	.word	0xFFDBF054
	.word	0x1C201C05
	.word	0xF054211E
	.word	0x1C04FF9C
	.word	0x06417830
	.word	0x1C2A0EC9
	.word	0x1A8B3A1E
	.word	0xD8012B1D
	.word	0xE0003401
	.word	0x07803B1E
	.word	0x21040F80
	.word	0x1B004249
	.word	0x40102203
	.word	0x40117832
	.word	0x201F4301
	.word	0x009A4003
	.word	0x4240207D
	.word	0x43114001
	.word	0x468A7031
	.word	0x0F8E0789
	.word	0xD0292E01
	.word	0xDC022E01
	.word	0xD0052E00
	.word	0x2E02E04E
	.word	0x2E03D02A
	.word	0xE049D030
	.word	0x44444C0D
	.word	0x46914A0D
	.word	0xF0571C20
	.word	0x1827FDB7
	.word	0x1A0D217F
	.word	0xD03D2D00
	.word	0xF0574648
	.word	0x1C04FDAF
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C224649
	.word	0xFCB4F057
	.word	0x70061938
	.word	0x0000E02E
	.word	0x00002234
	.word	0x080FD1B8
	.word	0x44444C01
	.word	0xE00E4F01
	.word	0x00002234
	.word	0x080FD1BC
	.word	0x44444C01
	.word	0xE0064F01
	.word	0x00002234
	.word	0x080FD1C0
	.word	0x44444C7A
	.word	0x1C204F7A
	.word	0xFD88F057
	.word	0x217F1826
	.word	0x2D001A0D
	.word	0x1C38D00E
	.word	0xFD80F057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF0571C22
	.word	0x1931FC85
	.word	0x70082000
	.word	0x06584653
	.word	0x1C460EC0
	.word	0xDC192E09
	.word	0x44444C6A
	.word	0x1C204F6B
	.word	0xFD68F057
	.word	0x217F1826
	.word	0x2D001A0D
	.word	0x1C38D00E
	.word	0xFD60F057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF0571C22
	.word	0x1931FC65
	.word	0x70082000
	.word	0x06604654
	.word	0x30010EC0
	.word	0x2200A905
	.word	0xF87AF7D3
	.word	0x44464E59
	.word	0x4681485A
	.word	0xF0571C30
	.word	0x1837FD45
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF0574648
	.word	0x1C04FD3D
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C224649
	.word	0xFC42F057
	.word	0x20001939
	.word	0x1C307008
	.word	0xFD2EF057
	.word	0x217F1837
	.word	0x2D001A0D
	.word	0xA805D00E
	.word	0xFD26F057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0xA9051C38
	.word	0xF0571C22
	.word	0x1939FC2B
	.word	0x70082000
	.word	0x1C304F43
	.word	0xFD16F057
	.word	0x217F1836
	.word	0x2D001A0D
	.word	0x1C38D00E
	.word	0xFD0EF057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF0571C22
	.word	0x1931FC13
	.word	0x70082000
	.word	0x69084641
	.word	0x21D600C0
	.word	0x444100C9
	.word	0x680E1809
	.word	0x42864834
	.word	0x4C2FDC1A
	.word	0x4A304444
	.word	0x1C204691
	.word	0xFCF0F057
	.word	0x217F1827
	.word	0x2D001A0D
	.word	0x4648D00E
	.word	0xFCE8F057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46491C38
	.word	0xF0571C22
	.word	0x1939FBED
	.word	0x70082000
	.word	0x1C30AC05
	.word	0x22001C21
	.word	0xF804F7D3
	.word	0x44464E1E
	.word	0xF0571C30
	.word	0x1837FCD1
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF0571C20
	.word	0x1C04FCC9
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xFBCEF057
	.word	0x20001939
	.word	0x4F177008
	.word	0xF0571C30
	.word	0x1836FCB9
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF0571C38
	.word	0x1C04FCB1
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFBB6F057
	.word	0x20001931
	.word	0x49067008
	.word	0x46404441
	.word	0xFD06F04E
.L0807B9F0:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00002234
	.word	0x080FD1C4
	.word	0x080FD19C
	.word	0x080FD1C8
	.word	0x000003E7
	.word	0x080FD1E0
	.size func_0807B4C4, .-func_0807B4C4

@ ------------------------------------------------------------
@ func_0807BA18  @ ROM 0x07BA18  (84 bytes, 20 ins)  [Stan: func_0807BE74 @ 0807BE74]
@   refs: 0x0807BA40
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807BA18
	.type func_0807BA18, %function
func_0807BA18:
	push	{r4, lr}
	ldr	r0, [r0, #8]
	movs	r2, #0x82
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800C874
	movs	r4, #0xfa
	lsls	r4, r4, #1
	bl	func_0809AF70
	cmp	r0, #4
	bhi	.L0807BA64
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0807BA40
	.word	0x0807BA54
	.word	0x0807BA54
	.word	0x0807BA54
	.word	0x0807BA5A
	.word	0x0807BA60
	.word	0x006424FA
	.word	0x24FAE004
	.word	0xE00100A4
	.word	0x00E424FA
.L0807BA64:
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0807BA18, .-func_0807BA18

@ ------------------------------------------------------------
@ func_0807BA6C  @ ROM 0x07BA6C  (716 bytes, 333 ins)  [Stan: func_0807BEC8 @ 0807BEC8]
@   refs: 0x080E4FC0, 0x080FD0EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807BA6C
	.type func_0807BA6C, %function
func_0807BA6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa4
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807BAA4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807BA9E
	movs	r0, #0
	str	r0, [r2]
.L0807BA9E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807BAA4:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807BAC4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807BABE
	movs	r0, #1
	str	r0, [r2]
.L0807BABE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807BAC4:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807BAE4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807BADE
	movs	r0, #2
	str	r0, [r2]
.L0807BADE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807BAE4:
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807BB04
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807BAFE
	movs	r0, #3
	str	r0, [r2]
.L0807BAFE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807BB04:
	movs	r5, #0
	mov	sb, r5
	mov	r6, sp
	adds	r6, #0x6c
	str	r6, [sp, #0x98]
	mov	r0, sp
	adds	r0, #0x20
	str	r0, [sp, #0x9c]
.L0807BB14:
	mov	r2, sb
	lsls	r1, r2, #2
	add	r1, sb
	lsls	r1, r1, #2
	ldr	r2, [pc, #0xb0]
	add	r0, sp, #0xc
	adds	r1, r1, r2
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldm	r1!, {r2, r6}
	stm	r0!, {r2, r6}
	mov	r3, sb
	lsls	r0, r3, #1
	adds	r4, r0, r3
	lsls	r0, r4, #6
	add	r0, sb
	lsls	r5, r0, #2
	adds	r1, r5, r7
	movs	r6, #0xe2
	lsls	r6, r6, #3
	adds	r1, r1, r6
	add	r0, sp, #0x6c
	movs	r2, #0xc
	strh	r2, [r0]
	movs	r6, #2
	ldr	r3, [sp, #0x98]
	strh	r6, [r3, #2]
	ldr	r0, [sp, #0x6c]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	mov	r0, sb
	cmp	r0, #1
	bls	.L0807BB7C
	adds	r1, r5, r7
	ldr	r2, [sp, #0x10]
	add	r0, sp, #0x70
	movs	r3, #0xc
	strh	r3, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x70]
	ldr	r6, [pc, #0x68]
	adds	r1, r1, r6
	str	r2, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
.L0807BB7C:
	lsls	r4, r4, #3
	adds	r4, #0xd0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r1, r5, r7
	movs	r5, #0xe2
	lsls	r5, r5, #3
	adds	r1, r1, r5
	adds	r1, #4
	adds	r6, r0, #0
	lsls	r4, r4, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r4, r4, r0
	add	r0, sp, #0x20
	adds	r2, r4, #0
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F14
	ldr	r1, [sp, #0x9c]
	str	r1, [sp, #0x8c]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0807BBD8
	cmp	r1, #0
	beq	.L0807BBC2
	adds	r0, r1, #0
	ldr	r1, [sp, #0x8c]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807BBC2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r5, #1
	add	sb, r5
	b	.L0807BCA6
	.word	0xD0EC0000
	.word	0x0714080F
	.byte	0x00
	.byte	0x00
.L0807BBD8:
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
	bhs	.L0807BBF0
	adds	r0, r1, #0
.L0807BBF0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807BC0E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0807BC12
	mov	r0, sl
	bl	func_080D3378
	b	.L0807BC12
.L0807BC0E:
	movs	r0, #0
	mov	sl, r0
.L0807BC12:
	adds	r5, r0, #0
	str	r5, [sp, #0xa0]
	ldr	r2, [r6]
	mov	ip, r5
	movs	r1, #1
	add	sb, r1
	cmp	r2, r8
	beq	.L0807BC3E
.L0807BC22:
	mov	r3, ip
	cmp	r3, #0
	beq	.L0807BC34
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807BC34:
	adds	r2, #0x10
	movs	r4, #0x10
	add	ip, r4
	cmp	r2, r8
	bne	.L0807BC22
.L0807BC3E:
	mov	r5, ip
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L0807BC5A
	cmp	r5, #0
	beq	.L0807BC56
	adds	r0, r5, #0
	ldr	r1, [sp, #0x8c]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807BC56:
	adds	r5, #0x10
	b	.L0807BC82
.L0807BC5A:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0807BC80
.L0807BC62:
	cmp	r2, #0
	beq	.L0807BC72
	adds	r0, r2, #0
	ldr	r1, [sp, #0x8c]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807BC72:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0807BC62
.L0807BC80:
	adds	r5, r2, #0
.L0807BC82:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0807BC92
.L0807BC8C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0807BC8C
.L0807BC92:
	cmp	r0, #0
	beq	.L0807BC9A
	bl	func_080CFAE4
.L0807BC9A:
	ldr	r0, [sp, #0xa0]
	add	r0, sl
	ldr	r1, [sp, #0xa0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L0807BCA6:
	mov	r2, sb
	cmp	r2, #4
	bhi	.L0807BCAE
	b	.L0807BB14
.L0807BCAE:
	adds	r0, r7, #0
	bl	func_0807AD2C
	adds	r5, r0, #0
	ldr	r0, [r7, #0x1c]
	movs	r3, #0xc
	ldrsh	r1, [r7, r3]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	adds	r1, r5, #0
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	movs	r4, #0xaa
	lsls	r4, r4, #2
	adds	r0, r0, r4
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_0807B4C4
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x64]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0xc]
	ldr	r1, [pc, #0x58]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0xc]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r5, #0
	str	r5, [sp, #0x90]
	.size func_0807BA6C, .-func_0807BA6C

@ ------------------------------------------------------------
@ func_0807BD38  @ ROM 0x07BD38  (88 bytes, 38 ins)  [Stan: sub_0807C194 @ 0807C194]
@   refs: 0x0807BD98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807BD38
	.type func_0807BD38, %function
func_0807BD38:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r3, [sp, #0xc]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0807BD54
	bl	func_0807CBBC
.L0807BD54:
	ldr	r6, [sp, #0x90]
	cmp	r6, #0
	beq	.L0807BD78
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #1
	rsbs	r0, r0, #0
	bl	func_0807CBC6
	movs	r0, r0
	ldr	r7, [pc, #0x300]
	lsrs	r6, r1, #0x20
	lsrs	r1, r1, #2
	movs	r0, r0
.L0807BD78:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0xa
	bls	.L0807BD86
	bl	func_0807CBBC
.L0807BD86:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x000006A4
	.word	0x0807BD98
	.word	0x0807BDC4
	.word	0x0807C570
	.word	0x0807C6C8
	.word	0x0807C8B8
	.word	0x0807C9B0
	.word	0x0807C9E0
	.word	0x0807CA10
	.word	0x0807CA3C
	.word	0x0807CAAC
	.word	0x0807CB54
	.word	0x0807CB94
	.word	0x69396978
	.word	0xD0084288
	.word	0x19C00088
	.word	0x009222AA
	.word	0x68011880
	.word	0xF7FF1C38
	.word	0x6938FB73
	.word	0x23A96178
	.word	0x18FC009B
	.word	0x1C386821
	.word	0xFE1EF04C
	.word	0x19784D11
	.word	0x28007800
	.word	0xE389D100
	.word	0x6938AD04
	.word	0x30040080
	.word	0x68031820
	.word	0x18C90099
	.word	0x4A0B0089
	.word	0x18891C28
	.word	0xC054C954
	.word	0xC044C944
	.word	0xD1002B01
	.word	0x2B01E102
	.word	0x2B02D30C
	.word	0xE259D100
	.word	0xD1002B03
	.word	0xF000E2B6
	.word	0x0000FEC3
	.word	0x000006A1
	.word	0x080FD0EC
	.word	0x4C0C68BB
	.word	0x68011918
	.word	0x68A82200
	.word	0xD2004281
	.word	0x46922201
	.word	0xD0132A00
	.word	0x1C384907
	.word	0xFAA8F04E
	.word	0x00AD25D2
	.word	0x210E1978
	.word	0xFEB8F7D4
	.word	0x19B94E03
	.word	0xFE15F000
	.word	0x00001AA8
	.word	0x080FD1E4
	.word	0x000006A4
	.word	0x00C92182
	.word	0xF7901858
	.word	0x4905FB5F
	.word	0xD90D4288
	.word	0x1C384904
	.word	0xFA8CF04E
	.word	0x18B94A03
	.word	0xFDFFF000
	.word	0x000003E6
	.word	0x080FD20C
	.word	0x000006A4
	.word	0x238268B8
	.word	0x18C000DB
	.word	0xFB48F790
	.word	0x1A094955
	.word	0x4C559125
	.word	0x68A91938
	.word	0x23059A25
	.word	0xF8ECF04E
	.word	0x258268B8
	.word	0x194000ED
	.word	0xFB38F790
	.word	0x2207A90C
	.word	0xFD56F7D2
	.word	0x9904AD1F
	.word	0xF7921C28
	.word	0x4E4BF823
	.word	0x465019BC
	.word	0x1C287020
	.word	0xF820F792
	.word	0x464D4681
	.word	0xF0571C20
	.word	0x1821FA17
	.word	0x21634688
	.word	0x2E001A0E
	.word	0x1C28D00F
	.word	0xFA0EF057
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0571C2A
	.word	0x4642F913
	.word	0x46531950
	.word	0x4D3B7003
	.word	0x1C2046A9
	.word	0xF9FCF057
	.word	0x46B01826
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0574648
	.word	0x1C05F9F3
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xF8F8F057
	.word	0x19414640
	.word	0x70082000
	.word	0x6800482E
	.word	0x1C204681
	.word	0xF9E0F057
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0574648
	.word	0x1C05F9D7
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xF8DCF057
	.word	0x19514642
	.word	0x70082000
	.word	0xF0571C20
	.word	0x1823F9C7
	.word	0x21634698
	.word	0x2E001A0E
	.word	0xA80CD00F
	.word	0xF9BEF057
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0xA90C4640
	.word	0xF0571C2A
	.word	0x4646F8C3
	.word	0x20001971
	.word	0x48157008
	.word	0x46806800
	.word	0xF0571C20
	.word	0x1826F9AB
	.word	0x1A0D2163
	.word	0xD00E2D00
	.word	0xF0574640
	.word	0x1C04F9A3
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xF8A8F057
	.word	0x20001931
	.word	0x48057008
	.word	0x1C381839
	.word	0xF9F8F04E
	.word	0x0000E152
	.word	0x000003E7
	.word	0x00000684
	.word	0x000022B4
	.word	0x080FD238
	.word	0x08118A10
	.word	0x081189FC
	.word	0x4C0C68BB
	.word	0x68011918
	.word	0x68A82200
	.word	0xD2004281
	.word	0x2A002201
	.word	0x4908D014
	.word	0xF04E1C38
	.word	0x25D2F9B5
	.word	0x197800AD
	.word	0xF7D4210E
	.word	0x4E04FDC5
	.word	0xF00019B9
	.word	0x0000FD22
	.word	0x00001AA8
	.word	0x080FD1E4
	.word	0x000006A4
	.word	0x49082500
	.word	0x214A1858
	.word	0xFC7EF793
	.word	0x68B81C06
	.word	0x19004C05
	.word	0xFDCAF791
	.word	0x28000600
	.word	0x2563D006
	.word	0x0000E01D
	.word	0x00001C38
	.word	0x00001C34
	.word	0x4A1968B8
	.word	0xF7911880
	.word	0x1C01FDA9
	.word	0x307D4668
	.word	0xF7917001
	.word	0x284AFD33
	.word	0x68B8D10B
	.word	0xF7911900
	.word	0x2863FDB9
	.word	0x68B8D005
	.word	0xF7911900
	.word	0x2163FDB3
	.word	0x68B81A0D
	.word	0x009B23E0
	.word	0x214A18C0
	.word	0xF98EF78F
	.word	0x18091971
	.word	0x29009125
	.word	0x4908D114
	.word	0xF04E1C38
	.word	0x24D2F965
	.word	0x193800A4
	.word	0xF7D4210E
	.word	0x4D04FD75
	.word	0xF0001979
	.word	0x0000FCD2
	.word	0x00001C34
	.word	0x080FD240
	.word	0x000006A4
	.word	0x4E6D68B8
	.word	0x99041980
	.word	0xFC64F793
	.word	0x20001C06
	.word	0x68B84680
	.word	0x008921E0
	.word	0x99041840
	.word	0xF996F78F
	.word	0x68B81C04
	.word	0x19404D65
	.word	0xFD70F791
	.word	0x28000600
	.word	0x68B8D115
	.word	0xF7911940
	.word	0x1C01FD57
	.word	0x307E4668
	.word	0xF7917001
	.word	0x2200FCE1
	.word	0x42889904
	.word	0x2201D100
	.word	0xD0042A00
	.word	0x194068B8
	.word	0xFD62F791
	.word	0x46424680
	.word	0x190018B0
	.word	0x2207A909
	.word	0xFC0CF7D2
	.word	0x357F466D
	.word	0x1C289904
	.word	0xFCC6F791
	.word	0x18FC4B51
	.word	0x46B22600
	.word	0x70204650
	.word	0xF7911C28
	.word	0x4681FCC1
	.word	0x1C20464D
	.word	0xF8CAF057
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0571C28
	.word	0x1C05F8C1
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xFFC6F056
	.word	0x19504642
	.word	0x70034653
	.word	0x46A94D40
	.word	0xF0571C20
	.word	0x1826F8AF
	.word	0x216346B0
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xF8A6F057
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0561C2A
	.word	0x4640FFAB
	.word	0x20001941
	.word	0x48347008
	.word	0x46816800
	.word	0xF0571C20
	.word	0x1821F893
	.word	0x21634688
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xF88AF057
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0561C2A
	.word	0x4642FF8F
	.word	0x20001951
	.word	0x1C207008
	.word	0xF87AF057
	.word	0x46981823
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF057A809
	.word	0x1C05F871
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2AA909
	.word	0xFF76F056
	.word	0x19714646
	.word	0x70082000
	.word	0x6800481A
	.word	0x1C204680
	.word	0xF85EF057
	.word	0x21631826
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xF856F057
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C30
	.word	0xF0561C22
	.word	0x1931FF5B
	.word	0x70082000
	.word	0x1839480A
	.word	0xF04E1C38
	.word	0x490CF8AB
	.word	0x99061878
	.word	0x23059A25
	.word	0xFEF8F04D
	.word	0x18B94A09
	.word	0x60082002
	.word	0xFC7EF000
	.word	0x00001C38
	.word	0x00001C34
	.word	0x000022B4
	.word	0x080FD238
	.word	0x08118A10
	.word	0x081189FC
	.word	0x00000684
	.word	0x000006A4
	.word	0x4C0B68BB
	.word	0x68011918
	.word	0x68A82200
	.word	0xD2004281
	.word	0x2A002201
	.word	0x4907D012
	.word	0xF04E1C38
	.word	0x25D2F859
	.word	0x197800AD
	.word	0xF7D4210E
	.word	0x4E03FC69
	.word	0xE3C619B9
	.word	0x00001AA8
	.word	0x080FD1E4
	.word	0x000006A4
	.word	0x00E42482
	.word	0xF7901918
	.word	0x4680F915
	.word	0x190068B8
	.word	0xF970F790
	.word	0x25001C06
	.word	0xE00B2400
	.word	0x218268B8
	.word	0x184000C9
	.word	0xF7901C21
	.word	0x0600F989
	.word	0xD0002800
	.word	0x34013501
	.word	0x228268B8
	.word	0x188000D2
	.word	0xF972F790
	.word	0xD3EB4284
	.word	0x1B984643
	.word	0xD10742A8
	.word	0x1C384902
	.word	0xF820F04E
	.word	0x0000E393
	.word	0x080FD264
	.word	0x1C384907
	.word	0xF818F04E
	.word	0x00AD25D2
	.word	0x210F1978
	.word	0xFC28F7D4
	.word	0x19B94E03
	.word	0x60082003
	.word	0xFC12F000
	.word	0x080FD28C
	.word	0x000006A4
	.word	0x218268B8
	.word	0x184000C9
	.word	0xF986F790
	.word	0x22011C06
	.word	0x21074252
	.word	0x18F84B05
	.word	0x38086002
	.word	0x29003901
	.word	0x2500DAFA
	.word	0x00E42482
	.word	0x0000E003
	.word	0x000006E4
	.word	0x68B83501
	.word	0xF7901900
	.word	0x4285F8BB
	.word	0x2001D210
	.word	0x42864240
	.word	0x42B5D001
	.word	0x68B8D0F2
	.word	0x1C291900
	.word	0xFA40F790
	.word	0xD0EB2800
	.word	0xF974F01F
	.word	0xD1E72801
	.word	0x248268B8
	.word	0x190000E4
	.word	0xF8A2F790
	.word	0xD1074285
	.word	0x1C384902
	.word	0xFFCCF04D
	.word	0x0000E33F
	.word	0x080FD2B8
	.word	0x197A4D09
	.word	0x00C020DE
	.word	0x68101839
	.word	0x30040080
	.word	0x1A401810
	.word	0x68111080
	.word	0x60111A09
	.word	0x46882100
	.word	0x46A12500
	.word	0x0000E034
	.word	0x000006EC
	.word	0x42402001
	.word	0xD0014286
	.word	0xD02A42B5
	.word	0x444868B8
	.word	0xF7901C29
	.word	0x2800FA09
	.word	0xF01FD023
	.word	0x2801F93D
	.word	0x2204D11F
	.word	0x18F94B24
	.word	0x28076808
	.word	0x0080D808
	.word	0x18083004
	.word	0xD0002800
	.word	0x68086002
	.word	0x60083001
	.word	0x00C44640
	.word	0x1878491D
	.word	0x60051900
	.word	0x1C291C38
	.word	0xFABCF7FF
	.word	0x00D222D6
	.word	0x190918B9
	.word	0x23016008
	.word	0x35014498
	.word	0x444868B8
	.word	0xF84CF790
	.word	0xD3C74285
	.word	0xF7F969F8
	.word	0x1C38FAB7
	.word	0xFD46F7FE
	.word	0x24001C05
	.word	0x26C981BC
	.word	0x19B900F6
	.word	0x60082028
	.word	0x220C69F8
	.word	0xF7F95EB9
	.word	0x69F8FA99
	.word	0x31081C29
	.word	0x140904C9
	.word	0xFAC8F7F9
	.word	0x2001613C
	.word	0x61784240
	.word	0x18F94B04
	.word	0x60082001
	.word	0x0000E35C
	.word	0x000006EC
	.word	0x000006AC
	.word	0x000006A4
	.word	0xF78C1C38
	.word	0x2102F9DF
	.word	0x28004008
	.word	0xE34DD100
	.word	0x00E424D5
	.word	0x78001938
	.word	0xD00D2800
	.word	0x1C384905
	.word	0xFF3EF04D
	.word	0x00AD25D2
	.word	0x210E1978
	.word	0xFB4EF7D4
	.word	0x0000E00C
	.word	0x080FD2E0
	.word	0x1C384907
	.word	0xFF30F04D
	.word	0x00B626D2
	.word	0x211119B8
	.word	0xFB40F7D4
	.word	0x18394803
	.word	0x60082009
	.word	0x0000E32A
	.word	0x080FD2F4
	.word	0x000006A4
	.word	0x69396978
	.word	0xD0084288
	.word	0x19C00088
	.word	0x00C921DE
	.word	0x68011840
	.word	0xF7FE1C38
	.word	0x6938FF9D
	.word	0x4A336178
	.word	0x680118B8
	.word	0xF04C1C38
	.word	0x4B31FA49
	.word	0x780418F8
	.word	0xD0692C00
	.word	0x197C4D2F
	.word	0x46B22600
	.word	0x70204650
	.word	0x00C96939
	.word	0x00D222D6
	.word	0x184018B8
	.word	0xAB096800
	.word	0x46414698
	.word	0xF7D22200
	.word	0x1C20F9E1
	.word	0xFEB0F056
	.word	0x46A91825
	.word	0x1A0E217F
	.word	0xD00F2E00
	.word	0xF0564640
	.word	0x1C05FEA7
	.word	0xD90042B5
	.word	0x46481C35
	.word	0x1C2A4641
	.word	0xFDACF056
	.word	0x1970464E
	.word	0x70014651
	.word	0x46904A1A
	.word	0xF0561C20
	.word	0x1826FE95
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF0564640
	.word	0x1C04FE8D
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xFD92F056
	.word	0x20001931
	.word	0x4B0D7008
	.word	0x25D218F9
	.word	0x197C00AD
	.word	0x4B0D4A0C
	.word	0x90002000
	.word	0x90029001
	.word	0xF7D41C20
	.word	0x1C20FAB9
	.word	0xF7D4210F
	.word	0x4E08FAC5
	.word	0x200819B9
	.word	0xE2AF6008
	.word	0x000006EC
	.word	0x000006A1
	.word	0x00002234
	.word	0x080FD308
	.word	0x080FD31C
	.word	0x080FD324
	.word	0x000006A4
	.word	0x18784911
	.word	0x28007800
	.word	0xE29BD100
	.word	0xF7F969F8
	.word	0x1C38F9D3
	.word	0xFB4EF7FE
	.word	0x81BC1C05
	.word	0x00D222C9
	.word	0x202818B9
	.word	0x69F86008
	.word	0x5EF9230C
	.word	0xF9B6F7F9
	.word	0x1C2969F8
	.word	0x04C93108
	.word	0xF7F91409
	.word	0x4D03F9E5
	.word	0x60041978
	.word	0xE242613C
	.word	0x000006A3
	.word	0x000006A4
	.word	0xF78C1C38
	.word	0x1C04F903
	.word	0x40042001
	.word	0xD1002C00
	.word	0x4E17E0CE
	.word	0x694119B8
	.word	0xF04D4688
	.word	0xAB04FE0F
	.word	0x009222A9
	.word	0x693818BC
	.word	0x30040080
	.word	0x68001820
	.word	0x18090081
	.word	0x4A0F0089
	.word	0x18891C18
	.word	0xC064C964
	.word	0xC060C960
	.word	0x490C68B8
	.word	0x68991840
	.word	0x434A4642
	.word	0xF01D1C11
	.word	0x1C38FFED
	.word	0xFC28F04B
	.word	0x00806938
	.word	0x18243004
	.word	0x2C006824
	.word	0x2C01D008
	.word	0xE093D01A
	.word	0x00000684
	.word	0x080FD0EC
	.word	0x00001AA8
	.word	0x238268B8
	.word	0x18C000DB
	.word	0xF7904641
	.word	0x4905F811
	.word	0xF04D1C38
	.word	0x24D2FE2B
	.word	0x193800A4
	.word	0xF7D4210E
	.word	0xE07BFA3B
	.word	0x080FD32C
	.word	0x68B82400
	.word	0x19404D0E
	.word	0xFA4EF791
	.word	0x28000600
	.word	0x68BDD018
	.word	0x19AD4E0A
	.word	0xAC20AE09
	.word	0x214A1C20
	.word	0xF9BEF791
	.word	0x1C307821
	.word	0xF7914642
	.word	0x1C28FA13
	.word	0x22021C31
	.word	0xFCD4F056
	.word	0x46802000
	.word	0x0000E026
	.word	0x00001C34
	.word	0x491F68B8
	.word	0xF7911840
	.word	0x1C01FA1B
	.word	0x30814668
	.word	0xF7917001
	.word	0x284AF9A5
	.word	0x68B8D117
	.word	0xF7911940
	.word	0x2863FA2B
	.word	0x68B8D011
	.word	0xF7911940
	.word	0x2163FA25
	.word	0x45A01A0C
	.word	0x4644D200
	.word	0x194068B8
	.word	0xF7911C21
	.word	0x4642FA25
	.word	0x46901B12
	.word	0x46432401
	.word	0xD0252B00
	.word	0x4D0C68B8
	.word	0x214A1940
	.word	0xF7934642
	.word	0x1C02FB4D
	.word	0xD0004590
	.word	0x2A002401
	.word	0x68B8D018
	.word	0x00B626E0
	.word	0x214A1980
	.word	0xFEB0F78E
	.word	0xD0072C00
	.word	0xE0064902
	.word	0x00001C34
	.word	0x00001C38
	.word	0x080FD3A0
	.word	0x1C384902
	.word	0xFDB6F04D
	.word	0x0000E006
	.word	0x080FD418
	.word	0x1C384908
	.word	0xFDAEF04D
	.word	0x008921D2
	.word	0x210F1878
	.word	0xF9BEF7D4
	.word	0x00D222D5
	.word	0x200118B9
	.word	0x4B027008
	.word	0xE11618F9
	.word	0x080FD47C
	.word	0x000006A4
	.word	0xF78C1C38
	.word	0x2102F82B
	.word	0x28004008
	.word	0x4D04D00C
	.word	0xF04D1978
	.word	0x4E03FD3B
	.word	0x600419B8
	.word	0x0000E157
	.word	0x00000684
	.word	0x000006A4
	.word	0x18394804
	.word	0x28007A08
	.word	0xE187D100
	.word	0xF04D1C08
	.word	0xE183FC75
	.word	0x00000684
	.word	0x008921D4
	.word	0x68061878
	.word	0xD0002E03
	.word	0xAB04E17A
	.word	0x00806938
	.word	0x22AA19C0
	.word	0x18800092
	.word	0x00816800
	.word	0x00891809
	.word	0x1C184A2D
	.word	0xC9341889
	.word	0xC930C034
	.word	0x68B8C030
	.word	0x1840492A
	.word	0xF01D6899
	.word	0x1C38FF01
	.word	0xFB3CF04B
	.word	0x2411A90B
	.word	0x4B26880A
	.word	0x40101C18
	.word	0x80084320
	.word	0x784A2590
	.word	0x40101C30
	.word	0x70484328
	.word	0x884A2401
	.word	0x40101C18
	.word	0x80484320
	.word	0x400678C8
	.word	0x70CE432E
	.word	0x40038888
	.word	0x808B4323
	.word	0x2500AC09
	.word	0x22061C20
	.word	0xFC06F056
	.word	0xAD1071A5
	.word	0x20074916
	.word	0x1C289000
	.word	0x23071C22
	.word	0xFEA4F01E
	.word	0x228268B8
	.word	0x188000D2
	.word	0xF78F1C29
	.word	0x1C04FF9D
	.word	0x490F9803
	.word	0x2201300C
	.word	0xF78C2301
	.word	0x1C38FD07
	.word	0xFFE8F78B
	.word	0x99036882
	.word	0xF0566912
	.word	0x4B09FBA5
	.word	0x200A18F9
	.word	0x4D086008
	.word	0x60041978
	.word	0x0000E114
	.word	0x080FD0EC
	.word	0x00001AA8
	.word	0xFFFFFC00
	.word	0x080FD0D0
	.word	0x00000889
	.word	0x000006A4
	.word	0x00002318
	.word	0x1C384909
	.word	0xFCFCF04D
	.word	0x00B626D2
	.word	0x210F19B8
	.word	0xF90CF7D4
	.word	0x00C020D5
	.word	0x20011839
	.word	0x4A037008
	.word	0x200518B9
	.word	0xE0F16008
	.word	0x080FD498
	.word	0x000006A4
	.word	0x009B23D4
	.word	0x680018F8
	.word	0xD0002803
	.word	0x4906E0E6
	.word	0xF04D1C38
	.word	0x24D2FCDD
	.word	0x193800A4
	.word	0xF7D4210E
	.word	0x4D02F8ED
	.word	0xE04A1979
	.word	0x080FD4EC
	.word	0x000006A4
	.word	0x00B626D4
	.word	0x680019B8
	.word	0xD0002803
	.word	0x2001E0CE
	.word	0x61784240
	.word	0x008921D2
	.word	0xF7D41878
	.word	0x4A02F8DD
	.word	0x200018B9
	.word	0xE0C16008
	.word	0x000006A4
	.word	0x009B23D4
	.word	0x680018F8
	.word	0xD0002803
	.word	0x69F8E0B8
	.word	0xFFF0F7F8
	.word	0xF7FE1C38
	.word	0x1C05F96B
	.word	0x81BC2400
	.word	0x00F626C9
	.word	0x202819B9
	.word	0x69F86008
	.word	0x5EB9220C
	.word	0xFFD2F7F8
	.word	0x1C2969F8
	.word	0x04C93108
	.word	0xF7F91409
	.word	0x613CF801
	.word	0x42402001
	.word	0x49076178
	.word	0xF04D1C38
	.word	0x23D2FC91
	.word	0x18F8009B
	.word	0xF7D4210E
	.word	0x4C03F8A1
	.word	0x20061939
	.word	0xE08B6008
	.word	0x080FD4EC
	.word	0x000006A4
	.word	0x00AD25D4
	.word	0x68001978
	.word	0xD0002803
	.word	0x26D2E080
	.word	0x19BC00B6
	.word	0xF7D41C20
	.word	0x1C05F85B
	.word	0xD0022D01
	.word	0xD0332D02
	.word	0x6938E074
	.word	0x19C000C0
	.word	0x18404913
	.word	0x68006841
	.word	0x91229021
	.word	0x4A1168B8
	.word	0x99221880
	.word	0xFD90F01D
	.word	0xF04B1C38
	.word	0x68B8FA3F
	.word	0x00DB2382
	.word	0x992118C0
	.word	0xFEEAF78F
	.word	0x1C38490A
	.word	0xFC52F04D
	.word	0x210F1C20
	.word	0xF864F7D4
	.word	0x19394C07
	.word	0x60082007
	.word	0x00F626D5
	.word	0x700519B8
	.word	0x0000E04A
	.word	0x000006AC
	.word	0x00001AA8
	.word	0x080FD500
	.word	0x000006A4
	.word	0xF7D41C20
	.word	0x4904F855
	.word	0x21011878
	.word	0x20016001
	.word	0x61784240
	.word	0x0000E036
	.word	0x000006A4
	.word	0x009222D4
	.word	0x680018B8
	.word	0xD12D2803
	.word	0x68119A03
	.word	0x43084248
	.word	0xDB272800
	.word	0x93242301
	.word	0x1C104907
	.word	0x2201300C
	.word	0xFC02F78C
	.word	0xF78B1C38
	.word	0x6882FEE3
	.word	0x69129903
	.word	0xFAA0F056
	.word	0x0000E016
	.word	0x00000889
	.word	0x68199B03
	.word	0x43084248
	.word	0xDB0D2800
	.word	0x19384C05
	.word	0x68986804
	.word	0x1C1868C2
	.word	0xF0562103
	.word	0x1C20FA8D
	.word	0x0000E007
	.word	0x00002318
	.word	0xF04C1C38
	.word	0xF7FFFA87
	.word	0xB029F8B9
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_0807BD38, .-func_0807BD38

@ ------------------------------------------------------------
@ func_0807CBD8  @ ROM 0x07CBD8  (60 bytes, 28 ins)  [Stan: func_0807D070 @ 0807D070]
@   refs: 0x080E7028
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807CBD8
	.type func_0807CBD8, %function
func_0807CBD8:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r4, r0, #0
	adds	r5, r1, #0
	mov	r8, r2
	adds	r6, r3, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [r4]
	ldr	r0, [pc, #0x2c]
	bl	func_080005D4
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_0807AC94
	str	r0, [r4, #4]
	ldr	r1, [r5]
	movs	r0, #0
	str	r0, [r5]
	str	r1, [r4, #8]
	str	r6, [r4, #0xc]
	mov	r0, r8
	str	r0, [r4, #0x10]
	adds	r0, r4, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7028
	.word	0x0000231C
	.size func_0807CBD8, .-func_0807CBD8

@ ------------------------------------------------------------
@ func_0807CC1C  @ ROM 0x07CC1C  (60 bytes, 27 ins)
@   refs: 0x080E7028
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807CC1C
	.type func_0807CC1C, %function
func_0807CC1C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0807CC38
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807CC38:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0807CC4A
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807CC4A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7028
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x4680B085
	.word	0x68781C0F
	.word	0xFEFEF7FE
	.word	0x20011C06
	.word	0x42864240
	.word	0x2010D032
	.word	0xFCAAF783
	.word	0x240068BD
	.word	0xA90160BC
	.word	0x693A4689
	.word	0x49122301
	.word	0x94016001
	.word	0x60826045
	.word	0x900060C3
	.word	0xF7832014
	.word	0x9D00FC99
	.word	0x693A9400
	.word	0x490C2303
	.word	0x94026001
	.word	0x60826045
	.word	0x740660C3
	.word	0x91034649
	.word	0x94019004
	.word	0x60084641
	.word	0x29009900
	.word	0x6808D00F
	.word	0x1C086882
	.word	0xF0562103
	.word	0xE008F9FB
	.word	0x080E51E4
	.word	0x080E50A4
	.word	0x200068B9
	.word	0x464060B8
	.word	0x46406001
	.word	0xBC18B005
	.word	0x46A14698
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_0807CC1C, .-func_0807CC1C

@ ------------------------------------------------------------
@ func_0807CCFC  @ ROM 0x07CCFC  (42 bytes, 20 ins)  [Stan: func_0807D194 @ 0807D194]
@   refs: 0x080E7044
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807CCFC
	.type func_0807CCFC, %function
func_0807CCFC:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	strb	r1, [r0]
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E7044
	.word	0x000006A4
	.size func_0807CCFC, .-func_0807CCFC

@ ------------------------------------------------------------
@ func_0807CD30  @ ROM 0x07CD30  (14 bytes, 6 ins)
@   refs: 0x080E7044
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807CD30
	.type func_0807CD30, %function
func_0807CD30:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E7044
	.size func_0807CD30, .-func_0807CD30

@ ------------------------------------------------------------
@ func_0807CD44  @ ROM 0x07CD44  (54 bytes, 24 ins)  [Stan: func_0807D1DC @ 0807D1DC]
@   refs: 0x080FD560
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807CD44
	.type func_0807CD44, %function
func_0807CD44:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r2, [pc, #0x30]
	lsls	r1, r1, #2
	adds	r1, r1, r4
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r1, r1, r0
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, r0, r2
	ldr	r1, [r0]
	mov	r0, sp
	bl	func_0800DB0C
	mov	r0, sp
	bl	func_0800DB6C
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CA3FC
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FD560
	.size func_0807CD44, .-func_0807CD44

@ ------------------------------------------------------------
@ func_0807CD80  @ ROM 0x07CD80  (2844 bytes, 619 ins)  [Stan: func_0807D218 @ 0807D218]
@   refs: 0x0807D298, 0x080E4E68, 0x080E4FC0, 0x080FD560, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807CD80
	.type func_0807CD80, %function
func_0807CD80:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe8
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	ldr	r0, [r7, #8]
	adds	r4, r0, #0
	adds	r4, #0x54
	ldrb	r0, [r0, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r2, r0, #0x1e
	cmp	r2, #1
	beq	.L0807CE92
	cmp	r2, #1
	bgt	.L0807CDB2
	cmp	r2, #0
	beq	.L0807CDBA
	b	.L0807D06E
.L0807CDB2:
	cmp	r2, #2
	bne	.L0807CDB8
	b	.L0807CF74
.L0807CDB8:
	b	.L0807D06E
.L0807CDBA:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CDD8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0807CDD2
	str	r2, [r0]
.L0807CDD2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CDD8:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CDF8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CDF2
	movs	r0, #1
	str	r0, [r2]
.L0807CDF2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CDF8:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CE18
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CE12
	movs	r0, #2
	str	r0, [r2]
.L0807CE12:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CE18:
	movs	r5, #0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CE36
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CE36
	movs	r5, #1
.L0807CE36:
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CE52
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CE52
	adds	r5, #1
.L0807CE52:
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CE6E
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CE6E
	adds	r5, #1
.L0807CE6E:
	cmp	r5, #3
	beq	.L0807CE74
	b	.L0807D04E
.L0807CE74:
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bls	.L0807CE82
	b	.L0807D04E
.L0807CE82:
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	bne	.L0807CE8E
	b	.L0807D048
.L0807CE8E:
	str	r5, [r0]
	b	.L0807D048
.L0807CE92:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CEB2
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CEAC
	movs	r0, #4
	str	r0, [r2]
.L0807CEAC:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CEB2:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CED2
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CECC
	movs	r0, #5
	str	r0, [r2]
.L0807CECC:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CED2:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CEF2
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CEEC
	movs	r0, #6
	str	r0, [r2]
.L0807CEEC:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CEF2:
	movs	r5, #0
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CF10
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CF10
	movs	r5, #1
.L0807CF10:
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CF2C
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CF2C
	adds	r5, #1
.L0807CF2C:
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CF48
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CF48
	adds	r5, #1
.L0807CF48:
	cmp	r5, #3
	bne	.L0807CF6C
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CF6C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CF66
	movs	r0, #7
	str	r0, [r2]
.L0807CF66:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CF6C:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	b	.L0807D054
.L0807CF74:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CF94
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CF8E
	movs	r0, #8
	str	r0, [r2]
.L0807CF8E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CF94:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CFB4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CFAE
	movs	r0, #9
	str	r0, [r2]
.L0807CFAE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CFB4:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807CFD4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807CFCE
	movs	r0, #0xa
	str	r0, [r2]
.L0807CFCE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807CFD4:
	movs	r5, #0
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807CFF2
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807CFF2
	movs	r5, #1
.L0807CFF2:
	adds	r0, r4, #0
	movs	r1, #0xb
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807D00E
	adds	r0, r4, #0
	movs	r1, #0xb
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807D00E
	adds	r5, #1
.L0807D00E:
	adds	r0, r4, #0
	movs	r1, #0xc
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807D02A
	adds	r0, r4, #0
	movs	r1, #0xc
	bl	func_0800B120
	cmp	r0, #0x63
	bls	.L0807D02A
	adds	r5, #1
.L0807D02A:
	cmp	r5, #3
	bne	.L0807D04E
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807D04E
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807D048
	movs	r0, #0xb
	str	r0, [r2]
.L0807D048:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807D04E:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
.L0807D054:
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807D06E
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807D068
	movs	r0, #0xc
	str	r0, [r2]
.L0807D068:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807D06E:
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r1, #4
	mov	sl, r1
	add	r6, sp, #0x18
	ldr	r1, [pc, #0x208]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r3, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r3, #4]
	add	r2, sp, #0x88
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0x90
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	movs	r6, #0
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r0, [r0]
	adds	r1, #0x10
	str	r1, [sp, #0xe4]
	cmp	r6, r0
	bhs	.L0807D1CE
	adds	r2, r4, #0
	adds	r2, r7, r2
	str	r2, [sp, #0xd4]
	adds	r3, r7, #0
	adds	r3, #0x20
	str	r3, [sp, #0xd8]
	add	r4, sp, #0xc4
	mov	sb, r4
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r5, r7, r0
	add	r1, sp, #0x4c
	mov	r8, r1
.L0807D0F6:
	add	r1, sp, #8
	mov	r2, sl
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r0, [r5]
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x184]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	add	r2, sp, #0xc4
	str	r0, [r2]
	str	r1, [r2, #4]
	add	r4, sp, #0xc0
	ldr	r1, [r2]
	adds	r0, r4, #0
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB40
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	mov	r0, r8
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	mov	r4, r8
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0xe4]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x80
	ldr	r0, [sp, #0xe4]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L0807D188
	lsls	r0, r0, #4
	adds	r0, #4
	ldr	r4, [sp, #0xd8]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0807D182
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807D182:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L0807D188:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	mov	r0, sl
	lsls	r4, r0, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, sb
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #2
	add	sl, r0
	adds	r5, #4
	adds	r6, #1
	ldr	r1, [sp, #0xd4]
	ldr	r0, [r1]
	cmp	r6, r0
	blo	.L0807D0F6
.L0807D1CE:
	ldr	r0, [r7, #0x1c]
	movs	r2, #0xc
	ldrsh	r1, [r7, r2]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	mov	r1, sl
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r1, [r7, #0x10]
	adds	r0, r7, #0
	bl	func_0807CD44
	adds	r0, r7, #0
	bl	func_08008920
	movs	r1, #0x3f
	ldr	r3, [sp, #0xe4]
	strh	r1, [r3]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x74]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	ldr	r0, [sp, #0xe4]
	str	r4, [r0]
	ldr	r1, [pc, #0x68]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #0xe4]
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
	str	r4, [sp, #0xdc]
.L0807D248:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r0, [sp, #0xe4]
	ldr	r3, [r0]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0807D264
	b	.L0807D870
.L0807D264:
	ldr	r1, [sp, #0xdc]
	cmp	r1, #0
	beq	.L0807D26C
	b	.L0807D87C
.L0807D26C:
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r7, r2
	ldr	r0, [r0]
	cmp	r0, #4
	bls	.L0807D27A
	b	.L0807D870
.L0807D27A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x083ED9FC
	.word	0x080FD560
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0807D298
	.word	0x0807D2AC
	.word	0x0807D608
	.word	0x0807D63C
	.word	0x0807D664
	.word	0x0807D834
	.word	0x69396978
	.word	0xD0024288
	.word	0xF7FF1C38
	.word	0x4B18FD45
	.word	0x780018F8
	.word	0xD1002800
	.word	0x6938E168
	.word	0x19C00080
	.word	0x00A424AA
	.word	0x68001900
	.word	0x491200C0
	.word	0x68411840
	.word	0xAC316800
	.word	0x60616020
	.word	0x90386860
	.word	0x490E68B8
	.word	0x68211840
	.word	0xFB3EF792
	.word	0x68B81C05
	.word	0x009222E0
	.word	0x68211880
	.word	0xF876F78E
	.word	0x68B8182D
	.word	0x19804E07
	.word	0xFC82F790
	.word	0x46A10600
	.word	0xD0092800
	.word	0xE0203563
	.word	0x000006A1
	.word	0x080FD560
	.word	0x00001C38
	.word	0x00001C34
	.word	0x4B3468B8
	.word	0xF79018C0
	.word	0x1C01FC5D
	.word	0x7001A833
	.word	0xFBE8F790
	.word	0x464C2200
	.word	0x42886821
	.word	0x2201D100
	.word	0xD0062A00
	.word	0x198068B8
	.word	0xFC68F790
	.word	0x31631C29
	.word	0x68B81A0D
	.word	0x18404928
	.word	0x6811464A
	.word	0xFB38F792
	.word	0x23004680
	.word	0x68B8469A
	.word	0x00A424E0
	.word	0xA9311900
	.word	0xF78E6809
	.word	0x1C04F869
	.word	0x4E1E68B8
	.word	0xF7901980
	.word	0x0600FC43
	.word	0xD1162800
	.word	0x198068B8
	.word	0xFC2AF790
	.word	0x46681C01
	.word	0x700130CD
	.word	0xFBB4F790
	.word	0x464B2200
	.word	0x42886819
	.word	0x2201D100
	.word	0xD0042A00
	.word	0x198068B8
	.word	0xFC34F790
	.word	0x46404682
	.word	0x19004450
	.word	0x2207A929
	.word	0xFADEF7D1
	.word	0x4C0D68B8
	.word	0x68011900
	.word	0x464B2200
	.word	0x42816858
	.word	0x2201D300
	.word	0xD1002A00
	.word	0x2D00E0C4
	.word	0x4907D110
	.word	0xF04C1C38
	.word	0x24E1FFDD
	.word	0x193900E4
	.word	0xE0F52002
	.word	0x00001C34
	.word	0x00001C38
	.word	0x00001AA8
	.word	0x080FD5C8
	.word	0x18784953
	.word	0x1C2A9938
	.word	0xF04C2305
	.word	0x22E1FE43
	.word	0x18B900D2
	.word	0x60082003
	.word	0x35CE466D
	.word	0x6819464B
	.word	0xF7901C28
	.word	0x484BFB6B
	.word	0x2100183C
	.word	0x4652468A
	.word	0x1C287022
	.word	0xFB66F790
	.word	0x464D4681
	.word	0xF0551C20
	.word	0x1823FF6F
	.word	0x21634698
	.word	0x2E001A0E
	.word	0x1C28D00F
	.word	0xFF66F055
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0551C2A
	.word	0x4641FE6B
	.word	0x46521948
	.word	0x4B3A7002
	.word	0x1C204699
	.word	0xFF54F055
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0554648
	.word	0x1C05FF4B
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xFE50F055
	.word	0x19514642
	.word	0x70082000
	.word	0x6800482D
	.word	0x1C204681
	.word	0xFF38F055
	.word	0x46981823
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0554648
	.word	0x1C05FF2F
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xFE34F055
	.word	0x19414640
	.word	0x70082000
	.word	0xF0551C20
	.word	0x1821FF1F
	.word	0x21634688
	.word	0x2E001A0E
	.word	0xA829D00F
	.word	0xFF16F055
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0xA9294640
	.word	0xF0551C2A
	.word	0x4642FE1B
	.word	0x20001951
	.word	0x48147008
	.word	0x46806800
	.word	0xF0551C20
	.word	0x1826FF03
	.word	0x1A0D2163
	.word	0xD00E2D00
	.word	0xF0554640
	.word	0x1C04FEFB
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xFE00F055
	.word	0x20001931
	.word	0x4B047008
	.word	0x1C3818F9
	.word	0xFF50F04C
	.word	0x0000E047
	.word	0x00000684
	.word	0x000006A4
	.word	0x080FD5F0
	.word	0x08118A10
	.word	0x081189FC
	.word	0x1C384907
	.word	0xFF1AF04C
	.word	0x00A424D2
	.word	0x21461938
	.word	0xFB2AF7D3
	.word	0x00C020E1
	.word	0x20021839
	.word	0x0000E02C
	.word	0x080FD5F8
	.word	0xF78B1C38
	.word	0x2102F99B
	.word	0x28004008
	.word	0x4908D023
	.word	0x78001878
	.word	0xD00F2800
	.word	0x1C384906
	.word	0xFEFCF04C
	.word	0x009222D2
	.word	0x214318B8
	.word	0xFB0CF7D3
	.word	0x0000E00E
	.word	0x0000070C
	.word	0x080FD620
	.word	0x1C38490C
	.word	0xFEECF04C
	.word	0x009B23D2
	.word	0x214618F8
	.word	0xFAFCF7D3
	.word	0x00E424E1
	.word	0x20041939
	.word	0x69386008
	.word	0x21A96178
	.word	0x18780089
	.word	0x1C386801
	.word	0xFA16F04B
	.word	0x0000E136
	.word	0x080FD63C
	.word	0x009222D4
	.word	0x680018B8
	.word	0xD0002803
	.word	0x4908E12C
	.word	0xF04C1C38
	.word	0x23D2FEC9
	.word	0x18F8009B
	.word	0xF7D32143
	.word	0x24E1FAD9
	.word	0x193900E4
	.word	0x60082002
	.word	0x0000E11C
	.word	0x080FD650
	.word	0x008921D4
	.word	0x68001878
	.word	0xD0002803
	.word	0x22D2E112
	.word	0x18B80092
	.word	0xFACAF7D3
	.word	0x00DB23E1
	.word	0x200018F9
	.word	0x38016008
	.word	0xE1056178
	.word	0xF78B1C38
	.word	0x1C04F935
	.word	0x40042001
	.word	0xD1002C00
	.word	0x4C22E0BC
	.word	0x69411938
	.word	0x26014688
	.word	0xFE40F04C
	.word	0x1C386939
	.word	0xFB5CF7FF
	.word	0x00806938
	.word	0x22AA19C0
	.word	0x18800092
	.word	0x00C06800
	.word	0x18404919
	.word	0x68006841
	.word	0x6020AC31
	.word	0x68B86061
	.word	0x18C04B16
	.word	0x46426861
	.word	0x1C11434A
	.word	0xF81EF01D
	.word	0xF04A1C38
	.word	0x68B8FC59
	.word	0x19404D11
	.word	0xFAA4F790
	.word	0x46A10600
	.word	0xD01D2800
	.word	0x4B0D68BD
	.word	0xAE2918ED
	.word	0x34CF466C
	.word	0x68014648
	.word	0xF7901C20
	.word	0x7821FA11
	.word	0x46421C30
	.word	0xFA66F790
	.word	0x1C311C28
	.word	0xF0552202
	.word	0xE05FFD27
	.word	0x00000684
	.word	0x080FD560
	.word	0x00001AA8
	.word	0x00001C34
	.word	0x491268B8
	.word	0xF7901840
	.word	0x1C01FA6B
	.word	0x7001A834
	.word	0xF9F6F790
	.word	0x464B2200
	.word	0x42886819
	.word	0x2201D100
	.word	0xD01C2A00
	.word	0x194068B8
	.word	0xFA76F790
	.word	0x1A0C2163
	.word	0xD90D45A0
	.word	0x194068B8
	.word	0xF7901C21
	.word	0x4640FA77
	.word	0x46801B00
	.word	0xD00A2C00
	.word	0xE0082600
	.word	0x00001C34
	.word	0x194068B8
	.word	0xF7904641
	.word	0x2100FA69
	.word	0x46424688
	.word	0xD0252A00
	.word	0x4B0C68B8
	.word	0x464C18C0
	.word	0xF7926821
	.word	0x1C02FB93
	.word	0xD9004590
	.word	0x2A002600
	.word	0x68B8D018
	.word	0x008921E0
	.word	0x464B1840
	.word	0xF78D6819
	.word	0x2E00FEF5
	.word	0x4902D006
	.word	0x0000E005
	.word	0x00001C38
	.word	0x080FD664
	.word	0x1C384902
	.word	0xFDFCF04C
	.word	0x0000E006
	.word	0x080FD6B0
	.word	0x1C384909
	.word	0xFDF4F04C
	.word	0x00A424D2
	.word	0x21441938
	.word	0xFA04F7D3
	.word	0x00C921E1
	.word	0x21011878
	.word	0x4A036001
	.word	0x700118B8
	.word	0x0000E044
	.word	0x080FD620
	.word	0x0000070C
	.word	0xF78B1C38
	.word	0x2102F86F
	.word	0x28004008
	.word	0x4B06D00E
	.word	0xF04C18F8
	.word	0x21E1FD7F
	.word	0x187800C9
	.word	0x69396004
	.word	0xF7FF1C38
	.word	0xE02BFA97
	.word	0x00000684
	.word	0x18B94A04
	.word	0x28007A08
	.word	0x1C08D024
	.word	0xFCB8F04C
	.word	0x0000E020
	.word	0x00000684
	.word	0x009B23D4
	.word	0x680018F8
	.word	0xD1172803
	.word	0x68229C39
	.word	0x42486811
	.word	0x28004308
	.word	0x2001DB10
	.word	0x49099037
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFD90F78B
	.word	0xF78B1C38
	.word	0x6882F871
	.word	0x69126821
	.word	0xFC2EF055
.L0807D870:
	adds	r0, r7, #0
	bl	func_080C90D0
	b	.L0807D248
	.word	0x00000889
.L0807D87C:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x18]
	add	sp, #0xe8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_0807CD80, .-func_0807CD80

@ ------------------------------------------------------------
@ func_0807D8A0  @ ROM 0x07D8A0  (44 bytes, 20 ins)  [Stan: func_0807DD38 @ 0807DD38]
@   refs: 0x080E7060
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807D8A0
	.type func_0807D8A0, %function
func_0807D8A0:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xe2
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0807CCFC
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7060
	.size func_0807D8A0, .-func_0807D8A0

@ ------------------------------------------------------------
@ func_0807D8D0  @ ROM 0x07D8D0  (60 bytes, 27 ins)  [Stan: func_0807DD68 @ 0807DD68]
@   refs: 0x080E7060
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807D8D0
	.type func_0807D8D0, %function
func_0807D8D0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0807D8EC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807D8EC:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0807D8FE
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807D8FE:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7060
	.size func_0807D8D0, .-func_0807D8D0

@ ------------------------------------------------------------
@ func_0807D910  @ ROM 0x07D910  (28 bytes, 13 ins)  [Stan: func_0807DDA8 @ 0807DDA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807D910
	.type func_0807D910, %function
func_0807D910:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0807CD80
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0807D910, .-func_0807D910

@ ------------------------------------------------------------
@ func_0807D92C  @ ROM 0x07D92C  (44 bytes, 21 ins)  [Stan: func_0807DDC4 @ 0807DDC4]
@   refs: 0x080E7038
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807D92C
	.type func_0807D92C, %function
func_0807D92C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r2, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	str	r5, [r0]
	movs	r2, #0xd5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	movs	r1, #0
	strb	r1, [r0]
	adds	r2, #0x64
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E7038
	.word	0x000006A4
	.size func_0807D92C, .-func_0807D92C

@ ------------------------------------------------------------
@ func_0807D960  @ ROM 0x07D960  (14 bytes, 6 ins)
@   refs: 0x080E7038
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807D960
	.type func_0807D960, %function
func_0807D960:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E7038
	.word	0xB081B510
	.word	0x48091C04
	.word	0x180900C9
	.word	0x46686809
	.word	0xF980F790
	.word	0xF7904668
	.word	0x1C01FA13
	.word	0xF04C1C20
	.word	0xB001FD33
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x080FD708
	.size func_0807D960, .-func_0807D960

@ ------------------------------------------------------------
@ func_0807D9A4  @ ROM 0x07D9A4  (1528 bytes, 636 ins)  [Stan: func_0807DE3C @ 0807DE3C]
@   refs: 0x080E4E68, 0x080E4FC0, 0x080FD5F0, 0x080FD620, 0x080FD708, 0x080FD748, 0x080FD798, 0x080FD7F4 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807D9A4
	.type func_0807D9A4, %function
func_0807D9A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xd8
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	add	r6, sp, #0x18
	ldr	r1, [pc, #0x394]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r5, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r5, #4]
	add	r0, sp, #0x88
	mov	sl, r0
	str	r4, [r0]
	strh	r4, [r0, #4]
	add	r1, sp, #0x90
	mov	sb, r1
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	add	r1, sp, #8
	movs	r0, #0x20
	strh	r0, [r1]
	ldr	r2, [pc, #0x33c]
	adds	r0, r7, r2
	ldr	r0, [r0]
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x338]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	add	r3, sp, #0xc4
	mov	r8, r3
	mov	r4, r8
	str	r0, [r4]
	str	r1, [r4, #4]
	add	r6, sp, #0xa0
	ldr	r1, [r4]
	adds	r0, r6, #0
	bl	func_0800DC88
	adds	r0, r6, #0
	bl	func_0800DCC0
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	add	r4, sp, #0x4c
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xa4
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r4, #0
	ldm	r0!, {r1, r2, r3}
	stm	r5!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r3}
	stm	r5!, {r1, r2, r3}
	ldm	r0!, {r1, r2}
	stm	r5!, {r1, r2}
	mov	r3, sl
	ldr	r0, [r3]
	str	r0, [sp, #0x10]
	mov	r1, sb
	ldr	r0, [r1]
	str	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	mov	sl, r8
	cmp	r0, #0x27
	bhi	.L0807DAB8
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0807DAB2
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807DAB2:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L0807DAB8:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	movs	r4, #4
	lsls	r4, r4, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, sl
	ldr	r0, [r2, #4]
	movs	r6, #0x20
	str	r6, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r5, #0
	str	r5, [sp]
	str	r6, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	adds	r0, r7, #0
	bl	func_08008920
	movs	r1, #0x3f
	add	r3, sp, #0xa0
	strh	r1, [r3]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	str	r5, [r4]
	str	r5, [r4, #4]
	ldr	r0, [pc, #0x250]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0xa0]
	ldr	r1, [pc, #0x244]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0xa0]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
	str	r4, [sp, #0xcc]
	ldr	r1, [pc, #0x218]
	adds	r0, r7, r1
	ldr	r0, [r0]
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x214]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	add	r2, sp, #0xc4
	str	r0, [r2]
	str	r1, [r2, #4]
	mov	r2, sl
	ldr	r2, [r2, #4]
	mov	sb, r2
	movs	r3, #0
	str	r3, [sp, #0xd0]
	mov	r8, r3
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x204]
	adds	r0, r0, r4
	bl	func_0800F75C
	adds	r6, r0, #0
	ldr	r0, [r7, #8]
	movs	r5, #0xfa
	lsls	r5, r5, #1
	adds	r0, r0, r5
	bl	func_0800C028
	cmp	r0, #0
	beq	.L0807DB90
	ldr	r0, [r7, #8]
	adds	r0, r0, r5
	bl	func_0800C028
	mov	r2, sl
	ldr	r1, [r2]
	bl	func_0800B66C
	mov	r8, r0
.L0807DB90:
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x1dc]
	adds	r0, r0, r4
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807DBA4
	movs	r3, #1
	str	r3, [sp, #0xd0]
.L0807DBA4:
	ldr	r0, [sp, #0xd0]
	adds	r2, r6, r0
	add	r2, r8
	ldr	r1, [pc, #0x1c8]
	adds	r0, r7, r1
	mov	r1, sb
	movs	r3, #5
	bl	func_080CA0A4
	movs	r2, #0
	mov	sb, r2
	mov	r8, r2
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x1ac]
	adds	r0, r0, r3
	mov	r2, sl
	ldr	r1, [r2]
	bl	func_0800F78C
	adds	r6, r0, #0
	ldr	r0, [r7, #8]
	adds	r0, r0, r5
	bl	func_0800C028
	cmp	r0, #0
	beq	.L0807DBEA
	ldr	r0, [r7, #8]
	adds	r0, r0, r5
	bl	func_0800C028
	mov	r3, sl
	ldr	r1, [r3]
	bl	func_0800B6C8
	mov	r8, r0
.L0807DBEA:
	ldr	r0, [r7, #8]
	adds	r0, r0, r4
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0807DC28
	ldr	r0, [r7, #8]
	adds	r0, r0, r4
	bl	func_0800F1E4
	cmp	r0, #0
	bne	.L0807DC28
	ldr	r1, [r7, #8]
	adds	r1, r1, r4
	add	r0, sp, #0xa4
	bl	func_0800F1EC
	add	r0, sp, #0xa4
	bl	func_0800DC94
	movs	r2, #0
	mov	r4, sl
	ldr	r1, [r4]
	cmp	r0, r1
	bne	.L0807DC20
	movs	r2, #1
.L0807DC20:
	cmp	r2, #0
	beq	.L0807DC28
	movs	r0, #1
	mov	sb, r0
.L0807DC28:
	mov	r1, sb
	adds	r0, r6, r1
	add	r0, r8
	add	r1, sp, #0xa4
	movs	r2, #7
	bl	func_0804E98C
	add	r5, sp, #0xb4
	mov	r2, sl
	ldr	r1, [r2]
	adds	r0, r5, #0
	bl	func_0800DC88
	movs	r3, #0xd5
	lsls	r3, r3, #3
	adds	r4, r7, r3
	movs	r0, #0
	strb	r0, [r4]
	adds	r0, r5, #0
	bl	func_0800DC98
	mov	sb, r0
	mov	r5, sb
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r1, r4, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r6, r1, r0
	cmp	r6, #0
	beq	.L0807DC88
	adds	r0, r5, #0
	bl	func_080D3330
	adds	r5, r0, #0
	cmp	r5, r6
	bls	.L0807DC76
	adds	r5, r6, #0
.L0807DC76:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_080D314C
	mov	r2, r8
	adds	r0, r2, r5
	movs	r3, #0
	strb	r3, [r0]
.L0807DC88:
	ldr	r0, [pc, #0xec]
	mov	sb, r0
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r1, r4, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r6, r1, r0
	cmp	r6, #0
	beq	.L0807DCBE
	mov	r0, sb
	bl	func_080D3330
	adds	r5, r0, #0
	cmp	r5, r6
	bls	.L0807DCAC
	adds	r5, r6, #0
.L0807DCAC:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_080D314C
	mov	r2, r8
	adds	r1, r2, r5
	movs	r0, #0
	strb	r0, [r1]
.L0807DCBE:
	ldr	r0, [pc, #0xbc]
	ldr	r0, [r0]
	mov	sb, r0
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r3, r4, r0
	mov	r8, r3
	movs	r1, #0x63
	subs	r6, r1, r0
	cmp	r6, #0
	beq	.L0807DCF6
	mov	r0, sb
	bl	func_080D3330
	adds	r5, r0, #0
	cmp	r5, r6
	bls	.L0807DCE4
	adds	r5, r6, #0
.L0807DCE4:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r5
	movs	r0, #0
	strb	r0, [r1]
.L0807DCF6:
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r1, r4, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r6, r1, r0
	cmp	r6, #0
	beq	.L0807DD28
	add	r0, sp, #0xa4
	bl	func_080D3330
	adds	r5, r0, #0
	cmp	r5, r6
	bls	.L0807DD16
	adds	r5, r6, #0
.L0807DD16:
	mov	r0, r8
	add	r1, sp, #0xa4
	adds	r2, r5, #0
	bl	func_080D314C
	mov	r2, r8
	adds	r1, r2, r5
	movs	r0, #0
	strb	r0, [r1]
.L0807DD28:
	ldr	r0, [pc, #0x54]
	ldr	r0, [r0]
	mov	r8, r0
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r6, r4, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0807DD8A
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0807DD4C
	adds	r4, r5, #0
.L0807DD4C:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	b	.L0807DD84
	.word	0x083ED9FC
	.word	0x000006A4
	.word	0x080FD708
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x00001C38
	.word	0x00001C2C
	.word	0x00000684
	.word	0x080FD5F0
	.word	0x08118A10
	.word	0x081189FC
.L0807DD84:
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L0807DD8A:
	movs	r3, #0xd5
	lsls	r3, r3, #3
	adds	r1, r7, r3
	adds	r0, r7, #0
	bl	func_080CA3FC
	mov	r4, sp
	adds	r4, #0xa0
	str	r4, [sp, #0xd4]
	movs	r0, #1
	mov	sb, r0
.L0807DDA0:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r1, [sp, #0xd4]
	ldr	r3, [r1]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0807DDBC
	b	.L0807DF6E
.L0807DDBC:
	ldr	r2, [sp, #0xcc]
	cmp	r2, #0
	beq	.L0807DDC4
	b	.L0807DF7C
.L0807DDC4:
	ldr	r4, [pc, #0xbc]
	adds	r4, r4, r7
	mov	r8, r4
	ldr	r0, [r4]
	cmp	r0, #1
	bne	.L0807DDD2
	b	.L0807DF38
.L0807DDD2:
	cmp	r0, #1
	ble	.L0807DDD8
	b	.L0807DF6E
.L0807DDD8:
	cmp	r0, #0
	beq	.L0807DDDE
	b	.L0807DF6E
.L0807DDDE:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L0807DDEE
	b	.L0807DEF0
.L0807DDEE:
	ldr	r1, [pc, #0x98]
	adds	r0, r7, r1
	ldr	r6, [r0, #0x14]
	movs	r5, #1
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x90]
	adds	r0, r0, r2
	adds	r1, r6, #0
	bl	func_080A048C
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x88]
	adds	r0, r0, r3
	mov	r4, sl
	ldr	r1, [r4, #4]
	muls	r1, r6, r1
	bl	func_0809A6F8
	adds	r0, r7, #0
	bl	func_080C7F74
	ldr	r0, [sp, #0xd0]
	cmp	r0, #0
	beq	.L0807DE48
	subs	r6, r6, r0
	ldr	r5, [r7, #8]
	ldr	r1, [pc, #0x70]
	adds	r5, r5, r1
	add	r4, sp, #0xb8
	mov	r2, sl
	ldr	r1, [r2]
	adds	r0, r4, #0
	bl	func_0800DC88
	ldrb	r1, [r4]
	ldrb	r0, [r4, #1]
	lsls	r0, r0, #8
	orrs	r0, r1
	ldrb	r1, [r4, #2]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	bl	func_0800F390
	movs	r5, #0
.L0807DE48:
	cmp	r6, #0
	beq	.L0807DE68
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x48]
	adds	r0, r0, r1
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	bl	func_0800FD30
	adds	r4, r0, #0
	cmp	r6, r4
	bls	.L0807DE64
	movs	r5, #0
.L0807DE64:
	cmp	r4, #0
	bne	.L0807DEA0
.L0807DE68:
	adds	r0, r7, #0
	ldr	r1, [pc, #0x30]
	bl	func_080CA3B0
	movs	r3, #0xd2
	lsls	r3, r3, #2
	adds	r0, r7, r3
	movs	r1, #0x44
	bl	func_08050BDC
	mov	r4, sb
	mov	r0, r8
	str	r4, [r0]
	b	.L0807DF6E
	.word	0x0000070C
	.word	0x00000684
	.word	0x00001CD4
	.word	0x00001AA8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x080FD620
.L0807DEA0:
	ldr	r0, [r7, #8]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C028
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r4, #0
	bl	func_0800B7F4
	cmp	r5, #0
	beq	.L0807DEC8
	adds	r0, r7, #0
	ldr	r1, [pc, #4]
	bl	func_080CA3B0
	b	.L0807DED0
	.word	0x080FD748
.L0807DEC8:
	adds	r0, r7, #0
	ldr	r1, [pc, #0x1c]
	bl	func_080CA3B0
.L0807DED0:
	movs	r3, #0xd2
	lsls	r3, r3, #2
	adds	r0, r7, r3
	movs	r1, #0x44
	bl	func_08050BDC
	ldr	r4, [pc, #0xc]
	adds	r0, r7, r4
	mov	r1, sb
	str	r1, [r0]
	b	.L0807DF6E
	.word	0xD7980000
	.word	0x070C080F
	.byte	0x00
	.byte	0x00
.L0807DEF0:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807DF20
	adds	r0, r7, #0
	ldr	r1, [pc, #0x18]
	bl	func_080CA3B0
	movs	r2, #0xd2
	lsls	r2, r2, #2
	adds	r0, r7, r2
	movs	r1, #0x46
	bl	func_08050BDC
	mov	r3, sb
	mov	r4, r8
	str	r3, [r4]
	b	.L0807DF6E
	.word	0xD7F40000
	.byte	0x0F
	.byte	0x08
.L0807DF20:
	ldr	r0, [pc, #0x10]
	adds	r1, r7, r0
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	beq	.L0807DF6E
	adds	r0, r1, #0
	bl	func_080CA19C
	b	.L0807DF6E
	.word	0x06840000
	.byte	0x00
	.byte	0x00
.L0807DF38:
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L0807DF6E
	movs	r0, #2
	mov	r2, r8
	str	r0, [r2]
	movs	r4, #1
	str	r4, [sp, #0xcc]
	adds	r0, r3, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x24]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #0xd4]
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L0807DF6E:
	adds	r0, r7, #0
	bl	func_080C90D0
	b	.L0807DDA0
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L0807DF7C:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x18]
	add	sp, #0xd8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_0807D9A4, .-func_0807D9A4

@ ------------------------------------------------------------
@ func_0807DFA0  @ ROM 0x07DFA0  (60 bytes, 28 ins)  [Stan: func_0807E438 @ 0807E438]
@   refs: 0x080E7050
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807DFA0
	.type func_0807DFA0, %function
func_0807DFA0:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r4, r0, #0
	mov	r8, r1
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [r4]
	movs	r0, #0xe2
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_0807D92C
	str	r0, [r4, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7050
	.word	0x1C04B530
	.word	0x480D1C0D
	.word	0x68A16020
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF868F055
	.word	0x29006861
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF0552103
	.word	0x1C20F85F
	.word	0xF7821C29
	.word	0xBC30FBEB
	.word	0x4700BC01
	.word	0x080E7050
	.size func_0807DFA0, .-func_0807DFA0

@ ------------------------------------------------------------
@ func_0807E020  @ ROM 0x07E020  (28 bytes, 13 ins)  [Stan: func_0807E4B8 @ 0807E4B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E020
	.type func_0807E020, %function
func_0807E020:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0807D9A4
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0807E020, .-func_0807E020

@ ------------------------------------------------------------
@ func_0807E03C  @ ROM 0x07E03C  (42 bytes, 20 ins)  [Stan: func_0807E4D4 @ 0807E4D4]
@   refs: 0x080E7070
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E03C
	.type func_0807E03C, %function
func_0807E03C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	strb	r1, [r0]
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E7070
	.word	0x000006A4
	.size func_0807E03C, .-func_0807E03C

@ ------------------------------------------------------------
@ func_0807E070  @ ROM 0x07E070  (14 bytes, 6 ins)  [Stan: func_0807E508 @ 0807E508]
@   refs: 0x080E7070
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E070
	.type func_0807E070, %function
func_0807E070:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E7070
	.size func_0807E070, .-func_0807E070

@ ------------------------------------------------------------
@ func_0807E084  @ ROM 0x07E084  (54 bytes, 24 ins)  [Stan: func_0807E51C @ 0807E51C]
@   refs: 0x080FD810
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E084
	.type func_0807E084, %function
func_0807E084:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r2, [pc, #0x30]
	lsls	r1, r1, #2
	adds	r1, r1, r4
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r1, r1, r0
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, r0, r2
	ldr	r1, [r0]
	mov	r0, sp
	bl	func_0800DC88
	mov	r0, sp
	bl	func_0800DDB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CA3FC
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FD810
	.size func_0807E084, .-func_0807E084

@ ------------------------------------------------------------
@ func_0807E0C0  @ ROM 0x07E0C0  (2232 bytes, 363 ins)  [Stan: func_0807E558 @ 0807E558]
@   refs: 0x0807E3BC, 0x080E4E68, 0x080E4FC0, 0x080FD810, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E0C0
	.type func_0807E0C0, %function
func_0807E0C0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xec
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807E0F8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807E0F2
	movs	r0, #0
	str	r0, [r2]
.L0807E0F2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807E0F8:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807E118
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807E112
	movs	r0, #2
	str	r0, [r2]
.L0807E112:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807E118:
	ldr	r0, [r7, #8]
	adds	r0, #0x54
	movs	r1, #0x32
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807E156
	ldr	r0, [r7, #8]
	adds	r0, #0x54
	movs	r1, #0x32
	bl	func_0800B120
	cmp	r0, #0x31
	bls	.L0807E156
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807E156
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807E150
	movs	r0, #1
	str	r0, [r2]
.L0807E150:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807E156:
	ldr	r0, [r7, #8]
	adds	r0, #0x54
	movs	r1, #0x33
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807E194
	ldr	r0, [r7, #8]
	adds	r0, #0x54
	movs	r1, #0x33
	bl	func_0800B120
	cmp	r0, #0x31
	bls	.L0807E194
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807E194
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807E18E
	movs	r0, #3
	str	r0, [r2]
.L0807E18E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807E194:
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r0, #4
	mov	sl, r0
	add	r6, sp, #0x18
	ldr	r1, [pc, #0x208]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r3, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r3, #4]
	add	r2, sp, #0x88
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0x90
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	movs	r6, #0
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r0, [r0]
	adds	r1, #0x10
	str	r1, [sp, #0xe8]
	cmp	r6, r0
	bhs	.L0807E2F2
	adds	r2, r4, #0
	adds	r2, r7, r2
	str	r2, [sp, #0xcc]
	adds	r3, r7, #0
	adds	r3, #0x20
	str	r3, [sp, #0xd0]
	add	r4, sp, #0xc4
	mov	r8, r4
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r5, r7, r0
	add	r1, sp, #0x4c
	mov	sb, r1
.L0807E21C:
	add	r1, sp, #8
	mov	r2, sl
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r0, [r5]
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x180]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	add	r2, sp, #0xc4
	str	r0, [r2]
	str	r1, [r2, #4]
	ldr	r1, [r2]
	ldr	r0, [sp, #0xe8]
	bl	func_0800DC88
	ldr	r0, [sp, #0xe8]
	bl	func_0800DCC0
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	mov	r0, sb
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	mov	r4, sb
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xa4
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x80
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L0807E2AC
	lsls	r0, r0, #4
	adds	r0, #4
	ldr	r3, [sp, #0xd0]
	adds	r0, r3, r0
	cmp	r0, #0
	beq	.L0807E2A6
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807E2A6:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L0807E2AC:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	mov	r0, sl
	lsls	r4, r0, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, r8
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #2
	add	sl, r0
	adds	r5, #4
	adds	r6, #1
	ldr	r1, [sp, #0xcc]
	ldr	r0, [r1]
	cmp	r6, r0
	blo	.L0807E21C
.L0807E2F2:
	ldr	r0, [r7, #0x1c]
	movs	r2, #0xc
	ldrsh	r1, [r7, r2]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	mov	r1, sl
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r1, [r7, #0x10]
	adds	r0, r7, #0
	bl	func_0807E084
	adds	r0, r7, #0
	bl	func_08008920
	movs	r1, #0x3f
	ldr	r3, [sp, #0xe8]
	strh	r1, [r3]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x74]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	ldr	r0, [sp, #0xe8]
	str	r4, [r0]
	ldr	r1, [pc, #0x68]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #0xe8]
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
	str	r4, [sp, #0xd4]
.L0807E36C:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r0, [sp, #0xe8]
	ldr	r3, [r0]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0807E388
	b	.L0807E94C
.L0807E388:
	ldr	r1, [sp, #0xd4]
	cmp	r1, #0
	beq	.L0807E390
	b	.L0807E958
.L0807E390:
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r7, r2
	ldr	r0, [r0]
	cmp	r0, #4
	bls	.L0807E39E
	b	.L0807E94C
.L0807E39E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x083ED9FC
	.word	0x080FD810
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0807E3BC
	.word	0x0807E3D0
	.word	0x0807E728
	.word	0x0807E75C
	.word	0x0807E784
	.word	0x0807E904
	.word	0x69396978
	.word	0xD0024288
	.word	0xF7FF1C38
	.word	0x4B52FE53
	.word	0x780018F8
	.word	0xD1002800
	.word	0x6938E16C
	.word	0x19C00080
	.word	0x00A424AA
	.word	0x68001900
	.word	0x494C00C0
	.word	0x68411840
	.word	0xAC316800
	.word	0x60616020
	.word	0x90366860
	.word	0x91372100
	.word	0x68B8468A
	.word	0x18804A46
	.word	0xF9A0F791
	.word	0x68B81C06
	.word	0x005B23FA
	.word	0x44484699
	.word	0xFDFEF78D
	.word	0x280046A0
	.word	0x68B8D00A
	.word	0x006424FA
	.word	0xF78D1900
	.word	0x4642FDF5
	.word	0xF78D6811
	.word	0x4682F913
	.word	0x4D3A68B8
	.word	0xF7901940
	.word	0x0600FE8F
	.word	0xD0012800
	.word	0x93372301
	.word	0x19309C37
	.word	0x20004482
	.word	0x21009038
	.word	0x68B89139
	.word	0x18804A30
	.word	0x68194643
	.word	0xF98AF791
	.word	0x68B81C06
	.word	0xF78D4448
	.word	0x2800FDD3
	.word	0x68B8D008
	.word	0xF78D4448
	.word	0x4644FDCD
	.word	0xF78D6821
	.word	0x9039F919
	.word	0x194068B8
	.word	0xFE68F790
	.word	0xAC290600
	.word	0xD1172800
	.word	0x194068B8
	.word	0xFE9AF790
	.word	0xD1112800
	.word	0x194968B9
	.word	0xF7901C20
	.word	0x1C20FE97
	.word	0xFBE8F78F
	.word	0x46432200
	.word	0x42886819
	.word	0x2201D100
	.word	0xD0012A00
	.word	0x90382001
	.word	0x18709938
	.word	0x18809A39
	.word	0x22071C21
	.word	0xFA52F7D0
	.word	0x4B1368B8
	.word	0x680118C0
	.word	0x46442200
	.word	0x42816860
	.word	0x2201D300
	.word	0xD1002A00
	.word	0x4650E0CE
	.word	0xD11B2800
	.word	0x1C38490C
	.word	0xFF50F04B
	.word	0x008921D2
	.word	0x21791878
	.word	0xFB60F7D2
	.word	0x00D222E1
	.word	0x200118B9
	.word	0x0000E0F2
	.word	0x000006A1
	.word	0x080FD810
	.word	0x00001C38
	.word	0x00001C2C
	.word	0x00001AA8
	.word	0x080FD830
	.word	0x18F84B52
	.word	0x46529936
	.word	0xF04B2305
	.word	0x24E1FDAB
	.word	0x193900E4
	.word	0x60082003
	.word	0x4640AD2D
	.word	0x1C286801
	.word	0xFB92F78F
	.word	0x187C494A
	.word	0x46922200
	.word	0x70234653
	.word	0xF78F1C28
	.word	0x4681FB91
	.word	0x1C20464D
	.word	0xFED8F054
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0541C28
	.word	0x1C05FECF
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xFDD4F054
	.word	0x19504642
	.word	0x70034653
	.word	0x46814839
	.word	0xF0541C20
	.word	0x1821FEBD
	.word	0x21634688
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFEB4F054
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0541C2A
	.word	0x4642FDB9
	.word	0x20001951
	.word	0x482D7008
	.word	0x46816800
	.word	0xF0541C20
	.word	0x1823FEA1
	.word	0x21634698
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFE98F054
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0541C2A
	.word	0x4640FD9D
	.word	0x20001941
	.word	0x1C207008
	.word	0xFE88F054
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF054A829
	.word	0x1C05FE7F
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2AA929
	.word	0xFD84F054
	.word	0x19514642
	.word	0x70082000
	.word	0x68004813
	.word	0x1C204680
	.word	0xFE6CF054
	.word	0x21631826
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xFE64F054
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C30
	.word	0xF0541C22
	.word	0x1931FD69
	.word	0x70082000
	.word	0x18F94B03
	.word	0xF04B1C38
	.word	0xE040FEB9
	.word	0x00000684
	.word	0x000006A4
	.word	0x080FD878
	.word	0x08118A10
	.word	0x081189FC
	.word	0x1C384907
	.word	0xFE84F04B
	.word	0x00A424D2
	.word	0x217D1938
	.word	0xFA94F7D2
	.word	0x00C020E1
	.word	0x20011839
	.word	0x0000E026
	.word	0x080FD880
	.word	0xF78A1C38
	.word	0x2102F905
	.word	0x28004008
	.word	0x4905D01D
	.word	0x78001878
	.word	0xD0092800
	.word	0x1C384903
	.word	0xFE66F04B
	.word	0x0000E008
	.word	0x0000070C
	.word	0x080FD8C8
	.word	0x1C38490C
	.word	0xFE5CF04B
	.word	0x009222D2
	.word	0x217918B8
	.word	0xFA6CF7D2
	.word	0x00DB23E1
	.word	0x200418F9
	.word	0x69386008
	.word	0x24A96178
	.word	0x193800A4
	.word	0x1C386801
	.word	0xF986F04A
	.word	0x0000E114
	.word	0x080FD8E4
	.word	0x008921D4
	.word	0x68001878
	.word	0xD0002803
	.word	0x4908E10A
	.word	0xF04B1C38
	.word	0x22D2FE39
	.word	0x18B80092
	.word	0xF7D22179
	.word	0x23E1FA49
	.word	0x18F900DB
	.word	0x60082002
	.word	0x0000E0FA
	.word	0x080FD91C
	.word	0x00A424D4
	.word	0x68001938
	.word	0xD0002803
	.word	0x21D2E0F0
	.word	0x18780089
	.word	0xFA3AF7D2
	.word	0x00D222E1
	.word	0x200018B9
	.word	0x38016008
	.word	0xE0E36178
	.word	0xF78A1C38
	.word	0x1C04F8A5
	.word	0x40042001
	.word	0xD1002C00
	.word	0x4B31E094
	.word	0x694618F8
	.word	0xF04B2501
	.word	0x6939FDB1
	.word	0xF7FF1C38
	.word	0x6938FC6D
	.word	0x19C00080
	.word	0x00A424AA
	.word	0x68001900
	.word	0x492900C0
	.word	0x68411840
	.word	0xAC316800
	.word	0x60616020
	.word	0x492668B8
	.word	0x68611840
	.word	0xF01B4371
	.word	0x1C38FF91
	.word	0xFBCCF049
	.word	0x4A2268B8
	.word	0xF7901880
	.word	0x0600FCC5
	.word	0x280046A0
	.word	0x3E01D014
	.word	0x4B1D68BD
	.word	0xAC2918ED
	.word	0x68014640
	.word	0xF78F1C20
	.word	0x7821FA43
	.word	0x02007860
	.word	0x78A14308
	.word	0x43010409
	.word	0xF7901C28
	.word	0x2500FDBD
	.word	0xD0392E00
	.word	0x491368B8
	.word	0x46421840
	.word	0x1C326811
	.word	0xFA82F791
	.word	0x42A61C04
	.word	0x2500D900
	.word	0xD02B2C00
	.word	0x23FA68B8
	.word	0x18C0005B
	.word	0xFBF2F78D
	.word	0x68114642
	.word	0xF78C1C22
	.word	0x2D00FFD3
	.word	0x4907D010
	.word	0xF04B1C38
	.word	0xE00FFDAB
	.word	0x00000684
	.word	0x080FD810
	.word	0x00001AA8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x080FD930
	.word	0x1C384905
	.word	0xFD9AF04B
	.word	0x009B23D2
	.word	0x217918F8
	.word	0xF9AAF7D2
	.word	0x0000E00C
	.word	0x080FD970
	.word	0x1C384909
	.word	0xFD8CF04B
	.word	0x00A424D2
	.word	0x217A1938
	.word	0xF99CF7D2
	.word	0x00C921E1
	.word	0x21011878
	.word	0x4A036001
	.word	0x700118B8
	.word	0x0000E04A
	.word	0x080FD9B8
	.word	0x0000070C
	.word	0xF78A1C38
	.word	0x2102F807
	.word	0x28004008
	.word	0x4B06D00E
	.word	0xF04B18F8
	.word	0x6939FD17
	.word	0xF7FF1C38
	.word	0x21E1FBD3
	.word	0x187800C9
	.word	0xE0316004
	.word	0x00000684
	.word	0x18B94A04
	.word	0x28007A08
	.word	0x1C08D02A
	.word	0xFC50F04B
	.word	0x0000E026
	.word	0x00000684
	.word	0x009B23D4
	.word	0x680018F8
	.word	0xD11D2803
	.word	0x68229C3A
	.word	0x42486811
	.word	0x0FC14308
	.word	0xD1152900
	.word	0x00DB23E1
	.word	0x600118F8
	.word	0x94352401
	.word	0x1C104909
	.word	0x2201300C
	.word	0xF78A2301
	.word	0x1C38FD23
	.word	0xF804F78A
	.word	0x9B3A6882
	.word	0x69126819
	.word	0xFBC0F054
.L0807E94C:
	adds	r0, r7, #0
	bl	func_080C90D0
	b	.L0807E36C
	.word	0x00000889
.L0807E958:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x18]
	add	sp, #0xec
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_0807E0C0, .-func_0807E0C0

@ ------------------------------------------------------------
@ func_0807E97C  @ ROM 0x07E97C  (44 bytes, 20 ins)  [Stan: func_0807EE14 @ 0807EE14]
@   refs: 0x080E707C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E97C
	.type func_0807E97C, %function
func_0807E97C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xe2
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0807E03C
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E707C
	.size func_0807E97C, .-func_0807E97C

@ ------------------------------------------------------------
@ func_0807E9AC  @ ROM 0x07E9AC  (60 bytes, 27 ins)  [Stan: func_0807EE44 @ 0807EE44]
@   refs: 0x080E707C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E9AC
	.type func_0807E9AC, %function
func_0807E9AC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0807E9C8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807E9C8:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0807E9DA
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807E9DA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E707C
	.size func_0807E9AC, .-func_0807E9AC

@ ------------------------------------------------------------
@ func_0807E9EC  @ ROM 0x07E9EC  (28 bytes, 13 ins)  [Stan: func_0807EE84 @ 0807EE84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807E9EC
	.type func_0807E9EC, %function
func_0807E9EC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0807E0C0
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0807E9EC, .-func_0807E9EC

@ ------------------------------------------------------------
@ func_0807EA08  @ ROM 0x07EA08  (42 bytes, 20 ins)  [Stan: func_0807EEA0 @ 0807EEA0]
@   refs: 0x080E708C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807EA08
	.type func_0807EA08, %function
func_0807EA08:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	str	r1, [r0]
	movs	r2, #0xd5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E708C
	.word	0x000006A4
	.size func_0807EA08, .-func_0807EA08

@ ------------------------------------------------------------
@ func_0807EA3C  @ ROM 0x07EA3C  (34 bytes, 15 ins)  [Stan: func_0807EED4 @ 0807EED4]
@   refs: 0x080E708C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807EA3C
	.type func_0807EA3C, %function
func_0807EA3C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080C7D84
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E708C
	.word	0x000006AC
	.size func_0807EA3C, .-func_0807EA3C

@ ------------------------------------------------------------
@ func_0807EA68  @ ROM 0x07EA68  (16 bytes, 8 ins)  [Stan: func_0807EF00 @ 0807EF00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807EA68
	.type func_0807EA68, %function
func_0807EA68:
	ldr	r2, [pc, #0xc]
	adds	r1, r1, r2
	ldr	r3, [r1]
	movs	r2, #0
	str	r2, [r1]
	str	r3, [r0]
	bx	lr
	movs	r0, r0
	.word	0x000006AC
	.size func_0807EA68, .-func_0807EA68

@ ------------------------------------------------------------
@ func_0807EA7C  @ ROM 0x07EA7C  (124 bytes, 56 ins)  [Stan: func_0807EF14 @ 0807EF14]
@   refs: 0x080FDA54
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807EA7C
	.type func_0807EA7C, %function
func_0807EA7C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldr	r5, [pc, #0x48]
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r2, r4, r0
	ldr	r0, [r4, #0x10]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r1, r5, #0
	adds	r1, #0xc
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L0807EAD4
	lsls	r0, r3, #2
	adds	r0, #4
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r0, r5
	ldr	r1, [r0]
	mov	r0, sp
	bl	func_0800DC88
	mov	r0, sp
	bl	func_0800DDB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CA3FC
	b	.L0807EAF0
	.word	0x080FDA54
.L0807EAD4:
	lsls	r0, r3, #2
	adds	r0, #4
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r1, r5, #0
	adds	r1, #8
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	func_080CA3FC
.L0807EAF0:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0807EA7C, .-func_0807EA7C

@ ------------------------------------------------------------
@ func_0807EAF8  @ ROM 0x07EAF8  (1516 bytes, 668 ins)  [Stan: func_0807EF90 @ 0807EF90]
@   refs: 0x080E4E68, 0x080E4FC0, 0x080FDA54, 0x080FDB50, 0x080FDB74, 0x080FDBAC, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807EAF8
	.type func_0807EAF8, %function
func_0807EAF8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xf4
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EB30
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EB2A
	movs	r0, #0
	str	r0, [r2]
.L0807EB2A:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EB30:
	ldr	r0, [r7, #8]
	ldrb	r0, [r0, #0x12]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x11
	bhi	.L0807EBD6
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EB5C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EB56
	movs	r0, #1
	str	r0, [r2]
.L0807EB56:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EB5C:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EB7C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EB76
	movs	r0, #2
	str	r0, [r2]
.L0807EB76:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EB7C:
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EB9C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EB96
	movs	r0, #3
	str	r0, [r2]
.L0807EB96:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EB9C:
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r1, r7, r5
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EBBC
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EBB6
	movs	r0, #4
	str	r0, [r2]
.L0807EBB6:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EBBC:
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EC36
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EC30
	movs	r0, #5
	b	.L0807EC2E
.L0807EBD6:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EBF6
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EBF0
	movs	r0, #6
	str	r0, [r2]
.L0807EBF0:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EBF6:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EC16
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EC10
	movs	r0, #7
	str	r0, [r2]
.L0807EC10:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EC16:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807EC36
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807EC30
	movs	r0, #8
.L0807EC2E:
	str	r0, [r2]
.L0807EC30:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807EC36:
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r4, #4
	str	r4, [sp, #0xe0]
	add	r6, sp, #0x34
	ldr	r1, [pc, #0xb8]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x64
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x68
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x7c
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
	add	r0, sp, #0x98
	strb	r5, [r0]
	add	r3, sp, #0x9c
	str	r4, [r3]
	strh	r4, [r3, #4]
	add	r2, sp, #0xa4
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0xac
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0xb4
	str	r4, [r0]
	strh	r4, [r0, #4]
	movs	r5, #0
	mov	sb, r5
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r0, r7, r6
	ldr	r0, [r0]
	add	r6, sp, #0xbc
	cmp	sb, r0
	blo	.L0807ECA6
	b	.L0807EDB4
.L0807ECA6:
	add	r0, sp, #0x18
	mov	r8, r0
	movs	r1, #0xa9
	lsls	r1, r1, #2
	adds	r1, r7, r1
	str	r1, [sp, #0xe4]
	mov	sl, r8
	movs	r2, #0xaa
	lsls	r2, r2, #2
	adds	r5, r7, r2
	subs	r3, #0x34
	str	r3, [sp, #0xe8]
.L0807ECBE:
	add	r1, sp, #8
	ldr	r4, [sp, #0xe0]
	lsls	r0, r4, #3
	strh	r0, [r1]
	ldr	r1, [r5]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x30]
	mov	r1, r8
	adds	r0, r0, r2
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, r8
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	bne	.L0807ED04
	ldr	r1, [sp, #0x18]
	adds	r0, r6, #0
	bl	func_0800DC88
	adds	r0, r6, #0
	bl	func_0800DCC0
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	b	.L0807ED06
	.word	0x083ED9FC
	.word	0x080FDA54
.L0807ED04:
	ldr	r1, [sp, #0x18]
.L0807ED06:
	ldr	r0, [sp, #0xe8]
	bl	func_0805E5A4
	ldr	r1, [sp, #0x68]
	ldr	r3, [r1]
	ldr	r4, [sp, #0xe8]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x6c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xc0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xc0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x9c
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldr	r0, [sp, #0xa4]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0xac]
	str	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L0807ED6A
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0807ED64
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807ED64:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L0807ED6A:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	ldr	r3, [sp, #0xe0]
	lsls	r4, r3, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, sl
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0xe0]
	adds	r0, #2
	str	r0, [sp, #0xe0]
	adds	r5, #4
	movs	r1, #1
	add	sb, r1
	ldr	r2, [sp, #0xe4]
	ldr	r0, [r2]
	cmp	sb, r0
	blo	.L0807ECBE
.L0807EDB4:
	ldr	r0, [r7, #0x1c]
	movs	r3, #0xc
	ldrsh	r1, [r7, r3]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	ldr	r1, [sp, #0xe0]
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r1, [r7, #0x10]
	adds	r0, r7, #0
	bl	func_0807EA7C
	adds	r0, r7, #0
	bl	func_08008920
	movs	r1, #0x3f
	strh	r1, [r6]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x78]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [r6]
	ldr	r1, [pc, #0x6c]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r6]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
	str	r4, [sp, #0xec]
	mov	sb, r6
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r5, r7, r5
	str	r5, [sp, #0xf0]
	ldr	r6, [pc, #0x48]
	adds	r6, r6, r7
	mov	r8, r6
.L0807EE38:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	mov	r0, sb
	ldr	r3, [r0]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0807EE54
	b	.L0807F0B6
.L0807EE54:
	ldr	r1, [sp, #0xec]
	cmp	r1, #0
	beq	.L0807EE5C
	b	.L0807F0C4
.L0807EE5C:
	ldr	r2, [pc, #0x20]
	adds	r4, r7, r2
	ldr	r0, [r4]
	cmp	r0, #1
	bne	.L0807EE68
	b	.L0807EFD4
.L0807EE68:
	cmp	r0, #1
	bgt	.L0807EE84
	cmp	r0, #0
	beq	.L0807EE92
	b	.L0807F0B6
	.word	0x4FC00000
	.word	0x0889080E
	.word	0x06AC0000
	.word	0x06A40000
	.byte	0x00
	.byte	0x00
.L0807EE84:
	cmp	r0, #2
	bne	.L0807EE8A
	b	.L0807F006
.L0807EE8A:
	cmp	r0, #3
	bne	.L0807EE90
	b	.L0807F088
.L0807EE90:
	b	.L0807F0B6
.L0807EE92:
	ldr	r0, [r7, #0x14]
	ldr	r1, [r7, #0x10]
	cmp	r0, r1
	beq	.L0807EEA0
	adds	r0, r7, #0
	bl	func_0807EA7C
.L0807EEA0:
	ldr	r3, [pc, #0x80]
	adds	r0, r7, r3
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0807EF98
	add	r3, sp, #0x18
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, #4
	ldr	r5, [sp, #0xf0]
	adds	r0, r5, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x68]
	adds	r1, r3, #0
	adds	r0, r0, r2
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [r7, #8]
	ldr	r6, [pc, #0x58]
	adds	r0, r0, r6
	ldr	r1, [r0]
	movs	r2, #0
	ldr	r0, [r3, #4]
	mov	sl, r3
	cmp	r1, r0
	blo	.L0807EEE4
	movs	r2, #1
.L0807EEE4:
	cmp	r2, #0
	beq	.L0807EF78
	movs	r0, #2
	str	r0, [r4]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r5, r0, #0
	ldr	r0, [pc, #0x38]
	adds	r4, r7, r0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L0807EF02
	bl	func_08000608
.L0807EF02:
	str	r5, [r4]
	mov	r1, sl
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	bne	.L0807EF34
	add	r4, sp, #0xc0
	ldr	r1, [sp, #0x18]
	adds	r0, r4, #0
	bl	func_0800DC88
	adds	r0, r4, #0
	bl	func_0800DCC0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	b	.L0807EF36
	.word	0x06A10000
	.word	0xDA540000
	.word	0x1AA8080F
	.word	0x06AC0000
	.byte	0x00
	.byte	0x00
.L0807EF34:
	ldr	r0, [sp, #0x18]
.L0807EF36:
	str	r0, [r5]
	mov	r2, r8
	ldr	r1, [r2]
	mov	r3, sl
	ldr	r0, [r3, #0x18]
	str	r0, [r1, #4]
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x2c]
	adds	r0, r0, r4
	ldrh	r1, [r1]
	bl	func_0800F4F0
	ldr	r0, [r7, #8]
	subs	r4, #0x54
	adds	r0, r0, r4
	mov	r5, sl
	ldr	r1, [r5, #0x10]
	bl	func_0800E9C4
	ldr	r0, [r7, #8]
	adds	r0, r0, r4
	ldr	r1, [r5, #0x14]
	bl	func_0800EA48
	mov	r6, r8
	ldr	r1, [r6]
	ldr	r0, [r5, #0x10]
	str	r0, [r1, #8]
	ldr	r0, [r5, #0x14]
	str	r0, [r1, #0xc]
	b	.L0807EFBE
	.word	0x00001C2C
.L0807EF78:
	adds	r0, r7, #0
	ldr	r1, [pc, #0x18]
	bl	func_080CA3B0
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	movs	r1, #0x55
	bl	func_08050BDC
	movs	r2, #1
	str	r2, [r4]
	b	.L0807EFBE
	.word	0xDB500000
	.byte	0x0F
	.byte	0x08
.L0807EF98:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807EFBE
	adds	r0, r7, #0
	ldr	r1, [pc, #0x24]
	bl	func_080CA3B0
	movs	r3, #0xd2
	lsls	r3, r3, #2
	adds	r0, r7, r3
	movs	r1, #0x53
	bl	func_08050BDC
	movs	r0, #3
	str	r0, [r4]
.L0807EFBE:
	ldr	r0, [r7, #0x10]
	str	r0, [r7, #0x14]
	ldr	r4, [sp, #0xf0]
	ldr	r1, [r4]
	adds	r0, r7, #0
	bl	func_080C8A2C
	b	.L0807F0B6
	.word	0xDB740000
	.byte	0x0F
	.byte	0x08
.L0807EFD4:
	movs	r5, #0xd4
	lsls	r5, r5, #2
	adds	r0, r7, r5
	ldr	r1, [r0]
	cmp	r1, #3
	bne	.L0807F0B6
	movs	r6, #0xd5
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0807EFF0
	str	r1, [r4]
	b	.L0807F0B6
.L0807EFF0:
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	bl	func_08050BE8
	ldr	r2, [sp, #0xec]
	str	r2, [r4]
	movs	r0, #1
	rsbs	r0, r0, #0
	str	r0, [r7, #0x14]
	b	.L0807F0B6
.L0807F006:
	add	r3, sp, #0x18
	mov	sl, r3
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, #4
	ldr	r5, [sp, #0xf0]
	adds	r0, r5, r0
	ldr	r3, [r0]
	lsls	r0, r3, #3
	subs	r0, r0, r3
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x58]
	mov	r1, sl
	adds	r0, r0, r2
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	cmp	r3, #0
	beq	.L0807F03E
	ldr	r0, [r7, #8]
	ldr	r6, [pc, #0x44]
	adds	r0, r0, r6
	movs	r1, #1
	bl	func_080A0454
.L0807F03E:
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x3c]
	adds	r0, r0, r1
	mov	r2, sl
	ldr	r1, [r2, #4]
	bl	func_0809A6F8
	movs	r3, #0xd5
	lsls	r3, r3, #3
	adds	r0, r7, r3
	movs	r5, #1
	strb	r5, [r0]
	adds	r0, r7, #0
	bl	func_080C7F74
	adds	r0, r7, #0
	ldr	r1, [pc, #0x24]
	bl	func_080CA3B0
	movs	r6, #0xd2
	lsls	r6, r6, #2
	adds	r0, r7, r6
	movs	r1, #0x54
	bl	func_08050BDC
	movs	r0, #1
	str	r0, [r4]
	b	.L0807F0B6
	.word	0xDA540000
	.word	0x1CD4080F
	.word	0x1AA80000
	.word	0xDBAC0000
	.byte	0x0F
	.byte	0x08
.L0807F088:
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L0807F0B6
	movs	r2, #1
	str	r2, [sp, #0xec]
	adds	r0, r3, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x20]
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	mov	r3, sb
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L0807F0B6:
	adds	r0, r7, #0
	bl	func_080C90D0
	b	.L0807EE38
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L0807F0C4:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x34]
	add	sp, #0xf4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_0807EAF8, .-func_0807EAF8

@ ------------------------------------------------------------
@ func_0807F0E8  @ ROM 0x07F0E8  (44 bytes, 20 ins)  [Stan: func_0807F580 @ 0807F580]
@   refs: 0x080E7098
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F0E8
	.type func_0807F0E8, %function
func_0807F0E8:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xd6
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0807EA08
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7098
	.size func_0807F0E8, .-func_0807F0E8

@ ------------------------------------------------------------
@ func_0807F118  @ ROM 0x07F118  (60 bytes, 27 ins)  [Stan: func_0807F5B0 @ 0807F5B0]
@   refs: 0x080E7098
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F118
	.type func_0807F118, %function
func_0807F118:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0807F134
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807F134:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0807F146
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0807F146:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7098
	.size func_0807F118, .-func_0807F118

@ ------------------------------------------------------------
@ func_0807F158  @ ROM 0x07F158  (28 bytes, 13 ins)  [Stan: func_0807F5F0 @ 0807F5F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F158
	.type func_0807F158, %function
func_0807F158:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0807EAF8
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB083B510
	.word	0x68491C04
	.word	0xF7FF4668
	.word	0x9A00FC73
	.word	0x90014668
	.word	0x1C019202
	.word	0x60082000
	.word	0x98006022
	.word	0xFA38F781
	.word	0xB0031C20
	.word	0xBC02BC10
	.word	0x00004708
	.size func_0807F158, .-func_0807F158

@ ------------------------------------------------------------
@ func_0807F1A4  @ ROM 0x07F1A4  (42 bytes, 20 ins)  [Stan: func_0807F63C @ 0807F63C]
@   refs: 0x080E70A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F1A4
	.type func_0807F1A4, %function
func_0807F1A4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	strb	r1, [r0]
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E70A8
	.word	0x000006A4
	.size func_0807F1A4, .-func_0807F1A4

@ ------------------------------------------------------------
@ func_0807F1D8  @ ROM 0x07F1D8  (14 bytes, 6 ins)  [Stan: func_0807F670 @ 0807F670]
@   refs: 0x080E70A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F1D8
	.type func_0807F1D8, %function
func_0807F1D8:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E70A8
	.size func_0807F1D8, .-func_0807F1D8

@ ------------------------------------------------------------
@ func_0807F1EC  @ ROM 0x07F1EC  (96 bytes, 41 ins)  [Stan: func_0807F684 @ 0807F684]
@   refs: 0x080FDBF0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F1EC
	.type func_0807F1EC, %function
func_0807F1EC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	lsls	r1, r1, #2
	adds	r1, r1, r5
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r1, r1, r0
	ldr	r2, [r1]
	movs	r0, #0
	cmp	r2, #2
	bgt	.L0807F206
	movs	r0, #1
.L0807F206:
	cmp	r0, #0
	bne	.L0807F224
	ldr	r0, [pc, #0x14]
	lsls	r1, r2, #3
	adds	r1, r1, r0
	ldr	r1, [r1]
	mov	r0, sp
	bl	func_0800DB0C
	mov	r0, sp
	bl	func_0800DB6C
	b	.L0807F23C
	.word	0x080FDBF0
.L0807F224:
	mov	r4, sp
	adds	r4, #1
	ldr	r1, [pc, #0x20]
	lsls	r0, r2, #3
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DFB4
.L0807F23C:
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_080CA3FC
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080FDBF0
	.size func_0807F1EC, .-func_0807F1EC

@ ------------------------------------------------------------
@ func_0807F250  @ ROM 0x07F250  (476 bytes, 221 ins)  [Stan: func_0807F6E8 @ 0807F6E8]
@   refs: 0x080E4E68, 0x080FDBF0, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F250
	.type func_0807F250, %function
func_0807F250:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xd0
	adds	r7, r0, #0
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r0, #4
	mov	sl, r0
	add	r6, sp, #0x18
	ldr	r1, [pc, #0xe0]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r3, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r3, #4]
	add	r2, sp, #0x88
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0x90
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	adds	r6, r7, #0
	adds	r6, #0x20
	movs	r4, #0x24
	adds	r4, r4, r7
	mov	ip, r4
	ldr	r0, [r7, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r6, r0
	adds	r4, r0, #0
	mov	r5, ip
	adds	r1, r5, #0
	ldr	r2, [r6]
	ldr	r3, [r7, #0x1c]
	cmp	r1, r4
	beq	.L0807F2E0
.L0807F2DA:
	adds	r1, #0x10
	cmp	r1, r4
	bne	.L0807F2DA
.L0807F2E0:
	mov	r1, ip
	subs	r0, r0, r1
	asrs	r0, r0, #4
	subs	r0, r2, r0
	str	r0, [r6]
	adds	r0, r3, #0
	bl	func_08075A30
	movs	r2, #0
	mov	r8, r2
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r8, r0
	blo	.L0807F302
	b	.L0807F416
.L0807F302:
	adds	r4, r3, #0
	adds	r4, r7, r4
	str	r4, [sp, #0xcc]
	add	r5, sp, #0xc4
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r6, r7, r0
	add	r1, sp, #0x4c
	mov	sb, r1
.L0807F314:
	add	r1, sp, #8
	mov	r2, sl
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r2, [r6]
	lsls	r0, r2, #3
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r5]
	str	r1, [r5, #4]
	movs	r0, #0
	cmp	r2, #2
	bgt	.L0807F334
	movs	r0, #1
.L0807F334:
	cmp	r0, #0
	bne	.L0807F354
	add	r4, sp, #0xc0
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB40
	b	.L0807F366
	.word	0xD9FC0000
	.word	0xDBF0083E
	.byte	0x0F
	.byte	0x08
.L0807F354:
	mov	r4, sp
	adds	r4, #0xc1
	ldr	r1, [r5]
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
.L0807F366:
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	mov	r0, sb
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	mov	r4, sb
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xa0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x80
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L0807F3CE
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0807F3C8
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0807F3C8:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L0807F3CE:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	mov	r3, sl
	lsls	r4, r3, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	ldr	r0, [r5, #4]
	movs	r2, #0x20
	str	r2, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r3, #0x20
	str	r3, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r4, #2
	add	sl, r4
	adds	r6, #4
	movs	r0, #1
	add	r8, r0
	ldr	r1, [sp, #0xcc]
	ldr	r0, [r1]
	cmp	r8, r0
	bhs	.L0807F416
	b	.L0807F314
.L0807F416:
	ldr	r0, [pc, #0x14]
	str	r0, [sp, #0x18]
	mov	r0, sl
	add	sp, #0xd0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E68
	.size func_0807F250, .-func_0807F250

@ ------------------------------------------------------------
@ func_0807F430  @ ROM 0x07F430  (820 bytes, 382 ins)  [Stan: func_0807F8C8 @ 0807F8C8]
@   refs: 0x0807F780, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807F430
	.type func_0807F430, %function
func_0807F430:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	adds	r6, r0, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_080C7FC4
	movs	r5, #1
	ldr	r4, [r6, #8]
	movs	r3, #0xc8
	str	r3, [sp, #0x18]
	ldrb	r0, [r4, #0x10]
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
	bls	.L0807F46A
	adds	r0, r2, #0
.L0807F46A:
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0807F47C
	ldrb	r0, [r4, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bgt	.L0807F47C
	movs	r5, #0
.L0807F47C:
	ldr	r0, [r6, #8]
	ldr	r1, [pc, #0x2e4]
	adds	r0, r0, r1
	bl	func_0800E920
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0807F48E
	movs	r5, #0
.L0807F48E:
	cmp	r5, #0
	beq	.L0807F4B2
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r6, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F4B2
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F4AC
	movs	r0, #0
	str	r0, [r2]
.L0807F4AC:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F4B2:
	movs	r5, #1
	ldr	r4, [r6, #8]
	movs	r3, #0xc8
	str	r3, [sp, #0x20]
	ldrb	r0, [r4, #0x10]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #0x24]
	add	r2, sp, #0x24
	add	r0, sp, #0x20
	cmp	r3, r1
	bls	.L0807F4D4
	adds	r0, r2, #0
.L0807F4D4:
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0807F4E6
	ldrb	r0, [r4, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bgt	.L0807F4E6
	movs	r5, #0
.L0807F4E6:
	ldr	r0, [r6, #8]
	ldr	r4, [pc, #0x27c]
	adds	r0, r0, r4
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0807F51A
	ldr	r0, [r6, #8]
	adds	r0, r0, r4
	bl	func_0800F1E4
	cmp	r0, #1
	bne	.L0807F51A
	ldr	r0, [r6, #8]
	adds	r0, r0, r4
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x28
	strb	r1, [r0]
	bl	func_0800DF34
	cmp	r0, #0x5e
	bne	.L0807F51A
	movs	r5, #0
.L0807F51A:
	ldr	r0, [r6, #8]
	ldr	r3, [pc, #0x24c]
	adds	r0, r0, r3
	movs	r1, #0x5e
	bl	func_0800F6F4
	movs	r4, #1
	rsbs	r4, r4, #0
	cmp	r0, r4
	beq	.L0807F530
	movs	r5, #0
.L0807F530:
	ldr	r0, [r6, #8]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C040
	cmp	r0, #0
	beq	.L0807F558
	ldr	r0, [r6, #8]
	movs	r2, #0xfa
	lsls	r2, r2, #1
	adds	r0, r0, r2
	bl	func_0800C040
	movs	r1, #0x5e
	bl	func_0800BA24
	cmp	r0, r4
	beq	.L0807F558
	movs	r5, #0
.L0807F558:
	cmp	r5, #0
	beq	.L0807F57C
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r6, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F57C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F576
	movs	r0, #1
	str	r0, [r2]
.L0807F576:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F57C:
	ldr	r0, [r6, #8]
	movs	r4, #0xfa
	lsls	r4, r4, #1
	adds	r0, r0, r4
	bl	func_0800C040
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r2, r1, #0x1f
	ldr	r0, [r6, #8]
	ldr	r5, [pc, #0x1dc]
	adds	r0, r0, r5
	ldrb	r1, [r0]
	movs	r0, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0807F5A0
	movs	r2, #0
.L0807F5A0:
	cmp	r2, #0
	beq	.L0807F5C4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r6, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F5C4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F5BE
	movs	r0, #2
	str	r0, [r2]
.L0807F5BE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F5C4:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r6, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F5E4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F5DE
	movs	r0, #3
	str	r0, [r2]
.L0807F5DE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F5E4:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r6, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F604
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F5FE
	movs	r0, #4
	str	r0, [r2]
.L0807F5FE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F604:
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r6, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F624
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F61E
	movs	r0, #5
	str	r0, [r2]
.L0807F61E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F624:
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r1, r6, r5
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F644
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F63E
	movs	r0, #6
	str	r0, [r2]
.L0807F63E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F644:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r6, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F664
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F65E
	movs	r0, #7
	str	r0, [r2]
.L0807F65E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F664:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r6, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F684
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F67E
	movs	r0, #8
	str	r0, [r2]
.L0807F67E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F684:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r6, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0807F6A4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0807F69E
	movs	r0, #9
	str	r0, [r2]
.L0807F69E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0807F6A4:
	adds	r0, r6, #0
	bl	func_0807F250
	adds	r4, r0, #0
	ldr	r0, [r6, #0x1c]
	movs	r5, #0xc
	ldrsh	r1, [r6, r5]
	bl	func_080758E4
	ldr	r0, [r6, #0x1c]
	adds	r1, r4, #0
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r1, [r6, #0x10]
	adds	r0, r6, #0
	bl	func_0807F1EC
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
	ldr	r0, [pc, #0x80]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x74]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r0, #0
	str	r0, [sp, #0x3c]
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r3, [sp, #4]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0807F73E
	bl	func_0807FF98
.L0807F73E:
	ldr	r1, [sp, #0x3c]
	cmp	r1, #0
	beq	.L0807F748
	bl	func_0807FFA8
.L0807F748:
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r6, r2
	ldr	r0, [r0]
	cmp	r0, #4
	bls	.L0807F758
	bl	func_0807FF98
.L0807F758:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x20]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00001BD8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x000021C7
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0807F780
	.word	0x0807F794
	.word	0x0807FD38
	.word	0x0807FD6C
	.word	0x0807FD94
	.word	0x0807FF54
	.word	0x69316970
	.word	0xD0024288
	.word	0xF7FF1C30
	.word	0x4B1EFD25
	.word	0x780018F0
	.word	0xD1002800
	.word	0x6930E28C
	.word	0x19800080
	.word	0x00A424AA
	.word	0x68021900
	.word	0x491800D0
	.word	0x68411840
	.word	0x900B6800
	.word	0xA90B910C
	.word	0x9510684D
	.word	0x20002700
	.word	0x25004680
	.word	0x68B046A9
	.word	0x18C04B11
	.word	0x468A2300
	.word	0xDC002A02
	.word	0x2B002301
	.word	0xE085D000
	.word	0xF790990B
	.word	0x4680F8BD
	.word	0x24E068B0
	.word	0x190000A4
	.word	0xF78B990B
	.word	0x1C04FDF5
	.word	0x4D0768B0
	.word	0xF78E1940
	.word	0x0600FA01
	.word	0xD0092800
	.word	0xE01E2763
	.word	0x000006A1
	.word	0x080FDBF0
	.word	0x00001C38
	.word	0x00001C34
	.word	0x493068B0
	.word	0xF78E1840
	.word	0x1C01F9DD
	.word	0x7001A80D
	.word	0xF968F78E
	.word	0x990B2200
	.word	0xD1004288
	.word	0x2A002201
	.word	0x68B0D005
	.word	0xF78E1940
	.word	0x2163F9E9
	.word	0x46421A0F
	.word	0x19C41910
	.word	0xD10E2C00
	.word	0x1C304923
	.word	0xFDA2F04A
	.word	0x009B23D2
	.word	0x217418F0
	.word	0xF9B2F7D1
	.word	0x00ED25E1
	.word	0x20021971
	.word	0x68B06008
	.word	0x1840491C
	.word	0xF790990B
	.word	0x4680F8A7
	.word	0x22E068B0
	.word	0x18800092
	.word	0xF78B990B
	.word	0x1C05FDDB
	.word	0x4F1368B0
	.word	0xF78E19C0
	.word	0x0600F9B5
	.word	0xD1162800
	.word	0x1C3B68B0
	.word	0xF78E18C0
	.word	0x1C01F99B
	.word	0x30354668
	.word	0xF78E7001
	.word	0x2200F925
	.word	0x4288990B
	.word	0x2201D100
	.word	0xD0042A00
	.word	0x19C068B0
	.word	0xF9A6F78E
	.word	0x46404681
	.word	0x19404448
	.word	0x2207A902
	.word	0xF850F7CF
	.word	0x0000E039
	.word	0x00001C34
	.word	0x080FDC40
	.word	0x00001C38
	.word	0xFF2EF78F
	.word	0x68B01C04
	.word	0x004921FA
	.word	0xF78C1840
	.word	0x2800FB99
	.word	0x68B0D009
	.word	0x005222FA
	.word	0xF78C1880
	.word	0x990BFB91
	.word	0xFFE6F78B
	.word	0x68B01C05
	.word	0x18C04B71
	.word	0xFC20F78F
	.word	0x28000600
	.word	0x2001D001
	.word	0x19604680
	.word	0x18444641
	.word	0xD10E2C00
	.word	0x1C30496B
	.word	0xFD32F04A
	.word	0x009222D2
	.word	0x217418B0
	.word	0xF942F7D1
	.word	0x00DB23E1
	.word	0x200218F1
	.word	0x68B06008
	.word	0x19434D64
	.word	0x22006818
	.word	0x68694655
	.word	0xD3004288
	.word	0x2A002201
	.word	0xE193D100
	.word	0xD1002C00
	.word	0x6930E1CD
	.word	0x19800080
	.word	0x009222AA
	.word	0x68001880
	.word	0x46AA2500
	.word	0xDC012802
	.word	0x46822001
	.word	0x2A004652
	.word	0xE0B5D000
	.word	0x18F04B55
	.word	0x1C229910
	.word	0xF04A2305
	.word	0x24E1FB79
	.word	0x193100E4
	.word	0x60082003
	.word	0x3536466D
	.word	0x1C28990B
	.word	0xF8A2F78E
	.word	0x1834484D
	.word	0x70214651
	.word	0xF78E1C28
	.word	0x4681F89F
	.word	0x464D1C27
	.word	0xF0531C38
	.word	0x183AFCA7
	.word	0x21634690
	.word	0x2C001A0C
	.word	0x1C28D00F
	.word	0xFC9EF053
	.word	0x42A51C05
	.word	0x1C25D900
	.word	0x46494640
	.word	0xF0531C2A
	.word	0x4643FBA3
	.word	0x46541958
	.word	0x4D3D7004
	.word	0x1C3846A9
	.word	0xFC8CF053
	.word	0x46881839
	.word	0x1A0C2163
	.word	0xD00F2C00
	.word	0xF0534648
	.word	0x1C05FC83
	.word	0xD90042A5
	.word	0x46401C25
	.word	0x1C2A4649
	.word	0xFB88F053
	.word	0x19514642
	.word	0x70082000
	.word	0x68004830
	.word	0x1C384681
	.word	0xFC70F053
	.word	0x4698183B
	.word	0x1A0C2163
	.word	0xD00F2C00
	.word	0xF0534648
	.word	0x1C05FC67
	.word	0xD90042A5
	.word	0x46401C25
	.word	0x1C2A4649
	.word	0xFB6CF053
	.word	0x19614644
	.word	0x70082000
	.word	0xF0531C38
	.word	0x183DFC57
	.word	0x216346A8
	.word	0x2C001A0C
	.word	0xA802D00F
	.word	0xFC4EF053
	.word	0x42A51C05
	.word	0x1C25D900
	.word	0xA9024640
	.word	0xF0531C2A
	.word	0x4640FB53
	.word	0x20001941
	.word	0x48177008
	.word	0x46806800
	.word	0xF0531C38
	.word	0x183FFC3B
	.word	0x1A0D2163
	.word	0xD00E2D00
	.word	0xF0534640
	.word	0x1C04FC33
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C224641
	.word	0xFB38F053
	.word	0x20001939
	.word	0x4A077008
	.word	0x1C3018B1
	.word	0xFC88F04A
	.word	0x0000E117
	.word	0x00001C2C
	.word	0x080FDC84
	.word	0x00001AA8
	.word	0x00000684
	.word	0x000006A4
	.word	0x080FDCC8
	.word	0x08118A10
	.word	0x081189FC
	.word	0x25012701
	.word	0xF01A1C18
	.word	0x1C30FDEF
	.word	0xFA2AF048
	.word	0x2835980B
	.word	0x68B0D104
	.word	0x18C04B1B
	.word	0xF8E8F78F
	.word	0x4C1A68B0
	.word	0xF78F1900
	.word	0x0600FB1B
	.word	0xD00E2800
	.word	0x68B42700
	.word	0x19644D15
	.word	0x3537466D
	.word	0x1C28990B
	.word	0xF9EEF78E
	.word	0x1C207829
	.word	0xFC36F78F
	.word	0x2F002500
	.word	0x68B0D02A
	.word	0x1840490E
	.word	0x1C3A990B
	.word	0xF91AF790
	.word	0x42A71C04
	.word	0x2500D900
	.word	0xD01D2C00
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFA5CF78C
	.word	0x1C22990B
	.word	0xFF7CF78B
	.word	0xD0092D00
	.word	0xE0084903
	.word	0x00001BD8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x080FDCD0
	.word	0x1C304902
	.word	0xFC00F04A
	.word	0x0000E006
	.word	0x080FDD4C
	.word	0x1C304934
	.word	0xFBF8F04A
	.word	0x009B23D2
	.word	0x217318F0
	.word	0xF808F7D1
	.word	0x00E424E1
	.word	0x20011931
	.word	0x25A96008
	.word	0x197400AD
	.word	0x00806930
	.word	0x18203004
	.word	0x28026800
	.word	0x68B2D114
	.word	0x18124828
	.word	0x03D96813
	.word	0x31010F09
	.word	0x4001200F
	.word	0x48250349
	.word	0x43084018
	.word	0x68B26010
	.word	0x18524923
	.word	0x21087810
	.word	0x70104308
	.word	0x00806930
	.word	0x18233004
	.word	0x28026818
	.word	0x6820D82E
	.word	0xD00E2800
	.word	0x30040080
	.word	0x1D191820
	.word	0xD0054281
	.word	0xD0034288
	.word	0x1C181A42
	.word	0xFAB8F053
	.word	0x38016820
	.word	0x1C306020
	.word	0xFB02F7FF
	.word	0x69F01C04
	.word	0x31081C21
	.word	0x140904C9
	.word	0xFF12F7F5
	.word	0x220C69F0
	.word	0x1C195E83
	.word	0xDA002B00
	.word	0x10C91DD9
	.word	0x00642480
	.word	0x2A00191A
	.word	0x4D09DA01
	.word	0x10D2195A
	.word	0xFDD2F7F5
	.word	0x18314807
	.word	0x70082001
	.word	0x0000E049
	.word	0x080FDDCC
	.word	0x0000218C
	.word	0xFFFE1FFF
	.word	0x000021C7
	.word	0x00000107
	.word	0x0000070C
	.word	0x1C304907
	.word	0xFB82F04A
	.word	0x008921D2
	.word	0x21741870
	.word	0xFF92F7D0
	.word	0x00D222E1
	.word	0x200218B1
	.word	0x0000E02C
	.word	0x080FDDEC
	.word	0xF7881C30
	.word	0x2102FE03
	.word	0x28004008
	.word	0x4B08D023
	.word	0x780018F0
	.word	0xD00F2800
	.word	0x1C304906
	.word	0xFB64F04A
	.word	0x00A424D2
	.word	0x21731930
	.word	0xFF74F7D0
	.word	0x0000E00E
	.word	0x0000070C
	.word	0x080FDE28
	.word	0x1C30490C
	.word	0xFB54F04A
	.word	0x00AD25D2
	.word	0x21741970
	.word	0xFF64F7D0
	.word	0x00C020E1
	.word	0x20041831
	.word	0x69306008
	.word	0x21A96170
	.word	0x18700089
	.word	0x1C306801
	.word	0xFE7EF048
	.word	0x0000E132
	.word	0x080FDE5C
	.word	0x009222D4
	.word	0x680018B0
	.word	0xD0002803
	.word	0x4908E128
	.word	0xF04A1C30
	.word	0x23D2FB31
	.word	0x18F0009B
	.word	0xF7D02172
	.word	0x24E1FF41
	.word	0x193100E4
	.word	0x60082002
	.word	0x0000E118
	.word	0x080FDE84
	.word	0x00AD25D4
	.word	0x68001970
	.word	0xD0002803
	.word	0x21D2E10E
	.word	0x18700089
	.word	0xFF32F7D0
	.word	0x00D222E1
	.word	0x200018B1
	.word	0x38016008
	.word	0xE1016170
	.word	0xF7881C30
	.word	0x1C04FD9D
	.word	0x40042001
	.word	0xD1002C00
	.word	0x4B1FE0B4
	.word	0x694718F0
	.word	0x46A02401
	.word	0xFAA8F04A
	.word	0x1C306931
	.word	0xFA18F7FF
	.word	0x00806930
	.word	0x25AA1980
	.word	0x194000AD
	.word	0x00C06800
	.word	0x18404916
	.word	0x68006841
	.word	0x910C900B
	.word	0x491468B0
	.word	0x990C1840
	.word	0xF01A4379
	.word	0x1C30FC89
	.word	0xF8C4F048
	.word	0x4D1068B0
	.word	0xF78D1940
	.word	0x0600FF0F
	.word	0xD01B2800
	.word	0x4A0C68B5
	.word	0xAC0E18AD
	.word	0x1C20990B
	.word	0xFE80F78D
	.word	0x46687821
	.word	0xF78D1C3A
	.word	0x1C28FED5
	.word	0x22024669
	.word	0xF996F053
	.word	0x0000E05E
	.word	0x00000684
	.word	0x080FDBF0
	.word	0x00001AA8
	.word	0x00001C34
	.word	0x4B1268B0
	.word	0xF78D18C0
	.word	0x1C01FED9
	.word	0x30394668
	.word	0xF78D7001
	.word	0x2200FE63
	.word	0x4288990B
	.word	0x2201D100
	.word	0xD01B2A00
	.word	0x194068B0
	.word	0xFEE4F78D
	.word	0x1A0C2163
	.word	0xD90D42A7
	.word	0x194068B0
	.word	0xF78D1C21
	.word	0x1B3FFEE5
	.word	0xD00B2C00
	.word	0x46A02400
	.word	0x0000E008
	.word	0x00001C34
	.word	0x194068B0
	.word	0xF78D1C39
	.word	0x2700FED7
	.word	0xD0252F00
	.word	0x4D0C68B0
	.word	0x990B1940
	.word	0xF7901C3A
	.word	0x1C02F803
	.word	0xD9014297
	.word	0x46802000
	.word	0xD0172A00
	.word	0x21E068B0
	.word	0x18400089
	.word	0xF78B990B
	.word	0x4642FB65
	.word	0xD0052A00
	.word	0xE0044901
	.word	0x00001C38
	.word	0x080FDEA4
	.word	0x1C304902
	.word	0xFA6CF04A
	.word	0x0000E006
	.word	0x080FDF18
	.word	0x1C304909
	.word	0xFA64F04A
	.word	0x009B23D2
	.word	0x217318F0
	.word	0xFE74F7D0
	.word	0x00E424E1
	.word	0x21011930
	.word	0x4D036001
	.word	0x70011970
	.word	0x0000E048
	.word	0x080FDDCC
	.word	0x0000070C
	.word	0xF7881C30
	.word	0x2102FCDF
	.word	0x28004008
	.word	0x4906D00E
	.word	0xF04A1870
	.word	0x22E1F9EF
	.word	0x18B000D2
	.word	0x69316004
	.word	0xF7FF1C30
	.word	0xE02FF95B
	.word	0x00000684
	.word	0x18F14B04
	.word	0x28007A08
	.word	0x1C08D028
	.word	0xF928F04A
	.word	0x0000E024
	.word	0x00000684
	.word	0x00A424D4
	.word	0x68001930
	.word	0xD11B2803
	.word	0x68119A01
	.word	0x43084248
	.word	0x29000FC1
	.word	0x25E1D114
	.word	0x197000ED
	.word	0x20016001
	.word	0x490A900F
	.word	0x300C1C10
	.word	0x23012201
	.word	0xF9FCF789
	.word	0xF7881C30
	.word	0x6882FCDD
	.word	0x69129901
	.word	0xF89AF053
	.word	0xF0491C30
	.word	0xF7FFF899
	.word	0x0000FBC0
	.word	0x00000889
	.size func_0807F430, .-func_0807F430

@ ------------------------------------------------------------
@ func_0807FFA8  @ ROM 0x07FFA8  (28 bytes, 13 ins)  [Stan: sub_08080440 @ 08080440]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807FFA8
	.type func_0807FFA8, %function
func_0807FFA8:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0807FFA8, .-func_0807FFA8

@ ------------------------------------------------------------
@ func_0807FFC4  @ ROM 0x07FFC4  (44 bytes, 20 ins)  [Stan: func_0808045C @ 0808045C]
@   refs: 0x080E70B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807FFC4
	.type func_0807FFC4, %function
func_0807FFC4:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xe2
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0807F1A4
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E70B4
	.size func_0807FFC4, .-func_0807FFC4

@ ------------------------------------------------------------
@ func_0807FFF4  @ ROM 0x07FFF4  (60 bytes, 27 ins)  [Stan: func_0808048C @ 0808048C]
@   refs: 0x080E70B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0807FFF4
	.type func_0807FFF4, %function
func_0807FFF4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08080010
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08080010:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08080022
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08080022:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E70B4
	.size func_0807FFF4, .-func_0807FFF4
