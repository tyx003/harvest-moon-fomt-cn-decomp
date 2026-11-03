@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x080E0000 - 0x080E7A40
@  file offset: 0x0E0000 - 0x0E7A40
@  functions : 147
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080E00A8  @ ROM 0x0E00A8  (156 bytes, 70 ins)  [Stan: func_080E0908 @ 080E0908]
@   refs: 0x080E6B48, 0x080E6B54, 0x080E6B68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E00A8
	.type func_080E00A8, %function
func_080E00A8:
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
	bl	func_080CFAE4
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
	bl	func_080D30CC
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
	bl	func_080D30CC
.L080E0124:
	adds	r0, r4, #0
	adds	r0, #0xc
	movs	r1, #0
	bl	func_0803EB3C
	adds	r0, r4, #4
	movs	r1, #0
	bl	func_080086C4
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6B48
	.word	0x080E6B54
	.word	0x080E6B68
	.word	0xF720B500
	.word	0xBC01FB4B
	.word	0x00004700
	.size func_080E00A8, .-func_080E00A8

@ ------------------------------------------------------------
@ func_080E015C  @ ROM 0x0E015C  (38 bytes, 17 ins)  [Stan: func_080E09BC @ 080E09BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E015C
	.type func_080E015C, %function
func_080E015C:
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
	bl	func_080D30CC
.L080E0174:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E015C, .-func_080E015C

@ ------------------------------------------------------------
@ func_080E0184  @ ROM 0x0E0184  (36 bytes, 18 ins)  [Stan: func_080E09E4 @ 080E09E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0184
	.type func_080E0184, %function
func_080E0184:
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
	.size func_080E0184, .-func_080E0184

@ ------------------------------------------------------------
@ func_080E01A8  @ ROM 0x0E01A8  (116 bytes, 55 ins)  [Stan: func_080E0A08 @ 080E0A08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E01A8
	.type func_080E01A8, %function
func_080E01A8:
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
	bl	func_080D2F04
	movs	r0, #0
.L080E0216:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xF729B500
	.word	0xBC01FB49
	.word	0x00004700
	.size func_080E01A8, .-func_080E01A8

@ ------------------------------------------------------------
@ func_080E0228  @ ROM 0x0E0228  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0228
	.type func_080E0228, %function
func_080E0228:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080E0228, .-func_080E0228

@ ------------------------------------------------------------
@ func_080E0234  @ ROM 0x0E0234  (406 bytes, 185 ins)  [Stan: func_080E0A94 @ 080E0A94]
@   refs: 0x080E6C10, 0x080F1228, 0x084A4910
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0234
	.type func_080E0234, %function
func_080E0234:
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
	bl	func_08007130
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
	bl	func_080005D4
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
	bl	func_080005D4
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
	bl	func_08000608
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
	.size func_080E0234, .-func_080E0234

@ ------------------------------------------------------------
@ func_080E03D8  @ ROM 0x0E03D8  (274 bytes, 122 ins)  [Stan: func_080E0C38 @ 080E0C38]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E03D8
	.type func_080E03D8, %function
func_080E03D8:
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
	bl	func_080D30CC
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
	bl	func_08000608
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
	bl	func_08000608
.L080E04AE:
	mov	r0, sl
	movs	r1, #2
	bl	func_080098B4
	mov	r0, sb
	ldr	r1, [r0, #4]
	bl	func_080073E8
	mov	r0, sb
	movs	r1, #2
	bl	func_0800718C
	ldr	r0, [pc, #0x24]
	str	r0, [r6]
	movs	r0, #1
	ldr	r1, [sp]
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E04DA
	adds	r0, r6, #0
	bl	func_08000608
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
	.size func_080E03D8, .-func_080E03D8

@ ------------------------------------------------------------
@ func_080E04F0  @ ROM 0x0E04F0  (20 bytes, 9 ins)  [Stan: func_080E0D50 @ 080E0D50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E04F0
	.type func_080E04F0, %function
func_080E04F0:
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
	.size func_080E04F0, .-func_080E04F0

@ ------------------------------------------------------------
@ func_080E0510  @ ROM 0x0E0510  (266 bytes, 111 ins)  [Stan: func_080E0D70 @ 080E0D70]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0510
	.type func_080E0510, %function
func_080E0510:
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
	bl	func_0800718C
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
	bl	func_0800718C
	ldr	r0, [pc, #0x18]
	str	r0, [r6, #0x30]
	str	r0, [r6]
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E0614
	adds	r0, r6, #0
	bl	func_08000608
.L080E0614:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E0510, .-func_080E0510

@ ------------------------------------------------------------
@ func_080E0620  @ ROM 0x0E0620  (52 bytes, 26 ins)  [Stan: func_080E0E80 @ 080E0E80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0620
	.type func_080E0620, %function
func_080E0620:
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
	.size func_080E0620, .-func_080E0620

@ ------------------------------------------------------------
@ func_080E0690  @ ROM 0x0E0690  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0690
	.type func_080E0690, %function
func_080E0690:
	push	{lr}
	bl	func_0803EB3C
	pop	{r0}
	bx	r0
	.size func_080E0690, .-func_080E0690

@ ------------------------------------------------------------
@ func_080E069C  @ ROM 0x0E069C  (70 bytes, 34 ins)  [Stan: func_080E0EFC @ 080E0EFC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E069C
	.type func_080E069C, %function
func_080E069C:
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
	bl	func_080D0692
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
	.size func_080E069C, .-func_080E069C

@ ------------------------------------------------------------
@ func_080E06E8  @ ROM 0x0E06E8  (70 bytes, 34 ins)  [Stan: func_080E0F48 @ 080E0F48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E06E8
	.type func_080E06E8, %function
func_080E06E8:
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
	.size func_080E06E8, .-func_080E06E8

@ ------------------------------------------------------------
@ func_080E0730  @ ROM 0x0E0730  (132 bytes, 64 ins)  [Stan: func_080E0F90 @ 080E0F90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0730
	.type func_080E0730, %function
func_080E0730:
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
	bl	func_080D2F04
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
	.size func_080E0730, .-func_080E0730

@ ------------------------------------------------------------
@ func_080E07C4  @ ROM 0x0E07C4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E07C4
	.type func_080E07C4, %function
func_080E07C4:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080E07C4, .-func_080E07C4

@ ------------------------------------------------------------
@ func_080E07D0  @ ROM 0x0E07D0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E07D0
	.type func_080E07D0, %function
func_080E07D0:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080E07D0, .-func_080E07D0

@ ------------------------------------------------------------
@ func_080E07DC  @ ROM 0x0E07DC  (26 bytes, 12 ins)  [Stan: func_080E103C @ 080E103C]
@   refs: 0x080E6D20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E07DC
	.type func_080E07DC, %function
func_080E07DC:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E07F2
	adds	r0, r2, #0
	bl	func_08000608
.L080E07F2:
	pop	{r0}
	bx	r0
	.word	0x080E6D20
	.size func_080E07DC, .-func_080E07DC

@ ------------------------------------------------------------
@ func_080E07FC  @ ROM 0x0E07FC  (128 bytes, 59 ins)  [Stan: func_080E105C @ 080E105C]
@   refs: 0x080E6D38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E07FC
	.type func_080E07FC, %function
func_080E07FC:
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
	bl	func_08000608
	cmp	r6, r5
	bne	.L080E0830
.L080E084E:
	adds	r0, r6, #0
	bl	func_08000608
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
	bl	func_08000608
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
	.size func_080E07FC, .-func_080E07FC

@ ------------------------------------------------------------
@ func_080E0898  @ ROM 0x0E0898  (26 bytes, 12 ins)  [Stan: func_080E10F8 @ 080E10F8]
@   refs: 0x080E6D20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0898
	.type func_080E0898, %function
func_080E0898:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E08AE
	adds	r0, r2, #0
	bl	func_08000608
.L080E08AE:
	pop	{r0}
	bx	r0
	.word	0x080E6D20
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.size func_080E0898, .-func_080E0898

@ ------------------------------------------------------------
@ func_080E08C8  @ ROM 0x0E08C8  (26 bytes, 12 ins)  [Stan: func_080E1128 @ 080E1128]
@   refs: 0x080E6D38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E08C8
	.type func_080E08C8, %function
func_080E08C8:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E08DE
	adds	r0, r2, #0
	bl	func_08000608
.L080E08DE:
	pop	{r0}
	bx	r0
	.word	0x080E6D38
	.size func_080E08C8, .-func_080E08C8

@ ------------------------------------------------------------
@ func_080E08E8  @ ROM 0x0E08E8  (62 bytes, 26 ins)  [Stan: func_080E1148 @ 080E1148]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E08E8
	.type func_080E08E8, %function
func_080E08E8:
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
	bl	func_0800718C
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
	.size func_080E08E8, .-func_080E08E8

@ ------------------------------------------------------------
@ func_080E092C  @ ROM 0x0E092C  (96 bytes, 42 ins)  [Stan: func_080E118C @ 080E118C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E092C
	.type func_080E092C, %function
func_080E092C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x24
	adds	r6, r0, #0
	cmp	r2, #0xff
	bne	.L080E0974
	add	r4, sp, #0x20
	ldrh	r1, [r1, #4]
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF38
	adds	r5, r0, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E0954
	movs	r4, #0x1f
.L080E0954:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	mov	r1, sp
	bl	func_080D32E0
	b	.L080E0982
.L080E0974:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	func_080D32E0
.L080E0982:
	adds	r0, r6, #0
	add	sp, #0x24
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E092C, .-func_080E092C

@ ------------------------------------------------------------
@ func_080E098C  @ ROM 0x0E098C  (670 bytes, 287 ins)  [Stan: func_080E11EC @ 080E11EC]
@   refs: 0x080E4E68, 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E098C
	.type func_080E098C, %function
func_080E098C:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	.size func_080E098C, .-func_080E098C

@ ------------------------------------------------------------
@ func_080E0C38  @ ROM 0x0E0C38  (26 bytes, 12 ins)  [Stan: func_080E1498 @ 080E1498]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0C38
	.type func_080E0C38, %function
func_080E0C38:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E0C4E
	adds	r0, r2, #0
	bl	func_08000608
.L080E0C4E:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E0C38, .-func_080E0C38

@ ------------------------------------------------------------
@ func_080E0C58  @ ROM 0x0E0C58  (264 bytes, 26 ins)  [Stan: func_080E14B8 @ 080E14B8]
@   refs: 0x080E0C78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0C58
	.type func_080E0C58, %function
func_080E0C58:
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
	bl	func_080D32E0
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
	.size func_080E0C58, .-func_080E0C58

@ ------------------------------------------------------------
@ func_080E0D60  @ ROM 0x0E0D60  (604 bytes, 258 ins)  [Stan: func_080E15C0 @ 080E15C0]
@   refs: 0x080E4E68, 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0D60
	.type func_080E0D60, %function
func_080E0D60:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
	movs	r0, #0xc3
	lsls	r0, r0, #3
	adds	r4, r7, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	.size func_080E0D60, .-func_080E0D60

@ ------------------------------------------------------------
@ func_080E0FC4  @ ROM 0x0E0FC4  (26 bytes, 12 ins)  [Stan: func_080E1824 @ 080E1824]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0FC4
	.type func_080E0FC4, %function
func_080E0FC4:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E0FDA
	adds	r0, r2, #0
	bl	func_08000608
.L080E0FDA:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E0FC4, .-func_080E0FC4

@ ------------------------------------------------------------
@ func_080E0FE4  @ ROM 0x0E0FE4  (96 bytes, 42 ins)  [Stan: func_080E1844 @ 080E1844]
@   refs: 0x080FA898
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E0FE4
	.type func_080E0FE4, %function
func_080E0FE4:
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
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E1008
	movs	r4, #0x1f
.L080E1008:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	mov	r1, sp
	bl	func_080D32E0
	b	.L080E103A
	.word	0x080FA898
.L080E102C:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	func_080D32E0
.L080E103A:
	adds	r0, r6, #0
	add	sp, #0x20
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E0FE4, .-func_080E0FE4

@ ------------------------------------------------------------
@ func_080E1044  @ ROM 0x0E1044  (178 bytes, 75 ins)  [Stan: func_080E18A4 @ 080E18A4]
@   refs: 0x080E4E68, 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1044
	.type func_080E1044, %function
func_080E1044:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	.size func_080E1044, .-func_080E1044

@ ------------------------------------------------------------
@ func_080E1104  @ ROM 0x0E1104  (26 bytes, 12 ins)  [Stan: func_080E1964 @ 080E1964]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1104
	.type func_080E1104, %function
func_080E1104:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E111A
	adds	r0, r2, #0
	bl	func_08000608
.L080E111A:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E1104, .-func_080E1104

@ ------------------------------------------------------------
@ func_080E1124  @ ROM 0x0E1124  (26 bytes, 12 ins)  [Stan: func_080E1984 @ 080E1984]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1124
	.type func_080E1124, %function
func_080E1124:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E113A
	adds	r0, r2, #0
	bl	func_08000608
.L080E113A:
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E1124, .-func_080E1124

@ ------------------------------------------------------------
@ func_080E1144  @ ROM 0x0E1144  (82 bytes, 37 ins)  [Stan: func_080E19A4 @ 080E19A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1144
	.type func_080E1144, %function
func_080E1144:
	push	{r4, r5, r6, lr}
	sub	sp, #0x20
	adds	r5, r0, #0
	cmp	r2, #0xff
	bne	.L080E117E
	ldr	r6, [r1, #4]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E115E
	movs	r4, #0x1f
.L080E115E:
	mov	r0, sp
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r5]
	adds	r0, r5, #4
	mov	r1, sp
	bl	func_080D32E0
	b	.L080E118C
.L080E117E:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r5]
	adds	r0, r5, #4
	bl	func_080D32E0
.L080E118C:
	adds	r0, r5, #0
	add	sp, #0x20
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E1144, .-func_080E1144

@ ------------------------------------------------------------
@ func_080E1198  @ ROM 0x0E1198  (40 bytes, 18 ins)  [Stan: func_080E19F8 @ 080E19F8]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1198
	.type func_080E1198, %function
func_080E1198:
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
	.size func_080E1198, .-func_080E1198

@ ------------------------------------------------------------
@ func_080E11C8  @ ROM 0x0E11C8  (26 bytes, 12 ins)  [Stan: func_080E1A28 @ 080E1A28]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E11C8
	.type func_080E11C8, %function
func_080E11C8:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E11DE
	adds	r0, r2, #0
	bl	func_08000608
.L080E11DE:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E11C8, .-func_080E11C8

@ ------------------------------------------------------------
@ func_080E11E8  @ ROM 0x0E11E8  (12 bytes, 5 ins)  [Stan: func_080E1A48 @ 080E1A48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E11E8
	.type func_080E11E8, %function
func_080E11E8:
	push	{lr}
	bl	func_08076AE0
	movs	r0, #1
	pop	{r1}
	bx	r1
	.size func_080E11E8, .-func_080E11E8

@ ------------------------------------------------------------
@ func_080E11F4  @ ROM 0x0E11F4  (18 bytes, 8 ins)  [Stan: func_080E1A54 @ 080E1A54]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E11F4
	.type func_080E11F4, %function
func_080E11F4:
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
	.size func_080E11F4, .-func_080E11F4

@ ------------------------------------------------------------
@ func_080E1210  @ ROM 0x0E1210  (412 bytes, 201 ins)  [Stan: func_080E1A70 @ 080E1A70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1210
	.type func_080E1210, %function
func_080E1210:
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
	bl	func_08008928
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
	bl	func_08008928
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
	.size func_080E1210, .-func_080E1210

@ ------------------------------------------------------------
@ func_080E13B8  @ ROM 0x0E13B8  (74 bytes, 36 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E13B8
	.type func_080E13B8, %function
func_080E13B8:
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
	.size func_080E13B8, .-func_080E13B8

@ ------------------------------------------------------------
@ func_080E1410  @ ROM 0x0E1410  (218 bytes, 106 ins)  [Stan: func_080E1C70 @ 080E1C70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1410
	.type func_080E1410, %function
func_080E1410:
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
	bl	func_08008928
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
	.size func_080E1410, .-func_080E1410

@ ------------------------------------------------------------
@ func_080E14F4  @ ROM 0x0E14F4  (46 bytes, 22 ins)  [Stan: func_080E1D54 @ 080E1D54]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E14F4
	.type func_080E14F4, %function
func_080E14F4:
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
	.size func_080E14F4, .-func_080E14F4

@ ------------------------------------------------------------
@ func_080E152C  @ ROM 0x0E152C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E152C
	.type func_080E152C, %function
func_080E152C:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size func_080E152C, .-func_080E152C

@ ------------------------------------------------------------
@ func_080E1538  @ ROM 0x0E1538  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1538
	.type func_080E1538, %function
func_080E1538:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size func_080E1538, .-func_080E1538

@ ------------------------------------------------------------
@ func_080E1544  @ ROM 0x0E1544  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1544
	.type func_080E1544, %function
func_080E1544:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size func_080E1544, .-func_080E1544

@ ------------------------------------------------------------
@ func_080E1550  @ ROM 0x0E1550  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1550
	.type func_080E1550, %function
func_080E1550:
	push	{lr}
	bl	func_08076A44
	pop	{r0}
	bx	r0
	.size func_080E1550, .-func_080E1550

@ ------------------------------------------------------------
@ func_080E155C  @ ROM 0x0E155C  (12 bytes, 5 ins)  [Stan: func_080E1DBC @ 080E1DBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E155C
	.type func_080E155C, %function
func_080E155C:
	push	{lr}
	bl	func_08076AE0
	movs	r0, #1
	pop	{r1}
	bx	r1
	.word	0xF795B500
	.word	0xBC01FA6B
	.word	0x00004700
	.size func_080E155C, .-func_080E155C

@ ------------------------------------------------------------
@ func_080E1574  @ ROM 0x0E1574  (76 bytes, 36 ins)  [Stan: func_080E1DD4 @ 080E1DD4]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1574
	.type func_080E1574, %function
func_080E1574:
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
	bl	func_080D30CC
.L080E15B2:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086C4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.word	0x000005B4
	.size func_080E1574, .-func_080E1574

@ ------------------------------------------------------------
@ func_080E15C8  @ ROM 0x0E15C8  (346 bytes, 155 ins)  [Stan: func_080E1E28 @ 080E1E28]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E15C8
	.type func_080E15C8, %function
func_080E15C8:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_080CFAE4
.L080E16F6:
	adds	r0, r4, #0
	bl	func_08000608
.L080E16FC:
	ldr	r1, [r5, #8]
	cmp	r1, #0
	beq	.L080E170E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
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
	.size func_080E15C8, .-func_080E15C8

@ ------------------------------------------------------------
@ func_080E174C  @ ROM 0x0E174C  (106 bytes, 43 ins)  [Stan: func_080E1FAC @ 080E1FAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E174C
	.type func_080E174C, %function
func_080E174C:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	.size func_080E174C, .-func_080E174C

@ ------------------------------------------------------------
@ func_080E17B8  @ ROM 0x0E17B8  (120 bytes, 55 ins)  [Stan: func_080E2018 @ 080E2018]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E17B8
	.type func_080E17B8, %function
func_080E17B8:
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
	bl	func_080E1860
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
	bl	func_080CFAE4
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
	bl	func_080D30CC
.L080E1822:
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080086C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080E17B8, .-func_080E17B8

@ ------------------------------------------------------------
@ func_080E1834  @ ROM 0x0E1834  (44 bytes, 22 ins)  [Stan: func_080E2094 @ 080E2094]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1834
	.type func_080E1834, %function
func_080E1834:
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
	.size func_080E1834, .-func_080E1834

@ ------------------------------------------------------------
@ func_080E1860  @ ROM 0x0E1860  (56 bytes, 24 ins)  [Stan: func_080E20C0 @ 080E20C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1860
	.type func_080E1860, %function
func_080E1860:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #0x20]
	cmp	r0, #0
	beq	.L080E1870
	bl	func_080CFAE4
.L080E1870:
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L080E187A
	bl	func_080CFAE4
.L080E187A:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080E1884
	bl	func_080CFAE4
.L080E1884:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E1892
	adds	r0, r4, #0
	bl	func_08000608
.L080E1892:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xF78FB500
	.word	0xBC01F823
	.word	0x00004700
	.size func_080E1860, .-func_080E1860

@ ------------------------------------------------------------
@ func_080E18A4  @ ROM 0x0E18A4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E18A4
	.type func_080E18A4, %function
func_080E18A4:
	push	{lr}
	bl	func_080708E4
	pop	{r0}
	bx	r0
	.size func_080E18A4, .-func_080E18A4

@ ------------------------------------------------------------
@ func_080E18B0  @ ROM 0x0E18B0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E18B0
	.type func_080E18B0, %function
func_080E18B0:
	push	{lr}
	bl	func_080708E4
	pop	{r0}
	bx	r0
	.size func_080E18B0, .-func_080E18B0

@ ------------------------------------------------------------
@ func_080E18BC  @ ROM 0x0E18BC  (76 bytes, 36 ins)  [Stan: func_080E211C @ 080E211C]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E18BC
	.type func_080E18BC, %function
func_080E18BC:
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
	bl	func_080D30CC
.L080E18FA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080086C4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.word	0x000005B4
	.size func_080E18BC, .-func_080E18BC

@ ------------------------------------------------------------
@ func_080E1910  @ ROM 0x0E1910  (54 bytes, 27 ins)  [Stan: func_080E2170 @ 080E2170]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1910
	.type func_080E1910, %function
func_080E1910:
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
	.size func_080E1910, .-func_080E1910

@ ------------------------------------------------------------
@ func_080E1948  @ ROM 0x0E1948  (54 bytes, 27 ins)  [Stan: func_080E21A8 @ 080E21A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1948
	.type func_080E1948, %function
func_080E1948:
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
	.size func_080E1948, .-func_080E1948

@ ------------------------------------------------------------
@ func_080E1980  @ ROM 0x0E1980  (178 bytes, 85 ins)  [Stan: func_080E21E0 @ 080E21E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1980
	.type func_080E1980, %function
func_080E1980:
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
	bl	func_080E1910
.L080E19C2:
	ldr	r0, [r4, #4]
	strb	r6, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	strb	r7, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	adds	r1, r5, #0
	bl	func_080E1948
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
	bl	func_080E1948
.L080E1A04:
	ldr	r0, [r4, #4]
	strb	r6, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	strb	r7, [r0]
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	adds	r1, r5, #0
	bl	func_080E1910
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
	.size func_080E1980, .-func_080E1980

@ ------------------------------------------------------------
@ func_080E1A34  @ ROM 0x0E1A34  (190 bytes, 90 ins)  [Stan: func_080E2294 @ 080E2294]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1A34
	.type func_080E1A34, %function
func_080E1A34:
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
	bl	func_080CFA7C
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
	bl	func_080CFA7C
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
	bl	func_080E1980
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1A34, .-func_080E1A34

@ ------------------------------------------------------------
@ func_080E1AF4  @ ROM 0x0E1AF4  (60 bytes, 30 ins)  [Stan: func_080E2354 @ 080E2354]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1AF4
	.type func_080E1AF4, %function
func_080E1AF4:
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
	.size func_080E1AF4, .-func_080E1AF4

@ ------------------------------------------------------------
@ func_080E1B30  @ ROM 0x0E1B30  (178 bytes, 86 ins)  [Stan: func_080E2390 @ 080E2390]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1B30
	.type func_080E1B30, %function
func_080E1B30:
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
	bl	func_080E1A34
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E1BCA
.L080E1B98:
	adds	r0, r4, #0
	bl	func_080E1AF4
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
	bl	func_080E1A34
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
	.size func_080E1B30, .-func_080E1B30

@ ------------------------------------------------------------
@ func_080E1BE4  @ ROM 0x0E1BE4  (438 bytes, 210 ins)  [Stan: func_080E2444 @ 080E2444]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1BE4
	.type func_080E1BE4, %function
func_080E1BE4:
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
	bl	func_080E1B30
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
	bl	func_080E22C8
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
	bl	func_080E1B30
	ldr	r0, [sp, #8]
	b	.L080E1D88
.L080E1C9E:
	str	r2, [sp, #8]
	adds	r0, r2, #0
	bl	func_080E1AF4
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
	bl	func_080E1A34
	b	.L080E1D8A
.L080E1CFA:
	mov	r1, r8
	ldr	r0, [r1]
	str	r0, [sp, #0xc]
	bl	func_080E22C8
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
	bl	func_080E1A34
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
	bl	func_080E1A34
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
	bl	func_080E1B30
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
	.size func_080E1BE4, .-func_080E1BE4

@ ------------------------------------------------------------
@ func_080E1D9C  @ ROM 0x0E1D9C  (512 bytes, 250 ins)  [Stan: func_080E25FC @ 080E25FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1D9C
	.type func_080E1D9C, %function
func_080E1D9C:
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
	bl	func_080E1910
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
	bl	func_080E1948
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
	bl	func_080E1910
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
	bl	func_080E1948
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
	bl	func_080E1910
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
	bl	func_080E1948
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
	.size func_080E1D9C, .-func_080E1D9C

@ ------------------------------------------------------------
@ func_080E1F9C  @ ROM 0x0E1F9C  (190 bytes, 90 ins)  [Stan: func_080E27FC @ 080E27FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E1F9C
	.type func_080E1F9C, %function
func_080E1F9C:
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
	bl	func_080CFA7C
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
	bl	func_080CFA7C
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
	bl	func_080E1980
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E1F9C, .-func_080E1F9C

@ ------------------------------------------------------------
@ func_080E205C  @ ROM 0x0E205C  (178 bytes, 86 ins)  [Stan: func_080E28BC @ 080E28BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E205C
	.type func_080E205C, %function
func_080E205C:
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
	bl	func_080E1F9C
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E20F6
.L080E20C4:
	adds	r0, r4, #0
	bl	func_080E1AF4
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
	bl	func_080E1F9C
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
	.size func_080E205C, .-func_080E205C

@ ------------------------------------------------------------
@ func_080E2110  @ ROM 0x0E2110  (438 bytes, 210 ins)  [Stan: func_080E2970 @ 080E2970]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2110
	.type func_080E2110, %function
func_080E2110:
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
	bl	func_080E205C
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
	bl	func_080E22C8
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
	bl	func_080E205C
	ldr	r0, [sp, #8]
	b	.L080E22B4
.L080E21CA:
	str	r2, [sp, #8]
	adds	r0, r2, #0
	bl	func_080E1AF4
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
	bl	func_080E1F9C
	b	.L080E22B6
.L080E2226:
	mov	r1, r8
	ldr	r0, [r1]
	str	r0, [sp, #0xc]
	bl	func_080E22C8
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
	bl	func_080E1F9C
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
	bl	func_080E1F9C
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
	bl	func_080E205C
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
	.size func_080E2110, .-func_080E2110

@ ------------------------------------------------------------
@ func_080E22C8  @ ROM 0x0E22C8  (52 bytes, 26 ins)  [Stan: func_080E2B28 @ 080E2B28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E22C8
	.type func_080E22C8, %function
func_080E22C8:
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
	.size func_080E22C8, .-func_080E22C8

@ ------------------------------------------------------------
@ func_080E22FC  @ ROM 0x0E22FC  (42 bytes, 19 ins)  [Stan: func_080E2B5C @ 080E2B5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E22FC
	.type func_080E22FC, %function
func_080E22FC:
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
	bl	func_080CFAE4
.L080E231A:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080E2306
.L080E2320:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E22FC, .-func_080E22FC

@ ------------------------------------------------------------
@ func_080E2328  @ ROM 0x0E2328  (42 bytes, 19 ins)  [Stan: func_080E2B88 @ 080E2B88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2328
	.type func_080E2328, %function
func_080E2328:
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
	bl	func_080CFAE4
.L080E2346:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080E2332
.L080E234C:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E2328, .-func_080E2328

@ ------------------------------------------------------------
@ func_080E2354  @ ROM 0x0E2354  (510 bytes, 250 ins)  [Stan: func_080E2BB4 @ 080E2BB4]
@   refs: 0x080FB8FA
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2354
	.type func_080E2354, %function
func_080E2354:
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
	.size func_080E2354, .-func_080E2354

@ ------------------------------------------------------------
@ func_080E2568  @ ROM 0x0E2568  (108 bytes, 48 ins)  [Stan: func_080E2DC8 @ 080E2DC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2568
	.type func_080E2568, %function
func_080E2568:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	bl	func_0800787C
	adds	r4, r6, #4
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r0, #0x18
	bl	func_080CFA7C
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
	bl	func_08007130
	adds	r4, r6, #0
	adds	r4, #0x18
	str	r5, [r4, #4]
	movs	r0, #0x18
	bl	func_080CFA7C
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
	.size func_080E2568, .-func_080E2568

@ ------------------------------------------------------------
@ func_080E260C  @ ROM 0x0E260C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E260C
	.type func_080E260C, %function
func_080E260C:
	push	{lr}
	bl	func_080086C4
	pop	{r0}
	bx	r0
	.size func_080E260C, .-func_080E260C

@ ------------------------------------------------------------
@ func_080E2618  @ ROM 0x0E2618  (42 bytes, 19 ins)  [Stan: func_080E2E78 @ 080E2E78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2618
	.type func_080E2618, %function
func_080E2618:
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
	bl	func_080CFAE4
.L080E2636:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080E2622
.L080E263C:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E2618, .-func_080E2618

@ ------------------------------------------------------------
@ func_080E2644  @ ROM 0x0E2644  (206 bytes, 98 ins)  [Stan: func_080E2EA4 @ 080E2EA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2644
	.type func_080E2644, %function
func_080E2644:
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
	bl	func_080CFA7C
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
	bl	func_080CFA7C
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
	bl	func_080E1980
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E2644, .-func_080E2644

@ ------------------------------------------------------------
@ func_080E2714  @ ROM 0x0E2714  (222 bytes, 108 ins)  [Stan: func_080E2F74 @ 080E2F74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2714
	.type func_080E2714, %function
func_080E2714:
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
	bl	func_080E2644
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E27D6
.L080E278E:
	adds	r0, r5, #0
	bl	func_080E1AF4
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
	bl	func_080E2644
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
	.size func_080E2714, .-func_080E2714

@ ------------------------------------------------------------
@ func_080E27F4  @ ROM 0x0E27F4  (658 bytes, 320 ins)  [Stan: func_080E3054 @ 080E3054]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E27F4
	.type func_080E27F4, %function
func_080E27F4:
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
	bl	func_080E2714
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
	bl	func_080E22C8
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
	bl	func_080E2644
	b	.L080E2A74
.L080E292A:
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080E2714
	ldr	r0, [sp, #8]
	b	.L080E2A72
.L080E2938:
	str	r2, [sp, #8]
	adds	r0, r2, #0
	bl	func_080E1AF4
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
	bl	func_080E22C8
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
	bl	func_080E2644
	b	.L080E2A74
.L080E2A4A:
	str	r4, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r3, #0
	bl	func_080E2644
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
	bl	func_080E2714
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
	.size func_080E27F4, .-func_080E27F4

@ ------------------------------------------------------------
@ func_080E2A88  @ ROM 0x0E2A88  (172 bytes, 78 ins)
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2A88
	.type func_080E2A88, %function
func_080E2A88:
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
	bl	func_080E2618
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
	bl	func_080CFAE4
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
	bl	func_080CFAE4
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
	bl	func_080D30CC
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
	.size func_080E2A88, .-func_080E2A88

@ ------------------------------------------------------------
@ func_080E2B38  @ ROM 0x0E2B38  (56 bytes, 28 ins)  [Stan: func_080E3398 @ 080E3398]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2B38
	.type func_080E2B38, %function
func_080E2B38:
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
	.size func_080E2B38, .-func_080E2B38

@ ------------------------------------------------------------
@ func_080E2C34  @ ROM 0x0E2C34  (72 bytes, 33 ins)  [Stan: func_080E3494 @ 080E3494]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2C34
	.type func_080E2C34, %function
func_080E2C34:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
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
	bl	func_080D30CC
.L080E2C72:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E2C34, .-func_080E2C34

@ ------------------------------------------------------------
@ func_080E2C7C  @ ROM 0x0E2C7C  (38 bytes, 17 ins)  [Stan: func_080E34DC @ 080E34DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2C7C
	.type func_080E2C7C, %function
func_080E2C7C:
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
	bl	func_080D30CC
.L080E2C94:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E2C7C, .-func_080E2C7C

@ ------------------------------------------------------------
@ func_080E2CA4  @ ROM 0x0E2CA4  (212 bytes, 91 ins)  [Stan: func_080E3504 @ 080E3504]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2CA4
	.type func_080E2CA4, %function
func_080E2CA4:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080E2CB8
	movs	r1, #3
	bl	func_080CDBEC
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
	bl	func_0800718C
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
	bl	func_08000608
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
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	func_08000608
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	.size func_080E2CA4, .-func_080E2CA4

@ ------------------------------------------------------------
@ func_080E2D7C  @ ROM 0x0E2D7C  (12 bytes, 5 ins)  [Stan: func_080E35DC @ 080E35DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2D7C
	.type func_080E2D7C, %function
func_080E2D7C:
	push	{lr}
	subs	r0, #8
	bl	func_08092DD4
	pop	{r0}
	bx	r0
	.size func_080E2D7C, .-func_080E2D7C

@ ------------------------------------------------------------
@ func_080E2D88  @ ROM 0x0E2D88  (36 bytes, 16 ins)  [Stan: func_080E35E8 @ 080E35E8]
@   refs: 0x080FFE70
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2D88
	.type func_080E2D88, %function
func_080E2D88:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFE70
	.size func_080E2D88, .-func_080E2D88

@ ------------------------------------------------------------
@ func_080E2DB0  @ ROM 0x0E2DB0  (24 bytes, 11 ins)  [Stan: func_080E3610 @ 080E3610]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2DB0
	.type func_080E2DB0, %function
func_080E2DB0:
	push	{lr}
	subs	r0, #8
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r0, r0, #0x1f
	pop	{r1}
	bx	r1
	.size func_080E2DB0, .-func_080E2DB0

@ ------------------------------------------------------------
@ func_080E2DC8  @ ROM 0x0E2DC8  (36 bytes, 16 ins)  [Stan: func_080E3628 @ 080E3628]
@   refs: 0x080FFEBC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2DC8
	.type func_080E2DC8, %function
func_080E2DC8:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFEBC
	.size func_080E2DC8, .-func_080E2DC8

@ ------------------------------------------------------------
@ func_080E2DF0  @ ROM 0x0E2DF0  (36 bytes, 16 ins)  [Stan: func_080E3650 @ 080E3650]
@   refs: 0x080FFEDC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2DF0
	.type func_080E2DF0, %function
func_080E2DF0:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFEDC
	.size func_080E2DF0, .-func_080E2DF0

@ ------------------------------------------------------------
@ func_080E2E18  @ ROM 0x0E2E18  (54 bytes, 25 ins)  [Stan: func_080E3678 @ 080E3678]
@   refs: 0x080FFEF4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2E18
	.type func_080E2E18, %function
func_080E2E18:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFEF4
	.size func_080E2E18, .-func_080E2E18

@ ------------------------------------------------------------
@ func_080E2E54  @ ROM 0x0E2E54  (124 bytes, 52 ins)  [Stan: func_080E36B4 @ 080E36B4]
@   refs: 0x080FFF24, 0x080FFF2C, 0x080FFF34
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2E54
	.type func_080E2E54, %function
func_080E2E54:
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
	bl	func_08050AC0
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
	bl	func_08050AC0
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
	.size func_080E2E54, .-func_080E2E54

@ ------------------------------------------------------------
@ func_080E2ED4  @ ROM 0x0E2ED4  (36 bytes, 16 ins)  [Stan: func_080E3734 @ 080E3734]
@   refs: 0x080FFF3C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2ED4
	.type func_080E2ED4, %function
func_080E2ED4:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF3C
	.size func_080E2ED4, .-func_080E2ED4

@ ------------------------------------------------------------
@ func_080E2EFC  @ ROM 0x0E2EFC  (24 bytes, 11 ins)  [Stan: func_080E375C @ 080E375C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2EFC
	.type func_080E2EFC, %function
func_080E2EFC:
	push	{lr}
	subs	r0, #8
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r0, r0, #0x1f
	pop	{r1}
	bx	r1
	.size func_080E2EFC, .-func_080E2EFC

@ ------------------------------------------------------------
@ func_080E2F14  @ ROM 0x0E2F14  (32 bytes, 14 ins)  [Stan: func_080E3774 @ 080E3774]
@   refs: 0x080FFF74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2F14
	.type func_080E2F14, %function
func_080E2F14:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF74
	.word	0x00004770
	.size func_080E2F14, .-func_080E2F14

@ ------------------------------------------------------------
@ func_080E2F3C  @ ROM 0x0E2F3C  (50 bytes, 23 ins)  [Stan: func_080E379C @ 080E379C]
@   refs: 0x080FFF8C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2F3C
	.type func_080E2F3C, %function
func_080E2F3C:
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
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF8C
	.size func_080E2F3C, .-func_080E2F3C

@ ------------------------------------------------------------
@ func_080E2F74  @ ROM 0x0E2F74  (124 bytes, 56 ins)  [Stan: func_080E37DC @ 080E37DC]
@   refs: 0x080FFF2C, 0x080FFF34
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2F74
	.type func_080E2F74, %function
func_080E2F74:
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
	.size func_080E2F74, .-func_080E2F74

@ ------------------------------------------------------------
@ func_080E2FF4  @ ROM 0x0E2FF4  (12 bytes, 5 ins)  [Stan: func_080E385C @ 080E385C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E2FF4
	.type func_080E2FF4, %function
func_080E2FF4:
	push	{lr}
	subs	r0, #8
	bl	func_080088CC
	pop	{r1}
	bx	r1
	.size func_080E2FF4, .-func_080E2FF4

@ ------------------------------------------------------------
@ func_080E3000  @ ROM 0x0E3000  (12 bytes, 5 ins)  [Stan: func_080E3868 @ 080E3868]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3000
	.type func_080E3000, %function
func_080E3000:
	push	{lr}
	subs	r0, #8
	bl	func_080088D4
	pop	{r1}
	bx	r1
	.size func_080E3000, .-func_080E3000

@ ------------------------------------------------------------
@ func_080E300C  @ ROM 0x0E300C  (58 bytes, 28 ins)  [Stan: func_080E3874 @ 080E3874]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E300C
	.type func_080E300C, %function
func_080E300C:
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
	bl	func_080D30C8
	movs	r1, #0
	cmp	r0, #0
	bne	.L080E3040
	movs	r1, #1
.L080E3040:
	adds	r0, r1, #0
.L080E3042:
	pop	{r1}
	bx	r1
	.size func_080E300C, .-func_080E300C

@ ------------------------------------------------------------
@ func_080E3048  @ ROM 0x0E3048  (48 bytes, 24 ins)  [Stan: func_080E38B0 @ 080E38B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3048
	.type func_080E3048, %function
func_080E3048:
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
	.size func_080E3048, .-func_080E3048

@ ------------------------------------------------------------
@ func_080E3078  @ ROM 0x0E3078  (48 bytes, 23 ins)  [Stan: func_080E38E0 @ 080E38E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3078
	.type func_080E3078, %function
func_080E3078:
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
	bl	func_080D30C8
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
	.size func_080E3078, .-func_080E3078

@ ------------------------------------------------------------
@ func_080E30AC  @ ROM 0x0E30AC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E30AC
	.type func_080E30AC, %function
func_080E30AC:
	push	{lr}
	bl	func_080CFBC4
	pop	{r0}
	bx	r0
	.size func_080E30AC, .-func_080E30AC

@ ------------------------------------------------------------
@ func_080E30B8  @ ROM 0x0E30B8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E30B8
	.type func_080E30B8, %function
func_080E30B8:
	push	{lr}
	bl	func_080CFB74
	pop	{r0}
	bx	r0
	.size func_080E30B8, .-func_080E30B8

@ ------------------------------------------------------------
@ func_080E30C4  @ ROM 0x0E30C4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E30C4
	.type func_080E30C4, %function
func_080E30C4:
	push	{lr}
	bl	func_080CFBE0
	pop	{r0}
	bx	r0
	.size func_080E30C4, .-func_080E30C4

@ ------------------------------------------------------------
@ func_080E30D0  @ ROM 0x0E30D0  (90 bytes, 42 ins)  [Stan: func_080E3938 @ 080E3938]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E30D0
	.type func_080E30D0, %function
func_080E30D0:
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
	bl	func_080D30C8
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
	bl	func_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E3122
.L080E3112:
	bl	func_080CFF54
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
	.size func_080E30D0, .-func_080E30D0

@ ------------------------------------------------------------
@ func_080E312C  @ ROM 0x0E312C  (86 bytes, 40 ins)  [Stan: func_080E3994 @ 080E3994]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E312C
	.type func_080E312C, %function
func_080E312C:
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
	bl	func_080D30C8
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
	bl	func_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	bne	.L080E3176
.L080E316E:
	bl	func_080CFF54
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
	.size func_080E312C, .-func_080E312C

@ ------------------------------------------------------------
@ func_080E3184  @ ROM 0x0E3184  (88 bytes, 41 ins)  [Stan: func_080E39EC @ 080E39EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3184
	.type func_080E3184, %function
func_080E3184:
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
	bl	func_080D30C8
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
	bl	func_080D30C8
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	beq	.L080E31CA
.L080E31C6:
	movs	r0, #1
	b	.L080E31D6
.L080E31CA:
	bl	func_080CFF38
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
	.size func_080E3184, .-func_080E3184

@ ------------------------------------------------------------
@ func_080E31E8  @ ROM 0x0E31E8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E31E8
	.type func_080E31E8, %function
func_080E31E8:
	push	{lr}
	bl	func_080CFEFC
	pop	{r1}
	bx	r1
	.size func_080E31E8, .-func_080E31E8

@ ------------------------------------------------------------
@ func_080E31F4  @ ROM 0x0E31F4  (16 bytes, 7 ins)  [Stan: func_080E3A5C @ 080E3A5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E31F4
	.type func_080E31F4, %function
func_080E31F4:
	push	{lr}
	adds	r0, r1, #0
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	bl	func_080CFEC8
	pop	{r0}
	bx	r0
	.size func_080E31F4, .-func_080E31F4

@ ------------------------------------------------------------
@ func_080E3204  @ ROM 0x0E3204  (18 bytes, 8 ins)  [Stan: func_080E3A6C @ 080E3A6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3204
	.type func_080E3204, %function
func_080E3204:
	push	{lr}
	adds	r0, r1, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	ldr	r3, [sp, #4]
	bl	func_080CFDDC
	pop	{r0}
	bx	r0
	.size func_080E3204, .-func_080E3204

@ ------------------------------------------------------------
@ func_080E3218  @ ROM 0x0E3218  (12 bytes, 5 ins)  [Stan: func_080E3A80 @ 080E3A80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3218
	.type func_080E3218, %function
func_080E3218:
	push	{lr}
	movs	r0, #0
	bl	func_080CFCD8
	pop	{r0}
	bx	r0
	.size func_080E3218, .-func_080E3218

@ ------------------------------------------------------------
@ func_080E3224  @ ROM 0x0E3224  (14 bytes, 6 ins)  [Stan: func_080E3A8C @ 080E3A8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3224
	.type func_080E3224, %function
func_080E3224:
	push	{lr}
	adds	r0, r1, #0
	adds	r1, r2, #0
	bl	func_080CFCC8
	pop	{r0}
	bx	r0
	.size func_080E3224, .-func_080E3224

@ ------------------------------------------------------------
@ func_080E3234  @ ROM 0x0E3234  (194 bytes, 13 ins)  [Stan: func_080E3A9C @ 080E3A9C]
@   refs: 0x080E324C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3234
	.type func_080E3234, %function
func_080E3234:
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
	.size func_080E3234, .-func_080E3234

@ ------------------------------------------------------------
@ func_080E32F8  @ ROM 0x0E32F8  (28 bytes, 12 ins)  [Stan: func_080E3B60 @ 080E3B60]
@   refs: 0x080E733C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E32F8
	.type func_080E32F8, %function
func_080E32F8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r4]
	bl	func_080CFB70
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08093D2C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E733C
	.size func_080E32F8, .-func_080E32F8

@ ------------------------------------------------------------
@ func_080E3318  @ ROM 0x0E3318  (186 bytes, 80 ins)  [Stan: func_080E3B80 @ 080E3B80]
@   refs: 0x081005EA, 0x081006EF
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3318
	.type func_080E3318, %function
func_080E3318:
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
	bl	func_0800DC88
	adds	r0, r4, #0
	bl	func_0800DC98
	b	.L080E338C
.L080E337A:
	add	r4, sp, #0x24
	ldrh	r1, [r1, #4]
	subs	r1, #0xac
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF38
.L080E338C:
	adds	r5, r0, #0
.L080E338E:
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E339A
	movs	r4, #0x1f
.L080E339A:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	mov	r1, sp
	bl	func_080D32E0
	b	.L080E33C8
.L080E33BA:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	func_080D32E0
.L080E33C8:
	adds	r0, r6, #0
	add	sp, #0x28
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080E3318, .-func_080E3318

@ ------------------------------------------------------------
@ func_080E33D4  @ ROM 0x0E33D4  (330 bytes, 141 ins)  [Stan: func_080E3C3C @ 080E3C3C]
@   refs: 0x080E4E68, 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E33D4
	.type func_080E33D4, %function
func_080E33D4:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	.size func_080E33D4, .-func_080E33D4

@ ------------------------------------------------------------
@ func_080E352C  @ ROM 0x0E352C  (26 bytes, 12 ins)  [Stan: func_080E3D94 @ 080E3D94]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E352C
	.type func_080E352C, %function
func_080E352C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E3542
	adds	r0, r2, #0
	bl	func_08000608
.L080E3542:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E352C, .-func_080E352C

@ ------------------------------------------------------------
@ func_080E354C  @ ROM 0x0E354C  (116 bytes, 58 ins)  [Stan: func_080E3DB4 @ 080E3DB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E354C
	.type func_080E354C, %function
func_080E354C:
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
	.size func_080E354C, .-func_080E354C

@ ------------------------------------------------------------
@ func_080E35C0  @ ROM 0x0E35C0  (116 bytes, 58 ins)  [Stan: func_080E3E28 @ 080E3E28]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_080E3634  @ ROM 0x0E3634  (164 bytes, 75 ins)  [Stan: func_080E3E9C @ 080E3E9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3634
	.type func_080E3634, %function
func_080E3634:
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
	.size func_080E3634, .-func_080E3634

@ ------------------------------------------------------------
@ func_080E36D8  @ ROM 0x0E36D8  (350 bytes, 150 ins)  [Stan: func_080E3F40 @ 080E3F40]
@   refs: 0x0810447C, 0x08104480, 0x08104484, 0x08104488
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E36D8
	.type func_080E36D8, %function
func_080E36D8:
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
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3722
	movs	r4, #0x1f
.L080E3722:
	mov	r0, sp
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r1, sp
	adds	r0, r1, r4
	strb	r5, [r0]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	func_080D32E0
	b	.L080E382C
	.word	0x447C0000
	.byte	0x10
	.byte	0x08
.L080E3744:
	ldr	r7, [pc, #0x24]
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3754
	movs	r4, #0x1f
.L080E3754:
	mov	r0, sp
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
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
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3788
	movs	r4, #0x1f
.L080E3788:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
.L080E379E:
	adds	r0, r6, #4
	mov	r1, sp
	bl	func_080D32E0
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
	bl	func_0804E98C
	b	.L080E37D8
.L080E37CC:
	movs	r0, #4
	ldrsb	r0, [r3, r0]
	mov	r1, sp
	movs	r2, #0
	bl	func_0804E98C
.L080E37D8:
	add	r5, sp, #0x20
	mov	r0, sp
	bl	func_080D3330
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
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x1f
	bls	.L080E3800
	movs	r4, #0x1f
.L080E3800:
	adds	r0, r5, #0
	adds	r1, r7, #0
.L080E3804:
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r5, r4
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #1
	strb	r0, [r6]
	adds	r0, r6, #4
	adds	r1, r5, #0
	bl	func_080D32E0
	b	.L080E382C
.L080E381E:
	mov	r1, sp
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r6]
	adds	r0, r6, #4
	bl	func_080D32E0
.L080E382C:
	adds	r0, r6, #0
	add	sp, #0x40
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E36D8, .-func_080E36D8

@ ------------------------------------------------------------
@ func_080E3838  @ ROM 0x0E3838  (230 bytes, 97 ins)  [Stan: func_080E40A0 @ 080E40A0]
@   refs: 0x080E4E68, 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3838
	.type func_080E3838, %function
func_080E3838:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
	movs	r0, #0xc2
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	movs	r0, #0xbe
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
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
	.size func_080E3838, .-func_080E3838

@ ------------------------------------------------------------
@ func_080E3928  @ ROM 0x0E3928  (26 bytes, 12 ins)  [Stan: func_080E4190 @ 080E4190]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3928
	.type func_080E3928, %function
func_080E3928:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E393E
	adds	r0, r2, #0
	bl	func_08000608
.L080E393E:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080E3928, .-func_080E3928

@ ------------------------------------------------------------
@ func_080E3948  @ ROM 0x0E3948  (56 bytes, 25 ins)  [Stan: func_080E41B0 @ 080E41B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3948
	.type func_080E3948, %function
func_080E3948:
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
	bl	func_080D30CC
.L080E3960:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080E3972
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080E3972:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E3948, .-func_080E3948

@ ------------------------------------------------------------
@ func_080E3980  @ ROM 0x0E3980  (38 bytes, 17 ins)  [Stan: func_080E41E8 @ 080E41E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3980
	.type func_080E3980, %function
func_080E3980:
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
	bl	func_080D30CC
.L080E3998:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E3980, .-func_080E3980

@ ------------------------------------------------------------
@ func_080E39A8  @ ROM 0x0E39A8  (38 bytes, 17 ins)  [Stan: func_080E4210 @ 080E4210]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E39A8
	.type func_080E39A8, %function
func_080E39A8:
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
	bl	func_080D30CC
.L080E39C0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080E39A8, .-func_080E39A8

@ ------------------------------------------------------------
@ func_080E39D0  @ ROM 0x0E39D0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E39D0
	.type func_080E39D0, %function
func_080E39D0:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080E39D0, .-func_080E39D0

@ ------------------------------------------------------------
@ func_080E39DC  @ ROM 0x0E39DC  (190 bytes, 90 ins)  [Stan: func_080E4244 @ 080E4244]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E39DC
	.type func_080E39DC, %function
func_080E39DC:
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
	bl	func_080CFA7C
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
	bl	func_080CFA7C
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
	bl	func_080E1980
	ldr	r0, [r6, #8]
	adds	r0, #1
	str	r0, [r6, #8]
	str	r4, [r7]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080E39DC, .-func_080E39DC

@ ------------------------------------------------------------
@ func_080E3A9C  @ ROM 0x0E3A9C  (178 bytes, 86 ins)  [Stan: func_080E4304 @ 080E4304]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3A9C
	.type func_080E3A9C, %function
func_080E3A9C:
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
	bl	func_080E39DC
	movs	r1, #1
	ldr	r0, [sp, #0x10]
	b	.L080E3B36
.L080E3B04:
	adds	r0, r4, #0
	bl	func_080E1AF4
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
	bl	func_080E39DC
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
	.size func_080E3A9C, .-func_080E3A9C

@ ------------------------------------------------------------
@ func_080E3B50  @ ROM 0x0E3B50  (66 bytes, 30 ins)  [Stan: func_080E43B8 @ 080E43B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3B50
	.type func_080E3B50, %function
func_080E3B50:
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
	bl	func_080DBD30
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
	bl	func_080CFAE4
.L080E3B84:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080A45A4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E3B50, .-func_080E3B50

@ ------------------------------------------------------------
@ func_080E3B94  @ ROM 0x0E3B94  (58 bytes, 27 ins)  [Stan: func_080E43FC @ 080E43FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3B94
	.type func_080E3B94, %function
func_080E3B94:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #8
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r0, #0x18
	bl	func_080CFA7C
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
	.size func_080E3B94, .-func_080E3B94

@ ------------------------------------------------------------
@ func_080E3BD0  @ ROM 0x0E3BD0  (126 bytes, 61 ins)  [Stan: func_080E4438 @ 080E4438]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3BD0
	.type func_080E3BD0, %function
func_080E3BD0:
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
	.size func_080E3BD0, .-func_080E3BD0

@ ------------------------------------------------------------
@ func_080E3C50  @ ROM 0x0E3C50  (38 bytes, 17 ins)  [Stan: func_080E44B8 @ 080E44B8]
@   refs: 0x080E55E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3C50
	.type func_080E3C50, %function
func_080E3C50:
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
	bl	func_08000608
.L080E3C70:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E55E0
	.size func_080E3C50, .-func_080E3C50

@ ------------------------------------------------------------
@ func_080E3C7C  @ ROM 0x0E3C7C  (44 bytes, 20 ins)  [Stan: func_080E44E4 @ 080E44E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3C7C
	.type func_080E3C7C, %function
func_080E3C7C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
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
	.size func_080E3C7C, .-func_080E3C7C

@ ------------------------------------------------------------
@ func_080E3CA8  @ ROM 0x0E3CA8  (48 bytes, 22 ins)  [Stan: func_080E4510 @ 080E4510]
@   refs: 0x080E5690
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3CA8
	.type func_080E3CA8, %function
func_080E3CA8:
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
	bl	func_080D30CC
.L080E3CC4:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080E3CD2
	adds	r0, r4, #0
	bl	func_08000608
.L080E3CD2:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080E3CA8, .-func_080E3CA8

@ ------------------------------------------------------------
@ func_080E3CDC  @ ROM 0x0E3CDC  (26 bytes, 12 ins)  [Stan: func_080E4544 @ 080E4544]
@   refs: 0x080E55E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3CDC
	.type func_080E3CDC, %function
func_080E3CDC:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080E3CF2
	adds	r0, r2, #0
	bl	func_08000608
.L080E3CF2:
	pop	{r0}
	bx	r0
	.word	0x080E55E0
	.size func_080E3CDC, .-func_080E3CDC

@ ------------------------------------------------------------
@ func_080E3CFC  @ ROM 0x0E3CFC  (692 bytes, 309 ins)  [Stan: func_080E4564 @ 080E4564]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3CFC
	.type func_080E3CFC, %function
func_080E3CFC:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r1, [pc, #0x2ac]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080E3FF8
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
	bl	func_08000608
	ldr	r1, [pc, #0x288]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xf8
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x274]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E3E32
.L080E3E3E:
	ldr	r1, [pc, #0x18c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xa5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x178]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x168]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x154]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x96
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x144]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x91
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x130]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x8c
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x120]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E3ED8
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	.size func_080E3CFC, .-func_080E3CFC

@ ------------------------------------------------------------
@ func_080E3FF8  @ ROM 0x0E3FF8  (224 bytes, 89 ins)  [Stan: func_080E4860 @ 080E4860]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E3FF8
	.type func_080E3FF8, %function
func_080E3FF8:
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
	bl	func_08000608
.L080E40D2:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E3FF8, .-func_080E3FF8

@ ------------------------------------------------------------
@ func_080E40D8  @ ROM 0x0E40D8  (1028 bytes, 410 ins)  [Stan: func_080E4940 @ 080E4940]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E40D8
	.type func_080E40D8, %function
func_080E40D8:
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E40F2
.L080E40FE:
	ldr	r1, [pc, #0x30c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x304]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xa8
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x2f4]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E413C
.L080E4148:
	movs	r1, #0xa3
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E4168
.L080E4174:
	ldr	r1, [pc, #0x2a8]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x9c
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x298]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x290]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x28c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x97
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x278]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E41F2
.L080E41FE:
	ldr	r1, [pc, #0x23c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x234]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x8d
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x224]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_08000608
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_0800718C
	ldr	r0, [pc, #0x38]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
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
	.size func_080E40D8, .-func_080E40D8

@ ------------------------------------------------------------
@ func_080E44E8  @ ROM 0x0E44E8  (432 bytes, 188 ins)  [Stan: func_080E4D50 @ 080E4D50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E44E8
	.type func_080E44E8, %function
func_080E44E8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r1, #0xb6
	lsls	r1, r1, #3
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080E46CC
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
	bl	func_08000608
	movs	r1, #0xaa
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x178]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xa5
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x164]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x154]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x9b
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x140]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x96
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x130]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x91
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x11c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0x8c
	lsls	r1, r1, #3
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x10c]
	adds	r0, r4, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E45C0
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	.size func_080E44E8, .-func_080E44E8

@ ------------------------------------------------------------
@ func_080E46CC  @ ROM 0x0E46CC  (188 bytes, 75 ins)  [Stan: func_080E4F34 @ 080E4F34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E46CC
	.type func_080E46CC, %function
func_080E46CC:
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
	bl	func_08000608
.L080E4782:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E46CC, .-func_080E46CC

@ ------------------------------------------------------------
@ func_080E4788  @ ROM 0x0E4788  (606 bytes, 264 ins)  [Stan: func_080E4FF0 @ 080E4FF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4788
	.type func_080E4788, %function
func_080E4788:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r1, [pc, #0x258]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_080E4ABC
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
	bl	func_08000608
	movs	r1, #0xfd
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x22c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xf8
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x21c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xf3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x208]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xea
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x1f8]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xe5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E4830
.L080E483C:
	movs	r1, #0xd4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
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
	bl	func_08000608
	cmp	r6, r4
	bne	.L080E485C
.L080E4868:
	movs	r1, #0xc3
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x194]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x184]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xb9
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x170]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xb4
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x160]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xaf
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x14c]
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	movs	r1, #0xaa
	lsls	r1, r1, #3
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_08000608
	ldr	r1, [pc, #0x13c]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080E48F8
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	bl	func_080D30CC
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
	.size func_080E4788, .-func_080E4788

@ ------------------------------------------------------------
@ func_080E4A38  @ ROM 0x0E4A38  (132 bytes, 54 ins)  [Stan: func_080E52A0 @ 080E52A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4A38
	.type func_080E4A38, %function
func_080E4A38:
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
	.size func_080E4A38, .-func_080E4A38

@ ------------------------------------------------------------
@ func_080E4ABC  @ ROM 0x0E4ABC  (242 bytes, 96 ins)  [Stan: func_080E5324 @ 080E5324]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4ABC
	.type func_080E4ABC, %function
func_080E4ABC:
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
	bl	func_08000608
.L080E4BA8:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080E4ABC, .-func_080E4ABC

@ ------------------------------------------------------------
@ func_080E4BB0  @ ROM 0x0E4BB0  (16 bytes, 7 ins)  [Stan: func_080E5418 @ 080E5418]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4BB0
	.type func_080E4BB0, %function
func_080E4BB0:
	push	{lr}
	ldr	r0, [pc, #0xc]
	ldr	r0, [r0]
	ldr	r0, [r0]
	bl	func_080C9EE4
	pop	{r0}
	bx	r0
	.word	0x03000414
	.size func_080E4BB0, .-func_080E4BB0

@ ------------------------------------------------------------
@ func_080E4BC4  @ ROM 0x0E4BC4  (60 bytes, 27 ins)  [Stan: func_080E542C @ 080E542C]
@   refs: 0x080E4BB1, 0x080E79AC, 0x080E79B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4BC4
	.type func_080E4BC4, %function
func_080E4BC4:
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
	.size func_080E4BC4, .-func_080E4BC4

@ ------------------------------------------------------------
@ func_080E4C10  @ ROM 0x0E4C10  (64 bytes, 28 ins)  [Stan: func_080E5478 @ 080E5478]
@   refs: 0x080E79AC, 0x080E79C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4C10
	.type func_080E4C10, %function
func_080E4C10:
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
	bl	func_08000608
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
	.size func_080E4C10, .-func_080E4C10

@ ------------------------------------------------------------
@ func_080E4CD8  @ ROM 0x0E4CD8  (208 bytes, 95 ins)
@   refs: 0x080E79DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E4CD8
	.type func_080E4CD8, %function
func_080E4CD8:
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
	bl	func_0800718C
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
	bl	func_0800718C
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
	bl	func_080CA600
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
	.size func_080E4CD8, .-func_080E4CD8

@ ------------------------------------------------------------
@ func_080E51EC  @ ROM 0x0E51EC  (16 bytes, 8 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E51EC
	.type func_080E51EC, %function
func_080E51EC:
	push	{r0, r2, r4, r6, lr}
	lsrs	r5, r1, #0x20
	push	{r0, r2, r3, lr}
	lsrs	r5, r1, #0x20
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	movs	r0, r0
	.size func_080E51EC, .-func_080E51EC

@ ------------------------------------------------------------
@ func_080E51FC  @ ROM 0x0E51FC  (16 bytes, 8 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E51FC
	.type func_080E51FC, %function
func_080E51FC:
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
	.size func_080E51FC, .-func_080E51FC

@ ------------------------------------------------------------
@ func_080E6BA0  @ ROM 0x0E6BA0  (78 bytes, 39 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080E6BA0
	.type func_080E6BA0, %function
func_080E6BA0:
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
	.size func_080E6BA0, .-func_080E6BA0
