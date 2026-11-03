@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x080C0000 - 0x080D0000
@  file offset: 0x0C0000 - 0x0D0000
@  functions : 148
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080C033C  @ ROM 0x0C033C  (186 bytes, 75 ins)  [Stan: func_080C0910 @ 080C0910]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C033C
	.type func_080C033C, %function
func_080C033C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [pc, #0x1c]
	adds	r2, r4, r0
	ldrb	r0, [r2]
	cmp	r0, #0x13
	bne	.L080C037C
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080C036C
	ldr	r2, [pc, #0x10]
	adds	r1, r4, r2
	movs	r0, #0
	strb	r0, [r1]
	b	.L080C03F0
	.word	0x05FA0000
	.word	0x05AC0000
	.word	0x060A0000
	.byte	0x00
	.byte	0x00
.L080C036C:
	ldr	r3, [pc, #8]
	adds	r1, r4, r3
	movs	r0, #1
	strb	r0, [r1]
	b	.L080C03F0
	.word	0x060A0000
	.byte	0x00
	.byte	0x00
.L080C037C:
	cmp	r0, #0x14
	bne	.L080C03F0
	ldr	r1, [pc, #0x34]
	adds	r0, r4, r1
	movs	r1, #0
	strb	r1, [r0]
	movs	r3, #0xbf
	lsls	r3, r3, #3
	adds	r0, r4, r3
	strb	r1, [r0]
	strb	r1, [r2]
	ldr	r2, [pc, #0x28]
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r3, #0x12
	adds	r0, r4, r3
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C03C4
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	adds	r1, #1
	strb	r1, [r0]
	subs	r2, #0x89
	adds	r0, r4, r2
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L080C03DA
	.word	0x000005F9
	.word	0x00000609
	.word	0x000005FF
.L080C03C4:
	ldr	r3, [pc, #0x30]
	adds	r0, r4, r3
	ldrb	r1, [r0]
	adds	r1, #1
	strb	r1, [r0]
	movs	r1, #0xb0
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #0xbc
	bl	func_08008B74
.L080C03DA:
	ldr	r2, [pc, #0x20]
	adds	r1, r4, r2
	movs	r0, #0
	str	r0, [r1]
	ldr	r3, [pc, #0x1c]
	adds	r0, r4, r3
	movs	r1, #1
	strb	r1, [r0]
	subs	r2, #8
	adds	r0, r4, r2
	str	r1, [r0]
.L080C03F0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000005FE
	.word	0x000005AC
	.word	0x0000060E
	.size func_080C033C, .-func_080C033C

@ ------------------------------------------------------------
@ func_080C0404  @ ROM 0x0C0404  (374 bytes, 139 ins)  [Stan: func_080C09D8 @ 080C09D8]
@   refs: 0x08107AAA
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0404
	.type func_080C0404, %function
func_080C0404:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080C0434
	cmp	r0, #3
	beq	.L080C04AC
	ldr	r2, [pc, #0x10]
	ldr	r3, [pc, #0x14]
	adds	r0, r4, r3
	ldr	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	ldrh	r2, [r2, #6]
	adds	r0, r0, r2
	b	.L080C0570
	.word	0x7AAA0000
	.word	0x06140810
	.byte	0x00
	.byte	0x00
.L080C0434:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C045C
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x14]
	adds	r0, r4, r3
	ldr	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	ldrh	r2, [r2]
	adds	r0, r0, r2
	b	.L080C0570
	.word	0x00000612
	.word	0x08107AAA
	.word	0x00000614
.L080C045C:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C0484
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x14]
	adds	r0, r4, r3
	ldr	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	ldrh	r2, [r2, #4]
	adds	r0, r0, r2
	b	.L080C0570
	.word	0x00000611
	.word	0x08107AAA
	.word	0x00000614
.L080C0484:
	ldr	r2, [pc, #0x18]
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldrb	r1, [r0]
	lsls	r1, r1, #2
	ldr	r3, [pc, #0x18]
	adds	r0, r4, r3
	ldr	r0, [r0]
	adds	r0, #3
	adds	r1, r1, r0
	lsls	r1, r1, #1
	adds	r1, r1, r2
	b	.L080C0562
	.word	0x7AAA0000
	.word	0x06090810
	.word	0x05AC0000
	.byte	0x00
	.byte	0x00
.L080C04AC:
	ldr	r3, [pc, #0x1c]
	adds	r0, r4, r3
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080C04D8
	cmp	r0, #1
	beq	.L080C04FC
	ldr	r2, [pc, #0x14]
	ldr	r1, [pc, #0x14]
	adds	r0, r4, r1
	ldr	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	ldrh	r2, [r2, #6]
	adds	r0, r0, r2
	b	.L080C0570
	.word	0x000005A4
	.word	0x08107AAA
	.word	0x00000614
.L080C04D8:
	ldr	r2, [pc, #0x18]
	ldr	r3, [pc, #0x1c]
	adds	r0, r4, r3
	ldrb	r1, [r0]
	lsls	r1, r1, #2
	subs	r3, #0x5d
	adds	r0, r4, r3
	ldr	r0, [r0]
	adds	r0, #3
	adds	r1, r1, r0
	lsls	r1, r1, #1
	adds	r1, r1, r2
	b	.L080C0562
	.word	0x7AAA0000
	.word	0x06090810
	.byte	0x00
	.byte	0x00
.L080C04FC:
	ldr	r3, [pc, #0x1c]
	adds	r1, r4, r3
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L080C0528
	movs	r0, #0
	strb	r0, [r1]
	ldr	r2, [pc, #0x14]
	ldr	r1, [pc, #0x14]
	adds	r0, r4, r1
	ldr	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	ldrh	r2, [r2, #6]
	adds	r0, r0, r2
	b	.L080C0570
	.word	0x0000060F
	.word	0x08107AAA
	.word	0x00000614
.L080C0528:
	ldr	r2, [pc, #0x18]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C0550
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x14]
	adds	r0, r4, r3
	ldr	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	ldrh	r2, [r2]
	adds	r0, r0, r2
	b	.L080C0570
	.word	0x0000060A
	.word	0x08107AAA
	.word	0x00000614
.L080C0550:
	bl	func_080D099C
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x1f
	ldr	r0, [pc, #0x20]
	adds	r1, #1
	lsls	r1, r1, #1
	adds	r1, r1, r0
.L080C0562:
	ldr	r2, [pc, #0x1c]
	adds	r0, r4, r2
	ldr	r2, [r0]
	movs	r0, #0x54
	muls	r0, r2, r0
	ldrh	r1, [r1]
	adds	r0, r0, r1
.L080C0570:
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x08107AAA
	.word	0x00000614
	.size func_080C0404, .-func_080C0404

@ ------------------------------------------------------------
@ func_080C0584  @ ROM 0x0C0584  (20 bytes, 10 ins)  [Stan: func_080C0B58 @ 080C0B58]
@   refs: 0x08107AC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0584
	.type func_080C0584, %function
func_080C0584:
	ldr	r1, [pc, #0x10]
	movs	r2, #0xc3
	lsls	r2, r2, #3
	adds	r0, r0, r2
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	bx	lr
	movs	r0, r0
	.word	0x08107AC0
	.size func_080C0584, .-func_080C0584

@ ------------------------------------------------------------
@ func_080C059C  @ ROM 0x0C059C  (36 bytes, 15 ins)  [Stan: func_080C0B70 @ 080C0B70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C059C
	.type func_080C059C, %function
func_080C059C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	bl	func_080088D4
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_080C06D0
	movs	r0, #8
	ands	r0, r4
	cmp	r0, #0
	bne	.L080C05BA
	adds	r0, r5, #0
	bl	func_080C05C0
.L080C05BA:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080C059C, .-func_080C059C

@ ------------------------------------------------------------
@ func_080C05C0  @ ROM 0x0C05C0  (256 bytes, 107 ins)  [Stan: func_080C0B94 @ 080C0B94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C05C0
	.type func_080C05C0, %function
func_080C05C0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	bl	func_080088D4
	adds	r2, r0, #0
	movs	r5, #1
	ands	r2, r5
	cmp	r2, #0
	bne	.L080C0608
	ldr	r0, [pc, #0x28]
	adds	r3, r4, r0
	ldrb	r0, [r3]
	cmp	r0, #0
	beq	.L080C06BA
	ldr	r0, [pc, #0x20]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x1e
	bne	.L080C06BA
	strb	r2, [r3]
	ldr	r3, [pc, #0x10]
	adds	r0, r4, r3
	strb	r5, [r0]
	strb	r2, [r1]
	b	.L080C06BA
	.word	0x06090000
	.word	0x05FC0000
	.word	0x060E0000
	.byte	0x00
	.byte	0x00
.L080C0608:
	ldr	r0, [pc, #0x5c]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080C0618
	ldr	r2, [pc, #0x58]
	adds	r0, r4, r2
	strb	r5, [r0]
.L080C0618:
	movs	r2, #0
	strb	r5, [r1]
	ldr	r3, [pc, #0x50]
	adds	r0, r4, r3
	strb	r2, [r0]
	ldr	r0, [pc, #0x50]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	bls	.L080C06B4
	cmp	r0, #0x14
	bhi	.L080C06B4
	ldr	r1, [pc, #0x3c]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0xc
	bhi	.L080C0680
	subs	r3, #4
	adds	r1, r4, r3
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	adds	r3, #1
	adds	r0, r4, r3
	strb	r2, [r0]
	ldrb	r0, [r1]
	cmp	r0, #4
	bls	.L080C06AC
	strb	r2, [r1]
	ldr	r0, [pc, #0x20]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #2
	bgt	.L080C06AC
	adds	r0, #1
	b	.L080C06A4
	.word	0x00000609
	.word	0x0000060E
	.word	0x000005FC
	.word	0x000005FA
	.word	0x000005FB
	.word	0x000005AC
.L080C0680:
	ldr	r3, [pc, #0x3c]
	adds	r1, r4, r3
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	subs	r3, #1
	adds	r0, r4, r3
	strb	r2, [r0]
	ldrb	r0, [r1]
	cmp	r0, #2
	bls	.L080C06AC
	strb	r2, [r1]
	ldr	r0, [pc, #0x28]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #0
	ble	.L080C06AC
	subs	r0, #1
.L080C06A4:
	str	r0, [r1]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	strb	r5, [r0]
.L080C06AC:
	ldr	r2, [pc, #0x1c]
	adds	r1, r4, r2
	movs	r0, #0
	strb	r0, [r1]
.L080C06B4:
	adds	r0, r4, #0
	bl	func_080C033C
.L080C06BA:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000005F9
	.word	0x000005AC
	.word	0x0000060E
	.word	0x000005FB
	.size func_080C05C0, .-func_080C05C0

@ ------------------------------------------------------------
@ func_080C06D0  @ ROM 0x0C06D0  (118 bytes, 52 ins)  [Stan: func_080C0CA4 @ 080C0CA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C06D0
	.type func_080C06D0, %function
func_080C06D0:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r1, r0
	cmp	r1, #0
	beq	.L080C0740
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	movs	r1, #0xb8
	bl	func_08008B74
	ldr	r0, [pc, #0x18]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #1
	beq	.L080C0716
	cmp	r0, #1
	bgt	.L080C0708
	cmp	r0, #0
	beq	.L080C0712
	b	.L080C0740
	.word	0x05840000
	.word	0x05A40000
	.byte	0x00
	.byte	0x00
.L080C0708:
	cmp	r0, #2
	beq	.L080C073C
	cmp	r0, #3
	beq	.L080C0728
	b	.L080C0740
.L080C0712:
	movs	r0, #2
	b	.L080C073E
.L080C0716:
	movs	r0, #3
	str	r0, [r1]
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r1, [r0]
	movs	r0, #0
	strh	r0, [r1, #0x10]
	b	.L080C0740
.L080C0728:
	movs	r0, #1
	str	r0, [r1]
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r1, [r0]
	movs	r0, #0x80
	lsls	r0, r0, #1
	strh	r0, [r1, #0x10]
	b	.L080C0740
.L080C073C:
	movs	r0, #0
.L080C073E:
	str	r0, [r1]
.L080C0740:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080C06D0, .-func_080C06D0

@ ------------------------------------------------------------
@ func_080C0748  @ ROM 0x0C0748  (34 bytes, 15 ins)  [Stan: func_080C0D1C @ 080C0D1C]
@   refs: 0x080E7974
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0748
	.type func_080C0748, %function
func_080C0748:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4]
	movs	r0, #0xc4
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080BC36C
	str	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E7974
	.size func_080C0748, .-func_080C0748

@ ------------------------------------------------------------
@ func_080C0770  @ ROM 0x0C0770  (42 bytes, 19 ins)  [Stan: func_080C0D44 @ 080C0D44]
@   refs: 0x080E7974
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0770
	.type func_080C0770, %function
func_080C0770:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080C078C
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080C078C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7974
	.size func_080C0770, .-func_080C0770

@ ------------------------------------------------------------
@ func_080C07A0  @ ROM 0x0C07A0  (12 bytes, 5 ins)  [Stan: func_080C0D74 @ 080C0D74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C07A0
	.type func_080C07A0, %function
func_080C07A0:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080BC708
	pop	{r1}
	bx	r1
	.size func_080C07A0, .-func_080C07A0

@ ------------------------------------------------------------
@ func_080C07AC  @ ROM 0x0C07AC  (12 bytes, 6 ins)  [Stan: func_080C0D80 @ 080C0D80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C07AC
	.type func_080C07AC, %function
func_080C07AC:
	ldr	r0, [r0, #4]
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	bx	lr
	movs	r0, r0
	.word	0x00000604
	.size func_080C07AC, .-func_080C07AC

@ ------------------------------------------------------------
@ func_080C07BC  @ ROM 0x0C07BC  (58 bytes, 27 ins)  [Stan: func_080C0D90 @ 080C0D90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C07BC
	.type func_080C07BC, %function
func_080C07BC:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_080BC714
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
	beq	.L080C07EC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080C07EC:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080C07BC, .-func_080C07BC

@ ------------------------------------------------------------
@ func_080C07F8  @ ROM 0x0C07F8  (1232 bytes, 529 ins)  [Stan: func_080C0DCC @ 080C0DCC]
@   refs: 0x080E4FA0, 0x080E4FB0, 0x080E4FC0, 0x080E7984, 0x08311B84, 0x084A3678, 0x084B1FCC, 0x084C3764 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C07F8
	.type func_080C07F8, %function
func_080C07F8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r6, r0, #0
	str	r1, [sp, #0x14]
	bl	func_0800844C
	ldr	r0, [pc, #0x3dc]
	str	r0, [r6, #4]
	movs	r0, #3
	add	r7, sp, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
.L080C0818:
	subs	r0, #1
	cmp	r0, r1
	bne	.L080C0818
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
	ldr	r2, [pc, #0x3a4]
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
	ldr	r1, [pc, #0x38c]
	bl	func_0805E410
	movs	r2, #0xa4
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x37c]
	bl	func_0805E410
	ldr	r2, [pc, #0x37c]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x374]
	bl	func_0805E410
	movs	r2, #0xa5
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x364]
	bl	func_0805E410
	ldr	r2, [pc, #0x360]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x358]
	bl	func_0805E410
	movs	r2, #0xa6
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x348]
	bl	func_0805E410
	ldr	r2, [pc, #0x348]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x340]
	bl	func_0805E410
	movs	r2, #0xa7
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x330]
	bl	func_0805E410
	ldr	r2, [pc, #0x32c]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x324]
	bl	func_0805E410
	movs	r2, #0xa8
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
	ldr	r0, [pc, #0x308]
	str	r0, [r5, #8]
	adds	r0, r5, #0
	adds	r0, #0xc
	bl	func_08009308
	ldr	r1, [pc, #0x300]
	adds	r0, r6, r1
	str	r5, [r0]
	movs	r2, #0xaa
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0x10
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
	ldr	r0, [pc, #0x218]
	adds	r3, r6, r0
	movs	r1, #0x18
	adds	r2, #0x70
	adds	r4, r6, r2
	adds	r0, #0x74
	adds	r5, r6, r0
	adds	r2, #0x10
	adds	r7, r6, r2
	adds	r0, #0x80
	adds	r0, r0, r6
	mov	ip, r0
	adds	r2, #0x80
	adds	r2, r2, r6
	mov	r8, r2
	movs	r0, #0xe4
	lsls	r0, r0, #3
	adds	r0, r0, r6
	mov	sb, r0
	movs	r2, #0xe7
	lsls	r2, r2, #3
	adds	r2, r2, r6
	mov	sl, r2
	movs	r0, #0xe8
	lsls	r0, r0, #3
	adds	r0, r6, r0
	str	r0, [sp, #0x3c]
	movs	r2, #0xe9
	lsls	r2, r2, #3
	adds	r2, r6, r2
	str	r2, [sp, #0x40]
	movs	r0, #0xec
	lsls	r0, r0, #3
	adds	r0, r6, r0
	str	r0, [sp, #0x44]
	movs	r2, #0xed
	lsls	r2, r2, #3
	adds	r2, r6, r2
	str	r2, [sp, #0x48]
	movs	r0, #0xee
	lsls	r0, r0, #3
	adds	r0, r6, r0
	str	r0, [sp, #0x4c]
	movs	r2, #0xf5
	lsls	r2, r2, #3
	adds	r2, r6, r2
	str	r2, [sp, #0x18]
	movs	r0, #0xf6
	lsls	r0, r0, #3
	adds	r0, r6, r0
	str	r0, [sp, #0x1c]
	movs	r2, #0xf7
	lsls	r2, r2, #3
	adds	r2, r6, r2
	str	r2, [sp, #0x20]
	movs	r0, #0xfa
	lsls	r0, r0, #3
	adds	r0, r6, r0
	str	r0, [sp, #0x24]
	movs	r2, #0xfb
	lsls	r2, r2, #3
	adds	r2, r6, r2
	str	r2, [sp, #0x28]
	movs	r0, #0xfc
	lsls	r0, r0, #3
	adds	r0, r6, r0
	str	r0, [sp, #0x2c]
	movs	r2, #0xff
	lsls	r2, r2, #3
	adds	r2, r6, r2
	str	r2, [sp, #0x30]
	movs	r0, #0x80
	lsls	r0, r0, #4
	adds	r0, r6, r0
	str	r0, [sp, #0x34]
	ldr	r2, [pc, #0x188]
	adds	r2, r6, r2
	str	r2, [sp, #0x38]
	movs	r2, #0
	movs	r0, #1
	rsbs	r0, r0, #0
.L080C0AB6:
	stm	r3!, {r2}
	subs	r1, #1
	cmp	r1, r0
	bne	.L080C0AB6
	movs	r1, #0xd0
	lsls	r1, r1, #3
	adds	r0, r6, r1
	movs	r1, #0
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r4]
	strh	r1, [r4, #4]
	str	r1, [r5]
	strh	r1, [r5, #4]
	str	r1, [r7]
	strh	r1, [r7, #4]
	movs	r2, #0xd4
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r1, [r0]
	ldr	r0, [pc, #0x158]
	adds	r1, r6, r0
	movs	r0, #0x18
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080C0AEA:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080C0AEA
	movs	r1, #0xe1
	lsls	r1, r1, #3
	adds	r0, r6, r1
	movs	r4, #0
	str	r4, [r0]
	strh	r4, [r0, #4]
	mov	r2, ip
	str	r4, [r2]
	strh	r4, [r2, #4]
	mov	r0, r8
	str	r4, [r0]
	strh	r4, [r0, #4]
	mov	r1, sb
	str	r4, [r1]
	strh	r4, [r1, #4]
	movs	r2, #0xe5
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	ldr	r1, [pc, #0x120]
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	mov	r0, sl
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r1, [sp, #0x3c]
	str	r4, [r1]
	strh	r4, [r1, #4]
	ldr	r2, [sp, #0x40]
	str	r4, [r2]
	strh	r4, [r2, #4]
	movs	r1, #0xea
	lsls	r1, r1, #3
	adds	r0, r6, r1
	str	r4, [r0]
	ldr	r2, [pc, #0xfc]
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #8
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r2, [sp, #0x44]
	str	r4, [r2]
	strh	r4, [r2, #4]
	ldr	r0, [sp, #0x48]
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r1, [sp, #0x4c]
	str	r4, [r1]
	strh	r4, [r1, #4]
	movs	r2, #0xf3
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	ldr	r1, [pc, #0xd8]
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r0, [sp, #0x18]
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r1, [sp, #0x1c]
	str	r4, [r1]
	strh	r4, [r1, #4]
	ldr	r2, [sp, #0x20]
	str	r4, [r2]
	strh	r4, [r2, #4]
	movs	r1, #0xf8
	lsls	r1, r1, #3
	adds	r0, r6, r1
	str	r4, [r0]
	ldr	r2, [pc, #0xb4]
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #8
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r2, [sp, #0x24]
	str	r4, [r2]
	strh	r4, [r2, #4]
	ldr	r0, [sp, #0x28]
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r1, [sp, #0x2c]
	str	r4, [r1]
	strh	r4, [r1, #4]
	movs	r2, #0xfd
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	ldr	r1, [pc, #0x90]
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r0, [sp, #0x30]
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r1, [sp, #0x34]
	str	r4, [r1]
	strh	r4, [r1, #4]
	ldr	r2, [sp, #0x38]
	str	r4, [r2]
	strh	r4, [r2, #4]
	movs	r1, #0x81
	lsls	r1, r1, #4
	adds	r0, r6, r1
	movs	r1, #0
	bl	func_08008B5C
	ldr	r2, [pc, #0x68]
	adds	r0, r6, r2
	b	.L080C0C54
	.word	0x79840000
	.word	0x051C080E
	.word	0x47180000
	.word	0x3FAC084C
	.word	0x0524084C
	.word	0x67080000
	.word	0x1B84084C
	.word	0x052C0831
	.word	0x37640000
	.word	0x6A70084C
	.word	0x0534084C
	.word	0x36780000
	.word	0x1FCC084A
	.word	0x053C084B
	.word	0x38400000
	.word	0x4FC0084C
	.word	0x0544080E
	.word	0x061C0000
	.word	0x08080000
	.word	0x06A40000
	.word	0x072C0000
	.word	0x07540000
	.word	0x079C0000
	.word	0x07C40000
	.word	0x07EC0000
	.word	0x08140000
	.byte	0x00
	.byte	0x00
.L080C0C54:
	movs	r1, #1
	bl	func_08008B5C
	ldr	r1, [pc, #0x6c]
	adds	r0, r6, r1
	movs	r1, #2
	bl	func_08008B5C
	ldr	r2, [pc, #0x64]
	adds	r0, r6, r2
	movs	r1, #3
	bl	func_08008B5C
	movs	r1, #0x82
	lsls	r1, r1, #4
	adds	r0, r6, r1
	movs	r1, #4
	bl	func_08008B5C
	ldr	r2, [pc, #0x54]
	adds	r0, r6, r2
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0x50]
	str	r1, [r0, #8]
	movs	r1, #0x83
	lsls	r1, r1, #4
	adds	r0, r6, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0x44]
	str	r1, [r0, #8]
	adds	r2, #0x18
	adds	r0, r6, r2
	bl	func_080E4A38
	ldr	r1, [pc, #0x3c]
	adds	r0, r6, r1
	str	r4, [r0]
	movs	r2, #0x98
	lsls	r2, r2, #4
	adds	r1, r6, r2
	ldr	r2, [sp, #0x14]
	ldr	r0, [r2]
	str	r0, [r1]
	ldrb	r1, [r2, #4]
	ldr	r2, [pc, #0x2c]
	adds	r0, r6, r2
	strb	r1, [r0]
	adds	r0, r6, #0
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000818
	.word	0x0000081C
	.word	0x00000824
	.word	0x080E4FB0
	.word	0x080E4FA0
	.word	0x00000974
	.word	0x00000988
	.word	0x18404901
	.word	0x47707800
	.word	0x0000096A
	.size func_080C07F8, .-func_080C07F8

@ ------------------------------------------------------------
@ func_080C0CF0  @ ROM 0x0C0CF0  (482 bytes, 169 ins)  [Stan: func_080C12C4 @ 080C12C4]
@   refs: 0x080C0D9C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0CF0
	.type func_080C0CF0, %function
func_080C0CF0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #0x1c]
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_080C0EE8
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	ldr	r0, [pc, #0x74]
	adds	r4, r7, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x70]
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
	bl	func_080C354C
	adds	r0, r7, #0
	bl	func_080C364C
	adds	r0, r7, #0
	bl	func_080C1038
	adds	r0, r7, #0
	bl	func_080C1100
	movs	r1, #0x81
	lsls	r1, r1, #4
	adds	r0, r7, r1
	movs	r1, #0x22
	bl	func_08008B74
	ldr	r1, [pc, #0x34]
	adds	r0, r7, r1
	ldr	r0, [r0]
	mov	r1, sp
	adds	r1, #0x10
	str	r1, [sp, #0x24]
	adds	r1, #4
	str	r1, [sp, #0x28]
	cmp	r0, #7
	beq	.L080C0DF8
.L080C0D70:
	adds	r0, r7, #0
	bl	func_080087D0
	ldr	r1, [pc, #0x1c]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #6
	bhi	.L080C0DEE
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000544
	.word	0x00000889
	.word	0x0000089C
	.word	0x080C0D9C
	.word	0x080C0DB8
	.word	0x080C0DC0
	.word	0x080C0DC8
	.word	0x080C0DD0
	.word	0x080C0DD8
	.word	0x080C0DE0
	.word	0x080C0DE8
	.word	0xF0021C38
	.word	0xE016FCBD
	.word	0xF0031C38
	.word	0xE012FEED
	.word	0xF0031C38
	.word	0xE00EFFE7
	.word	0xF0041C38
	.word	0xE00AF94B
	.word	0xF0041C38
	.word	0xE006F9AB
	.word	0xF0041C38
	.word	0xE002FB55
	.word	0xF0041C38
	.byte	0x61
	.byte	0xFE
.L080C0DEE:
	ldr	r1, [pc, #0xe4]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #7
	bne	.L080C0D70
.L080C0DF8:
	ldr	r0, [pc, #0xdc]
	adds	r4, r7, r0
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080C0E26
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
.L080C0E26:
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	bge	.L080C0E9A
	ldr	r1, [pc, #0xac]
	adds	r1, r7, r1
	str	r1, [sp, #0x20]
	ldr	r0, [pc, #0xa8]
	adds	r0, r0, r7
	mov	sl, r0
.L080C0E3E:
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
	bl	func_080C2780
	ldr	r1, [pc, #0x4c]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	blt	.L080C0E3E
.L080C0E9A:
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
	beq	.L080C0EC0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080C0EC0:
	ldr	r0, [sp, #0x1c]
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000089C
	.word	0x00000544
	.word	0x00000889
	.word	0x0000051C
	.word	0x00000814
	.size func_080C0CF0, .-func_080C0CF0

@ ------------------------------------------------------------
@ func_080C0EE8  @ ROM 0x0C0EE8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0EE8
	.type func_080C0EE8, %function
func_080C0EE8:
	push	{lr}
	bl	func_0800872C
	pop	{r0}
	bx	r0
	.size func_080C0EE8, .-func_080C0EE8

@ ------------------------------------------------------------
@ func_080C0EF4  @ ROM 0x0C0EF4  (274 bytes, 113 ins)  [Stan: func_080C14C8 @ 080C14C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C0EF4
	.type func_080C0EF4, %function
func_080C0EF4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [pc, #0x10c]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xfc]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xe8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xd8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xc4]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xb4]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xa0]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x90]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x7c]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x6c]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x58]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x48]
	adds	r5, r5, r0
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r5, #4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000083C
	.word	0x00000844
	.word	0x0000084C
	.word	0x00000854
	.word	0x0000085C
	.word	0x00000864
	.word	0x0000086C
	.word	0x0000087C
	.word	0x00000884
	.word	0x00000874
	.word	0x0000088C
	.word	0x00000894
	.size func_080C0EF4, .-func_080C0EF4

@ ------------------------------------------------------------
@ func_080C1038  @ ROM 0x0C1038  (158 bytes, 69 ins)  [Stan: func_080C160C @ 080C160C]
@   refs: 0x084C5530, 0x084C573C, 0x084C5814, 0x084C624C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C1038
	.type func_080C1038, %function
func_080C1038:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	mov	sb, r0
	ldr	r1, [pc, #0x90]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r5, #1
	rsbs	r5, r5, #0
	ldr	r0, [pc, #0x88]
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
	ldr	r0, [pc, #0x64]
	ldr	r1, [pc, #0x64]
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
	ldr	r3, [pc, #0x44]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sb
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x38]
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
	.word	0x06007FE0
	.word	0x0600F000
	.word	0x0600F800
	.word	0x084C5530
	.word	0x084C573C
	.word	0x084C5814
	.word	0x084C624C
	.word	0x05000020
	.word	0x00001E41
	.word	0x00001F42
	.size func_080C1038, .-func_080C1038

@ ------------------------------------------------------------
@ func_080C1100  @ ROM 0x0C1100  (5758 bytes, 2619 ins)  [Stan: func_080C16D4 @ 080C16D4]
@   refs: 0x080F97D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C1100
	.type func_080C1100, %function
func_080C1100:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xd8
	mov	sb, r0
	ldr	r0, [pc, #0x108]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x108]
	movs	r2, #0x20
	bl	func_08008E6C
	mov	r0, sb
	bl	func_080C0EF4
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
	movs	r1, #0xa9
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
	ldr	r0, [pc, #0x7c]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x70]
	adds	r2, r2, r6
	add	r0, sp, #0x18
	adds	r1, r4, #0
	bl	func_08008F14
	add	r7, sp, #0x18
	mov	r8, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C1250
	cmp	r1, #0
	beq	.L080C1202
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1202:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r5, sp
	adds	r5, #0x58
	str	r5, [sp, #0xc4]
	mov	r6, sp
	adds	r6, #0x28
	str	r6, [sp, #0xcc]
	b	.L080C1320
	.word	0x97D40000
	.word	0x0360080F
	.word	0x024A0500
	.word	0x03620500
	.word	0x03640500
	.word	0x675E0500
	.word	0x097B0000
	.word	0x02400000
	.word	0x03030500
	.word	0x4F150000
	.word	0x7FFF0000
	.word	0x52F80000
	.word	0x083C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C1250:
	str	r1, [sp, #0xd0]
	mov	r7, sl
	str	r7, [sp, #0x54]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x50]
	add	r1, sp, #0x54
	add	r0, sp, #0x50
	cmp	r4, #1
	bhs	.L080C1268
	adds	r0, r1, #0
.L080C1268:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C1286
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080C128A
	mov	r0, sl
	bl	func_080D3378
	b	.L080C128A
.L080C1286:
	movs	r0, #0
	mov	sl, r0
.L080C128A:
	adds	r6, r0, #0
	str	r6, [sp, #0xd4]
	ldr	r2, [r5]
	adds	r3, r6, #0
	mov	r4, sp
	adds	r4, #0x58
	str	r4, [sp, #0xc4]
	mov	r6, sp
	adds	r6, #0x28
	str	r6, [sp, #0xcc]
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C12BE
.L080C12A4:
	cmp	r3, #0
	beq	.L080C12B4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C12B4:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C12A4
.L080C12BE:
	adds	r6, r3, #0
	ldr	r0, [sp, #0x54]
	cmp	r0, #1
	bne	.L080C12DA
	cmp	r6, #0
	beq	.L080C12D6
	adds	r0, r6, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C12D6:
	adds	r6, #0x10
	b	.L080C12FC
.L080C12DA:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080C12FA
.L080C12E2:
	cmp	r2, #0
	beq	.L080C12F2
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C12F2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C12E2
.L080C12FA:
	adds	r6, r2, #0
.L080C12FC:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C130C
.L080C1306:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1306
.L080C130C:
	cmp	r0, #0
	beq	.L080C1314
	bl	func_080CFAE4
.L080C1314:
	ldr	r0, [sp, #0xd4]
	add	r0, sl
	ldr	r7, [sp, #0xd4]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080C1320:
	movs	r4, #0xa9
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [pc, #0x140]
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
	ldr	r0, [sp, #0xc4]
	movs	r1, #0xc8
	movs	r2, #8
	bl	func_0804E8BC
	ldr	r0, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	str	r0, [r4]
	str	r1, [r4, #4]
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0xa4
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xaa
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080C137E
	bl	func_08000608
.L080C137E:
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
	ldr	r6, [pc, #0xcc]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080C13AC
	bl	func_08000608
.L080C13AC:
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
	ldr	r5, [pc, #0xac]
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #3
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	mov	r1, r8
	strb	r1, [r0, #0x18]
	movs	r4, #0xab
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
	ldr	r0, [sp, #0xcc]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0xcc]
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r3, r6}
	stm	r4!, {r3, r6}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xac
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
	beq	.L080C1436
	ldrh	r3, [r4, #4]
.L080C1436:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x38]
	adds	r2, r2, r0
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r1, sp, #0x18
	mov	sl, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1478
	cmp	r1, #0
	beq	.L080C1460
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1460:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C153A
	.word	0x0000083C
	.word	0x00000554
	.word	0x00000844
	.word	0x06010000
.L080C1478:
	str	r1, [sp, #0xd0]
	mov	r5, r8
	str	r5, [sp, #0x64]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080C1492
	adds	r0, r1, #0
.L080C1492:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C14B0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C14B4
	mov	r0, r8
	bl	func_080D3378
	b	.L080C14B4
.L080C14B0:
	movs	r0, #0
	mov	r8, r0
.L080C14B4:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080C14D2
.L080C14BE:
	cmp	r3, #0
	beq	.L080C14CE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C14CE:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C14D2:
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C14BE
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L080C14F4
	cmp	r5, #0
	beq	.L080C14F0
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C14F0:
	adds	r5, #0x10
	b	.L080C1516
.L080C14F4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1514
.L080C14FC:
	cmp	r2, #0
	beq	.L080C150C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C150C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C14FC
.L080C1514:
	adds	r5, r2, #0
.L080C1516:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C1526
.L080C1520:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1520
.L080C1526:
	cmp	r0, #0
	beq	.L080C152E
	bl	func_080CFAE4
.L080C152E:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C153A:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xad
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C1554
	ldrh	r3, [r2, #4]
.L080C1554:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1588
	cmp	r1, #0
	beq	.L080C157A
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C157A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C164E
	.word	0x02600000
	.byte	0x00
	.byte	0x05
.L080C1588:
	str	r1, [sp, #0xd0]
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
	bhs	.L080C15A2
	adds	r0, r1, #0
.L080C15A2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C15C0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C15C4
	mov	r0, r8
	bl	func_080D3378
	b	.L080C15C4
.L080C15C0:
	movs	r0, #0
	mov	r8, r0
.L080C15C4:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C15EC
.L080C15D2:
	cmp	r3, #0
	beq	.L080C15E2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C15E2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C15D2
.L080C15EC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L080C1608
	cmp	r5, #0
	beq	.L080C1604
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1604:
	adds	r5, #0x10
	b	.L080C162A
.L080C1608:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1628
.L080C1610:
	cmp	r2, #0
	beq	.L080C1620
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1620:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1610
.L080C1628:
	adds	r5, r2, #0
.L080C162A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C163A
.L080C1634:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1634
.L080C163A:
	cmp	r0, #0
	beq	.L080C1642
	bl	func_080CFAE4
.L080C1642:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C164E:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0xa5
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xaf
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080C1678
	bl	func_08000608
.L080C1678:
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
	beq	.L080C16A8
	bl	func_08000608
.L080C16A8:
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
	ldr	r5, [pc, #0xb4]
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #7
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	movs	r2, #1
	mov	r8, r2
	mov	r3, r8
	strh	r3, [r0, #8]
	ldr	r0, [r6]
	strb	r1, [r0, #0x18]
	movs	r4, #0xb0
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
	movs	r4, #0xb1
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
	beq	.L080C173C
	ldrh	r3, [r4, #4]
.L080C173C:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x18
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C177C
	cmp	r1, #0
	beq	.L080C1766
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1766:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C1842
	.word	0x057C0000
	.word	0x08640000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C177C:
	str	r1, [sp, #0xd0]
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
	bhs	.L080C1796
	adds	r0, r1, #0
.L080C1796:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C17B4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C17B8
	mov	r0, r8
	bl	func_080D3378
	b	.L080C17B8
.L080C17B4:
	movs	r0, #0
	mov	r8, r0
.L080C17B8:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C17E0
.L080C17C6:
	cmp	r3, #0
	beq	.L080C17D6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C17D6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C17C6
.L080C17E0:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	bne	.L080C17FC
	cmp	r5, #0
	beq	.L080C17F8
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C17F8:
	adds	r5, #0x10
	b	.L080C181E
.L080C17FC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C181C
.L080C1804:
	cmp	r2, #0
	beq	.L080C1814
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1814:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1804
.L080C181C:
	adds	r5, r2, #0
.L080C181E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C182E
.L080C1828:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1828
.L080C182E:
	cmp	r0, #0
	beq	.L080C1836
	bl	func_080CFAE4
.L080C1836:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C1842:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xb2
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C185C
	ldrh	r3, [r2, #4]
.L080C185C:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1890
	cmp	r1, #0
	beq	.L080C1882
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1882:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C1956
	.word	0x02E00000
	.byte	0x00
	.byte	0x05
.L080C1890:
	str	r1, [sp, #0xd0]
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
	bhs	.L080C18AA
	adds	r0, r1, #0
.L080C18AA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C18C8
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C18CC
	mov	r0, r8
	bl	func_080D3378
	b	.L080C18CC
.L080C18C8:
	movs	r0, #0
	mov	r8, r0
.L080C18CC:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C18F4
.L080C18DA:
	cmp	r3, #0
	beq	.L080C18EA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C18EA:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C18DA
.L080C18F4:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080C1910
	cmp	r5, #0
	beq	.L080C190C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C190C:
	adds	r5, #0x10
	b	.L080C1932
.L080C1910:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1930
.L080C1918:
	cmp	r2, #0
	beq	.L080C1928
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1928:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1918
.L080C1930:
	adds	r5, r2, #0
.L080C1932:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C1942
.L080C193C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C193C
.L080C1942:
	cmp	r0, #0
	beq	.L080C194A
	bl	func_080CFAE4
.L080C194A:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C1956:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0xa7
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xe5
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080C1980
	bl	func_08000608
.L080C1980:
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
	ldr	r6, [pc, #0xc4]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080C19B0
	bl	func_08000608
.L080C19B0:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #6
	bl	func_0805E5A4
	ldr	r4, [r6]
	ldr	r5, [pc, #0xac]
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
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	movs	r4, #0xe6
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
	movs	r4, #0xe7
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
	beq	.L080C1A34
	ldrh	r3, [r4, #4]
.L080C1A34:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x38]
	adds	r2, r2, r0
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r1, sp, #0x18
	mov	sl, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1A74
	cmp	r1, #0
	beq	.L080C1A5E
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1A5E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C1B36
	.word	0x072C0000
	.word	0x086C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C1A74:
	str	r1, [sp, #0xd0]
	mov	r5, r8
	str	r5, [sp, #0x84]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x80]
	add	r1, sp, #0x84
	add	r0, sp, #0x80
	cmp	r4, #1
	bhs	.L080C1A8E
	adds	r0, r1, #0
.L080C1A8E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C1AAC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C1AB0
	mov	r0, r8
	bl	func_080D3378
	b	.L080C1AB0
.L080C1AAC:
	movs	r0, #0
	mov	r8, r0
.L080C1AB0:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080C1ACE
.L080C1ABA:
	cmp	r3, #0
	beq	.L080C1ACA
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1ACA:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C1ACE:
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C1ABA
	adds	r5, r3, #0
	ldr	r0, [sp, #0x84]
	cmp	r0, #1
	bne	.L080C1AF0
	cmp	r5, #0
	beq	.L080C1AEC
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1AEC:
	adds	r5, #0x10
	b	.L080C1B12
.L080C1AF0:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1B10
.L080C1AF8:
	cmp	r2, #0
	beq	.L080C1B08
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1B08:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1AF8
.L080C1B10:
	adds	r5, r2, #0
.L080C1B12:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C1B22
.L080C1B1C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1B1C
.L080C1B22:
	cmp	r0, #0
	beq	.L080C1B2A
	bl	func_080CFAE4
.L080C1B2A:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C1B36:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xe8
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C1B50
	ldrh	r3, [r2, #4]
.L080C1B50:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1B84
	cmp	r1, #0
	beq	.L080C1B76
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1B76:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C1C4A
	.word	0x03000000
	.byte	0x00
	.byte	0x05
.L080C1B84:
	str	r1, [sp, #0xd0]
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
	bhs	.L080C1B9E
	adds	r0, r1, #0
.L080C1B9E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C1BBC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C1BC0
	mov	r0, r8
	bl	func_080D3378
	b	.L080C1BC0
.L080C1BBC:
	movs	r0, #0
	mov	r8, r0
.L080C1BC0:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C1BE8
.L080C1BCE:
	cmp	r3, #0
	beq	.L080C1BDE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1BDE:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C1BCE
.L080C1BE8:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x8c]
	cmp	r0, #1
	bne	.L080C1C04
	cmp	r5, #0
	beq	.L080C1C00
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1C00:
	adds	r5, #0x10
	b	.L080C1C26
.L080C1C04:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1C24
.L080C1C0C:
	cmp	r2, #0
	beq	.L080C1C1C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1C1C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1C0C
.L080C1C24:
	adds	r5, r2, #0
.L080C1C26:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C1C36
.L080C1C30:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1C30
.L080C1C36:
	cmp	r0, #0
	beq	.L080C1C3E
	bl	func_080CFAE4
.L080C1C3E:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C1C4A:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r7, [pc, #0x190]
	add	r7, sb
	ldr	r1, [r7]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r5, r0, #0
	movs	r4, #0xb4
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080C1C72
	bl	func_08000608
.L080C1C72:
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
	ldr	r5, [pc, #0x14c]
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C1CA6
	bl	func_08000608
.L080C1CA6:
	str	r4, [r5]
	ldr	r0, [pc, #0x140]
	add	r0, sb
	ldrb	r0, [r0]
	strh	r0, [r4]
	ldr	r0, [pc, #0x13c]
	add	r0, sb
	ldrb	r0, [r0]
	strh	r0, [r4, #2]
	ldr	r0, [pc, #0x138]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #0xc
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
	movs	r7, #0xb9
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080C1CFC
	bl	func_08000608
.L080C1CFC:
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
	ldr	r6, [pc, #0xd8]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080C1D2A
	bl	func_08000608
.L080C1D2A:
	str	r4, [r6]
	ldr	r0, [r7]
	ldr	r1, [pc, #0xcc]
	bl	func_0805E5A4
	ldr	r4, [r6]
	ldr	r5, [pc, #0xc8]
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #0xa
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	strh	r1, [r0, #8]
	ldr	r0, [r6]
	mov	r2, sl
	strb	r2, [r0, #0x18]
	movs	r4, #0xba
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
	movs	r4, #0xbb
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
	beq	.L080C1DB0
	ldrh	r3, [r4, #4]
.L080C1DB0:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x50]
	adds	r2, r2, r0
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r1, sp, #0x18
	mov	sl, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1E08
	cmp	r1, #0
	beq	.L080C1DDA
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1DDA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C1ECC
	.word	0x052C0000
	.word	0x05A40000
	.word	0x08B40000
	.word	0x08B50000
	.word	0x087C0000
	.word	0x05CC0000
	.word	0x091A0000
	.word	0x08840000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C1E08:
	str	r1, [sp, #0xd0]
	add	r1, sp, #0x94
	movs	r5, #1
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0xd0]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C1E24
	adds	r0, r1, #0
.L080C1E24:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C1E42
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C1E46
	mov	r0, r8
	bl	func_080D3378
	b	.L080C1E46
.L080C1E42:
	movs	r0, #0
	mov	r8, r0
.L080C1E46:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080C1E64
.L080C1E50:
	cmp	r3, #0
	beq	.L080C1E60
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1E60:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C1E64:
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C1E50
	adds	r5, r3, #0
	ldr	r1, [sp, #0x94]
	cmp	r1, #1
	bne	.L080C1E86
	cmp	r5, #0
	beq	.L080C1E82
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1E82:
	adds	r5, #0x10
	b	.L080C1EA8
.L080C1E86:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1EA6
.L080C1E8E:
	cmp	r2, #0
	beq	.L080C1E9E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1E9E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1E8E
.L080C1EA6:
	adds	r5, r2, #0
.L080C1EA8:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C1EB8
.L080C1EB2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1EB2
.L080C1EB8:
	cmp	r0, #0
	beq	.L080C1EC0
	bl	func_080CFAE4
.L080C1EC0:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C1ECC:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xbc
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C1EE6
	ldrh	r3, [r2, #4]
.L080C1EE6:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C1F18
	cmp	r1, #0
	beq	.L080C1F0C
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1F0C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C1FE0
	.word	0x05000340
.L080C1F18:
	str	r1, [sp, #0xd0]
	movs	r0, #1
	add	r1, sp, #0x9c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd0]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C1F34
	adds	r0, r1, #0
.L080C1F34:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C1F52
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C1F56
	mov	r0, r8
	bl	func_080D3378
	b	.L080C1F56
.L080C1F52:
	movs	r0, #0
	mov	r8, r0
.L080C1F56:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C1F7E
.L080C1F64:
	cmp	r3, #0
	beq	.L080C1F74
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1F74:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C1F64
.L080C1F7E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L080C1F9A
	cmp	r5, #0
	beq	.L080C1F96
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1F96:
	adds	r5, #0x10
	b	.L080C1FBC
.L080C1F9A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C1FBA
.L080C1FA2:
	cmp	r2, #0
	beq	.L080C1FB2
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C1FB2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C1FA2
.L080C1FBA:
	adds	r5, r2, #0
.L080C1FBC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C1FCC
.L080C1FC6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C1FC6
.L080C1FCC:
	cmp	r0, #0
	beq	.L080C1FD4
	bl	func_080CFAE4
.L080C1FD4:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C1FE0:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x208]
	add	r1, sb
	ldr	r1, [r1]
	movs	r7, #0x80
	lsls	r7, r7, #1
	movs	r2, #0
	adds	r3, r7, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r6, #0xbe
	lsls	r6, r6, #3
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080C200A
	bl	func_08000608
.L080C200A:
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
	ldr	r5, [pc, #0x1c4]
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C203A
	bl	func_08000608
.L080C203A:
	str	r4, [r5]
	ldr	r0, [r6]
	movs	r1, #0x98
	lsls	r1, r1, #4
	add	r1, sb
	ldr	r2, [r1]
	movs	r1, #0x54
	muls	r1, r2, r1
	ldr	r2, [pc, #0x1ac]
	adds	r1, r1, r2
	bl	func_0805E5A4
	ldr	r1, [r5]
	ldr	r0, [pc, #0x1a4]
	add	r0, sb
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r5]
	ldr	r0, [pc, #0x1a0]
	add	r0, sb
	ldrb	r0, [r0]
	strh	r0, [r1, #2]
	ldr	r4, [r5]
	ldr	r0, [pc, #0x198]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #4
	strh	r0, [r1, #4]
	ldr	r1, [r5]
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	ldr	r0, [r5]
	strb	r2, [r0, #0x18]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x178]
	add	r1, sb
	ldr	r1, [r1]
	movs	r2, #0
	adds	r3, r7, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r5, #0xd4
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C20AC
	bl	func_08000608
.L080C20AC:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r3, #0
	str	r3, [sp, #0xc0]
.L080C20BA:
	movs	r7, #0
	ldr	r4, [sp, #0xc0]
	lsls	r4, r4, #2
	mov	sl, r4
	ldr	r5, [sp, #0xc0]
	lsls	r5, r5, #4
	mov	r8, r5
.L080C20C8:
	ldr	r0, [sp, #0xc0]
	add	r0, sl
	adds	r5, r0, r7
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r6, #0
	strh	r6, [r4]
	strh	r6, [r4, #2]
	strh	r6, [r4, #4]
	strh	r6, [r4, #6]
	strh	r6, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #0xc]
	movs	r1, #0
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	lsls	r6, r5, #2
	mov	r2, sb
	adds	r5, r6, r2
	ldr	r3, [pc, #0x114]
	adds	r5, r5, r3
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C2104
	bl	func_08000608
.L080C2104:
	str	r4, [r5]
	mov	r4, sb
	adds	r0, r6, r4
	ldr	r5, [pc, #0x100]
	adds	r0, r0, r5
	ldr	r1, [r0]
	lsls	r0, r7, #4
	adds	r0, #0x50
	strh	r0, [r1]
	adds	r0, r6, r4
	adds	r0, r0, r5
	ldr	r1, [r0]
	mov	r0, r8
	adds	r0, #0x28
	strh	r0, [r1, #2]
	adds	r0, r6, r4
	adds	r0, r0, r5
	ldr	r4, [r0]
	ldr	r5, [pc, #0xe4]
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	mov	r1, sb
	adds	r0, r6, r1
	ldr	r2, [pc, #0xd0]
	adds	r0, r0, r2
	ldr	r1, [r0]
	movs	r0, #5
	strh	r0, [r1, #4]
	mov	r3, sb
	adds	r0, r6, r3
	adds	r0, r0, r2
	ldr	r0, [r0]
	movs	r4, #1
	strh	r4, [r0, #8]
	adds	r0, r6, r3
	adds	r0, r0, r2
	ldr	r0, [r0]
	movs	r6, #1
	strb	r6, [r0, #0x18]
	adds	r7, #1
	cmp	r7, #4
	ble	.L080C20C8
	movs	r0, #0xd4
	lsls	r0, r0, #3
	add	r0, sb
	ldr	r0, [r0]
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
	movs	r1, #0xe1
	lsls	r1, r1, #3
	add	r1, sb
	add	r0, sp, #0x18
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r6, r7}
	stm	r1!, {r4, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xe2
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
	beq	.L080C21C0
	ldrh	r3, [r4, #4]
.L080C21C0:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x50]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C2218
	cmp	r1, #0
	beq	.L080C21E6
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C21E6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C22E4
	.word	0x052C0000
	.word	0x05F40000
	.word	0x042C0000
	.word	0x08B40000
	.word	0x08B50000
	.word	0x084C0000
	.word	0x05340000
	.word	0x06A40000
	.word	0x08540000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C2218:
	str	r1, [sp, #0xd0]
	add	r1, sp, #0xa4
	movs	r3, #1
	str	r3, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0xd0]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080C2236
	mov	r0, sl
.L080C2236:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C2254
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C2258
	mov	r0, r8
	bl	func_080D3378
	b	.L080C2258
.L080C2254:
	movs	r0, #0
	mov	r8, r0
.L080C2258:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0xd0]
	cmp	r2, r5
	beq	.L080C2280
.L080C2266:
	cmp	r3, #0
	beq	.L080C2276
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2276:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	bne	.L080C2266
.L080C2280:
	adds	r5, r3, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L080C229E
	cmp	r5, #0
	beq	.L080C229A
	adds	r0, r5, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C229A:
	adds	r5, #0x10
	b	.L080C22C0
.L080C229E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C22BE
.L080C22A6:
	cmp	r2, #0
	beq	.L080C22B6
	adds	r0, r2, #0
	add	r1, sp, #0x18
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C22B6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C22A6
.L080C22BE:
	adds	r5, r2, #0
.L080C22C0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C22D0
.L080C22CA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C22CA
.L080C22D0:
	cmp	r0, #0
	beq	.L080C22D8
	bl	func_080CFAE4
.L080C22D8:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C22E4:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xe3
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C22FE
	ldrh	r3, [r2, #4]
.L080C22FE:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C2330
	cmp	r1, #0
	beq	.L080C2324
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2324:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C23F8
	.word	0x050002A0
.L080C2330:
	str	r1, [sp, #0xd0]
	movs	r0, #1
	add	r1, sp, #0xac
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd0]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C234C
	adds	r0, r1, #0
.L080C234C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C236A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C236E
	mov	r0, r8
	bl	func_080D3378
	b	.L080C236E
.L080C236A:
	movs	r0, #0
	mov	r8, r0
.L080C236E:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C2396
.L080C237C:
	cmp	r3, #0
	beq	.L080C238C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C238C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C237C
.L080C2396:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xac]
	cmp	r1, #1
	bne	.L080C23B2
	cmp	r5, #0
	beq	.L080C23AE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C23AE:
	adds	r5, #0x10
	b	.L080C23D4
.L080C23B2:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C23D2
.L080C23BA:
	cmp	r2, #0
	beq	.L080C23CA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C23CA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C23BA
.L080C23D2:
	adds	r5, r2, #0
.L080C23D4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C23E4
.L080C23DE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C23DE
.L080C23E4:
	cmp	r0, #0
	beq	.L080C23EC
	bl	func_080CFAE4
.L080C23EC:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C23F8:
	ldr	r0, [sp, #0xc0]
	adds	r0, #1
	str	r0, [sp, #0xc0]
	cmp	r0, #4
	bgt	.L080C2404
	b	.L080C20BA
.L080C2404:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0xa6
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r5, #0xc3
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C242E
	bl	func_08000608
.L080C242E:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r1, #0
	str	r1, [sp, #0xc0]
.L080C243C:
	movs	r7, #0
	ldr	r2, [sp, #0xc0]
	lsls	r2, r2, #2
	mov	sl, r2
	ldr	r3, [sp, #0xc0]
	lsls	r3, r3, #4
	mov	r8, r3
	ldr	r4, [sp, #0xc0]
	adds	r4, #1
	str	r4, [sp, #0xc8]
.L080C2450:
	ldr	r0, [sp, #0xc0]
	add	r0, sl
	adds	r5, r0, r7
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r6, #0
	strh	r6, [r4]
	strh	r6, [r4, #2]
	strh	r6, [r4, #4]
	strh	r6, [r4, #6]
	strh	r6, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #0xc]
	movs	r1, #0
	strb	r1, [r4, #0x10]
	strb	r1, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r1, [r4, #0x18]
	lsls	r6, r5, #2
	mov	r2, sb
	adds	r5, r6, r2
	ldr	r3, [pc, #0xf8]
	adds	r5, r5, r3
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C248C
	bl	func_08000608
.L080C248C:
	str	r4, [r5]
	mov	r4, sb
	adds	r0, r6, r4
	ldr	r5, [pc, #0xe4]
	adds	r0, r0, r5
	ldr	r1, [r0]
	lsls	r0, r7, #4
	adds	r0, #0x50
	strh	r0, [r1]
	adds	r0, r6, r4
	adds	r0, r0, r5
	ldr	r1, [r0]
	mov	r0, r8
	adds	r0, #0x28
	strh	r0, [r1, #2]
	adds	r0, r6, r4
	adds	r0, r0, r5
	ldr	r4, [r0]
	ldr	r5, [pc, #0xc8]
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	mov	r1, sb
	adds	r0, r6, r1
	ldr	r2, [pc, #0xb4]
	adds	r0, r0, r2
	ldr	r1, [r0]
	movs	r0, #6
	strh	r0, [r1, #4]
	mov	r3, sb
	adds	r0, r6, r3
	adds	r0, r0, r2
	ldr	r0, [r0]
	movs	r4, #1
	strh	r4, [r0, #8]
	adds	r0, r6, r3
	adds	r0, r0, r2
	ldr	r0, [r0]
	movs	r6, #1
	strb	r6, [r0, #0x18]
	adds	r7, #1
	cmp	r7, #4
	ble	.L080C2450
	movs	r0, #0xc3
	lsls	r0, r0, #3
	add	r0, sb
	ldr	r0, [r0]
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
	movs	r1, #0xd0
	lsls	r1, r1, #3
	add	r1, sb
	add	r0, sp, #0x18
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r6, r7}
	stm	r1!, {r4, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xd1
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
	beq	.L080C2548
	ldrh	r3, [r4, #4]
.L080C2548:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C2584
	cmp	r1, #0
	beq	.L080C256E
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C256E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C2650
	.word	0x061C0000
	.word	0x085C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C2584:
	str	r1, [sp, #0xd0]
	add	r1, sp, #0xb4
	movs	r3, #1
	str	r3, [r1]
	ldr	r0, [r6]
	ldr	r4, [sp, #0xd0]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080C25A2
	mov	r0, sl
.L080C25A2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C25C0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C25C4
	mov	r0, r8
	bl	func_080D3378
	b	.L080C25C4
.L080C25C0:
	movs	r0, #0
	mov	r8, r0
.L080C25C4:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r5, [sp, #0xd0]
	cmp	r2, r5
	beq	.L080C25EC
.L080C25D2:
	cmp	r3, #0
	beq	.L080C25E2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C25E2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	bne	.L080C25D2
.L080C25EC:
	adds	r5, r3, #0
	mov	r0, sl
	ldr	r1, [r0]
	cmp	r1, #1
	bne	.L080C260A
	cmp	r5, #0
	beq	.L080C2606
	adds	r0, r5, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2606:
	adds	r5, #0x10
	b	.L080C262C
.L080C260A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C262A
.L080C2612:
	cmp	r2, #0
	beq	.L080C2622
	adds	r0, r2, #0
	add	r1, sp, #0x18
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2622:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C2612
.L080C262A:
	adds	r5, r2, #0
.L080C262C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C263C
.L080C2636:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C2636
.L080C263C:
	cmp	r0, #0
	beq	.L080C2644
	bl	func_080CFAE4
.L080C2644:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C2650:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xd2
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C266A
	ldrh	r3, [r2, #4]
.L080C266A:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C269C
	cmp	r1, #0
	beq	.L080C2690
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2690:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C2764
	.word	0x050002C0
.L080C269C:
	str	r1, [sp, #0xd0]
	movs	r0, #1
	add	r1, sp, #0xbc
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd0]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C26B8
	adds	r0, r1, #0
.L080C26B8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C26D6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C26DA
	mov	r0, r8
	bl	func_080D3378
	b	.L080C26DA
.L080C26D6:
	movs	r0, #0
	mov	r8, r0
.L080C26DA:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C2702
.L080C26E8:
	cmp	r3, #0
	beq	.L080C26F8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C26F8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C26E8
.L080C2702:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xbc]
	cmp	r1, #1
	bne	.L080C271E
	cmp	r5, #0
	beq	.L080C271A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C271A:
	adds	r5, #0x10
	b	.L080C2740
.L080C271E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C273E
.L080C2726:
	cmp	r2, #0
	beq	.L080C2736
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2736:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C2726
.L080C273E:
	adds	r5, r2, #0
.L080C2740:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C2750
.L080C274A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C274A
.L080C2750:
	cmp	r0, #0
	beq	.L080C2758
	bl	func_080CFAE4
.L080C2758:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C2764:
	ldr	r0, [sp, #0xc8]
	str	r0, [sp, #0xc0]
	cmp	r0, #4
	bgt	.L080C276E
	b	.L080C243C
.L080C276E:
	add	sp, #0xd8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080C1100, .-func_080C1100

@ ------------------------------------------------------------
@ func_080C2780  @ ROM 0x0C2780  (2924 bytes, 1316 ins)  [Stan: func_080C2D54 @ 080C2D54]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C2780
	.type func_080C2780, %function
func_080C2780:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x58
	mov	r8, r0
	ldr	r0, [pc, #0x244]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C2836
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xf4
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C27B2
	ldrh	r2, [r3, #4]
.L080C27B2:
	ldr	r0, [pc, #0x224]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r0, #0xf9
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C27D6
	ldrh	r2, [r0, #4]
.L080C27D6:
	ldr	r0, [pc, #0x204]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r0, #0xfe
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C27FA
	ldrh	r2, [r0, #4]
.L080C27FA:
	ldr	r0, [pc, #0x1e4]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	movs	r4, #0xef
	lsls	r4, r4, #3
	add	r4, r8
	movs	r5, #3
.L080C280E:
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080C282E
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [r4]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080C282E:
	adds	r4, #8
	subs	r5, #1
	cmp	r5, #0
	bge	.L080C280E
.L080C2836:
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	movs	r1, #0xa9
	lsls	r1, r1, #3
	add	r1, r8
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080C2860
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r1]
	str	r1, [r0]
	ldr	r1, [pc, #0x18c]
	add	r1, r8
	ldrh	r1, [r1]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080C2860:
	ldr	r0, [pc, #0x184]
	add	r0, r8
	ldr	r1, [r0]
	cmp	r1, #4
	bne	.L080C2874
	ldr	r0, [pc, #0x180]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080C2884
.L080C2874:
	cmp	r1, #3
	bne	.L080C28AA
	movs	r0, #0x8a
	lsls	r0, r0, #4
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #2
	beq	.L080C28AA
.L080C2884:
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xab
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C289E
	ldrh	r2, [r3, #4]
.L080C289E:
	ldr	r0, [pc, #0x150]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080C28AA:
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xb0
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C28C4
	ldrh	r2, [r3, #4]
.L080C28C4:
	ldr	r0, [pc, #0x12c]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r0, [pc, #0x124]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C28FE
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r0, #0xeb
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C28F2
	ldrh	r2, [r0, #4]
.L080C28F2:
	ldr	r0, [pc, #0x108]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080C28FE:
	ldr	r0, [pc, #0x100]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #9
	beq	.L080C290A
	b	.L080C2C14
.L080C290A:
	ldr	r1, [pc, #0xf8]
	add	r1, r8
	ldr	r2, [r1]
	ldr	r0, [pc, #0xf4]
	add	r0, r8
	ldrb	r0, [r0]
	subs	r0, #8
	strh	r0, [r2]
	ldr	r1, [r1]
	ldr	r0, [pc, #0xec]
	add	r0, r8
	ldrb	r0, [r0]
	subs	r0, #0x20
	strh	r0, [r1, #2]
	movs	r5, #0xe5
	lsls	r5, r5, #3
	add	r5, r8
	ldr	r0, [r5]
	bl	func_0805E634
	adds	r1, r0, #0
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	blt	.L080C293C
	b	.L080C2BEE
.L080C293C:
	lsls	r0, r1, #0x1d
	cmp	r0, #0
	bge	.L080C2948
	ldr	r1, [r5]
	movs	r0, #0
	strh	r0, [r1, #0x10]
.L080C2948:
	movs	r4, #0xe6
	lsls	r4, r4, #3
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
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xe7
	lsls	r4, r4, #3
	add	r4, r8
	ldr	r6, [r4]
	ldr	r0, [pc, #0x80]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C29A4
	ldrh	r3, [r4, #4]
.L080C29A4:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x6c]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C2A18
	cmp	r1, #0
	beq	.L080C29CC
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C29CC:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C2ADE
	.word	0x0000096B
	.word	0x0000079C
	.word	0x000007C4
	.word	0x000007EC
	.word	0x0000054C
	.word	0x0000089C
	.word	0x000008A4
	.word	0x00000554
	.word	0x0000057C
	.word	0x0000096D
	.word	0x00000754
	.word	0x000008BC
	.word	0x0000072C
	.word	0x000008B4
	.word	0x000008B5
	.word	0x0000086C
	.word	0x06010000
.L080C2A18:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r0, [r5]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080C2A32
	adds	r0, r1, #0
.L080C2A32:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C2A50
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C2A54
	mov	r0, sb
	bl	func_080D3378
	b	.L080C2A54
.L080C2A50:
	movs	r0, #0
	mov	sb, r0
.L080C2A54:
	adds	r4, r0, #0
	str	r4, [sp, #0x54]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r4, [sp, #0x50]
	cmp	r2, r4
	beq	.L080C2A7C
.L080C2A62:
	cmp	r3, #0
	beq	.L080C2A72
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2A72:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x50]
	cmp	r2, r6
	bne	.L080C2A62
.L080C2A7C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080C2A98
	cmp	r4, #0
	beq	.L080C2A94
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2A94:
	adds	r4, #0x10
	b	.L080C2ABA
.L080C2A98:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C2AB8
.L080C2AA0:
	cmp	r2, #0
	beq	.L080C2AB0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2AB0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C2AA0
.L080C2AB8:
	adds	r4, r2, #0
.L080C2ABA:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C2ACA
.L080C2AC4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C2AC4
.L080C2ACA:
	cmp	r0, #0
	beq	.L080C2AD2
	bl	func_080CFAE4
.L080C2AD2:
	ldr	r0, [sp, #0x54]
	add	r0, sb
	ldr	r1, [sp, #0x54]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C2ADE:
	mov	r0, r8
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xe8
	lsls	r2, r2, #3
	add	r2, r8
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C2AF8
	ldrh	r3, [r2, #4]
.L080C2AF8:
	adds	r5, r4, #0
	mov	r0, sp
	ldr	r2, [pc, #0x24]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C2B28
	cmp	r1, #0
	beq	.L080C2B1C
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2B1C:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C2BEE
	.word	0x05000300
.L080C2B28:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080C2B42
	adds	r0, r1, #0
.L080C2B42:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C2B60
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C2B64
	mov	r0, sb
	bl	func_080D3378
	b	.L080C2B64
.L080C2B60:
	movs	r0, #0
	mov	sb, r0
.L080C2B64:
	adds	r4, r0, #0
	str	r4, [sp, #0x54]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x50]
	cmp	r2, r7
	beq	.L080C2B8C
.L080C2B72:
	cmp	r3, #0
	beq	.L080C2B82
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2B82:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x50]
	cmp	r2, r0
	bne	.L080C2B72
.L080C2B8C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080C2BA8
	cmp	r4, #0
	beq	.L080C2BA4
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2BA4:
	adds	r4, #0x10
	b	.L080C2BCA
.L080C2BA8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C2BC8
.L080C2BB0:
	cmp	r2, #0
	beq	.L080C2BC0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2BC0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C2BB0
.L080C2BC8:
	adds	r4, r2, #0
.L080C2BCA:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C2BDA
.L080C2BD4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C2BD4
.L080C2BDA:
	cmp	r0, #0
	beq	.L080C2BE2
	bl	func_080CFAE4
.L080C2BE2:
	ldr	r0, [sp, #0x54]
	add	r0, sb
	ldr	r7, [sp, #0x54]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C2BEE:
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xe6
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C2C08
	ldrh	r2, [r3, #4]
.L080C2C08:
	ldr	r0, [pc, #0x3c]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080C2C14:
	ldr	r0, [pc, #0x34]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C2C20
	b	.L080C2F28
.L080C2C20:
	ldr	r0, [pc, #0x2c]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #2
	beq	.L080C2C60
	cmp	r0, #0
	beq	.L080C2C60
	ldr	r2, [pc, #0x24]
	add	r2, r8
	ldr	r1, [r2]
	ldr	r0, [pc, #0x20]
	add	r0, r8
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r2]
	ldr	r0, [pc, #0x1c]
	add	r0, r8
	ldrb	r0, [r0]
	adds	r0, #0xf
	b	.L080C2C76
	.word	0x0000072C
	.word	0x000008C5
	.word	0x0000089C
	.word	0x000005F4
	.word	0x000008B4
	.word	0x000008B5
.L080C2C60:
	ldr	r2, [pc, #0xb4]
	add	r2, r8
	ldr	r1, [r2]
	ldr	r0, [pc, #0xb4]
	add	r0, r8
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r2]
	ldr	r0, [pc, #0xac]
	add	r0, r8
	ldrb	r0, [r0]
.L080C2C76:
	strh	r0, [r1, #2]
	movs	r5, #0xbe
	lsls	r5, r5, #3
	add	r5, r8
	ldr	r0, [r5]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080C2C8C
	b	.L080C2F02
.L080C2C8C:
	movs	r4, #0xbf
	lsls	r4, r4, #3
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
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xc0
	lsls	r4, r4, #3
	add	r4, r8
	ldr	r6, [r4]
	ldr	r0, [pc, #0x50]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C2CE8
	ldrh	r3, [r4, #4]
.L080C2CE8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x3c]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C2D2C
	cmp	r1, #0
	beq	.L080C2D10
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2D10:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C2DF2
	.word	0x000005F4
	.word	0x0000097D
	.word	0x0000097E
	.word	0x0000084C
	.word	0x06010000
.L080C2D2C:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r0, [r5]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x30]
	add	r1, sp, #0x34
	add	r0, sp, #0x30
	cmp	r4, #1
	bhs	.L080C2D46
	adds	r0, r1, #0
.L080C2D46:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C2D64
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C2D68
	mov	r0, sb
	bl	func_080D3378
	b	.L080C2D68
.L080C2D64:
	movs	r0, #0
	mov	sb, r0
.L080C2D68:
	adds	r4, r0, #0
	str	r4, [sp, #0x54]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r4, [sp, #0x50]
	cmp	r2, r4
	beq	.L080C2D90
.L080C2D76:
	cmp	r3, #0
	beq	.L080C2D86
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2D86:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x50]
	cmp	r2, r6
	bne	.L080C2D76
.L080C2D90:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L080C2DAC
	cmp	r4, #0
	beq	.L080C2DA8
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2DA8:
	adds	r4, #0x10
	b	.L080C2DCE
.L080C2DAC:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C2DCC
.L080C2DB4:
	cmp	r2, #0
	beq	.L080C2DC4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2DC4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C2DB4
.L080C2DCC:
	adds	r4, r2, #0
.L080C2DCE:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C2DDE
.L080C2DD8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C2DD8
.L080C2DDE:
	cmp	r0, #0
	beq	.L080C2DE6
	bl	func_080CFAE4
.L080C2DE6:
	ldr	r0, [sp, #0x54]
	add	r0, sb
	ldr	r1, [sp, #0x54]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C2DF2:
	mov	r0, r8
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xc1
	lsls	r2, r2, #3
	add	r2, r8
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C2E0C
	ldrh	r3, [r2, #4]
.L080C2E0C:
	adds	r5, r4, #0
	mov	r0, sp
	ldr	r2, [pc, #0x24]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C2E3C
	cmp	r1, #0
	beq	.L080C2E30
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2E30:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C2F02
	.word	0x05000280
.L080C2E3C:
	str	r1, [sp, #0x50]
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
	bhs	.L080C2E56
	adds	r0, r1, #0
.L080C2E56:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C2E74
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C2E78
	mov	r0, sb
	bl	func_080D3378
	b	.L080C2E78
.L080C2E74:
	movs	r0, #0
	mov	sb, r0
.L080C2E78:
	adds	r4, r0, #0
	str	r4, [sp, #0x54]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x50]
	cmp	r2, r7
	beq	.L080C2EA0
.L080C2E86:
	cmp	r3, #0
	beq	.L080C2E96
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2E96:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x50]
	cmp	r2, r0
	bne	.L080C2E86
.L080C2EA0:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080C2EBC
	cmp	r4, #0
	beq	.L080C2EB8
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2EB8:
	adds	r4, #0x10
	b	.L080C2EDE
.L080C2EBC:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C2EDC
.L080C2EC4:
	cmp	r2, #0
	beq	.L080C2ED4
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C2ED4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C2EC4
.L080C2EDC:
	adds	r4, r2, #0
.L080C2EDE:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C2EEE
.L080C2EE8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C2EE8
.L080C2EEE:
	cmp	r0, #0
	beq	.L080C2EF6
	bl	func_080CFAE4
.L080C2EF6:
	ldr	r0, [sp, #0x54]
	add	r0, sb
	ldr	r7, [sp, #0x54]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C2F02:
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xbf
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C2F1C
	ldrh	r2, [r3, #4]
.L080C2F1C:
	ldr	r0, [pc, #0xe8]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080C2F28:
	ldr	r2, [pc, #0xe0]
	add	r2, r8
	ldr	r1, [r2]
	ldr	r0, [pc, #0xe0]
	add	r0, r8
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r2]
	ldr	r0, [pc, #0xd8]
	add	r0, r8
	ldrb	r0, [r0]
	strh	r0, [r1, #2]
	ldr	r5, [pc, #0xd4]
	add	r5, r8
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.L080C2F68
	movs	r0, #0xb4
	lsls	r0, r0, #3
	add	r0, r8
	ldr	r4, [r0]
	mov	r0, r8
	bl	func_080C755C
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r0, #0
	strb	r0, [r5]
.L080C2F68:
	movs	r5, #0xb4
	lsls	r5, r5, #3
	add	r5, r8
	ldr	r0, [r5]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080C2F7C
	b	.L080C31FA
.L080C2F7C:
	movs	r4, #0xb5
	lsls	r4, r4, #3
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
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xb6
	lsls	r4, r4, #3
	add	r4, r8
	ldr	r6, [r4]
	ldr	r0, [pc, #0x58]
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C2FD8
	ldrh	r3, [r4, #4]
.L080C2FD8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x44]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C3024
	cmp	r1, #0
	beq	.L080C3000
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C3000:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C30EA
	.word	0x000005F4
	.word	0x000005A4
	.word	0x000008B4
	.word	0x000008B5
	.word	0x000008C4
	.word	0x0000087C
	.word	0x06010000
.L080C3024:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x44]
	ldr	r0, [r5]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x40]
	add	r1, sp, #0x44
	add	r0, sp, #0x40
	cmp	r4, #1
	bhs	.L080C303E
	adds	r0, r1, #0
.L080C303E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C305C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C3060
	mov	r0, sb
	bl	func_080D3378
	b	.L080C3060
.L080C305C:
	movs	r0, #0
	mov	sb, r0
.L080C3060:
	adds	r4, r0, #0
	str	r4, [sp, #0x54]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r4, [sp, #0x50]
	cmp	r2, r4
	beq	.L080C3088
.L080C306E:
	cmp	r3, #0
	beq	.L080C307E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C307E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x50]
	cmp	r2, r6
	bne	.L080C306E
.L080C3088:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x44]
	cmp	r0, #1
	bne	.L080C30A4
	cmp	r4, #0
	beq	.L080C30A0
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C30A0:
	adds	r4, #0x10
	b	.L080C30C6
.L080C30A4:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C30C4
.L080C30AC:
	cmp	r2, #0
	beq	.L080C30BC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C30BC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C30AC
.L080C30C4:
	adds	r4, r2, #0
.L080C30C6:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C30D6
.L080C30D0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C30D0
.L080C30D6:
	cmp	r0, #0
	beq	.L080C30DE
	bl	func_080CFAE4
.L080C30DE:
	ldr	r0, [sp, #0x54]
	add	r0, sb
	ldr	r1, [sp, #0x54]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C30EA:
	mov	r0, r8
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xb7
	lsls	r2, r2, #3
	add	r2, r8
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C3104
	ldrh	r3, [r2, #4]
.L080C3104:
	adds	r5, r4, #0
	mov	r0, sp
	ldr	r2, [pc, #0x24]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C3134
	cmp	r1, #0
	beq	.L080C3128
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C3128:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C31FA
	.word	0x05000380
.L080C3134:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L080C314E
	adds	r0, r1, #0
.L080C314E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C316C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C3170
	mov	r0, sb
	bl	func_080D3378
	b	.L080C3170
.L080C316C:
	movs	r0, #0
	mov	sb, r0
.L080C3170:
	adds	r4, r0, #0
	str	r4, [sp, #0x54]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x50]
	cmp	r2, r7
	beq	.L080C3198
.L080C317E:
	cmp	r3, #0
	beq	.L080C318E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C318E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x50]
	cmp	r2, r0
	bne	.L080C317E
.L080C3198:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x4c]
	cmp	r0, #1
	bne	.L080C31B4
	cmp	r4, #0
	beq	.L080C31B0
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C31B0:
	adds	r4, #0x10
	b	.L080C31D6
.L080C31B4:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C31D4
.L080C31BC:
	cmp	r2, #0
	beq	.L080C31CC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C31CC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C31BC
.L080C31D4:
	adds	r4, r2, #0
.L080C31D6:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C31E6
.L080C31E0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C31E0
.L080C31E6:
	cmp	r0, #0
	beq	.L080C31EE
	bl	func_080CFAE4
.L080C31EE:
	ldr	r0, [sp, #0x54]
	add	r0, sb
	ldr	r7, [sp, #0x54]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C31FA:
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xb5
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C3214
	ldrh	r2, [r3, #4]
.L080C3214:
	ldr	r0, [pc, #0xd4]
	add	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r7, [pc, #0xcc]
	add	r7, r8
	ldr	r6, [pc, #0xcc]
	add	r6, r8
	movs	r5, #0x18
.L080C322A:
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.L080C3252
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xe1
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C324A
	ldrh	r2, [r3, #4]
.L080C324A:
	ldr	r3, [r7]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080C3252:
	adds	r7, #4
	adds	r6, #4
	subs	r5, #1
	cmp	r5, #0
	bge	.L080C322A
	ldr	r0, [pc, #0x98]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C32A0
	ldr	r4, [pc, #0x94]
	add	r4, r8
	ldr	r1, [r4]
	ldr	r0, [pc, #0x90]
	add	r0, r8
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r4]
	ldr	r0, [pc, #0x8c]
	add	r0, r8
	ldrb	r0, [r0]
	strh	r0, [r1, #2]
	mov	r0, r8
	bl	func_08008928
	adds	r5, r0, #0
	movs	r3, #0xba
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C3298
	ldrh	r2, [r3, #4]
.L080C3298:
	ldr	r3, [r4]
	adds	r0, r5, #0
	bl	func_0805E6E0
.L080C32A0:
	ldr	r7, [pc, #0x64]
	add	r7, r8
	ldr	r6, [pc, #0x64]
	add	r6, r8
	movs	r5, #0x18
.L080C32AA:
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.L080C32D2
	mov	r0, r8
	bl	func_08008928
	adds	r4, r0, #0
	movs	r3, #0xd0
	lsls	r3, r3, #3
	add	r3, r8
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C32CA
	ldrh	r2, [r3, #4]
.L080C32CA:
	ldr	r3, [r7]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080C32D2:
	adds	r7, #4
	adds	r6, #4
	subs	r5, #1
	cmp	r5, #0
	bge	.L080C32AA
	add	sp, #0x58
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000005A4
	.word	0x000006A4
	.word	0x00000905
	.word	0x0000096C
	.word	0x000005CC
	.word	0x000008B4
	.word	0x000008B5
	.word	0x0000061C
	.word	0x00000904
	.size func_080C2780, .-func_080C2780

@ ------------------------------------------------------------
@ func_080C3310  @ ROM 0x0C3310  (554 bytes, 254 ins)  [Stan: func_080C38E4 @ 080C38E4]
@   refs: 0x08107AFC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C3310
	.type func_080C3310, %function
func_080C3310:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	mov	sb, r0
	cmp	r1, #0x3c
	beq	.L080C3324
	b	.L080C352A
.L080C3324:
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
	bne	.L080C3348
	movs	r0, #0x81
	lsls	r0, r0, #4
	add	r0, sb
	movs	r1, #0xc0
	lsls	r1, r1, #1
	bl	func_08008C30
.L080C3348:
	ldrb	r0, [r5]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	ldrb	r0, [r5]
	cmp	r0, #9
	bhi	.L080C3378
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
.L080C3378:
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
	bls	.L080C33C0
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
	b	.L080C33DE
	.word	0x0000097B
	.word	0x08107AFC
.L080C33C0:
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
.L080C33DE:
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
	beq	.L080C3434
	cmp	r1, #0
	beq	.L080C3422
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C3422:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C34FA
	.word	0x083C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C3434:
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
	bhs	.L080C344E
	adds	r0, r1, #0
.L080C344E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C346C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080C3470
	mov	r0, sl
	bl	func_080D3378
	b	.L080C3470
.L080C346C:
	movs	r0, #0
	mov	sl, r0
.L080C3470:
	adds	r4, r0, #0
	str	r4, [sp, #0x40]
	ldr	r2, [r5]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x3c]
	cmp	r2, r7
	beq	.L080C3498
.L080C347E:
	cmp	r3, #0
	beq	.L080C348E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C348E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x3c]
	cmp	r2, r0
	bne	.L080C347E
.L080C3498:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L080C34B4
	cmp	r4, #0
	beq	.L080C34B0
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C34B0:
	adds	r4, #0x10
	b	.L080C34D6
.L080C34B4:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080C34D4
.L080C34BC:
	cmp	r2, #0
	beq	.L080C34CC
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C34CC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C34BC
.L080C34D4:
	adds	r4, r2, #0
.L080C34D6:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C34E6
.L080C34E0:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C34E0
.L080C34E6:
	cmp	r0, #0
	beq	.L080C34EE
	bl	func_080CFAE4
.L080C34EE:
	ldr	r0, [sp, #0x40]
	add	r0, sl
	ldr	r7, [sp, #0x40]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080C34FA:
	ldr	r0, [pc, #0x40]
	add	r0, sb
	ldrb	r1, [r0]
	cmp	r1, #0
	bne	.L080C352A
	ldr	r0, [pc, #0x38]
	add	r0, sb
	strb	r1, [r0]
	ldr	r1, [pc, #0x38]
	add	r1, sb
	movs	r0, #5
	str	r0, [r1]
	movs	r0, #0x81
	lsls	r0, r0, #4
	add	r0, sb
	movs	r1, #0x80
	lsls	r1, r1, #1
	bl	func_08008C30
	ldr	r0, [pc, #0x24]
	add	r0, sb
	movs	r1, #0xbb
	bl	func_08008B74
.L080C352A:
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000097B
	.word	0x0000097F
	.word	0x0000089C
	.word	0x00000818
	.size func_080C3310, .-func_080C3310

@ ------------------------------------------------------------
@ func_080C354C  @ ROM 0x0C354C  (248 bytes, 117 ins)  [Stan: func_080C3B18 @ 080C3B18]
@   refs: 0x08107ADC, 0x08107B00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C354C
	.type func_080C354C, %function
func_080C354C:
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
	ldr	r0, [pc, #0x2c]
	adds	r1, r2, r0
	movs	r3, #0x98
	lsls	r3, r3, #4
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
	bhi	.L080C3598
	movs	r5, #0x8b
	lsls	r5, r5, #4
	adds	r1, r2, r5
	movs	r0, #0
	b	.L080C3620
	.word	0x7B000000
	.word	0x09840810
	.word	0x09880000
	.byte	0x00
	.byte	0x00
.L080C3598:
	subs	r0, r1, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080C35AC
	movs	r0, #0x8b
	lsls	r0, r0, #4
	adds	r1, r2, r0
	movs	r0, #1
	b	.L080C3620
.L080C35AC:
	subs	r0, r1, #6
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080C35C0
	movs	r3, #0x8b
	lsls	r3, r3, #4
	adds	r1, r2, r3
	movs	r0, #2
	b	.L080C3620
.L080C35C0:
	adds	r0, r1, #0
	subs	r0, #9
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	bhi	.L080C35D6
	movs	r4, #0x8b
	lsls	r4, r4, #4
	adds	r1, r2, r4
	movs	r0, #3
	b	.L080C3620
.L080C35D6:
	adds	r0, r1, #0
	subs	r0, #0xb
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080C35EC
	movs	r5, #0x8b
	lsls	r5, r5, #4
	adds	r1, r2, r5
	movs	r0, #4
	b	.L080C3620
.L080C35EC:
	adds	r0, r1, #0
	subs	r0, #0xe
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080C3602
	movs	r0, #0x8b
	lsls	r0, r0, #4
	adds	r1, r2, r0
	movs	r0, #5
	b	.L080C3620
.L080C3602:
	adds	r0, r1, #0
	subs	r0, #0x11
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080C3618
	movs	r3, #0x8b
	lsls	r3, r3, #4
	adds	r1, r2, r3
	movs	r0, #6
	b	.L080C3620
.L080C3618:
	movs	r4, #0x8b
	lsls	r4, r4, #4
	adds	r1, r2, r4
	movs	r0, #7
.L080C3620:
	str	r0, [r1]
	ldr	r1, [pc, #0x20]
	movs	r5, #0x8b
	lsls	r5, r5, #4
	adds	r0, r2, r5
	ldr	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldrb	r1, [r0, #1]
	lsls	r0, r1, #1
	adds	r0, r0, r1
	ldr	r3, [pc, #0x10]
	adds	r1, r2, r3
	strb	r0, [r1]
	add	sp, #0x1c
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x08107ADC
	.word	0x0000097C
	.size func_080C354C, .-func_080C354C

@ ------------------------------------------------------------
@ func_080C364C  @ ROM 0x0C364C  (200 bytes, 100 ins)  [Stan: func_080C3C18 @ 080C3C18]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C364C
	.type func_080C364C, %function
func_080C364C:
	push	{r4, lr}
	ldr	r1, [pc, #0xc4]
	adds	r2, r0, r1
	movs	r1, #2
	str	r1, [r2]
	ldr	r2, [pc, #0xc0]
	adds	r1, r0, r2
	movs	r2, #0
	movs	r3, #1
	strb	r3, [r1]
	ldr	r4, [pc, #0xb8]
	adds	r1, r0, r4
	strb	r2, [r1]
	subs	r4, #0x29
	adds	r1, r0, r4
	str	r2, [r1]
	adds	r4, #8
	adds	r1, r0, r4
	str	r2, [r1]
	subs	r4, #4
	adds	r1, r0, r4
	str	r2, [r1]
	adds	r4, #8
	adds	r1, r0, r4
	str	r2, [r1]
	adds	r4, #4
	adds	r1, r0, r4
	str	r2, [r1]
	adds	r4, #0xbc
	adds	r1, r0, r4
	strb	r3, [r1]
	adds	r4, #1
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r4, #1
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r4, #1
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r4, #1
	adds	r1, r0, r4
	strb	r3, [r1]
	ldr	r3, [pc, #0x7c]
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #4
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r3, #2
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r4, #2
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r3, #9
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #0xc
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r3, #1
	adds	r1, r0, r3
	strb	r2, [r1]
	subs	r4, #0xc6
	adds	r3, r0, r4
	movs	r1, #0x78
	strb	r1, [r3]
	ldr	r1, [pc, #0x4c]
	adds	r3, r0, r1
	movs	r1, #0x98
	strb	r1, [r3]
	ldr	r3, [pc, #0x48]
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #2
	adds	r1, r0, r4
	strb	r2, [r1]
	adds	r3, #2
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #2
	adds	r1, r0, r4
	strb	r2, [r1]
	ldr	r1, [pc, #0x34]
	adds	r3, r0, r1
	movs	r1, #0x19
	strb	r1, [r3]
	ldr	r3, [pc, #0x30]
	adds	r1, r0, r3
	strb	r2, [r1]
	adds	r4, #0xc5
	adds	r1, r0, r4
	strb	r2, [r1]
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	strb	r2, [r0]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008C5
	.word	0x0000096D
	.word	0x000008B5
	.word	0x000008B7
	.word	0x0000097B
	.word	0x0000097E
	.word	0x0000097F
	.size func_080C364C, .-func_080C364C

@ ------------------------------------------------------------
@ func_080C3738  @ ROM 0x0C3738  (176 bytes, 78 ins)  [Stan: func_080C3D04 @ 080C3D04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C3738
	.type func_080C3738, %function
func_080C3738:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa8
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x80]
	movs	r1, #0
	str	r1, [sp, #0x84]
	movs	r2, #0
	str	r2, [sp, #0x88]
	movs	r3, #0
	str	r3, [sp, #0x8c]
	movs	r4, #0
	str	r4, [sp, #0x90]
	movs	r6, #0
	str	r6, [sp, #0x94]
	str	r0, [sp, #0x98]
	str	r1, [sp, #0x9c]
	str	r2, [sp, #0xa0]
	ldr	r3, [pc, #0x80]
	adds	r0, r7, r3
	movs	r1, #0x18
.L080C376A:
	strb	r2, [r0]
	strb	r2, [r0, #1]
	adds	r0, #4
	subs	r1, #1
	cmp	r1, #0
	bge	.L080C376A
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r4, #0xba
	lsls	r4, r4, #5
	adds	r1, r4, #0
	strh	r1, [r2]
	strh	r1, [r0]
	ldr	r6, [pc, #0x60]
	ldr	r0, [r6, r7]
	mov	sl, r0
	adds	r0, r7, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008928
	str	r0, [sp, #0xa4]
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	ldr	r2, [pc, #0x38]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sl
	mov	r1, sb
	ldr	r2, [sp, #0xa4]
	adds	r3, r5, #0
	bl	func_08050AC8
	ldr	r4, [r6, r7]
	adds	r0, r7, #0
	bl	func_080C7588
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_08050BDC
	ldr	r3, [pc, #0x14]
	adds	r0, r7, r3
	bl	func_080C4B78
	movs	r0, r0
	.word	0x00000904
	.word	0x0000051C
	.word	0x00000814
	.word	0x0000089C
	.size func_080C3738, .-func_080C3738

@ ------------------------------------------------------------
@ func_080C37F8  @ ROM 0x0C37F8  (2576 bytes, 451 ins)  [Stan: sub_080C3DC4 @ 080C3DC4]
@   refs: 0x080C386C, 0x080C3D78, 0x080C4210
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C37F8
	.type func_080C37F8, %function
func_080C37F8:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r6, [pc, #0x58]
	adds	r4, r7, r6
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
	ldr	r2, [pc, #0x28]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	mov	r2, sl
	adds	r3, r5, #0
	bl	func_08050AC8
	cmp	r0, #6
	bls	.L080C3856
	b	.L080C3B5C
.L080C3856:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000051C
	.word	0x00000814
	.word	0x080C386C
	.word	0x080C3888
	.word	0x080C3B5C
	.word	0x080C3B5C
	.word	0x080C39D4
	.word	0x080C3B5C
	.word	0x080C3B5C
	.word	0x080C3B5C
	.word	0x2B089B20
	.word	0x4C02D106
	.word	0x20011939
	.word	0xE1616008
	.word	0x0000089C
	.word	0x2E059E20
	.word	0x2001D15E
	.word	0x99289027
	.word	0xD1002900
	.word	0x4A28E156
	.word	0x680018B8
	.word	0xF918F78D
	.word	0x93202306
	.word	0x94212400
	.word	0xF7FF1C38
	.word	0x2200FEC3
	.word	0x19B84E22
	.word	0x70022118
	.word	0x30047042
	.word	0x29003901
	.word	0x481FDAF9
	.word	0x6822183C
	.word	0x42486811
	.word	0x28004308
	.word	0x491CDB0E
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFD44F745
	.word	0xF7451C38
	.word	0x6882F825
	.word	0x69126821
	.word	0xFBE2F00F
	.word	0x68006820
	.word	0x43024242
	.word	0xDA0A2A00
	.word	0x187C4910
	.word	0xF7441C38
	.word	0x6820FF59
	.word	0x42426800
	.word	0x2A004302
	.word	0x4A0BDBF6
	.word	0x682018BC
	.word	0x300C490A
	.word	0x23012201
	.word	0xFD0CF745
	.word	0xF7451C38
	.word	0x6882F803
	.word	0x69126821
	.word	0xFBC0F00F
	.word	0x0000E106
	.word	0x0000051C
	.word	0x00000904
	.word	0x00000544
	.word	0x00000889
	.word	0x2B049B20
	.word	0x2401D10E
	.word	0x9E269425
	.word	0xD1002E00
	.word	0x4903E0F4
	.word	0x68001878
	.word	0xF8B6F78D
	.word	0xE0102205
	.word	0x0000051C
	.word	0x2C039C20
	.word	0x2601D112
	.word	0x98249623
	.word	0xD1002800
	.word	0x4905E0E2
	.word	0x68001878
	.word	0xF8A4F78D
	.word	0x92202204
	.word	0x93212300
	.word	0x0000E0D8
	.word	0x0000051C
	.word	0x19384C07
	.word	0xF78D6800
	.word	0x9E20F897
	.word	0xD1002E00
	.word	0x2E06E0CC
	.word	0xE0C9D100
	.word	0x96203601
	.word	0x0000E0C6
	.word	0x0000051C
	.word	0xDC052E05
	.word	0xDB002E04
	.word	0x2E01E0BE
	.word	0xE002D00C
	.word	0xD1002E06
	.word	0x4903E088
	.word	0x68001878
	.word	0xF886F78D
	.word	0x0000E0B2
	.word	0x0000051C
	.word	0x2A089A20
	.word	0xE0ABD900
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x080C3A14
	.word	0x080C3A38
	.word	0x080C3B5C
	.word	0x080C3A58
	.word	0x080C3A70
	.word	0x080C3A88
	.word	0x080C3AA0
	.word	0x080C3AB8
	.word	0x080C3B5C
	.word	0x080C3AE4
	.word	0x18F84B03
	.word	0x49036800
	.word	0x4B044A03
	.word	0x0000E03E
	.word	0x0000051C
	.word	0x08107B1C
	.word	0x08107B30
	.word	0x08107B38
	.word	0x19384C03
	.word	0x49036800
	.word	0xF85AF78D
	.word	0x0000E07A
	.word	0x0000051C
	.word	0x08107B40
	.word	0x19B84E03
	.word	0x49036800
	.word	0xF84EF78D
	.word	0x0000E06E
	.word	0x0000051C
	.word	0x08107B6C
	.word	0x18784903
	.word	0x49036800
	.word	0xF842F78D
	.word	0x0000E062
	.word	0x0000051C
	.word	0x08107BD8
	.word	0x18B84A03
	.word	0x49036800
	.word	0xF836F78D
	.word	0x0000E056
	.word	0x0000051C
	.word	0x08107C70
	.word	0x18F84B06
	.word	0x49066800
	.word	0x4B074A06
	.word	0x94002400
	.word	0x94029401
	.word	0xF876F78D
	.word	0x0000E044
	.word	0x0000051C
	.word	0x08107CF4
	.word	0x08107D04
	.word	0x08107D10
	.word	0x19384C03
	.word	0x49036800
	.word	0xF814F78D
	.word	0x0000E034
	.word	0x0000051C
	.word	0x08107D1C
	.word	0x19B84E04
	.word	0xF78D6800
	.word	0x2801F83B
	.word	0x2802D004
	.word	0xE025D00E
	.word	0x0000051C
	.word	0x28009820
	.word	0x2101D102
	.word	0xE01D9120
	.word	0x2A069A20
	.word	0x2307D11A
	.word	0xE0179320
	.word	0x2C009C20
	.word	0x2607D102
	.word	0xE0119620
	.word	0x28069820
	.word	0x2101D10E
	.word	0x22009120
	.word	0x23009221
	.word	0x24009323
	.word	0x26009424
	.word	0x20009625
	.word	0x21009026
	.word	0x92289127
.L080C3B5C:
	ldr	r3, [sp, #0x80]
	cmp	r3, #4
	bne	.L080C3B64
	b	.L080C4020
.L080C3B64:
	cmp	r3, #4
	bgt	.L080C3B70
	cmp	r3, #3
	beq	.L080C3B7E
	bl	func_080C4B6E
.L080C3B70:
	ldr	r4, [sp, #0x80]
	cmp	r4, #5
	bne	.L080C3B7A
	bl	func_080C4514
.L080C3B7A:
	bl	func_080C4B6E
.L080C3B7E:
	ldr	r6, [sp, #0x8c]
	cmp	r6, #0
	bne	.L080C3B88
	bl	func_080C4B6E
.L080C3B88:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0
	bne	.L080C3BDC
	ldr	r2, [pc, #0x3c]
	adds	r1, r7, r2
	movs	r0, #1
	strb	r0, [r1]
	ldr	r3, [pc, #0x38]
	adds	r0, r7, r3
	movs	r1, #0xbe
	bl	func_08008B74
	add	r0, sp, #0x10
	adds	r1, r7, #0
	movs	r2, #1
	bl	func_080C75A0
	ldr	r0, [sp, #0x10]
	adds	r0, #8
	ldr	r4, [pc, #0x24]
	adds	r1, r7, r4
	strb	r0, [r1]
	add	r0, sp, #0x14
	adds	r1, r7, #0
	movs	r2, #1
	bl	func_080C75A0
	ldr	r0, [sp, #0x14]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r6, [pc, #0x10]
	adds	r1, r7, r6
	bl	func_080C455C
	.word	0x000008C5
	.word	0x00000818
	.word	0x0000097D
	.word	0x0000097E
.L080C3BDC:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0x14
	bne	.L080C3BF0
	ldr	r2, [pc, #8]
	adds	r1, r7, r2
	bl	func_080C457E
	movs	r0, r0
	.word	0x00000908
.L080C3BF0:
	ldr	r3, [sp, #0x84]
	cmp	r3, #0x1e
	bne	.L080C3C48
	ldr	r4, [pc, #0x40]
	adds	r1, r7, r4
	movs	r0, #1
	strb	r0, [r1]
	add	r0, sp, #0x18
	adds	r1, r7, #0
	movs	r2, #0x17
	bl	func_080C75A0
	ldr	r0, [sp, #0x18]
	adds	r0, #8
	ldr	r6, [pc, #0x2c]
	adds	r1, r7, r6
	strb	r0, [r1]
	add	r0, sp, #0x1c
	adds	r1, r7, #0
	movs	r2, #0x17
	bl	func_080C75A0
	ldr	r0, [sp, #0x1c]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r2, [pc, #0x1c]
	adds	r1, r7, r2
	strb	r0, [r1]
	ldr	r3, [pc, #0x18]
	adds	r0, r7, r3
.L080C3C2C:
	movs	r1, #0xbe
	bl	func_08008B74
	movs	r5, #0x1f
	bl	func_080C4B6C
	lsrs	r5, r0, #3
	movs	r0, r0
	lsrs	r5, r7, #5
	movs	r0, r0
	lsrs	r6, r7, #5
	movs	r0, r0
	lsrs	r0, r3, #0x20
	movs	r0, r0
.L080C3C48:
	ldr	r4, [sp, #0x84]
	cmp	r4, #0x32
	bne	.L080C3C58
	movs	r6, #0x96
	lsls	r6, r6, #4
	adds	r1, r7, r6
	bl	func_080C45F0
.L080C3C58:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0x3c
	bne	.L080C3D48
	ldr	r1, [pc, #0xd0]
	adds	r0, r7, r1
	movs	r1, #0
	strb	r1, [r0]
	ldr	r2, [pc, #0xcc]
	adds	r0, r7, r2
	strb	r1, [r0]
	movs	r3, #0x96
	lsls	r3, r3, #4
	adds	r0, r7, r3
	strb	r1, [r0]
	ldr	r6, [pc, #0xc0]
	adds	r4, r7, r6
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080C3CA2
	ldr	r1, [pc, #0xb4]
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
.L080C3CA2:
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	movs	r5, #0x3d
	cmp	r2, #0
	bge	.L080C3CCC
.L080C3CB0:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r1, [pc, #0x78]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	blt	.L080C3CB0
.L080C3CCC:
	ldr	r2, [pc, #0x68]
	adds	r4, r7, r2
	ldr	r0, [r4]
	ldr	r1, [pc, #0x68]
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
	ldr	r3, [pc, #0x50]
	adds	r1, r7, r3
	movs	r0, #0x78
	strb	r0, [r1]
	ldr	r6, [pc, #0x4c]
	adds	r1, r7, r6
	movs	r0, #0x51
	strb	r0, [r1]
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080C3D0E
	bl	func_080C4B6C
.L080C3D0E:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r1, [pc, #0x1c]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080C3D0E
	bl	func_080C4B6C
	movs	r0, r0
	.word	0x000008C5
	.word	0x00000908
	.word	0x00000544
	.word	0x00000889
	.word	0x000008B4
	.word	0x000008B5
.L080C3D48:
	ldr	r5, [sp, #0x84]
	adds	r5, #1
	ldr	r2, [sp, #0x84]
	cmp	r2, #0x3c
	bgt	.L080C3D56
	bl	func_080C4B6C
.L080C3D56:
	ldr	r3, [pc, #0x18]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #8
	bls	.L080C3D64
	bl	func_080C4B6C
.L080C3D64:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x000008BC
	.word	0x080C3D78
	.word	0x080C3D9C
	.word	0x080C4B6C
	.word	0x080C3E10
	.word	0x080C3E28
	.word	0x080C3EA4
	.word	0x080C3EDC
	.word	0x080C3F10
	.word	0x080C3F48
	.word	0x080C3F80
	.word	0x0124248C
	.word	0x20021939
	.word	0x4E156008
	.word	0x200819B9
	.word	0x49146008
	.word	0x22011878
	.word	0x4B137002
	.word	0x780818F9
	.word	0x7008380A
	.word	0x19383405
	.word	0x3EA47002
	.word	0x21BE19B8
	.word	0xFED2F744
	.word	0x1C39A808
	.word	0xF0032201
	.word	0x9808FBE3
	.word	0x4A0A3008
	.word	0x700818B9
	.word	0x1C39A809
	.word	0xF0032201
	.word	0x9809FBD9
	.word	0x30180A00
	.word	0x18F94B05
	.word	0xFE2FF000
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008B5
	.word	0x0000097D
	.word	0x0000097E
	.word	0x19394C03
	.word	0x60082005
	.word	0x19B94E02
	.word	0xFE1CF000
	.word	0x000008BC
	.word	0x000008C4
	.word	0x0100208C
	.word	0x20061839
	.word	0x4A156008
	.word	0x200818B9
	.word	0x4B146008
	.word	0x220118F8
	.word	0x4C137002
	.word	0x78081939
	.word	0x7008380A
	.word	0x19B84E11
	.word	0x49117002
	.word	0x21BE1878
	.word	0xFE8CF744
	.word	0x1C39A80A
	.word	0xF0032217
	.word	0x980AFB9D
	.word	0x4A0C3008
	.word	0x700818B9
	.word	0x1C39A80B
	.word	0xF0032217
	.word	0x980BFB93
	.word	0x30180A00
	.word	0x18F94B07
	.word	0xFDE9F000
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008B5
	.word	0x000008C5
	.word	0x00000818
	.word	0x0000097D
	.word	0x0000097E
	.word	0x19394C0A
	.word	0x38017808
	.word	0x70082200
	.word	0x0E000600
	.word	0x35019D21
	.word	0xD0012868
	.word	0xFE56F000
	.word	0x19B84E04
	.word	0x48046002
	.word	0xF0001839
	.word	0x0000FDD5
	.word	0x000008B4
	.word	0x000008BC
	.word	0x000008C4
	.word	0x18B94A09
	.word	0x30017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28883501
	.word	0xF000D001
	.word	0x4B04FE3B
	.word	0x200718F9
	.word	0x4C036008
	.word	0xFDB9F000
	.word	0x000008B4
	.word	0x000008BC
	.word	0x000008C4
	.word	0x19B94E0A
	.word	0x38017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28313501
	.word	0xF000D001
	.word	0x4805FE21
	.word	0x20041839
	.word	0x4A046008
	.word	0xF00018B9
	.word	0x0000FD9F
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x18F94B0A
	.word	0x30017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28713501
	.word	0xF000D001
	.word	0x4C05FE05
	.word	0x20031939
	.word	0x4E046008
	.word	0xF00019B9
	.word	0x0000FD83
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x30019822
	.word	0x28149022
	.word	0x218CD116
	.word	0x18780109
	.word	0x28066800
	.word	0x2296D104
	.word	0x18B90112
	.word	0xFD5CF000
	.word	0x35019D21
	.word	0xD0012802
	.word	0xFDE0F000
	.word	0x18F94B01
	.word	0xFD62F000
	.word	0x00000908
	.word	0x35019D21
	.word	0x2C3C9C22
	.word	0xF000D001
	.word	0x2600FDD3
	.word	0x49129622
	.word	0x70061878
	.word	0x18FC4B11
	.word	0x0136268C
	.word	0x680819B9
	.word	0x480F6020
	.word	0x2001183B
	.word	0x3E0B7018
	.word	0x781019BA
	.word	0x7010300A
	.word	0x29026809
	.word	0xF000D001
	.word	0x2001FDB9
	.word	0x36539024
	.word	0x7800A822
	.word	0x365855F0
	.word	0x7800A822
	.word	0x602155F0
	.word	0xE270A924
	.word	0x000008C5
	.word	0x000008BC
	.word	0x000008C4
.L080C4020:
	ldr	r4, [sp, #0x94]
	cmp	r4, #0
	bne	.L080C402A
	bl	func_080C4B6E
.L080C402A:
	ldr	r6, [sp, #0x84]
	cmp	r6, #0
	bne	.L080C4084
	ldr	r0, [pc, #0x40]
	adds	r1, r7, r0
	movs	r0, #1
	strb	r0, [r1]
	add	r0, sp, #0x30
	adds	r1, r7, #0
	movs	r2, #3
	bl	func_080C75A0
	ldr	r0, [sp, #0x30]
	adds	r0, #8
	ldr	r2, [pc, #0x30]
	adds	r1, r7, r2
	strb	r0, [r1]
	add	r0, sp, #0x34
	adds	r1, r7, #0
	movs	r2, #3
	bl	func_080C75A0
	ldr	r0, [sp, #0x34]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r3, [pc, #0x1c]
	adds	r1, r7, r3
	strb	r0, [r1]
	ldr	r4, [pc, #0x1c]
	adds	r0, r7, r4
	movs	r1, #0xbe
	bl	func_08008B74
	movs	r5, #1
	bl	func_080C4B6C
	movs	r0, r0
	.word	0x000008C5
	.word	0x0000097D
	.word	0x0000097E
	.word	0x00000818
.L080C4084:
	ldr	r6, [sp, #0x84]
	cmp	r6, #0x14
	bne	.L080C4092
	movs	r0, #0x91
	lsls	r0, r0, #4
	adds	r1, r7, r0
	b	func_080C457E
.L080C4092:
	ldr	r1, [sp, #0x84]
	cmp	r1, #0x1e
	bne	.L080C40E0
	ldr	r2, [pc, #0x34]
	adds	r1, r7, r2
	movs	r0, #1
	strb	r0, [r1]
	add	r0, sp, #0x38
	adds	r1, r7, #0
	movs	r2, #0x14
	bl	func_080C75A0
	ldr	r0, [sp, #0x38]
	adds	r0, #8
	ldr	r3, [pc, #0x24]
	adds	r1, r7, r3
	strb	r0, [r1]
	add	r0, sp, #0x3c
	adds	r1, r7, #0
	movs	r2, #0x14
	bl	func_080C75A0
	ldr	r0, [sp, #0x3c]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r4, [pc, #0x10]
	adds	r1, r7, r4
	strb	r0, [r1]
	ldr	r6, [pc, #0x10]
	adds	r0, r7, r6
	b	.L080C3C2C
	.word	0x000008C5
	.word	0x0000097D
	.word	0x0000097E
	.word	0x00000818
.L080C40E0:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0x32
	bne	.L080C40F0
	ldr	r2, [pc, #4]
	b	func_080C45EE
	.word	0x09540000
	.byte	0x00
	.byte	0x00
.L080C40F0:
	ldr	r3, [sp, #0x84]
	cmp	r3, #0x3c
	bne	.L080C41E0
	ldr	r4, [pc, #0xd0]
	adds	r0, r7, r4
	movs	r1, #0
	strb	r1, [r0]
	movs	r6, #0x91
	lsls	r6, r6, #4
	adds	r0, r7, r6
	strb	r1, [r0]
	ldr	r2, [pc, #0xc4]
	adds	r0, r7, r2
	strb	r1, [r0]
	ldr	r3, [pc, #0xc0]
	adds	r4, r7, r3
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080C413A
	ldr	r1, [pc, #0xb4]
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
.L080C413A:
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	movs	r5, #0x3d
	cmp	r2, #0
	bge	.L080C4164
.L080C4148:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r4, [pc, #0x78]
	adds	r0, r7, r4
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	blt	.L080C4148
.L080C4164:
	ldr	r6, [pc, #0x68]
	adds	r4, r7, r6
	ldr	r0, [r4]
	ldr	r1, [pc, #0x68]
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
	ldr	r0, [pc, #0x50]
	adds	r1, r7, r0
	movs	r0, #0x78
	strb	r0, [r1]
	ldr	r2, [pc, #0x4c]
	adds	r1, r7, r2
	movs	r0, #0x51
	strb	r0, [r1]
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080C41A6
	bl	func_080C4B6C
.L080C41A6:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r3, [pc, #0x1c]
	adds	r0, r7, r3
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080C41A6
	bl	func_080C4B6C
	movs	r0, r0
	.word	0x000008C5
	.word	0x00000954
	.word	0x00000544
	.word	0x00000889
	.word	0x000008B4
	.word	0x000008B5
.L080C41E0:
	ldr	r5, [sp, #0x84]
	adds	r5, #1
	ldr	r4, [sp, #0x84]
	cmp	r4, #0x3c
	bgt	.L080C41EE
	bl	func_080C4B6C
.L080C41EE:
	ldr	r6, [pc, #0x18]
	adds	r0, r7, r6
	ldr	r0, [r0]
	cmp	r0, #8
	bls	.L080C41FC
	bl	func_080C4B6C
.L080C41FC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x000008BC
	.word	0x080C4210
	.word	0x080C4234
	.word	0x080C4B6C
	.word	0x080C42B8
	.word	0x080C42D0
	.word	0x080C4354
	.word	0x080C4388
	.word	0x080C43BC
	.word	0x080C43EC
	.word	0x080C4420
	.word	0x0100208C
	.word	0x20041839
	.word	0x4A186008
	.word	0x200818B9
	.word	0x4B176008
	.word	0x220118F8
	.word	0x4C167002
	.word	0x78081939
	.word	0x7008380A
	.word	0x19B84E14
	.word	0xA8107002
	.word	0x22031C39
	.word	0xF99CF003
	.word	0x30089810
	.word	0x18B94A10
	.word	0xA8117008
	.word	0x22031C39
	.word	0xF992F003
	.word	0x0A009811
	.word	0x4B0C3018
	.word	0x700818F9
	.word	0x19383C95
	.word	0xF74421BC
	.word	0x3EADFC71
	.word	0x21BE19B8
	.word	0xFC6CF744
	.word	0xFBDEF000
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008B5
	.word	0x000008C5
	.word	0x0000097D
	.word	0x0000097E
	.word	0x18394803
	.word	0x60082005
	.word	0x18B94A02
	.word	0x0000E3C8
	.word	0x000008BC
	.word	0x000008C4
	.word	0x011B238C
	.word	0x200218F9
	.word	0x4C186008
	.word	0x20081939
	.word	0x4E176008
	.word	0x220119B8
	.word	0x48167002
	.word	0x78081839
	.word	0x7008380A
	.word	0x18784914
	.word	0xA8127002
	.word	0x22141C39
	.word	0xF94EF003
	.word	0x30089812
	.word	0x18B94A10
	.word	0xA8137008
	.word	0x22141C39
	.word	0xF944F003
	.word	0x0A009813
	.word	0x4B0C3018
	.word	0x700818F9
	.word	0x19383C9C
	.word	0xF74421BC
	.word	0x3EACFC23
	.word	0x21BE19B8
	.word	0xFC1EF744
	.word	0x0000E390
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008B5
	.word	0x000008C5
	.word	0x0000097D
	.word	0x0000097E
	.word	0x18394809
	.word	0x38017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28583501
	.word	0xF000D001
	.word	0x4A04FBFF
	.word	0x200718B9
	.word	0x4B036008
	.word	0xE37D18F9
	.word	0x000008B4
	.word	0x000008BC
	.word	0x000008C4
	.word	0x19394C09
	.word	0x30017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28883501
	.word	0xF000D001
	.word	0x4E04FBE5
	.word	0x200619B9
	.word	0x48036008
	.word	0xE3631839
	.word	0x000008B4
	.word	0x000008BC
	.word	0x000008C4
	.word	0x18B94A08
	.word	0x38017808
	.word	0x70082200
	.word	0x0E000600
	.word	0x35019D21
	.word	0xD0002831
	.word	0x4B03E3CA
	.word	0x600218F8
	.word	0xE34A4C02
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x19B94E09
	.word	0x30017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28713501
	.word	0xE3B3D000
	.word	0x18394804
	.word	0x60082003
	.word	0x18B94A03
	.word	0x0000E332
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x33019B22
	.word	0x2B149322
	.word	0x248CD114
	.word	0x19380124
	.word	0x28046800
	.word	0x2691D103
	.word	0x19B90136
	.word	0x9D21E30C
	.word	0x28023501
	.word	0xE391D000
	.word	0x18394801
	.word	0x0000E314
	.word	0x00000954
	.word	0x29329922
	.word	0x2282D11A
	.word	0x18B80112
	.word	0xF744216C
	.word	0x238CFB87
	.word	0x18F8011B
	.word	0x28046800
	.word	0x4C01D104
	.word	0xE2EF1939
	.word	0x00000911
	.word	0x35019D21
	.word	0xD0002802
	.word	0x4E01E372
	.word	0xE2F519B9
	.word	0x00000955
	.word	0x35019D21
	.word	0x283C9822
	.word	0xE367D000
	.word	0x91222100
	.word	0x18B84A19
	.word	0x4E197001
	.word	0x208C19BC
	.word	0x18390100
	.word	0x60206808
	.word	0x18BB3A01
	.word	0x70182001
	.word	0x19BA3E07
	.word	0x300A7810
	.word	0x68097010
	.word	0xD0002902
	.word	0x2001E34E
	.word	0x365B9026
	.word	0x7800A822
	.word	0x364455F0
	.word	0x7800A822
	.word	0x3E4355F0
	.word	0x7800A822
	.word	0x364455F0
	.word	0x7800A822
	.word	0x602155F0
	.word	0x7809A926
	.word	0x4B057019
	.word	0x207818F9
	.word	0x20987008
	.word	0xE3317010
	.word	0x000008C5
	.word	0x000008BC
	.word	0x000008B4
	.size func_080C37F8, .-func_080C37F8

@ ------------------------------------------------------------
@ func_080C4514  @ ROM 0x0C4514  (220 bytes, 83 ins)  [Stan: sub_080C4AE0 @ 080C4AE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C4514
	.type func_080C4514, %function
func_080C4514:
	ldr	r4, [sp, #0x9c]
	cmp	r4, #0
	bne	.L080C451C
	b	func_080C4B6E
.L080C451C:
	ldr	r6, [sp, #0x84]
	cmp	r6, #0
	bne	.L080C4574
	ldr	r0, [pc, #0x40]
	adds	r1, r7, r0
	movs	r0, #1
	strb	r0, [r1]
	ldr	r1, [pc, #0x3c]
	adds	r0, r7, r1
	movs	r1, #0xbe
	bl	func_08008B74
	add	r0, sp, #0x50
	adds	r1, r7, #0
	movs	r2, #5
	bl	func_080C75A0
	ldr	r0, [sp, #0x50]
	adds	r0, #8
	ldr	r2, [pc, #0x28]
	adds	r1, r7, r2
	strb	r0, [r1]
	add	r0, sp, #0x54
	adds	r1, r7, #0
	movs	r2, #5
	bl	func_080C75A0
	ldr	r0, [sp, #0x54]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r3, [pc, #0x14]
	adds	r1, r7, r3
	strb	r0, [r1]
	movs	r5, #1
	b	func_080C4B6C
	.word	0x08C50000
	.word	0x08180000
	.word	0x097D0000
	.word	0x097E0000
	.byte	0x00
	.byte	0x00
.L080C4574:
	ldr	r4, [sp, #0x84]
	cmp	r4, #0x14
	bne	.L080C458C
	ldr	r6, [pc, #0xc]
	adds	r1, r7, r6
	movs	r0, #1
	strb	r0, [r1]
	movs	r5, #0x15
	b	func_080C4B6C
	.word	0x09180000
	.byte	0x00
	.byte	0x00
.L080C458C:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0x1e
	bne	.L080C45E4
	ldr	r2, [pc, #0x40]
	adds	r1, r7, r2
	movs	r0, #1
	strb	r0, [r1]
	ldr	r3, [pc, #0x3c]
	adds	r0, r7, r3
	movs	r1, #0xbe
	bl	func_08008B74
	add	r0, sp, #0x58
	adds	r1, r7, #0
	movs	r2, #0x17
	bl	func_080C75A0
	ldr	r0, [sp, #0x58]
	adds	r0, #8
	ldr	r4, [pc, #0x28]
	adds	r1, r7, r4
	strb	r0, [r1]
	add	r0, sp, #0x5c
	adds	r1, r7, #0
	movs	r2, #0x17
	bl	func_080C75A0
	ldr	r0, [sp, #0x5c]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r6, [pc, #0x14]
	adds	r1, r7, r6
	strb	r0, [r1]
	movs	r5, #0x1f
	b	func_080C4B6C
	.word	0x08C50000
	.word	0x08180000
	.word	0x097D0000
	.word	0x097E0000
	.byte	0x00
	.byte	0x00
.L080C45E4:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0x32
	bne	func_080C45F8
	movs	r2, #0x96
	lsls	r2, r2, #4
	adds	r1, r7, r2
	.size func_080C4514, .-func_080C4514

@ ------------------------------------------------------------
@ func_080C45F0  @ ROM 0x0C45F0  (1442 bytes, 21 ins)  [Stan: sub_080C4BBC @ 080C4BBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C45F0
	.type func_080C45F0, %function
func_080C45F0:
	movs	r0, #1
	strb	r0, [r1]
	movs	r5, #0x33
	b	.L080C4B6C
	.word	0x2B3C9B21
	.word	0x4C10D128
	.word	0x20011939
	.word	0x4E0F7008
	.word	0x21BE19B8
	.word	0xFAB2F744
	.word	0x1C39A818
	.word	0xF002220D
	.word	0x9818FFC3
	.word	0x4A0A3008
	.word	0x700818B9
	.word	0x1C39A819
	.word	0xF002220D
	.word	0x9819FFB9
	.word	0x30180A00
	.word	0x18F94B05
	.word	0x253D7008
	.word	0x0000E296
	.word	0x000008C5
	.word	0x00000818
	.word	0x0000097D
	.word	0x0000097E
	.word	0x2C509C21
	.word	0x4E03D108
	.word	0x200119B9
	.word	0x25517008
	.word	0x0000E284
	.word	0x00000938
	.word	0x285A9821
	.word	0x4934D176
	.word	0x21001878
	.word	0x4A337001
	.word	0x700118B8
	.word	0x18F84B32
	.word	0x24967001
	.word	0x19380124
	.word	0x4E307001
	.word	0x682219BC
	.word	0x42486811
	.word	0x28004308
	.word	0x492DDB0E
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFE6CF744
	.word	0xF7441C38
	.word	0x6882F94D
	.word	0x69126821
	.word	0xFD0AF00E
	.word	0x68006820
	.word	0x43024242
	.word	0x2A00255B
	.word	0x1C38DA0D
	.word	0xF882F744
	.word	0xF7FE1C38
	.word	0x491EF857
	.word	0x68001878
	.word	0x42426800
	.word	0x2A004302
	.word	0x4A1ADBF1
	.word	0x682018BC
	.word	0x300C4919
	.word	0x23012201
	.word	0xFE30F744
	.word	0xF7441C38
	.word	0x6882F927
	.word	0x69126821
	.word	0xFCE4F00E
	.word	0x18F94B13
	.word	0x70082078
	.word	0x19B94E12
	.word	0x70082051
	.word	0x68006820
	.word	0x43014241
	.word	0xDB002900
	.word	0x1C38E224
	.word	0xF854F744
	.word	0xF7FE1C38
	.word	0x4907F829
	.word	0x68001878
	.word	0x42416800
	.word	0x29004301
	.word	0xE215DBF1
	.word	0x000008C5
	.word	0x00000918
	.word	0x00000938
	.word	0x00000544
	.word	0x00000889
	.word	0x000008B4
	.word	0x000008B5
	.word	0x35019D21
	.word	0x2A5A9A21
	.word	0xE201DC00
	.word	0x18F84B05
	.word	0x28096800
	.word	0xE1FBD900
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x000008BC
	.word	0x080C4788
	.word	0x080C4B6C
	.word	0x080C47B0
	.word	0x080C47E0
	.word	0x080C4B6C
	.word	0x080C47F4
	.word	0x080C4888
	.word	0x080C494C
	.word	0x080C49FC
	.word	0x080C4A2C
	.word	0x080C4B30
	.word	0x0124248C
	.word	0x20061939
	.word	0x4E076008
	.word	0x200919B9
	.word	0x48066008
	.word	0x20011839
	.word	0x21827008
	.word	0x18780109
	.word	0xF74421C7
	.word	0xE141F9CF
	.word	0x000008BC
	.word	0x000008C4
	.word	0x18B94A02
	.word	0x60082006
	.word	0xE1344B01
	.word	0x000008BC
	.word	0x000008C4
	.word	0x19394C1F
	.word	0x38017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28583501
	.word	0xE1AFD000
	.word	0x0136268C
	.word	0x200719B9
	.word	0x48186008
	.word	0x20081839
	.word	0x49176008
	.word	0x22011878
	.word	0x4B167002
	.word	0x780818F9
	.word	0x7008380A
	.word	0x19383411
	.word	0xA81A7002
	.word	0x22051C39
	.word	0xFEB0F002
	.word	0x3008981A
	.word	0x19B936BD
	.word	0xA81B7008
	.word	0x22051C39
	.word	0xFEA6F002
	.word	0x0A00981B
	.word	0x4A0A3018
	.word	0x700818B9
	.word	0x011B2382
	.word	0x21BC18F8
	.word	0xF984F744
	.word	0x19383CAD
	.word	0x0000E0B6
	.word	0x000008B4
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008B5
	.word	0x0000097E
	.word	0x19B94E0D
	.word	0x30017808
	.word	0x06007008
	.word	0x28680E00
	.word	0x208CD116
	.word	0x183A0100
	.word	0x18F94B08
	.word	0x60106808
	.word	0x60082009
	.word	0x01242482
	.word	0x21C71938
	.word	0xF95EF744
	.word	0x19B93610
	.word	0x0000E0CC
	.word	0x000008B4
	.word	0x000008BC
	.word	0x35019D21
	.word	0xD0002888
	.word	0x218CE14C
	.word	0x18780109
	.word	0x60022201
	.word	0x18F94B15
	.word	0x60082008
	.word	0x19384C14
	.word	0x4E147002
	.word	0x780819B9
	.word	0x7008380A
	.word	0x18784912
	.word	0xA81C7002
	.word	0x22171C39
	.word	0xFE4EF002
	.word	0x3008981C
	.word	0x18B94A0E
	.word	0xA81D7008
	.word	0x22171C39
	.word	0xFE44F002
	.word	0x0A00981D
	.word	0x4B0A3018
	.word	0x700818F9
	.word	0x19383CA4
	.word	0xF74421BC
	.word	0x3E9DF923
	.word	0xE05519B8
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008B5
	.word	0x000008C5
	.word	0x0000097D
	.word	0x0000097E
	.word	0x183A4807
	.word	0x38017810
	.word	0x06007010
	.word	0x28410E00
	.word	0x4A04D10C
	.word	0x200418B9
	.word	0x4B036008
	.word	0x0000E075
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x35019D21
	.word	0xD0002851
	.word	0x248CE0F4
	.word	0x19390124
	.word	0x60082002
	.word	0x19B94E16
	.word	0x60082008
	.word	0x18784915
	.word	0x70012101
	.word	0x380A7810
	.word	0x4A137010
	.word	0x700118B8
	.word	0x1C39A81E
	.word	0xF002220D
	.word	0x981EFDF7
	.word	0x4B0F3008
	.word	0x700818F9
	.word	0x1C39A81F
	.word	0xF002220D
	.word	0x981FFDED
	.word	0x30180A00
	.word	0x193934BE
	.word	0x3E9C7008
	.word	0x21BC19B8
	.word	0xF8CCF744
	.word	0x18784906
	.word	0xF74421BE
	.word	0xE0C1F8C7
	.word	0x000008BC
	.word	0x000008C4
	.word	0x000008C5
	.word	0x0000097D
	.word	0x00000818
	.word	0x18B94A08
	.word	0x30017808
	.word	0x06007008
	.word	0x9D210E00
	.word	0x28713501
	.word	0xE0ABD000
	.word	0x18F94B03
	.word	0x60082005
	.word	0xE02A4C02
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x36019E22
	.word	0x2E149622
	.word	0x4904D123
	.word	0x78001878
	.word	0x2841300A
	.word	0x4A02D106
	.word	0xE00718B9
	.word	0x000008B5
	.word	0x00000918
	.word	0xD1092851
	.word	0x18F94B03
	.word	0x70082001
	.word	0x35019D21
	.word	0x0000E084
	.word	0x00000938
	.word	0x35019D21
	.word	0xD0002871
	.word	0x2496E07C
	.word	0x19390124
	.word	0x70082001
	.word	0x9E22E076
	.word	0xD1152E32
	.word	0x18784908
	.word	0x9D217800
	.word	0x28373501
	.word	0x4A06D16C
	.word	0x210118B8
	.word	0x23827001
	.word	0x18F8011B
	.word	0xF744216C
	.word	0xE061F867
	.word	0x000008B5
	.word	0x00000919
	.word	0x35019D21
	.word	0x2C3C9C22
	.word	0x2600D158
	.word	0x49199622
	.word	0x70061878
	.word	0x193B4C18
	.word	0x0136268C
	.word	0x680019B8
	.word	0x48166018
	.word	0x20011839
	.word	0x3C077008
	.word	0x7810193A
	.word	0x7010300A
	.word	0x0E000600
	.word	0xD13F2851
	.word	0x96282601
	.word	0x19383463
	.word	0x7836AE22
	.word	0x34207006
	.word	0xAE221938
	.word	0x70067836
	.word	0x19383428
	.word	0x7836AE22
	.word	0x3C277006
	.word	0xAE221938
	.word	0x70067836
	.word	0x60182002
	.word	0x7800A828
	.word	0xE4EA7008
	.word	0x000008C5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x34019C22
	.word	0x9D219422
	.word	0x2C3C3501
	.word	0x4E15D116
	.word	0x228C19B9
	.word	0x18B80112
	.word	0x60086800
	.word	0x18F94B12
	.word	0x70082001
	.word	0x94222400
	.word	0x00F626E5
	.word	0x681119BA
	.word	0x820830FF
	.word	0x21066810
	.word	0xFD1CF799
.L080C4B6C:
	str	r5, [sp, #0x84]
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r1, [pc, #0x24]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080C4B82
	bl	func_080C37F8
.L080C4B82:
	add	sp, #0xa8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008BC
	.word	0x000008C4
	.word	0x0000089C
	.size func_080C45F0, .-func_080C45F0

@ ------------------------------------------------------------
@ func_080C4BA0  @ ROM 0x0C4BA0  (500 bytes, 150 ins)  [Stan: func_080C516C @ 080C516C]
@   refs: 0x080C4CFC, 0x08107D38, 0x08107D44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C4BA0
	.type func_080C4BA0, %function
func_080C4BA0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x64
	adds	r7, r0, #0
	ldr	r1, [pc, #0xc8]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	add	r0, sp, #0x14
	ldr	r4, [pc, #0xbc]
	adds	r1, r4, #0
	movs	r2, #0xa
	bl	func_080D314C
	add	r0, sp, #0x20
	ldr	r6, [pc, #0xb4]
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
	movs	r3, #0
	str	r3, [sp, #0x5c]
	add	r4, sp, #0x58
	movs	r2, #0
	ldr	r1, [pc, #0x7c]
	adds	r0, r7, r1
	movs	r1, #0x18
.L080C4C0A:
	strb	r2, [r0]
	strb	r2, [r0, #1]
	adds	r0, #4
	subs	r1, #1
	cmp	r1, #0
	bge	.L080C4C0A
	movs	r2, #1
	str	r2, [sp, #0x60]
	adds	r0, r7, #0
	bl	func_08008920
	movs	r3, #0xba
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r4]
	strh	r1, [r0]
	ldr	r0, [pc, #0x5c]
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_08050BE8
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
	ldr	r2, [pc, #0x2c]
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	b	.L080C4D72
	.word	0x097C0000
	.word	0x7D380000
	.word	0x7D440810
	.word	0x09040810
	.word	0x051C0000
	.word	0x08140000
	.byte	0x00
	.byte	0x00
.L080C4C90:
	adds	r0, r7, #0
	bl	func_080087D0
	ldr	r0, [pc, #0x58]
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
	ldr	r2, [pc, #0x24]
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
	bhi	.L080C4D72
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000051C
	.word	0x00000814
	.word	0x080C4CFC
	.word	0x080C4D18
	.word	0x080C4D58
	.word	0x080C4D58
	.word	0x080C4D3C
	.word	0x080C4D58
	.word	0x080C4D58
	.word	0x080C4D58
	.word	0x2B009B18
	.word	0x4802D106
	.word	0x20021839
	.word	0xE0246008
	.word	0x0000089C
	.word	0x18784902
	.word	0xF78B6800
	.word	0xE01CFED9
	.word	0x0000051C
	.word	0x2A014652
	.word	0x4B14D10A
	.word	0x682018FC
	.word	0xF78BA90D
	.word	0x6820FEE5
	.word	0xFF08F78B
	.word	0x90182000
	.word	0x31019917
	.word	0x29789117
	.word	0x4A0CDD07
	.word	0x682018BC
	.word	0xFF02F78B
	.word	0xF78B6820
	.byte	0xC7
	.byte	0xFE
.L080C4D72:
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r3, [pc, #0x1c]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C4D84
	b	.L080C4C90
.L080C4D84:
	add	sp, #0x64
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000051C
	.word	0x0000089C
	.size func_080C4BA0, .-func_080C4BA0

@ ------------------------------------------------------------
@ func_080C4D9C  @ ROM 0x0C4D9C  (710 bytes, 305 ins)  [Stan: func_080C5378 @ 080C5378]
@   refs: 0x08107ADC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C4D9C
	.type func_080C4D9C, %function
func_080C4D9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x38
	adds	r6, r0, #0
	ldr	r0, [pc, #0x158]
	adds	r1, r6, r0
	movs	r0, #0x78
	strb	r0, [r1]
	ldr	r2, [pc, #0x154]
	adds	r1, r6, r2
	movs	r0, #0x98
	strb	r0, [r1]
	ldr	r3, [pc, #0x150]
	adds	r1, r6, r3
	movs	r0, #2
	str	r0, [r1]
	ldr	r0, [pc, #0x14c]
	adds	r1, r6, r0
	movs	r0, #1
	strb	r0, [r1]
	movs	r1, #0
	mov	sl, r1
	movs	r2, #0
	str	r2, [sp, #0x28]
	ldr	r1, [pc, #0x140]
	subs	r3, #0xc
	adds	r0, r6, r3
	ldr	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldrb	r1, [r0]
	str	r1, [sp, #0x2c]
	ldrb	r2, [r0, #1]
	mov	r8, r2
	ldrb	r0, [r0, #2]
	str	r0, [sp, #0x30]
	mov	r3, sp
	adds	r3, #0x1c
	str	r3, [sp, #0x34]
	movs	r1, #0
	ldr	r2, [pc, #0x124]
	adds	r0, r6, r2
	movs	r5, #0x18
.L080C4DF8:
	strb	r1, [r0]
	strb	r1, [r0, #1]
	adds	r0, #4
	subs	r5, #1
	cmp	r5, #0
	bge	.L080C4DF8
	movs	r3, #1
	rsbs	r3, r3, #0
	add	r3, r8
	mov	sb, r3
	movs	r1, #0
	ldr	r2, [pc, #0x10c]
	adds	r0, r6, r2
	movs	r5, #0xe
.L080C4E14:
	strb	r1, [r0]
	strb	r1, [r0, #1]
	adds	r0, #4
	subs	r5, #1
	cmp	r5, #0
	bge	.L080C4E14
	movs	r1, #0
	add	r0, sp, #0x18
.L080C4E24:
	strb	r1, [r0]
	subs	r0, #1
	cmp	r0, sp
	bge	.L080C4E24
	movs	r5, #0
	cmp	r5, r8
	bge	.L080C4E54
	ldr	r3, [pc, #0xec]
	adds	r7, r6, r3
.L080C4E36:
	movs	r4, #0x19
	subs	r4, r4, r5
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	bl	func_080D099C
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	muls	r0, r4, r0
	lsrs	r0, r0, #0x10
	strb	r0, [r7]
	adds	r7, #4
	adds	r5, #1
	cmp	r5, r8
	blt	.L080C4E36
.L080C4E54:
	ldr	r2, [pc, #0xc8]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	mov	r3, sp
	adds	r1, r3, r0
	movs	r0, #1
	strb	r0, [r1]
	movs	r5, #0
	cmp	r5, sb
	bge	.L080C4EAC
	adds	r7, r2, #0
.L080C4E6A:
	adds	r2, r5, #1
	lsls	r0, r2, #2
	adds	r4, r6, r0
	adds	r1, r4, r7
	ldrb	r3, [r1]
	movs	r0, #0xff
	strb	r0, [r1]
	cmp	r3, #0
	blt	.L080C4E96
	ldr	r0, [pc, #0xa0]
	adds	r1, r4, r0
.L080C4E80:
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	ldrb	r0, [r1]
	add	r0, sp, r0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C4E92
	subs	r3, #1
.L080C4E92:
	cmp	r3, #0
	bge	.L080C4E80
.L080C4E96:
	lsls	r0, r2, #2
	adds	r0, r6, r0
	adds	r0, r0, r7
	ldrb	r0, [r0]
	mov	r3, sp
	adds	r1, r3, r0
	movs	r0, #1
	strb	r0, [r1]
	adds	r5, r2, #0
	cmp	r5, sb
	blt	.L080C4E6A
.L080C4EAC:
	mov	r0, r8
	cmp	r0, #0xe
	bgt	.L080C4EBE
	lsls	r0, r0, #2
	adds	r0, r6, r0
	ldr	r1, [pc, #0x64]
	adds	r0, r0, r1
	movs	r1, #1
	strb	r1, [r0]
.L080C4EBE:
	adds	r0, r6, #0
	bl	func_08008920
	movs	r2, #0xb2
	lsls	r2, r2, #5
	adds	r1, r2, #0
	ldr	r3, [sp, #0x34]
	strh	r1, [r3]
	strh	r1, [r0]
	adds	r0, r6, #0
	bl	func_080C2780
	ldr	r1, [pc, #0x4c]
	adds	r0, r6, r1
	ldr	r0, [r0]
	cmp	r0, #2
	beq	.L080C4EE2
	b	.L080C5052
.L080C4EE2:
	movs	r2, #0x8a
	lsls	r2, r2, #4
	adds	r7, r6, r2
	mov	r8, r6
	ldr	r3, [pc, #0x30]
	adds	r5, r6, r3
.L080C4EEE:
	adds	r0, r6, #0
	bl	func_080087D0
	ldr	r1, [r7]
	cmp	r1, #1
	beq	.L080C4FD8
	cmp	r1, #1
	bgt	.L080C4F28
	cmp	r1, #0
	beq	.L080C4F30
	b	.L080C5040
	.word	0x000008B4
	.word	0x000008B5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x08107ADC
	.word	0x00000904
	.word	0x000008C8
	.word	0x000008CA
	.word	0x0000089C
.L080C4F28:
	cmp	r1, #2
	bne	.L080C4F2E
	b	.L080C5024
.L080C4F2E:
	b	.L080C5040
.L080C4F30:
	mov	r0, sl
	cmp	r0, #0
	bne	.L080C4F98
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.L080C4F42
	movs	r0, #1
	str	r0, [r7]
	b	.L080C5040
.L080C4F42:
	ldr	r2, [pc, #0x40]
	adds	r1, r6, r2
	movs	r0, #1
	strb	r0, [r1]
	ldr	r3, [pc, #0x3c]
	adds	r0, r6, r3
	movs	r1, #0xbe
	bl	func_08008B74
	ldr	r4, [pc, #0x34]
	add	r4, r8
	ldrb	r2, [r4]
	add	r0, sp, #0x20
	adds	r1, r6, #0
	bl	func_080C75A0
	ldr	r0, [sp, #0x20]
	adds	r0, #8
	ldr	r2, [pc, #0x28]
	adds	r1, r6, r2
	strb	r0, [r1]
	ldrb	r2, [r4]
	add	r0, sp, #0x24
	adds	r1, r6, #0
	bl	func_080C75A0
	ldr	r0, [sp, #0x24]
	lsrs	r0, r0, #8
	adds	r0, #0x18
	ldr	r3, [pc, #0x14]
	adds	r1, r6, r3
	strb	r0, [r1]
	b	.L080C4FCC
	.word	0x000008C5
	.word	0x00000818
	.word	0x000008CA
	.word	0x0000097D
	.word	0x0000097E
.L080C4F98:
	mov	r0, sl
	cmp	r0, #0x14
	bne	.L080C4FB4
	ldrb	r0, [r5, #2]
	lsls	r0, r0, #2
	adds	r0, r6, r0
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	movs	r1, #1
	strb	r1, [r0]
	b	.L080C4FCC
	.word	0x09040000
	.byte	0x00
	.byte	0x00
.L080C4FB4:
	ldr	r2, [sp, #0x2c]
	cmp	sl, r2
	bne	.L080C4FCC
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	sl, r3
	ldr	r2, [pc, #0x10]
	adds	r0, r6, r2
	strb	r1, [r0]
	movs	r3, #4
	add	r8, r3
	adds	r5, #4
.L080C4FCC:
	movs	r0, #1
	add	sl, r0
	b	.L080C5040
	.word	0x08C50000
	.byte	0x00
	.byte	0x00
.L080C4FD8:
	ldr	r1, [sp, #0x28]
	ldr	r2, [sp, #0x30]
	cmp	r1, r2
	bne	.L080C5012
	movs	r0, #2
	str	r0, [r7]
	ldr	r3, [pc, #0x34]
	adds	r4, r6, r3
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080C5012
	adds	r0, r2, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x24]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L080C5012:
	ldr	r0, [sp, #0x28]
	adds	r0, #1
	str	r0, [sp, #0x28]
	b	.L080C5040
	.word	0x05440000
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L080C5024:
	ldr	r1, [pc, #0x3c]
	adds	r0, r6, r1
	ldr	r0, [r0]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080C5040
	str	r0, [r7]
	ldr	r2, [pc, #0x2c]
	adds	r1, r6, r2
	movs	r0, #3
	str	r0, [r1]
.L080C5040:
	adds	r0, r6, #0
	bl	func_080C2780
	ldr	r3, [pc, #0x20]
	adds	r0, r6, r3
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080C5052
	b	.L080C4EEE
.L080C5052:
	add	sp, #0x38
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000544
	.word	0x0000089C
	.size func_080C4D9C, .-func_080C4D9C

@ ------------------------------------------------------------
@ func_080C506C  @ ROM 0x0C506C  (166 bytes, 76 ins)  [Stan: func_080C5648 @ 080C5648]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C506C
	.type func_080C506C, %function
func_080C506C:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	movs	r7, #0
	movs	r2, #0
	ldr	r1, [pc, #0x9c]
	adds	r0, r5, r1
	movs	r1, #0x18
.L080C507A:
	strb	r2, [r0]
	strb	r2, [r0, #1]
	adds	r0, #4
	subs	r1, #1
	cmp	r1, #0
	bge	.L080C507A
	ldr	r3, [pc, #0x90]
	adds	r1, r5, r3
	movs	r2, #0
	movs	r0, #0x78
	strb	r0, [r1]
	ldr	r0, [pc, #0x88]
	adds	r1, r5, r0
	movs	r0, #0x51
	strb	r0, [r1]
	ldr	r1, [pc, #0x84]
	adds	r0, r5, r1
	movs	r1, #2
	strb	r1, [r0]
	adds	r3, #2
	adds	r0, r5, r3
	strb	r1, [r0]
	ldr	r1, [pc, #0x7c]
	adds	r0, r5, r1
	strb	r2, [r0]
	adds	r3, #2
	adds	r0, r5, r3
	strb	r2, [r0]
	ldr	r0, [pc, #0x74]
	adds	r4, r5, r0
	ldr	r0, [r4]
	subs	r1, #0x30
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r5, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	adds	r0, r5, #0
	bl	func_080C2780
	ldr	r1, [pc, #0x50]
	adds	r0, r5, r1
	movs	r1, #0xbb
	bl	func_08008B74
	ldr	r3, [pc, #0x48]
	adds	r0, r5, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080C510C
	adds	r4, r5, r3
	movs	r6, #4
.L080C50F2:
	adds	r0, r5, #0
	bl	func_080087D0
	cmp	r7, #0x78
	bne	.L080C50FE
	str	r6, [r4]
.L080C50FE:
	adds	r7, #1
	adds	r0, r5, #0
	bl	func_080C2780
	ldr	r0, [r4]
	cmp	r0, #3
	beq	.L080C50F2
.L080C510C:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000904
	.word	0x000008B4
	.word	0x000008B5
	.word	0x000008B7
	.word	0x000008B9
	.word	0x00000544
	.word	0x00000818
	.word	0x0000089C
	.size func_080C506C, .-func_080C506C

@ ------------------------------------------------------------
@ func_080C5134  @ ROM 0x0C5134  (854 bytes, 388 ins)  [Stan: func_080C5710 @ 080C5710]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C5134
	.type func_080C5134, %function
func_080C5134:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	adds	r6, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x30]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r2, [pc, #0xb8]
	adds	r1, r6, r2
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r3, #0xaa
	lsls	r3, r3, #3
	adds	r5, r6, r3
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C516E
	bl	func_08000608
.L080C516E:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	movs	r7, #0xab
	lsls	r7, r7, #3
	adds	r4, r6, r7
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
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r5, r7}
	stm	r4!, {r1, r5, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	adds	r0, r6, #0
	bl	func_08008918
	adds	r5, r0, #0
	movs	r7, #0xac
	lsls	r7, r7, #3
	adds	r4, r6, r7
	ldr	r7, [r4]
	ldr	r1, [pc, #0x4c]
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C51D4
	ldrh	r3, [r4, #4]
.L080C51D4:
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
	beq	.L080C5214
	cmp	r1, #0
	beq	.L080C51FE
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C51FE:
	ldr	r3, [sp, #0x34]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L080C52E4
	.word	0x00000524
	.word	0x00000844
	.word	0x06010000
.L080C5214:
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
	bhs	.L080C5230
	adds	r0, r1, #0
.L080C5230:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C524E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C5252
	mov	r0, sb
	bl	func_080D3378
	b	.L080C5252
.L080C524E:
	movs	r0, #0
	mov	sb, r0
.L080C5252:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r7, [sp, #0x34]
	ldr	r2, [r7]
	mov	r3, r8
	b	.L080C5272
.L080C525E:
	cmp	r3, #0
	beq	.L080C526E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C526E:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C5272:
	ldr	r0, [sp, #0x38]
	cmp	r2, r0
	bne	.L080C525E
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080C5294
	cmp	r4, #0
	beq	.L080C5290
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5290:
	adds	r4, #0x10
	b	.L080C52BC
.L080C5294:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080C52BA
.L080C529C:
	cmp	r2, #0
	beq	.L080C52AC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C52AC:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080C529C
.L080C52BA:
	adds	r4, r2, #0
.L080C52BC:
	ldr	r0, [sp, #0x34]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C52CE
.L080C52C8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C52C8
.L080C52CE:
	cmp	r0, #0
	beq	.L080C52D6
	bl	func_080CFAE4
.L080C52D6:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x34]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080C52E4:
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0xad
	lsls	r3, r3, #3
	adds	r2, r6, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C52FE
	ldrh	r3, [r2, #4]
.L080C52FE:
	str	r4, [sp, #0x34]
	mov	r0, sp
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080C5330
	cmp	r1, #0
	beq	.L080C5322
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5322:
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L080C5404
	.word	0x05000260
.L080C5330:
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
	bhs	.L080C534C
	adds	r0, r1, #0
.L080C534C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C536A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C536E
	mov	r0, sb
	bl	func_080D3378
	b	.L080C536E
.L080C536A:
	movs	r0, #0
	mov	sb, r0
.L080C536E:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0x34]
	ldr	r2, [r4]
	mov	r3, r8
	ldr	r5, [sp, #0x38]
	cmp	r2, r5
	beq	.L080C5398
.L080C537E:
	cmp	r3, #0
	beq	.L080C538E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C538E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r7, [sp, #0x38]
	cmp	r2, r7
	bne	.L080C537E
.L080C5398:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080C53B4
	cmp	r4, #0
	beq	.L080C53B0
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C53B0:
	adds	r4, #0x10
	b	.L080C53DC
.L080C53B4:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080C53DA
.L080C53BC:
	cmp	r2, #0
	beq	.L080C53CC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C53CC:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080C53BC
.L080C53DA:
	adds	r4, r2, #0
.L080C53DC:
	ldr	r0, [sp, #0x34]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C53EE
.L080C53E8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C53E8
.L080C53EE:
	cmp	r0, #0
	beq	.L080C53F6
	bl	func_080CFAE4
.L080C53F6:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x34]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080C5404:
	adds	r0, r6, #0
	bl	func_080C2780
	ldr	r3, [pc, #4]
	adds	r0, r6, r3
	b	.L080C5474
	.word	0x0000089C
.L080C5414:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r4, [pc, #0xc]
	adds	r0, r6, r4
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080C5434
	cmp	r0, #1
	beq	.L080C5464
	b	.L080C546A
	.word	0x000008A4
.L080C5434:
	adds	r0, r6, #0
	bl	func_080C7614
	adds	r0, r6, #0
	bl	func_080C781C
	adds	r0, r6, #0
	bl	func_080C70F8
	adds	r0, r6, #0
	bl	func_080C779C
	ldr	r5, [sp, #0x30]
	adds	r5, #1
	str	r5, [sp, #0x30]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080C3310
	cmp	r5, #0x3c
	bne	.L080C546A
	movs	r7, #0
	str	r7, [sp, #0x30]
	b	.L080C546A
.L080C5464:
	adds	r0, r6, #0
	bl	func_080C779C
.L080C546A:
	adds	r0, r6, #0
	bl	func_080C2780
	ldr	r1, [pc, #0x18]
	adds	r0, r6, r1
.L080C5474:
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.L080C5414
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000089C
	.size func_080C5134, .-func_080C5134

@ ------------------------------------------------------------
@ func_080C5490  @ ROM 0x0C5490  (1566 bytes, 697 ins)  [Stan: func_080C5A6C @ 080C5A6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C5490
	.type func_080C5490, %function
func_080C5490:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x54]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r0, [r0]
	movs	r4, #0
	add	r2, sp, #0x54
	ldrh	r2, [r2]
	strh	r2, [r0, #0x10]
	movs	r3, #0xb4
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r0, [r0]
	add	r5, sp, #0x54
	ldrh	r5, [r5]
	strh	r5, [r0, #0x10]
	movs	r6, #0xe5
	lsls	r6, r6, #3
	adds	r2, r7, r6
	ldr	r1, [r2]
	movs	r0, #0x80
	lsls	r0, r0, #1
	strh	r0, [r1, #0x10]
	ldr	r0, [r2]
	movs	r1, #6
	bl	func_0805E5A4
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	strb	r4, [r0]
	ldr	r2, [pc, #0x1c]
	adds	r1, r7, r2
	movs	r0, #3
	str	r0, [r1]
	ldr	r3, [pc, #0x18]
	adds	r1, r7, r3
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r4, [pc, #0x10]
	adds	r0, r7, r4
	b	.L080C5862
	.word	0x000008C5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x0000089C
.L080C5508:
	adds	r0, r7, #0
	bl	func_080087D0
	ldr	r5, [pc, #0xf4]
	adds	r1, r7, r5
	ldr	r0, [r1]
	cmp	r0, #1
	ble	.L080C551A
	b	.L080C5840
.L080C551A:
	ldr	r6, [sp, #0x54]
	adds	r6, #1
	str	r6, [sp, #0x5c]
	ldr	r2, [sp, #0x54]
	cmp	r2, #0xb4
	beq	.L080C5528
	b	.L080C5824
.L080C5528:
	adds	r0, #1
	str	r0, [r1]
	ldr	r3, [pc, #0xd8]
	adds	r1, r7, r3
	movs	r0, #2
	str	r0, [r1]
	ldr	r4, [pc, #0xd4]
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #0x14
	bl	func_080005D4
	movs	r5, #0xa4
	lsls	r5, r5, #3
	adds	r1, r7, r5
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r6, #0xaa
	lsls	r6, r6, #3
	adds	r5, r7, r6
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C5566
	bl	func_08000608
.L080C5566:
	str	r4, [r5]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xab
	lsls	r0, r0, #3
	adds	r1, r7, r0
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r5, r6}
	stm	r1!, {r5, r6}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r6, r0, #0
	movs	r0, #0xac
	lsls	r0, r0, #3
	adds	r5, r7, r0
	ldr	r1, [r5]
	mov	r8, r1
	ldr	r2, [pc, #0x54]
	adds	r0, r7, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r5]
	movs	r3, #0
	str	r4, [sp, #0x58]
	cmp	r0, #0
	beq	.L080C55D2
	ldrh	r3, [r5, #4]
.L080C55D2:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x3c]
	adds	r2, r2, r4
	ldr	r0, [sp, #0x58]
	mov	r1, r8
	bl	func_08008F14
	ldr	r5, [sp, #0x58]
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C5618
	cmp	r1, #0
	beq	.L080C55FC
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C55FC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C56E6
	.word	0x000008AC
	.word	0x0000089C
	.word	0x00000969
	.word	0x00000844
	.word	0x06010000
.L080C5618:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r1, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L080C5630
	adds	r0, r1, #0
.L080C5630:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C564E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C5652
	mov	r0, sb
	bl	func_080D3378
	b	.L080C5652
.L080C564E:
	movs	r0, #0
	mov	sb, r0
.L080C5652:
	adds	r5, r0, #0
	str	r5, [sp, #0x64]
	ldr	r2, [r6]
	mov	ip, r5
	ldr	r5, [sp, #0x54]
	adds	r5, #1
	str	r5, [sp, #0x5c]
	cmp	r2, r8
	beq	.L080C567E
.L080C5664:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080C5674
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5674:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080C5664
.L080C567E:
	mov	r5, ip
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L080C569A
	cmp	r5, #0
	beq	.L080C5696
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5696:
	adds	r5, #0x10
	b	.L080C56C2
.L080C569A:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080C56C0
.L080C56A2:
	cmp	r2, #0
	beq	.L080C56B2
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C56B2:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080C56A2
.L080C56C0:
	adds	r5, r2, #0
.L080C56C2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C56D2
.L080C56CC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C56CC
.L080C56D2:
	cmp	r0, #0
	beq	.L080C56DA
	bl	func_080CFAE4
.L080C56DA:
	ldr	r0, [sp, #0x64]
	add	r0, sb
	ldr	r1, [sp, #0x64]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C56E6:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0xad
	lsls	r3, r3, #3
	adds	r2, r7, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C5700
	ldrh	r3, [r2, #4]
.L080C5700:
	adds	r6, r4, #0
	add	r0, sp, #0x14
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r4, [sp, #0x58]
	mov	sl, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C5734
	cmp	r1, #0
	beq	.L080C5726
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5726:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C57FE
	.word	0x02600000
	.byte	0x00
	.byte	0x05
.L080C5734:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x40]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x3c]
	add	r1, sp, #0x40
	add	r0, sp, #0x3c
	cmp	r4, #1
	bhs	.L080C574C
	adds	r0, r1, #0
.L080C574C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C576A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C576E
	mov	r0, sb
	bl	func_080D3378
	b	.L080C576E
.L080C576A:
	movs	r0, #0
	mov	sb, r0
.L080C576E:
	adds	r5, r0, #0
	str	r5, [sp, #0x64]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080C5796
.L080C577A:
	mov	r4, ip
	cmp	r4, #0
	beq	.L080C578C
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C578C:
	adds	r2, #0x10
	movs	r5, #0x10
	add	ip, r5
	cmp	r2, r8
	bne	.L080C577A
.L080C5796:
	mov	r5, ip
	ldr	r0, [sp, #0x40]
	cmp	r0, #1
	bne	.L080C57B2
	cmp	r5, #0
	beq	.L080C57AE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C57AE:
	adds	r5, #0x10
	b	.L080C57DA
.L080C57B2:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080C57D8
.L080C57BA:
	cmp	r2, #0
	beq	.L080C57CA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C57CA:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080C57BA
.L080C57D8:
	adds	r5, r2, #0
.L080C57DA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C57EA
.L080C57E4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C57E4
.L080C57EA:
	cmp	r0, #0
	beq	.L080C57F2
	bl	func_080CFAE4
.L080C57F2:
	ldr	r0, [sp, #0x64]
	add	r0, sb
	ldr	r1, [sp, #0x64]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C57FE:
	ldr	r2, [pc, #0x2c]
	adds	r1, r7, r2
	ldr	r3, [pc, #0x2c]
	adds	r2, r7, r3
	ldrb	r0, [r2]
	ldrb	r4, [r1]
	adds	r0, r0, r4
	strb	r0, [r1]
	movs	r5, #0
	strb	r5, [r2]
	ldr	r6, [pc, #0x20]
	adds	r0, r7, r6
	strb	r5, [r0]
	ldr	r1, [pc, #0x1c]
	adds	r0, r7, r1
	strb	r5, [r0]
	ldr	r2, [pc, #0x1c]
	adds	r0, r7, r2
	strb	r5, [r0]
.L080C5824:
	ldr	r3, [sp, #0x5c]
	str	r3, [sp, #0x54]
	b	.L080C5858
	.word	0x096E0000
	.word	0x096F0000
	.word	0x09790000
	.word	0x097A0000
	.word	0x08C50000
	.byte	0x00
	.byte	0x00
.L080C5840:
	ldr	r4, [pc, #0x178]
	adds	r1, r7, r4
	movs	r0, #6
	str	r0, [r1]
	ldr	r5, [pc, #0x174]
	adds	r1, r7, r5
	ldr	r6, [pc, #0x174]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	ldrb	r2, [r1]
	adds	r0, r0, r2
	strb	r0, [r1]
.L080C5858:
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r3, [pc, #0x15c]
	adds	r0, r7, r3
.L080C5862:
	ldr	r0, [r0]
	cmp	r0, #5
	bne	.L080C586A
	b	.L080C5508
.L080C586A:
	ldr	r4, [pc, #0x150]
	adds	r0, r7, r4
	ldr	r0, [r0]
	cmp	r0, #2
	beq	.L080C5876
	b	.L080C5A9E
.L080C5876:
	ldr	r5, [pc, #0x150]
	adds	r4, r7, r5
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080C58A4
	ldr	r1, [pc, #0x144]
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
.L080C58A4:
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	mov	r6, sp
	adds	r6, #0x14
	str	r6, [sp, #0x58]
	add	r0, sp, #0x44
	mov	sl, r0
	movs	r2, #0xc
	adds	r2, r2, r7
	mov	sb, r2
	mov	r3, sp
	adds	r3, #0x48
	str	r3, [sp, #0x60]
	cmp	r1, #0
	bge	.L080C58E2
.L080C58C6:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080C2780
	ldr	r4, [pc, #0xf4]
	adds	r0, r7, r4
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080C58C6
.L080C58E2:
	ldr	r5, [pc, #0xe4]
	adds	r4, r7, r5
	ldr	r0, [r4]
	ldr	r1, [pc, #0xe0]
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
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldr	r0, [r0]
	movs	r6, #0x80
	lsls	r6, r6, #1
	movs	r1, #0
	mov	r8, r1
	strh	r6, [r0, #0x10]
	movs	r2, #0xb4
	lsls	r2, r2, #3
	adds	r0, r7, r2
	ldr	r0, [r0]
	strh	r6, [r0, #0x10]
	movs	r3, #0xe5
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r0, [r0]
	strh	r6, [r0, #0x10]
	ldr	r4, [pc, #0xa4]
	adds	r1, r7, r4
	movs	r0, #0x19
	strb	r0, [r1]
	add	r1, sp, #0xc
	movs	r2, #0
	bl	func_0804E98C
	movs	r4, #4
	movs	r5, #2
	add	r0, sp, #0x44
	strh	r4, [r0]
	mov	r0, sl
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x44]
	mov	r1, sb
	movs	r2, #0
	bl	func_0804E5C8
	movs	r1, #1
	mov	sl, r1
	add	r0, sp, #0x48
	strh	r4, [r0]
	ldr	r2, [sp, #0x60]
	strh	r5, [r2, #2]
	ldr	r0, [sp, #0x48]
	add	r3, sp, #0xc
	str	r3, [sp]
	mov	r4, r8
	str	r4, [sp, #4]
	str	r1, [sp, #8]
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [pc, #0x58]
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	adds	r7, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x4c]
	adds	r2, r2, r0
	add	r0, sp, #0x14
	mov	r1, sb
	adds	r3, r6, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x58]
	mov	r8, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080C59DC
	cmp	r1, #0
	beq	.L080C59B4
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C59B4:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080C5A9E
	.word	0x0000089C
	.word	0x0000096E
	.word	0x0000096F
	.word	0x00000544
	.word	0x00000889
	.word	0x0000097B
	.word	0x0000083C
	.word	0x06010000
.L080C59DC:
	str	r1, [sp, #0x68]
	mov	r5, sl
	str	r5, [sp, #0x50]
	ldr	r0, [r7]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L080C59F6
	adds	r0, r1, #0
.L080C59F6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C5A14
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C5A18
	mov	r0, sb
	bl	func_080D3378
	b	.L080C5A18
.L080C5A14:
	movs	r0, #0
	mov	sb, r0
.L080C5A18:
	adds	r5, r0, #0
	mov	sl, r5
	ldr	r2, [r7]
	mov	r3, sl
	b	.L080C5A36
.L080C5A22:
	cmp	r3, #0
	beq	.L080C5A32
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5A32:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C5A36:
	ldr	r0, [sp, #0x68]
	cmp	r2, r0
	bne	.L080C5A22
	adds	r5, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L080C5A58
	cmp	r5, #0
	beq	.L080C5A54
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5A54:
	adds	r5, #0x10
	b	.L080C5A7A
.L080C5A58:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C5A78
.L080C5A60:
	cmp	r2, #0
	beq	.L080C5A70
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5A70:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C5A60
.L080C5A78:
	adds	r5, r2, #0
.L080C5A7A:
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C5A8A
.L080C5A84:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C5A84
.L080C5A8A:
	cmp	r0, #0
	beq	.L080C5A92
	bl	func_080CFAE4
.L080C5A92:
	mov	r0, sb
	add	r0, sl
	mov	r6, sl
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080C5A9E:
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080C5490, .-func_080C5490

@ ------------------------------------------------------------
@ func_080C5AB0  @ ROM 0x0C5AB0  (5698 bytes, 2556 ins)  [Stan: func_080C608C @ 080C608C]
@   refs: 0x080C6B6C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C5AB0
	.type func_080C5AB0, %function
func_080C5AB0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x13c
	mov	sl, r0
	ldr	r0, [pc, #0x138]
	add	r0, sl
	ldrb	r0, [r0]
	ldr	r5, [pc, #0x134]
	add	r5, sl
	ldrb	r1, [r5]
	subs	r0, r0, r1
	adds	r4, r0, #0
	ldr	r2, [pc, #0x130]
	add	r2, sl
	movs	r3, #0x97
	lsls	r3, r3, #4
	add	r3, sl
	ldrb	r0, [r3]
	adds	r0, r4, r0
	subs	r0, r0, r1
	str	r0, [r2]
	cmp	r0, #0
	bge	.L080C5AE8
	movs	r0, #0
	str	r0, [r2]
.L080C5AE8:
	ldr	r1, [pc, #0x118]
	add	r1, sl
	ldr	r0, [r2]
	ldrb	r1, [r1]
	cmp	r0, r1
	blt	.L080C5AFC
	ldr	r1, [pc, #0x110]
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
.L080C5AFC:
	str	r4, [sp, #0x30]
	ldrb	r0, [r3]
	str	r0, [sp, #0x34]
	ldrb	r0, [r5]
	str	r0, [sp, #0x38]
	ldr	r0, [r2]
	str	r0, [sp, #0x3c]
	add	r5, sp, #0x20
	add	r4, sp, #0x30
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #0x10
	bl	func_080D314C
	add	r0, sp, #0x10
	adds	r1, r5, #0
	movs	r2, #0x10
	bl	func_080D314C
	mov	r0, sl
	bl	func_08008920
	movs	r2, #0xba
	lsls	r2, r2, #5
	adds	r1, r2, #0
	strh	r1, [r4]
	strh	r1, [r0]
	ldr	r5, [pc, #0xd8]
	add	r5, sl
	movs	r6, #0
	ldr	r0, [r5]
	cmp	r6, r0
	beq	.L080C5B48
	cmp	r0, #0
	beq	.L080C5B48
	movs	r1, #3
	bl	func_08050A98
.L080C5B48:
	str	r6, [r5]
	movs	r0, #4
	bl	func_080005D4
	adds	r5, r0, #0
	add	r0, sp, #0x30
	bl	func_08008364
	add	r4, sp, #0x34
	adds	r0, r4, #0
	bl	func_08007714
	movs	r0, #0
	str	r0, [sp]
	add	r3, sp, #0x30
	str	r3, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0x18
	movs	r3, #0
	bl	func_08050A4C
	ldr	r6, [pc, #0x94]
	add	r6, sl
	adds	r5, r0, #0
	ldr	r0, [r6]
	cmp	r5, r0
	beq	.L080C5B8C
	cmp	r0, #0
	beq	.L080C5B8C
	movs	r1, #3
	bl	func_08050A98
.L080C5B8C:
	str	r5, [r6]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0x30
	movs	r1, #2
	bl	func_0800836C
	ldr	r0, [pc, #0x6c]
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
	ldr	r1, [pc, #0x40]
	add	r1, sl
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	ldr	r0, [pc, #0x24]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C5C14
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0xa8
	lsls	r1, r1, #3
	b	.L080C5C1C
	.word	0x0000096E
	.word	0x00000978
	.word	0x00000974
	.word	0x0000097C
	.word	0x0000096A
	.word	0x0000051C
	.word	0x00000814
.L080C5C14:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x12c]
.L080C5C1C:
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r5, r0, #0
	movs	r4, #0xea
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080C5C3C
	bl	func_08000608
.L080C5C3C:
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
	ldr	r5, [pc, #0xec]
	add	r5, sl
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C5C6C
	bl	func_08000608
.L080C5C6C:
	str	r4, [r5]
	movs	r4, #0xea
	lsls	r4, r4, #3
	add	r4, sl
	mov	r8, r4
	ldr	r0, [r4]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r0, [r5]
	movs	r1, #0x40
	strh	r1, [r0]
	ldr	r0, [r5]
	strh	r1, [r0, #2]
	ldr	r4, [r5]
	ldr	r6, [pc, #0xc4]
	add	r6, sl
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #9
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r5, #1
	strb	r5, [r0, #0x18]
	movs	r5, #0xeb
	lsls	r5, r5, #3
	add	r5, sl
	mov	r7, r8
	ldr	r0, [r7]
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
	add	r4, sp, #0x40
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
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xec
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
	beq	.L080C5D00
	ldrh	r3, [r4, #4]
.L080C5D00:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x4c]
	adds	r2, r2, r4
	add	r0, sp, #0x30
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x30
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C5D58
	cmp	r1, #0
	beq	.L080C5D2C
	adds	r0, r1, #0
	add	r1, sp, #0x30
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5D2C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r4, sp
	adds	r4, #0x70
	str	r4, [sp, #0x11c]
	mov	r5, sp
	adds	r5, #0x38
	str	r5, [sp, #0x114]
	mov	r6, sp
	adds	r6, #0xb4
	str	r6, [sp, #0x128]
	b	.L080C5E2A
	.word	0x053C0000
	.word	0x07540000
	.word	0x08740000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C5D58:
	str	r1, [sp, #0x134]
	movs	r7, #1
	str	r7, [sp, #0x64]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080C5D70
	adds	r0, r1, #0
.L080C5D70:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C5D8E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C5D92
	mov	r0, r8
	bl	func_080D3378
	b	.L080C5D92
.L080C5D8E:
	movs	r0, #0
	mov	r8, r0
.L080C5D92:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, sp
	adds	r4, #0x70
	str	r4, [sp, #0x11c]
	mov	r5, sp
	adds	r5, #0x38
	str	r5, [sp, #0x114]
	mov	r7, sp
	adds	r7, #0xb4
	str	r7, [sp, #0x128]
	b	.L080C5DC2
.L080C5DAE:
	cmp	r3, #0
	beq	.L080C5DBE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5DBE:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C5DC2:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C5DAE
	adds	r5, r3, #0
	ldr	r0, [sp, #0x64]
	cmp	r0, #1
	bne	.L080C5DE4
	cmp	r5, #0
	beq	.L080C5DE0
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5DE0:
	adds	r5, #0x10
	b	.L080C5E06
.L080C5DE4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C5E04
.L080C5DEC:
	cmp	r2, #0
	beq	.L080C5DFC
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5DFC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C5DEC
.L080C5E04:
	adds	r5, r2, #0
.L080C5E06:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C5E16
.L080C5E10:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C5E10
.L080C5E16:
	cmp	r0, #0
	beq	.L080C5E1E
	bl	func_080CFAE4
.L080C5E1E:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C5E2A:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xed
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C5E44
	ldrh	r3, [r2, #4]
.L080C5E44:
	adds	r6, r4, #0
	add	r0, sp, #0x30
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x30
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C5E78
	cmp	r1, #0
	beq	.L080C5E6A
	adds	r0, r1, #0
	add	r1, sp, #0x30
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5E6A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C5F3E
	.word	0x03200000
	.byte	0x00
	.byte	0x05
.L080C5E78:
	str	r1, [sp, #0x134]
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
	bhs	.L080C5E92
	adds	r0, r1, #0
.L080C5E92:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C5EB0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C5EB4
	mov	r0, r8
	bl	func_080D3378
	b	.L080C5EB4
.L080C5EB0:
	movs	r0, #0
	mov	r8, r0
.L080C5EB4:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080C5EDC
.L080C5EC2:
	cmp	r3, #0
	beq	.L080C5ED2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5ED2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C5EC2
.L080C5EDC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bne	.L080C5EF8
	cmp	r5, #0
	beq	.L080C5EF4
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5EF4:
	adds	r5, #0x10
	b	.L080C5F1A
.L080C5EF8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C5F18
.L080C5F00:
	cmp	r2, #0
	beq	.L080C5F10
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C5F10:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C5F00
.L080C5F18:
	adds	r5, r2, #0
.L080C5F1A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C5F2A
.L080C5F24:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C5F24
.L080C5F2A:
	cmp	r0, #0
	beq	.L080C5F32
	bl	func_080CFAE4
.L080C5F32:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C5F3E:
	movs	r0, #0
	str	r0, [sp, #0xf4]
	ldr	r1, [pc, #0x84]
	add	r1, sl
	str	r1, [sp, #0xf8]
.L080C5F48:
	ldr	r2, [sp, #0xf4]
	lsls	r5, r2, #3
	movs	r3, #0xef
	lsls	r3, r3, #3
	adds	r1, r5, r3
	add	r1, sl
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EC0
	movs	r0, #0
	add	r1, sp, #0x30
	movs	r2, #0
	bl	func_0804E98C
	ldr	r6, [sp, #0xf4]
	lsls	r4, r6, #6
	adds	r0, r4, r6
	lsls	r6, r0, #2
	mov	r7, sl
	adds	r1, r6, r7
	add	r0, sp, #0x70
	movs	r2, #4
	strh	r2, [r0]
	movs	r7, #2
	ldr	r3, [sp, #0x11c]
	strh	r7, [r3, #2]
	ldr	r0, [sp, #0x70]
	movs	r2, #0x88
	lsls	r2, r2, #1
	adds	r1, r1, r2
	movs	r2, #0
	bl	func_0804E5C8
	str	r5, [sp, #0x124]
	ldr	r3, [sp, #0xf4]
	cmp	r3, #2
	beq	.L080C5FCC
	add	r0, sp, #0x30
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r5, sl
	adds	r1, r6, r5
	movs	r3, #5
	add	r0, sp, #0x74
	movs	r6, #4
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x74]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	add	r6, sp, #0x30
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080C5FFE
	.word	0x0000088C
.L080C5FCC:
	add	r0, sp, #0x30
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r1, #7
	add	r0, sp, #0x78
	movs	r3, #4
	strh	r3, [r0]
	add	r5, sp, #0xf4
	ldrh	r5, [r5]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x78]
	add	r6, sp, #0x30
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r1, [sp, #8]
	movs	r1, #0xc6
	lsls	r1, r1, #2
	add	r1, sl
	movs	r3, #0
	bl	func_0804E780
.L080C5FFE:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0xf4]
	adds	r4, r4, r0
	lsls	r4, r4, #2
	add	r4, sl
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r4, r4, r1
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r3, [sp, #0x124]
	adds	r2, r3, r2
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x38]
	adds	r2, r2, r6
	add	r0, sp, #0x38
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r7, [sp, #0x114]
	mov	sb, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C6064
	cmp	r1, #0
	beq	.L080C6052
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6052:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0xf4]
	adds	r5, #1
	str	r5, [sp, #0x120]
	b	.L080C612C
	.word	0x06010000
.L080C6064:
	str	r1, [sp, #0x134]
	movs	r0, #1
	str	r0, [sp, #0x80]
	ldr	r0, [r5]
	adds	r6, r1, #0
	subs	r0, r6, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x7c]
	add	r1, sp, #0x80
	add	r0, sp, #0x7c
	cmp	r4, #1
	bhs	.L080C607E
	adds	r0, r1, #0
.L080C607E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C609C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C60A0
	mov	r0, r8
	bl	func_080D3378
	b	.L080C60A0
.L080C609C:
	movs	r0, #0
	mov	r8, r0
.L080C60A0:
	adds	r6, r0, #0
	str	r6, [sp, #0x138]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r7, [sp, #0xf4]
	adds	r7, #1
	str	r7, [sp, #0x120]
	b	.L080C60C4
.L080C60B0:
	cmp	r3, #0
	beq	.L080C60C0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C60C0:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C60C4:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C60B0
	adds	r6, r3, #0
	ldr	r0, [sp, #0x80]
	cmp	r0, #1
	bne	.L080C60E6
	cmp	r6, #0
	beq	.L080C60E2
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C60E2:
	adds	r6, #0x10
	b	.L080C6108
.L080C60E6:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080C6106
.L080C60EE:
	cmp	r2, #0
	beq	.L080C60FE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C60FE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C60EE
.L080C6106:
	adds	r6, r2, #0
.L080C6108:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C6118
.L080C6112:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C6112
.L080C6118:
	cmp	r0, #0
	beq	.L080C6120
	bl	func_080CFAE4
.L080C6120:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080C612C:
	ldr	r0, [sp, #0xf4]
	cmp	r0, #3
	beq	.L080C616E
	ldr	r4, [sp, #0x124]
	add	r4, sl
	movs	r1, #0xef
	lsls	r1, r1, #3
	adds	r4, r4, r1
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r3, r0, #0
	ldr	r5, [sp, #0x124]
	adds	r3, r3, r5
	ldr	r6, [sp, #0xf4]
	lsls	r2, r6, #4
	adds	r2, #0x6d
	movs	r7, #2
	str	r7, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	str	r7, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	add	r0, sp, #0x84
	movs	r1, #0x78
	bl	func_0804E8BC
	ldr	r0, [sp, #0x84]
	ldr	r1, [sp, #0x88]
	b	.L080C61A0
.L080C616E:
	movs	r4, #0xf2
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r2, [sp, #0xf8]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r3, r0, #0
	adds	r3, #0x18
	movs	r5, #2
	str	r5, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	str	r5, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	add	r0, sp, #0x8c
	movs	r1, #0xc8
	movs	r2, #0x8d
	bl	func_0804E8BC
	add	r0, sp, #0x8c
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
.L080C61A0:
	str	r0, [r4]
	str	r1, [r4, #4]
	ldr	r7, [sp, #0x120]
	str	r7, [sp, #0xf4]
	adds	r0, r7, #0
	cmp	r0, #3
	bgt	.L080C61B0
	b	.L080C5F48
.L080C61B0:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x120]
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xf3
	lsls	r7, r7, #3
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080C61D8
	bl	func_08000608
.L080C61D8:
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
	ldr	r6, [pc, #0xe0]
	add	r6, sl
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080C6208
	bl	func_08000608
.L080C6208:
	str	r4, [r6]
	ldr	r0, [r7]
	movs	r1, #0x98
	lsls	r1, r1, #4
	add	r1, sl
	ldr	r2, [r1]
	movs	r1, #0x54
	muls	r1, r2, r1
	ldr	r2, [pc, #0xc4]
	adds	r1, r1, r2
	bl	func_0805E5A4
	ldr	r1, [r6]
	movs	r0, #0x70
	strh	r0, [r1]
	ldr	r1, [r6]
	movs	r0, #0x85
	strh	r0, [r1, #2]
	ldr	r4, [r6]
	ldr	r5, [pc, #0xb4]
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #4
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r3, #1
	mov	r8, r3
	mov	r4, r8
	strb	r4, [r0, #0x18]
	movs	r4, #0xf4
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
	add	r0, sp, #0x38
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x114]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x114]
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r7}
	stm	r4!, {r1, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xf5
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
	beq	.L080C62A6
	ldrh	r3, [r4, #4]
.L080C62A6:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x3c]
	adds	r2, r2, r4
	ldr	r0, [sp, #0x114]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r5, [sp, #0x114]
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C62EC
	cmp	r1, #0
	beq	.L080C62D0
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C62D0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C63B4
	.word	0x0000052C
	.word	0x0000079C
	.word	0x0000042C
	.word	0x00000894
	.word	0x06010000
.L080C62EC:
	str	r1, [sp, #0x134]
	add	r1, sp, #0x98
	mov	r4, r8
	str	r4, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x94
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C6308
	adds	r0, r1, #0
.L080C6308:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C6326
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C632A
	mov	r0, r8
	bl	func_080D3378
	b	.L080C632A
.L080C6326:
	movs	r0, #0
	mov	r8, r0
.L080C632A:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080C6352
.L080C6338:
	cmp	r3, #0
	beq	.L080C6348
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6348:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C6338
.L080C6352:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x98]
	cmp	r1, #1
	bne	.L080C636E
	cmp	r5, #0
	beq	.L080C636A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C636A:
	adds	r5, #0x10
	b	.L080C6390
.L080C636E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C638E
.L080C6376:
	cmp	r2, #0
	beq	.L080C6386
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6386:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C6376
.L080C638E:
	adds	r5, r2, #0
.L080C6390:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C63A0
.L080C639A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C639A
.L080C63A0:
	cmp	r0, #0
	beq	.L080C63A8
	bl	func_080CFAE4
.L080C63A8:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C63B4:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xf6
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C63CE
	ldrh	r3, [r2, #4]
.L080C63CE:
	adds	r6, r4, #0
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r0, [sp, #0x114]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C6400
	cmp	r1, #0
	beq	.L080C63F4
	adds	r0, r1, #0
	ldr	r1, [sp, #0x114]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C63F4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C64C8
	.word	0x05000280
.L080C6400:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xa0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x9c
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C641C
	adds	r0, r1, #0
.L080C641C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C643A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C643E
	mov	r0, r8
	bl	func_080D3378
	b	.L080C643E
.L080C643A:
	movs	r0, #0
	mov	r8, r0
.L080C643E:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080C6466
.L080C644C:
	cmp	r3, #0
	beq	.L080C645C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C645C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C644C
.L080C6466:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa0]
	cmp	r1, #1
	bne	.L080C6482
	cmp	r5, #0
	beq	.L080C647E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C647E:
	adds	r5, #0x10
	b	.L080C64A4
.L080C6482:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C64A2
.L080C648A:
	cmp	r2, #0
	beq	.L080C649A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C649A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C648A
.L080C64A2:
	adds	r5, r2, #0
.L080C64A4:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C64B4
.L080C64AE:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C64AE
.L080C64B4:
	cmp	r0, #0
	beq	.L080C64BC
	bl	func_080CFAE4
.L080C64BC:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C64C8:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x104]
	add	r1, sl
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0xf8
	lsls	r7, r7, #3
	add	r7, sl
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080C64F0
	bl	func_08000608
.L080C64F0:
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
	ldr	r6, [pc, #0xc4]
	add	r6, sl
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080C6520
	bl	func_08000608
.L080C6520:
	str	r4, [r6]
	movs	r0, #0x68
	strh	r0, [r4]
	movs	r0, #0x7d
	strh	r0, [r4, #2]
	ldr	r5, [pc, #0xb0]
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #5
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0, #0x18]
	movs	r4, #0xf9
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
	add	r0, sp, #0x38
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x114]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x114]
	ldm	r0!, {r3, r6, r7}
	stm	r4!, {r3, r6, r7}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r6, r7}
	stm	r4!, {r6, r7}
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0xfa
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
	beq	.L080C65A2
	ldrh	r3, [r4, #4]
.L080C65A2:
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x38]
	adds	r2, r2, r0
	ldr	r0, [sp, #0x114]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x114]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C65E4
	cmp	r1, #0
	beq	.L080C65CC
	adds	r0, r1, #0
	ldr	r1, [sp, #0x114]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C65CC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C66A8
	.word	0x00000534
	.word	0x000007C4
	.word	0x00000854
	.word	0x06010000
.L080C65E4:
	str	r1, [sp, #0x134]
	add	r1, sp, #0xa8
	mov	r5, r8
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x134]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C6600
	adds	r0, r1, #0
.L080C6600:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C661E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C6622
	mov	r0, r8
	bl	func_080D3378
	b	.L080C6622
.L080C661E:
	movs	r0, #0
	mov	r8, r0
.L080C6622:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080C6640
.L080C662C:
	cmp	r3, #0
	beq	.L080C663C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C663C:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C6640:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C662C
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa8]
	cmp	r1, #1
	bne	.L080C6662
	cmp	r5, #0
	beq	.L080C665E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C665E:
	adds	r5, #0x10
	b	.L080C6684
.L080C6662:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C6682
.L080C666A:
	cmp	r2, #0
	beq	.L080C667A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C667A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C666A
.L080C6682:
	adds	r5, r2, #0
.L080C6684:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C6694
.L080C668E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C668E
.L080C6694:
	cmp	r0, #0
	beq	.L080C669C
	bl	func_080CFAE4
.L080C669C:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C66A8:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xfb
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C66C2
	ldrh	r3, [r2, #4]
.L080C66C2:
	adds	r6, r4, #0
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r0, [sp, #0x114]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C66F4
	cmp	r1, #0
	beq	.L080C66E8
	adds	r0, r1, #0
	ldr	r1, [sp, #0x114]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C66E8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C67BC
	.word	0x050002A0
.L080C66F4:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xb0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xac
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C6710
	adds	r0, r1, #0
.L080C6710:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C672E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C6732
	mov	r0, r8
	bl	func_080D3378
	b	.L080C6732
.L080C672E:
	movs	r0, #0
	mov	r8, r0
.L080C6732:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080C675A
.L080C6740:
	cmp	r3, #0
	beq	.L080C6750
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6750:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C6740
.L080C675A:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb0]
	cmp	r1, #1
	bne	.L080C6776
	cmp	r5, #0
	beq	.L080C6772
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6772:
	adds	r5, #0x10
	b	.L080C6798
.L080C6776:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C6796
.L080C677E:
	cmp	r2, #0
	beq	.L080C678E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C678E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C677E
.L080C6796:
	adds	r5, r2, #0
.L080C6798:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C67A8
.L080C67A2:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C67A2
.L080C67A8:
	cmp	r0, #0
	beq	.L080C67B0
	bl	func_080CFAE4
.L080C67B0:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C67BC:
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
	ldr	r5, [pc, #0xcc]
	add	r5, sl
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080C67EA
	bl	func_08000608
.L080C67EA:
	str	r4, [r5]
	movs	r0, #0x68
	strh	r0, [r4]
	movs	r0, #0x8d
	strh	r0, [r4, #2]
	ldr	r0, [pc, #0xb8]
	add	r0, sl
	mov	r8, r0
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #8
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r1, #1
	strb	r1, [r0, #0x18]
	movs	r4, #0xfe
	lsls	r4, r4, #3
	add	r4, sl
	movs	r0, #0xa7
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r5, [r0]
	ldr	r6, [r5]
	ldr	r0, [sp, #0x128]
	ldr	r3, [r6, #0xc]
	adds	r1, r5, #0
	movs	r2, #6
	bl	func_080D30D0
	add	r0, sp, #0xb4
	ldr	r0, [r0]
	ldrh	r2, [r0, #0xc]
	add	r0, sp, #0x38
	ldr	r3, [r6, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	ldr	r0, [sp, #0x114]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0x114]
	ldm	r0!, {r2, r3, r5}
	stm	r4!, {r2, r3, r5}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xff
	lsls	r4, r4, #3
	add	r4, sl
	ldr	r7, [r4]
	mov	r6, r8
	ldr	r1, [r6, #4]
	mov	r0, r8
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C6878
	ldrh	r3, [r4, #4]
.L080C6878:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	ldr	r0, [sp, #0x114]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x114]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C68B8
	cmp	r1, #0
	beq	.L080C68A4
	adds	r0, r1, #0
	ldr	r1, [sp, #0x114]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C68A4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C697C
	.word	0x000007EC
	.word	0x0000086C
	.word	0x06010000
.L080C68B8:
	str	r1, [sp, #0x134]
	add	r1, sp, #0xc0
	movs	r5, #1
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0x134]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xbc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C68D4
	adds	r0, r1, #0
.L080C68D4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C68F2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C68F6
	mov	r0, r8
	bl	func_080D3378
	b	.L080C68F6
.L080C68F2:
	movs	r0, #0
	mov	r8, r0
.L080C68F6:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080C6914
.L080C6900:
	cmp	r3, #0
	beq	.L080C6910
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6910:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C6914:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C6900
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc0]
	cmp	r1, #1
	bne	.L080C6936
	cmp	r5, #0
	beq	.L080C6932
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6932:
	adds	r5, #0x10
	b	.L080C6958
.L080C6936:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C6956
.L080C693E:
	cmp	r2, #0
	beq	.L080C694E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C694E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C693E
.L080C6956:
	adds	r5, r2, #0
.L080C6958:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C6968
.L080C6962:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C6962
.L080C6968:
	cmp	r0, #0
	beq	.L080C6970
	bl	func_080CFAE4
.L080C6970:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C697C:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x80
	lsls	r2, r2, #4
	add	r2, sl
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080C6996
	ldrh	r3, [r2, #4]
.L080C6996:
	adds	r6, r4, #0
	add	r0, sp, #0x38
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	ldr	r0, [sp, #0x114]
	mov	sb, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C69C8
	cmp	r1, #0
	beq	.L080C69BC
	adds	r0, r1, #0
	ldr	r1, [sp, #0x114]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C69BC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C6A90
	.word	0x05000300
.L080C69C8:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xc8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x134]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xc4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C69E4
	adds	r0, r1, #0
.L080C69E4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C6A02
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C6A06
	mov	r0, r8
	bl	func_080D3378
	b	.L080C6A06
.L080C6A02:
	movs	r0, #0
	mov	r8, r0
.L080C6A06:
	adds	r5, r0, #0
	str	r5, [sp, #0x138]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x134]
	cmp	r2, r7
	beq	.L080C6A2E
.L080C6A14:
	cmp	r3, #0
	beq	.L080C6A24
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6A24:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C6A14
.L080C6A2E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc8]
	cmp	r1, #1
	bne	.L080C6A4A
	cmp	r5, #0
	beq	.L080C6A46
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6A46:
	adds	r5, #0x10
	b	.L080C6A6C
.L080C6A4A:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C6A6A
.L080C6A52:
	cmp	r2, #0
	beq	.L080C6A62
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6A62:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C6A52
.L080C6A6A:
	adds	r5, r2, #0
.L080C6A6C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C6A7C
.L080C6A76:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C6A76
.L080C6A7C:
	cmp	r0, #0
	beq	.L080C6A84
	bl	func_080CFAE4
.L080C6A84:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C6A90:
	movs	r0, #0x81
	lsls	r0, r0, #4
	add	r0, sl
	ldr	r2, [pc, #0x30]
	movs	r1, #0xcd
	bl	func_08008C40
	mov	r0, sl
	bl	func_080C2780
	movs	r0, #0
	str	r0, [sp, #0xfc]
	movs	r1, #0
	str	r1, [sp, #0x100]
	ldr	r1, [sp, #0x114]
	movs	r2, #0
	adds	r0, r1, #0
	adds	r0, #0xc
.L080C6AB4:
	str	r2, [r0]
	subs	r0, #4
	cmp	r0, r1
	bge	.L080C6AB4
	movs	r2, #0
	str	r2, [sp, #0x104]
	movs	r3, #0
	str	r3, [sp, #0x108]
	b	.L080C70D6
	.word	0xFFFF0000
	.byte	0x00
	.byte	0x00
.L080C6ACC:
	mov	r0, sl
	bl	func_080087D0
	mov	r0, sl
	bl	func_080088C0
	ldr	r1, [pc, #0x1c]
	add	r1, sl
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L080C6AFC
	ldr	r4, [sp, #0xfc]
	adds	r4, #1
	str	r4, [sp, #0xfc]
	cmp	r4, #0x78
	beq	.L080C6AEE
	b	.L080C70D0
.L080C6AEE:
	movs	r5, #0
	str	r5, [sp, #0xfc]
	movs	r0, #1
	b	.L080C70CE
	.word	0x08A80000
	.byte	0x00
	.byte	0x00
.L080C6AFC:
	mov	r0, sl
	bl	func_080088DC
	str	r0, [sp, #0x10c]
	ldr	r4, [pc, #0x58]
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
	ldr	r1, [pc, #0x28]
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
	bhi	.L080C6BB4
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000051C
	.word	0x00000814
	.word	0x080C6B6C
	.word	0x080C6B88
	.word	0x080C6BB4
	.word	0x080C6BB4
	.word	0x080C6B98
	.word	0x080C6BB4
	.word	0x080C6BB4
	.word	0x080C6BB4
	.word	0x44504802
	.word	0xF7896800
	.word	0xE00FFFAB
	.word	0x0000051C
	.word	0xD10B2F01
	.word	0x44544C0B
	.word	0x490B6820
	.word	0xFFB8F789
	.word	0xF7896820
	.word	0x4809FFDB
	.word	0x70074450
.L080C6BB4:
	ldr	r0, [pc, #0x20]
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080C6BC0
	b	.L080C7058
.L080C6BC0:
	cmp	r0, #2
	bgt	.L080C6BDC
	cmp	r0, #1
	beq	.L080C6BE4
	b	.L080C70D0
	.word	0x051C0000
	.word	0x7D580000
	.word	0x096B0810
	.word	0x08A80000
	.byte	0x00
	.byte	0x00
.L080C6BDC:
	cmp	r0, #3
	bne	.L080C6BE2
	b	.L080C70B0
.L080C6BE2:
	b	.L080C70D0
.L080C6BE4:
	ldr	r0, [pc, #0x3c]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C6BF0
	b	.L080C70D0
.L080C6BF0:
	ldr	r6, [sp, #0x108]
	adds	r6, #1
	str	r6, [sp, #0x108]
	ldr	r7, [sp, #0x104]
	lsls	r7, r7, #2
	str	r7, [sp, #0x130]
	cmp	r6, #0x14
	beq	.L080C6C02
	b	.L080C6E00
.L080C6C02:
	movs	r0, #0
	str	r0, [sp, #0x108]
	ldr	r2, [sp, #0x114]
	adds	r1, r2, r7
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
	ldr	r3, [sp, #0x104]
	cmp	r3, #2
	beq	.L080C6C28
	movs	r0, #0x82
	lsls	r0, r0, #4
	add	r0, sl
	movs	r1, #0xbf
	bl	func_08008B74
	b	.L080C6C34
	.word	0x0000096B
.L080C6C28:
	movs	r0, #0x82
	lsls	r0, r0, #4
	add	r0, sl
	movs	r1, #0xc0
	bl	func_08008B74
.L080C6C34:
	ldr	r4, [sp, #0x114]
	ldr	r5, [sp, #0x130]
	adds	r0, r4, r5
	ldr	r0, [r0]
	add	r1, sp, #0x30
	movs	r2, #0
	bl	func_0804E98C
	ldr	r6, [sp, #0x104]
	lsls	r4, r6, #6
	adds	r0, r4, r6
	lsls	r5, r0, #2
	mov	r7, sl
	adds	r1, r5, r7
	add	r0, sp, #0xcc
	movs	r6, #4
	movs	r7, #2
	movs	r2, #0
	mov	r8, r2
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r3, #0x88
	lsls	r3, r3, #1
	adds	r1, r1, r3
	bl	func_0804E5C8
	ldr	r0, [sp, #0x104]
	cmp	r0, #2
	beq	.L080C6CA2
	add	r0, sp, #0x30
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r3, sl
	adds	r1, r5, r3
	movs	r3, #5
	add	r0, sp, #0xd0
	strh	r6, [r0]
	strh	r7, [r0, #2]
	ldr	r0, [r0]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	add	r6, sp, #0x30
	str	r6, [sp]
	mov	r7, r8
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080C6CD2
.L080C6CA2:
	add	r0, sp, #0x30
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r3, #7
	add	r0, sp, #0xd4
	strh	r6, [r0]
	add	r1, sp, #0x104
	ldrh	r1, [r1]
	strh	r1, [r0, #2]
	ldr	r0, [r0]
	movs	r1, #0xc6
	lsls	r1, r1, #2
	add	r1, sl
	add	r5, sp, #0x30
	str	r5, [sp]
	mov	r6, r8
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
.L080C6CD2:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x104]
	adds	r4, r4, r7
	lsls	r4, r4, #2
	add	r4, sl
	movs	r0, #0x88
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r0, [pc, #0x44]
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r2, r7, #3
	adds	r2, r2, r0
	movs	r3, #0x80
	lsls	r3, r3, #1
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x34]
	adds	r2, r2, r1
	add	r0, sp, #0x48
	adds	r1, r4, #0
	bl	func_08008F14
	add	r2, sp, #0x48
	mov	sb, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	mov	r3, sb
	str	r3, [sp, #0x118]
	cmp	r1, r0
	beq	.L080C6D38
	cmp	r1, #0
	beq	.L080C6D28
	adds	r0, r1, #0
	adds	r1, r3, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6D28:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080C6E00
	.word	0x0000088C
	.word	0x06010000
.L080C6D38:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xdc
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r2, [sp, #0x134]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xd8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C6D54
	adds	r0, r1, #0
.L080C6D54:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C6D72
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C6D76
	mov	r0, r8
	bl	func_080D3378
	b	.L080C6D76
.L080C6D72:
	movs	r0, #0
	mov	r8, r0
.L080C6D76:
	adds	r6, r0, #0
	str	r6, [sp, #0x138]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r4, [sp, #0x134]
	cmp	r2, r4
	beq	.L080C6D9E
.L080C6D84:
	cmp	r3, #0
	beq	.L080C6D94
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6D94:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x134]
	cmp	r2, r6
	bne	.L080C6D84
.L080C6D9E:
	adds	r6, r3, #0
	ldr	r1, [sp, #0xdc]
	cmp	r1, #1
	bne	.L080C6DBA
	cmp	r6, #0
	beq	.L080C6DB6
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6DB6:
	adds	r6, #0x10
	b	.L080C6DDC
.L080C6DBA:
	adds	r3, r1, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080C6DDA
.L080C6DC2:
	cmp	r2, #0
	beq	.L080C6DD2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6DD2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C6DC2
.L080C6DDA:
	adds	r6, r2, #0
.L080C6DDC:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C6DEC
.L080C6DE6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C6DE6
.L080C6DEC:
	cmp	r0, #0
	beq	.L080C6DF4
	bl	func_080CFAE4
.L080C6DF4:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r1, [sp, #0x138]
	str	r1, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080C6E00:
	ldr	r2, [sp, #0x114]
	ldr	r3, [sp, #0x130]
	adds	r0, r2, r3
	adds	r1, r3, #0
	add	r1, sp, r1
	adds	r1, #0x10
	ldr	r2, [r0]
	ldr	r0, [r1]
	cmp	r2, r0
	bne	.L080C6E1A
	ldr	r4, [sp, #0x104]
	adds	r4, #1
	str	r4, [sp, #0x104]
.L080C6E1A:
	movs	r0, #9
	ldr	r5, [sp, #0x10c]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C6E26
	b	.L080C7028
.L080C6E26:
	movs	r6, #0
	str	r6, [sp, #0xf4]
	mov	r7, sp
	adds	r7, #0x48
	str	r7, [sp, #0x118]
	mov	r0, sp
	adds	r0, #0xe0
	str	r0, [sp, #0x12c]
	mov	r1, sp
	adds	r1, #0xe4
	str	r1, [sp, #0x110]
.L080C6E3C:
	ldr	r2, [sp, #0xf4]
	lsls	r0, r2, #2
	ldr	r3, [sp, #0x114]
	adds	r1, r3, r0
	add	r0, sp, r0
	adds	r0, #0x10
	ldr	r0, [r0]
	str	r0, [r1]
	add	r1, sp, #0x30
	movs	r2, #0
	bl	func_0804E98C
	ldr	r5, [sp, #0xf4]
	lsls	r4, r5, #6
	adds	r0, r4, r5
	lsls	r5, r0, #2
	mov	r6, sl
	adds	r1, r5, r6
	add	r0, sp, #0xe0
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
	ldr	r7, [sp, #0xf4]
	cmp	r7, #2
	beq	.L080C6EB6
	add	r0, sp, #0x30
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	mov	r0, sl
	adds	r1, r5, r0
	movs	r3, #5
	movs	r6, #4
	ldr	r5, [sp, #0x110]
	strh	r6, [r5]
	movs	r7, #2
	strh	r7, [r5, #2]
	ldr	r0, [r5]
	movs	r5, #0x88
	lsls	r5, r5, #1
	adds	r1, r1, r5
	add	r6, sp, #0x30
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	b	.L080C6EE8
.L080C6EB6:
	add	r0, sp, #0x30
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x20
	subs	r2, r2, r0
	movs	r1, #7
	add	r0, sp, #0xe8
	movs	r3, #4
	strh	r3, [r0]
	add	r5, sp, #0xf4
	ldrh	r5, [r5]
	strh	r5, [r0, #2]
	ldr	r0, [r0]
	add	r6, sp, #0x30
	str	r6, [sp]
	movs	r7, #0
	str	r7, [sp, #4]
	str	r1, [sp, #8]
	movs	r1, #0xc6
	lsls	r1, r1, #2
	add	r1, sl
	movs	r3, #0
	bl	func_0804E780
.L080C6EE8:
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r0, [sp, #0xf4]
	adds	r4, r4, r0
	lsls	r4, r4, #2
	add	r4, sl
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r4, r4, r1
	ldr	r0, [pc, #0x4c]
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r3, [sp, #0xf4]
	lsls	r2, r3, #3
	adds	r2, r2, r0
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x3c]
	adds	r2, r2, r6
	add	r0, sp, #0x48
	adds	r1, r4, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_08008F14
	ldr	r7, [sp, #0x118]
	mov	sb, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C6F54
	cmp	r1, #0
	beq	.L080C6F3C
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6F3C:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0xf4]
	adds	r5, #1
	str	r5, [sp, #0x120]
	b	.L080C701E
	.word	0x088C0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C6F54:
	str	r1, [sp, #0x134]
	movs	r0, #1
	add	r1, sp, #0xf0
	str	r0, [r1]
	ldr	r0, [r5]
	ldr	r6, [sp, #0x134]
	subs	r0, r6, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xec
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C6F70
	adds	r0, r1, #0
.L080C6F70:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C6F8E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C6F92
	mov	r0, r8
	bl	func_080D3378
	b	.L080C6F92
.L080C6F8E:
	movs	r0, #0
	mov	r8, r0
.L080C6F92:
	adds	r6, r0, #0
	str	r6, [sp, #0x138]
	ldr	r2, [r5]
	adds	r3, r6, #0
	ldr	r7, [sp, #0xf4]
	adds	r7, #1
	str	r7, [sp, #0x120]
	b	.L080C6FB6
.L080C6FA2:
	cmp	r3, #0
	beq	.L080C6FB2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6FB2:
	adds	r2, #0x10
	adds	r3, #0x10
.L080C6FB6:
	ldr	r0, [sp, #0x134]
	cmp	r2, r0
	bne	.L080C6FA2
	adds	r6, r3, #0
	ldr	r1, [sp, #0xf0]
	cmp	r1, #1
	bne	.L080C6FD8
	cmp	r6, #0
	beq	.L080C6FD4
	adds	r0, r6, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6FD4:
	adds	r6, #0x10
	b	.L080C6FFA
.L080C6FD8:
	adds	r3, r1, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080C6FF8
.L080C6FE0:
	cmp	r2, #0
	beq	.L080C6FF0
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C6FF0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C6FE0
.L080C6FF8:
	adds	r6, r2, #0
.L080C6FFA:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C700A
.L080C7004:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C7004
.L080C700A:
	cmp	r0, #0
	beq	.L080C7012
	bl	func_080CFAE4
.L080C7012:
	ldr	r0, [sp, #0x138]
	add	r0, r8
	ldr	r7, [sp, #0x138]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080C701E:
	ldr	r0, [sp, #0x120]
	str	r0, [sp, #0xf4]
	cmp	r0, #3
	bgt	.L080C7028
	b	.L080C6E3C
.L080C7028:
	ldr	r1, [sp, #0x38]
	ldr	r0, [sp, #0x10]
	cmp	r1, r0
	bne	.L080C70D0
	ldr	r2, [sp, #0x114]
	ldr	r1, [r2, #4]
	ldr	r0, [sp, #0x14]
	cmp	r1, r0
	bne	.L080C70D0
	ldr	r1, [r2, #8]
	ldr	r0, [sp, #0x18]
	cmp	r1, r0
	bne	.L080C70D0
	ldr	r1, [r2, #0xc]
	ldr	r0, [sp, #0x1c]
	cmp	r1, r0
	bne	.L080C70D0
	ldr	r1, [pc, #8]
	add	r1, sl
	movs	r0, #2
	b	.L080C70CE
	.word	0x08A80000
	.byte	0x00
	.byte	0x00
.L080C7058:
	ldr	r3, [sp, #0x100]
	adds	r3, #1
	str	r3, [sp, #0x100]
	cmp	r3, #0x3c
	bne	.L080C7096
	ldr	r1, [pc, #0x1c]
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
	ldr	r0, [pc, #0x18]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C708C
	ldr	r0, [pc, #0x10]
	add	r0, sl
	movs	r1, #0xb7
	bl	func_08008B74
	b	.L080C7096
	.word	0x0000096D
	.word	0x0000096A
	.word	0x00000818
.L080C708C:
	ldr	r0, [pc, #0x18]
	add	r0, sl
	movs	r1, #0xb6
	bl	func_08008B74
.L080C7096:
	ldr	r4, [sp, #0x100]
	cmp	r4, #0xf0
	bne	.L080C70D0
	movs	r5, #0
	str	r5, [sp, #0x100]
	ldr	r1, [pc, #8]
	add	r1, sl
	movs	r0, #3
	b	.L080C70CE
	.word	0x00000818
	.word	0x000008A8
.L080C70B0:
	ldr	r6, [sp, #0x100]
	adds	r6, #1
	str	r6, [sp, #0x100]
	movs	r0, #9
	ldr	r7, [sp, #0x10c]
	ands	r0, r7
	cmp	r0, #0
	bne	.L080C70C8
	movs	r0, #0x96
	lsls	r0, r0, #2
	cmp	r6, r0
	bne	.L080C70D0
.L080C70C8:
	ldr	r1, [pc, #0x28]
	add	r1, sl
	movs	r0, #7
.L080C70CE:
	str	r0, [r1]
.L080C70D0:
	mov	r0, sl
	bl	func_080C2780
.L080C70D6:
	ldr	r0, [pc, #0x1c]
	add	r0, sl
	ldr	r0, [r0]
	cmp	r0, #6
	bne	.L080C70E2
	b	.L080C6ACC
.L080C70E2:
	add	sp, #0x13c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000089C
	.size func_080C5AB0, .-func_080C5AB0

@ ------------------------------------------------------------
@ func_080C70F8  @ ROM 0x0C70F8  (1112 bytes, 30 ins)  [Stan: func_080C76D4 @ 080C76D4]
@   refs: 0x080C7124
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C70F8
	.type func_080C70F8, %function
func_080C70F8:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	bl	func_080088CC
	adds	r6, r0, #0
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	subs	r0, #4
	cmp	r0, #5
	bls	.L080C7110
	b	.L080C7536
.L080C7110:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x000008BC
	.word	0x080C7124
	.word	0x080C713C
	.word	0x080C71E8
	.word	0x080C7268
	.word	0x080C7310
	.word	0x080C73B4
	.word	0x080C74E4
	.word	0x192A4C13
	.word	0x1C017810
	.word	0xD93F2958
	.word	0x70103802
	.word	0x18294810
	.word	0x38027808
	.word	0x06007008
	.word	0x20101602
	.word	0x42824240
	.word	0x2000D11C
	.word	0x4A0B7008
	.word	0x780818A9
	.word	0x70083801
	.word	0x40302020
	.word	0x0E010600
	.word	0xD0002900
	.word	0x3408E1DB
	.word	0x60011928
	.word	0x18294804
	.word	0xE1D32001
	.word	0x000008B4
	.word	0x000008B8
	.word	0x000008B6
	.word	0x000008C4
	.word	0xD0002A00
	.word	0x2020E1C9
	.word	0x06004030
	.word	0x29000E01
	.word	0xE1C2D000
	.word	0x18A84A03
	.word	0x4C036001
	.word	0x20011929
	.word	0x0000E1BA
	.word	0x000008BC
	.word	0x000008C4
	.word	0xD0002958
	.word	0x4804E1B3
	.word	0x20001829
	.word	0x4A036008
	.word	0x200118A9
	.word	0x0000E1AA
	.word	0x000008BC
	.word	0x000008C4
	.word	0x192A4C10
	.word	0x1C017810
	.word	0xD82A2997
	.word	0x70103002
	.word	0x1829480D
	.word	0x30027808
	.word	0x06007008
	.word	0x2A101602
	.word	0x2000D116
	.word	0x34027008
	.word	0x78081929
	.word	0x70083001
	.word	0x40101C30
	.word	0x28000600
	.word	0xE188D000
	.word	0x18684903
	.word	0x0000E014
	.word	0x000008B4
	.word	0x000008B8
	.word	0x000008BC
	.word	0xD0002A00
	.word	0x2010E17B
	.word	0x28004030
	.word	0xE176D000
	.word	0x2998E002
	.word	0xE172D000
	.word	0x19284C03
	.word	0x60012101
	.word	0x18A84A02
	.word	0xE16A7001
	.word	0x000008BC
	.word	0x000008C4
	.word	0x192A4C13
	.word	0x1C017810
	.word	0xD93D2931
	.word	0x70103802
	.word	0x18294810
	.word	0x38027808
	.word	0x06007008
	.word	0x20101602
	.word	0x42824240
	.word	0x2000D11C
	.word	0x4A0B7008
	.word	0x780818A9
	.word	0x70083801
	.word	0x40302040
	.word	0xD0002800
	.word	0x3407E147
	.word	0x20021929
	.word	0x48056008
	.word	0x20011829
	.word	0x0000E13E
	.word	0x000008B5
	.word	0x000008B9
	.word	0x000008B7
	.word	0x000008C4
	.word	0xD0002A00
	.word	0x2040E133
	.word	0x28004030
	.word	0xE12ED000
	.word	0x18A94A03
	.word	0x60082002
	.word	0x19294C02
	.word	0xE1252001
	.word	0x000008BC
	.word	0x000008C4
	.word	0xD0002931
	.word	0x4804E11F
	.word	0x20021829
	.word	0x4A036008
	.word	0x200118A9
	.word	0x0000E116
	.word	0x000008BC
	.word	0x000008C4
	.word	0x192A4C12
	.word	0x1C017810
	.word	0xD83B2970
	.word	0x70103002
	.word	0x1829480F
	.word	0x30027808
	.word	0x06007008
	.word	0x28101600
	.word	0x2000D11C
	.word	0x4A0B7008
	.word	0x780818A9
	.word	0x70083001
	.word	0x40302080
	.word	0xD0002800
	.word	0x3407E0F5
	.word	0x20031929
	.word	0x48056008
	.word	0x20011829
	.word	0x0000E0EC
	.word	0x000008B5
	.word	0x000008B9
	.word	0x000008B7
	.word	0x000008C4
	.word	0xD0002800
	.word	0x2080E0E1
	.word	0x28004030
	.word	0xE0DCD000
	.word	0x18A94A03
	.word	0x60082003
	.word	0x19294C02
	.word	0xE0D32001
	.word	0x000008BC
	.word	0x000008C4
	.word	0xD0002971
	.word	0x4804E0CD
	.word	0x20031829
	.word	0x4A036008
	.word	0x200118A9
	.word	0x0000E0C4
	.word	0x000008BC
	.word	0x000008C4
	.word	0x192A4C0B
	.word	0x1868490B
	.word	0x00887801
	.word	0x78121840
	.word	0x4A091881
	.word	0x780018A8
	.word	0xD1112800
	.word	0x1929340F
	.word	0x70082001
	.word	0x18294805
	.word	0x380A7808
	.word	0xE0267008
	.word	0x000008B6
	.word	0x000008B7
	.word	0x00000979
	.word	0x000008B5
	.word	0xD1092814
	.word	0x18280088
	.word	0x18404902
	.word	0x70012101
	.word	0x0000E015
	.word	0x00000904
	.word	0xD1102832
	.word	0x18A84A29
	.word	0x28007800
	.word	0x0088D10B
	.word	0x4C271828
	.word	0x21011900
	.word	0x21827001
	.word	0x18680109
	.word	0xF741216C
	.word	0x4C23FBA1
	.word	0x7810192A
	.word	0x23003001
	.word	0x06007010
	.word	0x283C0E00
	.word	0x481FD177
	.word	0x78081829
	.word	0x7008300A
	.word	0x1868491D
	.word	0x70137003
	.word	0x18A94A1C
	.word	0x19283CB9
	.word	0x60086800
	.word	0x1868491A
	.word	0x70012101
	.word	0x40081C30
	.word	0xD0022800
	.word	0x18A832AC
	.word	0x4C167003
	.word	0x4916192A
	.word	0x19283CCF
	.word	0x00806800
	.word	0x78111840
	.word	0x42817840
	.word	0x7013D151
	.word	0x18294811
	.word	0x60082005
	.word	0x01092181
	.word	0x21801868
	.word	0xF7410049
	.word	0x4A0DFBC3
	.word	0x21BB18A8
	.word	0xFB60F741
	.word	0x0000E03F
	.word	0x00000969
	.word	0x00000905
	.word	0x00000979
	.word	0x000008B5
	.word	0x000008C5
	.word	0x000008BC
	.word	0x000008C4
	.word	0x0000097F
	.word	0x08107ADC
	.word	0x0000089C
	.word	0x00000818
	.word	0x19294C1A
	.word	0x30017808
	.word	0x06007008
	.word	0x283C0E00
	.word	0x2000D11F
	.word	0x48167008
	.word	0x228C1829
	.word	0x18A80112
	.word	0x60086800
	.word	0x19283CB6
	.word	0x70042401
	.word	0x00C020E5
	.word	0x6811182A
	.word	0x00402080
	.word	0x68108208
	.word	0xF7972106
	.word	0x1C30F83F
	.word	0x28004020
	.word	0x4A0AD003
	.word	0x200018A9
	.byte	0x08
	.byte	0x70
.L080C7536:
	ldr	r4, [pc, #0x20]
	adds	r1, r5, r4
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080C754A
	movs	r0, #1
	ands	r6, r0
	cmp	r6, #0
	bne	.L080C754A
	strb	r0, [r1]
.L080C754A:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000097A
	.word	0x000008BC
	.word	0x00000968
	.size func_080C70F8, .-func_080C70F8

@ ------------------------------------------------------------
@ func_080C755C  @ ROM 0x0C755C  (36 bytes, 18 ins)  [Stan: func_080C7B38 @ 080C7B38]
@   refs: 0x08107D8A
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C755C
	.type func_080C755C, %function
func_080C755C:
	ldr	r2, [pc, #0x20]
	ldr	r3, [pc, #0x24]
	adds	r1, r0, r3
	ldr	r1, [r1]
	lsls	r1, r1, #1
	adds	r1, r1, r2
	movs	r2, #0x98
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
	.word	0x08107D8A
	.word	0x000008BC
	.size func_080C755C, .-func_080C755C

@ ------------------------------------------------------------
@ func_080C7588  @ ROM 0x0C7588  (16 bytes, 8 ins)  [Stan: func_080C7B64 @ 080C7B64]
@   refs: 0x08107D9E
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7588
	.type func_080C7588, %function
func_080C7588:
	ldr	r1, [pc, #0xc]
	ldr	r2, [pc, #0x10]
	adds	r0, r0, r2
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	bx	lr
	.word	0x08107D9E
	.word	0x00000984
	.size func_080C7588, .-func_080C7588

@ ------------------------------------------------------------
@ func_080C75A0  @ ROM 0x0C75A0  (108 bytes, 54 ins)  [Stan: func_080C7B7C @ 080C7B7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C75A0
	.type func_080C75A0, %function
func_080C75A0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	ldr	r4, [pc, #0x60]
	ands	r3, r4
	orrs	r3, r2
	ldr	r0, [pc, #0x60]
	ands	r3, r0
	adds	r1, r3, #0
	lsls	r0, r3, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #4
	bls	.L080C75E0
	adds	r2, r4, #0
.L080C75BE:
	subs	r0, r1, #5
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ands	r3, r2
	orrs	r3, r0
	lsrs	r0, r3, #8
	adds	r0, #1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x10
	ldr	r1, [pc, #0x3c]
	ands	r3, r1
	orrs	r3, r0
	adds	r1, r3, #0
	lsls	r0, r3, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #4
	bhi	.L080C75BE
.L080C75E0:
	lsls	r0, r3, #0x1c
	movs	r1, #0xa0
	lsls	r1, r1, #0x17
	adds	r0, r0, r1
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x20]
	ands	r3, r1
	orrs	r3, r0
	lsrs	r0, r3, #8
	lsls	r0, r0, #0x1c
	movs	r1, #0xa0
	lsls	r1, r1, #0x16
	adds	r0, r0, r1
	lsrs	r0, r0, #0x10
	ldr	r1, [pc, #0x10]
	ands	r3, r1
	orrs	r3, r0
	str	r3, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xFFFFFF00
	.word	0xFFFF00FF
	.size func_080C75A0, .-func_080C75A0

@ ------------------------------------------------------------
@ func_080C7614  @ ROM 0x0C7614  (380 bytes, 166 ins)  [Stan: func_080C7BF0 @ 080C7BF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7614
	.type func_080C7614, %function
func_080C7614:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r4, r0, #0
	bl	func_080088CC
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L080C762C
	b	.L080C7784
.L080C762C:
	ldr	r1, [pc, #0x78]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #3
	ble	.L080C7638
	b	.L080C7784
.L080C7638:
	ldr	r2, [pc, #0x70]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C7644
	b	.L080C7784
.L080C7644:
	subs	r2, #0xa8
	adds	r0, r4, r2
	str	r1, [r0]
	ldr	r0, [pc, #0x64]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	ldr	r1, [pc, #0x5c]
	adds	r2, r4, r1
	adds	r1, #1
	adds	r0, r4, r1
	ldrb	r1, [r0]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	ldrb	r2, [r2]
	adds	r2, r2, r0
	mov	sb, r2
	movs	r2, #0
	mov	r8, r2
	ldr	r0, [pc, #0x48]
	adds	r2, r4, r0
	ldr	r1, [pc, #0x34]
	adds	r7, r4, r1
	subs	r0, #0xb4
	adds	r0, r0, r4
	mov	ip, r0
	movs	r6, #1
	adds	r1, #0xd
	adds	r5, r4, r1
	ldr	r0, [pc, #0x38]
	adds	r1, r4, r0
	adds	r0, #0xa1
	adds	r3, r4, r0
.L080C7688:
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L080C76C0
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	movs	r0, #9
	str	r0, [r7]
	mov	r1, ip
	strb	r6, [r1]
	strb	r6, [r3]
	movs	r2, #0x82
	lsls	r2, r2, #4
	adds	r0, r4, r2
	b	.L080C76E2
	.word	0x08BC0000
	.word	0x09680000
	.word	0x096F0000
	.word	0x08B60000
	.word	0x09780000
	.word	0x08C80000
	.byte	0x00
	.byte	0x00
.L080C76C0:
	ldrb	r0, [r1, #2]
	cmp	r0, sb
	bne	.L080C7744
	ldrb	r0, [r1, #1]
	cmp	r0, #0
	beq	.L080C76EA
	movs	r0, #9
	str	r0, [r7]
	mov	r0, ip
	strb	r6, [r0]
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	strb	r6, [r3]
	movs	r1, #0x82
	lsls	r1, r1, #4
	adds	r0, r4, r1
.L080C76E2:
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L080C7752
.L080C76EA:
	strb	r6, [r5]
	ldr	r2, [pc, #0x1c]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	subs	r0, #1
	cmp	r8, r0
	bne	.L080C7710
	ldrb	r0, [r3]
	cmp	r0, #0
	bne	.L080C7710
	movs	r0, #0x97
	lsls	r0, r0, #4
	adds	r1, r4, r0
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	b	.L080C7712
	.word	0x0000096F
.L080C7710:
	strb	r6, [r3]
.L080C7712:
	movs	r0, #8
	str	r0, [r7]
	mov	r1, ip
	strb	r6, [r1]
	movs	r2, #0x82
	lsls	r2, r2, #4
	adds	r0, r4, r2
	movs	r1, #0xbc
	bl	func_08008B74
	ldr	r1, [pc, #0x14]
	adds	r0, r4, r1
	movs	r1, #0xbe
	bl	func_08008B74
	ldr	r2, [pc, #0xc]
	adds	r1, r4, r2
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	b	.L080C7752
	.word	0x00000818
	.word	0x0000097F
.L080C7744:
	adds	r5, #4
	adds	r1, #4
	movs	r0, #1
	add	r8, r0
	mov	r0, r8
	cmp	r0, #0xe
	ble	.L080C7688
.L080C7752:
	mov	r1, r8
	cmp	r1, #0xf
	bne	.L080C7784
	ldr	r2, [pc, #0x34]
	adds	r1, r4, r2
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	ldr	r0, [pc, #0x30]
	adds	r1, r4, r0
	movs	r0, #9
	str	r0, [r1]
	ldr	r1, [pc, #0x2c]
	adds	r0, r4, r1
	movs	r1, #1
	strb	r1, [r0]
	subs	r2, #0xf
	adds	r0, r4, r2
	strb	r1, [r0]
	movs	r1, #0x82
	lsls	r1, r1, #4
	adds	r0, r4, r1
	movs	r1, #0xc7
	bl	func_08008B74
.L080C7784:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000978
	.word	0x000008BC
	.word	0x000008C4
	.size func_080C7614, .-func_080C7614

@ ------------------------------------------------------------
@ func_080C779C  @ ROM 0x0C779C  (128 bytes, 57 ins)  [Stan: func_080C7D78 @ 080C7D78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C779C
	.type func_080C779C, %function
func_080C779C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r1, r0
	cmp	r1, #0
	beq	.L080C7816
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	movs	r1, #0xb8
	bl	func_08008B74
	ldr	r2, [pc, #0x14]
	adds	r1, r4, r2
	ldr	r2, [r1]
	cmp	r2, #0
	beq	.L080C77D0
	cmp	r2, #1
	beq	.L080C77F2
	b	.L080C7816
	.word	0x081C0000
	.word	0x08A40000
	.byte	0x00
	.byte	0x00
.L080C77D0:
	movs	r0, #1
	str	r0, [r1]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	strh	r2, [r0, #0x10]
	subs	r1, #0x50
	adds	r0, r4, r1
	ldr	r0, [r0]
	strh	r2, [r0, #0x10]
	movs	r1, #0xe5
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	strh	r2, [r0, #0x10]
	b	.L080C7816
.L080C77F2:
	movs	r0, #0
	str	r0, [r1]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r4, r2
	ldr	r0, [r0]
	movs	r1, #0x80
	lsls	r1, r1, #1
	strh	r1, [r0, #0x10]
	subs	r2, #0x50
	adds	r0, r4, r2
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
	movs	r2, #0xe5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	ldr	r0, [r0]
	strh	r1, [r0, #0x10]
.L080C7816:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080C779C, .-func_080C779C

@ ------------------------------------------------------------
@ func_080C781C  @ ROM 0x0C781C  (168 bytes, 74 ins)  [Stan: func_080C7DF8 @ 080C7DF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C781C
	.type func_080C781C, %function
func_080C781C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080088CC
	adds	r2, r0, #0
	ldr	r0, [pc, #0x24]
	adds	r3, r4, r0
	ldr	r1, [r3]
	cmp	r1, #7
	bgt	.L080C78BE
	movs	r0, #0x20
	ands	r0, r2
	cmp	r0, #0
	beq	.L080C7850
	cmp	r1, #6
	beq	.L080C7850
	cmp	r1, #7
	beq	.L080C7850
	cmp	r1, #4
	beq	.L080C7850
	movs	r0, #4
	str	r0, [r3]
	b	.L080C78B6
	.word	0x08BC0000
	.byte	0x00
	.byte	0x00
.L080C7850:
	movs	r0, #0x10
	ands	r0, r2
	cmp	r0, #0
	beq	.L080C7874
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #6
	beq	.L080C7874
	cmp	r0, #7
	beq	.L080C7874
	cmp	r0, #5
	beq	.L080C7874
	movs	r0, #5
	b	.L080C78B4
	.word	0x08BC0000
	.byte	0x00
	.byte	0x00
.L080C7874:
	movs	r0, #0x40
	ands	r0, r2
	cmp	r0, #0
	beq	.L080C7898
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #4
	beq	.L080C7898
	cmp	r0, #5
	beq	.L080C7898
	cmp	r0, #6
	beq	.L080C7898
	movs	r0, #6
	b	.L080C78B4
	.word	0x08BC0000
	.byte	0x00
	.byte	0x00
.L080C7898:
	movs	r0, #0x80
	ands	r0, r2
	cmp	r0, #0
	beq	.L080C78BE
	ldr	r0, [pc, #0x20]
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #4
	beq	.L080C78BE
	cmp	r0, #5
	beq	.L080C78BE
	cmp	r0, #7
	beq	.L080C78BE
	movs	r0, #7
.L080C78B4:
	str	r0, [r1]
.L080C78B6:
	ldr	r0, [pc, #0x10]
	adds	r1, r4, r0
	movs	r0, #1
	strb	r0, [r1]
.L080C78BE:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000008BC
	.word	0x000008C4
	.size func_080C781C, .-func_080C781C

@ ------------------------------------------------------------
@ func_080C78CC  @ ROM 0x0C78CC  (32 bytes, 14 ins)  [Stan: func_080C7EA8 @ 080C7EA8]
@   refs: 0x080E7990
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C78CC
	.type func_080C78CC, %function
func_080C78CC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r4]
	ldr	r0, [pc, #0x18]
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080C07F8
	str	r0, [r4, #4]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E7990
	.word	0x0000098C
	.size func_080C78CC, .-func_080C78CC

@ ------------------------------------------------------------
@ func_080C78F4  @ ROM 0x0C78F4  (42 bytes, 19 ins)  [Stan: func_080C7ED0 @ 080C7ED0]
@   refs: 0x080E7990
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C78F4
	.type func_080C78F4, %function
func_080C78F4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080C7910
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080C7910:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7990
	.size func_080C78F4, .-func_080C78F4

@ ------------------------------------------------------------
@ func_080C7924  @ ROM 0x0C7924  (12 bytes, 5 ins)  [Stan: func_080C7F00 @ 080C7F00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7924
	.type func_080C7924, %function
func_080C7924:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080C0CE4
	pop	{r1}
	bx	r1
	.size func_080C7924, .-func_080C7924

@ ------------------------------------------------------------
@ func_080C7930  @ ROM 0x0C7930  (12 bytes, 6 ins)  [Stan: func_080C7F0C @ 080C7F0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7930
	.type func_080C7930, %function
func_080C7930:
	ldr	r0, [r0, #4]
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	bx	lr
	movs	r0, r0
	.word	0x00000974
	.size func_080C7930, .-func_080C7930

@ ------------------------------------------------------------
@ func_080C7940  @ ROM 0x0C7940  (58 bytes, 27 ins)  [Stan: func_080C7F1C @ 080C7F1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7940
	.type func_080C7940, %function
func_080C7940:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_080C0CF0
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
	beq	.L080C7970
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080C7970:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080C7940, .-func_080C7940

@ ------------------------------------------------------------
@ func_080C797C  @ ROM 0x0C797C  (952 bytes, 433 ins)  [Stan: func_080C7F58 @ 080C7F58]
@   refs: 0x080E79A0, 0x082AD1F0, 0x084AE370, 0x084D9690
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C797C
	.type func_080C797C, %function
func_080C797C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x58
	adds	r7, r0, #0
	adds	r4, r1, #0
	bl	func_0800844C
	ldr	r0, [pc, #0x3a0]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	movs	r4, #0
	strh	r4, [r7, #0xc]
	str	r4, [r7, #0x10]
	movs	r6, #1
	rsbs	r6, r6, #0
	str	r6, [r7, #0x14]
	adds	r0, r7, #0
	adds	r0, #0x18
	movs	r1, #1
	bl	func_08008B5C
	str	r4, [r7, #0x1c]
	str	r4, [r7, #0x20]
	movs	r1, #0xa9
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	add	r0, sp, #0xc
	bl	func_08008364
	add	r5, sp, #0x10
	adds	r0, r5, #0
	bl	func_08007714
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r5, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1c
	movs	r3, #0
	bl	func_08050A4C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	movs	r0, #0xd5
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0xd7
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xd9
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0xdb
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xdd
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0xdf
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xe1
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0xe3
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0xe5
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0xe7
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xe9
	lsls	r0, r0, #2
	adds	r4, r7, r0
	movs	r5, #8
	mov	r1, sp
	adds	r1, #0x14
	str	r1, [sp, #0x50]
	movs	r0, #0
	mov	r8, r0
.L080C7AD4:
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r1, r8
	str	r1, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L080C7AD4
	movs	r0, #0xfb
	lsls	r0, r0, #2
	adds	r4, r7, r0
	movs	r5, #8
	movs	r1, #0xad
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x48]
	ldr	r0, [pc, #0x240]
	adds	r0, r0, r7
	mov	sl, r0
	movs	r1, #0xb3
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x20]
	movs	r0, #0xb4
	lsls	r0, r0, #3
	adds	r0, r7, r0
	str	r0, [sp, #0x28]
	ldr	r1, [pc, #0x22c]
	adds	r1, r1, r7
	mov	sb, r1
	movs	r0, #0xba
	lsls	r0, r0, #3
	adds	r0, r7, r0
	str	r0, [sp, #0x34]
	movs	r1, #0xbb
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x38]
	ldr	r0, [pc, #0x21c]
	adds	r0, r7, r0
	str	r0, [sp, #0x3c]
	movs	r1, #0xc1
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x40]
	movs	r0, #0xc2
	lsls	r0, r0, #3
	adds	r0, r7, r0
	str	r0, [sp, #0x44]
	ldr	r1, [pc, #0x208]
	adds	r1, r7, r1
	str	r1, [sp, #0x4c]
	movs	r0, #0xc8
	lsls	r0, r0, #3
	adds	r0, r7, r0
	str	r0, [sp, #0x54]
	movs	r1, #0xc9
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x1c]
	ldr	r0, [pc, #0x1f8]
	adds	r0, r7, r0
	str	r0, [sp, #0x24]
	movs	r1, #0xcc
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x2c]
	ldr	r0, [pc, #0x1ec]
	adds	r0, r7, r0
	str	r0, [sp, #0x30]
	movs	r1, #0
	mov	r8, r1
	movs	r6, #1
	rsbs	r6, r6, #0
.L080C7B6A:
	adds	r0, r4, #0
	bl	func_08007130
	mov	r0, r8
	str	r0, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L080C7B6A
	ldr	r1, [pc, #0x1d0]
	adds	r0, r7, r1
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	adds	r1, #4
	adds	r0, r7, r1
	str	r7, [sp, #0x14]
	ldr	r1, [sp, #0x50]
	bl	func_080E4BC4
	ldr	r0, [pc, #0x1c0]
	adds	r6, r7, r0
	ldr	r1, [pc, #0x1c0]
	adds	r0, r6, #0
	bl	func_0805E410
	ldr	r1, [pc, #0x1bc]
	adds	r1, r7, r1
	str	r1, [sp, #0x18]
	ldr	r1, [pc, #0x1b8]
	ldr	r0, [sp, #0x18]
	bl	func_0805E410
	ldr	r0, [pc, #0x1b4]
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r1, [pc, #0x1b4]
	bl	func_0805E410
	ldr	r1, [pc, #0x1b0]
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	ldr	r0, [sp, #0x48]
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r0, sl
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
	ldr	r1, [sp, #0x20]
	strb	r5, [r1]
	ldr	r1, [pc, #0x184]
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	ldr	r0, [sp, #0x28]
	adds	r1, r6, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r0, sb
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
	ldr	r1, [sp, #0x34]
	strb	r5, [r1]
	ldr	r1, [pc, #0x158]
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	ldr	r0, [sp, #0x38]
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [sp, #0x3c]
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
	ldr	r1, [sp, #0x40]
	strb	r5, [r1]
	ldr	r1, [pc, #0x12c]
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	ldr	r0, [sp, #0x44]
	mov	r1, r8
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [sp, #0x4c]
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
	ldr	r1, [sp, #0x54]
	strb	r5, [r1]
	ldr	r0, [pc, #0x100]
	adds	r6, r7, r0
	movs	r0, #0xc
	strh	r0, [r6]
	movs	r0, #0x28
	ldr	r1, [sp, #0x1c]
	str	r0, [r1]
	ldr	r0, [sp, #0x24]
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	ldr	r0, [sp, #0x2c]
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
	movs	r0, #1
	ldr	r1, [sp, #0x30]
	strb	r0, [r1]
	str	r4, [r6, #0x3c]
	ldr	r1, [pc, #0xcc]
	adds	r0, r7, r1
	adds	r1, r7, #0
	bl	func_080C9F60
	movs	r1, #0xd4
	lsls	r1, r1, #3
	adds	r0, r7, r1
	strb	r5, [r0]
	adds	r1, #1
	adds	r0, r7, r1
	strb	r5, [r0]
	adds	r1, #1
	adds	r0, r7, r1
	strb	r5, [r0]
	adds	r1, #1
	adds	r0, r7, r1
	strb	r5, [r0]
	movs	r0, #0
	mov	r8, r0
	movs	r1, #0xea
	lsls	r1, r1, #2
	adds	r6, r7, r1
.L080C7CE0:
	mov	r0, r8
	lsls	r5, r0, #3
	adds	r4, r5, r7
	movs	r1, #0xe9
	lsls	r1, r1, #2
	adds	r4, r4, r1
	ldr	r1, [r6]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r6]
	adds	r5, r5, r7
	movs	r0, #0xfb
	lsls	r0, r0, #2
	adds	r5, r5, r0
	ldr	r1, [r6, #0x48]
	adds	r0, r5, #0
	bl	func_080073E8
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r6, #0x48]
	adds	r6, #8
	movs	r1, #1
	add	r8, r1
	mov	r0, r8
	cmp	r0, #8
	ble	.L080C7CE0
	adds	r0, r7, #0
	add	sp, #0x58
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E79A0
	.word	0x0000057C
	.word	0x000005B4
	.word	0x000005EC
	.word	0x00000624
	.word	0x0000064C
	.word	0x0000067C
	.word	0x00000434
	.word	0x000004D4
	.word	0x082AD1F0
	.word	0x00000504
	.word	0x084AE370
	.word	0x00000534
	.word	0x084D9690
	.word	0x00000564
	.word	0x0000059C
	.word	0x000005D4
	.word	0x0000060C
	.word	0x00000644
	.word	0x00000684
	.size func_080C797C, .-func_080C797C

@ ------------------------------------------------------------
@ func_080C7D84  @ ROM 0x0C7D84  (476 bytes, 207 ins)  [Stan: func_080C8360 @ 080C8360]
@   refs: 0x080E4E68, 0x080E79A0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7D84
	.type func_080C7D84, %function
func_080C7D84:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r5, r0, #0
	mov	sb, r1
	ldr	r0, [pc, #0x1cc]
	str	r0, [r5, #4]
	ldr	r0, [pc, #0x1cc]
	adds	r4, r5, r0
	ldrh	r1, [r4]
	movs	r0, #0
	bl	func_08000540
	ldr	r1, [pc, #0x1c4]
	adds	r0, r5, r1
	ldr	r1, [pc, #0x1c4]
	str	r1, [r0]
	ldr	r2, [pc, #0x1c4]
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	movs	r1, #0x87
	lsls	r1, r1, #3
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080E4C10
	movs	r2, #0xfb
	lsls	r2, r2, #2
	adds	r0, r5, r2
	cmp	r0, #0
	beq	.L080C7DE6
	cmp	r0, r4
	beq	.L080C7DE6
	adds	r6, r0, #0
.L080C7DD0:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	cmp	r6, r4
	bne	.L080C7DD0
.L080C7DE6:
	movs	r1, #0xe9
	lsls	r1, r1, #2
	adds	r0, r5, r1
	adds	r7, r5, #0
	adds	r7, #0x20
	movs	r2, #0x24
	adds	r2, r2, r5
	mov	r8, r2
	cmp	r0, #0
	beq	.L080C7E1E
	adds	r1, #0x48
	adds	r4, r5, r1
	cmp	r0, r4
	beq	.L080C7E1E
	movs	r2, #0xe9
	lsls	r2, r2, #2
	adds	r6, r5, r2
.L080C7E08:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r6, r4
	bne	.L080C7E08
.L080C7E1E:
	movs	r0, #0xe7
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r1, #0xe5
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xe3
	lsls	r2, r2, #2
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xe1
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r1, #0xdf
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xdd
	lsls	r2, r2, #2
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r1, #0xd9
	lsls	r1, r1, #2
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xd7
	lsls	r2, r2, #2
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r0, #0xd5
	lsls	r0, r0, #2
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_08050A98
	ldr	r0, [r5, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r1, r7, r0
	mov	r0, r8
	cmp	r0, r1
	beq	.L080C7F1A
.L080C7F14:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080C7F14
.L080C7F1A:
	ldr	r0, [r5, #0x1c]
	cmp	r0, #0
	beq	.L080C7F4C
	adds	r4, r0, #0
	adds	r0, #0x28
	movs	r1, #2
	bl	func_08075A48
	adds	r0, r4, #0
	adds	r0, #0x18
	ldr	r2, [r0, #4]
	ldr	r1, [r4, #0x18]
	cmp	r1, r2
	beq	.L080C7F3C
.L080C7F36:
	adds	r1, #0x40
	cmp	r1, r2
	bne	.L080C7F36
.L080C7F3C:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080C7F46
	bl	func_080CFAE4
.L080C7F46:
	adds	r0, r4, #0
	bl	func_08000608
.L080C7F4C:
	adds	r0, r5, #0
	mov	r1, sb
	bl	func_080086C4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E79A0
	.word	0x00000434
	.word	0x00000534
	.word	0x080E4E68
	.word	0x00000504
	.size func_080C7D84, .-func_080C7D84

@ ------------------------------------------------------------
@ func_080C7F74  @ ROM 0x0C7F74  (58 bytes, 26 ins)  [Stan: func_080C8550 @ 080C8550]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7F74
	.type func_080C7F74, %function
func_080C7F74:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r4, [pc, #0x34]
	ldr	r1, [pc, #0x34]
	adds	r0, r4, #0
	movs	r2, #0x28
	bl	func_08008EC0
	ldr	r1, [pc, #0x30]
	adds	r0, r4, #0
	movs	r2, #0x28
	bl	func_08008EC0
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x24]
	movs	r2, #0x20
	str	r2, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03FF03FF
	.word	0x0600FF8A
	.word	0x0600FFCA
	.word	0x00001AA8
	.word	0x0600FFB2
	.size func_080C7F74, .-func_080C7F74

@ ------------------------------------------------------------
@ func_080C7FC4  @ ROM 0x0C7FC4  (2662 bytes, 1186 ins)  [Stan: func_080C85A0 @ 080C85A0]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x081189DE, 0x081189F4, 0x084D8F38, 0x084D8FB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C7FC4
	.type func_080C7FC4, %function
func_080C7FC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x180
	mov	sl, r0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0xe2
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #8]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r4, [pc, #0x1ec]
	adds	r1, r4, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r5, [pc, #0x1e0]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r7, #0xfa
	lsls	r7, r7, #5
	adds	r1, r7, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x1c4]
	mov	sb, r0
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r6, [pc, #0x1b8]
	adds	r0, r4, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x1b0]
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	mov	r8, r1
	movs	r2, #0x80
	lsls	r2, r2, #8
	movs	r0, #0
	bl	func_08008EC0
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	ldr	r0, [pc, #0x184]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x184]
	ldr	r2, [r1]
	mov	r1, r8
	bl	func_08008E6C
	ldr	r0, [pc, #0x180]
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	movs	r0, #3
	str	r0, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x1e
	bl	func_080510AC
	ldr	r0, [pc, #0x164]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0x15c]
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_08008EC0
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r4, [pc, #0x14c]
	adds	r1, r4, #0
	strh	r1, [r2]
	strh	r1, [r0, #0x1e]
	movs	r5, #0
	mov	sb, r5
	movs	r7, #0x82
	lsls	r7, r7, #1
	add	r7, sp, r7
	mov	r8, r7
	mov	r0, sp
	adds	r0, #0x14
	str	r0, [sp, #0x140]
	movs	r1, #0x84
	lsls	r1, r1, #1
	add	r1, sp, r1
	str	r1, [sp, #0x168]
	movs	r2, #0x86
	lsls	r2, r2, #1
	add	r2, sp, r2
	str	r2, [sp, #0x16c]
	mov	r3, sp
	adds	r3, #0x94
	str	r3, [sp, #0x148]
	mov	r4, sp
	adds	r4, #0xa4
	str	r4, [sp, #0x14c]
	mov	r5, sp
	adds	r5, #0xb4
	str	r5, [sp, #0x150]
	mov	r7, sp
	adds	r7, #0xc4
	str	r7, [sp, #0x158]
	adds	r0, #0xc0
	str	r0, [sp, #0x15c]
	mov	r1, sp
	adds	r1, #0xe4
	str	r1, [sp, #0x160]
	mov	r2, sp
	adds	r2, #0xf4
	str	r2, [sp, #0x164]
	ldr	r5, [pc, #0x100]
	movs	r7, #2
	mov	r6, r8
	ldr	r4, [pc, #0xfc]
.L080C810A:
	ldrh	r1, [r4]
	strh	r7, [r6]
	mov	r3, r8
	strh	r7, [r3, #2]
	ldr	r0, [r6]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	add	r1, sp, #0x14
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	ldr	r0, [sp, #0x140]
	adds	r1, r5, #0
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r5, #0x80
	adds	r4, #2
	movs	r3, #1
	add	sb, r3
	mov	r0, sb
	cmp	r0, #9
	ble	.L080C810A
	movs	r0, #0xd2
	lsls	r0, r0, #2
	add	r0, sl
	bl	func_08050AE8
	movs	r4, #2
	movs	r6, #0
	add	r0, sp, #0x108
	strh	r4, [r0]
	ldr	r1, [sp, #0x168]
	strh	r4, [r1, #2]
	ldr	r0, [r0]
	ldr	r5, [pc, #0xb0]
	add	r5, sl
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r1, [pc, #0xa8]
	movs	r2, #1
	mov	r8, r2
	add	r0, sp, #0x10c
	strh	r4, [r0]
	ldr	r3, [sp, #0x16c]
	strh	r4, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r5, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	add	r0, sp, #0x94
	adds	r1, r5, #0
	ldr	r2, [pc, #0x80]
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r4, [sp, #0x148]
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C8220
	cmp	r1, #0
	beq	.L080C81B4
	adds	r0, r1, #0
	adds	r1, r4, #0
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C81B4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r3, sl
	adds	r3, #0x1c
	str	r3, [sp, #0x144]
	movs	r4, #0xca
	lsls	r4, r4, #3
	add	r4, sl
	str	r4, [sp, #0x174]
	ldr	r5, [pc, #0x4c]
	add	r5, sl
	str	r5, [sp, #0x154]
	ldr	r7, [pc, #0x4c]
	add	r7, sl
	str	r7, [sp, #0x170]
	b	.L080C8312
	.word	0x1D420000
	.word	0x3E410000
	.word	0xE8000000
	.word	0xF0000600
	.word	0xF8000600
	.word	0x97CC0600
	.word	0x97D0080F
	.word	0x0003080F
	.word	0x97D40003
	.word	0x03FF080F
	.word	0x01EB03FF
	.word	0x14000000
	.word	0x89DE0600
	.word	0x04540811
	.word	0x89F40000
	.word	0x04000811
	.word	0x056C0600
	.word	0x05DC0000
	.byte	0x00
	.byte	0x00
.L080C8220:
	str	r1, [sp, #0x178]
	add	r1, sp, #0x114
	mov	r0, r8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0x178]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x110
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x110
	cmp	r4, r0
	bhs	.L080C8240
	adds	r1, r2, #0
.L080C8240:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C825E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C8262
	mov	r0, r8
	bl	func_080D3378
	b	.L080C8262
.L080C825E:
	movs	r0, #0
	mov	r8, r0
.L080C8262:
	adds	r5, r0, #0
	str	r5, [sp, #0x17c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, sl
	adds	r4, #0x1c
	str	r4, [sp, #0x144]
	movs	r5, #0xca
	lsls	r5, r5, #3
	add	r5, sl
	str	r5, [sp, #0x174]
	ldr	r7, [pc, #0x48]
	add	r7, sl
	str	r7, [sp, #0x154]
	ldr	r0, [pc, #0x48]
	add	r0, sl
	str	r0, [sp, #0x170]
	ldr	r1, [sp, #0x178]
	cmp	r2, r1
	beq	.L080C82A4
.L080C828A:
	cmp	r3, #0
	beq	.L080C829A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C829A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x178]
	cmp	r2, r0
	bne	.L080C828A
.L080C82A4:
	adds	r5, r3, #0
	add	r0, sp, #0x114
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C82CC
	cmp	r5, #0
	beq	.L080C82BE
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C82BE:
	adds	r5, #0x10
	b	.L080C82EE
	.word	0x056C0000
	.word	0x05DC0000
	.byte	0x00
	.byte	0x00
.L080C82CC:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C82EC
.L080C82D4:
	cmp	r2, #0
	beq	.L080C82E4
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C82E4:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C82D4
.L080C82EC:
	adds	r5, r2, #0
.L080C82EE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C82FE
.L080C82F8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C82F8
.L080C82FE:
	cmp	r0, #0
	beq	.L080C8306
	bl	func_080CFAE4
.L080C8306:
	ldr	r0, [sp, #0x17c]
	add	r0, r8
	ldr	r7, [sp, #0x17c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C8312:
	ldr	r0, [pc, #0x64]
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	mov	r0, sl
	bl	func_080C7F74
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r0, #0xd5
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	adds	r6, r4, #0
	ldr	r1, [pc, #0x38]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x38]
	adds	r2, r2, r0
	add	r0, sp, #0x94
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [sp, #0x148]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C8384
	cmp	r1, #0
	beq	.L080C836E
	adds	r0, r1, #0
	ldr	r1, [sp, #0x148]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C836E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C8452
	.word	0xFFB40000
	.word	0x8F380600
	.word	0x0000084D
	.byte	0x01
	.byte	0x06
.L080C8384:
	str	r1, [sp, #0x178]
	movs	r0, #1
	add	r1, sp, #0x11c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x178]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x118
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x118
	cmp	r4, r0
	bhs	.L080C83A4
	adds	r1, r2, #0
.L080C83A4:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C83C2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C83C6
	mov	r0, r8
	bl	func_080D3378
	b	.L080C83C6
.L080C83C2:
	movs	r0, #0
	mov	r8, r0
.L080C83C6:
	adds	r5, r0, #0
	str	r5, [sp, #0x17c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x178]
	cmp	r2, r7
	beq	.L080C83EE
.L080C83D4:
	cmp	r3, #0
	beq	.L080C83E4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C83E4:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x178]
	cmp	r2, r0
	bne	.L080C83D4
.L080C83EE:
	adds	r5, r3, #0
	add	r0, sp, #0x11c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C840C
	cmp	r5, #0
	beq	.L080C8408
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8408:
	adds	r5, #0x10
	b	.L080C842E
.L080C840C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C842C
.L080C8414:
	cmp	r2, #0
	beq	.L080C8424
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8424:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C8414
.L080C842C:
	adds	r5, r2, #0
.L080C842E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C843E
.L080C8438:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C8438
.L080C843E:
	cmp	r0, #0
	beq	.L080C8446
	bl	func_080CFAE4
.L080C8446:
	ldr	r0, [sp, #0x17c]
	add	r0, r8
	ldr	r7, [sp, #0x17c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C8452:
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	movs	r0, #0xd7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	adds	r6, r4, #0
	ldr	r1, [pc, #0x34]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x34]
	adds	r2, r2, r0
	add	r0, sp, #0x94
	movs	r3, #0x20
	bl	func_08008F14
	ldr	r1, [sp, #0x148]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C84A8
	cmp	r1, #0
	beq	.L080C8496
	adds	r0, r1, #0
	ldr	r1, [sp, #0x148]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8496:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C8576
	.word	0x8FB80000
	.word	0x0200084D
	.byte	0x00
	.byte	0x05
.L080C84A8:
	str	r1, [sp, #0x178]
	movs	r0, #1
	add	r1, sp, #0x124
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x178]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x120
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x120
	cmp	r4, r0
	bhs	.L080C84C8
	adds	r1, r2, #0
.L080C84C8:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C84E6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C84EA
	mov	r0, r8
	bl	func_080D3378
	b	.L080C84EA
.L080C84E6:
	movs	r0, #0
	mov	r8, r0
.L080C84EA:
	adds	r5, r0, #0
	str	r5, [sp, #0x17c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x178]
	cmp	r2, r7
	beq	.L080C8512
.L080C84F8:
	cmp	r3, #0
	beq	.L080C8508
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8508:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x178]
	cmp	r2, r0
	bne	.L080C84F8
.L080C8512:
	adds	r5, r3, #0
	add	r0, sp, #0x124
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C8530
	cmp	r5, #0
	beq	.L080C852C
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C852C:
	adds	r5, #0x10
	b	.L080C8552
.L080C8530:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C8550
.L080C8538:
	cmp	r2, #0
	beq	.L080C8548
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8548:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C8538
.L080C8550:
	adds	r5, r2, #0
.L080C8552:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C8562
.L080C855C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C855C
.L080C8562:
	cmp	r0, #0
	beq	.L080C856A
	bl	func_080CFAE4
.L080C856A:
	ldr	r0, [sp, #0x17c]
	add	r0, r8
	ldr	r7, [sp, #0x17c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C8576:
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_08008954
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r3, r0, #0
	ldr	r0, [pc, #0x110]
	str	r0, [sp]
	adds	r0, r5, #0
	movs	r1, #0x64
	adds	r2, r4, #0
	bl	func_0807575C
	ldr	r6, [sp, #0x144]
	adds	r5, r0, #0
	mov	r0, sl
	ldr	r4, [r0, #0x1c]
	cmp	r5, r4
	beq	.L080C85D8
	cmp	r4, #0
	beq	.L080C85D8
	adds	r0, r4, #0
	adds	r0, #0x28
	movs	r1, #2
	bl	func_08075A48
	adds	r0, r4, #0
	adds	r0, #0x18
	ldr	r2, [r0, #4]
	ldr	r1, [r4, #0x18]
	cmp	r1, r2
	beq	.L080C85C8
.L080C85C2:
	adds	r1, #0x40
	cmp	r1, r2
	bne	.L080C85C2
.L080C85C8:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080C85D2
	bl	func_080CFAE4
.L080C85D2:
	adds	r0, r4, #0
	bl	func_08000608
.L080C85D8:
	str	r5, [r6]
	mov	r0, sl
	bl	func_08008920
	ldrh	r1, [r0, #4]
	movs	r2, #0x20
	orrs	r1, r2
	strh	r1, [r0, #4]
	mov	r0, sl
	bl	func_08008920
	ldrh	r1, [r0, #4]
	movs	r3, #0xb8
	lsls	r3, r3, #5
	adds	r2, r3, #0
	orrs	r1, r2
	strh	r1, [r0, #4]
	movs	r0, #4
	bl	func_0800050C
	movs	r0, #0
	movs	r1, #4
	bl	func_08000540
	ldr	r1, [pc, #0x98]
	add	r1, sl
	strh	r0, [r1]
	ldr	r0, [pc, #0x98]
	add	r0, sl
	movs	r2, #0xe8
	strh	r2, [r0]
	ldr	r1, [pc, #0x94]
	add	r1, sl
	movs	r0, #0x18
	strh	r0, [r1]
	ldr	r0, [pc, #0x90]
	add	r0, sl
	strh	r2, [r0]
	ldr	r1, [pc, #0x8c]
	add	r1, sl
	movs	r0, #0x60
	strh	r0, [r1]
	ldr	r0, [pc, #0x88]
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x174]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x14c]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x150]
	ldr	r5, [r7]
	movs	r0, #0xdb
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r7]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C866C
	ldrh	r3, [r7, #4]
.L080C866C:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x48]
	adds	r2, r2, r0
	add	r0, sp, #0x94
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x148]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C86C0
	cmp	r1, #0
	beq	.L080C8698
	adds	r0, r1, #0
	ldr	r1, [sp, #0x148]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8698:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C878E
	.word	0x0600E800
	.word	0x00000434
	.word	0x00000564
	.word	0x00000566
	.word	0x0000059C
	.word	0x0000059E
	.word	0x0000064C
	.word	0x05000200
.L080C86C0:
	str	r1, [sp, #0x178]
	movs	r0, #1
	add	r1, sp, #0x12c
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x178]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x128
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x128
	cmp	r4, r0
	bhs	.L080C86E0
	adds	r1, r2, #0
.L080C86E0:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C86FE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C8702
	mov	r0, r8
	bl	func_080D3378
	b	.L080C8702
.L080C86FE:
	movs	r0, #0
	mov	r8, r0
.L080C8702:
	adds	r5, r0, #0
	str	r5, [sp, #0x17c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x178]
	cmp	r2, r7
	beq	.L080C872A
.L080C8710:
	cmp	r3, #0
	beq	.L080C8720
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8720:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x178]
	cmp	r2, r0
	bne	.L080C8710
.L080C872A:
	adds	r5, r3, #0
	add	r0, sp, #0x12c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C8748
	cmp	r5, #0
	beq	.L080C8744
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8744:
	adds	r5, #0x10
	b	.L080C876A
.L080C8748:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C8768
.L080C8750:
	cmp	r2, #0
	beq	.L080C8760
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8760:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C8750
.L080C8768:
	adds	r5, r2, #0
.L080C876A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C877A
.L080C8774:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C8774
.L080C877A:
	cmp	r0, #0
	beq	.L080C8782
	bl	func_080CFAE4
.L080C8782:
	ldr	r0, [sp, #0x17c]
	add	r0, r8
	ldr	r7, [sp, #0x17c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C878E:
	movs	r0, #0xad
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x154]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x158]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x15c]
	ldr	r5, [r7]
	movs	r0, #0xe1
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r7]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C87D0
	ldrh	r3, [r7, #4]
.L080C87D0:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x2c]
	adds	r2, r2, r0
	add	r0, sp, #0x94
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x148]
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C8808
	cmp	r1, #0
	beq	.L080C87FC
	adds	r0, r1, #0
	ldr	r1, [sp, #0x148]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C87FC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C88D6
	.word	0x05000200
.L080C8808:
	str	r1, [sp, #0x178]
	movs	r0, #1
	add	r1, sp, #0x134
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0x178]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x130
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x130
	cmp	r4, r0
	bhs	.L080C8828
	adds	r1, r2, #0
.L080C8828:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C8846
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C884A
	mov	r0, r8
	bl	func_080D3378
	b	.L080C884A
.L080C8846:
	movs	r0, #0
	mov	r8, r0
.L080C884A:
	adds	r5, r0, #0
	str	r5, [sp, #0x17c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0x178]
	cmp	r2, r7
	beq	.L080C8872
.L080C8858:
	cmp	r3, #0
	beq	.L080C8868
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8868:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x178]
	cmp	r2, r0
	bne	.L080C8858
.L080C8872:
	adds	r5, r3, #0
	add	r0, sp, #0x134
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C8890
	cmp	r5, #0
	beq	.L080C888C
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C888C:
	adds	r5, #0x10
	b	.L080C88B2
.L080C8890:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C88B0
.L080C8898:
	cmp	r2, #0
	beq	.L080C88A8
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C88A8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C8898
.L080C88B0:
	adds	r5, r2, #0
.L080C88B2:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C88C2
.L080C88BC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C88BC
.L080C88C2:
	cmp	r0, #0
	beq	.L080C88CA
	bl	func_080CFAE4
.L080C88CA:
	ldr	r0, [sp, #0x17c]
	add	r0, r8
	ldr	r7, [sp, #0x17c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C88D6:
	movs	r0, #0xbb
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x170]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x160]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x164]
	ldr	r5, [r7]
	movs	r0, #0xe7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [r7]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C8918
	ldrh	r3, [r7, #4]
.L080C8918:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x2c]
	adds	r2, r2, r0
	add	r0, sp, #0x94
	adds	r1, r5, #0
	bl	func_08008F14
	ldr	r1, [sp, #0x148]
	mov	r8, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C8950
	cmp	r1, #0
	beq	.L080C8944
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C8944:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C8A1A
	.word	0x05000200
.L080C8950:
	mov	sl, r1
	movs	r0, #1
	add	r1, sp, #0x13c
	str	r0, [r1]
	ldr	r0, [r6]
	mov	r5, sl
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x138
	str	r4, [r0]
	adds	r2, r1, #0
	ldr	r0, [r1]
	add	r1, sp, #0x138
	cmp	r4, r0
	bhs	.L080C8970
	adds	r1, r2, #0
.L080C8970:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C898E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C8992
	mov	r0, sb
	bl	func_080D3378
	b	.L080C8992
.L080C898E:
	movs	r0, #0
	mov	sb, r0
.L080C8992:
	adds	r5, r0, #0
	str	r5, [sp, #0x17c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080C89B6
.L080C899E:
	cmp	r3, #0
	beq	.L080C89AE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C89AE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080C899E
.L080C89B6:
	adds	r5, r3, #0
	add	r0, sp, #0x13c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080C89D4
	cmp	r5, #0
	beq	.L080C89D0
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C89D0:
	adds	r5, #0x10
	b	.L080C89F6
.L080C89D4:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C89F4
.L080C89DC:
	cmp	r2, #0
	beq	.L080C89EC
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C89EC:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C89DC
.L080C89F4:
	adds	r5, r2, #0
.L080C89F6:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C8A06
.L080C8A00:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C8A00
.L080C8A06:
	cmp	r0, #0
	beq	.L080C8A0E
	bl	func_080CFAE4
.L080C8A0E:
	ldr	r0, [sp, #0x17c]
	add	r0, sb
	ldr	r1, [sp, #0x17c]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C8A1A:
	add	sp, #0x180
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080C7FC4, .-func_080C7FC4

@ ------------------------------------------------------------
@ func_080C8A2C  @ ROM 0x0C8A2C  (1690 bytes, 761 ins)  [Stan: func_080C9020 @ 080C9020]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C8A2C
	.type func_080C8A2C, %function
func_080C8A2C:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	movs	r7, #0x28
	cmp	r1, #1
	beq	.L080C8A4C
	cmp	r1, #1
	blo	.L080C8A4C
	cmp	r1, #2
	beq	.L080C8A46
	cmp	r1, #3
	beq	.L080C8A4A
	movs	r7, #0x58
	b	.L080C8A4C
.L080C8A46:
	movs	r7, #0x38
	b	.L080C8A4C
.L080C8A4A:
	movs	r7, #0x48
.L080C8A4C:
	ldr	r0, [pc, #0x7c]
	adds	r1, r4, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L080C8A62
	movs	r2, #0xd4
	lsls	r2, r2, #3
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C8A78
.L080C8A62:
	adds	r0, r4, #0
	bl	func_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C8A7A
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r1, r4, r0
	movs	r0, #1
.L080C8A78:
	strb	r0, [r1]
.L080C8A7A:
	ldr	r2, [pc, #0x54]
	adds	r1, r4, r2
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L080C8A8E
	subs	r2, #1
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080C8AA2
.L080C8A8E:
	adds	r0, r4, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C8AA4
	ldr	r0, [pc, #0x34]
	adds	r1, r4, r0
	movs	r0, #1
.L080C8AA2:
	strb	r0, [r1]
.L080C8AA4:
	adds	r0, r4, #0
	bl	func_080088CC
	lsls	r0, r0, #0x10
	lsrs	r5, r0, #0x10
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080C8AE6
	cmp	r0, #0
	ble	.L080C8AD8
	ldrh	r0, [r4, #0xc]
	adds	r0, #4
	strh	r0, [r4, #0xc]
	ldr	r0, [r1]
	subs	r0, #1
	b	.L080C8AE2
	.word	0x06A10000
	.word	0x06A30000
	.word	0x06A20000
	.byte	0x00
	.byte	0x00
.L080C8AD8:
	ldrh	r0, [r4, #0xc]
	subs	r0, #4
	strh	r0, [r4, #0xc]
	ldr	r0, [r1]
	adds	r0, #1
.L080C8AE2:
	str	r0, [r1]
	b	.L080C8C6E
.L080C8AE6:
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_080088DC
	movs	r1, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C8B00
	ldr	r0, [pc, #0x28]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C8B00
	movs	r6, #1
.L080C8B00:
	cmp	r6, #0
	beq	.L080C8BA4
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r5, r4, r0
	ldrb	r3, [r5]
	cmp	r3, #0
	beq	.L080C8B28
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	strb	r2, [r5]
	b	.L080C90C0
	.word	0x03BF0000
	.word	0x06A10000
	.byte	0x00
	.byte	0x00
.L080C8B28:
	ldr	r2, [pc, #0x18]
	adds	r0, r4, r2
	strb	r3, [r0]
	ldr	r0, [pc, #0x18]
	adds	r5, r4, r0
	ldrb	r2, [r5]
	cmp	r2, #0
	beq	.L080C8B50
	ldr	r2, [pc, #0x10]
	adds	r1, r4, r2
	movs	r0, #1
	strb	r0, [r1]
	strb	r3, [r5]
	b	.L080C90C0
	.word	0x000006A1
	.word	0x000006A2
	.word	0x000006A3
.L080C8B50:
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	strb	r2, [r0]
	movs	r0, #0xc9
	lsls	r0, r0, #3
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #0x28
	ble	.L080C8B8A
	cmp	r0, #0x38
	beq	.L080C8B78
	cmp	r0, #0x38
	ble	.L080C8B84
	cmp	r0, #0x48
	beq	.L080C8B7C
	cmp	r0, #0x58
	beq	.L080C8B80
	b	.L080C8B84
	.word	0x000006A3
.L080C8B78:
	movs	r0, #0x28
	b	.L080C8B82
.L080C8B7C:
	movs	r0, #0x38
	b	.L080C8B82
.L080C8B80:
	movs	r0, #0x48
.L080C8B82:
	str	r0, [r1]
.L080C8B84:
	ldr	r0, [r4, #0x10]
	subs	r0, #1
	b	.L080C8C36
.L080C8B8A:
	movs	r1, #0xc
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	ble	.L080C8C50
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	movs	r0, #4
	rsbs	r0, r0, #0
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	subs	r0, #1
	b	.L080C8C62
.L080C8BA4:
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_080088DC
	movs	r1, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C8BBE
	ldr	r0, [pc, #0x58]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C8BBE
	movs	r6, #1
.L080C8BBE:
	cmp	r6, #0
	beq	.L080C8C7A
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r3, r4, r0
	ldrb	r2, [r3]
	cmp	r2, #0
	beq	.L080C8BD0
	b	.L080C8FF0
.L080C8BD0:
	ldr	r1, [pc, #0x40]
	adds	r0, r4, r1
	strb	r2, [r0]
	ldr	r0, [pc, #0x40]
	adds	r3, r4, r0
	ldrb	r1, [r3]
	cmp	r1, #0
	beq	.L080C8BE2
	b	.L080C9018
.L080C8BE2:
	ldr	r2, [pc, #0x38]
	adds	r0, r4, r2
	strb	r1, [r0]
	ldr	r0, [r4, #0x1c]
	movs	r1, #0xe
	ldrsh	r0, [r0, r1]
	subs	r0, #0xa0
	lsls	r0, r0, #0x10
	lsrs	r2, r0, #0x10
	movs	r0, #0xc9
	lsls	r0, r0, #3
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, r7
	bge	.L080C8C44
	cmp	r0, #0x38
	beq	.L080C8C2A
	cmp	r0, #0x38
	bgt	.L080C8C20
	cmp	r0, #0x28
	beq	.L080C8C26
	b	.L080C8C32
	.word	0x037F0000
	.word	0x06A10000
	.word	0x06A20000
	.word	0x06A30000
	.byte	0x00
	.byte	0x00
.L080C8C20:
	cmp	r0, #0x48
	beq	.L080C8C2E
	b	.L080C8C32
.L080C8C26:
	movs	r0, #0x38
	b	.L080C8C30
.L080C8C2A:
	movs	r0, #0x48
	b	.L080C8C30
.L080C8C2E:
	movs	r0, #0x58
.L080C8C30:
	str	r0, [r1]
.L080C8C32:
	ldr	r0, [r4, #0x10]
	adds	r0, #1
.L080C8C36:
	str	r0, [r4, #0x10]
	adds	r0, r4, #0
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B74
	b	.L080C8C6E
.L080C8C44:
	movs	r0, #0xc
	ldrsh	r1, [r4, r0]
	lsls	r0, r2, #0x10
	asrs	r0, r0, #0x10
	cmp	r1, r0
	blt	.L080C8C54
.L080C8C50:
	strh	r2, [r4, #0xc]
	b	.L080C8C6E
.L080C8C54:
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	movs	r0, #4
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	adds	r0, #1
.L080C8C62:
	str	r0, [r4, #0x10]
	adds	r0, r4, #0
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B74
.L080C8C6E:
	ldr	r0, [r4, #0x1c]
	movs	r2, #0xc
	ldrsh	r1, [r4, r2]
	bl	func_080758E4
	b	.L080C90C0
.L080C8C7A:
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_080088DC
	movs	r1, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C8C94
	ldr	r0, [pc, #0x5c]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C8C94
	movs	r6, #1
.L080C8C94:
	cmp	r6, #0
	bne	.L080C8C9A
	b	.L080C8E04
.L080C8C9A:
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r3, r4, r0
	ldrb	r2, [r3]
	cmp	r2, #0
	beq	.L080C8CA8
	b	.L080C8FF0
.L080C8CA8:
	ldr	r1, [pc, #0x40]
	adds	r0, r4, r1
	strb	r2, [r0]
	ldr	r0, [pc, #0x40]
	adds	r3, r4, r0
	ldrb	r1, [r3]
	cmp	r1, #0
	beq	.L080C8CBA
	b	.L080C9018
.L080C8CBA:
	ldr	r2, [pc, #0x38]
	adds	r0, r4, r2
	strb	r1, [r0]
	ldr	r0, [r4, #0x1c]
	movs	r1, #0xe
	ldrsh	r0, [r0, r1]
	subs	r0, #0xa0
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	movs	r0, #0xc9
	lsls	r0, r0, #3
	adds	r2, r4, r0
	ldr	r1, [r2]
	cmp	r1, #0x47
	bgt	.L080C8D9A
	cmp	r1, #0x38
	beq	.L080C8D02
	cmp	r1, #0x38
	bgt	.L080C8CF8
	cmp	r1, #0x28
	beq	.L080C8CFE
	b	.L080C8D0A
	.word	0x03EF0000
	.word	0x06A10000
	.word	0x06A20000
	.word	0x06A30000
	.byte	0x00
	.byte	0x00
.L080C8CF8:
	cmp	r1, #0x48
	beq	.L080C8D06
	b	.L080C8D0A
.L080C8CFE:
	movs	r0, #0x38
	b	.L080C8D08
.L080C8D02:
	movs	r0, #0x48
	b	.L080C8D08
.L080C8D06:
	movs	r0, #0x58
.L080C8D08:
	str	r0, [r2]
.L080C8D0A:
	movs	r1, #0xc9
	lsls	r1, r1, #3
	adds	r2, r4, r1
	ldr	r1, [r2]
	cmp	r1, r7
	ble	.L080C8D3C
	cmp	r1, #0x38
	beq	.L080C8D2A
	cmp	r1, #0x38
	bgt	.L080C8D20
	b	.L080C90C0
.L080C8D20:
	cmp	r1, #0x48
	beq	.L080C8D30
	cmp	r1, #0x58
	beq	.L080C8D36
	b	.L080C90C0
.L080C8D2A:
	movs	r0, #0x28
	str	r0, [r2]
	b	.L080C90C0
.L080C8D30:
	movs	r0, #0x38
	str	r0, [r2]
	b	.L080C90C0
.L080C8D36:
	movs	r0, #0x48
	str	r0, [r2]
	b	.L080C90C0
.L080C8D3C:
	ldr	r0, [r4, #0x10]
	adds	r0, #1
	str	r0, [r4, #0x10]
	cmp	r1, #0x38
	beq	.L080C8D5A
	cmp	r1, #0x38
	bgt	.L080C8D50
	cmp	r1, #0x28
	beq	.L080C8D56
	b	.L080C8D62
.L080C8D50:
	cmp	r1, #0x48
	beq	.L080C8D5E
	b	.L080C8D62
.L080C8D56:
	movs	r0, #0x38
	b	.L080C8D60
.L080C8D5A:
	movs	r0, #0x48
	b	.L080C8D60
.L080C8D5E:
	movs	r0, #0x58
.L080C8D60:
	str	r0, [r2]
.L080C8D62:
	movs	r2, #0xc9
	lsls	r2, r2, #3
	adds	r1, r4, r2
	ldr	r0, [r1]
	cmp	r0, r7
	ble	.L080C8D94
	cmp	r0, #0x38
	beq	.L080C8D82
	cmp	r0, #0x38
	bgt	.L080C8D78
	b	.L080C8EFC
.L080C8D78:
	cmp	r0, #0x48
	beq	.L080C8D88
	cmp	r0, #0x58
	beq	.L080C8D8E
	b	.L080C8EFC
.L080C8D82:
	movs	r0, #0x28
	str	r0, [r1]
	b	.L080C8EFC
.L080C8D88:
	movs	r0, #0x38
	str	r0, [r1]
	b	.L080C8EFC
.L080C8D8E:
	movs	r0, #0x48
	str	r0, [r1]
	b	.L080C8EFC
.L080C8D94:
	ldr	r0, [r4, #0x10]
	adds	r0, #1
	b	.L080C8EFA
.L080C8D9A:
	cmp	r1, #0x48
	bne	.L080C8DCE
	movs	r0, #0x58
	str	r0, [r2]
	cmp	r0, r7
	ble	.L080C8DAA
	str	r1, [r2]
	b	.L080C8EFC
.L080C8DAA:
	movs	r0, #0xc
	ldrsh	r1, [r4, r0]
	lsls	r0, r3, #0x10
	asrs	r0, r0, #0x10
	cmp	r1, r0
	blt	.L080C8DBE
	strh	r3, [r4, #0xc]
	ldr	r0, [r4, #0x10]
	adds	r0, #1
	b	.L080C8EFA
.L080C8DBE:
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	movs	r0, #4
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	adds	r0, #2
	b	.L080C8EFA
.L080C8DCE:
	movs	r0, #0xc
	ldrsh	r1, [r4, r0]
	lsls	r0, r3, #0x10
	asrs	r0, r0, #0x10
	cmp	r1, r0
	bge	.L080C8ED0
	movs	r2, #0xc
	ldrsh	r1, [r4, r2]
	subs	r0, #0x10
	cmp	r1, r0
	blt	.L080C8DF4
	movs	r0, #0xd0
	lsls	r0, r0, #3
	adds	r1, r4, r0
	movs	r0, #4
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	adds	r0, #1
	b	.L080C8EFA
.L080C8DF4:
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	movs	r0, #8
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	adds	r0, #2
	b	.L080C8EFA
.L080C8E04:
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_080088DC
	movs	r1, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C8E1E
	ldr	r0, [pc, #0x34]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C8E1E
	movs	r6, #1
.L080C8E1E:
	cmp	r6, #0
	beq	.L080C8F08
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r3, r4, r0
	ldrb	r2, [r3]
	cmp	r2, #0
	beq	.L080C8E30
	b	.L080C8FF0
.L080C8E30:
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	strb	r2, [r0]
	ldr	r0, [pc, #0x1c]
	adds	r5, r4, r0
	ldrb	r3, [r5]
	cmp	r3, #0
	beq	.L080C8E58
	adds	r0, #1
	adds	r1, r4, r0
	movs	r0, #1
	strb	r0, [r1]
	strb	r2, [r5]
	b	.L080C90C0
	.word	0x000003DF
	.word	0x000006A1
	.word	0x000006A2
.L080C8E58:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	strb	r3, [r0]
	movs	r2, #0xc9
	lsls	r2, r2, #3
	adds	r1, r4, r2
	ldr	r0, [r1]
	cmp	r0, #0x38
	ble	.L080C8EA6
	cmp	r0, #0x48
	beq	.L080C8E78
	cmp	r0, #0x58
	beq	.L080C8E7C
	b	.L080C8E80
	.word	0x000006A3
.L080C8E78:
	movs	r0, #0x38
	b	.L080C8E7E
.L080C8E7C:
	movs	r0, #0x48
.L080C8E7E:
	str	r0, [r1]
.L080C8E80:
	movs	r0, #0xc9
	lsls	r0, r0, #3
	adds	r1, r4, r0
	ldr	r0, [r1]
	cmp	r0, #0x38
	beq	.L080C8E9A
	cmp	r0, #0x38
	ble	.L080C8EF6
	cmp	r0, #0x48
	beq	.L080C8E9E
	cmp	r0, #0x58
	beq	.L080C8EA2
	b	.L080C8EF6
.L080C8E9A:
	movs	r0, #0x28
	b	.L080C8EF4
.L080C8E9E:
	movs	r0, #0x38
	b	.L080C8EF4
.L080C8EA2:
	movs	r0, #0x48
	b	.L080C8EF4
.L080C8EA6:
	cmp	r0, #0x38
	bne	.L080C8EC8
	movs	r0, #0x28
	str	r0, [r1]
	movs	r1, #0xc
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bgt	.L080C8EBC
	ldr	r0, [r4, #0x10]
	subs	r0, #1
	b	.L080C8EFA
.L080C8EBC:
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	movs	r0, #4
	rsbs	r0, r0, #0
	b	.L080C8EF4
.L080C8EC8:
	movs	r1, #0xc
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bgt	.L080C8ED4
.L080C8ED0:
	strh	r3, [r4, #0xc]
	b	.L080C90C0
.L080C8ED4:
	cmp	r0, #0x10
	bgt	.L080C8EEA
	movs	r2, #0xd0
	lsls	r2, r2, #3
	adds	r1, r4, r2
	movs	r0, #4
	rsbs	r0, r0, #0
	str	r0, [r1]
	ldr	r0, [r4, #0x10]
	subs	r0, #1
	b	.L080C8EFA
.L080C8EEA:
	movs	r0, #0xd0
	lsls	r0, r0, #3
	adds	r1, r4, r0
	movs	r0, #8
	rsbs	r0, r0, #0
.L080C8EF4:
	str	r0, [r1]
.L080C8EF6:
	ldr	r0, [r4, #0x10]
	subs	r0, #2
.L080C8EFA:
	str	r0, [r4, #0x10]
.L080C8EFC:
	adds	r0, r4, #0
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B74
	b	.L080C90C0
.L080C8F08:
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	beq	.L080C8F24
	ldr	r0, [pc, #0x20]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C8F24
	movs	r6, #1
.L080C8F24:
	cmp	r6, #0
	beq	.L080C8FC2
	movs	r1, #0xd4
	lsls	r1, r1, #3
	adds	r3, r4, r1
	ldrb	r2, [r3]
	cmp	r2, #0
	beq	.L080C8F44
	ldr	r2, [pc, #8]
	adds	r0, r4, r2
	b	.L080C8FF4
	.word	0x02FF0000
	.word	0x06A10000
	.byte	0x00
	.byte	0x00
.L080C8F44:
	ldr	r1, [pc, #0x2c]
	adds	r0, r4, r1
	strb	r2, [r0]
	ldr	r0, [pc, #0x2c]
	adds	r3, r4, r0
	ldrb	r1, [r3]
	cmp	r1, #0
	bne	.L080C9018
	ldr	r2, [pc, #0x24]
	adds	r0, r4, r2
	strb	r1, [r0]
	ldr	r0, [r4, #0x1c]
	movs	r1, #0xe
	ldrsh	r0, [r0, r1]
	subs	r0, #0xa0
	lsls	r0, r0, #0x10
	movs	r2, #0xc
	ldrsh	r1, [r4, r2]
	lsrs	r2, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r1, r0
	blt	.L080C8F80
	strh	r2, [r4, #0xc]
	b	.L080C90C0
	.word	0x000006A1
	.word	0x000006A2
	.word	0x000006A3
.L080C8F80:
	movs	r1, #0xd0
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #4
	str	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B74
	movs	r2, #0xc9
	lsls	r2, r2, #3
	adds	r1, r4, r2
	ldr	r0, [r1]
	cmp	r0, #0x28
	ble	.L080C8FBA
	cmp	r0, #0x38
	beq	.L080C8FB4
	cmp	r0, #0x38
	bgt	.L080C8FAA
	b	.L080C90C0
.L080C8FAA:
	cmp	r0, #0x48
	beq	.L080C907A
	cmp	r0, #0x58
	beq	.L080C9080
	b	.L080C90C0
.L080C8FB4:
	movs	r0, #0x28
	str	r0, [r1]
	b	.L080C90C0
.L080C8FBA:
	ldr	r0, [r4, #0x10]
	adds	r0, #1
	str	r0, [r4, #0x10]
	b	.L080C90C0
.L080C8FC2:
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	beq	.L080C8FDE
	ldr	r0, [pc, #0x28]
	ands	r0, r5
	cmp	r0, #0
	bne	.L080C8FDE
	movs	r6, #1
.L080C8FDE:
	adds	r3, r6, #0
	cmp	r3, #0
	beq	.L080C9094
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r3, r4, r0
	ldrb	r2, [r3]
	cmp	r2, #0
	beq	.L080C9008
.L080C8FF0:
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
.L080C8FF4:
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	strb	r2, [r3]
	b	.L080C90C0
	.word	0x01FF0000
	.word	0x06A10000
	.byte	0x00
	.byte	0x00
.L080C9008:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	strb	r2, [r0]
	ldr	r0, [pc, #0x18]
	adds	r3, r4, r0
	ldrb	r1, [r3]
	cmp	r1, #0
	beq	.L080C902C
.L080C9018:
	adds	r0, #1
	adds	r1, r4, r0
	movs	r0, #1
	strb	r0, [r1]
	strb	r2, [r3]
	b	.L080C90C0
	.word	0x000006A1
	.word	0x000006A2
.L080C902C:
	ldr	r2, [pc, #0x10]
	adds	r0, r4, r2
	strb	r1, [r0]
	movs	r2, #0xc
	ldrsh	r0, [r4, r2]
	cmp	r0, #0
	bgt	.L080C9044
	strh	r1, [r4, #0xc]
	b	.L080C90C0
	.word	0x06A30000
	.byte	0x00
	.byte	0x00
.L080C9044:
	movs	r1, #0xd0
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #4
	rsbs	r1, r1, #0
	str	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B74
	movs	r2, #0xc9
	lsls	r2, r2, #3
	adds	r1, r4, r2
	ldr	r0, [r1]
	cmp	r0, #0x57
	bgt	.L080C908C
	cmp	r0, #0x38
	beq	.L080C9080
	cmp	r0, #0x38
	bgt	.L080C9074
	cmp	r0, #0x28
	beq	.L080C907A
	b	.L080C90C0
.L080C9074:
	cmp	r0, #0x48
	beq	.L080C9086
	b	.L080C90C0
.L080C907A:
	movs	r0, #0x38
	str	r0, [r1]
	b	.L080C90C0
.L080C9080:
	movs	r0, #0x48
	str	r0, [r1]
	b	.L080C90C0
.L080C9086:
	movs	r0, #0x58
	str	r0, [r1]
	b	.L080C90C0
.L080C908C:
	ldr	r0, [r4, #0x10]
	subs	r0, #1
	str	r0, [r4, #0x10]
	b	.L080C90C0
.L080C9094:
	movs	r0, #0xd4
	lsls	r0, r0, #3
	adds	r2, r4, r0
	ldrb	r5, [r2]
	cmp	r5, #0
	beq	.L080C90AC
	adds	r0, #1
	adds	r1, r4, r0
	movs	r0, #1
	strb	r0, [r1]
	strb	r3, [r2]
	b	.L080C90C0
.L080C90AC:
	ldr	r1, [pc, #0x18]
	adds	r2, r4, r1
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L080C90C0
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	movs	r0, #1
	strb	r0, [r1]
	strb	r5, [r2]
.L080C90C0:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000006A2
	.word	0x000006A3
	.size func_080C8A2C, .-func_080C8A2C

@ ------------------------------------------------------------
@ func_080C90D0  @ ROM 0x0C90D0  (3604 bytes, 1650 ins)  [Stan: func_080C96C4 @ 080C96C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C90D0
	.type func_080C90D0, %function
func_080C90D0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xd8
	mov	sl, r0
	movs	r0, #1
	str	r0, [sp, #0xa4]
	mov	r0, sl
	bl	func_08008928
	adds	r5, r0, #0
	movs	r0, #0xd5
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r4, r0, #0
	movs	r0, #0xd7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	ldr	r1, [sp, #0xa4]
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	add	r6, sp, #0x5c
	adds	r0, r6, #0
	movs	r1, #0x10
	movs	r2, #4
	adds	r3, r4, #0
	bl	func_0804E8BC
	ldrb	r2, [r5]
	cmp	r2, #0x7f
	bhi	.L080C9136
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r5, r0
	ldr	r1, [sp, #0x5c]
	str	r1, [r0]
	ldrh	r1, [r6, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r5]
.L080C9136:
	movs	r2, #0xd2
	lsls	r2, r2, #2
	add	r2, sl
	mov	r8, r2
	mov	r0, r8
	bl	func_08050AC0
	movs	r1, #0xd3
	lsls	r1, r1, #2
	add	r1, sl
	str	r0, [r1]
	mov	r0, sl
	bl	func_080088E4
	mov	sb, r0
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
	mov	r1, sl
	adds	r1, #0x18
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, r8
	mov	r1, sb
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	movs	r1, #0xd4
	lsls	r1, r1, #2
	add	r1, sl
	str	r0, [r1]
	movs	r3, #0
	str	r3, [sp, #0xa4]
	cmp	r0, #3
	bne	.L080C91A6
	ldr	r0, [pc, #0xe8]
	add	r0, sl
	ldrb	r0, [r0, #8]
	cmp	r0, #0
	bne	.L080C91A6
	movs	r4, #1
	str	r4, [sp, #0xa4]
.L080C91A6:
	mov	r5, sl
	ldr	r3, [r5, #0x20]
	mov	r6, sp
	adds	r6, #0x20
	str	r6, [sp, #0xb8]
	cmp	r3, #0
	bne	.L080C91B6
	b	.L080C94D6
.L080C91B6:
	movs	r7, #0
	mov	r8, r7
	adds	r5, #0x20
	str	r5, [sp, #0xbc]
	mov	r0, sl
	movs	r1, #0xc
	ldrsh	r4, [r0, r1]
	adds	r2, r3, #0
	mov	r1, sl
	adds	r1, #0x24
.L080C91CA:
	movs	r5, #0
	ldrsh	r0, [r1, r5]
	adds	r0, #8
	cmp	r0, r4
	bge	.L080C91DE
	adds	r1, #0x10
	movs	r6, #1
	add	r8, r6
	cmp	r8, r2
	blo	.L080C91CA
.L080C91DE:
	movs	r7, #0
	str	r7, [sp, #0xa8]
	cmp	r8, r3
	blo	.L080C91E8
	b	.L080C94D6
.L080C91E8:
	mov	r0, r8
	lsls	r1, r0, #4
	adds	r0, r1, #4
	ldr	r2, [sp, #0xbc]
	adds	r5, r2, r0
	movs	r4, #0
	ldrsh	r2, [r5, r4]
	mov	r6, sl
	movs	r7, #0xc
	ldrsh	r0, [r6, r7]
	adds	r0, #0x68
	str	r1, [sp, #0xcc]
	mov	r1, r8
	adds	r1, #1
	str	r1, [sp, #0xc4]
	cmp	r2, r0
	ble	.L080C920C
	b	.L080C94CC
.L080C920C:
	ldr	r2, [sp, #0xa8]
	lsls	r4, r2, #3
	adds	r0, r4, r6
	movs	r3, #0xe9
	lsls	r3, r3, #2
	adds	r0, r0, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	str	r0, [sp, #0xac]
	add	r4, sl
	movs	r6, #0xfb
	lsls	r6, r6, #2
	adds	r4, r4, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	str	r0, [sp, #0xb0]
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [r5, #8]
	ldr	r7, [sp, #0xac]
	lsls	r2, r7, #5
	ldr	r0, [pc, #0x44]
	adds	r2, r2, r0
	add	r0, sp, #0x10
	movs	r3, #0x80
	bl	func_08008F14
	mov	r1, sp
	adds	r1, #0x10
	str	r1, [sp, #0xb4]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C928C
	cmp	r1, #0
	beq	.L080C926A
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C926A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0xb0]
	lsls	r5, r5, #5
	mov	r8, r5
	mov	r6, sp
	adds	r6, #0x74
	str	r6, [sp, #0xc0]
	ldr	r7, [sp, #0xa8]
	adds	r7, #1
	str	r7, [sp, #0xc8]
	b	.L080C9368
	.word	0x00000684
	.word	0x06010000
.L080C928C:
	str	r1, [sp, #0xd0]
	movs	r0, #1
	str	r0, [sp, #0x68]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L080C92A4
	adds	r0, r1, #0
.L080C92A4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C92C2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C92C6
	mov	r0, sb
	bl	func_080D3378
	b	.L080C92C6
.L080C92C2:
	movs	r0, #0
	mov	sb, r0
.L080C92C6:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, r8
	adds	r4, #1
	str	r4, [sp, #0xc4]
	ldr	r5, [sp, #0xb0]
	lsls	r5, r5, #5
	mov	r8, r5
	mov	r7, sp
	adds	r7, #0x74
	str	r7, [sp, #0xc0]
	ldr	r0, [sp, #0xa8]
	adds	r0, #1
	str	r0, [sp, #0xc8]
	ldr	r1, [sp, #0xd0]
	cmp	r2, r1
	beq	.L080C9306
.L080C92EC:
	cmp	r3, #0
	beq	.L080C92FC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C92FC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C92EC
.L080C9306:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L080C9322
	cmp	r5, #0
	beq	.L080C931E
	adds	r0, r5, #0
	ldr	r1, [sp, #0xb4]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C931E:
	adds	r5, #0x10
	b	.L080C9344
.L080C9322:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C9342
.L080C932A:
	cmp	r2, #0
	beq	.L080C933A
	adds	r0, r2, #0
	ldr	r1, [sp, #0xb4]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C933A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C932A
.L080C9342:
	adds	r5, r2, #0
.L080C9344:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C9354
.L080C934E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C934E
.L080C9354:
	cmp	r0, #0
	beq	.L080C935C
	bl	func_080CFAE4
.L080C935C:
	ldr	r0, [sp, #0xd4]
	add	r0, sb
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C9368:
	mov	r0, sl
	bl	func_08008918
	ldr	r1, [sp, #0xcc]
	adds	r1, #4
	ldr	r2, [sp, #0xbc]
	adds	r1, r2, r1
	adds	r6, r0, #0
	ldr	r1, [r1, #0xc]
	ldr	r2, [pc, #0x30]
	add	r2, r8
	add	r0, sp, #0x10
	movs	r3, #0x20
	bl	func_08008F14
	add	r3, sp, #0x10
	mov	sb, r3
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C93B0
	cmp	r1, #0
	beq	.L080C93A2
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C93A2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C9474
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080C93B0:
	str	r1, [sp, #0xd0]
	movs	r0, #1
	str	r0, [sp, #0x70]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r1, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L080C93C8
	adds	r0, r1, #0
.L080C93C8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C93E6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C93EA
	mov	r0, r8
	bl	func_080D3378
	b	.L080C93EA
.L080C93E6:
	movs	r0, #0
	mov	r8, r0
.L080C93EA:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xd0]
	cmp	r2, r4
	beq	.L080C9412
.L080C93F8:
	cmp	r3, #0
	beq	.L080C9408
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9408:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xd0]
	cmp	r2, r5
	bne	.L080C93F8
.L080C9412:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L080C942E
	cmp	r5, #0
	beq	.L080C942A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C942A:
	adds	r5, #0x10
	b	.L080C9450
.L080C942E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C944E
.L080C9436:
	cmp	r2, #0
	beq	.L080C9446
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9446:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C9436
.L080C944E:
	adds	r5, r2, #0
.L080C9450:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C9460
.L080C945A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C945A
.L080C9460:
	cmp	r0, #0
	beq	.L080C9468
	bl	func_080CFAE4
.L080C9468:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r1, [sp, #0xd4]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C9474:
	mov	r0, sl
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r1, [sp, #0xcc]
	adds	r1, #4
	ldr	r2, [sp, #0xbc]
	adds	r1, r2, r1
	movs	r3, #0
	ldrsh	r2, [r1, r3]
	mov	r5, sl
	movs	r6, #0xc
	ldrsh	r0, [r5, r6]
	subs	r2, r2, r0
	ldr	r1, [r1, #4]
	ldr	r7, [sp, #0xb0]
	str	r7, [sp]
	movs	r0, #2
	str	r0, [sp, #4]
	movs	r0, #1
	str	r0, [sp, #8]
	movs	r0, #0
	str	r0, [sp, #0xc]
	ldr	r0, [sp, #0xc0]
	ldr	r3, [sp, #0xac]
	bl	func_0804E8BC
	ldrb	r2, [r4]
	cmp	r2, #0x7f
	bhi	.L080C94C4
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r4, r1
	ldr	r0, [sp, #0x74]
	str	r0, [r1]
	ldr	r3, [sp, #0xc0]
	ldrh	r0, [r3, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r4]
.L080C94C4:
	ldr	r4, [sp, #0xc8]
	str	r4, [sp, #0xa8]
	mov	r5, sl
	ldr	r3, [r5, #0x20]
.L080C94CC:
	ldr	r6, [sp, #0xc4]
	mov	r8, r6
	cmp	r8, r3
	bhs	.L080C94D6
	b	.L080C91E8
.L080C94D6:
	movs	r2, #0
	movs	r0, #0
	ldr	r7, [sp, #0xb8]
	strh	r0, [r7]
	strh	r0, [r7, #2]
	strh	r0, [r7, #4]
	strh	r0, [r7, #6]
	strh	r0, [r7, #8]
	str	r0, [r7, #0xc]
	strb	r2, [r7, #0x10]
	strb	r2, [r7, #0x11]
	str	r0, [r7, #0x14]
	strb	r2, [r7, #0x18]
	mov	r0, sl
	movs	r3, #0xc
	ldrsh	r1, [r0, r3]
	ldr	r0, [r0, #0x1c]
	movs	r4, #0xe
	ldrsh	r0, [r0, r4]
	subs	r0, #0xa0
	cmp	r1, r0
	blt	.L080C950C
	movs	r0, #0xba
	lsls	r0, r0, #3
	add	r0, sl
	strb	r2, [r0]
	b	.L080C9516
.L080C950C:
	movs	r1, #0xba
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
.L080C9516:
	mov	r5, sl
	movs	r6, #0xc
	ldrsh	r1, [r5, r6]
	cmp	r1, #0
	bne	.L080C952A
	movs	r0, #0xb3
	lsls	r0, r0, #3
	add	r0, sl
	strb	r1, [r0]
	b	.L080C9534
.L080C952A:
	movs	r1, #0xb3
	lsls	r1, r1, #3
	add	r1, sl
	movs	r0, #1
	strb	r0, [r1]
.L080C9534:
	ldr	r3, [pc, #0x4c]
	add	r3, sl
	ldrb	r1, [r3, #8]
	cmp	r1, #0
	beq	.L080C9598
	movs	r0, #0xc1
	lsls	r0, r0, #3
	add	r0, sl
	movs	r1, #1
	strb	r1, [r0]
	movs	r0, #0xc8
	lsls	r0, r0, #3
	add	r0, sl
	strb	r1, [r0]
	ldr	r0, [r3, #0x10]
	adds	r0, #2
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x30]
	add	r1, sl
	strh	r0, [r1]
	movs	r2, #0xc9
	lsls	r2, r2, #3
	add	r2, sl
	ldr	r0, [r2]
	subs	r0, #8
	ldr	r1, [pc, #0x24]
	add	r1, sl
	strh	r0, [r1]
	ldr	r0, [r3, #0x10]
	adds	r0, #2
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x1c]
	add	r1, sl
	strh	r0, [r1]
	ldr	r0, [r2]
	adds	r0, #8
	ldr	r1, [pc, #0x14]
	add	r1, sl
	strh	r0, [r1]
	b	.L080C95A8
	.word	0x00000684
	.word	0x000005D4
	.word	0x000005D6
	.word	0x0000060C
	.word	0x0000060E
.L080C9598:
	movs	r0, #0xc1
	lsls	r0, r0, #3
	add	r0, sl
	strb	r1, [r0]
	movs	r0, #0xc8
	lsls	r0, r0, #3
	add	r0, sl
	strb	r1, [r0]
.L080C95A8:
	ldr	r0, [pc, #0xf8]
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C95B4
	b	.L080C977A
.L080C95B4:
	ldr	r7, [sp, #0xa4]
	cmp	r7, #0
	beq	.L080C95C2
	ldr	r0, [pc, #0xec]
	add	r0, sl
	bl	func_0805E634
.L080C95C2:
	add	r6, sp, #0x3c
	ldr	r0, [pc, #0xe0]
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	movs	r0, #0xca
	lsls	r0, r0, #3
	add	r0, sl
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r1, [sp, #0xb8]
	movs	r0, #0xcc
	lsls	r0, r0, #3
	add	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xb0]
	add	r0, sl
	ldrh	r0, [r0]
	ldr	r3, [sp, #0xb8]
	strh	r0, [r3]
	movs	r0, #0xc9
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r0, [r0]
	strh	r0, [r3, #2]
	movs	r4, #1
	movs	r5, #1
	mov	r8, r5
	mov	r7, r8
	strh	r7, [r3, #8]
	movs	r0, #0xdb
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	ldr	r1, [sp, #0xb8]
	strh	r0, [r1, #4]
	movs	r5, #0xd9
	lsls	r5, r5, #2
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	ldr	r2, [sp, #0xb8]
	strh	r0, [r2, #6]
	strb	r4, [r2, #0x18]
	mov	r0, sl
	bl	func_08008928
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C964A
	ldrh	r2, [r6, #4]
.L080C964A:
	ldr	r3, [sp, #0xb8]
	bl	func_0805E6E0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x44]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x44
	ldr	r0, [sp, #0x44]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C9670
	ldrh	r3, [r1, #4]
.L080C9670:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	add	r0, sp, #0x10
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x10
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C96B4
	cmp	r1, #0
	beq	.L080C969C
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C969C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C977A
	.word	0x0000067C
	.word	0x0000064C
	.word	0x00000644
	.word	0x06010000
.L080C96B4:
	str	r1, [sp, #0xd0]
	mov	r4, r8
	str	r4, [sp, #0x80]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x7c]
	add	r1, sp, #0x80
	add	r0, sp, #0x7c
	cmp	r4, #1
	bhs	.L080C96CE
	adds	r0, r1, #0
.L080C96CE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C96EC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C96F0
	mov	r0, r8
	bl	func_080D3378
	b	.L080C96F0
.L080C96EC:
	movs	r0, #0
	mov	r8, r0
.L080C96F0:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C9718
.L080C96FE:
	cmp	r3, #0
	beq	.L080C970E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C970E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C96FE
.L080C9718:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x80]
	cmp	r0, #1
	bne	.L080C9734
	cmp	r5, #0
	beq	.L080C9730
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9730:
	adds	r5, #0x10
	b	.L080C9756
.L080C9734:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C9754
.L080C973C:
	cmp	r2, #0
	beq	.L080C974C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C974C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C973C
.L080C9754:
	adds	r5, r2, #0
.L080C9756:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C9766
.L080C9760:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C9760
.L080C9766:
	cmp	r0, #0
	beq	.L080C976E
	bl	func_080CFAE4
.L080C976E:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C977A:
	movs	r0, #0xb3
	lsls	r0, r0, #3
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C9788
	b	.L080C9952
.L080C9788:
	ldr	r0, [sp, #0xa4]
	cmp	r0, #0
	beq	.L080C9798
	movs	r0, #0xad
	lsls	r0, r0, #3
	add	r0, sl
	bl	func_0805E634
.L080C9798:
	add	r6, sp, #0x3c
	movs	r0, #0xad
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	ldr	r0, [pc, #0xd0]
	add	r0, sl
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r1, [sp, #0xb8]
	ldr	r0, [pc, #0xbc]
	add	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xb0]
	add	r0, sl
	ldrh	r0, [r0]
	ldr	r3, [sp, #0xb8]
	strh	r0, [r3]
	ldr	r0, [pc, #0xac]
	add	r0, sl
	ldrh	r0, [r0]
	strh	r0, [r3, #2]
	movs	r4, #1
	movs	r5, #1
	mov	r8, r5
	mov	r7, r8
	strh	r7, [r3, #8]
	movs	r0, #0xe1
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	ldr	r1, [sp, #0xb8]
	strh	r0, [r1, #4]
	movs	r5, #0xdd
	lsls	r5, r5, #2
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	ldr	r2, [sp, #0xb8]
	strh	r0, [r2, #6]
	strb	r4, [r2, #0x18]
	mov	r0, sl
	bl	func_08008928
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C981C
	ldrh	r2, [r6, #4]
.L080C981C:
	ldr	r3, [sp, #0xb8]
	bl	func_0805E6E0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x44]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x44
	ldr	r0, [sp, #0x44]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C9842
	ldrh	r3, [r1, #4]
.L080C9842:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x40]
	adds	r2, r2, r4
	add	r0, sp, #0x10
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x10
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C988C
	cmp	r1, #0
	beq	.L080C986E
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C986E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C9952
	.word	0x056C0000
	.word	0x057C0000
	.word	0x05640000
	.word	0x05660000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C988C:
	str	r1, [sp, #0xd0]
	mov	r4, r8
	str	r4, [sp, #0x88]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x84]
	add	r1, sp, #0x88
	add	r0, sp, #0x84
	cmp	r4, #1
	bhs	.L080C98A6
	adds	r0, r1, #0
.L080C98A6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C98C4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C98C8
	mov	r0, r8
	bl	func_080D3378
	b	.L080C98C8
.L080C98C4:
	movs	r0, #0
	mov	r8, r0
.L080C98C8:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C98F0
.L080C98D6:
	cmp	r3, #0
	beq	.L080C98E6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C98E6:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C98D6
.L080C98F0:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x88]
	cmp	r0, #1
	bne	.L080C990C
	cmp	r5, #0
	beq	.L080C9908
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9908:
	adds	r5, #0x10
	b	.L080C992E
.L080C990C:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C992C
.L080C9914:
	cmp	r2, #0
	beq	.L080C9924
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9924:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C9914
.L080C992C:
	adds	r5, r2, #0
.L080C992E:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C993E
.L080C9938:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C9938
.L080C993E:
	cmp	r0, #0
	beq	.L080C9946
	bl	func_080CFAE4
.L080C9946:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C9952:
	movs	r0, #0xba
	lsls	r0, r0, #3
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C9960
	b	.L080C9B2C
.L080C9960:
	ldr	r0, [sp, #0xa4]
	cmp	r0, #0
	beq	.L080C9970
	movs	r0, #0xb4
	lsls	r0, r0, #3
	add	r0, sl
	bl	func_0805E634
.L080C9970:
	add	r6, sp, #0x3c
	movs	r0, #0xb4
	lsls	r0, r0, #3
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	ldr	r0, [pc, #0xd0]
	add	r0, sl
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r1, [sp, #0xb8]
	ldr	r0, [pc, #0xbc]
	add	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r7}
	stm	r1!, {r2, r5, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xb0]
	add	r0, sl
	ldrh	r0, [r0]
	ldr	r3, [sp, #0xb8]
	strh	r0, [r3]
	ldr	r0, [pc, #0xac]
	add	r0, sl
	ldrh	r0, [r0]
	strh	r0, [r3, #2]
	movs	r4, #1
	movs	r5, #1
	mov	r8, r5
	mov	r7, r8
	strh	r7, [r3, #8]
	movs	r0, #0xe1
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	ldr	r1, [sp, #0xb8]
	strh	r0, [r1, #4]
	movs	r5, #0xdf
	lsls	r5, r5, #2
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	ldr	r2, [sp, #0xb8]
	strh	r0, [r2, #6]
	strb	r4, [r2, #0x18]
	mov	r0, sl
	bl	func_08008928
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C99F4
	ldrh	r2, [r6, #4]
.L080C99F4:
	ldr	r3, [sp, #0xb8]
	bl	func_0805E6E0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x44]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x44
	ldr	r0, [sp, #0x44]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C9A1A
	ldrh	r3, [r1, #4]
.L080C9A1A:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x40]
	adds	r2, r2, r4
	add	r0, sp, #0x10
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x10
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C9A64
	cmp	r1, #0
	beq	.L080C9A46
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9A46:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C9B2C
	.word	0x05A40000
	.word	0x05B40000
	.word	0x059C0000
	.word	0x059E0000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080C9A64:
	str	r1, [sp, #0xd0]
	add	r0, sp, #0x90
	mov	r4, r8
	str	r4, [r0]
	ldr	r1, [r6]
	ldr	r5, [sp, #0xd0]
	subs	r1, r5, r1
	asrs	r4, r1, #4
	str	r4, [sp, #0x8c]
	ldr	r1, [r0]
	add	r2, sp, #0x8c
	cmp	r4, r1
	bhs	.L080C9A80
	adds	r2, r0, #0
.L080C9A80:
	ldr	r0, [r2]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C9A9E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C9AA2
	mov	r0, r8
	bl	func_080D3378
	b	.L080C9AA2
.L080C9A9E:
	movs	r0, #0
	mov	r8, r0
.L080C9AA2:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd0]
	cmp	r2, r7
	beq	.L080C9ACA
.L080C9AB0:
	cmp	r3, #0
	beq	.L080C9AC0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9AC0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd0]
	cmp	r2, r0
	bne	.L080C9AB0
.L080C9ACA:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x90]
	cmp	r0, #1
	bne	.L080C9AE6
	cmp	r5, #0
	beq	.L080C9AE2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9AE2:
	adds	r5, #0x10
	b	.L080C9B08
.L080C9AE6:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C9B06
.L080C9AEE:
	cmp	r2, #0
	beq	.L080C9AFE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9AFE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C9AEE
.L080C9B06:
	adds	r5, r2, #0
.L080C9B08:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C9B18
.L080C9B12:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C9B12
.L080C9B18:
	cmp	r0, #0
	beq	.L080C9B20
	bl	func_080CFAE4
.L080C9B20:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C9B2C:
	movs	r0, #0xc8
	lsls	r0, r0, #3
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C9B3A
	b	.L080C9D00
.L080C9B3A:
	movs	r4, #0xc2
	lsls	r4, r4, #3
	add	r4, sl
	adds	r0, r4, #0
	bl	func_0805E634
	add	r5, sp, #0x3c
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r0, [pc, #0xd4]
	add	r0, sl
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r5, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r1, [sp, #0xb8]
	ldr	r0, [pc, #0xc0]
	add	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xb4]
	add	r0, sl
	ldrh	r0, [r0]
	movs	r1, #0
	ldr	r3, [sp, #0xb8]
	strh	r0, [r3]
	ldr	r0, [pc, #0xac]
	add	r0, sl
	ldrh	r0, [r0]
	strh	r0, [r3, #2]
	strh	r1, [r3, #8]
	movs	r0, #0xe7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	ldr	r4, [sp, #0xb8]
	strh	r0, [r4, #4]
	movs	r4, #0xe5
	lsls	r4, r4, #2
	add	r4, sl
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	ldr	r6, [sp, #0xb8]
	strh	r0, [r6, #6]
	movs	r7, #1
	mov	r8, r7
	mov	r0, r8
	strb	r0, [r6, #0x18]
	mov	r0, sl
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x3c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C9BC8
	ldrh	r2, [r5, #4]
.L080C9BC8:
	adds	r0, r3, #0
	ldr	r3, [sp, #0xb8]
	bl	func_0805E6E0
	mov	r0, sl
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x44]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x44
	ldr	r0, [sp, #0x44]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C9BF0
	ldrh	r3, [r1, #4]
.L080C9BF0:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x3c]
	adds	r2, r2, r1
	add	r0, sp, #0x10
	adds	r1, r7, #0
	bl	func_08008F14
	add	r2, sp, #0x10
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C9C38
	cmp	r1, #0
	beq	.L080C9C1C
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9C1C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C9D00
	.word	0x00000614
	.word	0x00000624
	.word	0x0000060C
	.word	0x0000060E
	.word	0x06010000
.L080C9C38:
	str	r1, [sp, #0xd0]
	add	r1, sp, #0x98
	mov	r7, r8
	str	r7, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0xd0]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x94
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080C9C54
	adds	r0, r1, #0
.L080C9C54:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C9C72
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C9C76
	mov	r0, r8
	bl	func_080D3378
	b	.L080C9C76
.L080C9C72:
	movs	r0, #0
	mov	r8, r0
.L080C9C76:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xd0]
	cmp	r2, r4
	beq	.L080C9C9E
.L080C9C84:
	cmp	r3, #0
	beq	.L080C9C94
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9C94:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xd0]
	cmp	r2, r5
	bne	.L080C9C84
.L080C9C9E:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x98]
	cmp	r1, #1
	bne	.L080C9CBA
	cmp	r5, #0
	beq	.L080C9CB6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9CB6:
	adds	r5, #0x10
	b	.L080C9CDC
.L080C9CBA:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C9CDA
.L080C9CC2:
	cmp	r2, #0
	beq	.L080C9CD2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9CD2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C9CC2
.L080C9CDA:
	adds	r5, r2, #0
.L080C9CDC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C9CEC
.L080C9CE6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C9CE6
.L080C9CEC:
	cmp	r0, #0
	beq	.L080C9CF4
	bl	func_080CFAE4
.L080C9CF4:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r1, [sp, #0xd4]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C9D00:
	movs	r0, #0xc1
	lsls	r0, r0, #3
	add	r0, sl
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080C9D0E
	b	.L080C9ED4
.L080C9D0E:
	movs	r4, #0xbb
	lsls	r4, r4, #3
	add	r4, sl
	adds	r0, r4, #0
	bl	func_0805E634
	add	r6, sp, #0x3c
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	ldr	r0, [pc, #0xd0]
	add	r0, sl
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r4, [sp, #0xb8]
	adds	r1, r4, #0
	ldr	r0, [pc, #0xbc]
	add	r0, sl
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xb0]
	add	r0, sl
	ldrh	r0, [r0]
	movs	r1, #0
	strh	r0, [r4]
	ldr	r0, [pc, #0xa8]
	add	r0, sl
	ldrh	r0, [r0]
	strh	r0, [r4, #2]
	strh	r1, [r4, #8]
	movs	r0, #0xe7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r4, #4]
	movs	r5, #0xe3
	lsls	r5, r5, #2
	add	r5, sl
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	movs	r7, #1
	mov	r8, r7
	mov	r0, r8
	strb	r0, [r4, #0x18]
	mov	r0, sl
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x3c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080C9D98
	ldrh	r2, [r6, #4]
.L080C9D98:
	adds	r0, r3, #0
	ldr	r3, [sp, #0xb8]
	bl	func_0805E6E0
	mov	r0, sl
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x44]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x44
	ldr	r0, [sp, #0x44]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080C9DC0
	ldrh	r3, [r1, #4]
.L080C9DC0:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x3c]
	adds	r2, r2, r1
	add	r0, sp, #0x10
	adds	r1, r7, #0
	bl	func_08008F14
	add	r2, sp, #0x10
	mov	sb, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080C9E08
	cmp	r1, #0
	beq	.L080C9DEC
	adds	r0, r1, #0
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9DEC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080C9ED4
	.word	0x000005DC
	.word	0x000005EC
	.word	0x000005D4
	.word	0x000005D6
	.word	0x06010000
.L080C9E08:
	str	r1, [sp, #0xd0]
	add	r1, sp, #0xa0
	mov	r7, r8
	str	r7, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0xd0]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x9c
	str	r4, [r0]
	ldr	r2, [r1]
	mov	sl, r1
	cmp	r4, r2
	bhs	.L080C9E26
	mov	r0, sl
.L080C9E26:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080C9E44
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080C9E48
	mov	r0, r8
	bl	func_080D3378
	b	.L080C9E48
.L080C9E44:
	movs	r0, #0
	mov	r8, r0
.L080C9E48:
	adds	r5, r0, #0
	str	r5, [sp, #0xd4]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xd0]
	cmp	r2, r4
	beq	.L080C9E70
.L080C9E56:
	cmp	r3, #0
	beq	.L080C9E66
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9E66:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xd0]
	cmp	r2, r5
	bne	.L080C9E56
.L080C9E70:
	adds	r5, r3, #0
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #1
	bne	.L080C9E8E
	cmp	r5, #0
	beq	.L080C9E8A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9E8A:
	adds	r5, #0x10
	b	.L080C9EB0
.L080C9E8E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080C9EAE
.L080C9E96:
	cmp	r2, #0
	beq	.L080C9EA6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9EA6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080C9E96
.L080C9EAE:
	adds	r5, r2, #0
.L080C9EB0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080C9EC0
.L080C9EBA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080C9EBA
.L080C9EC0:
	cmp	r0, #0
	beq	.L080C9EC8
	bl	func_080CFAE4
.L080C9EC8:
	ldr	r0, [sp, #0xd4]
	add	r0, r8
	ldr	r7, [sp, #0xd4]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080C9ED4:
	add	sp, #0xd8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080C90D0, .-func_080C90D0

@ ------------------------------------------------------------
@ func_080C9EE4  @ ROM 0x0C9EE4  (112 bytes, 48 ins)  [Stan: func_080CA6F4 @ 080CA6F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C9EE4
	.type func_080C9EE4, %function
func_080C9EE4:
	push	{lr}
	ldr	r0, [pc, #0xc]
	ldrb	r0, [r0]
	cmp	r0, #0x17
	beq	.L080C9EF8
	cmp	r0, #0x9f
	beq	.L080C9F34
	b	.L080C9F50
	.word	0x04000006
.L080C9EF8:
	ldr	r2, [pc, #0x2c]
	ldrh	r1, [r2]
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L080C9F10
	movs	r3, #2
.L080C9F06:
	ldrh	r1, [r2]
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L080C9F06
.L080C9F10:
	ldr	r1, [pc, #0x18]
	ldr	r2, [pc, #0x1c]
	adds	r0, r2, #0
	strh	r0, [r1]
	ldr	r2, [pc, #0xc]
	ldrh	r1, [r2]
	movs	r0, #0xff
	ands	r0, r1
	strh	r0, [r2]
	movs	r0, #0x9f
	lsls	r0, r0, #8
	b	.L080C9F4A
	.word	0x04000004
	.word	0x0400000C
	.word	0x00003E43
.L080C9F34:
	ldr	r1, [pc, #0x1c]
	ldr	r2, [pc, #0x20]
	adds	r0, r2, #0
	strh	r0, [r1]
	ldr	r2, [pc, #0x1c]
	ldrh	r1, [r2]
	movs	r0, #0xff
	ands	r0, r1
	strh	r0, [r2]
	movs	r0, #0xb8
	lsls	r0, r0, #5
.L080C9F4A:
	ldrh	r1, [r2]
	orrs	r0, r1
	strh	r0, [r2]
.L080C9F50:
	pop	{r0}
	bx	r0
	.word	0x0400000C
	.word	0x00003E41
	.word	0x04000004
	.size func_080C9EE4, .-func_080C9EE4

@ ------------------------------------------------------------
@ func_080C9F60  @ ROM 0x0C9F60  (322 bytes, 151 ins)  [Stan: func_080CA770 @ 080CA770]
@   refs: 0x084D6C38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080C9F60
	.type func_080C9F60, %function
func_080C9F60:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	str	r0, [sp, #0x18]
	adds	r0, r1, #0
	movs	r2, #0
	ldr	r1, [sp, #0x18]
	str	r2, [r1]
	movs	r1, #0x63
	ldr	r3, [sp, #0x18]
	str	r1, [r3, #4]
	strb	r2, [r3, #8]
	str	r2, [r3, #0xc]
	str	r2, [r3, #0x10]
	movs	r4, #1
	str	r4, [r3, #0x14]
	str	r0, [r3, #0x18]
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r1, [pc, #0x30]
	mov	r0, sp
	ldr	r2, [pc, #0x30]
	movs	r3, #0xe0
	lsls	r3, r3, #1
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080C9FC8
	cmp	r1, #0
	beq	.L080C9FB6
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080C9FB6:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CA090
	.word	0x6C380000
	.word	0x0480084D
	.byte	0x00
	.byte	0x06
.L080C9FC8:
	str	r1, [sp, #0x1c]
	str	r4, [sp, #0x14]
	ldr	r1, [r5]
	ldr	r2, [sp, #0x1c]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L080C9FE0
	adds	r0, r2, #0
.L080C9FE0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CA000
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080C9FFC
	mov	r0, sb
	bl	func_080D3378
.L080C9FFC:
	ldr	r1, [r5]
	b	.L080CA004
.L080CA000:
	movs	r0, #0
	mov	sb, r0
.L080CA004:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	r3, r8
	ldr	r4, [sp, #0x1c]
	cmp	r2, r4
	beq	.L080CA02C
.L080CA012:
	cmp	r3, #0
	beq	.L080CA022
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CA022:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x1c]
	cmp	r2, r6
	bne	.L080CA012
.L080CA02C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L080CA048
	cmp	r4, #0
	beq	.L080CA044
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CA044:
	adds	r4, #0x10
	b	.L080CA06A
.L080CA048:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CA068
.L080CA050:
	cmp	r2, #0
	beq	.L080CA060
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CA060:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CA050
.L080CA068:
	adds	r4, r2, #0
.L080CA06A:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CA07A
.L080CA074:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CA074
.L080CA07A:
	cmp	r1, #0
	beq	.L080CA084
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CA084:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CA090:
	ldr	r0, [sp, #0x18]
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080C9F60, .-func_080C9F60

@ ------------------------------------------------------------
@ func_080CA0A4  @ ROM 0x0CA0A4  (244 bytes, 116 ins)  [Stan: func_080CA8B4 @ 080CA8B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA0A4
	.type func_080CA0A4, %function
func_080CA0A4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r3, #0
	ldr	r0, [r6, #0x18]
	ldr	r0, [r0, #0x10]
	lsls	r0, r0, #1
	adds	r0, #4
	str	r0, [r6, #0xc]
	str	r7, [r6, #0x10]
	str	r1, [r6]
	cmp	r2, #0x63
	bls	.L080CA0C4
	movs	r0, #0x63
	str	r0, [r6, #4]
	b	.L080CA0C6
.L080CA0C4:
	str	r2, [r6, #4]
.L080CA0C6:
	ldr	r4, [r6, #0x18]
	ldr	r0, [r4, #8]
	ldr	r1, [pc, #0xcc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	ldr	r1, [r6]
	bl	func_080D0692
	adds	r1, r0, #0
	ldr	r0, [r6, #4]
	cmp	r1, r0
	bhs	.L080CA0E0
	str	r1, [r6, #4]
.L080CA0E0:
	ldr	r0, [r4, #0x1c]
	ldr	r1, [r6, #0xc]
	adds	r1, #1
	ldr	r0, [r0, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	lsls	r1, r7, #1
	adds	r0, r0, r1
	movs	r5, #0
	str	r5, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x2e
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [r6, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r6, #0xc]
	adds	r0, #1
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r0, r7, #2
	lsls	r0, r0, #1
	adds	r1, r1, r0
	ldr	r0, [r6, #0x14]
	str	r4, [sp]
	movs	r2, #0x24
	movs	r3, #0
	bl	func_0804EBDC
	ldr	r0, [r6, #0x18]
	ldr	r0, [r0, #0x1c]
	ldr	r1, [r6, #0xc]
	adds	r1, #1
	ldr	r0, [r0, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r1, r7, #3
	lsls	r1, r1, #1
	adds	r0, r0, r1
	str	r5, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x30
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [r6, #0x18]
	ldr	r0, [r0, #0x1c]
	ldr	r1, [r6, #0xc]
	adds	r1, #1
	ldr	r0, [r0, #0x18]
	lsls	r1, r1, #6
	adds	r0, r0, r1
	adds	r1, r7, #4
	lsls	r1, r1, #1
	adds	r0, r0, r1
	str	r5, [sp]
	str	r4, [sp, #4]
	movs	r1, #0x2f
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	ldr	r0, [r6, #0x18]
	ldr	r0, [r0, #0x1c]
	movs	r4, #0xc
	ldrsh	r3, [r0, r4]
	adds	r1, r3, #0
	cmp	r3, #0
	bge	.L080CA176
	adds	r1, r3, #7
.L080CA176:
	asrs	r1, r1, #3
	movs	r4, #0x80
	lsls	r4, r4, #1
	adds	r2, r3, r4
	cmp	r2, #0
	bge	.L080CA186
	adds	r4, #7
	adds	r2, r3, r4
.L080CA186:
	asrs	r2, r2, #3
	bl	func_08075824
	movs	r0, #1
	strb	r0, [r6, #8]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001AA8
	.size func_080CA0A4, .-func_080CA0A4

@ ------------------------------------------------------------
@ func_080CA19C  @ ROM 0x0CA19C  (354 bytes, 166 ins)  [Stan: func_080CA98C @ 080CA98C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA19C
	.type func_080CA19C, %function
func_080CA19C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	movs	r6, #0
	ldr	r4, [r5, #0x14]
	ldr	r0, [r5, #0x18]
	bl	func_080088DC
	movs	r1, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L080CA1C4
	ldr	r0, [r5, #0x14]
	adds	r0, #1
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #4]
	cmp	r0, r1
	bls	.L080CA22A
	movs	r0, #1
	b	.L080CA228
.L080CA1C4:
	ldr	r0, [r5, #0x18]
	bl	func_080088DC
	movs	r1, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L080CA1E0
	ldr	r0, [r5, #0x14]
	subs	r0, #1
	str	r0, [r5, #0x14]
	cmp	r0, #0
	bne	.L080CA22A
	ldr	r0, [r5, #4]
	b	.L080CA228
.L080CA1E0:
	ldr	r0, [r5, #0x18]
	bl	func_080088DC
	movs	r1, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L080CA206
	ldr	r0, [r5, #0x14]
	ldr	r1, [r5, #4]
	cmp	r0, r1
	bne	.L080CA1FA
	movs	r0, #1
	b	.L080CA228
.L080CA1FA:
	adds	r0, #0xa
	str	r0, [r5, #0x14]
	cmp	r0, r1
	blo	.L080CA22A
	str	r1, [r5, #0x14]
	b	.L080CA22A
.L080CA206:
	ldr	r0, [r5, #0x18]
	bl	func_080088DC
	movs	r1, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L080CA22A
	ldr	r0, [r5, #0x14]
	cmp	r0, #1
	bne	.L080CA21E
	ldr	r0, [r5, #4]
	b	.L080CA228
.L080CA21E:
	cmp	r0, #0xb
	bhi	.L080CA226
	movs	r0, #1
	b	.L080CA228
.L080CA226:
	subs	r0, #0xa
.L080CA228:
	str	r0, [r5, #0x14]
.L080CA22A:
	ldr	r0, [r5, #0x14]
	cmp	r4, r0
	beq	.L080CA232
	movs	r6, #1
.L080CA232:
	cmp	r6, #0
	beq	.L080CA2F6
	ldr	r4, [pc, #0xc8]
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	adds	r0, #1
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	ldr	r0, [r5, #0x10]
	adds	r0, #1
	lsls	r0, r0, #1
	adds	r1, r1, r0
	adds	r0, r4, #0
	movs	r2, #4
	bl	func_08008EC0
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r1, #0x18
	adds	r0, r4, #0
	movs	r2, #0x1c
	bl	func_08008EC0
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	adds	r0, #1
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r1, #0x18
	adds	r0, r4, #0
	movs	r2, #0x1c
	bl	func_08008EC0
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	adds	r0, #1
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	ldr	r0, [r5, #0x10]
	adds	r0, #2
	lsls	r0, r0, #1
	adds	r1, r1, r0
	ldr	r0, [r5, #0x14]
	movs	r4, #0x20
	str	r4, [sp]
	movs	r2, #0x24
	movs	r3, #0
	bl	func_0804EBDC
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r1, #0x32
	ldr	r2, [r5, #0x14]
	ldr	r0, [r5]
	muls	r0, r2, r0
	str	r4, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r5, #0x18]
	ldr	r0, [r0, #0x1c]
	movs	r1, #0xc
	ldrsh	r3, [r0, r1]
	adds	r1, r3, #0
	cmp	r3, #0
	bge	.L080CA2D6
	adds	r1, r3, #7
.L080CA2D6:
	asrs	r1, r1, #3
	movs	r4, #0x80
	lsls	r4, r4, #1
	adds	r2, r3, r4
	cmp	r2, #0
	bge	.L080CA2E6
	adds	r4, #7
	adds	r2, r3, r4
.L080CA2E6:
	asrs	r2, r2, #3
	bl	func_08075824
	ldr	r0, [r5, #0x18]
	adds	r0, #0x18
	movs	r1, #0xcb
	bl	func_08008B74
.L080CA2F6:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x03FF03FF
	.size func_080CA19C, .-func_080CA19C

@ ------------------------------------------------------------
@ func_080CA304  @ ROM 0x0CA304  (166 bytes, 78 ins)  [Stan: func_080CAAF4 @ 080CAAF4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA304
	.type func_080CA304, %function
func_080CA304:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r4, [pc, #0xa0]
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	adds	r0, #1
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	ldr	r0, [r5, #0x10]
	lsls	r0, r0, #1
	adds	r1, r1, r0
	adds	r0, r4, #0
	movs	r2, #0x10
	bl	func_08008EC0
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r1, #0x18
	adds	r0, r4, #0
	movs	r2, #0x1c
	bl	func_08008EC0
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	adds	r0, #1
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r1, #0x18
	adds	r0, r4, #0
	movs	r2, #0x1c
	bl	func_08008EC0
	ldr	r0, [r5, #0x18]
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r5, #0xc]
	ldr	r1, [r1, #0x18]
	lsls	r0, r0, #6
	adds	r1, r1, r0
	adds	r1, #0x32
	ldr	r0, [r5]
	movs	r2, #0x20
	str	r2, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r5, #0x18]
	ldr	r0, [r0, #0x1c]
	movs	r1, #0xc
	ldrsh	r3, [r0, r1]
	adds	r1, r3, #0
	cmp	r3, #0
	bge	.L080CA382
	adds	r1, r3, #7
.L080CA382:
	asrs	r1, r1, #3
	movs	r4, #0x80
	lsls	r4, r4, #1
	adds	r2, r3, r4
	cmp	r2, #0
	bge	.L080CA392
	adds	r4, #7
	adds	r2, r3, r4
.L080CA392:
	asrs	r2, r2, #3
	bl	func_08075824
	movs	r0, #0
	strb	r0, [r5, #8]
	str	r0, [r5, #0xc]
	movs	r0, #1
	str	r0, [r5, #0x14]
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03FF03FF
	.size func_080CA304, .-func_080CA304

@ ------------------------------------------------------------
@ func_080CA3B0  @ ROM 0x0CA3B0  (74 bytes, 30 ins)  [Stan: func_080CABA0 @ 080CABA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA3B0
	.type func_080CA3B0, %function
func_080CA3B0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xd2
	lsls	r0, r0, #2
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08050C48
	adds	r0, r4, #0
	movs	r1, #8
	bl	func_08050C48
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08050C48
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08050C48
	adds	r0, r4, #0
	movs	r1, #0x10
	bl	func_08050C48
	adds	r0, r4, #0
	movs	r1, #0x20
	bl	func_08050C48
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08050B18
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080CA3B0, .-func_080CA3B0

@ ------------------------------------------------------------
@ func_080CA3FC  @ ROM 0x0CA3FC  (78 bytes, 32 ins)  [Stan: func_080CABEC @ 080CABEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA3FC
	.type func_080CA3FC, %function
func_080CA3FC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xd2
	lsls	r0, r0, #2
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #8
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #0x10
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #0x20
	bl	func_08050C24
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x18404901
	.word	0x47707800
	.word	0x000006A3
	.word	0x18404901
	.word	0x47707800
	.word	0x000006A1
	.word	0x4A050409
	.word	0x20FF8813
	.word	0x80104018
	.word	0x88100A09
	.word	0x80114301
	.word	0x00004770
	.word	0x04000004
	.size func_080CA3FC, .-func_080CA3FC

@ ------------------------------------------------------------
@ func_080CA480  @ ROM 0x0CA480  (12 bytes, 6 ins)  [Stan: func_080CAC70 @ 080CAC70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA480
	.type func_080CA480, %function
func_080CA480:
	movs	r1, #0
	str	r1, [r0]
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	bx	lr
	movs	r0, r0
	.size func_080CA480, .-func_080CA480

@ ------------------------------------------------------------
@ func_080CA48C  @ ROM 0x0CA48C  (134 bytes, 64 ins)  [Stan: func_080CAC7C @ 080CAC7C]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA48C
	.type func_080CA48C, %function
func_080CA48C:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x88
	mov	r8, r0
	adds	r5, r2, #0
	mov	sb, r3
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	mov	r0, sp
	bl	func_0805E410
	add	r0, sp, #0x30
	movs	r6, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x34
	mov	r1, sp
	adds	r2, r5, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x48
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r6, [r0, #0x10]
	strb	r6, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r6, [r0, #0x18]
	add	r0, sp, #0x64
	strb	r6, [r0]
	add	r0, sp, #0x68
	add	r2, sp, #0x34
	ldr	r1, [sp, #0x34]
	ldr	r4, [r1]
	ldrh	r3, [r2, #0xc]
	lsls	r3, r3, #2
	ldr	r2, [sp, #0x38]
	adds	r2, r2, r3
	ldrh	r2, [r2]
	ldr	r3, [r4, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x70]
	mov	r1, r8
	str	r0, [r1, #4]
	ldr	r0, [sp, #0x78]
	str	r0, [r1, #8]
	mov	r0, sb
	str	r0, [r1]
	ldr	r0, [pc, #0x14]
	str	r0, [sp]
	mov	r0, r8
	add	sp, #0x88
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E4E68
	.word	0x60826041
	.word	0x47706003
	.word	0x47706001
	.word	0x47706800
	.size func_080CA48C, .-func_080CA48C

@ ------------------------------------------------------------
@ func_080CA528  @ ROM 0x0CA528  (132 bytes, 63 ins)  [Stan: func_080CAD18 @ 080CAD18]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA528
	.type func_080CA528, %function
func_080CA528:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x88
	mov	r8, r0
	adds	r5, r2, #0
	mov	sb, r3
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	mov	r0, sp
	bl	func_0805E410
	add	r0, sp, #0x30
	movs	r6, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x34
	mov	r1, sp
	adds	r2, r5, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x48
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r6, [r0, #0x10]
	strb	r6, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r6, [r0, #0x18]
	add	r0, sp, #0x64
	strb	r6, [r0]
	add	r0, sp, #0x68
	add	r2, sp, #0x34
	ldr	r1, [sp, #0x34]
	ldr	r4, [r1]
	ldrh	r3, [r2, #0xc]
	lsls	r3, r3, #2
	ldr	r2, [sp, #0x38]
	adds	r2, r2, r3
	ldrh	r2, [r2]
	ldr	r3, [r4, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x70]
	mov	r1, r8
	str	r0, [r1, #4]
	ldr	r0, [sp, #0x78]
	str	r0, [r1, #8]
	mov	r0, sb
	str	r0, [r1]
	ldr	r0, [pc, #0x10]
	str	r0, [sp]
	add	sp, #0x88
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080CA528, .-func_080CA528

@ ------------------------------------------------------------
@ func_080CA5B0  @ ROM 0x0CA5B0  (8 bytes, 4 ins)  [Stan: func_080CADA0 @ 080CADA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA5B0
	.type func_080CA5B0, %function
func_080CA5B0:
	str	r1, [r0, #4]
	str	r2, [r0, #8]
	str	r3, [r0]
	bx	lr
	.size func_080CA5B0, .-func_080CA5B0

@ ------------------------------------------------------------
@ func_080CA5B8  @ ROM 0x0CA5B8  (12 bytes, 6 ins)  [Stan: func_080CADA8 @ 080CADA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA5B8
	.type func_080CA5B8, %function
func_080CA5B8:
	movs	r1, #0
	str	r1, [r0]
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	bx	lr
	movs	r0, r0
	.size func_080CA5B8, .-func_080CA5B8

@ ------------------------------------------------------------
@ func_080CA5C4  @ ROM 0x0CA5C4  (56 bytes, 26 ins)  [Stan: func_080CADB4 @ 080CADB4]
@   refs: 0x080E79FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA5C4
	.type func_080CA5C4, %function
func_080CA5C4:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r2, r5, r0
	ldr	r0, [pc, #0x28]
	str	r0, [r2]
	adds	r4, r5, #0
	stm	r4!, {r1}
	movs	r0, #0
	str	r0, [r4, #4]
	movs	r0, #0xc
	bl	func_080CFA7C
	cmp	r0, #0
	bne	.L080CA5EC
	movs	r0, #0xc
	bl	func_080D3378
.L080CA5EC:
	str	r0, [r0]
	str	r0, [r0, #4]
	str	r0, [r4, #4]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E79FC
	.size func_080CA5C4, .-func_080CA5C4

@ ------------------------------------------------------------
@ func_080CA600  @ ROM 0x0CA600  (110 bytes, 49 ins)  [Stan: func_080CADF0 @ 080CADF0]
@   refs: 0x080E79FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA600
	.type func_080CA600, %function
func_080CA600:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [pc, #0xc]
	str	r0, [r1]
	ldr	r0, [r5, #8]
	ldr	r1, [r0]
	str	r1, [sp]
	str	r0, [sp, #4]
	b	.L080CA63C
	.word	0x080E79FC
.L080CA620:
	ldr	r0, [sp]
	ldr	r1, [r0, #8]
	cmp	r1, #0
	beq	.L080CA634
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080CA634:
	ldr	r0, [sp]
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r1, [sp, #4]
.L080CA63C:
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080CA620
	adds	r4, r5, #4
	adds	r0, r4, #0
	bl	func_080E4CAC
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080CA658
	bl	func_080CFAE4
.L080CA658:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L080CA666
	adds	r0, r5, #0
	bl	func_08000608
.L080CA666:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080CA600, .-func_080CA600

@ ------------------------------------------------------------
@ func_080CA670  @ ROM 0x0CA670  (138 bytes, 64 ins)  [Stan: func_080CAE60 @ 080CAE60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA670
	.type func_080CA670, %function
func_080CA670:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sl, r0
	mov	r8, r1
	adds	r5, r2, #0
	mov	sb, r3
	ldr	r6, [sp, #0x34]
	ldr	r4, [sp, #0x38]
	ldr	r7, [sp, #0x3c]
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	movs	r0, #0x20
	bl	func_080005D4
	str	r6, [sp]
	str	r4, [sp, #4]
	str	r7, [sp, #8]
	mov	r1, r8
	adds	r2, r5, #0
	mov	r3, sb
	bl	func_0804E880
	adds	r4, r0, #0
	mov	r1, sl
	ldr	r0, [r1, #8]
	str	r0, [sp, #0x10]
	movs	r0, #0xc
	bl	func_080CFA7C
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080CA6C4
	movs	r0, #0xc
	bl	func_080D3378
	adds	r2, r0, #0
.L080CA6C4:
	adds	r0, r2, #0
	adds	r0, #8
	cmp	r0, #0
	beq	.L080CA6CE
	str	r4, [r2, #8]
.L080CA6CE:
	ldr	r0, [sp, #0x10]
	ldr	r1, [r0, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
	str	r2, [r1]
	str	r2, [r0, #4]
	str	r2, [sp, #0xc]
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CA670, .-func_080CA670

@ ------------------------------------------------------------
@ func_080CA6FC  @ ROM 0x0CA6FC  (126 bytes, 58 ins)  [Stan: func_080CAEEC @ 080CAEEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA6FC
	.type func_080CA6FC, %function
func_080CA6FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	mov	r8, r1
	mov	sb, r2
	adds	r5, r3, #0
	ldr	r4, [sp, #0x2c]
	ldr	r6, [sp, #0x30]
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	movs	r0, #0x1c
	bl	func_080005D4
	str	r4, [sp]
	str	r6, [sp, #4]
	mov	r1, r8
	mov	r2, sb
	adds	r3, r5, #0
	bl	func_0804EC10
	adds	r4, r0, #0
	ldr	r0, [r7, #8]
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080CFA7C
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080CA748
	movs	r0, #0xc
	bl	func_080D3378
	adds	r2, r0, #0
.L080CA748:
	adds	r0, r2, #0
	adds	r0, #8
	cmp	r0, #0
	beq	.L080CA752
	str	r4, [r2, #8]
.L080CA752:
	ldr	r0, [sp, #0xc]
	ldr	r1, [r0, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
	str	r2, [r1]
	str	r2, [r0, #4]
	str	r2, [sp, #8]
	ldr	r0, [r7]
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	add	sp, #0x10
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CA6FC, .-func_080CA6FC

@ ------------------------------------------------------------
@ func_080CA77C  @ ROM 0x0CA77C  (88 bytes, 42 ins)  [Stan: func_080CAF6C @ 080CAF6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA77C
	.type func_080CA77C, %function
func_080CA77C:
	push	{r4, lr}
	sub	sp, #0x10
	ldr	r0, [r0, #8]
	ldr	r1, [r0]
	str	r1, [sp]
	str	r0, [sp, #4]
	b	.L080CA7C2
.L080CA78A:
	ldr	r2, [sp]
	ldr	r3, [r2, #8]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080CA7BA
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [sp]
	str	r0, [sp, #0xc]
	ldr	r4, [r0]
	ldr	r1, [r0, #4]
	str	r4, [r1]
	str	r1, [r4, #4]
	bl	func_080CFAE4
	str	r4, [sp, #8]
	str	r4, [sp]
	b	.L080CA7BE
.L080CA7BA:
	ldr	r0, [r2]
	str	r0, [sp]
.L080CA7BE:
	ldr	r1, [sp]
	ldr	r0, [sp, #4]
.L080CA7C2:
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080CA78A
	add	sp, #0x10
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080CA77C, .-func_080CA77C

@ ------------------------------------------------------------
@ func_080CA7D4  @ ROM 0x0CA7D4  (200 bytes, 95 ins)  [Stan: func_080CAFC4 @ 080CAFC4]
@   refs: 0x080E79EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA7D4
	.type func_080CA7D4, %function
func_080CA7D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r5, r0, #0
	mov	sb, r1
	adds	r1, r2, #0
	mov	sl, r3
	add	r0, sp, #0x38
	ldrb	r0, [r0]
	mov	r8, r0
	adds	r0, r5, #0
	bl	func_080CA5C4
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [pc, #0xa0]
	str	r0, [r1]
	mov	r0, sp
	bl	func_080CA480
	movs	r1, #0x85
	lsls	r1, r1, #2
	adds	r1, r5, r1
	str	r1, [sp, #0xc]
	mov	ip, sl
	mov	r4, sp
	str	r4, [sp, #0x10]
	movs	r0, #0
	str	r0, [r1]
	mov	r6, sl
	cmp	r6, #8
	bhi	.L080CA842
	mov	r3, sl
	movs	r7, #0x86
	lsls	r7, r7, #2
	adds	r2, r5, r7
	cmp	r6, #0
	beq	.L080CA83C
.L080CA828:
	cmp	r2, #0
	beq	.L080CA834
	adds	r1, r2, #0
	ldr	r0, [sp, #0x10]
	ldm	r0!, {r4, r6, r7}
	stm	r1!, {r4, r6, r7}
.L080CA834:
	subs	r3, #1
	adds	r2, #0xc
	cmp	r3, #0
	bne	.L080CA828
.L080CA83C:
	mov	r0, ip
	ldr	r1, [sp, #0xc]
	str	r0, [r1]
.L080CA842:
	movs	r4, #0x9e
	lsls	r4, r4, #2
	adds	r0, r5, r4
	mov	r6, sb
	str	r6, [r0]
	movs	r7, #0x9f
	lsls	r7, r7, #2
	adds	r0, r5, r7
	mov	r1, r8
	strb	r1, [r0]
	adds	r4, #8
	adds	r0, r5, r4
	bl	func_080CA480
	adds	r7, #0x10
	adds	r6, r5, r7
	ldr	r0, [sp, #0x34]
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #8
	bls	.L080CA870
	movs	r4, #8
.L080CA870:
	adds	r0, r6, #0
	ldr	r1, [sp, #0x34]
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	movs	r1, #0
	strb	r1, [r0]
	movs	r1, #0xa6
	lsls	r1, r1, #2
	adds	r0, r5, r1
	mov	r4, sl
	str	r4, [r0]
	adds	r0, r5, #0
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E79EC
	.size func_080CA7D4, .-func_080CA7D4

@ ------------------------------------------------------------
@ func_080CA8A0  @ ROM 0x0CA8A0  (594 bytes, 270 ins)  [Stan: func_080CB090 @ 080CB090]
@   refs: 0x08118A44, 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CA8A0
	.type func_080CA8A0, %function
func_080CA8A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x38
	mov	r8, r0
	ldr	r6, [pc, #0x138]
	ldr	r5, [pc, #0x138]
	movs	r4, #0x13
.L080CA8B4:
	ldr	r0, [pc, #0x138]
	adds	r1, r5, #0
	movs	r2, #0x1c
	bl	func_08008EC0
	ldr	r0, [pc, #0x134]
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_08008EC0
	adds	r6, #0x40
	adds	r5, #0x40
	subs	r4, #1
	cmp	r4, #0
	bge	.L080CA8B4
	ldr	r0, [pc, #0x124]
	ldr	r0, [r0]
	str	r0, [sp, #0x1c]
	movs	r0, #0x9f
	lsls	r0, r0, #2
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080CA90A
	add	r0, sp, #0x1c
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0xfc]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	mov	r0, r8
	movs	r2, #0x1c
	movs	r3, #2
	bl	func_080CA670
.L080CA90A:
	movs	r4, #0
	movs	r0, #0x85
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	cmp	r4, r0
	bhs	.L080CA956
	add	r5, sp, #0x1c
.L080CA91A:
	lsls	r0, r4, #2
	ldr	r1, [pc, #0xdc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #0x1c]
	ldrb	r1, [r5, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r5]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0xbc]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	mov	r0, r8
	movs	r2, #0x1c
	movs	r3, #2
	bl	func_080CA670
	adds	r4, #1
	movs	r0, #0x85
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	cmp	r4, r0
	blo	.L080CA91A
.L080CA956:
	movs	r7, #0xa3
	lsls	r7, r7, #2
	add	r7, r8
	movs	r1, #0
	ldrb	r0, [r7]
	cmp	r0, #0
	bne	.L080CA966
	movs	r1, #1
.L080CA966:
	mov	sb, r1
	cmp	r1, #0
	beq	.L080CA96E
	b	.L080CAAE2
.L080CA96E:
	add	r0, sp, #0x20
	movs	r5, #8
	movs	r6, #2
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x20]
	mov	r4, r8
	adds	r4, #0x10
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	adds	r0, r7, #0
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x40
	subs	r2, r2, r0
	add	r0, sp, #0x24
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x24]
	str	r7, [sp]
	mov	r3, sb
	str	r3, [sp, #4]
	movs	r5, #1
	str	r5, [sp, #8]
	adds	r1, r4, #0
	movs	r3, #0
	bl	func_0804E780
	movs	r3, #0x80
	lsls	r3, r3, #2
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r6, [r0]
	add	r0, sp, #0xc
	adds	r1, r4, #0
	ldr	r2, [pc, #0x40]
	bl	func_08008F14
	add	r7, sp, #0xc
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CAA04
	cmp	r1, #0
	beq	.L080CA9DE
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CA9DE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CAACA
	.word	0xF0000000
	.word	0xF8000600
	.word	0x00030600
	.word	0x03FF0003
	.word	0x8A4403FF
	.word	0x8A480811
	.word	0x0B000811
	.byte	0x00
	.byte	0x06
.L080CAA04:
	str	r1, [sp, #0x30]
	movs	r5, #1
	str	r5, [sp, #0x2c]
	ldr	r1, [r6]
	ldr	r7, [sp, #0x30]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r2, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080CAA1E
	adds	r0, r2, #0
.L080CAA1E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CAA3E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CAA3A
	mov	r0, sb
	bl	func_080D3378
.L080CAA3A:
	ldr	r1, [r6]
	b	.L080CAA42
.L080CAA3E:
	movs	r0, #0
	mov	sb, r0
.L080CAA42:
	adds	r5, r0, #0
	str	r5, [sp, #0x34]
	adds	r2, r1, #0
	adds	r3, r5, #0
	b	.L080CAA60
.L080CAA4C:
	cmp	r3, #0
	beq	.L080CAA5C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAA5C:
	adds	r2, #0x10
	adds	r3, #0x10
.L080CAA60:
	ldr	r0, [sp, #0x30]
	cmp	r2, r0
	bne	.L080CAA4C
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080CAA82
	cmp	r5, #0
	beq	.L080CAA7E
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAA7E:
	adds	r5, #0x10
	b	.L080CAAA4
.L080CAA82:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CAAA2
.L080CAA8A:
	cmp	r2, #0
	beq	.L080CAA9A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAA9A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CAA8A
.L080CAAA2:
	adds	r5, r2, #0
.L080CAAA4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CAAB4
.L080CAAAE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CAAAE
.L080CAAB4:
	cmp	r1, #0
	beq	.L080CAABE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CAABE:
	ldr	r0, [sp, #0x34]
	add	r0, sb
	ldr	r7, [sp, #0x34]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CAACA:
	ldr	r1, [pc, #0x28]
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	mov	r0, r8
	movs	r2, #0x58
	movs	r3, #8
	bl	func_080CA670
.L080CAAE2:
	add	sp, #0x38
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600F00C
	.size func_080CA8A0, .-func_080CA8A0

@ ------------------------------------------------------------
@ func_080CAAF8  @ ROM 0x0CAAF8  (20 bytes, 10 ins)  [Stan: func_080CB2E8 @ 080CB2E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CAAF8
	.type func_080CAAF8, %function
func_080CAAF8:
	adds	r2, r0, #0
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r0, r2
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	bx	lr
	movs	r0, r0
	.size func_080CAAF8, .-func_080CAAF8

@ ------------------------------------------------------------
@ func_080CAB0C  @ ROM 0x0CAB0C  (8 bytes, 4 ins)  [Stan: func_080CB2FC @ 080CB2FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CAB0C
	.type func_080CAB0C, %function
func_080CAB0C:
	movs	r1, #0xa0
	lsls	r1, r1, #2
	adds	r0, r0, r1
	bx	lr
	.size func_080CAB0C, .-func_080CAB0C

@ ------------------------------------------------------------
@ func_080CAB14  @ ROM 0x0CAB14  (808 bytes, 388 ins)  [Stan: func_080CB304 @ 080CB304]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CAB14
	.type func_080CAB14, %function
func_080CAB14:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	str	r0, [sp, #0x30]
	str	r1, [sp, #0x48]
	adds	r1, r2, #0
	adds	r2, r3, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	ldr	r0, [sp, #0x48]
	lsls	r7, r0, #1
	adds	r4, r7, r0
	lsls	r4, r4, #2
	ldr	r3, [sp, #0x30]
	adds	r4, r4, r3
	movs	r6, #0x86
	lsls	r6, r6, #2
	adds	r4, r4, r6
	adds	r0, r4, #0
	ldr	r3, [sp, #0x70]
	bl	func_080CA528
	ldr	r1, [r4, #4]
	ldr	r2, [sp, #0x30]
	movs	r3, #0x9e
	lsls	r3, r3, #2
	adds	r0, r2, r3
	ldr	r5, [r0]
	ldr	r4, [sp, #0x48]
	lsls	r2, r4, #7
	ldr	r6, [pc, #0x48]
	adds	r2, r2, r6
	add	r0, sp, #0xc
	movs	r3, #0x80
	bl	func_08008F14
	add	r0, sp, #0xc
	mov	sl, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CABA4
	cmp	r1, #0
	beq	.L080CAB7E
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAB7E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	str	r7, [sp, #0x38]
	ldr	r6, [sp, #0x48]
	lsls	r6, r6, #5
	str	r6, [sp, #0x44]
	ldr	r7, [sp, #0x48]
	lsls	r7, r7, #2
	str	r7, [sp, #0x3c]
	mov	r0, sp
	adds	r0, #0x2c
	str	r0, [sp, #0x40]
	ldr	r1, [sp, #0x48]
	adds	r1, #3
	str	r1, [sp, #0x34]
	b	.L080CAC92
	.word	0x06000680
.L080CABA4:
	str	r1, [sp, #0x4c]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r5]
	ldr	r2, [sp, #0x4c]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CABBE
	adds	r0, r2, #0
.L080CABBE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CABDE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CABDA
	mov	r0, sb
	bl	func_080D3378
.L080CABDA:
	ldr	r1, [r5]
	b	.L080CABE2
.L080CABDE:
	movs	r0, #0
	mov	sb, r0
.L080CABE2:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	r3, r8
	ldr	r4, [sp, #0x48]
	lsls	r4, r4, #1
	str	r4, [sp, #0x38]
	ldr	r6, [sp, #0x48]
	lsls	r6, r6, #5
	str	r6, [sp, #0x44]
	ldr	r7, [sp, #0x48]
	lsls	r7, r7, #2
	str	r7, [sp, #0x3c]
	mov	r0, sp
	adds	r0, #0x2c
	str	r0, [sp, #0x40]
	ldr	r1, [sp, #0x48]
	adds	r1, #3
	str	r1, [sp, #0x34]
	ldr	r4, [sp, #0x4c]
	cmp	r2, r4
	beq	.L080CAC28
.L080CAC0E:
	cmp	r3, #0
	beq	.L080CAC1E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAC1E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x4c]
	cmp	r2, r6
	bne	.L080CAC0E
.L080CAC28:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CAC44
	cmp	r4, #0
	beq	.L080CAC40
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAC40:
	adds	r4, #0x10
	b	.L080CAC6C
.L080CAC44:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080CAC6A
.L080CAC4C:
	cmp	r2, #0
	beq	.L080CAC5C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAC5C:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L080CAC4C
.L080CAC6A:
	adds	r4, r2, #0
.L080CAC6C:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CAC7C
.L080CAC76:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CAC76
.L080CAC7C:
	cmp	r1, #0
	beq	.L080CAC86
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CAC86:
	mov	r0, sb
	add	r0, r8
	mov	r2, r8
	str	r2, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CAC92:
	ldr	r3, [sp, #0x38]
	ldr	r4, [sp, #0x48]
	adds	r0, r3, r4
	lsls	r0, r0, #2
	ldr	r6, [sp, #0x30]
	adds	r0, r0, r6
	movs	r7, #0x86
	lsls	r7, r7, #2
	adds	r0, r0, r7
	ldr	r1, [r0, #8]
	movs	r2, #0x9e
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldr	r5, [r0]
	ldr	r3, [sp, #0x44]
	ldr	r4, [pc, #0x2c]
	adds	r2, r3, r4
	add	r0, sp, #0xc
	movs	r3, #0x20
	bl	func_08008F14
	add	r6, sp, #0xc
	mov	sb, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CACE4
	cmp	r1, #0
	beq	.L080CACD8
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CACD8:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CADAA
	.word	0x05000060
.L080CACE4:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r5]
	mov	r4, sl
	subs	r0, r4, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CACFE
	adds	r0, r2, #0
.L080CACFE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CAD1E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CAD1A
	mov	r0, r8
	bl	func_080D3378
.L080CAD1A:
	ldr	r1, [r5]
	b	.L080CAD22
.L080CAD1E:
	movs	r0, #0
	mov	r8, r0
.L080CAD22:
	adds	r4, r0, #0
	str	r4, [sp, #0x4c]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080CAD46
.L080CAD2E:
	cmp	r3, #0
	beq	.L080CAD3E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAD3E:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CAD2E
.L080CAD46:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CAD62
	cmp	r4, #0
	beq	.L080CAD5E
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAD5E:
	adds	r4, #0x10
	b	.L080CAD84
.L080CAD62:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CAD82
.L080CAD6A:
	cmp	r2, #0
	beq	.L080CAD7A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAD7A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CAD6A
.L080CAD82:
	adds	r4, r2, #0
.L080CAD84:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CAD94
.L080CAD8E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CAD8E
.L080CAD94:
	cmp	r1, #0
	beq	.L080CAD9E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CAD9E:
	ldr	r0, [sp, #0x4c]
	add	r0, r8
	ldr	r1, [sp, #0x4c]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CADAA:
	ldr	r0, [pc, #0x90]
	ldr	r2, [sp, #0x3c]
	adds	r0, r2, r0
	ldr	r0, [r0]
	str	r0, [sp, #0x2c]
	ldr	r3, [sp, #0x40]
	ldrb	r1, [r3, #1]
	lsls	r1, r1, #6
	add	r4, sp, #0x2c
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x7c]
	adds	r0, r0, r2
	adds	r1, r1, r0
	ldr	r2, [sp, #0x3c]
	adds	r2, #0x34
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	movs	r0, #2
	str	r0, [sp]
	ldr	r6, [sp, #0x34]
	lsls	r0, r6, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp, #4]
	movs	r5, #0x20
	str	r5, [sp, #8]
	ldr	r0, [sp, #0x30]
	movs	r3, #2
	bl	func_080CA670
	ldr	r7, [sp, #0x40]
	ldrb	r1, [r7, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r4, #0
	str	r4, [sp, #4]
	str	r5, [sp, #8]
	ldr	r0, [sp, #0x30]
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	ldr	r3, [sp, #0x70]
	cmp	r3, #1
	bls	.L080CAE2C
	ldrb	r2, [r7, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r7]
	lsls	r0, r0, #1
	ldr	r6, [pc, #0x2c]
	adds	r0, r0, r6
	adds	r2, r2, r0
	str	r4, [sp]
	str	r5, [sp, #4]
	ldr	r0, [sp, #0x30]
	adds	r1, r3, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CAE2C:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0x0600F000
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CAB14, .-func_080CAB14

@ ------------------------------------------------------------
@ func_080CAE4C  @ ROM 0x0CAE4C  (764 bytes, 364 ins)  [Stan: func_080CB63C @ 080CB63C]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CAE4C
	.type func_080CAE4C, %function
func_080CAE4C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x4c
	str	r0, [sp, #0x30]
	adds	r5, r1, #0
	adds	r4, r2, #0
	str	r3, [sp, #0x34]
	lsls	r0, r5, #1
	adds	r0, r0, r5
	lsls	r0, r0, #2
	ldr	r1, [sp, #0x30]
	adds	r0, r0, r1
	movs	r2, #0x86
	lsls	r2, r2, #2
	adds	r0, r0, r2
	adds	r1, r4, #0
	adds	r2, r3, #0
	ldr	r3, [sp, #0x6c]
	bl	func_080CA5B0
	ldr	r3, [sp, #0x30]
	movs	r6, #0x9e
	lsls	r6, r6, #2
	adds	r0, r3, r6
	ldr	r6, [r0]
	lsls	r2, r5, #7
	ldr	r7, [pc, #0x44]
	adds	r2, r2, r7
	add	r0, sp, #0xc
	adds	r1, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r0, sp, #0xc
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CAED0
	cmp	r1, #0
	beq	.L080CAEB0
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAEB0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	lsls	r6, r5, #5
	str	r6, [sp, #0x44]
	lsls	r7, r5, #2
	str	r7, [sp, #0x3c]
	mov	r0, sp
	adds	r0, #0x2c
	str	r0, [sp, #0x40]
	adds	r5, #3
	str	r5, [sp, #0x38]
	b	.L080CAFAC
	.word	0x06800000
	.byte	0x00
	.byte	0x06
.L080CAED0:
	str	r1, [sp, #0x48]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r6]
	ldr	r2, [sp, #0x48]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CAEEA
	adds	r0, r2, #0
.L080CAEEA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CAF0A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CAF06
	mov	r0, sb
	bl	func_080D3378
.L080CAF06:
	ldr	r1, [r6]
	b	.L080CAF0E
.L080CAF0A:
	movs	r0, #0
	mov	sb, r0
.L080CAF0E:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	r3, r8
	lsls	r4, r5, #5
	str	r4, [sp, #0x44]
	lsls	r7, r5, #2
	str	r7, [sp, #0x3c]
	mov	r0, sp
	adds	r0, #0x2c
	str	r0, [sp, #0x40]
	adds	r5, #3
	str	r5, [sp, #0x38]
	ldr	r1, [sp, #0x48]
	cmp	r2, r1
	beq	.L080CAF48
.L080CAF2E:
	cmp	r3, #0
	beq	.L080CAF3E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAF3E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x48]
	cmp	r2, r0
	bne	.L080CAF2E
.L080CAF48:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CAF64
	cmp	r4, #0
	beq	.L080CAF60
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAF60:
	adds	r4, #0x10
	b	.L080CAF86
.L080CAF64:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CAF84
.L080CAF6C:
	cmp	r2, #0
	beq	.L080CAF7C
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAF7C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CAF6C
.L080CAF84:
	adds	r4, r2, #0
.L080CAF86:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CAF96
.L080CAF90:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CAF90
.L080CAF96:
	cmp	r1, #0
	beq	.L080CAFA0
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CAFA0:
	mov	r0, sb
	add	r0, r8
	mov	r7, r8
	str	r7, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L080CAFAC:
	ldr	r1, [sp, #0x30]
	movs	r2, #0x9e
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r5, [r0]
	ldr	r3, [sp, #0x44]
	ldr	r4, [pc, #0x30]
	adds	r2, r3, r4
	add	r0, sp, #0xc
	ldr	r1, [sp, #0x34]
	movs	r3, #0x20
	bl	func_08008F14
	add	r6, sp, #0xc
	mov	sb, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CAFF0
	cmp	r1, #0
	beq	.L080CAFE2
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CAFE2:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CB0B6
	.word	0x00600000
	.byte	0x00
	.byte	0x05
.L080CAFF0:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r5]
	mov	r4, sl
	subs	r0, r4, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CB00A
	adds	r0, r2, #0
.L080CB00A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CB02A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CB026
	mov	r0, r8
	bl	func_080D3378
.L080CB026:
	ldr	r1, [r5]
	b	.L080CB02E
.L080CB02A:
	movs	r0, #0
	mov	r8, r0
.L080CB02E:
	adds	r4, r0, #0
	str	r4, [sp, #0x48]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080CB052
.L080CB03A:
	cmp	r3, #0
	beq	.L080CB04A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB04A:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CB03A
.L080CB052:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CB06E
	cmp	r4, #0
	beq	.L080CB06A
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB06A:
	adds	r4, #0x10
	b	.L080CB090
.L080CB06E:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CB08E
.L080CB076:
	cmp	r2, #0
	beq	.L080CB086
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB086:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CB076
.L080CB08E:
	adds	r4, r2, #0
.L080CB090:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CB0A0
.L080CB09A:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CB09A
.L080CB0A0:
	cmp	r1, #0
	beq	.L080CB0AA
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CB0AA:
	ldr	r0, [sp, #0x48]
	add	r0, r8
	ldr	r1, [sp, #0x48]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CB0B6:
	ldr	r0, [pc, #0x90]
	ldr	r2, [sp, #0x3c]
	adds	r0, r2, r0
	ldr	r0, [r0]
	str	r0, [sp, #0x2c]
	ldr	r3, [sp, #0x40]
	ldrb	r1, [r3, #1]
	lsls	r1, r1, #6
	add	r4, sp, #0x2c
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x7c]
	adds	r0, r0, r2
	adds	r1, r1, r0
	ldr	r2, [sp, #0x3c]
	adds	r2, #0x34
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	movs	r0, #2
	str	r0, [sp]
	ldr	r5, [sp, #0x38]
	lsls	r0, r5, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp, #4]
	movs	r5, #0x20
	str	r5, [sp, #8]
	ldr	r0, [sp, #0x30]
	movs	r3, #2
	bl	func_080CA670
	ldr	r6, [sp, #0x40]
	ldrb	r1, [r6, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r7, [pc, #0x50]
	adds	r0, r0, r7
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r4, #0
	str	r4, [sp, #4]
	str	r5, [sp, #8]
	ldr	r0, [sp, #0x30]
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	ldr	r0, [sp, #0x6c]
	cmp	r0, #1
	bls	.L080CB138
	ldrb	r2, [r6, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r6]
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	adds	r2, r2, r0
	str	r4, [sp]
	str	r5, [sp, #4]
	ldr	r0, [sp, #0x30]
	ldr	r1, [sp, #0x6c]
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CB138:
	add	sp, #0x4c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0x0600F000
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CAE4C, .-func_080CAE4C

@ ------------------------------------------------------------
@ func_080CB158  @ ROM 0x0CB158  (134 bytes, 64 ins)  [Stan: func_080CB948 @ 080CB948]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB158
	.type func_080CB158, %function
func_080CB158:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, r0, r6
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_080CA520
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x60]
	adds	r4, r4, r0
	ldr	r0, [r4]
	str	r0, [sp, #0xc]
	add	r4, sp, #0xc
	ldrb	r1, [r4, #1]
	lsls	r1, r1, #6
	adds	r0, r4, #0
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	mov	r8, r0
	str	r0, [sp, #4]
	movs	r7, #0x20
	str	r7, [sp, #8]
	adds	r0, r6, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	cmp	r5, #1
	bls	.L080CB1D2
	ldrb	r2, [r4, #1]
	lsls	r2, r2, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	adds	r2, r2, r0
	mov	r0, r8
	str	r0, [sp]
	str	r7, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CB1D2:
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CB158, .-func_080CB158

@ ------------------------------------------------------------
@ func_080CB1EC  @ ROM 0x0CB1EC  (120 bytes, 57 ins)  [Stan: func_080CB9DC @ 080CB9DC]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB1EC
	.type func_080CB1EC, %function
func_080CB1EC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r1, #0xa0
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, #0
	bl	func_080CA520
	ldr	r0, [pc, #0x5c]
	ldr	r0, [r0]
	str	r0, [sp, #0xc]
	add	r6, sp, #0xc
	ldrb	r1, [r6, #1]
	lsls	r1, r1, #6
	adds	r0, r6, #0
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	mov	r8, r0
	str	r0, [sp, #4]
	movs	r7, #0x20
	str	r7, [sp, #8]
	adds	r0, r4, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	cmp	r5, #1
	bls	.L080CB258
	ldrb	r2, [r6, #1]
	lsls	r2, r2, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	adds	r2, r2, r0
	mov	r0, r8
	str	r0, [sp]
	str	r7, [sp, #4]
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CB258:
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CB1EC, .-func_080CB1EC

@ ------------------------------------------------------------
@ func_080CB270  @ ROM 0x0CB270  (130 bytes, 62 ins)  [Stan: func_080CBA60 @ 080CBA60]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB270
	.type func_080CB270, %function
func_080CB270:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r4, r1, #0
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, r0, r5
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	bl	func_080CA5B8
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x60]
	adds	r4, r4, r0
	ldr	r0, [r4]
	str	r0, [sp, #0xc]
	add	r2, sp, #0xc
	mov	r8, r2
	ldrb	r1, [r2, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	movs	r4, #0x20
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	mov	r0, r8
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x2c]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r5, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0x0600F000
	.word	0x0600F080
	.size func_080CB270, .-func_080CB270

@ ------------------------------------------------------------
@ func_080CB300  @ ROM 0x0CB300  (722 bytes, 342 ins)  [Stan: func_080CBAF0 @ 080CBAF0]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB300
	.type func_080CB300, %function
func_080CB300:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	mov	sl, r0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	movs	r4, #0xa0
	lsls	r4, r4, #2
	add	r4, sl
	adds	r0, r4, #0
	bl	func_080CA528
	ldr	r1, [r4, #4]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r5, [r0]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r0, sp, #0xc
	mov	sb, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CB360
	cmp	r1, #0
	beq	.L080CB34E
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB34E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r6, sp
	adds	r6, #0x2c
	str	r6, [sp, #0x30]
	b	.L080CB430
	.word	0x06000600
.L080CB360:
	str	r1, [sp, #0x34]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r5]
	ldr	r7, [sp, #0x34]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CB37A
	adds	r0, r2, #0
.L080CB37A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CB39A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CB396
	mov	r0, r8
	bl	func_080D3378
.L080CB396:
	ldr	r1, [r5]
	b	.L080CB39E
.L080CB39A:
	movs	r0, #0
	mov	r8, r0
.L080CB39E:
	adds	r4, r0, #0
	str	r4, [sp, #0x38]
	adds	r2, r1, #0
	adds	r3, r4, #0
	mov	r0, sp
	adds	r0, #0x2c
	str	r0, [sp, #0x30]
	ldr	r1, [sp, #0x34]
	cmp	r2, r1
	beq	.L080CB3CC
.L080CB3B2:
	cmp	r3, #0
	beq	.L080CB3C2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB3C2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x34]
	cmp	r2, r0
	bne	.L080CB3B2
.L080CB3CC:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CB3E8
	cmp	r4, #0
	beq	.L080CB3E4
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB3E4:
	adds	r4, #0x10
	b	.L080CB40A
.L080CB3E8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CB408
.L080CB3F0:
	cmp	r2, #0
	beq	.L080CB400
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB400:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CB3F0
.L080CB408:
	adds	r4, r2, #0
.L080CB40A:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CB41A
.L080CB414:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CB414
.L080CB41A:
	cmp	r1, #0
	beq	.L080CB424
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CB424:
	ldr	r0, [sp, #0x38]
	add	r0, r8
	ldr	r7, [sp, #0x38]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CB430:
	movs	r0, #0xa0
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #8]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r5, [r0]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	add	r0, sp, #0xc
	mov	sb, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CB474
	cmp	r1, #0
	beq	.L080CB466
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB466:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CB53E
	.word	0x00400000
	.byte	0x00
	.byte	0x05
.L080CB474:
	str	r1, [sp, #0x34]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r5]
	ldr	r6, [sp, #0x34]
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CB48E
	adds	r0, r2, #0
.L080CB48E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CB4AE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CB4AA
	mov	r0, r8
	bl	func_080D3378
.L080CB4AA:
	ldr	r1, [r5]
	b	.L080CB4B2
.L080CB4AE:
	movs	r0, #0
	mov	r8, r0
.L080CB4B2:
	adds	r4, r0, #0
	str	r4, [sp, #0x38]
	adds	r2, r1, #0
	adds	r3, r4, #0
	ldr	r7, [sp, #0x34]
	cmp	r2, r7
	beq	.L080CB4DA
.L080CB4C0:
	cmp	r3, #0
	beq	.L080CB4D0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB4D0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x34]
	cmp	r2, r0
	bne	.L080CB4C0
.L080CB4DA:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CB4F6
	cmp	r4, #0
	beq	.L080CB4F2
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB4F2:
	adds	r4, #0x10
	b	.L080CB518
.L080CB4F6:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CB516
.L080CB4FE:
	cmp	r2, #0
	beq	.L080CB50E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB50E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CB4FE
.L080CB516:
	adds	r4, r2, #0
.L080CB518:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CB528
.L080CB522:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CB522
.L080CB528:
	cmp	r1, #0
	beq	.L080CB532
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CB532:
	ldr	r0, [sp, #0x38]
	add	r0, r8
	ldr	r7, [sp, #0x38]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CB53E:
	ldr	r0, [pc, #0x94]
	ldr	r0, [r0]
	str	r0, [sp, #0x2c]
	ldr	r0, [sp, #0x30]
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	add	r4, sp, #0x2c
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x84]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	str	r0, [sp, #4]
	movs	r5, #0x20
	str	r5, [sp, #8]
	mov	r0, sl
	movs	r2, #0x30
	movs	r3, #2
	bl	func_080CA670
	ldr	r2, [sp, #0x30]
	ldrb	r1, [r2, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x64]
	adds	r0, r0, r3
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	str	r5, [sp, #8]
	mov	r0, sl
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	movs	r4, #0xa0
	lsls	r4, r4, #2
	add	r4, sl
	adds	r0, r4, #0
	bl	func_080CA524
	cmp	r0, #1
	bls	.L080CB5C2
	adds	r0, r4, #0
	bl	func_080CA524
	adds	r1, r0, #0
	ldr	r4, [sp, #0x30]
	ldrb	r2, [r4, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r7, [pc, #0x2c]
	adds	r0, r0, r7
	adds	r2, r2, r0
	str	r6, [sp]
	str	r5, [sp, #4]
	mov	r0, sl
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CB5C2:
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0x0600F000
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CB300, .-func_080CB300

@ ------------------------------------------------------------
@ func_080CB5E4  @ ROM 0x0CB5E4  (718 bytes, 340 ins)  [Stan: func_080CBDD4 @ 080CBDD4]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB5E4
	.type func_080CB5E4, %function
func_080CB5E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	mov	sl, r0
	movs	r4, #0xa0
	lsls	r4, r4, #2
	add	r4, sl
	adds	r0, r4, #0
	bl	func_080CA5B0
	ldr	r1, [r4, #4]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r5, [r0]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x30]
	movs	r3, #0x80
	bl	func_08008F14
	add	r0, sp, #0xc
	mov	sb, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CB640
	cmp	r1, #0
	beq	.L080CB62E
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB62E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r6, sp
	adds	r6, #0x2c
	str	r6, [sp, #0x30]
	b	.L080CB710
	.word	0x06000600
.L080CB640:
	str	r1, [sp, #0x34]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r5]
	ldr	r7, [sp, #0x34]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CB65A
	adds	r0, r2, #0
.L080CB65A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CB67A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CB676
	mov	r0, r8
	bl	func_080D3378
.L080CB676:
	ldr	r1, [r5]
	b	.L080CB67E
.L080CB67A:
	movs	r0, #0
	mov	r8, r0
.L080CB67E:
	adds	r4, r0, #0
	str	r4, [sp, #0x38]
	adds	r2, r1, #0
	adds	r3, r4, #0
	mov	r0, sp
	adds	r0, #0x2c
	str	r0, [sp, #0x30]
	ldr	r1, [sp, #0x34]
	cmp	r2, r1
	beq	.L080CB6AC
.L080CB692:
	cmp	r3, #0
	beq	.L080CB6A2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB6A2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x34]
	cmp	r2, r0
	bne	.L080CB692
.L080CB6AC:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CB6C8
	cmp	r4, #0
	beq	.L080CB6C4
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB6C4:
	adds	r4, #0x10
	b	.L080CB6EA
.L080CB6C8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CB6E8
.L080CB6D0:
	cmp	r2, #0
	beq	.L080CB6E0
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB6E0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CB6D0
.L080CB6E8:
	adds	r4, r2, #0
.L080CB6EA:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CB6FA
.L080CB6F4:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CB6F4
.L080CB6FA:
	cmp	r1, #0
	beq	.L080CB704
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CB704:
	ldr	r0, [sp, #0x38]
	add	r0, r8
	ldr	r7, [sp, #0x38]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CB710:
	movs	r0, #0xa0
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #8]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r5, [r0]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	add	r0, sp, #0xc
	mov	sb, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CB754
	cmp	r1, #0
	beq	.L080CB746
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB746:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CB81E
	.word	0x00400000
	.byte	0x00
	.byte	0x05
.L080CB754:
	str	r1, [sp, #0x34]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r5]
	ldr	r6, [sp, #0x34]
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CB76E
	adds	r0, r2, #0
.L080CB76E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CB78E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CB78A
	mov	r0, r8
	bl	func_080D3378
.L080CB78A:
	ldr	r1, [r5]
	b	.L080CB792
.L080CB78E:
	movs	r0, #0
	mov	r8, r0
.L080CB792:
	adds	r4, r0, #0
	str	r4, [sp, #0x38]
	adds	r2, r1, #0
	adds	r3, r4, #0
	ldr	r7, [sp, #0x34]
	cmp	r2, r7
	beq	.L080CB7BA
.L080CB7A0:
	cmp	r3, #0
	beq	.L080CB7B0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB7B0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x34]
	cmp	r2, r0
	bne	.L080CB7A0
.L080CB7BA:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CB7D6
	cmp	r4, #0
	beq	.L080CB7D2
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB7D2:
	adds	r4, #0x10
	b	.L080CB7F8
.L080CB7D6:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CB7F6
.L080CB7DE:
	cmp	r2, #0
	beq	.L080CB7EE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CB7EE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CB7DE
.L080CB7F6:
	adds	r4, r2, #0
.L080CB7F8:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CB808
.L080CB802:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CB802
.L080CB808:
	cmp	r1, #0
	beq	.L080CB812
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CB812:
	ldr	r0, [sp, #0x38]
	add	r0, r8
	ldr	r7, [sp, #0x38]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CB81E:
	ldr	r0, [pc, #0x94]
	ldr	r0, [r0]
	str	r0, [sp, #0x2c]
	ldr	r0, [sp, #0x30]
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	add	r4, sp, #0x2c
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x84]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	str	r0, [sp, #4]
	movs	r5, #0x20
	str	r5, [sp, #8]
	mov	r0, sl
	movs	r2, #0x30
	movs	r3, #2
	bl	func_080CA670
	ldr	r2, [sp, #0x30]
	ldrb	r1, [r2, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x64]
	adds	r0, r0, r3
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	str	r5, [sp, #8]
	mov	r0, sl
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	movs	r4, #0xa0
	lsls	r4, r4, #2
	add	r4, sl
	adds	r0, r4, #0
	bl	func_080CA524
	cmp	r0, #1
	bls	.L080CB8A2
	adds	r0, r4, #0
	bl	func_080CA524
	adds	r1, r0, #0
	ldr	r4, [sp, #0x30]
	ldrb	r2, [r4, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r4]
	lsls	r0, r0, #1
	ldr	r7, [pc, #0x2c]
	adds	r0, r0, r7
	adds	r2, r2, r0
	str	r6, [sp]
	str	r5, [sp, #4]
	mov	r0, sl
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CB8A2:
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0x0600F000
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CB5E4, .-func_080CB5E4

@ ------------------------------------------------------------
@ func_080CB8C4  @ ROM 0x0CB8C4  (116 bytes, 55 ins)  [Stan: func_080CC0B4 @ 080CC0B4]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB8C4
	.type func_080CB8C4, %function
func_080CB8C4:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r1, #0xa0
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_080CA5B8
	ldr	r0, [pc, #0x5c]
	ldr	r0, [r0]
	str	r0, [sp, #0xc]
	add	r2, sp, #0xc
	mov	r8, r2
	ldrb	r1, [r2, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x4c]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	movs	r5, #0x20
	str	r5, [sp, #8]
	adds	r0, r4, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	mov	r0, r8
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x28]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r5, [sp, #8]
	adds	r0, r4, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0x0600F000
	.word	0x0600F080
	.size func_080CB8C4, .-func_080CB8C4

@ ------------------------------------------------------------
@ func_080CB944  @ ROM 0x0CB944  (12 bytes, 6 ins)  [Stan: func_080CC134 @ 080CC134]
@   refs: 0x08118A24
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB944
	.type func_080CB944, %function
func_080CB944:
	lsls	r2, r2, #2
	ldr	r1, [pc, #8]
	adds	r2, r2, r1
	ldr	r1, [r2]
	str	r1, [r0]
	bx	lr
	.word	0x08118A24
	.word	0x68094901
	.word	0x47706001
	.word	0x08118A20
	.word	0xF7FEB500
	.word	0xBC01FF0B
	.word	0x00004700
	.size func_080CB944, .-func_080CB944

@ ------------------------------------------------------------
@ func_080CB96C  @ ROM 0x0CB96C  (430 bytes, 198 ins)  [Stan: func_080CC15C @ 080CC15C]
@   refs: 0x080E79DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CB96C
	.type func_080CB96C, %function
func_080CB96C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	mov	sb, r1
	adds	r1, r2, #0
	str	r3, [sp, #0xc]
	add	r0, sp, #0x38
	ldrb	r0, [r0]
	mov	sl, r0
	adds	r0, r7, #0
	bl	func_080CA5C4
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [pc, #0x188]
	str	r0, [r1]
	mov	r0, sp
	bl	func_080CA480
	movs	r1, #0x85
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	ip, r1
	ldr	r4, [sp, #0xc]
	mov	r8, r4
	mov	r5, sp
	str	r5, [sp, #0x10]
	movs	r0, #0
	str	r0, [r1]
	cmp	r4, #8
	bhi	.L080CB9DA
	ldr	r3, [sp, #0xc]
	movs	r6, #0x86
	lsls	r6, r6, #2
	adds	r2, r7, r6
	cmp	r4, #0
	beq	.L080CB9D4
.L080CB9C0:
	cmp	r2, #0
	beq	.L080CB9CC
	adds	r1, r2, #0
	ldr	r0, [sp, #0x10]
	ldm	r0!, {r4, r5, r6}
	stm	r1!, {r4, r5, r6}
.L080CB9CC:
	subs	r3, #1
	adds	r2, #0xc
	cmp	r3, #0
	bne	.L080CB9C0
.L080CB9D4:
	mov	r0, r8
	mov	r1, ip
	str	r0, [r1]
.L080CB9DA:
	movs	r4, #0x9e
	lsls	r4, r4, #2
	adds	r0, r7, r4
	mov	r5, sb
	str	r5, [r0]
	movs	r6, #0x9f
	lsls	r6, r6, #2
	adds	r0, r7, r6
	movs	r1, #0
	mov	r8, r1
	mov	r4, sl
	strb	r4, [r0]
	movs	r5, #0xa0
	lsls	r5, r5, #2
	adds	r0, r7, r5
	bl	func_080CA480
	adds	r6, #0x10
	adds	r5, r7, r6
	ldr	r0, [sp, #0x34]
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #8
	bls	.L080CBA0E
	movs	r4, #8
.L080CBA0E:
	adds	r0, r5, #0
	ldr	r1, [sp, #0x34]
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r5, r4
	mov	r1, r8
	strb	r1, [r0]
	movs	r4, #0xa6
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r5, [sp, #0xc]
	str	r5, [r0]
	movs	r6, #0xa7
	lsls	r6, r6, #2
	adds	r4, r7, r6
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r0, r8
	str	r0, [r4, #4]
	movs	r1, #0xa9
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	mov	r5, r8
	str	r5, [r4, #4]
	adds	r6, #0x10
	adds	r4, r7, r6
	movs	r5, #7
	movs	r0, #0
	mov	r8, r0
	movs	r6, #1
	rsbs	r6, r6, #0
.L080CBA56:
	adds	r0, r4, #0
	bl	func_0800787C
	mov	r1, r8
	str	r1, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L080CBA56
	movs	r5, #0xbb
	lsls	r5, r5, #2
	adds	r4, r7, r5
	movs	r5, #7
	movs	r6, #0
	mov	r8, r6
	subs	r6, #1
.L080CBA76:
	adds	r0, r4, #0
	bl	func_08007130
	mov	r0, r8
	str	r0, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r6
	bne	.L080CBA76
	movs	r1, #0
	mov	r8, r1
	movs	r4, #0xac
	lsls	r4, r4, #2
	adds	r6, r7, r4
.L080CBA92:
	mov	r0, r8
	lsls	r5, r0, #3
	adds	r4, r5, r7
	movs	r1, #0xab
	lsls	r1, r1, #2
	adds	r4, r4, r1
	ldr	r1, [r6]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r6]
	adds	r5, r5, r7
	movs	r4, #0xbb
	lsls	r4, r4, #2
	adds	r5, r5, r4
	ldr	r1, [r6, #0x40]
	adds	r0, r5, #0
	bl	func_080073E8
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r6, #0x40]
	adds	r6, #8
	movs	r5, #1
	add	r8, r5
	mov	r0, r8
	cmp	r0, #7
	bls	.L080CBA92
	mov	r1, sl
	cmp	r1, #0
	beq	.L080CBB08
	movs	r5, #0xa7
	lsls	r5, r5, #2
	adds	r4, r7, r5
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r4, r7, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
.L080CBB08:
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E79DC
	.size func_080CB96C, .-func_080CB96C

@ ------------------------------------------------------------
@ func_080CBB20  @ ROM 0x0CBB20  (630 bytes, 284 ins)  [Stan: func_080CC310 @ 080CC310]
@   refs: 0x08118A44, 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CBB20
	.type func_080CBB20, %function
func_080CBB20:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x38
	mov	r8, r0
	ldr	r6, [pc, #0x154]
	ldr	r5, [pc, #0x154]
	movs	r4, #0x13
.L080CBB34:
	ldr	r0, [pc, #0x154]
	adds	r1, r5, #0
	movs	r2, #0x1c
	bl	func_08008EC0
	ldr	r0, [pc, #0x150]
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_08008EC0
	adds	r6, #0x40
	adds	r5, #0x40
	subs	r4, #1
	cmp	r4, #0
	bge	.L080CBB34
	ldr	r0, [pc, #0x140]
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x138]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x1c]
	movs	r0, #0x9f
	lsls	r0, r0, #2
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080CBB98
	add	r0, sp, #0x1c
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x11c]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	mov	r0, r8
	movs	r2, #0x1c
	movs	r3, #2
	bl	func_080CA670
.L080CBB98:
	movs	r4, #0
	movs	r0, #0x85
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	cmp	r4, r0
	bhs	.L080CBBF2
	add	r5, sp, #0x1c
.L080CBBA8:
	lsls	r0, r4, #2
	ldr	r1, [pc, #0xf4]
	adds	r0, r0, r1
	ldr	r2, [r0]
	adds	r1, r2, #0
	adds	r1, #0xf
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r0, [pc, #0xdc]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp, #0x1c]
	ldrb	r1, [r5, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r5]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0xd0]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	mov	r0, r8
	movs	r2, #0x1c
	movs	r3, #2
	bl	func_080CA670
	adds	r4, #1
	movs	r0, #0x85
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	cmp	r4, r0
	blo	.L080CBBA8
.L080CBBF2:
	movs	r7, #0xa3
	lsls	r7, r7, #2
	add	r7, r8
	movs	r1, #0
	ldrb	r0, [r7]
	cmp	r0, #0
	bne	.L080CBC02
	movs	r1, #1
.L080CBC02:
	mov	sb, r1
	cmp	r1, #0
	beq	.L080CBC0A
	b	.L080CBD86
.L080CBC0A:
	add	r0, sp, #0x20
	movs	r5, #8
	movs	r6, #2
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x20]
	mov	r4, r8
	adds	r4, #0x10
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	adds	r0, r7, #0
	bl	func_080D3330
	lsls	r0, r0, #3
	movs	r2, #0x40
	subs	r2, r2, r0
	add	r0, sp, #0x24
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x24]
	str	r7, [sp]
	mov	r3, sb
	str	r3, [sp, #4]
	movs	r5, #1
	str	r5, [sp, #8]
	adds	r1, r4, #0
	movs	r3, #0
	bl	func_0804E780
	movs	r3, #0x80
	lsls	r3, r3, #2
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r6, [r0]
	add	r0, sp, #0xc
	adds	r1, r4, #0
	ldr	r2, [pc, #0x48]
	bl	func_08008F14
	add	r7, sp, #0xc
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CBCA8
	cmp	r1, #0
	beq	.L080CBC7A
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CBC7A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CBD6E
	.word	0xF01E0000
	.word	0xF8220600
	.word	0x00030600
	.word	0x03FF0003
	.word	0x8A4403FF
	.word	0xFF000811
	.word	0xF800FFFF
	.word	0x8A480600
	.word	0x0D000811
	.byte	0x00
	.byte	0x06
.L080CBCA8:
	str	r1, [sp, #0x30]
	movs	r5, #1
	str	r5, [sp, #0x2c]
	ldr	r1, [r6]
	ldr	r7, [sp, #0x30]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r2, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080CBCC2
	adds	r0, r2, #0
.L080CBCC2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CBCE2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CBCDE
	mov	r0, sb
	bl	func_080D3378
.L080CBCDE:
	ldr	r1, [r6]
	b	.L080CBCE6
.L080CBCE2:
	movs	r0, #0
	mov	sb, r0
.L080CBCE6:
	adds	r5, r0, #0
	str	r5, [sp, #0x34]
	adds	r2, r1, #0
	adds	r3, r5, #0
	b	.L080CBD04
.L080CBCF0:
	cmp	r3, #0
	beq	.L080CBD00
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CBD00:
	adds	r2, #0x10
	adds	r3, #0x10
.L080CBD04:
	ldr	r0, [sp, #0x30]
	cmp	r2, r0
	bne	.L080CBCF0
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080CBD26
	cmp	r5, #0
	beq	.L080CBD22
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CBD22:
	adds	r5, #0x10
	b	.L080CBD48
.L080CBD26:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CBD46
.L080CBD2E:
	cmp	r2, #0
	beq	.L080CBD3E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CBD3E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CBD2E
.L080CBD46:
	adds	r5, r2, #0
.L080CBD48:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CBD58
.L080CBD52:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CBD52
.L080CBD58:
	cmp	r1, #0
	beq	.L080CBD62
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CBD62:
	ldr	r0, [sp, #0x34]
	add	r0, sb
	ldr	r7, [sp, #0x34]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CBD6E:
	ldr	r1, [pc, #0x28]
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	mov	r0, r8
	movs	r2, #0x68
	movs	r3, #8
	bl	func_080CA670
.L080CBD86:
	add	sp, #0x38
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600F02A
	.size func_080CBB20, .-func_080CBB20

@ ------------------------------------------------------------
@ func_080CBD9C  @ ROM 0x0CBD9C  (370 bytes, 178 ins)  [Stan: func_080CC58C @ 080CC58C]
@   refs: 0x08118A44, 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CBD9C
	.type func_080CBD9C, %function
func_080CBD9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	mov	sl, r0
	str	r1, [sp, #0x20]
	bl	func_080CA77C
	movs	r0, #0
	str	r0, [sp, #0x24]
	movs	r0, #0x85
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r0, [r0]
	ldr	r1, [sp, #0x24]
	cmp	r1, r0
	bhs	.L080CBE80
	movs	r2, #0x85
	lsls	r2, r2, #2
	add	r2, sl
	str	r2, [sp, #0x28]
	movs	r0, #0xac
	lsls	r0, r0, #2
	add	r0, sl
	mov	sb, r0
	movs	r7, #0x87
	lsls	r7, r7, #2
	add	r7, sl
.L080CBDD8:
	movs	r1, #0
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L080CBDE6
	ldr	r0, [r7, #4]
	cmp	r0, #0
	bne	.L080CBDE8
.L080CBDE6:
	movs	r1, #1
.L080CBDE8:
	str	r1, [sp, #0x2c]
	cmp	r1, #0
	bne	.L080CBE6A
	ldr	r1, [sp, #0x24]
	lsls	r0, r1, #2
	ldr	r1, [pc, #0x11c]
	adds	r0, r0, r1
	ldr	r5, [r0]
	adds	r6, r5, #0
	adds	r6, #0xf
	lsls	r6, r6, #0x18
	ldr	r2, [pc, #0x114]
	ands	r5, r2
	lsrs	r6, r6, #0x15
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x15
	ldr	r0, [sp, #0x24]
	lsls	r4, r0, #3
	mov	r1, sl
	adds	r0, r4, r1
	movs	r2, #0xab
	lsls	r2, r2, #2
	adds	r0, r0, r2
	mov	r2, sb
	ldr	r1, [r2]
	bl	func_08007D54
	mov	r8, r0
	add	r4, sl
	movs	r0, #0xbb
	lsls	r0, r0, #2
	adds	r4, r4, r0
	mov	r2, sb
	ldr	r1, [r2, #0x40]
	adds	r0, r4, #0
	bl	func_080074C8
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	ldr	r0, [sp, #0x2c]
	str	r0, [sp, #0xc]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	mov	r3, r8
	bl	func_0804E8BC
	ldr	r1, [sp, #0x20]
	ldrb	r2, [r1]
	cmp	r2, #0x7f
	bhi	.L080CBE6A
	lsls	r1, r2, #3
	adds	r1, #4
	ldr	r0, [sp, #0x20]
	adds	r1, r0, r1
	ldr	r0, [sp, #0x10]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	ldr	r1, [sp, #0x20]
	strb	r0, [r1]
.L080CBE6A:
	movs	r2, #8
	add	sb, r2
	adds	r7, #0xc
	ldr	r0, [sp, #0x24]
	adds	r0, #1
	str	r0, [sp, #0x24]
	ldr	r1, [sp, #0x28]
	ldr	r0, [r1]
	ldr	r2, [sp, #0x24]
	cmp	r2, r0
	blo	.L080CBDD8
.L080CBE80:
	movs	r1, #0xa0
	lsls	r1, r1, #2
	add	r1, sl
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L080CBE94
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L080CBE96
.L080CBE94:
	movs	r2, #1
.L080CBE96:
	adds	r7, r2, #0
	cmp	r7, #0
	bne	.L080CBEFE
	ldr	r0, [pc, #0x78]
	ldr	r4, [r0]
	adds	r5, r4, #0
	adds	r5, #0xf
	lsls	r5, r5, #0x18
	lsrs	r5, r5, #0x15
	lsrs	r4, r4, #8
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x15
	movs	r0, #0xa7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r6, r0, #0
	movs	r0, #0xa9
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	str	r0, [sp]
	movs	r0, #1
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r7, [sp, #0xc]
	add	r7, sp, #0x18
	adds	r0, r7, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	adds	r3, r6, #0
	bl	func_0804E8BC
	ldr	r0, [sp, #0x20]
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L080CBEFE
	lsls	r0, r2, #3
	adds	r0, #4
	ldr	r1, [sp, #0x20]
	adds	r0, r1, r0
	ldr	r1, [sp, #0x18]
	str	r1, [r0]
	ldrh	r1, [r7, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	ldr	r2, [sp, #0x20]
	strb	r0, [r2]
.L080CBEFE:
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0xFFFFFF00
	.word	0x08118A44
	.size func_080CBD9C, .-func_080CBD9C

@ ------------------------------------------------------------
@ func_080CBF1C  @ ROM 0x0CBF1C  (20 bytes, 10 ins)  [Stan: func_080CC70C @ 080CC70C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CBF1C
	.type func_080CBF1C, %function
func_080CBF1C:
	adds	r2, r0, #0
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r0, r2
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	bx	lr
	movs	r0, r0
	.size func_080CBF1C, .-func_080CBF1C

@ ------------------------------------------------------------
@ func_080CBF30  @ ROM 0x0CBF30  (8 bytes, 4 ins)  [Stan: func_080CC720 @ 080CC720]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CBF30
	.type func_080CBF30, %function
func_080CBF30:
	movs	r1, #0xa0
	lsls	r1, r1, #2
	adds	r0, r0, r1
	bx	lr
	.size func_080CBF30, .-func_080CBF30

@ ------------------------------------------------------------
@ func_080CBF38  @ ROM 0x0CBF38  (782 bytes, 368 ins)  [Stan: func_080CC728 @ 080CC728]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CBF38
	.type func_080CBF38, %function
func_080CBF38:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x54
	mov	sl, r0
	adds	r5, r1, #0
	adds	r6, r2, #0
	adds	r4, r3, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	add	r0, sp, #0xc
	adds	r1, r6, #0
	adds	r2, r4, #0
	ldr	r3, [sp, #0x74]
	bl	func_080CA48C
	lsls	r0, r5, #1
	adds	r0, r0, r5
	lsls	r0, r0, #2
	add	r0, sl
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	adds	r1, r6, #0
	adds	r2, r4, #0
	ldr	r3, [sp, #0x74]
	bl	func_080CA528
	lsls	r4, r5, #3
	mov	r2, sl
	adds	r0, r4, r2
	movs	r3, #0xab
	lsls	r3, r3, #2
	adds	r0, r0, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r6, r0, #0
	add	r4, sl
	movs	r7, #0xbb
	lsls	r7, r7, #2
	adds	r4, r4, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	str	r0, [sp, #0x3c]
	lsls	r5, r5, #2
	ldr	r0, [pc, #0x5c]
	adds	r5, r5, r0
	ldr	r1, [r5]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x54]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x38]
	ldr	r1, [sp, #0x10]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r7, [r0]
	lsls	r6, r6, #5
	ldr	r0, [pc, #0x44]
	adds	r6, r6, r0
	add	r0, sp, #0x18
	adds	r2, r6, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #0x18
	mov	r8, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080CC008
	cmp	r1, #0
	beq	.L080CBFE8
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CBFE8:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	ldr	r5, [sp, #0x3c]
	lsls	r5, r5, #5
	str	r5, [sp, #0x44]
	mov	r6, sp
	adds	r6, #0x38
	str	r6, [sp, #0x40]
	b	.L080CC0DE
	.word	0x08118A48
	.word	0xFFFFFF00
	.word	0x06010000
.L080CC008:
	str	r1, [sp, #0x48]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r1, [r7]
	ldr	r2, [sp, #0x48]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r2, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080CC022
	adds	r0, r2, #0
.L080CC022:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CC042
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CC03E
	mov	r0, sb
	bl	func_080D3378
.L080CC03E:
	ldr	r1, [r7]
	b	.L080CC046
.L080CC042:
	movs	r0, #0
	mov	sb, r0
.L080CC046:
	adds	r5, r0, #0
	str	r5, [sp, #0x4c]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x3c]
	lsls	r4, r4, #5
	str	r4, [sp, #0x44]
	mov	r5, sp
	adds	r5, #0x38
	str	r5, [sp, #0x40]
	ldr	r6, [sp, #0x48]
	cmp	r2, r6
	beq	.L080CC07A
.L080CC060:
	cmp	r3, #0
	beq	.L080CC070
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC070:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x48]
	cmp	r2, r0
	bne	.L080CC060
.L080CC07A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080CC096
	cmp	r5, #0
	beq	.L080CC092
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC092:
	adds	r5, #0x10
	b	.L080CC0B8
.L080CC096:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CC0B6
.L080CC09E:
	cmp	r2, #0
	beq	.L080CC0AE
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC0AE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CC09E
.L080CC0B6:
	adds	r5, r2, #0
.L080CC0B8:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CC0C8
.L080CC0C2:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CC0C2
.L080CC0C8:
	cmp	r1, #0
	beq	.L080CC0D2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CC0D2:
	ldr	r0, [sp, #0x4c]
	add	r0, sb
	ldr	r6, [sp, #0x4c]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080CC0DE:
	ldr	r1, [sp, #0x14]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r6, [r0]
	ldr	r7, [sp, #0x44]
	ldr	r0, [pc, #0x30]
	adds	r2, r7, r0
	add	r0, sp, #0x18
	movs	r3, #0x20
	bl	func_08008F14
	add	r1, sp, #0x18
	mov	r8, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CC120
	cmp	r1, #0
	beq	.L080CC112
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC112:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CC1EA
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080CC120:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r1, [r6]
	ldr	r5, [sp, #0x50]
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x30]
	add	r2, sp, #0x34
	add	r0, sp, #0x30
	cmp	r4, #1
	bhs	.L080CC13A
	adds	r0, r2, #0
.L080CC13A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CC15A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CC156
	mov	r0, sb
	bl	func_080D3378
.L080CC156:
	ldr	r1, [r6]
	b	.L080CC15E
.L080CC15A:
	movs	r0, #0
	mov	sb, r0
.L080CC15E:
	adds	r5, r0, #0
	str	r5, [sp, #0x4c]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r7, [sp, #0x50]
	cmp	r2, r7
	beq	.L080CC186
.L080CC16C:
	cmp	r3, #0
	beq	.L080CC17C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC17C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x50]
	cmp	r2, r0
	bne	.L080CC16C
.L080CC186:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L080CC1A2
	cmp	r5, #0
	beq	.L080CC19E
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC19E:
	adds	r5, #0x10
	b	.L080CC1C4
.L080CC1A2:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CC1C2
.L080CC1AA:
	cmp	r2, #0
	beq	.L080CC1BA
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC1BA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CC1AA
.L080CC1C2:
	adds	r5, r2, #0
.L080CC1C4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CC1D4
.L080CC1CE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CC1CE
.L080CC1D4:
	cmp	r1, #0
	beq	.L080CC1DE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CC1DE:
	ldr	r0, [sp, #0x4c]
	add	r0, sb
	ldr	r7, [sp, #0x4c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CC1EA:
	ldr	r0, [sp, #0x40]
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0x38
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	movs	r4, #0x20
	str	r4, [sp, #8]
	mov	r0, sl
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	ldr	r3, [sp, #0x74]
	cmp	r3, #1
	bls	.L080CC236
	ldr	r6, [sp, #0x40]
	ldrb	r2, [r6, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r6]
	lsls	r0, r0, #1
	ldr	r7, [pc, #0x28]
	adds	r0, r0, r7
	adds	r2, r2, r0
	str	r5, [sp]
	str	r4, [sp, #4]
	mov	r0, sl
	adds	r1, r3, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CC236:
	add	sp, #0x54
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CBF38, .-func_080CBF38

@ ------------------------------------------------------------
@ func_080CC250  @ ROM 0x0CC250  (766 bytes, 361 ins)  [Stan: func_080CCA40 @ 080CCA40]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CC250
	.type func_080CC250, %function
func_080CC250:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x4c
	mov	sl, r0
	adds	r5, r1, #0
	mov	r8, r2
	str	r3, [sp, #0x30]
	lsls	r0, r5, #1
	adds	r0, r0, r5
	lsls	r0, r0, #2
	add	r0, sl
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	mov	r1, r8
	adds	r2, r3, #0
	ldr	r3, [sp, #0x6c]
	bl	func_080CA5B0
	lsls	r4, r5, #3
	mov	r2, sl
	adds	r0, r4, r2
	movs	r3, #0xab
	lsls	r3, r3, #2
	adds	r0, r0, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r6, r0, #0
	add	r4, sl
	movs	r7, #0xbb
	lsls	r7, r7, #2
	adds	r4, r4, r7
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	str	r0, [sp, #0x34]
	lsls	r5, r5, #2
	ldr	r0, [pc, #0x5c]
	adds	r5, r5, r0
	ldr	r1, [r5]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x54]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x2c]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r7, [r0]
	lsls	r6, r6, #5
	ldr	r0, [pc, #0x44]
	adds	r6, r6, r0
	add	r0, sp, #0xc
	mov	r1, r8
	adds	r2, r6, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #0xc
	mov	sb, r1
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080CC310
	cmp	r1, #0
	beq	.L080CC2F0
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC2F0:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	ldr	r5, [sp, #0x34]
	lsls	r5, r5, #5
	str	r5, [sp, #0x3c]
	mov	r6, sp
	adds	r6, #0x2c
	str	r6, [sp, #0x38]
	b	.L080CC3E6
	.word	0x08118A48
	.word	0xFFFFFF00
	.word	0x06010000
.L080CC310:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r7]
	ldr	r2, [sp, #0x40]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CC32A
	adds	r0, r2, #0
.L080CC32A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CC34A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CC346
	mov	r0, r8
	bl	func_080D3378
.L080CC346:
	ldr	r1, [r7]
	b	.L080CC34E
.L080CC34A:
	movs	r0, #0
	mov	r8, r0
.L080CC34E:
	adds	r5, r0, #0
	str	r5, [sp, #0x44]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x34]
	lsls	r4, r4, #5
	str	r4, [sp, #0x3c]
	mov	r5, sp
	adds	r5, #0x2c
	str	r5, [sp, #0x38]
	ldr	r6, [sp, #0x40]
	cmp	r2, r6
	beq	.L080CC382
.L080CC368:
	cmp	r3, #0
	beq	.L080CC378
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC378:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x40]
	cmp	r2, r0
	bne	.L080CC368
.L080CC382:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CC39E
	cmp	r5, #0
	beq	.L080CC39A
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC39A:
	adds	r5, #0x10
	b	.L080CC3C0
.L080CC39E:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CC3BE
.L080CC3A6:
	cmp	r2, #0
	beq	.L080CC3B6
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC3B6:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CC3A6
.L080CC3BE:
	adds	r5, r2, #0
.L080CC3C0:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CC3D0
.L080CC3CA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CC3CA
.L080CC3D0:
	cmp	r1, #0
	beq	.L080CC3DA
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CC3DA:
	ldr	r0, [sp, #0x44]
	add	r0, r8
	ldr	r6, [sp, #0x44]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080CC3E6:
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r6, [r0]
	ldr	r7, [sp, #0x3c]
	ldr	r0, [pc, #0x30]
	adds	r2, r7, r0
	add	r0, sp, #0xc
	ldr	r1, [sp, #0x30]
	movs	r3, #0x20
	bl	func_08008F14
	add	r1, sp, #0xc
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CC428
	cmp	r1, #0
	beq	.L080CC41A
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC41A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CC4F2
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080CC428:
	str	r1, [sp, #0x48]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r6]
	ldr	r5, [sp, #0x48]
	subs	r0, r5, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CC442
	adds	r0, r2, #0
.L080CC442:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CC462
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CC45E
	mov	r0, r8
	bl	func_080D3378
.L080CC45E:
	ldr	r1, [r6]
	b	.L080CC466
.L080CC462:
	movs	r0, #0
	mov	r8, r0
.L080CC466:
	adds	r5, r0, #0
	str	r5, [sp, #0x44]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r7, [sp, #0x48]
	cmp	r2, r7
	beq	.L080CC48E
.L080CC474:
	cmp	r3, #0
	beq	.L080CC484
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC484:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x48]
	cmp	r2, r0
	bne	.L080CC474
.L080CC48E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CC4AA
	cmp	r5, #0
	beq	.L080CC4A6
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC4A6:
	adds	r5, #0x10
	b	.L080CC4CC
.L080CC4AA:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CC4CA
.L080CC4B2:
	cmp	r2, #0
	beq	.L080CC4C2
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC4C2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CC4B2
.L080CC4CA:
	adds	r5, r2, #0
.L080CC4CC:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CC4DC
.L080CC4D6:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CC4D6
.L080CC4DC:
	cmp	r1, #0
	beq	.L080CC4E6
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CC4E6:
	ldr	r0, [sp, #0x44]
	add	r0, r8
	ldr	r7, [sp, #0x44]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CC4F2:
	ldr	r0, [sp, #0x38]
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0x2c
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	movs	r4, #0x20
	str	r4, [sp, #8]
	mov	r0, sl
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	ldr	r3, [sp, #0x6c]
	cmp	r3, #1
	bls	.L080CC53E
	ldr	r6, [sp, #0x38]
	ldrb	r2, [r6, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r6]
	lsls	r0, r0, #1
	ldr	r7, [pc, #0x28]
	adds	r0, r0, r7
	adds	r2, r2, r0
	str	r5, [sp]
	str	r4, [sp, #4]
	mov	r0, sl
	adds	r1, r3, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CC53E:
	add	sp, #0x4c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CC250, .-func_080CC250

@ ------------------------------------------------------------
@ func_080CC558  @ ROM 0x0CC558  (148 bytes, 71 ins)  [Stan: func_080CCD48 @ 080CCD48]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CC558
	.type func_080CC558, %function
func_080CC558:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, r0, r6
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_080CA520
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x6c]
	adds	r4, r4, r0
	ldr	r1, [r4]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x64]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0xc]
	add	r4, sp, #0xc
	ldrb	r1, [r4, #1]
	lsls	r1, r1, #6
	adds	r0, r4, #0
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x54]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	mov	r8, r0
	str	r0, [sp, #4]
	movs	r7, #0x20
	str	r7, [sp, #8]
	adds	r0, r6, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	cmp	r5, #1
	bls	.L080CC5E0
	ldrb	r2, [r4, #1]
	lsls	r2, r2, #6
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	adds	r2, r2, r0
	mov	r0, r8
	str	r0, [sp]
	str	r7, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CC5E0:
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0xFFFFFF00
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CC558, .-func_080CC558

@ ------------------------------------------------------------
@ func_080CC5FC  @ ROM 0x0CC5FC  (96 bytes, 46 ins)  [Stan: func_080CCDEC @ 080CCDEC]
@   refs: 0x08118A48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CC5FC
	.type func_080CC5FC, %function
func_080CC5FC:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r4, r1, #0
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, r0, r5
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r0, r1
	bl	func_080CA5B8
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x40]
	adds	r4, r4, r0
	ldr	r1, [r4]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x38]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0xc]
	add	r0, sp, #0xc
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x28]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	adds	r0, r5, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x08118A48
	.word	0xFFFFFF00
	.word	0x0600F080
	.size func_080CC5FC, .-func_080CC5FC

@ ------------------------------------------------------------
@ func_080CC668  @ ROM 0x0CC668  (738 bytes, 351 ins)  [Stan: func_080CCE58 @ 080CCE58]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CC668
	.type func_080CC668, %function
func_080CC668:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	mov	sl, r0
	str	r3, [sp, #0x30]
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	movs	r5, #0xa0
	lsls	r5, r5, #2
	add	r5, sl
	adds	r0, r5, #0
	bl	func_080CA528
	movs	r0, #0xa7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r4, r0, #0
	movs	r0, #0xa9
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	str	r0, [sp, #0x34]
	ldr	r1, [r5, #4]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r6, [r0]
	lsls	r4, r4, #5
	ldr	r0, [pc, #0x3c]
	adds	r4, r4, r0
	add	r0, sp, #0xc
	adds	r2, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #0xc
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CC6F4
	cmp	r1, #0
	beq	.L080CC6DA
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC6DA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x34]
	lsls	r5, r5, #5
	str	r5, [sp, #0x38]
	mov	r7, sp
	adds	r7, #0x2c
	str	r7, [sp, #0x3c]
	b	.L080CC7CA
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080CC6F4:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r6]
	ldr	r2, [sp, #0x40]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CC70E
	adds	r0, r2, #0
.L080CC70E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CC72E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CC72A
	mov	r0, r8
	bl	func_080D3378
.L080CC72A:
	ldr	r1, [r6]
	b	.L080CC732
.L080CC72E:
	movs	r0, #0
	mov	r8, r0
.L080CC732:
	adds	r5, r0, #0
	str	r5, [sp, #0x44]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x34]
	lsls	r4, r4, #5
	str	r4, [sp, #0x38]
	mov	r5, sp
	adds	r5, #0x2c
	str	r5, [sp, #0x3c]
	ldr	r7, [sp, #0x40]
	cmp	r2, r7
	beq	.L080CC766
.L080CC74C:
	cmp	r3, #0
	beq	.L080CC75C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC75C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x40]
	cmp	r2, r0
	bne	.L080CC74C
.L080CC766:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CC782
	cmp	r5, #0
	beq	.L080CC77E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC77E:
	adds	r5, #0x10
	b	.L080CC7A4
.L080CC782:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CC7A2
.L080CC78A:
	cmp	r2, #0
	beq	.L080CC79A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC79A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CC78A
.L080CC7A2:
	adds	r5, r2, #0
.L080CC7A4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CC7B4
.L080CC7AE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CC7AE
.L080CC7B4:
	cmp	r1, #0
	beq	.L080CC7BE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CC7BE:
	ldr	r0, [sp, #0x44]
	add	r0, r8
	ldr	r7, [sp, #0x44]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CC7CA:
	movs	r0, #0xa0
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #8]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r6, [r0]
	ldr	r0, [sp, #0x38]
	ldr	r3, [pc, #0x2c]
	adds	r2, r0, r3
	add	r0, sp, #0xc
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #0xc
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CC810
	cmp	r1, #0
	beq	.L080CC804
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC804:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CC8DA
	.word	0x05000200
.L080CC810:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r6]
	ldr	r3, [sp, #0x40]
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CC82A
	adds	r0, r2, #0
.L080CC82A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CC84A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CC846
	mov	r0, r8
	bl	func_080D3378
.L080CC846:
	ldr	r1, [r6]
	b	.L080CC84E
.L080CC84A:
	movs	r0, #0
	mov	r8, r0
.L080CC84E:
	adds	r5, r0, #0
	str	r5, [sp, #0x44]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x40]
	cmp	r2, r4
	beq	.L080CC876
.L080CC85C:
	cmp	r3, #0
	beq	.L080CC86C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC86C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x40]
	cmp	r2, r5
	bne	.L080CC85C
.L080CC876:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CC892
	cmp	r5, #0
	beq	.L080CC88E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC88E:
	adds	r5, #0x10
	b	.L080CC8B4
.L080CC892:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CC8B2
.L080CC89A:
	cmp	r2, #0
	beq	.L080CC8AA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC8AA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CC89A
.L080CC8B2:
	adds	r5, r2, #0
.L080CC8B4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CC8C4
.L080CC8BE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CC8BE
.L080CC8C4:
	cmp	r1, #0
	beq	.L080CC8CE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CC8CE:
	ldr	r0, [sp, #0x44]
	add	r0, r8
	ldr	r1, [sp, #0x44]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CC8DA:
	ldr	r0, [pc, #0x70]
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x68]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x2c]
	ldr	r2, [sp, #0x3c]
	ldrb	r1, [r2, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0x2c
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x58]
	adds	r0, r0, r3
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	movs	r4, #0x20
	str	r4, [sp, #8]
	mov	r0, sl
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	ldr	r7, [sp, #0x30]
	cmp	r7, #1
	bls	.L080CC93A
	ldr	r0, [sp, #0x3c]
	ldrb	r2, [r0, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x30]
	adds	r0, r0, r1
	adds	r2, r2, r0
	str	r5, [sp]
	str	r4, [sp, #4]
	mov	r0, sl
	adds	r1, r7, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CC93A:
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0xFFFFFF00
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CC668, .-func_080CC668

@ ------------------------------------------------------------
@ func_080CC95C  @ ROM 0x0CC95C  (734 bytes, 349 ins)  [Stan: func_080CD14C @ 080CD14C]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CC95C
	.type func_080CC95C, %function
func_080CC95C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	mov	sl, r0
	str	r3, [sp, #0x30]
	movs	r5, #0xa0
	lsls	r5, r5, #2
	add	r5, sl
	adds	r0, r5, #0
	bl	func_080CA5B0
	movs	r0, #0xa7
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r4, r0, #0
	movs	r0, #0xa9
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	str	r0, [sp, #0x34]
	ldr	r1, [r5, #4]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r6, [r0]
	lsls	r4, r4, #5
	ldr	r0, [pc, #0x3c]
	adds	r4, r4, r0
	add	r0, sp, #0xc
	adds	r2, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	add	r1, sp, #0xc
	mov	sb, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CC9E4
	cmp	r1, #0
	beq	.L080CC9CA
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CC9CA:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r5, [sp, #0x34]
	lsls	r5, r5, #5
	str	r5, [sp, #0x3c]
	mov	r7, sp
	adds	r7, #0x2c
	str	r7, [sp, #0x38]
	b	.L080CCABA
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080CC9E4:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [r6]
	ldr	r2, [sp, #0x40]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x1c]
	add	r2, sp, #0x20
	add	r0, sp, #0x1c
	cmp	r4, #1
	bhs	.L080CC9FE
	adds	r0, r2, #0
.L080CC9FE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CCA1E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CCA1A
	mov	r0, r8
	bl	func_080D3378
.L080CCA1A:
	ldr	r1, [r6]
	b	.L080CCA22
.L080CCA1E:
	movs	r0, #0
	mov	r8, r0
.L080CCA22:
	adds	r5, r0, #0
	str	r5, [sp, #0x44]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x34]
	lsls	r4, r4, #5
	str	r4, [sp, #0x3c]
	mov	r5, sp
	adds	r5, #0x2c
	str	r5, [sp, #0x38]
	ldr	r7, [sp, #0x40]
	cmp	r2, r7
	beq	.L080CCA56
.L080CCA3C:
	cmp	r3, #0
	beq	.L080CCA4C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCA4C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x40]
	cmp	r2, r0
	bne	.L080CCA3C
.L080CCA56:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L080CCA72
	cmp	r5, #0
	beq	.L080CCA6E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCA6E:
	adds	r5, #0x10
	b	.L080CCA94
.L080CCA72:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CCA92
.L080CCA7A:
	cmp	r2, #0
	beq	.L080CCA8A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCA8A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CCA7A
.L080CCA92:
	adds	r5, r2, #0
.L080CCA94:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CCAA4
.L080CCA9E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CCA9E
.L080CCAA4:
	cmp	r1, #0
	beq	.L080CCAAE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CCAAE:
	ldr	r0, [sp, #0x44]
	add	r0, r8
	ldr	r7, [sp, #0x44]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CCABA:
	movs	r0, #0xa0
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #8]
	movs	r0, #0x9e
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r6, [r0]
	ldr	r0, [sp, #0x3c]
	ldr	r3, [pc, #0x2c]
	adds	r2, r0, r3
	add	r0, sp, #0xc
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #0xc
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CCB00
	cmp	r1, #0
	beq	.L080CCAF4
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCAF4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CCBCA
	.word	0x05000200
.L080CCB00:
	str	r1, [sp, #0x40]
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r1, [r6]
	ldr	r3, [sp, #0x40]
	subs	r0, r3, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r2, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080CCB1A
	adds	r0, r2, #0
.L080CCB1A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CCB3A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CCB36
	mov	r0, r8
	bl	func_080D3378
.L080CCB36:
	ldr	r1, [r6]
	b	.L080CCB3E
.L080CCB3A:
	movs	r0, #0
	mov	r8, r0
.L080CCB3E:
	adds	r5, r0, #0
	str	r5, [sp, #0x44]
	adds	r2, r1, #0
	adds	r3, r5, #0
	ldr	r4, [sp, #0x40]
	cmp	r2, r4
	beq	.L080CCB66
.L080CCB4C:
	cmp	r3, #0
	beq	.L080CCB5C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCB5C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x40]
	cmp	r2, r5
	bne	.L080CCB4C
.L080CCB66:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080CCB82
	cmp	r5, #0
	beq	.L080CCB7E
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCB7E:
	adds	r5, #0x10
	b	.L080CCBA4
.L080CCB82:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CCBA2
.L080CCB8A:
	cmp	r2, #0
	beq	.L080CCB9A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCB9A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CCB8A
.L080CCBA2:
	adds	r5, r2, #0
.L080CCBA4:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CCBB4
.L080CCBAE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CCBAE
.L080CCBB4:
	cmp	r1, #0
	beq	.L080CCBBE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CCBBE:
	ldr	r0, [sp, #0x44]
	add	r0, r8
	ldr	r1, [sp, #0x44]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CCBCA:
	ldr	r0, [pc, #0x70]
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x68]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x2c]
	ldr	r2, [sp, #0x38]
	ldrb	r1, [r2, #1]
	lsls	r1, r1, #6
	add	r0, sp, #0x2c
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r3, [pc, #0x58]
	adds	r0, r0, r3
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	movs	r4, #0x20
	str	r4, [sp, #8]
	mov	r0, sl
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	ldr	r7, [sp, #0x30]
	cmp	r7, #1
	bls	.L080CCC2A
	ldr	r0, [sp, #0x38]
	ldrb	r2, [r0, #1]
	lsls	r2, r2, #6
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r1, [pc, #0x30]
	adds	r0, r0, r1
	adds	r2, r2, r0
	str	r5, [sp]
	str	r4, [sp, #4]
	mov	r0, sl
	adds	r1, r7, #0
	movs	r3, #0x20
	bl	func_080CA6FC
.L080CCC2A:
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0xFFFFFF00
	.word	0x0600F080
	.word	0x0600F082
	.word	0x4647B5F0
	.word	0xB084B480
	.word	0x1C0D1C04
	.word	0x008921A0
	.word	0x1C291860
	.word	0xFC5EF7FD
	.word	0x6801481B
	.word	0x300F1C08
	.word	0x0E000600
	.word	0x40114A19
	.word	0x91034301
	.word	0x7871AE03
	.word	0x1C300189
	.word	0x00407800
	.word	0x18804A15
	.word	0x20011809
	.word	0x20009000
	.word	0x90014680
	.word	0x97022720
	.word	0x22541C20
	.word	0xF7FD2302
	.word	0x2D01FCE7
	.word	0x7872D90F
	.word	0xA8030192
	.word	0x00407800
	.word	0x1840490B
	.word	0x46401812
	.word	0x97019000
	.word	0x1C291C20
	.word	0xF7FD2320
	.word	0xB004FD1B
	.word	0x4698BC08
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x08118A44
	.word	0xFFFFFF00
	.word	0x0600F080
	.word	0x0600F082
	.size func_080CC95C, .-func_080CC95C

@ ------------------------------------------------------------
@ func_080CCCE4  @ ROM 0x0CCCE4  (82 bytes, 39 ins)  [Stan: func_080CD4D4 @ 080CD4D4]
@   refs: 0x08118A44
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CCCE4
	.type func_080CCCE4, %function
func_080CCCE4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r1, #0xa0
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_080CA5B8
	ldr	r0, [pc, #0x40]
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0xf
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x38]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0xc]
	add	r0, sp, #0xc
	ldrb	r1, [r0, #1]
	lsls	r1, r1, #6
	ldrb	r0, [r0]
	lsls	r0, r0, #1
	ldr	r2, [pc, #0x2c]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	movs	r0, #0x20
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r2, #0x54
	movs	r3, #2
	bl	func_080CA670
	add	sp, #0x10
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08118A44
	.word	0xFFFFFF00
	.word	0x0600F080
	.size func_080CCCE4, .-func_080CCCE4

@ ------------------------------------------------------------
@ func_080CCD44  @ ROM 0x0CCD44  (28 bytes, 14 ins)  [Stan: func_080CD534 @ 080CD534]
@   refs: 0x08118A24
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CCD44
	.type func_080CCD44, %function
func_080CCD44:
	lsls	r2, r2, #2
	ldr	r1, [pc, #0x18]
	adds	r2, r2, r1
	ldr	r2, [r2]
	adds	r1, r2, #0
	adds	r1, #0x78
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r3, [pc, #0xc]
	ands	r2, r3
	orrs	r2, r1
	str	r2, [r0]
	bx	lr
	movs	r0, r0
	.word	0x08118A24
	.word	0xFFFFFF00
	.size func_080CCD44, .-func_080CCD44

@ ------------------------------------------------------------
@ func_080CCD68  @ ROM 0x0CCD68  (24 bytes, 12 ins)  [Stan: func_080CD558 @ 080CD558]
@   refs: 0x08118A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CCD68
	.type func_080CCD68, %function
func_080CCD68:
	ldr	r1, [pc, #0x14]
	ldr	r2, [r1]
	adds	r1, r2, #0
	adds	r1, #0x78
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r3, [pc, #0xc]
	ands	r2, r3
	orrs	r2, r1
	str	r2, [r0]
	bx	lr
	movs	r0, r0
	.word	0x08118A20
	.word	0xFFFFFF00
	.size func_080CCD68, .-func_080CCD68

@ ------------------------------------------------------------
@ func_080CCD88  @ ROM 0x0CCD88  (160 bytes, 71 ins)  [Stan: func_080CD578 @ 080CD578]
@   refs: 0x080E79D0, 0x084DABB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CCD88
	.type func_080CCD88, %function
func_080CCD88:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r4, r1, #0
	bl	func_0800844C
	ldr	r0, [pc, #0x90]
	str	r0, [r7, #4]
	str	r4, [r7, #8]
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #1
	bl	func_08008B5C
	adds	r6, r7, #0
	adds	r6, #0x10
	ldr	r1, [pc, #0x80]
	adds	r0, r6, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x40
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x58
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
	str	r4, [r7, #0x78]
	str	r4, [r7, #0x7c]
	add	r0, sp, #0xc
	bl	func_08008364
	add	r5, sp, #0x10
	adds	r0, r5, #0
	bl	func_08007714
	adds	r0, r7, #0
	adds	r0, #0x80
	str	r4, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r5, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1d
	movs	r3, #0
	bl	func_08050A4C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E79D0
	.word	0x084DABB8
	.size func_080CCD88, .-func_080CCD88

@ ------------------------------------------------------------
@ func_080CCE30  @ ROM 0x0CCE30  (630 bytes, 271 ins)  [Stan: func_080CD620 @ 080CD620]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x084D6C38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CCE30
	.type func_080CCE30, %function
func_080CCE30:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x58
	mov	r8, r0
	bl	func_08008920
	mov	r2, sp
	movs	r3, #0xea
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #8]
	mov	r0, r8
	bl	func_08008920
	mov	r2, sp
	ldr	r4, [pc, #0xf4]
	adds	r1, r4, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, r8
	bl	func_08008920
	mov	r2, sp
	ldr	r5, [pc, #0xe8]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r1, [pc, #0xe0]
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r6, [pc, #0xd4]
	adds	r0, r4, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #8
	movs	r0, #0
	adds	r1, r4, #0
	bl	func_08008EC0
	mov	r0, r8
	bl	func_08008920
	mov	r2, sp
	movs	r7, #0xb2
	lsls	r7, r7, #5
	adds	r1, r7, #0
	strh	r1, [r2]
	strh	r1, [r0]
	ldr	r0, [pc, #0xac]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0xa0]
	ldr	r0, [r0]
	ldr	r1, [pc, #0xa0]
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	func_08008E6C
	ldr	r0, [pc, #0x9c]
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	add	r4, sp, #4
	mov	r0, sp
	adds	r0, #0x14
	str	r0, [sp, #0x4c]
	mov	r1, sp
	adds	r1, #0x1c
	str	r1, [sp, #0x3c]
	mov	r2, sp
	adds	r2, #0x24
	str	r2, [sp, #0x40]
	movs	r3, #8
	movs	r2, #2
	ldr	r0, [pc, #0x7c]
	movs	r1, #0x13
.L080CCEF0:
	strh	r3, [r0]
	strh	r2, [r0, #2]
	adds	r0, #0x40
	subs	r1, #1
	cmp	r1, #0
	bge	.L080CCEF0
	ldr	r0, [pc, #0x70]
	ldr	r1, [pc, #0x54]
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008EC0
	mov	r0, r8
	bl	func_08008918
	adds	r6, r0, #0
	ldr	r1, [pc, #0x60]
	add	r0, sp, #4
	ldr	r2, [pc, #0x60]
	movs	r3, #0xe0
	lsls	r3, r3, #1
	bl	func_08008F14
	mov	sb, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CCF7C
	cmp	r1, #0
	beq	.L080CCF38
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCF38:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r7, r8
	adds	r7, #0x44
	str	r7, [sp, #0x44]
	mov	r0, r8
	adds	r0, #0x80
	str	r0, [sp, #0x48]
	b	.L080CD052
	.word	0x00001E41
	.word	0x00003F42
	.word	0x0600F000
	.word	0x0600F800
	.word	0x080F97D4
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x0600F81C
	.word	0x03FF03FF
	.word	0x084D6C38
	.word	0x06000400
.L080CCF7C:
	str	r1, [sp, #0x50]
	movs	r0, #1
	str	r0, [sp, #0x38]
	ldr	r1, [r6]
	ldr	r2, [sp, #0x50]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x34]
	add	r2, sp, #0x38
	add	r0, sp, #0x34
	cmp	r4, #1
	bhs	.L080CCF96
	adds	r0, r2, #0
.L080CCF96:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CCFB6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080CCFB2
	mov	r0, sl
	bl	func_080D3378
.L080CCFB2:
	ldr	r1, [r6]
	b	.L080CCFBA
.L080CCFB6:
	movs	r0, #0
	mov	sl, r0
.L080CCFBA:
	adds	r5, r0, #0
	str	r5, [sp, #0x54]
	adds	r2, r1, #0
	adds	r3, r5, #0
	mov	r4, r8
	adds	r4, #0x44
	str	r4, [sp, #0x44]
	mov	r5, r8
	adds	r5, #0x80
	str	r5, [sp, #0x48]
	ldr	r7, [sp, #0x50]
	cmp	r2, r7
	beq	.L080CCFEE
.L080CCFD4:
	cmp	r3, #0
	beq	.L080CCFE4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CCFE4:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x50]
	cmp	r2, r0
	bne	.L080CCFD4
.L080CCFEE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L080CD00A
	cmp	r5, #0
	beq	.L080CD006
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD006:
	adds	r5, #0x10
	b	.L080CD02C
.L080CD00A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CD02A
.L080CD012:
	cmp	r2, #0
	beq	.L080CD022
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD022:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CD012
.L080CD02A:
	adds	r5, r2, #0
.L080CD02C:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CD03C
.L080CD036:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CD036
.L080CD03C:
	cmp	r1, #0
	beq	.L080CD046
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CD046:
	ldr	r0, [sp, #0x54]
	add	r0, sl
	ldr	r7, [sp, #0x54]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CD052:
	mov	r0, r8
	ldr	r1, [r0, #0x44]
	ldr	r3, [r1]
	ldr	r4, [sp, #0x44]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r0, #0x48]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x4c]
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080CD078
	ldr	r5, [sp, #0x3c]
	ldrh	r2, [r5, #4]
.L080CD078:
	ldr	r1, [pc, #0x2c]
	bl	func_08008E6C
	ldr	r0, [sp, #0x24]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080CD08A
	ldr	r7, [sp, #0x40]
	ldrh	r2, [r7, #4]
.L080CD08A:
	ldr	r1, [pc, #0x20]
	bl	func_08008E6C
	ldr	r0, [sp, #0x48]
	bl	func_08050AE8
	add	sp, #0x58
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06000380
	.word	0x05000020
	.size func_080CCE30, .-func_080CCE30

@ ------------------------------------------------------------
@ func_080CD0B0  @ ROM 0x0CD0B0  (150 bytes, 65 ins)  [Stan: func_080CD8A0 @ 080CD8A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD0B0
	.type func_080CD0B0, %function
func_080CD0B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	movs	r0, #0x80
	adds	r0, r0, r7
	mov	r8, r0
	bl	func_08050AC0
	adds	r1, r7, #0
	adds	r1, #0x84
	str	r0, [r1]
	adds	r0, r7, #0
	bl	func_080088E4
	mov	sb, r0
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
	adds	r1, #0xc
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, r8
	mov	r1, sb
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	adds	r1, r7, #0
	adds	r1, #0x88
	str	r0, [r1]
	ldr	r2, [r7, #0x78]
	cmp	r2, #0
	beq	.L080CD124
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r2, r1
	ldr	r0, [r0]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080CD124:
	ldr	r4, [r7, #0x7c]
	cmp	r4, #0
	beq	.L080CD138
	adds	r0, r7, #0
	bl	func_08008928
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBD9C
.L080CD138:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x008921A6
	.word	0x68001840
	.word	0x00004770
	.word	0x0089219F
	.word	0x78001840
	.word	0x00004770
	.size func_080CD0B0, .-func_080CD0B0

@ ------------------------------------------------------------
@ func_080CD160  @ ROM 0x0CD160  (64 bytes, 31 ins)  [Stan: func_080CD950 @ 080CD950]
@   refs: 0x080E79EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD160
	.type func_080CD160, %function
func_080CD160:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r1, r3, r0
	ldr	r0, [pc, #0x30]
	str	r0, [r1]
	movs	r1, #0x85
	lsls	r1, r1, #2
	adds	r2, r3, r1
	ldr	r1, [r2]
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r2, r0
	movs	r1, #0x86
	lsls	r1, r1, #2
	adds	r0, r3, r1
	cmp	r0, r2
	beq	.L080CD192
.L080CD18C:
	adds	r0, #0xc
	cmp	r0, r2
	bne	.L080CD18C
.L080CD192:
	adds	r0, r3, #0
	adds	r1, r4, #0
	bl	func_080CA600
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080E79EC
	.word	0x68094901
	.word	0x47706001
	.word	0x08118A44
	.word	0x49020092
	.word	0x68111852
	.word	0x47706001
	.word	0x08118A48
	.size func_080CD160, .-func_080CD160

@ ------------------------------------------------------------
@ func_080CD1C0  @ ROM 0x0CD1C0  (144 bytes, 66 ins)  [Stan: func_080CD9B0 @ 080CD9B0]
@   refs: 0x084AE370
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD1C0
	.type func_080CD1C0, %function
func_080CD1C0:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	str	r1, [r7]
	str	r2, [r7, #4]
	str	r2, [r7, #8]
	adds	r4, r7, #0
	adds	r4, #0x14
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r6, r7, #0
	adds	r6, #0x24
	ldr	r1, [pc, #0x5c]
	adds	r0, r6, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x54
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x6c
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
	ldr	r1, [r7]
	ldr	r0, [r1, #0x78]
	movs	r2, #0xa6
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	str	r0, [r7, #0xc]
	ldr	r0, [r1, #0x7c]
	adds	r0, r0, r2
	ldr	r0, [r0]
	adds	r0, #9
	str	r0, [r7, #0x10]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084AE370
	.size func_080CD1C0, .-func_080CD1C0

@ ------------------------------------------------------------
@ func_080CD254  @ ROM 0x0CD254  (190 bytes, 90 ins)  [Stan: func_080CDA44 @ 080CDA44]
@   refs: 0x08118A74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD254
	.type func_080CD254, %function
func_080CD254:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	ldr	r1, [r3]
	ldr	r0, [r1, #0x78]
	movs	r2, #0xa6
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	str	r0, [r3, #0xc]
	ldr	r0, [r1, #0x7c]
	adds	r0, r0, r2
	ldr	r0, [r0]
	adds	r0, #9
	str	r0, [r3, #0x10]
	ldr	r1, [pc, #0x14]
	ldr	r2, [r3, #4]
	lsls	r0, r2, #4
	adds	r0, r0, r1
	ldr	r1, [r0]
	cmp	r2, #0
	bne	.L080CD28C
	ldr	r2, [r3, #8]
	cmp	r2, #9
	beq	.L080CD2A2
	subs	r0, r2, #5
	b	.L080CD29A
	.word	0x08118A74
.L080CD28C:
	cmp	r2, #9
	bne	.L080CD2A2
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L080CD2A2
	adds	r0, r2, #0
	subs	r0, #0xe
.L080CD29A:
	adds	r1, r2, #4
	cmp	r0, #3
	bhi	.L080CD2A2
	adds	r1, r2, #0
.L080CD2A2:
	cmp	r1, #8
	bgt	.L080CD2D8
	ldr	r4, [r3, #4]
	cmp	r1, #0
	bne	.L080CD2BE
	ldr	r0, [r3]
	ldr	r0, [r0, #0x78]
	movs	r2, #0x9f
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD2BE
	adds	r1, r4, #4
.L080CD2BE:
	ldr	r2, [r3, #0xc]
	cmp	r1, r2
	ble	.L080CD302
	ldr	r5, [pc, #0xc]
.L080CD2C6:
	lsls	r0, r1, #4
	adds	r0, r0, r5
	ldr	r1, [r0]
	cmp	r1, r2
	bgt	.L080CD2C6
	b	.L080CD302
	.word	0x8A740000
	.byte	0x11
	.byte	0x08
.L080CD2D8:
	ldr	r4, [r3, #4]
	cmp	r1, #9
	bne	.L080CD2F0
	ldr	r0, [r3]
	ldr	r0, [r0, #0x7c]
	movs	r2, #0x9f
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD2F0
	adds	r1, r4, #4
.L080CD2F0:
	ldr	r2, [r3, #0x10]
	cmp	r1, r2
	ble	.L080CD302
	ldr	r5, [pc, #0x1c]
.L080CD2F8:
	lsls	r0, r1, #4
	adds	r0, r0, r5
	ldr	r1, [r0]
	cmp	r1, r2
	bgt	.L080CD2F8
.L080CD302:
	cmp	r1, r4
	beq	.L080CD30A
	str	r4, [r3, #8]
	str	r1, [r3, #4]
.L080CD30A:
	adds	r0, r1, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x08118A74
	.size func_080CD254, .-func_080CD254

@ ------------------------------------------------------------
@ func_080CD318  @ ROM 0x0CD318  (242 bytes, 115 ins)  [Stan: func_080CDB08 @ 080CDB08]
@   refs: 0x08118A74, 0x08118A78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD318
	.type func_080CD318, %function
func_080CD318:
	push	{r4, r5, r6, lr}
	adds	r3, r0, #0
	ldr	r1, [r3]
	ldr	r0, [r1, #0x78]
	movs	r2, #0xa6
	lsls	r2, r2, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	str	r0, [r3, #0xc]
	ldr	r0, [r1, #0x7c]
	adds	r0, r0, r2
	ldr	r0, [r0]
	adds	r0, #9
	str	r0, [r3, #0x10]
	ldr	r1, [pc, #0x18]
	ldr	r2, [r3, #4]
	lsls	r0, r2, #4
	adds	r1, #4
	adds	r0, r0, r1
	ldr	r1, [r0]
	cmp	r2, #0
	bne	.L080CD354
	ldr	r2, [r3, #8]
	cmp	r2, #9
	beq	.L080CD36A
	subs	r0, r2, #1
	b	.L080CD362
	.word	0x8A740000
	.byte	0x11
	.byte	0x08
.L080CD354:
	cmp	r2, #9
	bne	.L080CD36A
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L080CD36A
	adds	r0, r2, #0
	subs	r0, #0xa
.L080CD362:
	subs	r1, r2, #4
	cmp	r0, #3
	bhi	.L080CD36A
	adds	r1, r2, #0
.L080CD36A:
	cmp	r1, #8
	bgt	.L080CD3B8
	ldr	r2, [r3, #4]
	cmp	r1, #0
	bne	.L080CD386
	ldr	r0, [r3]
	ldr	r0, [r0, #0x78]
	movs	r4, #0x9f
	lsls	r4, r4, #2
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD386
	subs	r1, r2, #4
.L080CD386:
	ldr	r0, [r3, #0xc]
	cmp	r1, r0
	ble	.L080CD3FA
	ldr	r5, [pc, #0x24]
	adds	r4, r0, #0
.L080CD390:
	lsls	r0, r1, #4
	adds	r0, r0, r5
	ldr	r1, [r0]
	cmp	r1, #0
	bne	.L080CD3AC
	ldr	r0, [r3]
	ldr	r0, [r0, #0x78]
	movs	r6, #0x9f
	lsls	r6, r6, #2
	adds	r0, r0, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD3AC
	adds	r1, r2, #0
.L080CD3AC:
	cmp	r1, r4
	bgt	.L080CD390
	b	.L080CD3FA
	.word	0x8A780000
	.byte	0x11
	.byte	0x08
.L080CD3B8:
	ldr	r2, [r3, #4]
	cmp	r1, #9
	bne	.L080CD3D0
	ldr	r0, [r3]
	ldr	r0, [r0, #0x7c]
	movs	r4, #0x9f
	lsls	r4, r4, #2
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD3D0
	subs	r1, r2, #4
.L080CD3D0:
	ldr	r0, [r3, #0x10]
	cmp	r1, r0
	ble	.L080CD3FA
	ldr	r5, [pc, #0x34]
	adds	r4, r0, #0
.L080CD3DA:
	lsls	r0, r1, #4
	adds	r0, r0, r5
	ldr	r1, [r0]
	cmp	r1, #9
	bne	.L080CD3F6
	ldr	r0, [r3]
	ldr	r0, [r0, #0x7c]
	movs	r6, #0x9f
	lsls	r6, r6, #2
	adds	r0, r0, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD3F6
	adds	r1, r2, #0
.L080CD3F6:
	cmp	r1, r4
	bgt	.L080CD3DA
.L080CD3FA:
	cmp	r1, r2
	beq	.L080CD402
	str	r2, [r3, #8]
	str	r1, [r3, #4]
.L080CD402:
	adds	r0, r1, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x08118A78
	.size func_080CD318, .-func_080CD318

@ ------------------------------------------------------------
@ func_080CD410  @ ROM 0x0CD410  (206 bytes, 100 ins)  [Stan: func_080CDC00 @ 080CDC00]
@   refs: 0x08118A74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD410
	.type func_080CD410, %function
func_080CD410:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	ldr	r1, [r7]
	ldr	r0, [r1, #0x78]
	mov	ip, r0
	movs	r0, #0xa6
	lsls	r0, r0, #2
	add	r0, ip
	ldr	r6, [r0]
	str	r6, [r7, #0xc]
	ldr	r5, [r1, #0x7c]
	movs	r1, #0xa6
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r4, r0, #0
	adds	r4, #9
	str	r4, [r7, #0x10]
	ldr	r1, [pc, #0x24]
	ldr	r3, [r7, #4]
	lsls	r0, r3, #4
	adds	r1, #8
	adds	r0, r0, r1
	ldr	r2, [r0]
	cmp	r2, #8
	bgt	.L080CD48C
	cmp	r2, #0
	bne	.L080CD460
	movs	r0, #0x9f
	lsls	r0, r0, #2
	add	r0, ip
	ldrb	r0, [r0]
	adds	r5, r3, #0
	cmp	r0, #0
	bne	.L080CD47A
	adds	r2, r5, #0
	b	.L080CD47A
	.word	0x8A740000
	.byte	0x11
	.byte	0x08
.L080CD460:
	adds	r5, r3, #0
	cmp	r2, r6
	ble	.L080CD47A
	adds	r3, r6, #0
.L080CD468:
	cmp	r3, #4
	bgt	.L080CD470
	adds	r2, r3, #0
	b	.L080CD476
.L080CD470:
	lsls	r0, r2, #4
	adds	r0, r0, r1
	ldr	r2, [r0]
.L080CD476:
	cmp	r2, r3
	bgt	.L080CD468
.L080CD47A:
	cmp	r2, #4
	bne	.L080CD4CE
	ldr	r1, [r7, #8]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	bne	.L080CD4CE
	cmp	r1, #4
	ble	.L080CD4CE
	b	.L080CD4CC
.L080CD48C:
	cmp	r2, #9
	bne	.L080CD4A2
	movs	r1, #0x9f
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldrb	r0, [r0]
	adds	r5, r3, #0
	cmp	r0, #0
	bne	.L080CD4BC
	movs	r2, #0
	b	.L080CD4BC
.L080CD4A2:
	adds	r5, r3, #0
	cmp	r2, r4
	ble	.L080CD4BC
	adds	r3, r4, #0
.L080CD4AA:
	cmp	r3, #0xd
	bgt	.L080CD4B2
	adds	r2, r3, #0
	b	.L080CD4B8
.L080CD4B2:
	lsls	r0, r2, #4
	adds	r0, r0, r1
	ldr	r2, [r0]
.L080CD4B8:
	cmp	r2, r3
	bgt	.L080CD4AA
.L080CD4BC:
	cmp	r2, #0xd
	bne	.L080CD4CE
	ldr	r1, [r7, #8]
	ldr	r0, [r7, #0x10]
	cmp	r1, r0
	bne	.L080CD4CE
	cmp	r1, #0xd
	ble	.L080CD4CE
.L080CD4CC:
	adds	r2, r1, #0
.L080CD4CE:
	cmp	r2, r5
	beq	.L080CD4D6
	str	r5, [r7, #8]
	str	r2, [r7, #4]
.L080CD4D6:
	adds	r0, r2, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080CD410, .-func_080CD410

@ ------------------------------------------------------------
@ func_080CD4E0  @ ROM 0x0CD4E0  (170 bytes, 82 ins)  [Stan: func_080CDCD0 @ 080CDCD0]
@   refs: 0x08118A74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD4E0
	.type func_080CD4E0, %function
func_080CD4E0:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	ldr	r1, [r5]
	ldr	r7, [r1, #0x78]
	movs	r2, #0xa6
	lsls	r2, r2, #2
	adds	r0, r7, r2
	ldr	r6, [r0]
	str	r6, [r5, #0xc]
	ldr	r1, [r1, #0x7c]
	mov	ip, r1
	adds	r0, r2, #0
	add	r0, ip
	ldr	r0, [r0]
	adds	r4, r0, #0
	adds	r4, #9
	str	r4, [r5, #0x10]
	ldr	r1, [pc, #0x24]
	ldr	r3, [r5, #4]
	lsls	r0, r3, #4
	adds	r1, #0xc
	adds	r0, r0, r1
	ldr	r2, [r0]
	cmp	r2, #8
	bgt	.L080CD544
	cmp	r2, #0
	bne	.L080CD52C
	movs	r1, #0x9f
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD56E
	movs	r2, #9
	b	.L080CD56E
	.word	0x8A740000
	.byte	0x11
	.byte	0x08
.L080CD52C:
	cmp	r2, r6
	ble	.L080CD56E
	cmp	r3, #0x11
	bne	.L080CD53E
	movs	r2, #1
	b	.L080CD56E
.L080CD538:
	lsls	r0, r2, #4
	adds	r0, r0, r1
	ldr	r2, [r0]
.L080CD53E:
	cmp	r2, #8
	ble	.L080CD538
	b	.L080CD56E
.L080CD544:
	cmp	r2, #9
	bne	.L080CD558
	movs	r0, #0x9f
	lsls	r0, r0, #2
	add	r0, ip
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CD56E
	movs	r2, #0
	b	.L080CD56E
.L080CD558:
	cmp	r2, r4
	ble	.L080CD56E
	cmp	r4, #0xd
	bgt	.L080CD56A
	movs	r2, #1
	b	.L080CD56E
.L080CD564:
	lsls	r0, r2, #4
	adds	r0, r0, r1
	ldr	r2, [r0]
.L080CD56A:
	cmp	r2, #8
	bgt	.L080CD564
.L080CD56E:
	cmp	r2, #0xa
	bne	.L080CD57A
	ldr	r0, [r5, #8]
	cmp	r0, #0xe
	bne	.L080CD57A
	movs	r2, #0xe
.L080CD57A:
	cmp	r2, r3
	beq	.L080CD582
	str	r3, [r5, #8]
	str	r2, [r5, #4]
.L080CD582:
	adds	r0, r2, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080CD4E0, .-func_080CD4E0

@ ------------------------------------------------------------
@ func_080CD58C  @ ROM 0x0CD58C  (46 bytes, 23 ins)  [Stan: func_080CDD7C @ 080CDD7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD58C
	.type func_080CD58C, %function
func_080CD58C:
	push	{lr}
	adds	r1, r0, #0
	movs	r3, #0xa
	ldr	r2, [r1, #4]
	cmp	r2, #8
	bgt	.L080CD59E
	ldr	r0, [r1]
	ldr	r0, [r0, #0x7c]
	b	.L080CD5A4
.L080CD59E:
	ldr	r0, [r1]
	ldr	r0, [r0, #0x78]
	movs	r3, #1
.L080CD5A4:
	cmp	r0, #0
	bne	.L080CD5AA
	adds	r3, r2, #0
.L080CD5AA:
	ldr	r0, [r1, #4]
	cmp	r3, r0
	beq	.L080CD5B4
	str	r0, [r1, #8]
	str	r3, [r1, #4]
.L080CD5B4:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.size func_080CD58C, .-func_080CD58C

@ ------------------------------------------------------------
@ func_080CD5BC  @ ROM 0x0CD5BC  (38 bytes, 19 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD5BC
	.type func_080CD5BC, %function
func_080CD5BC:
	push	{r4, lr}
	ldr	r3, [r0]
	ldr	r2, [r3, #0x78]
	movs	r4, #0xa6
	lsls	r4, r4, #2
	adds	r2, r2, r4
	ldr	r2, [r2]
	str	r2, [r0, #0xc]
	ldr	r2, [r3, #0x7c]
	adds	r2, r2, r4
	ldr	r2, [r2]
	adds	r2, #9
	str	r2, [r0, #0x10]
	ldr	r2, [r0, #4]
	str	r2, [r0, #8]
	str	r1, [r0, #4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080CD5BC, .-func_080CD5BC

@ ------------------------------------------------------------
@ func_080CD5E4  @ ROM 0x0CD5E4  (844 bytes, 399 ins)  [Stan: func_080CDDD4 @ 080CDDD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD5E4
	.type func_080CD5E4, %function
func_080CD5E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	adds	r7, r0, #0
	adds	r6, r7, #0
	adds	r6, #0x88
	movs	r4, #0
	movs	r0, #1
	mov	sl, r0
	mov	r1, sl
	strb	r1, [r6]
	ldr	r1, [r7]
	ldr	r2, [r7, #4]
	add	r5, sp, #0x4c
	adds	r0, r5, #0
	bl	func_080CD930
	ldrb	r0, [r5]
	movs	r2, #0x54
	adds	r2, r2, r7
	mov	r8, r2
	movs	r1, #0
	strh	r0, [r2]
	ldrb	r0, [r5, #1]
	adds	r5, r7, #0
	adds	r5, #0x56
	strh	r0, [r5]
	mov	r0, sp
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [sp, #0xc]
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r4, [sp, #0x14]
	strb	r1, [r0, #0x18]
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L080CD63E
	b	.L080CD920
.L080CD63E:
	ldr	r0, [r7]
	adds	r0, #0x88
	ldr	r0, [r0]
	adds	r4, r7, #0
	adds	r4, #0x58
	cmp	r0, #3
	bne	.L080CD652
	adds	r0, r4, #0
	bl	func_0805E634
.L080CD652:
	add	r3, sp, #0x1c
	mov	sb, r3
	ldr	r1, [r7, #0x58]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r7, #0x5c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0x6c
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	mov	r2, r8
	ldrh	r0, [r2]
	strh	r0, [r1]
	ldrh	r0, [r5]
	strh	r0, [r1, #2]
	mov	r0, sp
	movs	r5, #1
	mov	r3, sl
	strh	r3, [r0, #8]
	adds	r4, r7, #0
	adds	r4, #0x1c
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	adds	r6, r7, #0
	adds	r6, #0x14
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	mov	r0, sp
	strb	r5, [r0, #0x18]
	ldr	r0, [r7]
	bl	func_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	str	r4, [sp, #0x60]
	cmp	r1, #0
	beq	.L080CD6CA
	mov	r4, sb
	ldrh	r2, [r4, #4]
.L080CD6CA:
	mov	r3, sp
	bl	func_0805E6E0
	ldr	r0, [r7]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x24]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x24
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CD6F0
	ldrh	r3, [r1, #4]
.L080CD6F0:
	str	r4, [sp, #0x68]
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x34]
	adds	r2, r2, r6
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r0, sp, #0x3c
	mov	sb, r0
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080CD730
	cmp	r1, #0
	beq	.L080CD71C
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD71C:
	ldr	r5, [sp, #0x68]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r6, sp
	adds	r6, #0x2c
	str	r6, [sp, #0x64]
	b	.L080CD806
	.word	0x06010000
.L080CD730:
	mov	r8, r1
	mov	r0, sl
	str	r0, [sp, #0x54]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x50]
	add	r1, sp, #0x54
	add	r0, sp, #0x50
	cmp	r4, #1
	bhs	.L080CD74C
	adds	r0, r1, #0
.L080CD74C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CD76A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080CD76E
	mov	r0, sl
	bl	func_080D3378
	b	.L080CD76E
.L080CD76A:
	movs	r0, #0
	mov	sl, r0
.L080CD76E:
	adds	r5, r0, #0
	str	r5, [sp, #0x6c]
	ldr	r3, [sp, #0x68]
	ldr	r2, [r3]
	adds	r3, r5, #0
	mov	r4, sp
	adds	r4, #0x2c
	str	r4, [sp, #0x64]
	cmp	r2, r8
	beq	.L080CD79A
.L080CD782:
	cmp	r3, #0
	beq	.L080CD792
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD792:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080CD782
.L080CD79A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x54]
	cmp	r0, #1
	bne	.L080CD7B6
	cmp	r5, #0
	beq	.L080CD7B2
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD7B2:
	adds	r5, #0x10
	b	.L080CD7DE
.L080CD7B6:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080CD7DC
.L080CD7BE:
	cmp	r2, #0
	beq	.L080CD7CE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD7CE:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	r8, r0
	adds	r2, #0x10
	mov	r1, r8
	cmp	r1, #0
	bne	.L080CD7BE
.L080CD7DC:
	adds	r5, r2, #0
.L080CD7DE:
	ldr	r3, [sp, #0x68]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CD7F0
.L080CD7EA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CD7EA
.L080CD7F0:
	cmp	r0, #0
	beq	.L080CD7F8
	bl	func_080CFAE4
.L080CD7F8:
	ldr	r0, [sp, #0x6c]
	add	r0, sl
	ldr	r4, [sp, #0x6c]
	ldr	r6, [sp, #0x68]
	str	r4, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CD806:
	ldr	r0, [r7]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x2c]
	ldr	r7, [sp, #0x60]
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x2c]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CD828
	ldr	r0, [sp, #0x64]
	ldrh	r3, [r0, #4]
.L080CD828:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x2c]
	adds	r2, r2, r1
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r2, sp, #0x3c
	mov	r8, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CD860
	cmp	r1, #0
	beq	.L080CD854
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD854:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CD920
	.word	0x05000200
.L080CD860:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x5c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x58]
	add	r1, sp, #0x5c
	add	r0, sp, #0x58
	cmp	r4, #1
	bhs	.L080CD878
	adds	r0, r1, #0
.L080CD878:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CD896
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CD89A
	mov	r0, sb
	bl	func_080D3378
	b	.L080CD89A
.L080CD896:
	movs	r0, #0
	mov	sb, r0
.L080CD89A:
	adds	r5, r0, #0
	str	r5, [sp, #0x6c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080CD8BE
.L080CD8A6:
	cmp	r3, #0
	beq	.L080CD8B6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD8B6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CD8A6
.L080CD8BE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x5c]
	cmp	r0, #1
	bne	.L080CD8DA
	cmp	r5, #0
	beq	.L080CD8D6
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD8D6:
	adds	r5, #0x10
	b	.L080CD8FC
.L080CD8DA:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CD8FA
.L080CD8E2:
	cmp	r2, #0
	beq	.L080CD8F2
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CD8F2:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CD8E2
.L080CD8FA:
	adds	r5, r2, #0
.L080CD8FC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CD90C
.L080CD906:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CD906
.L080CD90C:
	cmp	r0, #0
	beq	.L080CD914
	bl	func_080CFAE4
.L080CD914:
	ldr	r0, [sp, #0x6c]
	add	r0, sb
	ldr	r1, [sp, #0x6c]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CD920:
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CD5E4, .-func_080CD5E4

@ ------------------------------------------------------------
@ func_080CD930  @ ROM 0x0CD930  (98 bytes, 45 ins)  [Stan: func_080CE120 @ 080CE120]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD930
	.type func_080CD930, %function
func_080CD930:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	cmp	r2, #0
	beq	.L080CD94A
	cmp	r2, #9
	beq	.L080CD95A
	cmp	r2, #8
	bgt	.L080CD976
	ldr	r1, [r1, #0x78]
	cmp	r1, #0
	beq	.L080CD986
	b	.L080CD96A
.L080CD94A:
	ldr	r1, [r1, #0x78]
	cmp	r1, #0
	beq	.L080CD986
	mov	r0, sp
	bl	func_080CB954
	ldr	r3, [sp]
	b	.L080CD986
.L080CD95A:
	ldr	r1, [r1, #0x7c]
	cmp	r1, #0
	beq	.L080CD986
	add	r0, sp, #4
	bl	func_080CCD68
	ldr	r3, [sp, #4]
	b	.L080CD986
.L080CD96A:
	subs	r2, #1
	add	r0, sp, #8
	bl	func_080CB944
	ldr	r3, [sp, #8]
	b	.L080CD986
.L080CD976:
	ldr	r1, [r1, #0x7c]
	cmp	r1, #0
	beq	.L080CD986
	subs	r2, #0xa
	add	r0, sp, #0xc
	bl	func_080CCD44
	ldr	r3, [sp, #0xc]
.L080CD986:
	str	r3, [r4]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080CD930, .-func_080CD930

@ ------------------------------------------------------------
@ func_080CD994  @ ROM 0x0CD994  (22 bytes, 11 ins)  [Stan: func_080CE184 @ 080CE184]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD994
	.type func_080CD994, %function
func_080CD994:
	push	{lr}
	cmp	r1, #8
	bgt	.L080CD9A0
	lsls	r0, r2, #3
	subs	r0, #1
	b	.L080CD9A4
.L080CD9A0:
	lsls	r0, r2, #3
	subs	r0, #0xa
.L080CD9A4:
	adds	r0, r1, r0
	pop	{r1}
	bx	r1
	.size func_080CD994, .-func_080CD994

@ ------------------------------------------------------------
@ func_080CD9AC  @ ROM 0x0CD9AC  (36 bytes, 17 ins)  [Stan: func_080CE19C @ 080CE19C]
@   refs: 0x080E7A0C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD9AC
	.type func_080CD9AC, %function
func_080CD9AC:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080CCD88
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #0x8c
	movs	r1, #0
	str	r1, [r0]
	adds	r0, #4
	str	r1, [r0]
	adds	r0, #4
	str	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E7A0C
	.size func_080CD9AC, .-func_080CD9AC

@ ------------------------------------------------------------
@ func_080CD9D4  @ ROM 0x0CD9D4  (208 bytes, 17 ins)  [Stan: func_080CE1C4 @ 080CE1C4]
@   refs: 0x080CD9F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CD9D4
	.type func_080CD9D4, %function
func_080CD9D4:
	push	{lr}
	sub	sp, #4
	mov	r0, sp
	strb	r1, [r0]
	bl	func_0800DB10
	subs	r0, #5
	cmp	r0, #0x28
	bhi	.L080CDA9C
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080CD9F4
	.word	0x080CDA98
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA98
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA98
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA98
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA98
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA9C
	.word	0x080CDA98
	.word	0xE0002001
.L080CDA9C:
	movs	r0, #0
	add	sp, #4
	pop	{r1}
	bx	r1
	.size func_080CD9D4, .-func_080CD9D4

@ ------------------------------------------------------------
@ func_080CDAA4  @ ROM 0x0CDAA4  (48 bytes, 19 ins)  [Stan: func_080CE294 @ 080CE294]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDAA4
	.type func_080CDAA4, %function
func_080CDAA4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080CCE30
	adds	r4, #0x80
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08050C24
	adds	r0, r4, #0
	movs	r1, #8
	bl	func_08050C24
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080CDAA4, .-func_080CDAA4

@ ------------------------------------------------------------
@ func_080CDAD4  @ ROM 0x0CDAD4  (56 bytes, 24 ins)  [Stan: func_080CE2C4 @ 080CE2C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDAD4
	.type func_080CDAD4, %function
func_080CDAD4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080CDAE4
	bl	func_080CD5E4
.L080CDAE4:
	adds	r0, r4, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080CDAF2
	bl	func_080CE4F8
.L080CDAF2:
	adds	r0, r4, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080CDB00
	bl	func_080CDFA0
.L080CDB00:
	adds	r0, r4, #0
	bl	func_080CD0B0
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080CDAD4, .-func_080CDAD4

@ ------------------------------------------------------------
@ func_080CDB0C  @ ROM 0x0CDB0C  (218 bytes, 98 ins)  [Stan: func_080CE2FC @ 080CE2FC]
@   refs: 0x082AD1F0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDB0C
	.type func_080CDB0C, %function
func_080CDB0C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r4, r7, #0
	stm	r4!, {r1}
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r4, r7, #0
	adds	r4, #0xc
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r6, r7, #0
	adds	r6, #0x1c
	ldr	r1, [pc, #0x98]
	adds	r0, r6, #0
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x4c
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x64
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
	strh	r4, [r0, #2]
	adds	r0, #4
	adds	r1, r6, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x9c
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
	str	r4, [r0]
	adds	r5, r7, #0
	adds	r5, #0xc0
	str	r4, [r5, #4]
	movs	r0, #0xc
	bl	func_080CFA7C
	cmp	r0, #0
	bne	.L080CDBD6
	movs	r0, #0xc
	bl	func_080D3378
.L080CDBD6:
	str	r0, [r0]
	str	r0, [r0, #4]
	str	r0, [r5, #4]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x082AD1F0
	.size func_080CDB0C, .-func_080CDB0C

@ ------------------------------------------------------------
@ func_080CDBEC  @ ROM 0x0CDBEC  (160 bytes, 70 ins)  [Stan: func_080CE3DC @ 080CE3DC]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDBEC
	.type func_080CDBEC, %function
func_080CDBEC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r0, #0xc0
	ldr	r0, [r0, #4]
	ldr	r1, [r0]
	str	r1, [sp]
	str	r0, [sp, #4]
	b	.L080CDC1C
.L080CDC00:
	ldr	r0, [sp]
	ldr	r1, [r0, #8]
	cmp	r1, #0
	beq	.L080CDC14
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080CDC14:
	ldr	r0, [sp]
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r1, [sp, #4]
.L080CDC1C:
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080CDC00
	adds	r4, r5, #0
	adds	r4, #0xc0
	adds	r0, r4, #0
	bl	func_080E4CAC
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080CDC3A
	bl	func_080CFAE4
.L080CDC3A:
	ldr	r0, [pc, #0x50]
	str	r0, [r5, #0x1c]
	adds	r4, r5, #0
	adds	r4, #0x14
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r4, r5, #4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L080CDC84
	adds	r0, r5, #0
	bl	func_08000608
.L080CDC84:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080CDBEC, .-func_080CDBEC

@ ------------------------------------------------------------
@ func_080CDC90  @ ROM 0x0CDC90  (144 bytes, 66 ins)  [Stan: func_080CE480 @ 080CE480]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDC90
	.type func_080CDC90, %function
func_080CDC90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sl, r0
	mov	r8, r1
	adds	r5, r2, #0
	mov	sb, r3
	ldr	r6, [sp, #0x34]
	ldr	r4, [sp, #0x38]
	ldr	r7, [sp, #0x3c]
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	movs	r0, #0x20
	bl	func_080005D4
	str	r6, [sp]
	str	r4, [sp, #4]
	str	r7, [sp, #8]
	mov	r1, r8
	adds	r2, r5, #0
	mov	r3, sb
	bl	func_0804E880
	adds	r4, r0, #0
	mov	r0, sl
	adds	r0, #0xc0
	ldr	r0, [r0, #4]
	str	r0, [sp, #0x10]
	movs	r0, #0xc
	bl	func_080CFA7C
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080CDCE6
	movs	r0, #0xc
	bl	func_080D3378
	adds	r2, r0, #0
.L080CDCE6:
	adds	r0, r2, #0
	adds	r0, #8
	cmp	r0, #0
	beq	.L080CDCF0
	str	r4, [r2, #8]
.L080CDCF0:
	ldr	r0, [sp, #0x10]
	ldr	r1, [r0, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
	str	r2, [r1]
	str	r2, [r0, #4]
	str	r2, [sp, #0xc]
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CDC90, .-func_080CDC90

@ ------------------------------------------------------------
@ func_080CDD20  @ ROM 0x0CDD20  (134 bytes, 61 ins)  [Stan: func_080CE510 @ 080CE510]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDD20
	.type func_080CDD20, %function
func_080CDD20:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	mov	r8, r1
	mov	sb, r2
	adds	r5, r3, #0
	ldr	r4, [sp, #0x2c]
	ldr	r6, [sp, #0x30]
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	movs	r0, #0x1c
	bl	func_080005D4
	str	r4, [sp]
	str	r6, [sp, #4]
	mov	r1, r8
	mov	r2, sb
	adds	r3, r5, #0
	bl	func_0804EC10
	adds	r4, r0, #0
	adds	r0, r7, #0
	adds	r0, #0xc0
	ldr	r0, [r0, #4]
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080CFA7C
	adds	r2, r0, #0
	cmp	r2, #0
	bne	.L080CDD70
	movs	r0, #0xc
	bl	func_080D3378
	adds	r2, r0, #0
.L080CDD70:
	adds	r0, r2, #0
	adds	r0, #8
	cmp	r0, #0
	beq	.L080CDD7A
	str	r4, [r2, #8]
.L080CDD7A:
	ldr	r0, [sp, #0xc]
	ldr	r1, [r0, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
	str	r2, [r1]
	str	r2, [r0, #4]
	str	r2, [sp, #8]
	ldr	r0, [r7]
	bl	func_08008948
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	add	sp, #0x10
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CDD20, .-func_080CDD20

@ ------------------------------------------------------------
@ func_080CDDA8  @ ROM 0x0CDDA8  (492 bytes, 233 ins)  [Stan: func_080CE598 @ 080CE598]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDDA8
	.type func_080CDDA8, %function
func_080CDDA8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x60
	adds	r6, r0, #0
	adds	r0, #0x50
	ldr	r1, [r6, #0x50]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x54]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xc
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [r6]
	bl	func_08008918
	adds	r5, r0, #0
	add	r4, sp, #0x1c
	ldr	r0, [sp, #0x1c]
	mov	r8, r0
	adds	r0, r6, #0
	adds	r0, #0x14
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x1c]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CDDF2
	ldrh	r3, [r4, #4]
.L080CDDF2:
	str	r5, [sp, #0x58]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x50]
	adds	r2, r2, r1
	add	r0, sp, #0x2c
	mov	r1, r8
	bl	func_08008F14
	add	r2, sp, #0x2c
	mov	sb, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CDE4C
	cmp	r1, #0
	beq	.L080CDE1E
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CDE1E:
	ldr	r7, [sp, #0x58]
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	adds	r0, r6, #0
	adds	r0, #0x4c
	str	r0, [sp, #0x4c]
	adds	r1, r6, #0
	adds	r1, #0x4e
	str	r1, [sp, #0x50]
	adds	r2, r6, #0
	adds	r2, #0x84
	str	r2, [sp, #0x44]
	adds	r3, r6, #0
	adds	r3, #0x86
	str	r3, [sp, #0x48]
	adds	r4, r6, #0
	adds	r4, #0xbc
	str	r4, [sp, #0x54]
	b	.L080CDF32
	.word	0x02000000
	.byte	0x00
	.byte	0x05
.L080CDE4C:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x40]
	ldr	r5, [sp, #0x58]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x3c]
	add	r1, sp, #0x40
	add	r0, sp, #0x3c
	cmp	r4, #1
	bhs	.L080CDE66
	adds	r0, r1, #0
.L080CDE66:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CDE84
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080CDE88
	mov	r0, sl
	bl	func_080D3378
	b	.L080CDE88
.L080CDE84:
	movs	r0, #0
	mov	sl, r0
.L080CDE88:
	adds	r5, r0, #0
	str	r5, [sp, #0x5c]
	ldr	r7, [sp, #0x58]
	ldr	r2, [r7]
	adds	r3, r5, #0
	adds	r0, r6, #0
	adds	r0, #0x4c
	str	r0, [sp, #0x4c]
	adds	r1, r6, #0
	adds	r1, #0x4e
	str	r1, [sp, #0x50]
	adds	r4, r6, #0
	adds	r4, #0x84
	str	r4, [sp, #0x44]
	adds	r5, r6, #0
	adds	r5, #0x86
	str	r5, [sp, #0x48]
	adds	r7, r6, #0
	adds	r7, #0xbc
	str	r7, [sp, #0x54]
	cmp	r2, r8
	beq	.L080CDECC
.L080CDEB4:
	cmp	r3, #0
	beq	.L080CDEC4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CDEC4:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080CDEB4
.L080CDECC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x40]
	cmp	r0, #1
	bne	.L080CDEE8
	cmp	r5, #0
	beq	.L080CDEE4
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CDEE4:
	adds	r5, #0x10
	b	.L080CDF0A
.L080CDEE8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CDF08
.L080CDEF0:
	cmp	r2, #0
	beq	.L080CDF00
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CDF00:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CDEF0
.L080CDF08:
	adds	r5, r2, #0
.L080CDF0A:
	ldr	r7, [sp, #0x58]
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CDF1C
.L080CDF16:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CDF16
.L080CDF1C:
	cmp	r0, #0
	beq	.L080CDF24
	bl	func_080CFAE4
.L080CDF24:
	ldr	r0, [sp, #0x5c]
	add	r0, sl
	ldr	r1, [sp, #0x5c]
	ldr	r2, [sp, #0x58]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080CDF32:
	movs	r5, #0
	movs	r1, #0xe8
	ldr	r3, [sp, #0x4c]
	strh	r1, [r3]
	movs	r0, #0x28
	ldr	r4, [sp, #0x50]
	strh	r0, [r4]
	ldr	r7, [sp, #0x44]
	strh	r1, [r7]
	movs	r0, #0x50
	ldr	r1, [sp, #0x48]
	strh	r0, [r1]
	ldr	r2, [sp, #0x54]
	ldr	r1, [r2]
	adds	r1, #1
	ldr	r2, [pc, #0x40]
	str	r5, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	adds	r0, r6, #0
	movs	r3, #0x20
	bl	func_080CDD20
	ldr	r1, [pc, #0x34]
	movs	r0, #1
	str	r0, [sp]
	str	r5, [sp, #4]
	str	r4, [sp, #8]
	adds	r0, r6, #0
	movs	r2, #0x2d
	movs	r3, #1
	bl	func_080CDC90
	ldr	r2, [pc, #0x24]
	str	r5, [sp]
	str	r4, [sp, #4]
	adds	r0, r6, #0
	movs	r1, #8
	movs	r3, #0x20
	bl	func_080CDD20
	add	sp, #0x60
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600F0F6
	.word	0x0600F0F8
	.word	0x0600F0FA
	.size func_080CDDA8, .-func_080CDDA8

@ ------------------------------------------------------------
@ func_080CDFA0  @ ROM 0x0CDFA0  (972 bytes, 457 ins)  [Stan: func_080CE790 @ 080CE790]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CDFA0
	.type func_080CDFA0, %function
func_080CDFA0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x64
	adds	r6, r0, #0
	adds	r3, r6, #0
	adds	r3, #0x80
	movs	r1, #0
	movs	r0, #1
	mov	r8, r0
	mov	r2, r8
	strb	r2, [r3]
	adds	r0, r6, #0
	adds	r0, #0xb8
	strb	r2, [r0]
	mov	r0, sp
	movs	r2, #0
	strh	r1, [r0]
	strh	r1, [r0, #2]
	strh	r1, [r0, #4]
	strh	r1, [r0, #6]
	strh	r1, [r0, #8]
	str	r1, [sp, #0xc]
	strb	r2, [r0, #0x10]
	strb	r2, [r0, #0x11]
	str	r1, [sp, #0x14]
	strb	r2, [r0, #0x18]
	ldrb	r0, [r3]
	cmp	r0, #0
	bne	.L080CDFE2
	b	.L080CE1A0
.L080CDFE2:
	ldr	r0, [r6]
	adds	r0, #0x88
	ldr	r0, [r0]
	adds	r4, r6, #0
	adds	r4, #0x50
	cmp	r0, #3
	bne	.L080CDFF6
	adds	r0, r4, #0
	bl	func_0805E634
.L080CDFF6:
	add	r7, sp, #0x1c
	ldr	r1, [r6, #0x50]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x54]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r7, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0x64
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0x4c
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x4e
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	mov	r0, sp
	movs	r4, #1
	mov	r5, r8
	strh	r5, [r0, #8]
	adds	r0, r6, #0
	adds	r0, #0x14
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	adds	r5, r6, #4
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	mov	r0, sp
	strb	r4, [r0, #0x18]
	ldr	r0, [r6]
	bl	func_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080CE06A
	ldrh	r2, [r7, #4]
.L080CE06A:
	mov	r3, sp
	bl	func_0805E6E0
	ldr	r0, [r6]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r7, [sp, #0x24]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x24
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CE090
	ldrh	r3, [r1, #4]
.L080CE090:
	str	r4, [sp, #0x5c]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x3c
	adds	r1, r7, #0
	bl	func_08008F14
	add	r1, sp, #0x3c
	mov	sb, r1
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080CE0CC
	cmp	r1, #0
	beq	.L080CE0BC
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE0BC:
	ldr	r5, [sp, #0x5c]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CE1A0
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080CE0CC:
	str	r1, [sp, #0x60]
	mov	r7, r8
	str	r7, [sp, #0x50]
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1]
	ldr	r2, [sp, #0x60]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L080CE0E8
	adds	r0, r1, #0
.L080CE0E8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CE106
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080CE10A
	mov	r0, sl
	bl	func_080D3378
	b	.L080CE10A
.L080CE106:
	movs	r0, #0
	mov	sl, r0
.L080CE10A:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r3, [sp, #0x5c]
	ldr	r2, [r3]
	mov	r3, r8
	ldr	r4, [sp, #0x60]
	cmp	r2, r4
	beq	.L080CE134
.L080CE11A:
	cmp	r3, #0
	beq	.L080CE12A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE12A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x60]
	cmp	r2, r5
	bne	.L080CE11A
.L080CE134:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L080CE150
	cmp	r4, #0
	beq	.L080CE14C
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE14C:
	adds	r4, #0x10
	b	.L080CE178
.L080CE150:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080CE176
.L080CE158:
	cmp	r2, #0
	beq	.L080CE168
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE168:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L080CE158
.L080CE176:
	adds	r4, r2, #0
.L080CE178:
	ldr	r3, [sp, #0x5c]
	ldr	r2, [r3, #4]
	ldr	r0, [r3]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CE18A
.L080CE184:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CE184
.L080CE18A:
	cmp	r0, #0
	beq	.L080CE192
	bl	func_080CFAE4
.L080CE192:
	mov	r0, sl
	add	r0, r8
	mov	r5, r8
	ldr	r7, [sp, #0x5c]
	str	r5, [r7]
	str	r4, [r7, #4]
	str	r0, [r7, #0xc]
.L080CE1A0:
	adds	r0, r6, #0
	adds	r0, #0xb8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CE1AC
	b	.L080CE35C
.L080CE1AC:
	ldr	r0, [r6]
	adds	r0, #0x88
	ldr	r0, [r0]
	adds	r4, r6, #0
	adds	r4, #0x88
	cmp	r0, #3
	bne	.L080CE1C0
	adds	r0, r4, #0
	bl	func_0805E634
.L080CE1C0:
	add	r7, sp, #0x1c
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r6, #0
	adds	r0, #0x8c
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r7, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0x9c
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	adds	r0, r6, #0
	adds	r0, #0x84
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x86
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	mov	r0, sp
	movs	r4, #1
	movs	r5, #1
	mov	sb, r5
	mov	r1, sb
	strh	r1, [r0, #8]
	adds	r0, r6, #0
	adds	r0, #0x14
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	adds	r5, r6, #0
	adds	r5, #0xc
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	mov	r0, sp
	strb	r4, [r0, #0x18]
	ldr	r0, [r6]
	bl	func_08008928
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080CE23E
	ldrh	r2, [r7, #4]
.L080CE23E:
	mov	r3, sp
	bl	func_0805E6E0
	ldr	r0, [r6]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r6, [sp, #0x24]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0x24
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CE264
	ldrh	r3, [r1, #4]
.L080CE264:
	adds	r5, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x2c]
	adds	r2, r2, r4
	add	r0, sp, #0x3c
	adds	r1, r6, #0
	bl	func_08008F14
	add	r6, sp, #0x3c
	mov	r8, r6
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CE29C
	cmp	r1, #0
	beq	.L080CE290
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE290:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CE35C
	.word	0x06010000
.L080CE29C:
	mov	sl, r1
	mov	r4, sb
	str	r4, [sp, #0x58]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L080CE2B4
	adds	r0, r1, #0
.L080CE2B4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CE2D2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CE2D6
	mov	r0, sb
	bl	func_080D3378
	b	.L080CE2D6
.L080CE2D2:
	movs	r0, #0
	mov	sb, r0
.L080CE2D6:
	adds	r4, r0, #0
	str	r4, [sp, #0x60]
	ldr	r2, [r5]
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080CE2FA
.L080CE2E2:
	cmp	r3, #0
	beq	.L080CE2F2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE2F2:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CE2E2
.L080CE2FA:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x58]
	cmp	r0, #1
	bne	.L080CE316
	cmp	r4, #0
	beq	.L080CE312
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE312:
	adds	r4, #0x10
	b	.L080CE338
.L080CE316:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CE336
.L080CE31E:
	cmp	r2, #0
	beq	.L080CE32E
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE32E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CE31E
.L080CE336:
	adds	r4, r2, #0
.L080CE338:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CE348
.L080CE342:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CE342
.L080CE348:
	cmp	r0, #0
	beq	.L080CE350
	bl	func_080CFAE4
.L080CE350:
	ldr	r0, [sp, #0x60]
	add	r0, sb
	ldr	r1, [sp, #0x60]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CE35C:
	add	sp, #0x64
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xB082B500
	.word	0x32BC1C02
	.word	0x31016011
	.word	0x23004A04
	.word	0x23209300
	.word	0xF7FF9301
	.word	0xB002FCCD
	.word	0x4700BC01
	.word	0x0600F0F6
	.size func_080CDFA0, .-func_080CDFA0

@ ------------------------------------------------------------
@ func_080CE390  @ ROM 0x0CE390  (60 bytes, 29 ins)  [Stan: func_080CEB80 @ 080CEB80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE390
	.type func_080CE390, %function
func_080CE390:
	push	{r4, lr}
	sub	sp, #8
	adds	r3, r0, #0
	adds	r1, r3, #0
	adds	r1, #0xbc
	ldr	r0, [r1]
	cmp	r0, #6
	bhi	.L080CE3A4
	adds	r0, #1
	b	.L080CE3A6
.L080CE3A4:
	movs	r0, #0
.L080CE3A6:
	str	r0, [r1]
	adds	r4, r3, #0
	adds	r4, #0xbc
	ldr	r1, [r4]
	adds	r1, #1
	ldr	r2, [pc, #0x18]
	movs	r0, #0
	str	r0, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r3, #0
	movs	r3, #0x20
	bl	func_080CDD20
	ldr	r0, [r4]
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x0600F0F6
	.size func_080CE390, .-func_080CE390

@ ------------------------------------------------------------
@ func_080CE3D0  @ ROM 0x0CE3D0  (60 bytes, 29 ins)  [Stan: func_080CEBC0 @ 080CEBC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE3D0
	.type func_080CE3D0, %function
func_080CE3D0:
	push	{r4, lr}
	sub	sp, #8
	adds	r3, r0, #0
	adds	r1, r3, #0
	adds	r1, #0xbc
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080CE3E4
	subs	r0, #1
	b	.L080CE3E6
.L080CE3E4:
	movs	r0, #7
.L080CE3E6:
	str	r0, [r1]
	adds	r4, r3, #0
	adds	r4, #0xbc
	ldr	r1, [r4]
	adds	r1, #1
	ldr	r2, [pc, #0x18]
	movs	r0, #0
	str	r0, [sp]
	movs	r0, #0x20
	str	r0, [sp, #4]
	adds	r0, r3, #0
	movs	r3, #0x20
	bl	func_080CDD20
	ldr	r0, [r4]
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x0600F0F6
	.size func_080CE3D0, .-func_080CE3D0

@ ------------------------------------------------------------
@ func_080CE410  @ ROM 0x0CE410  (126 bytes, 57 ins)  [Stan: func_080CEC00 @ 080CEC00]
@   refs: 0x084DABB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE410
	.type func_080CE410, %function
func_080CE410:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r4, r7, #0
	stm	r4!, {r1}
	ldr	r1, [pc, #0x74]
	adds	r0, r4, #0
	bl	func_0805E410
	movs	r6, #0
	movs	r5, #0
	strh	r5, [r7, #0x34]
	strh	r5, [r7, #0x36]
	adds	r0, r7, #0
	adds	r0, #0x38
	adds	r1, r4, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0x4c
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
	adds	r0, #0x1c
	strb	r6, [r0]
	adds	r4, r7, #0
	adds	r4, #0x6c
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
	movs	r0, #0x12
	str	r0, [r7, #0x7c]
	adds	r0, r7, #0
	adds	r0, #0x80
	str	r5, [r0]
	adds	r0, #4
	strb	r6, [r0]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084DABB8
	.size func_080CE410, .-func_080CE410

@ ------------------------------------------------------------
@ func_080CE494  @ ROM 0x0CE494  (74 bytes, 35 ins)  [Stan: func_080CEC84 @ 080CEC84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE494
	.type func_080CE494, %function
func_080CE494:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r7, r2, #0
	adds	r0, #0x84
	movs	r1, #1
	strb	r1, [r0]
	subs	r0, #0x1c
	strb	r1, [r0]
.L080CE4A8:
	adds	r0, r5, #0
	adds	r0, #0x38
	bl	func_0805E634
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L080CE4A8
	ldr	r1, [r5]
	mov	r4, sp
	mov	r0, sp
	adds	r2, r6, #0
	bl	func_080CD930
	mov	r0, sp
	ldrb	r0, [r0]
	adds	r0, #8
	strh	r0, [r5, #0x34]
	ldrb	r0, [r4, #1]
	strh	r0, [r5, #0x36]
	str	r6, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r0, #0x80
	str	r7, [r0]
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CE494, .-func_080CE494

@ ------------------------------------------------------------
@ func_080CE4E0  @ ROM 0x0CE4E0  (24 bytes, 12 ins)  [Stan: func_080CECD0 @ 080CECD0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE4E0
	.type func_080CE4E0, %function
func_080CE4E0:
	adds	r2, r0, #0
	adds	r0, #0x84
	movs	r1, #0
	strb	r1, [r0]
	subs	r0, #0x1c
	strb	r1, [r0]
	movs	r0, #0x12
	str	r0, [r2, #0x7c]
	adds	r0, r2, #0
	adds	r0, #0x80
	str	r1, [r0]
	bx	lr
	.size func_080CE4E0, .-func_080CE4E0

@ ------------------------------------------------------------
@ func_080CE4F8  @ ROM 0x0CE4F8  (872 bytes, 414 ins)  [Stan: func_080CECE8 @ 080CECE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE4F8
	.type func_080CE4F8, %function
func_080CE4F8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	r8, r0
	adds	r0, #0x84
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080CE540
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, #0x94
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080CE540
	mov	r2, r8
	adds	r2, #0x80
	adds	r0, #0xbc
	ldr	r1, [r0]
	ldr	r0, [r2]
	cmp	r0, r1
	beq	.L080CE538
	mov	r2, r8
	ldr	r0, [r2, #0x7c]
	cmp	r0, #9
	ble	.L080CE538
	mov	r1, r8
	adds	r1, #0x68
	movs	r0, #0
	b	.L080CE53E
.L080CE538:
	mov	r1, r8
	adds	r1, #0x68
	movs	r0, #1
.L080CE53E:
	strb	r0, [r1]
.L080CE540:
	mov	r0, r8
	adds	r0, #0x68
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080CE54C
	b	.L080CE850
.L080CE54C:
	mov	r3, r8
	ldr	r0, [r3]
	adds	r0, #0x88
	ldr	r0, [r0]
	mov	r4, r8
	adds	r4, #0x38
	cmp	r0, #3
	bne	.L080CE562
	adds	r0, r4, #0
	bl	func_0805E634
.L080CE562:
	mov	r5, r8
	ldr	r1, [r5, #0x38]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x3c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r6, sp, #0x20
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r6]
	strh	r0, [r6, #2]
	strh	r0, [r6, #4]
	strh	r0, [r6, #6]
	strh	r0, [r6, #8]
	str	r0, [r6, #0xc]
	strb	r1, [r6, #0x10]
	strb	r1, [r6, #0x11]
	str	r0, [r6, #0x14]
	strb	r1, [r6, #0x18]
	mov	r1, sp
	ldr	r0, [sp]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080CE5A0
	ldrh	r2, [r1, #4]
.L080CE5A0:
	cmp	r2, #0
	bne	.L080CE5A6
	b	.L080CE850
.L080CE5A6:
	adds	r1, r6, #0
	mov	r0, r8
	adds	r0, #0x4c
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r4, r5, r7}
	stm	r1!, {r4, r5, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, r8
	ldrh	r0, [r1, #0x34]
	strh	r0, [r6]
	ldrh	r0, [r1, #0x36]
	strh	r0, [r6, #2]
	movs	r5, #1
	movs	r2, #1
	mov	sl, r2
	mov	r3, sl
	strh	r3, [r6, #8]
	mov	r4, r8
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	strh	r0, [r6, #4]
	mov	r7, r8
	adds	r7, #0x6c
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	strh	r0, [r6, #6]
	strb	r5, [r6, #0x18]
	mov	r5, r8
	ldr	r0, [r5]
	bl	func_08008928
	ldr	r1, [sp]
	mov	r3, sp
	movs	r2, #0
	str	r4, [sp, #0x5c]
	cmp	r1, #0
	beq	.L080CE600
	ldrh	r2, [r3, #4]
.L080CE600:
	adds	r3, r6, #0
	bl	func_0805E6E0
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_08008918
	adds	r5, r0, #0
	add	r4, sp, #8
	ldr	r2, [sp, #8]
	mov	sb, r2
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #8]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CE62A
	ldrh	r3, [r4, #4]
.L080CE62A:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x3c
	mov	r1, sb
	bl	func_08008F14
	add	r5, sp, #0x3c
	mov	sb, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CE668
	cmp	r1, #0
	beq	.L080CE656
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE656:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	mov	r4, sp
	adds	r4, #0x10
	str	r4, [sp, #0x60]
	b	.L080CE734
	.word	0x06010000
.L080CE668:
	str	r1, [sp, #0x64]
	mov	r5, sl
	str	r5, [sp, #0x50]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L080CE682
	adds	r0, r1, #0
.L080CE682:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CE6A0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080CE6A4
	mov	r0, sl
	bl	func_080D3378
	b	.L080CE6A4
.L080CE6A0:
	movs	r0, #0
	mov	sl, r0
.L080CE6A4:
	adds	r5, r0, #0
	str	r5, [sp, #0x68]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r0, sp
	adds	r0, #0x10
	str	r0, [sp, #0x60]
	ldr	r1, [sp, #0x64]
	cmp	r2, r1
	beq	.L080CE6D2
.L080CE6B8:
	cmp	r3, #0
	beq	.L080CE6C8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE6C8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x64]
	cmp	r2, r0
	bne	.L080CE6B8
.L080CE6D2:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L080CE6EE
	cmp	r5, #0
	beq	.L080CE6EA
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE6EA:
	adds	r5, #0x10
	b	.L080CE710
.L080CE6EE:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CE70E
.L080CE6F6:
	cmp	r2, #0
	beq	.L080CE706
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE706:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CE6F6
.L080CE70E:
	adds	r5, r2, #0
.L080CE710:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CE720
.L080CE71A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CE71A
.L080CE720:
	cmp	r0, #0
	beq	.L080CE728
	bl	func_080CFAE4
.L080CE728:
	ldr	r0, [sp, #0x68]
	add	r0, sl
	ldr	r7, [sp, #0x68]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CE734:
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x10]
	ldr	r2, [sp, #0x5c]
	ldr	r1, [r2, #4]
	adds	r0, r2, #0
	bl	func_080074C8
	adds	r2, r0, #0
	ldr	r0, [sp, #0x10]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080CE758
	ldr	r7, [sp, #0x60]
	ldrh	r3, [r7, #4]
.L080CE758:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x2c]
	adds	r2, r2, r0
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r1, sp, #0x3c
	mov	r8, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080CE790
	cmp	r1, #0
	beq	.L080CE784
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE784:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080CE850
	.word	0x05000200
.L080CE790:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x58]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L080CE7A8
	adds	r0, r1, #0
.L080CE7A8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CE7C6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080CE7CA
	mov	r0, sb
	bl	func_080D3378
	b	.L080CE7CA
.L080CE7C6:
	movs	r0, #0
	mov	sb, r0
.L080CE7CA:
	adds	r5, r0, #0
	str	r5, [sp, #0x68]
	ldr	r2, [r6]
	adds	r3, r5, #0
	cmp	r2, sl
	beq	.L080CE7EE
.L080CE7D6:
	cmp	r3, #0
	beq	.L080CE7E6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE7E6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CE7D6
.L080CE7EE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x58]
	cmp	r0, #1
	bne	.L080CE80A
	cmp	r5, #0
	beq	.L080CE806
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE806:
	adds	r5, #0x10
	b	.L080CE82C
.L080CE80A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080CE82A
.L080CE812:
	cmp	r2, #0
	beq	.L080CE822
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CE822:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CE812
.L080CE82A:
	adds	r5, r2, #0
.L080CE82C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080CE83C
.L080CE836:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080CE836
.L080CE83C:
	cmp	r0, #0
	beq	.L080CE844
	bl	func_080CFAE4
.L080CE844:
	ldr	r0, [sp, #0x68]
	add	r0, sb
	ldr	r1, [sp, #0x68]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080CE850:
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47706FC0
	.word	0x68003080
	.word	0x00004770
	.size func_080CE4F8, .-func_080CE4F8

@ ------------------------------------------------------------
@ func_080CE86C  @ ROM 0x0CE86C  (1698 bytes, 716 ins)  [Stan: func_080CF05C @ 080CF05C]
@   refs: 0x08118B94, 0x08118BA4, 0x08118BAC, 0x08118BB0, 0x08118BB4, 0x08118BBC, 0x08118BC8, 0x08118BD4 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CE86C
	.type func_080CE86C, %function
func_080CE86C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	mov	sb, r0
	adds	r7, r1, #0
	adds	r4, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r5, r3, #0x18
	adds	r0, r4, #0
	bl	func_0800DB10
	adds	r1, r0, #0
	movs	r0, #0
	mov	sl, r0
	mov	r0, sl
	strb	r0, [r7]
	cmp	r1, #0x50
	beq	.L080CE898
	b	.L080CEAA4
.L080CE898:
	cmp	r5, #0
	bne	.L080CE89E
	b	.L080CEEF4
.L080CE89E:
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldr	r4, [pc, #0x1e4]
	adds	r0, r0, r4
	bl	func_0800E4D0
	adds	r5, r0, #0
	mov	r1, sb
	ldr	r0, [r1, #8]
	adds	r0, r0, r4
	bl	func_0800E4DC
	adds	r6, r0, #0
	mov	r1, sb
	ldr	r0, [r1, #8]
	adds	r0, r0, r4
	bl	func_0800E4FC
	adds	r4, r0, #0
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #3
	bl	func_0804E98C
	add	r1, sp, #8
	adds	r0, r6, #0
	movs	r2, #3
	bl	func_0804E98C
	add	r1, sp, #0x10
	adds	r0, r4, #0
	movs	r2, #3
	bl	func_0804E98C
	ldr	r0, [pc, #0x1a8]
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CE914
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CE904
	adds	r4, r5, #0
.L080CE904:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r1, sl
	strb	r1, [r0]
.L080CE914:
	mov	sb, r7
	ldr	r0, [pc, #0x178]
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CE948
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CE938
	adds	r4, r5, #0
.L080CE938:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CE948:
	mov	r6, sb
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CE97C
	mov	r0, sp
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CE96A
	adds	r4, r5, #0
.L080CE96A:
	mov	r0, r8
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CE97C:
	ldr	r1, [pc, #0x114]
	mov	sb, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CE9B2
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CE9A0
	adds	r4, r5, #0
.L080CE9A0:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CE9B2:
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CE9E4
	add	r0, sp, #0x10
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CE9D2
	adds	r4, r5, #0
.L080CE9D2:
	mov	r0, r8
	add	r1, sp, #0x10
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CE9E4:
	ldr	r1, [pc, #0xb0]
	mov	sb, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEA1A
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEA08
	adds	r4, r5, #0
.L080CEA08:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEA1A:
	ldr	r1, [pc, #0x80]
	mov	sb, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEA50
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEA3E
	adds	r4, r5, #0
.L080CEA3E:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEA50:
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEA82
	add	r0, sp, #8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEA70
	adds	r4, r5, #0
.L080CEA70:
	mov	r0, r8
	add	r1, sp, #8
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEA82:
	ldr	r1, [pc, #0x1c]
	b	.L080CEEB2
	.word	0x1BD80000
	.word	0x8B940000
	.word	0x8BA40811
	.word	0x8BAC0811
	.word	0x8BB00811
	.word	0x8BB40811
	.word	0x8BBC0811
	.byte	0x11
	.byte	0x08
.L080CEAA4:
	cmp	r1, #0x4c
	bne	.L080CEB58
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldr	r1, [pc, #0x9c]
	adds	r0, r0, r1
	bl	func_0800E938
	mov	r1, sp
	movs	r2, #0xa
	bl	func_0804E98C
	ldr	r0, [pc, #0x90]
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEAEE
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEADE
	adds	r4, r5, #0
.L080CEADE:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r1, sl
	strb	r1, [r0]
.L080CEAEE:
	mov	r8, r7
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEB1E
	mov	r0, sp
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEB0E
	adds	r4, r5, #0
.L080CEB0E:
	adds	r0, r6, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEB1E:
	ldr	r0, [pc, #0x34]
	mov	sb, r0
	mov	r0, r8
	bl	func_080D3330
	mov	r1, r8
	adds	r6, r1, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	bne	.L080CEB36
	b	.L080CEEE2
.L080CEB36:
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEB44
	adds	r4, r5, #0
.L080CEB44:
	adds	r0, r6, #0
	mov	r1, sb
	b	.L080CEED6
	.word	0x1BD80000
	.word	0x8BC80000
	.word	0x8BD40811
	.byte	0x11
	.byte	0x08
.L080CEB58:
	cmp	r1, #0
	beq	.L080CEB6C
	cmp	r1, #8
	beq	.L080CEB6C
	cmp	r1, #0x10
	beq	.L080CEB6C
	cmp	r1, #0x18
	beq	.L080CEB6C
	cmp	r1, #0x28
	bne	.L080CEC58
.L080CEB6C:
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldr	r1, [pc, #0xd8]
	adds	r0, r0, r1
	ldrb	r1, [r4]
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #0x18
	strb	r1, [r0]
	bl	func_0800DB6C
	adds	r6, r0, #0
	ldr	r0, [pc, #0xc8]
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r7, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEBBC
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEBAA
	adds	r4, r5, #0
.L080CEBAA:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEBBC:
	ldrb	r0, [r6]
	cmp	r0, #0xd
	beq	.L080CEBE6
	movs	r5, #0
.L080CEBC4:
	ldrb	r4, [r6]
	adds	r6, #1
	cmp	r4, #0
	beq	.L080CEBE0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r0, #1
	cmp	r1, #0x63
	bhi	.L080CEBE0
	adds	r0, r7, r0
	strb	r4, [r0]
	adds	r0, r7, r1
	strb	r5, [r0]
.L080CEBE0:
	ldrb	r0, [r6]
	cmp	r0, #0xd
	bne	.L080CEBC4
.L080CEBE6:
	ldr	r1, [pc, #0x6c]
	mov	sb, r1
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r7, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEC1C
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEC0A
	adds	r4, r5, #0
.L080CEC0A:
	mov	r0, r8
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEC1C:
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L080CEC24
	b	.L080CEEE2
.L080CEC24:
	movs	r5, #0
.L080CEC26:
	ldrb	r4, [r6]
	adds	r6, #1
	cmp	r4, #0
	beq	.L080CEC42
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r0, #1
	cmp	r1, #0x63
	bhi	.L080CEC42
	adds	r0, r7, r0
	strb	r4, [r0]
	adds	r0, r7, r1
	strb	r5, [r0]
.L080CEC42:
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L080CEC26
	b	.L080CEEE2
	.word	0x1BD80000
	.word	0x8BD80000
	.word	0x8BDC0811
	.byte	0x11
	.byte	0x08
.L080CEC58:
	cmp	r1, #0x20
	beq	.L080CEC5E
	b	.L080CEDEC
.L080CEC5E:
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldr	r1, [pc, #0x174]
	adds	r0, r0, r1
	ldrb	r1, [r4]
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x19
	strb	r1, [r0]
	bl	func_0800DB6C
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r7, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CECAC
	ldr	r0, [pc, #0x14c]
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEC9A
	adds	r4, r5, #0
.L080CEC9A:
	mov	r0, r8
	ldr	r1, [pc, #0x13c]
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r1, r8
	adds	r0, r1, r4
	mov	r1, sl
	strb	r1, [r0]
.L080CECAC:
	ldrb	r0, [r6]
	cmp	r0, #0xd
	beq	.L080CECD6
	movs	r5, #0
.L080CECB4:
	ldrb	r4, [r6]
	adds	r6, #1
	cmp	r4, #0
	beq	.L080CECD0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r0, #1
	cmp	r1, #0x63
	bhi	.L080CECD0
	adds	r0, r7, r0
	strb	r4, [r0]
	adds	r0, r7, r1
	strb	r5, [r0]
.L080CECD0:
	ldrb	r0, [r6]
	cmp	r0, #0xd
	bne	.L080CECB4
.L080CECD6:
	ldr	r0, [pc, #0x108]
	mov	sl, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r7, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CED0C
	mov	r0, sl
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CECFA
	adds	r4, r5, #0
.L080CECFA:
	mov	r0, r8
	mov	r1, sl
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CED0C:
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.L080CED36
	movs	r5, #0
.L080CED14:
	ldrb	r4, [r6]
	adds	r6, #1
	cmp	r4, #0
	beq	.L080CED30
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r1, r0, #1
	cmp	r1, #0x63
	bhi	.L080CED30
	adds	r0, r7, r0
	strb	r4, [r0]
	adds	r0, r7, r1
	strb	r5, [r0]
.L080CED30:
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L080CED14
.L080CED36:
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldr	r1, [pc, #0x9c]
	adds	r0, r0, r1
	bl	func_0800E92C
	mov	r1, sp
	movs	r2, #3
	bl	func_0804E98C
	ldr	r0, [pc, #0x98]
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CED7C
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CED6C
	adds	r4, r5, #0
.L080CED6C:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CED7C:
	mov	r8, r7
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEDAC
	mov	r0, sp
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CED9C
	adds	r4, r5, #0
.L080CED9C:
	adds	r0, r6, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEDAC:
	ldr	r1, [pc, #0x38]
	mov	sb, r1
	mov	r0, r8
	bl	func_080D3330
	mov	r1, r8
	adds	r6, r1, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	bne	.L080CEDC4
	b	.L080CEEE2
.L080CEDC4:
	mov	r0, sb
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEDD2
	adds	r4, r5, #0
.L080CEDD2:
	adds	r0, r6, #0
	mov	r1, sb
	b	.L080CEED6
	.word	0x00001BD8
	.word	0x08118BD8
	.word	0x08118BDC
	.word	0x08118BE0
	.word	0x08118BE8
.L080CEDEC:
	adds	r0, r1, #0
	subs	r0, #0x21
	cmp	r0, #3
	bls	.L080CEDFC
	cmp	r1, #0x26
	beq	.L080CEDFC
	cmp	r1, #0x27
	bne	.L080CEEF4
.L080CEDFC:
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldr	r1, [pc, #0xe4]
	adds	r0, r0, r1
	bl	func_0800E92C
	mov	r1, sp
	movs	r2, #3
	bl	func_0804E98C
	adds	r0, r4, #0
	bl	func_0800DB6C
	mov	r8, r0
	mov	r4, r8
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEE48
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEE38
	adds	r4, r5, #0
.L080CEE38:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEE48:
	mov	sb, r7
	ldr	r0, [pc, #0xa0]
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r6, r7, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEE7C
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEE6C
	adds	r4, r5, #0
.L080CEE6C:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEE7C:
	mov	r6, sb
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r1, r6, r0
	mov	r8, r1
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEEB0
	mov	r0, sp
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEE9E
	adds	r4, r5, #0
.L080CEE9E:
	mov	r0, r8
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEEB0:
	ldr	r1, [pc, #0x3c]
.L080CEEB2:
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CEEE2
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CEED2
	adds	r4, r5, #0
.L080CEED2:
	adds	r0, r6, #0
	mov	r1, r8
.L080CEED6:
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080CEEE2:
	mov	sl, r7
	b	.L080CEEFC
	.word	0x1BD80000
	.word	0x8BE00000
	.word	0x8BE80811
	.byte	0x11
	.byte	0x08
.L080CEEF4:
	adds	r0, r4, #0
	bl	func_0800DB6C
	mov	sl, r0
.L080CEEFC:
	mov	r0, sl
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080CE86C, .-func_080CE86C

@ ------------------------------------------------------------
@ func_080CEF10  @ ROM 0x0CEF10  (928 bytes, 30 ins)  [Stan: func_080CF67C @ 080CF67C]
@   refs: 0x080CEF40
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CEF10
	.type func_080CEF10, %function
func_080CEF10:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	movs	r4, #0
	strb	r4, [r6]
	adds	r0, r5, #0
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L080CEF32
	b	.L080CF29E
.L080CEF32:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080CEF40
	.word	0x080CEF58
	.word	0x080CEF86
	.word	0x080CF016
	.word	0x080CF08C
	.word	0x080CF1D0
	.word	0x080CF29E
	.word	0xF7401C28
	.word	0x0600FA05
	.word	0xD0072800
	.word	0x1C294668
	.word	0xF940F740
	.word	0xF73E4668
	.word	0xE016FE93
	.word	0x1C294668
	.word	0xF938F740
	.word	0xF73E4668
	.word	0x1C04FF19
	.word	0x1C28E18B
	.word	0xF9EEF740
	.word	0x28000600
	.word	0x1C28D036
	.word	0xF950F740
	.word	0xA8041C01
	.word	0xF73E7001
	.word	0x1C05FFCB
	.word	0xF9C4F004
	.word	0x2C631C04
	.word	0x2463D900
	.word	0x1C291C30
	.word	0xF0041C22
	.word	0x1930F8C9
	.word	0x46892100
	.word	0x480E7001
	.word	0x46806800
	.word	0xF0041C30
	.word	0x1837F9B1
	.word	0x1A0D2163
	.word	0xD1002D00
	.word	0x4640E160
	.word	0xF9A8F004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0xF0041C22
	.word	0x1938F8AD
	.word	0x70014649
	.word	0x0000E150
	.word	0x08118C94
	.word	0xF7401C28
	.word	0x1C01F919
	.word	0x30114668
	.word	0xF73E7001
	.word	0x1C04FFD1
	.word	0x68B8E143
	.word	0x18404903
	.word	0xFAA6F7CC
	.word	0xD1052801
	.word	0xE0044D01
	.word	0x00001C70
	.word	0x08118BF4
	.word	0x1C284D14
	.word	0xF97CF004
	.word	0x2C631C04
	.word	0x2463D900
	.word	0x1C291C30
	.word	0xF0041C22
	.word	0x1931F881
	.word	0x70082000
	.word	0x490D68B8
	.word	0xF7CB1840
	.word	0x4680FDE9
	.word	0x1C304644
	.word	0xF966F004
	.word	0x21631837
	.word	0x2D001A0D
	.word	0xE115D100
	.word	0xF0041C20
	.word	0x1C04F95D
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0xE1054641
	.word	0x08118BFC
	.word	0x00001C70
	.word	0x208268BC
	.word	0x182400C0
	.word	0xF7401C28
	.word	0x1C01F945
	.word	0xF73D1C20
	.word	0x4681FBE9
	.word	0xFB1EF7CC
	.word	0xD1032801
	.word	0xE0024D00
	.word	0x08118C04
	.word	0x1C284D24
	.word	0xF93AF004
	.word	0x2C631C04
	.word	0x2463D900
	.word	0x1C291C30
	.word	0xF0041C22
	.word	0x1931F83F
	.word	0x70082000
	.word	0xF7CB4648
	.word	0x4680FDA9
	.word	0x1C304644
	.word	0xF926F004
	.word	0x21631837
	.word	0x2D001A0D
	.word	0x1C20D00E
	.word	0xF91EF004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0xF0041C22
	.word	0x1939F823
	.word	0x70082000
	.word	0xF7CB4648
	.word	0x0600FF19
	.word	0x46820E00
	.word	0xD0192800
	.word	0x4688490B
	.word	0xF0041C30
	.word	0x1837F905
	.word	0x1A0D2163
	.word	0xD1002D00
	.word	0x4640E0B4
	.word	0xF8FCF004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0x0000E0A4
	.word	0x08118C0C
	.word	0x08118C18
	.word	0xF7CB4648
	.word	0x0600FEF3
	.word	0x46800E00
	.word	0xD01B2800
	.word	0x4680480C
	.word	0xF0041C30
	.word	0x1837F8E3
	.word	0x1A0D2163
	.word	0xD1002D00
	.word	0x4640E092
	.word	0xF8DAF004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0xF0031C22
	.word	0x1938FFDF
	.word	0xE7304651
	.word	0x08118C20
	.word	0x4681480C
	.word	0xF0041C30
	.word	0x1837F8C7
	.word	0x1A0D2163
	.word	0xD0772D00
	.word	0xF0044648
	.word	0x1C04F8BF
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C224649
	.word	0xFFC4F003
	.word	0x46411938
	.word	0x0000E715
	.word	0x08118C2C
	.word	0x1C284D37
	.word	0xF8ACF004
	.word	0x2C631C04
	.word	0x2463D900
	.word	0x1C291C30
	.word	0xF0031C22
	.word	0x1930FFB1
	.word	0x46892100
	.word	0x68B87001
	.word	0x014921E5
	.word	0xF7401840
	.word	0xA901FED9
	.word	0xF77F2200
	.word	0x482BFBC3
	.word	0x1C304680
	.word	0xF890F004
	.word	0x21631837
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xF888F004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0xF0031C22
	.word	0x1938FF8D
	.word	0x70014649
	.word	0x1C3046B0
	.word	0xF878F004
	.word	0x21631837
	.word	0x2D001A0D
	.word	0xA801D00E
	.word	0xF870F004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0xA9011C38
	.word	0xF0031C22
	.word	0x1939FF75
	.word	0x70082000
	.word	0x46814813
	.word	0xF0044640
	.word	0x4641F85F
	.word	0x2163180F
	.word	0x2D001A0D
	.word	0x4648D00E
	.word	0xF856F004
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46491C38
	.word	0xF0031C22
	.word	0x1939FF5B
	.word	0x70082000
	.byte	0x34
	.byte	0x1C
.L080CF29E:
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x08118C34
	.word	0x08118C3C
	.word	0x08118C58
	.size func_080CEF10, .-func_080CEF10

@ ------------------------------------------------------------
@ func_080CF2BC  @ ROM 0x0CF2BC  (240 bytes, 102 ins)  [Stan: func_080CFA38 @ 080CFA38]
@   refs: 0x08118C94
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF2BC
	.type func_080CF2BC, %function
func_080CF2BC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r6, r1, #0
	str	r2, [sp]
	movs	r0, #0
	mov	sb, r0
	mov	r1, sb
	strb	r1, [r6]
	mov	r0, sp
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L080CF2E2
	cmp	r0, #1
	beq	.L080CF312
	b	.L080CF39C
.L080CF2E2:
	mov	r0, sp
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080CF300
	add	r4, sp, #4
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DC98
	b	.L080CF32E
.L080CF300:
	add	r4, sp, #4
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DDB4
	b	.L080CF39A
.L080CF312:
	mov	r0, sp
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080CF388
	mov	r0, sp
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DF38
.L080CF32E:
	adds	r5, r0, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x63
	bls	.L080CF33C
	movs	r4, #0x63
.L080CF33C:
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r1, sb
	strb	r1, [r0]
	ldr	r0, [pc, #0x34]
	ldr	r0, [r0]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	movs	r1, #0x63
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080CF380
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080CF370
	adds	r4, r5, #0
.L080CF370:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r7, r4
	mov	r1, sb
	strb	r1, [r0]
.L080CF380:
	mov	sb, r6
	b	.L080CF39C
	.word	0x08118C94
.L080CF388:
	mov	r0, sp
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #9
	strb	r1, [r0]
	bl	func_0800DFB4
.L080CF39A:
	mov	sb, r0
.L080CF39C:
	mov	r0, sb
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080CF2BC, .-func_080CF2BC

@ ------------------------------------------------------------
@ func_080CF3AC  @ ROM 0x0CF3AC  (48 bytes, 22 ins)  [Stan: func_080CFB28 @ 080CFB28]
@   refs: 0x080E7A18
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF3AC
	.type func_080CF3AC, %function
func_080CF3AC:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	bl	func_080A44CC
	adds	r1, r6, #0
	adds	r1, #0x90
	ldr	r0, [pc, #0x20]
	str	r0, [r1]
	adds	r4, r6, #0
	adds	r4, #0x94
	movs	r5, #0x53
	movs	r7, #1
	rsbs	r7, r7, #0
.L080CF3C6:
	adds	r0, r4, #0
	bl	func_08009F94
	adds	r4, #4
	subs	r5, #1
	cmp	r5, r7
	bne	.L080CF3C6
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7A18
	.size func_080CF3AC, .-func_080CF3AC

@ ------------------------------------------------------------
@ func_080CF3E0  @ ROM 0x0CF3E0  (72 bytes, 32 ins)  [Stan: func_080CFB5C @ 080CFB5C]
@   refs: 0x08420150, 0x0845C4C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF3E0
	.type func_080CF3E0, %function
func_080CF3E0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r2, #0
	ldr	r0, [r5, #4]
	bl	func_080A40D0
	ldr	r0, [r0, #4]
	lsls	r4, r4, #2
	adds	r1, r5, #0
	adds	r1, #0x1c
	adds	r4, r1, r4
	ldr	r1, [r4]
	bl	func_080D07E4
	ldr	r0, [r5, #4]
	cmp	r0, #0x3e
	bne	.L080CF422
	ldr	r0, [pc, #0x24]
	ldr	r1, [r4]
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r1, r1, r2
	movs	r2, #0x60
	bl	func_08008E6C
	ldr	r0, [pc, #0x18]
	ldr	r1, [r4]
	movs	r2, #0xb0
	lsls	r2, r2, #1
	adds	r1, r1, r2
	movs	r2, #0x80
	bl	func_08008E6C
.L080CF422:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0845C4C4
	.word	0x08420150
	.size func_080CF3E0, .-func_080CF3E0

@ ------------------------------------------------------------
@ func_080CF430  @ ROM 0x0CF430  (206 bytes, 100 ins)  [Stan: func_080CFBAC @ 080CFBAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF430
	.type func_080CF430, %function
func_080CF430:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	str	r0, [sp, #4]
	bl	func_080A56F8
	ldr	r1, [sp, #4]
	ldr	r0, [r1, #4]
	cmp	r0, #0x3e
	bne	.L080CF4EE
	movs	r0, #0
	mov	sl, r0
	adds	r7, r1, #0
	adds	r7, #0x94
.L080CF452:
	movs	r4, #0
	mov	r1, sl
	lsls	r1, r1, #1
	mov	sb, r1
	movs	r0, #1
	add	r0, sl
	mov	r8, r0
	mov	r1, sl
	subs	r1, #1
	str	r1, [sp, #8]
	mov	r5, r8
.L080CF468:
	mov	r0, sb
	add	r0, sl
	lsls	r0, r0, #2
	adds	r0, r4, r0
	lsls	r0, r0, #2
	adds	r6, r7, r0
	adds	r3, r6, #0
	movs	r0, #0
	cmp	r4, #0
	blt	.L080CF48C
	mov	r1, r8
	cmp	r1, #0
	blt	.L080CF48C
	cmp	r4, #0xb
	bgt	.L080CF48C
	cmp	r5, #6
	bgt	.L080CF48C
	movs	r0, #1
.L080CF48C:
	cmp	r0, #0
	beq	.L080CF49E
	lsls	r0, r5, #1
	adds	r0, r0, r5
	lsls	r0, r0, #2
	adds	r0, r4, r0
	lsls	r0, r0, #2
	adds	r1, r7, r0
	b	.L080CF4A0
.L080CF49E:
	movs	r1, #0
.L080CF4A0:
	ldr	r2, [sp, #8]
	movs	r0, #0
	cmp	r4, #0
	blt	.L080CF4B6
	cmp	r2, #0
	blt	.L080CF4B6
	cmp	r4, #0xb
	bgt	.L080CF4B6
	cmp	r2, #6
	bgt	.L080CF4B6
	movs	r0, #1
.L080CF4B6:
	cmp	r0, #0
	beq	.L080CF4C8
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #2
	adds	r0, r4, r0
	lsls	r0, r0, #2
	adds	r2, r7, r0
	b	.L080CF4CA
.L080CF4C8:
	movs	r2, #0
.L080CF4CA:
	adds	r0, r3, #0
	bl	func_0800AF3C
	lsls	r1, r4, #1
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r2, sb
	adds	r2, #7
	adds	r3, r6, #0
	bl	func_080CF72C
	adds	r4, #1
	cmp	r4, #0xb
	bls	.L080CF468
	mov	sl, r8
	mov	r0, sl
	cmp	r0, #6
	bls	.L080CF452
.L080CF4EE:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CF430, .-func_080CF430

@ ------------------------------------------------------------
@ func_080CF500  @ ROM 0x0CF500  (554 bytes, 259 ins)  [Stan: func_080CFC7C @ 080CFC7C]
@   refs: 0x0841EF70, 0x0845B664
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF500
	.type func_080CF500, %function
func_080CF500:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	func_080A58D8
	ldr	r0, [r4, #4]
	cmp	r0, #0x3e
	beq	.L080CF51C
	b	.L080CF71A
.L080CF51C:
	ldr	r1, [pc, #0x2c]
	mov	r0, sp
	ldr	r2, [pc, #0x2c]
	movs	r3, #0xe6
	lsls	r3, r3, #4
	bl	func_08008F14
	mov	sb, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CF554
	cmp	r1, #0
	beq	.L080CF544
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF544:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CF61A
	.word	0x0845B664
	.word	0x06005FC0
.L080CF554:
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
	bhs	.L080CF56E
	adds	r0, r2, #0
.L080CF56E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CF58E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CF58A
	mov	r0, r8
	bl	func_080D3378
.L080CF58A:
	ldr	r1, [r5]
	b	.L080CF592
.L080CF58E:
	movs	r0, #0
	mov	r8, r0
.L080CF592:
	adds	r4, r0, #0
	str	r4, [sp, #0x20]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080CF5B6
.L080CF59E:
	cmp	r3, #0
	beq	.L080CF5AE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF5AE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CF59E
.L080CF5B6:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L080CF5D2
	cmp	r4, #0
	beq	.L080CF5CE
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF5CE:
	adds	r4, #0x10
	b	.L080CF5F4
.L080CF5D2:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CF5F2
.L080CF5DA:
	cmp	r2, #0
	beq	.L080CF5EA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF5EA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CF5DA
.L080CF5F2:
	adds	r4, r2, #0
.L080CF5F4:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CF604
.L080CF5FE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CF5FE
.L080CF604:
	cmp	r1, #0
	beq	.L080CF60E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CF60E:
	ldr	r0, [sp, #0x20]
	add	r0, r8
	ldr	r1, [sp, #0x20]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CF61A:
	ldr	r1, [pc, #0x30]
	mov	r0, sp
	ldr	r2, [pc, #0x30]
	movs	r3, #0x8f
	lsls	r3, r3, #5
	bl	func_08008F14
	mov	sb, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080CF654
	cmp	r1, #0
	beq	.L080CF642
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF642:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080CF71A
	.word	0xEF700000
	.word	0x6E200841
	.byte	0x00
	.byte	0x06
.L080CF654:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x1c]
	ldr	r1, [r5]
	mov	r6, sl
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x18]
	add	r2, sp, #0x1c
	add	r0, sp, #0x18
	cmp	r4, #1
	bhs	.L080CF66E
	adds	r0, r2, #0
.L080CF66E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080CF68E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080CF68A
	mov	r0, r8
	bl	func_080D3378
.L080CF68A:
	ldr	r1, [r5]
	b	.L080CF692
.L080CF68E:
	movs	r0, #0
	mov	r8, r0
.L080CF692:
	adds	r4, r0, #0
	str	r4, [sp, #0x20]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080CF6B6
.L080CF69E:
	cmp	r3, #0
	beq	.L080CF6AE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF6AE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080CF69E
.L080CF6B6:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x1c]
	cmp	r0, #1
	bne	.L080CF6D2
	cmp	r4, #0
	beq	.L080CF6CE
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF6CE:
	adds	r4, #0x10
	b	.L080CF6F4
.L080CF6D2:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080CF6F2
.L080CF6DA:
	cmp	r2, #0
	beq	.L080CF6EA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080CF6EA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080CF6DA
.L080CF6F2:
	adds	r4, r2, #0
.L080CF6F4:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080CF704
.L080CF6FE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080CF6FE
.L080CF704:
	cmp	r1, #0
	beq	.L080CF70E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080CF70E:
	ldr	r0, [sp, #0x20]
	add	r0, r8
	ldr	r1, [sp, #0x20]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080CF71A:
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CF500, .-func_080CF500

@ ------------------------------------------------------------
@ func_080CF72C  @ ROM 0x0CF72C  (280 bytes, 132 ins)  [Stan: func_080CFEA8 @ 080CFEA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF72C
	.type func_080CF72C, %function
func_080CF72C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	mov	sb, r1
	adds	r7, r2, #0
	str	r3, [sp]
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	mov	r8, r0
	ldr	r0, [sp]
	bl	func_0800AF00
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L080CF78E
	mov	r0, r8
	muls	r0, r7, r0
	ldr	r1, [r6, #0x10]
	lsls	r0, r0, #1
	mov	r2, sb
	lsls	r4, r2, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	adds	r1, r5, #0
	movs	r2, #4
	bl	func_080D314C
	adds	r0, r7, #1
	mov	r3, r8
	muls	r3, r0, r3
	adds	r0, r3, #0
	ldr	r1, [r6, #0x10]
	lsls	r0, r0, #1
	adds	r4, r4, r1
	adds	r0, r0, r4
	adds	r1, r5, #4
	movs	r2, #4
	bl	func_080D314C
	adds	r1, r6, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080CF78E:
	mov	r5, r8
	muls	r5, r7, r5
	adds	r0, r7, #1
	mov	sl, r0
	ldr	r1, [sp, #0x24]
	cmp	r1, #0
	beq	.L080CF7EA
	subs	r0, r7, #1
	mov	r2, r8
	muls	r2, r0, r2
	adds	r0, r2, #0
	ldr	r1, [r6, #0x18]
	lsls	r0, r0, #1
	mov	r3, sb
	lsls	r4, r3, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	ldr	r1, [sp, #0x24]
	movs	r2, #4
	bl	func_080D314C
	ldr	r1, [r6, #0x14]
	lsls	r0, r5, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	ldr	r1, [sp, #0x24]
	adds	r1, #4
	movs	r2, #4
	bl	func_080D314C
	mov	r1, r8
	mov	r0, sl
	muls	r0, r1, r0
	ldr	r1, [r6, #0x14]
	lsls	r0, r0, #1
	adds	r4, r4, r1
	adds	r0, r0, r4
	ldr	r1, [sp, #0x24]
	adds	r1, #8
	movs	r2, #4
	bl	func_080D314C
	adds	r1, r6, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080CF7EA:
	ldr	r0, [sp]
	bl	func_0800A084
	mov	r2, sb
	adds	r4, r2, r5
	ldr	r2, [r6, #0x2c]
	lsls	r4, r4, #2
	adds	r4, r4, r2
	mov	r3, r8
	mov	r1, sl
	muls	r1, r3, r1
	add	r1, sb
	lsls	r1, r1, #2
	adds	r1, r1, r2
	movs	r5, #1
	ands	r5, r0
	ldrb	r3, [r1, #4]
	movs	r2, #2
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	ands	r0, r3
	orrs	r0, r5
	strb	r0, [r1, #4]
	ldrb	r3, [r1]
	adds	r0, r2, #0
	ands	r0, r3
	orrs	r0, r5
	strb	r0, [r1]
	ldrb	r1, [r4, #4]
	adds	r0, r2, #0
	ands	r0, r1
	orrs	r0, r5
	strb	r0, [r4, #4]
	ldrb	r0, [r4]
	ands	r2, r0
	orrs	r2, r5
	strb	r2, [r4]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CF72C, .-func_080CF72C

@ ------------------------------------------------------------
@ func_080CF844  @ ROM 0x0CF844  (542 bytes, 265 ins)  [Stan: func_080CFFC0 @ 080CFFC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CF844
	.type func_080CF844, %function
func_080CF844:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	mov	sl, r0
	adds	r5, r1, #0
	adds	r6, r2, #0
	mov	r2, sl
	adds	r2, #0x94
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r0, r2, r0
	ldr	r1, [r3]
	str	r1, [r0]
	subs	r1, r6, #1
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CF880
	cmp	r1, #0
	blt	.L080CF880
	cmp	r5, #0xb
	bgt	.L080CF880
	cmp	r1, #6
	bgt	.L080CF880
	movs	r0, #1
.L080CF880:
	cmp	r0, #0
	beq	.L080CF892
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L080CF894
.L080CF892:
	movs	r0, #0
.L080CF894:
	mov	r7, sl
	adds	r7, #0x94
	subs	r1, r6, #1
	mov	r8, r1
	lsls	r4, r5, #1
	cmp	r0, #0
	beq	.L080CF924
	lsls	r0, r1, #1
	add	r0, r8
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r0, r0, r7
	mov	sb, r0
	adds	r2, r7, #0
	mov	r3, r8
	mov	r4, sb
	adds	r1, r6, #0
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CF8CC
	cmp	r6, #0
	blt	.L080CF8CC
	cmp	r5, #0xb
	bgt	.L080CF8CC
	cmp	r6, #6
	bgt	.L080CF8CC
	movs	r0, #1
.L080CF8CC:
	cmp	r0, #0
	beq	.L080CF8DE
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r1, r2, r0
	b	.L080CF8E0
.L080CF8DE:
	movs	r1, #0
.L080CF8E0:
	subs	r3, #1
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CF8F6
	cmp	r3, #0
	blt	.L080CF8F6
	cmp	r5, #0xb
	bgt	.L080CF8F6
	cmp	r3, #6
	bgt	.L080CF8F6
	movs	r0, #1
.L080CF8F6:
	cmp	r0, #0
	beq	.L080CF908
	lsls	r0, r3, #1
	adds	r0, r0, r3
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r2, r2, r0
	b	.L080CF90A
.L080CF908:
	movs	r2, #0
.L080CF90A:
	adds	r0, r4, #0
	bl	func_0800AF3C
	lsls	r4, r5, #1
	mov	r1, r8
	lsls	r2, r1, #1
	adds	r2, #7
	str	r0, [sp]
	mov	r0, sl
	adds	r1, r4, #0
	mov	r3, sb
	bl	func_080CF72C
.L080CF924:
	lsls	r1, r6, #1
	adds	r0, r1, r6
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r0, r0, r7
	mov	sb, r0
	adds	r3, r7, #0
	mov	ip, sb
	adds	r2, r6, #1
	movs	r0, #0
	str	r1, [sp, #4]
	adds	r6, r2, #0
	cmp	r5, #0
	blt	.L080CF950
	cmp	r6, #0
	blt	.L080CF950
	cmp	r5, #0xb
	bgt	.L080CF950
	cmp	r6, #6
	bgt	.L080CF950
	movs	r0, #1
.L080CF950:
	cmp	r0, #0
	beq	.L080CF962
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r1, r3, r0
	b	.L080CF964
.L080CF962:
	movs	r1, #0
.L080CF964:
	mov	r2, r8
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CF97A
	cmp	r2, #0
	blt	.L080CF97A
	cmp	r5, #0xb
	bgt	.L080CF97A
	cmp	r2, #6
	bgt	.L080CF97A
	movs	r0, #1
.L080CF97A:
	cmp	r0, #0
	beq	.L080CF98C
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r2, r3, r0
	b	.L080CF98E
.L080CF98C:
	movs	r2, #0
.L080CF98E:
	mov	r0, ip
	bl	func_0800AF3C
	ldr	r2, [sp, #4]
	adds	r2, #7
	str	r0, [sp]
	mov	r0, sl
	adds	r1, r4, #0
	mov	r3, sb
	bl	func_080CF72C
	adds	r2, r7, #0
	adds	r1, r6, #0
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CF9BC
	cmp	r6, #0
	blt	.L080CF9BC
	cmp	r5, #0xb
	bgt	.L080CF9BC
	cmp	r6, #6
	bgt	.L080CF9BC
	movs	r0, #1
.L080CF9BC:
	cmp	r0, #0
	beq	.L080CF9CE
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L080CF9D0
.L080CF9CE:
	movs	r0, #0
.L080CF9D0:
	cmp	r0, #0
	beq	.L080CFA52
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r0, r0, r7
	mov	r8, r0
	adds	r2, r7, #0
	adds	r3, r6, #0
	mov	r7, r8
	adds	r1, r6, #1
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CF9FE
	cmp	r1, #0
	blt	.L080CF9FE
	cmp	r5, #0xb
	bgt	.L080CF9FE
	cmp	r1, #6
	bgt	.L080CF9FE
	movs	r0, #1
.L080CF9FE:
	cmp	r0, #0
	beq	.L080CFA10
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r1, r2, r0
	b	.L080CFA12
.L080CFA10:
	movs	r1, #0
.L080CFA12:
	subs	r3, #1
	movs	r0, #0
	cmp	r5, #0
	blt	.L080CFA28
	cmp	r3, #0
	blt	.L080CFA28
	cmp	r5, #0xb
	bgt	.L080CFA28
	cmp	r3, #6
	bgt	.L080CFA28
	movs	r0, #1
.L080CFA28:
	cmp	r0, #0
	beq	.L080CFA3A
	lsls	r0, r3, #1
	adds	r0, r0, r3
	lsls	r0, r0, #2
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r2, r2, r0
	b	.L080CFA3C
.L080CFA3A:
	movs	r2, #0
.L080CFA3C:
	adds	r0, r7, #0
	bl	func_0800AF3C
	lsls	r2, r6, #1
	adds	r2, #7
	str	r0, [sp]
	mov	r0, sl
	adds	r1, r4, #0
	mov	r3, r8
	bl	func_080CF72C
.L080CFA52:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080CF844, .-func_080CF844

@ ------------------------------------------------------------
@ func_080CFA64  @ ROM 0x0CFA64  (20 bytes, 10 ins)  [Stan: func_080D01E0 @ 080D01E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFA64
	.type func_080CFA64, %function
func_080CFA64:
	ldr	r2, [pc, #0x10]
	str	r0, [r2]
	subs	r1, #0x10
	str	r1, [r0]
	movs	r1, #0
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	str	r1, [r0, #0xc]
	bx	lr
	movs	r0, r0
	.word	0x03000418
	.size func_080CFA64, .-func_080CFA64

@ ------------------------------------------------------------
@ func_080CFA7C  @ ROM 0x0CFA7C  (104 bytes, 49 ins)  [Stan: malloc @ 080D01F8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFA7C
	.type func_080CFA7C, %function
func_080CFA7C:
	push	{r4, r5, lr}
	adds	r0, #3
	lsrs	r0, r0, #2
	lsls	r4, r0, #2
	ldr	r0, [pc, #0x40]
	ldr	r2, [r0]
	cmp	r2, #0
	beq	.L080CFAD6
.L080CFA8C:
	ldr	r5, [r2, #4]
	cmp	r5, #0
	bne	.L080CFACC
	ldr	r1, [r2]
	cmp	r1, r4
	blo	.L080CFACC
	adds	r0, r4, #0
	adds	r0, #0x20
	cmp	r1, r0
	blo	.L080CFAC0
	adds	r0, r2, r4
	adds	r3, r0, #0
	adds	r3, #0x10
	subs	r1, #0x10
	subs	r1, r1, r4
	str	r1, [r0, #0x10]
	str	r5, [r3, #4]
	str	r2, [r3, #8]
	ldr	r0, [r2, #0xc]
	str	r0, [r3, #0xc]
	ldr	r0, [r2, #0xc]
	cmp	r0, #0
	beq	.L080CFABC
	str	r3, [r0, #8]
.L080CFABC:
	str	r4, [r2]
	str	r3, [r2, #0xc]
.L080CFAC0:
	movs	r0, #1
	str	r0, [r2, #4]
	b	.L080CFAD2
	.word	0x04180000
	.byte	0x00
	.byte	0x03
.L080CFACC:
	ldr	r2, [r2, #0xc]
	cmp	r2, #0
	bne	.L080CFA8C
.L080CFAD2:
	cmp	r2, #0
	bne	.L080CFADA
.L080CFAD6:
	movs	r0, #0
	b	.L080CFADE
.L080CFADA:
	adds	r0, r2, #0
	adds	r0, #0x10
.L080CFADE:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080CFA7C, .-func_080CFA7C

@ ------------------------------------------------------------
@ func_080CFAE4  @ ROM 0x0CFAE4  (88 bytes, 44 ins)  [Stan: free @ 080D0260]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFAE4
	.type func_080CFAE4, %function
func_080CFAE4:
	push	{lr}
	cmp	r0, #0
	beq	.L080CFB38
	adds	r3, r0, #0
	subs	r3, #0x10
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L080CFB12
	ldr	r0, [r2, #4]
	cmp	r0, #0
	bne	.L080CFB12
	ldr	r0, [r2]
	adds	r0, #0x10
	ldr	r1, [r3]
	adds	r0, r0, r1
	str	r0, [r2]
	ldr	r0, [r3, #0xc]
	str	r0, [r2, #0xc]
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	beq	.L080CFB10
	str	r2, [r0, #8]
.L080CFB10:
	adds	r3, r2, #0
.L080CFB12:
	ldr	r2, [r3, #0xc]
	cmp	r2, #0
	beq	.L080CFB34
	ldr	r0, [r2, #4]
	cmp	r0, #0
	bne	.L080CFB34
	ldr	r0, [r3]
	adds	r0, #0x10
	ldr	r1, [r2]
	adds	r0, r0, r1
	str	r0, [r3]
	ldr	r0, [r2, #0xc]
	str	r0, [r3, #0xc]
	ldr	r1, [r2, #0xc]
	cmp	r1, #0
	beq	.L080CFB34
	str	r3, [r1, #8]
.L080CFB34:
	movs	r0, #0
	str	r0, [r3, #4]
.L080CFB38:
	pop	{r0}
	bx	r0
	.word	0x2800B500
	.word	0x3810D002
	.word	0xE0006800
	.word	0xBC022000
	.word	0x00004708
	.size func_080CFAE4, .-func_080CFAE4

@ ------------------------------------------------------------
@ func_080CFB50  @ ROM 0x0CFB50  (26 bytes, 12 ins)  [Stan: func_080D02CC @ 080D02CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFB50
	.type func_080CFB50, %function
func_080CFB50:
	push	{r4, r5, lr}
	ldr	r5, [pc, #0x18]
	str	r0, [r5]
	movs	r4, #0
	str	r4, [r0]
	bl	func_080D040C
	ldr	r0, [r5]
	str	r4, [r0, #4]
	str	r4, [r0, #8]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.word	0x00004770
	.size func_080CFB50, .-func_080CFB50

@ ------------------------------------------------------------
@ func_080CFB74  @ ROM 0x0CFB74  (76 bytes, 35 ins)  [Stan: func_080D02F0 @ 080D02F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFB74
	.type func_080CFB74, %function
func_080CFB74:
	push	{lr}
	sub	sp, #0x20
	ldr	r0, [pc, #0x44]
	ldr	r1, [r0]
	ldr	r2, [r1]
	cmp	r2, #0
	bne	.L080CFBBA
	movs	r0, #1
	str	r0, [r1]
	str	r2, [r1, #0x14]
	str	r2, [r1, #0x18]
	str	r2, [r1, #0x1c]
	str	r0, [r1, #0x20]
	movs	r3, #0xc0
	lsls	r3, r3, #1
	adds	r0, r1, r3
	str	r2, [r0]
	adds	r3, #4
	adds	r0, r1, r3
	str	r2, [r0]
	subs	r3, #8
	adds	r0, r1, r3
	str	r2, [r0]
	str	r2, [r1, #0xc]
	str	r2, [r1, #0x10]
	str	r2, [sp]
	mov	r0, sp
	bl	func_080D042C
	movs	r0, #0
	movs	r1, #0
	bl	func_080D0398
	bl	func_080D0340
.L080CFBBA:
	add	sp, #0x20
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080CFB74, .-func_080CFB74

@ ------------------------------------------------------------
@ func_080CFBC4  @ ROM 0x0CFBC4  (24 bytes, 11 ins)  [Stan: func_080D0340 @ 080D0340]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFBC4
	.type func_080CFBC4, %function
func_080CFBC4:
	push	{lr}
	ldr	r0, [pc, #0x14]
	ldr	r1, [r0]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080CFBD8
	movs	r0, #0
	str	r0, [r1]
	bl	func_080D0364
.L080CFBD8:
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080CFBC4, .-func_080CFBC4

@ ------------------------------------------------------------
@ func_080CFBE0  @ ROM 0x0CFBE0  (224 bytes, 96 ins)  [Stan: func_080D035C @ 080D035C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFBE0
	.type func_080CFBE0, %function
func_080CFBE0:
	push	{r4, r5, lr}
	ldr	r5, [pc, #0x3c]
	ldr	r1, [r5]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L080CFCBA
	movs	r2, #0xc2
	lsls	r2, r2, #1
	adds	r0, r1, r2
	ldr	r0, [r0]
	str	r0, [r1, #0x1c]
	ldr	r0, [pc, #0x2c]
	ldr	r0, [r0]
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080CFC46
	bl	func_080D0494
	cmp	r0, #0
	bne	.L080CFC28
	ldr	r0, [r5]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r4, [r0]
	cmp	r4, #0
	bne	.L080CFC28
	bl	func_080D0464
	ldr	r0, [r5]
	str	r4, [r0, #0x10]
	b	.L080CFC46
	.word	0x03000420
	.word	0x0300041C
.L080CFC28:
	ldr	r0, [pc, #0x48]
	ldr	r3, [r0]
	ldr	r0, [r3, #0x14]
	cmp	r0, #0
	beq	.L080CFC46
	movs	r2, #0
	str	r2, [r3, #0x14]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	adds	r1, r3, r0
	ldr	r0, [r1]
	str	r0, [r3, #0x18]
	str	r2, [r1]
	bl	func_080D04B0
.L080CFC46:
	ldr	r0, [pc, #0x2c]
	ldr	r1, [r0]
	ldr	r0, [r1, #0xc]
	adds	r0, #1
	str	r0, [r1, #0xc]
	ldr	r0, [r1, #0xc]
	cmp	r0, #0xa
	bls	.L080CFC84
	movs	r0, #0
	str	r0, [r1, #0xc]
	ldr	r0, [pc, #0x1c]
	ldr	r0, [r0]
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080CFC84
	cmp	r0, #1
	bne	.L080CFC7C
	movs	r0, #1
	movs	r1, #0
	bl	func_080D0398
	b	.L080CFC84
	.word	0x04200000
	.word	0x041C0300
	.byte	0x00
	.byte	0x03
.L080CFC7C:
	movs	r0, #1
	movs	r1, #1
	bl	func_080D0398
.L080CFC84:
	ldr	r4, [pc, #0x38]
	ldr	r1, [r4]
	ldr	r0, [r1, #0x10]
	adds	r0, #1
	str	r0, [r1, #0x10]
	ldr	r0, [pc, #0x34]
	ldr	r0, [r0]
	ldr	r0, [r0]
	cmp	r0, #1
	bls	.L080CFCBA
	ldr	r0, [r1, #0x10]
	cmp	r0, #0xb4
	bls	.L080CFCBA
	movs	r0, #0xb
	bl	func_080D0318
	ldr	r0, [r4]
	movs	r2, #0
	str	r2, [r0, #0x14]
	movs	r1, #0xa
	str	r1, [r0, #0x18]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	str	r2, [r0]
	bl	func_080D04B0
.L080CFCBA:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.word	0x0300041C
	.size func_080CFBE0, .-func_080CFBE0

@ ------------------------------------------------------------
@ func_080CFCC8  @ ROM 0x0CFCC8  (12 bytes, 6 ins)  [Stan: func_080D0444 @ 080D0444]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFCC8
	.type func_080CFCC8, %function
func_080CFCC8:
	ldr	r2, [pc, #8]
	ldr	r2, [r2]
	str	r0, [r2, #4]
	str	r1, [r2, #8]
	bx	lr
	movs	r0, r0
	.word	0x03000420
	.size func_080CFCC8, .-func_080CFCC8

@ ------------------------------------------------------------
@ func_080CFCD8  @ ROM 0x0CFCD8  (54 bytes, 25 ins)  [Stan: func_080D0454 @ 080D0454]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFCD8
	.type func_080CFCD8, %function
func_080CFCD8:
	push	{r4, lr}
	sub	sp, #0x20
	ldr	r4, [pc, #0x30]
	ldr	r1, [r4]
	movs	r0, #1
	str	r0, [r1, #0x14]
	str	r0, [sp]
	mov	r0, sp
	bl	func_080D042C
	movs	r0, #3
	str	r0, [sp]
	ldr	r0, [r4]
	adds	r0, #0x24
	str	r0, [sp, #0x10]
	movs	r0, #2
	str	r0, [sp, #0x18]
	mov	r1, sp
	movs	r0, #0
	strh	r0, [r1, #0x1c]
	mov	r0, sp
	bl	func_080D042C
	add	sp, #0x20
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.word	0x464EB570
	.word	0xB4604645
	.word	0x4681B088
	.word	0x48141C0E
	.word	0x68014680
	.word	0x614C2402
	.word	0x90002004
	.word	0x91043124
	.word	0x46689406
	.word	0x83852500
	.word	0xFB76F000
	.word	0x46499400
	.word	0x36019104
	.word	0x96060876
	.word	0x83854668
	.word	0xFB6CF000
	.word	0x68084641
	.word	0x620661C5
	.word	0x004921C2
	.word	0x60051840
	.word	0xBC18B008
	.word	0x46A14698
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x03000420
	.word	0x464EB570
	.word	0xB4604645
	.word	0x4681B088
	.word	0x48141C0D
	.word	0x68014680
	.word	0x614E2603
	.word	0x90002004
	.word	0x91043124
	.word	0x90062002
	.word	0x24004668
	.word	0xF0008384
	.word	0x9600FB43
	.word	0x91044649
	.word	0x086D3501
	.word	0x46689506
	.word	0xF0008384
	.word	0x4641FB39
	.word	0x61C46808
	.word	0x21C26205
	.word	0x18400049
	.word	0xB0086004
	.word	0x4698BC18
	.word	0xBC7046A1
	.word	0x4700BC01
	.word	0x03000420
	.size func_080CFCD8, .-func_080CFCD8

@ ------------------------------------------------------------
@ func_080CFDDC  @ ROM 0x0CFDDC  (128 bytes, 61 ins)  [Stan: func_080D0558 @ 080D0558]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFDDC
	.type func_080CFDDC, %function
func_080CFDDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	adds	r7, r0, #0
	adds	r4, r1, #0
	mov	sb, r2
	adds	r6, r3, #0
	ldr	r0, [pc, #0x68]
	mov	sl, r0
	ldr	r0, [r0]
	movs	r1, #4
	str	r1, [r0, #0x14]
	str	r1, [sp]
	adds	r0, #0x24
	str	r0, [sp, #0x10]
	movs	r1, #2
	mov	r8, r1
	str	r1, [sp, #0x18]
	mov	r0, sp
	movs	r5, #0
	strh	r5, [r0, #0x1c]
	bl	func_080D042C
	movs	r0, #3
	str	r0, [sp]
	mov	r0, sb
	str	r0, [sp, #0x10]
	adds	r6, #1
	lsrs	r6, r6, #1
	str	r6, [sp, #0x18]
	mov	r0, sp
	strh	r5, [r0, #0x1c]
	bl	func_080D042C
	mov	r1, r8
	str	r1, [sp]
	str	r7, [sp, #0x10]
	adds	r4, #1
	lsrs	r4, r4, #1
	str	r4, [sp, #0x18]
	mov	r0, sp
	strh	r5, [r0, #0x1c]
	bl	func_080D042C
	mov	r1, sl
	ldr	r0, [r1]
	str	r5, [r0, #0x1c]
	adds	r4, r4, r6
	str	r4, [r0, #0x20]
	movs	r1, #0xc2
	lsls	r1, r1, #1
	adds	r0, r0, r1
	str	r5, [r0]
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080CFDDC, .-func_080CFDDC

@ ------------------------------------------------------------
@ func_080CFE60  @ ROM 0x0CFE60  (98 bytes, 45 ins)  [Stan: func_080D05DC @ 080D05DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFE60
	.type func_080CFE60, %function
func_080CFE60:
	push	{r4, r5, r6, lr}
	sub	sp, #0x20
	ldr	r6, [pc, #0x5c]
	ldr	r0, [r6]
	movs	r1, #5
	str	r1, [r0, #0x14]
	ldr	r0, [r0, #0x30]
	cmp	r0, #0
	beq	.L080CFE7C
	movs	r0, #1
	str	r0, [sp]
	mov	r0, sp
	bl	func_080D042C
.L080CFE7C:
	movs	r0, #4
	str	r0, [sp]
	ldr	r0, [r6]
	adds	r0, #0x24
	str	r0, [sp, #0x10]
	movs	r4, #2
	str	r4, [sp, #0x18]
	mov	r0, sp
	movs	r5, #0
	strh	r5, [r0, #0x1c]
	bl	func_080D042C
	movs	r0, #3
	str	r0, [sp]
	ldr	r0, [r6]
	adds	r0, #0x2c
	str	r0, [sp, #0x10]
	str	r4, [sp, #0x18]
	mov	r0, sp
	strh	r5, [r0, #0x1c]
	bl	func_080D042C
	str	r4, [sp]
	ldr	r0, [r6]
	adds	r0, #0x28
	str	r0, [sp, #0x10]
	str	r4, [sp, #0x18]
	mov	r0, sp
	strh	r5, [r0, #0x1c]
	bl	func_080D042C
	add	sp, #0x20
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080CFE60, .-func_080CFE60

@ ------------------------------------------------------------
@ func_080CFEC8  @ ROM 0x0CFEC8  (48 bytes, 23 ins)  [Stan: func_080D0644 @ 080D0644]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFEC8
	.type func_080CFEC8, %function
func_080CFEC8:
	push	{r4, lr}
	ldr	r4, [pc, #0x2c]
	ldr	r2, [r4]
	adds	r2, #0x28
	strb	r0, [r2]
	ldr	r2, [r4]
	lsrs	r3, r0, #8
	adds	r2, #0x29
	strb	r3, [r2]
	ldr	r2, [r4]
	lsrs	r3, r0, #0x10
	adds	r2, #0x2a
	strb	r3, [r2]
	ldr	r2, [r4]
	lsrs	r0, r0, #0x18
	adds	r2, #0x2b
	strb	r0, [r2]
	ldr	r0, [r4]
	str	r1, [r0, #0x30]
	bl	func_080CFE60
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080CFEC8, .-func_080CFEC8

@ ------------------------------------------------------------
@ func_080CFEFC  @ ROM 0x0CFEFC  (44 bytes, 22 ins)  [Stan: func_080D0678 @ 080D0678]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFEFC
	.type func_080CFEFC, %function
func_080CFEFC:
	ldr	r0, [pc, #0x28]
	ldr	r2, [r0]
	adds	r0, r2, #0
	adds	r0, #0x2c
	ldrb	r0, [r0]
	adds	r1, r2, #0
	adds	r1, #0x2d
	ldrb	r1, [r1]
	lsls	r1, r1, #8
	orrs	r0, r1
	adds	r1, r2, #0
	adds	r1, #0x2e
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r0, r1
	adds	r1, r2, #0
	adds	r1, #0x2f
	ldrb	r1, [r1]
	lsls	r1, r1, #0x18
	orrs	r0, r1
	bx	lr
	movs	r0, r0
	.word	0x03000420
	.size func_080CFEFC, .-func_080CFEFC

@ ------------------------------------------------------------
@ func_080CFF2C  @ ROM 0x0CFF2C  (12 bytes, 5 ins)  [Stan: func_080D06A8 @ 080D06A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFF2C
	.type func_080CFF2C, %function
func_080CFF2C:
	push	{lr}
	movs	r0, #0xb
	bl	func_080D0318
	pop	{r0}
	bx	r0
	.size func_080CFF2C, .-func_080CFF2C

@ ------------------------------------------------------------
@ func_080CFF38  @ ROM 0x0CFF38  (22 bytes, 11 ins)  [Stan: func_080D06B4 @ 080D06B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFF38
	.type func_080CFF38, %function
func_080CFF38:
	push	{lr}
	movs	r1, #0
	ldr	r0, [pc, #0x10]
	ldr	r0, [r0]
	ldr	r0, [r0, #0x14]
	cmp	r0, #0
	bne	.L080CFF48
	movs	r1, #1
.L080CFF48:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x03000420
	.word	0x68004801
	.word	0x47706980
	.word	0x03000420
	.word	0x4806B500
	.word	0x6A026800
	.word	0xD0092A00
	.word	0x206469C1
	.word	0x1C114348
	.word	0xFB8DF000
	.word	0x0000E003
	.word	0x03000420
	.word	0xBC022000
	.word	0x00004708
	.size func_080CFF38, .-func_080CFF38

@ ------------------------------------------------------------
@ func_080CFF88  @ ROM 0x0CFF88  (118 bytes, 55 ins)  [Stan: func_080D0704 @ 080D0704]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080CFF88
	.type func_080CFF88, %function
func_080CFF88:
	push	{r4, r5, lr}
	sub	sp, #4
	movs	r5, #0
	ldr	r0, [pc, #0x70]
	ldrh	r0, [r0]
	adds	r4, r0, #0
	ldr	r0, [pc, #0x6c]
	ldr	r0, [r0]
	movs	r1, #0xbe
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080CFFD8
	movs	r0, #2
	ands	r0, r4
	cmp	r0, #0
	beq	.L080CFFBA
	ldr	r0, [pc, #0x58]
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, sp
	bl	func_080D0010
	adds	r5, r0, #0
.L080CFFBA:
	cmp	r5, #0
	bne	.L080CFFCC
	movs	r0, #4
	ands	r0, r4
	cmp	r0, #0
	beq	.L080CFFCC
	bl	func_080D01A0
	adds	r5, r0, #0
.L080CFFCC:
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080CFFD8
	bl	func_080D0298
.L080CFFD8:
	cmp	r5, #0
	beq	.L080CFFE8
	ldr	r1, [pc, #0x2c]
	movs	r0, #0
	strh	r0, [r1]
	adds	r0, r5, #0
	bl	func_080D02D8
.L080CFFE8:
	ldr	r0, [pc, #0x14]
	strh	r4, [r0]
	ldr	r0, [pc, #0x14]
	ldr	r1, [r0]
	movs	r0, #0
	str	r0, [r1, #0xc]
	str	r0, [r1, #0x10]
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x04000140
	.word	0x03000420
	.word	0x04000150
	.word	0x04000158
	.size func_080CFF88, .-func_080CFF88
