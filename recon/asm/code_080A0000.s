@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x080A0000 - 0x080B0000
@  file offset: 0x0A0000 - 0x0B0000
@  functions : 189
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080A0020  @ ROM 0x0A0020  (196 bytes, 95 ins)  [Stan: func_080A05E8 @ 080A05E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A0020
	.type func_080A0020, %function
func_080A0020:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x38
	adds	r7, r0, #0
	mov	sb, r1
	ldrb	r1, [r7, #3]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1f
	mov	r8, r0
	cmp	r0, #0
	bne	.L080A00D6
	movs	r0, #2
	orrs	r0, r1
	strb	r0, [r7, #3]
	add	r1, sp, #0x30
	movs	r4, #0x1d
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x9c]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r4
	strh	r0, [r1]
	movs	r6, #0x90
	ldrb	r4, [r1, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r6
	strb	r0, [r1, #1]
	movs	r5, #1
	ldrh	r4, [r1, #2]
	adds	r0, r3, #0
	ands	r0, r4
	orrs	r0, r5
	strh	r0, [r1, #2]
	ldrb	r0, [r1, #3]
	ands	r2, r0
	orrs	r2, r6
	strb	r2, [r1, #3]
	ldrh	r0, [r1, #4]
	ands	r3, r0
	orrs	r3, r5
	strh	r3, [r1, #4]
	add	r4, sp, #0x28
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, r8
	strb	r0, [r4, #6]
	mov	r0, sp
	mov	r1, sb
	adds	r2, r4, #0
	bl	func_0809E4A4
	adds	r1, r7, #4
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r7, #0
	adds	r0, #0x18
	add	r1, sp, #0x14
	bl	func_080D32E0
	adds	r1, r7, #0
	adds	r1, #0x28
	add	r0, sp, #0x24
	ldrb	r0, [r0]
	strb	r0, [r1]
	mov	r0, sp
	adds	r0, #0x25
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	mov	r0, sp
	adds	r0, #0x26
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1f
	adds	r3, r7, #0
	adds	r3, #0x2a
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r3]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
.L080A00D6:
	add	sp, #0x38
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC00
	.size func_080A0020, .-func_080A0020

@ ------------------------------------------------------------
@ func_080A00E8  @ ROM 0x0A00E8  (452 bytes, 14 ins)  [Stan: func_080A06B0 @ 080A06B0]
@   refs: 0x080A0100
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A00E8
	.type func_080A00E8, %function
func_080A00E8:
	push	{lr}
	adds	r2, r0, #0
	subs	r0, r1, #1
	cmp	r0, #0x29
	bhi	.L080A01A8
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A0100
	.word	0x080A01B4
	.word	0x080A01BA
	.word	0x080A01C0
	.word	0x080A01C6
	.word	0x080A01CC
	.word	0x080A01D2
	.word	0x080A01D8
	.word	0x080A01DE
	.word	0x080A01E4
	.word	0x080A01EA
	.word	0x080A01F0
	.word	0x080A01F6
	.word	0x080A01FC
	.word	0x080A0202
	.word	0x080A0208
	.word	0x080A020E
	.word	0x080A0214
	.word	0x080A021A
	.word	0x080A0220
	.word	0x080A0226
	.word	0x080A022C
	.word	0x080A0232
	.word	0x080A0238
	.word	0x080A023E
	.word	0x080A0244
	.word	0x080A024A
	.word	0x080A0250
	.word	0x080A0256
	.word	0x080A025C
	.word	0x080A0262
	.word	0x080A0268
	.word	0x080A026E
	.word	0x080A0274
	.word	0x080A027A
	.word	0x080A01AC
	.word	0x080A0280
	.word	0x080A0286
	.word	0x080A028C
	.word	0x080A0292
	.word	0x080A0298
	.word	0x080A029E
	.word	0x080A02A4
.L080A01A8:
	movs	r0, #0
	b	.L080A02A8
	.word	0xF0001C10
	.word	0xE079F945
	.word	0x30701C10
	.word	0x1C10E076
	.word	0xE0733084
	.word	0x30981C10
	.word	0x1C10E070
	.word	0xE06D30B0
	.word	0x30C41C10
	.word	0x1C10E06A
	.word	0xE06730D8
	.word	0x30F01C10
	.word	0x2182E064
	.word	0xE0600049
	.word	0x0049218C
	.word	0x2196E05D
	.word	0xE05A0049
	.word	0x004921A0
	.word	0x21AAE057
	.word	0xE0540049
	.word	0x004921B6
	.word	0x21C0E051
	.word	0xE04E0049
	.word	0x004921CA
	.word	0x21D4E04B
	.word	0xE0480049
	.word	0x004921DE
	.word	0x21E8E045
	.word	0xE0420049
	.word	0x004921F2
	.word	0x21FEE03F
	.word	0xE03C0049
	.word	0x00892184
	.word	0x218AE039
	.word	0xE0360089
	.word	0x0089218F
	.word	0x2194E033
	.word	0xE0300089
	.word	0x00892199
	.word	0x219FE02D
	.word	0xE02A0089
	.word	0x008921A4
	.word	0x21AAE027
	.word	0xE0240089
	.word	0x008921AF
	.word	0x21B4E021
	.word	0xE01E0089
	.word	0x008921B9
	.word	0x21BFE01B
	.word	0xE0180089
	.word	0x008921C4
	.word	0x21CAE015
	.word	0xE0120089
	.word	0x008921CF
	.word	0x21D8E00F
	.word	0xE00C0089
	.word	0x008921E1
	.word	0x21EAE009
	.word	0xE0060089
	.word	0x008921F3
	.word	0x21FCE003
	.word	0xE0000089
	.word	0x18504901
.L080A02A8:
	pop	{r1}
	bx	r1
	.word	0x00000414
	.size func_080A00E8, .-func_080A00E8

@ ------------------------------------------------------------
@ func_080A02B0  @ ROM 0x0A02B0  (184 bytes, 14 ins)  [Stan: func_080A0878 @ 080A0878]
@   refs: 0x080A02C8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A02B0
	.type func_080A02B0, %function
func_080A02B0:
	push	{lr}
	adds	r2, r0, #0
	subs	r0, r1, #3
	cmp	r0, #0x1c
	bhi	.L080A033C
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A02C8
	.word	0x080A0340
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A0346
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A034C
	.word	0x080A033C
	.word	0x080A0352
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A0358
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A033C
	.word	0x080A035E
.L080A033C:
	movs	r0, #0
	b	.L080A0364
	.word	0x30981C10
	.word	0x21AAE00E
	.word	0xE00A0049
	.word	0x004921F2
	.word	0x2184E007
	.word	0xE0040089
	.word	0x00892199
	.word	0x21B9E001
	.word	0x18500089
.L080A0364:
	pop	{r1}
	bx	r1
	.size func_080A02B0, .-func_080A02B0

@ ------------------------------------------------------------
@ func_080A0368  @ ROM 0x0A0368  (104 bytes, 16 ins)  [Stan: func_080A0930 @ 080A0930]
@   refs: 0x080A0384
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A0368
	.type func_080A0368, %function
func_080A0368:
	push	{lr}
	adds	r2, r0, #0
	adds	r0, r1, #0
	subs	r0, #0x24
	cmp	r0, #6
	bhi	.L080A03A0
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A0384
	.word	0x080A03A4
	.word	0x080A03AA
	.word	0x080A03B0
	.word	0x080A03B6
	.word	0x080A03BC
	.word	0x080A03C2
	.word	0x080A03C8
.L080A03A0:
	movs	r0, #0
	b	.L080A03CC
	.word	0x008921CF
	.word	0x21D8E00F
	.word	0xE00C0089
	.word	0x008921E1
	.word	0x21EAE009
	.word	0xE0060089
	.word	0x008921F3
	.word	0x21FCE003
	.word	0xE0000089
	.word	0x18504901
.L080A03CC:
	pop	{r1}
	bx	r1
	.word	0x00000414
	.size func_080A0368, .-func_080A0368

@ ------------------------------------------------------------
@ func_080A03D4  @ ROM 0x0A03D4  (100 bytes, 14 ins)  [Stan: func_080A099C @ 080A099C]
@   refs: 0x080A03EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A03D4
	.type func_080A03D4, %function
func_080A03D4:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #6
	bhi	.L080A0408
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A03EC
	.word	0x080A040C
	.word	0x080A0412
	.word	0x080A0418
	.word	0x080A041E
	.word	0x080A0424
	.word	0x080A042A
	.word	0x080A0430
.L080A0408:
	movs	r0, #0
	b	.L080A0434
	.word	0x008921CF
	.word	0x21D8E00F
	.word	0xE00C0089
	.word	0x008921E1
	.word	0x21EAE009
	.word	0xE0060089
	.word	0x008921F3
	.word	0x21FCE003
	.word	0xE0000089
	.word	0x18504901
.L080A0434:
	pop	{r1}
	bx	r1
	.word	0x00000414
	.size func_080A03D4, .-func_080A03D4

@ ------------------------------------------------------------
@ func_080A043C  @ ROM 0x0A043C  (22 bytes, 11 ins)  [Stan: func_080A0A04 @ 080A0A04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A043C
	.type func_080A043C, %function
func_080A043C:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #3]
	lsls	r0, r0, #0x1e
	movs	r2, #0
	cmp	r0, #0
	bge	.L080A044C
	adds	r2, r1, #4
.L080A044C:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_080A043C, .-func_080A043C

@ ------------------------------------------------------------
@ func_080A0454  @ ROM 0x0A0454  (54 bytes, 27 ins)  [Stan: func_080A0A1C @ 080A0A1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A0454
	.type func_080A0454, %function
func_080A0454:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	ldrb	r3, [r4]
	lsls	r2, r3, #0x1a
	lsrs	r2, r2, #0x1a
	adds	r2, r2, r1
	str	r2, [sp]
	movs	r0, #0x3f
	str	r0, [sp, #4]
	add	r0, sp, #4
	mov	r1, sp
	cmp	r2, #0x3f
	bls	.L080A0472
	adds	r1, r0, #0
.L080A0472:
	ldr	r1, [r1]
	movs	r0, #0x3f
	ands	r1, r0
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r4]
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080A0454, .-func_080A0454

@ ------------------------------------------------------------
@ func_080A048C  @ ROM 0x0A048C  (54 bytes, 27 ins)  [Stan: func_080A0A54 @ 080A0A54]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A048C
	.type func_080A048C, %function
func_080A048C:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	ldrh	r3, [r4]
	lsls	r2, r3, #0x13
	lsrs	r2, r2, #0x19
	adds	r2, r2, r1
	str	r2, [sp]
	movs	r0, #0x7f
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r0, sp
	cmp	r2, #0x7f
	bls	.L080A04AA
	adds	r0, r1, #0
.L080A04AA:
	ldr	r0, [r0]
	movs	r1, #0x7f
	ands	r0, r1
	lsls	r0, r0, #6
	ldr	r1, [pc, #0x10]
	ands	r1, r3
	orrs	r1, r0
	strh	r1, [r4]
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFFE03F
	.size func_080A048C, .-func_080A048C

@ ------------------------------------------------------------
@ func_080A04C8  @ ROM 0x0A04C8  (68 bytes, 34 ins)  [Stan: func_080A0A90 @ 080A0A90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A04C8
	.type func_080A04C8, %function
func_080A04C8:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r3, r0, #0
	ldrb	r0, [r3, #2]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	blt	.L080A0504
	ldr	r4, [r3]
	lsls	r0, r4, #0xb
	lsrs	r0, r0, #0x18
	adds	r0, #1
	str	r0, [sp]
	movs	r5, #0xff
	str	r5, [sp, #4]
	add	r2, sp, #4
	mov	r1, sp
	cmp	r0, #0xff
	bls	.L080A04EE
	adds	r1, r2, #0
.L080A04EE:
	ldr	r1, [r1]
	ands	r1, r5
	lsls	r1, r1, #0xd
	ldr	r0, [pc, #0x14]
	ands	r0, r4
	orrs	r0, r1
	str	r0, [r3]
	ldrb	r0, [r3, #2]
	movs	r1, #0x20
	orrs	r0, r1
	strb	r0, [r3, #2]
.L080A0504:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFE01FFF
	.size func_080A04C8, .-func_080A04C8

@ ------------------------------------------------------------
@ func_080A0510  @ ROM 0x0A0510  (28 bytes, 14 ins)  [Stan: func_080A0AD8 @ 080A0AD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A0510
	.type func_080A0510, %function
func_080A0510:
	push	{lr}
	cmp	r1, #1
	beq	.L080A0522
	cmp	r1, #1
	blo	.L080A051E
	cmp	r1, #2
	beq	.L080A0526
.L080A051E:
	adds	r0, #0x30
	b	.L080A0528
.L080A0522:
	adds	r0, #0x38
	b	.L080A0528
.L080A0526:
	adds	r0, #0x40
.L080A0528:
	pop	{r1}
	bx	r1
	.size func_080A0510, .-func_080A0510

@ ------------------------------------------------------------
@ func_080A052C  @ ROM 0x0A052C  (28 bytes, 14 ins)  [Stan: func_080A0AF4 @ 080A0AF4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A052C
	.type func_080A052C, %function
func_080A052C:
	push	{lr}
	cmp	r1, #1
	beq	.L080A053E
	cmp	r1, #1
	blo	.L080A053A
	cmp	r1, #2
	beq	.L080A0542
.L080A053A:
	adds	r0, #0x48
	b	.L080A0544
.L080A053E:
	adds	r0, #0x50
	b	.L080A0544
.L080A0542:
	adds	r0, #0x58
.L080A0544:
	pop	{r1}
	bx	r1
	.word	0x47703060
	.word	0x47703068
	.size func_080A052C, .-func_080A052C

@ ------------------------------------------------------------
@ func_080A0550  @ ROM 0x0A0550  (2386 bytes, 956 ins)  [Stan: func_080A0B18 @ 080A0B18]
@   refs: 0x080A0CF4, 0x08103BFD, 0x08103C02, 0x08103C07, 0x08103C0C, 0x08103C11, 0x08103C16
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A0550
	.type func_080A0550, %function
func_080A0550:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	adds	r7, r0, #0
	adds	r5, r1, #0
	mov	sl, r2
	str	r3, [sp, #0x24]
	ldrb	r1, [r7, #2]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7, #2]
	adds	r0, r7, #0
	bl	func_0809FEC8
	mov	sb, r0
	rsbs	r0, r0, #0
	mov	r1, sb
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	mov	r8, r0
	adds	r4, r7, #0
	adds	r4, #0x70
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	adds	r4, #0x14
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	adds	r4, #0x14
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L080A05C0
	ldrb	r0, [r5, #9]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A05D4
.L080A05C0:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r2, r0, #0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0809DFAC
.L080A05D4:
	adds	r4, r7, #0
	adds	r4, #0xb0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	adds	r4, #0x14
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	adds	r0, r7, #0
	adds	r0, #0xd8
	bl	func_0809E884
	adds	r4, #0x2c
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r3, #0x8c
	lsls	r3, r3, #1
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r0, #0x96
	lsls	r0, r0, #1
	adds	r4, r7, r0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r4, r7, r1
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r2, #0xaa
	lsls	r2, r2, #1
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r2, r0, #0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0809DFAC
	movs	r3, #0xb6
	lsls	r3, r3, #1
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r0, #0xc0
	lsls	r0, r0, #1
	adds	r4, r7, r0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r1, #0xca
	lsls	r1, r1, #1
	adds	r4, r7, r1
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r2, #0xd4
	lsls	r2, r2, #1
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r3, #0xde
	lsls	r3, r3, #1
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r4, r7, r0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r4, r7, r1
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r2, r0, #0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0809DFAC
	movs	r2, #0xfe
	lsls	r2, r2, #1
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r3, #0x84
	lsls	r3, r3, #2
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r2, r0, #0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0809DFAC
	movs	r0, #0x8a
	lsls	r0, r0, #2
	adds	r4, r7, r0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r1, #0x8f
	lsls	r1, r1, #2
	adds	r4, r7, r1
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r2, #0x94
	lsls	r2, r2, #2
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r3, #0x99
	lsls	r3, r3, #2
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r2, r0, #0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0809DFAC
	ldrb	r0, [r5, #9]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A0816
	movs	r0, #0x9f
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0809DD74
	adds	r5, r0, #0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	adds	r0, r4, #0
	bl	func_0809DD74
	cmp	r0, r5
	bls	.L080A0816
	adds	r0, r4, #0
	bl	func_0809DD74
	adds	r1, r0, #0
	subs	r1, r1, r5
	adds	r0, r4, #0
	bl	func_0809DDA8
.L080A0816:
	movs	r1, #0xa4
	lsls	r1, r1, #2
	adds	r0, r7, r1
	bl	func_0809E624
	movs	r2, #0xaa
	lsls	r2, r2, #2
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r3, #0xaf
	lsls	r3, r3, #2
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r0, #0xb4
	lsls	r0, r0, #2
	adds	r4, r7, r0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r4, r7, r1
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r2, r0, #0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0809DFAC
	movs	r2, #0xbf
	lsls	r2, r2, #2
	adds	r4, r7, r2
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	mov	r0, sl
	adds	r0, #0x3a
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L080A08C0
	movs	r3, #0xc4
	lsls	r3, r3, #2
	adds	r4, r7, r3
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
.L080A08C0:
	mov	r0, sl
	adds	r0, #0x3b
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L080A08E6
	movs	r0, #0xca
	lsls	r0, r0, #2
	adds	r4, r7, r0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
.L080A08E6:
	ldrb	r0, [r7, #3]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080A08F4
	adds	r0, r7, #4
	bl	func_0809E530
.L080A08F4:
	movs	r1, #0xcf
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #0
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	movs	r6, #0
	str	r6, [sp, #8]
	add	r1, sp, #8
	adds	r0, r4, #0
	bl	func_0809E200
	movs	r2, #0x87
	lsls	r2, r2, #3
	adds	r5, r7, r2
	adds	r0, r5, #0
	movs	r1, #0
	bl	func_0809E3CC
	movs	r3, #0xd8
	lsls	r3, r3, #2
	adds	r4, r7, r3
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #1
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	str	r6, [sp, #0xc]
	add	r1, sp, #0xc
	adds	r0, r4, #0
	bl	func_0809E200
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_0809E3CC
	movs	r0, #0xe1
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #2
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	str	r6, [sp, #0x10]
	add	r1, sp, #0x10
	adds	r0, r4, #0
	bl	func_0809E200
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0809E3CC
	movs	r1, #0xea
	lsls	r1, r1, #2
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #3
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	str	r6, [sp, #0x14]
	add	r1, sp, #0x14
	adds	r0, r4, #0
	bl	func_0809E200
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_0809E3CC
	movs	r2, #0xf3
	lsls	r2, r2, #2
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #4
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	str	r6, [sp, #0x18]
	add	r1, sp, #0x18
	adds	r0, r4, #0
	bl	func_0809E200
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_0809E3CC
	movs	r3, #0xfc
	lsls	r3, r3, #2
	adds	r4, r7, r3
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #5
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	str	r6, [sp, #0x1c]
	add	r1, sp, #0x1c
	adds	r0, r4, #0
	bl	func_0809E200
	adds	r0, r5, #0
	movs	r1, #5
	bl	func_0809E3CC
	ldr	r0, [pc, #0x120]
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0809E1D8
	mov	r0, sp
	movs	r1, #6
	bl	func_0809E23C
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809DDA0
	str	r6, [sp, #0x20]
	add	r1, sp, #0x20
	adds	r0, r4, #0
	bl	func_0809E200
	adds	r0, r5, #0
	movs	r1, #6
	bl	func_0809E3CC
	mov	r2, sl
	ldrb	r1, [r2, #0x1b]
	lsrs	r1, r1, #7
	ldrb	r2, [r2, #0x1c]
	movs	r0, #1
	ands	r0, r2
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #2
	beq	.L080A0A82
	lsls	r0, r2, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L080A0A82
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L080A0A82
	lsls	r0, r2, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L080A0A82
	mov	r3, sl
	ldrh	r0, [r3, #0x1c]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L080A0A82
	mov	r0, sl
	adds	r0, #0x4b
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L080A0A92
.L080A0A82:
	movs	r0, #0x8e
	lsls	r0, r0, #3
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x3c
	beq	.L080A0A92
	adds	r0, #1
	str	r0, [r1]
.L080A0A92:
	adds	r4, r7, #0
	adds	r4, #0x98
	adds	r0, r4, #0
	bl	func_0809DEF4
	mov	sl, r4
	adds	r1, r7, #0
	adds	r1, #0x30
	str	r1, [sp, #0x28]
	adds	r2, r7, #0
	adds	r2, #0x38
	str	r2, [sp, #0x2c]
	adds	r3, r7, #0
	adds	r3, #0x40
	str	r3, [sp, #0x30]
	adds	r1, #0x18
	str	r1, [sp, #0x34]
	adds	r2, #0x18
	str	r2, [sp, #0x38]
	adds	r3, #0x18
	str	r3, [sp, #0x3c]
	adds	r1, #0x18
	str	r1, [sp, #0x40]
	adds	r2, #0x18
	str	r2, [sp, #0x44]
	cmp	r0, #4
	bhi	.L080A0B62
	mov	r3, r8
	cmp	r3, #0
	beq	.L080A0AD4
	mov	r0, sb
	cmp	r0, #3
	bne	.L080A0B62
.L080A0AD4:
	ldr	r1, [sp, #0x68]
	movs	r2, #0xff
	lsls	r2, r2, #2
	adds	r0, r1, r2
	bl	func_0800C610
	adds	r3, r7, #0
	adds	r3, #0x30
	str	r3, [sp, #0x28]
	adds	r1, r7, #0
	adds	r1, #0x38
	str	r1, [sp, #0x2c]
	adds	r2, r7, #0
	adds	r2, #0x40
	str	r2, [sp, #0x30]
	adds	r3, #0x18
	str	r3, [sp, #0x34]
	adds	r1, #0x18
	str	r1, [sp, #0x38]
	adds	r2, #0x18
	str	r2, [sp, #0x3c]
	adds	r3, #0x18
	str	r3, [sp, #0x40]
	adds	r1, #0x18
	str	r1, [sp, #0x44]
	cmp	r0, #8
	bne	.L080A0B62
	movs	r6, #0
	movs	r5, #0
.L080A0B0E:
	ldr	r2, [sp, #0x68]
	movs	r3, #0xff
	lsls	r3, r3, #2
	adds	r0, r2, r3
	adds	r1, r5, #0
	bl	func_0800C5AC
	cmp	r0, #0
	beq	.L080A0B26
	bl	func_0809AC60
	adds	r6, r6, r0
.L080A0B26:
	adds	r5, #1
	cmp	r5, #7
	bls	.L080A0B0E
	lsrs	r6, r6, #3
	mov	r5, sl
	ldr	r4, [pc, #4]
	b	.L080A0B4A
	.word	0x00000414
	.word	0x08103BFD
.L080A0B3C:
	adds	r0, r5, #0
	ldr	r1, [pc, #0x4c]
	bl	func_0809DEFC
	adds	r0, r5, #0
	bl	func_0809DF88
.L080A0B4A:
	adds	r0, r5, #0
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0B62
	mov	r0, sl
	bl	func_0809DEF4
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r6, r0
	bhs	.L080A0B3C
.L080A0B62:
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r7, r1
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0BBA
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0B7C
	mov	r3, sb
	cmp	r3, #0xc
	bne	.L080A0BBA
.L080A0B7C:
	ldr	r0, [r7]
	lsls	r0, r0, #0xb
	lsrs	r6, r0, #0x18
	movs	r0, #0xaa
	lsls	r0, r0, #1
	adds	r5, r7, r0
	ldr	r4, [pc, #4]
	b	.L080A0BA2
	.word	0x000009C4
	.word	0x08103C02
.L080A0B94:
	adds	r0, r5, #0
	ldr	r1, [pc, #0x4c]
	bl	func_0809DEFC
	adds	r0, r5, #0
	bl	func_0809DF88
.L080A0BA2:
	adds	r0, r5, #0
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0BBA
	adds	r0, r5, #0
	bl	func_0809DEF4
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r6, r0
	bhs	.L080A0B94
.L080A0BBA:
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r7, r1
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0C12
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0BD4
	mov	r3, sb
	cmp	r3, #0x13
	bne	.L080A0C12
.L080A0BD4:
	ldrh	r0, [r7]
	lsls	r0, r0, #0x13
	lsrs	r6, r0, #0x19
	movs	r0, #0xf2
	lsls	r0, r0, #1
	adds	r5, r7, r0
	ldr	r4, [pc, #4]
	b	.L080A0BFA
	.word	0x000009C4
	.word	0x08103C07
.L080A0BEC:
	adds	r0, r5, #0
	ldr	r1, [pc, #0x50]
	bl	func_0809DEFC
	adds	r0, r5, #0
	bl	func_0809DF88
.L080A0BFA:
	adds	r0, r5, #0
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0C12
	adds	r0, r5, #0
	bl	func_0809DEF4
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r6, r0
	bhs	.L080A0BEC
.L080A0C12:
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r7, r1
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0C6E
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0C2C
	mov	r3, sb
	cmp	r3, #0x15
	bne	.L080A0C6E
.L080A0C2C:
	ldr	r0, [sp, #0x24]
	bl	func_0800E950
	adds	r6, r0, #0
	movs	r0, #0x84
	lsls	r0, r0, #2
	adds	r5, r7, r0
	ldr	r4, [pc, #8]
	b	.L080A0C56
	.word	0x09C40000
	.word	0x3C0C0000
	.byte	0x10
	.byte	0x08
.L080A0C48:
	adds	r0, r5, #0
	ldr	r1, [pc, #0x4c]
	bl	func_0809DEFC
	adds	r0, r5, #0
	bl	func_0809DF88
.L080A0C56:
	adds	r0, r5, #0
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0C6E
	adds	r0, r5, #0
	bl	func_0809DEF4
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r6, r0
	bhs	.L080A0C48
.L080A0C6E:
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r7, r1
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0CC6
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0C88
	mov	r3, sb
	cmp	r3, #0x19
	bne	.L080A0CC6
.L080A0C88:
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1a
	lsrs	r6, r0, #0x1a
	movs	r0, #0x99
	lsls	r0, r0, #2
	adds	r5, r7, r0
	ldr	r4, [pc, #4]
	b	.L080A0CAE
	.word	0x000009C4
	.word	0x08103C11
.L080A0CA0:
	adds	r0, r5, #0
	ldr	r1, [pc, #0x48]
	bl	func_0809DEFC
	adds	r0, r5, #0
	bl	func_0809DF88
.L080A0CAE:
	adds	r0, r5, #0
	bl	func_0809DEF4
	cmp	r0, #4
	bhi	.L080A0CC6
	adds	r0, r5, #0
	bl	func_0809DEF4
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r6, r0
	bhs	.L080A0CA0
.L080A0CC6:
	ldrh	r0, [r7, #2]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x1d
	cmp	r0, #4
	bls	.L080A0CD2
	b	.L080A0E16
.L080A0CD2:
	movs	r6, #0
	movs	r4, #0
	movs	r5, #0
.L080A0CD8:
	adds	r0, r5, #0
	subs	r0, #0x17
	cmp	r0, #0xc
	bhi	.L080A0D28
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	lsrs	r4, r0, #7
	movs	r0, r0
	.word	0x080A0CF4
	.word	0x080A0D3C
	.word	0x080A0D28
	.word	0x080A0D28
	.word	0x080A0D3C
	.word	0x080A0D28
	.word	0x080A0D28
	.word	0x080A0D28
	.word	0x080A0D3C
	.word	0x080A0D28
	.word	0x080A0D28
	.word	0x080A0D3C
	.word	0x080A0D3C
	.word	0x080A0D3C
.L080A0D28:
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	func_080A00E8
	cmp	r0, #0
	beq	.L080A0D3C
	bl	func_0809DD74
	adds	r6, r6, r0
	adds	r4, #1
.L080A0D3C:
	adds	r5, #1
	cmp	r5, #0x2a
	bls	.L080A0CD8
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D0692
	adds	r5, r0, #0
	ldrh	r0, [r7, #2]
	lsls	r0, r0, #0x17
	lsrs	r1, r0, #0x1d
	cmp	r1, #4
	bhi	.L080A0E16
	ldr	r0, [pc, #4]
	adds	r0, r1, r0
	b	.L080A0E10
	.word	0x08103C16
.L080A0D60:
	mov	r1, r8
	cmp	r1, #0
	beq	.L080A0D6C
	mov	r2, sb
	cmp	r2, #3
	bne	.L080A0D74
.L080A0D6C:
	mov	r0, sl
	ldr	r1, [pc, #0x134]
	bl	func_0809DEFC
.L080A0D74:
	mov	r3, r8
	cmp	r3, #0
	beq	.L080A0D80
	mov	r0, sb
	cmp	r0, #0xc
	bne	.L080A0D8C
.L080A0D80:
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [pc, #0x11c]
	bl	func_0809DEFC
.L080A0D8C:
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0D98
	mov	r3, sb
	cmp	r3, #0x13
	bne	.L080A0DA4
.L080A0D98:
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [pc, #0x104]
	bl	func_0809DEFC
.L080A0DA4:
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0DB0
	mov	r3, sb
	cmp	r3, #0x15
	bne	.L080A0DBC
.L080A0DB0:
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [pc, #0xec]
	bl	func_0809DEFC
.L080A0DBC:
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0DC8
	mov	r3, sb
	cmp	r3, #0x19
	bne	.L080A0DD4
.L080A0DC8:
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [pc, #0xd4]
	bl	func_0809DEFC
.L080A0DD4:
	mov	r2, r8
	cmp	r2, #0
	beq	.L080A0DE0
	mov	r3, sb
	cmp	r3, #0x1f
	bne	.L080A0DEC
.L080A0DE0:
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [pc, #0xbc]
	bl	func_0809DEFC
.L080A0DEC:
	ldrh	r2, [r7, #2]
	lsls	r0, r2, #0x17
	lsrs	r0, r0, #0x1d
	adds	r0, #1
	movs	r1, #7
	ands	r0, r1
	lsls	r0, r0, #6
	ldr	r3, [pc, #0xac]
	adds	r1, r3, #0
	ands	r2, r1
	orrs	r2, r0
	strh	r2, [r7, #2]
	lsls	r2, r2, #0x17
	lsrs	r2, r2, #0x1d
	cmp	r2, #4
	bhi	.L080A0E16
	ldr	r0, [pc, #0x9c]
	adds	r0, r2, r0
.L080A0E10:
	ldrb	r0, [r0]
	cmp	r5, r0
	bhs	.L080A0D60
.L080A0E16:
	mov	r0, sp
	movs	r1, #0
	bl	func_080A11D8
	ldr	r1, [sp, #0x28]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	movs	r1, #1
	bl	func_080A11D8
	ldr	r1, [sp, #0x2c]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	movs	r1, #2
	bl	func_080A11D8
	ldr	r1, [sp, #0x30]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	movs	r1, #0
	bl	func_080A12C8
	ldr	r1, [sp, #0x34]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	movs	r1, #1
	bl	func_080A12C8
	ldr	r1, [sp, #0x38]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	movs	r1, #2
	bl	func_080A12C8
	ldr	r1, [sp, #0x3c]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	bl	func_080A13C4
	ldr	r1, [sp, #0x40]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r0, sp
	bl	func_080A1424
	ldr	r1, [sp, #0x44]
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000009C4
	.word	0xFFFFFE3F
	.word	0x08103C16
	.word	0x62C16809
	.word	0x00004770
	.word	0x4770302C
	.size func_080A0550, .-func_080A0550

@ ------------------------------------------------------------
@ func_080A0EBC  @ ROM 0x0A0EBC  (794 bytes, 17 ins)  [Stan: func_080A1484 @ 080A1484]
@   refs: 0x080A0EDC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A0EBC
	.type func_080A0EBC, %function
func_080A0EBC:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r2, #0
	ldrh	r0, [r1]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r0, #0x2a
	bls	.L080A0ECE
	b	.L080A11D0
.L080A0ECE:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A0EDC
	.word	0x080A0F88
	.word	0x080A0F88
	.word	0x080A11D0
	.word	0x080A0F88
	.word	0x080A0F88
	.word	0x080A0F88
	.word	0x080A0F88
	.word	0x080A0F88
	.word	0x080A0F88
	.word	0x080A11D0
	.word	0x080A106E
	.word	0x080A106E
	.word	0x080A1086
	.word	0x080A108C
	.word	0x080A1092
	.word	0x080A10B0
	.word	0x080A10B0
	.word	0x080A11D0
	.word	0x080A11D0
	.word	0x080A10CE
	.word	0x080A10CE
	.word	0x080A10E0
	.word	0x080A10E0
	.word	0x080A10E0
	.word	0x080A10F2
	.word	0x080A10F2
	.word	0x080A10F2
	.word	0x080A10F2
	.word	0x080A1124
	.word	0x080A11D0
	.word	0x080A1174
	.word	0x080A1186
	.word	0x080A1186
	.word	0x080A1186
	.word	0x080A1186
	.word	0x080A11D0
	.word	0x080A1198
	.word	0x080A11D0
	.word	0x080A119E
	.word	0x080A11D0
	.word	0x080A11AE
	.word	0x080A11BC
	.word	0x080A11BC
	.word	0x21012501
	.word	0xD00B2D21
	.word	0xD8022D21
	.word	0xD00F2D20
	.word	0x2D22E00F
	.word	0x1C30D10D
	.word	0x7800303B
	.word	0xE00306C0
	.word	0x303A1C30
	.word	0x06407800
	.word	0x28020F80
	.word	0xE00BD001
	.word	0x29002100
	.word	0x1C20D008
	.word	0xF7FF1C29
	.word	0x2800F891
	.word	0x2101D002
	.word	0xFEFAF7FC
	.word	0x281C1EE8
	.word	0x0080D847
	.word	0x18404901
	.word	0x46876800
	.word	0x080A0FE4
	.word	0x080A1058
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1058
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1058
	.word	0x080A1066
	.word	0x080A1058
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1058
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1066
	.word	0x080A1058
	.word	0x1C291C20
	.word	0xF928F7FF
	.word	0xF7FC21C8
	.word	0x3501FF5D
	.word	0xD98E2D2A
	.word	0x1C20E0B0
	.word	0x21053070
	.word	0xFEA6F7FC
	.word	0x30841C20
	.word	0xF7FC2105
	.word	0x3498FEA1
	.word	0x218AE044
	.word	0xE0920089
	.word	0x008921AA
	.word	0x21CAE08F
	.word	0x18600049
	.word	0xF7FC2105
	.word	0x21D4FE93
	.word	0x18600049
	.word	0xF7FC2105
	.word	0x2084FE8D
	.word	0xE02E0080
	.word	0x004921DE
	.word	0x21051860
	.word	0xFE84F7FC
	.word	0x004921E8
	.word	0x21051860
	.word	0xFE7EF7FC
	.word	0x004020F2
	.word	0x21FEE01F
	.word	0x18600049
	.word	0xF7FC2105
	.word	0x2084FE75
	.word	0xE0160080
	.word	0x00892194
	.word	0x21051860
	.word	0xFE6CF7FC
	.word	0x00802099
	.word	0x2196E00D
	.word	0x18600049
	.word	0xF7FC2105
	.word	0x21A0FE63
	.word	0x18600049
	.word	0xF7FC2105
	.word	0x20AAFE5D
	.word	0x18240040
	.word	0x21051C20
	.word	0xFE56F7FC
	.word	0x004921FA
	.word	0xF7FC1C20
	.word	0xE055FEFF
	.word	0x008921CF
	.word	0x21051860
	.word	0xFE4AF7FC
	.word	0x008921D8
	.word	0x21051860
	.word	0xFE44F7FC
	.word	0x008921E1
	.word	0x21051860
	.word	0xFE3EF7FC
	.word	0x008921EA
	.word	0x21051860
	.word	0xFE38F7FC
	.word	0x008921F3
	.word	0x21051860
	.word	0xFE32F7FC
	.word	0x008921FC
	.word	0x21051860
	.word	0xFE2CF7FC
	.word	0xE0204900
	.word	0x00000414
	.word	0x004921B6
	.word	0x21051860
	.word	0xFE22F7FC
	.word	0x004921C0
	.word	0x2182E015
	.word	0x18600049
	.word	0xF7FC2105
	.word	0x218CFE19
	.word	0xE00C0049
	.word	0x0089219F
	.word	0x1C20E009
	.word	0x210530D8
	.word	0xFE0EF7FC
	.word	0x30F01C20
	.word	0x21A4E002
	.word	0x18600089
	.word	0xF7FC2105
	.word	0xE009FE05
	.word	0x30B01C20
	.word	0xF7FC2105
	.word	0x1C20FDFF
	.word	0x210530C4
	.word	0xFDFAF7FC
.L080A11D0:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080A0EBC, .-func_080A0EBC

@ ------------------------------------------------------------
@ func_080A11D8  @ ROM 0x0A11D8  (234 bytes, 111 ins)  [Stan: func_080A17A0 @ 080A17A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A11D8
	.type func_080A11D8, %function
func_080A11D8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	cmp	r1, #1
	beq	.L080A1228
	cmp	r1, #1
	blo	.L080A11EA
	cmp	r1, #2
	beq	.L080A126C
.L080A11EA:
	mov	r4, sp
	movs	r2, #7
	ldrh	r1, [r4]
	ldr	r3, [pc, #0x30]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r4]
	ldrb	r1, [r4, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r1
	movs	r1, #0x20
	orrs	r0, r1
	strb	r0, [r4, #1]
	movs	r5, #6
	ldrh	r1, [r4, #2]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r5
	strh	r0, [r4, #2]
	ldrb	r0, [r4, #3]
	ands	r2, r0
	movs	r0, #0x60
	orrs	r2, r0
	strb	r2, [r4, #3]
	movs	r1, #5
	b	.L080A12A2
	.word	0xFC000000
	.byte	0xFF
	.byte	0xFF
.L080A1228:
	mov	r3, sp
	movs	r4, #7
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x38]
	adds	r0, r2, #0
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r3]
	movs	r5, #0xe0
	ldrb	r4, [r3, #1]
	movs	r1, #3
	adds	r0, r1, #0
	ands	r0, r4
	orrs	r0, r5
	strb	r0, [r3, #1]
	movs	r5, #5
	ldrh	r4, [r3, #2]
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r5
	strh	r0, [r3, #2]
	movs	r4, #0xa0
	ldrb	r0, [r3, #3]
	ands	r1, r0
	orrs	r1, r4
	strb	r1, [r3, #3]
	movs	r1, #4
	ldrh	r0, [r3, #4]
	ands	r2, r0
	orrs	r2, r1
	strh	r2, [r3, #4]
	b	.L080A12AA
	.word	0xFFFFFC00
.L080A126C:
	mov	r4, sp
	movs	r2, #7
	ldrh	r1, [r4]
	ldr	r3, [pc, #0x50]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r4]
	ldrb	r1, [r4, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r1
	movs	r1, #0x20
	orrs	r0, r1
	strb	r0, [r4, #1]
	movs	r5, #6
	ldrh	r1, [r4, #2]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r5
	strh	r0, [r4, #2]
	movs	r1, #0xe0
	ldrb	r0, [r4, #3]
	ands	r2, r0
	orrs	r2, r1
	strb	r2, [r4, #3]
	movs	r1, #3
.L080A12A2:
	ldrh	r0, [r4, #4]
	ands	r3, r0
	orrs	r3, r1
	strh	r3, [r4, #4]
.L080A12AA:
	movs	r4, #0
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r4, [r6, #6]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_080A11D8, .-func_080A11D8

@ ------------------------------------------------------------
@ func_080A12C8  @ ROM 0x0A12C8  (248 bytes, 118 ins)  [Stan: func_080A1890 @ 080A1890]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A12C8
	.type func_080A12C8, %function
func_080A12C8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	cmp	r1, #1
	beq	.L080A1328
	cmp	r1, #1
	blo	.L080A12DA
	cmp	r1, #2
	beq	.L080A136C
.L080A12DA:
	mov	r3, sp
	movs	r4, #7
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x40]
	adds	r0, r2, #0
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r3]
	movs	r6, #0
	ldrb	r4, [r3, #1]
	movs	r1, #3
	adds	r0, r1, #0
	ands	r0, r4
	strb	r0, [r3, #1]
	movs	r5, #0xf
	ldrh	r4, [r3, #2]
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r5
	strh	r0, [r3, #2]
	ldrb	r0, [r3, #3]
	ands	r1, r0
	movs	r0, #0x60
	orrs	r1, r0
	strb	r1, [r3, #3]
	movs	r1, #6
	ldrh	r0, [r3, #4]
	ands	r2, r0
	orrs	r2, r1
	strh	r2, [r3, #4]
	adds	r0, r7, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r6, [r7, #6]
	b	.L080A13B6
	.word	0xFFFFFC00
.L080A1328:
	mov	r4, sp
	movs	r2, #7
	ldrh	r1, [r4]
	ldr	r3, [pc, #0x38]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r4]
	ldrb	r1, [r4, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r1
	movs	r1, #0x20
	orrs	r0, r1
	strb	r0, [r4, #1]
	movs	r5, #0x11
	ldrh	r1, [r4, #2]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r5
	strh	r0, [r4, #2]
	movs	r1, #0x80
	ldrb	r0, [r4, #3]
	ands	r2, r0
	orrs	r2, r1
	strb	r2, [r4, #3]
	movs	r1, #6
	ldrh	r0, [r4, #4]
	ands	r3, r0
	orrs	r3, r1
	strh	r3, [r4, #4]
	b	.L080A13A8
	.word	0xFFFFFC00
.L080A136C:
	mov	r3, sp
	movs	r4, #7
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x4c]
	adds	r0, r2, #0
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r3]
	ldrb	r4, [r3, #1]
	movs	r1, #3
	adds	r0, r1, #0
	ands	r0, r4
	movs	r6, #0x60
	orrs	r0, r6
	strb	r0, [r3, #1]
	movs	r5, #0x12
	ldrh	r4, [r3, #2]
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r5
	strh	r0, [r3, #2]
	ldrb	r0, [r3, #3]
	ands	r1, r0
	orrs	r1, r6
	strb	r1, [r3, #3]
	movs	r1, #5
	ldrh	r0, [r3, #4]
	ands	r2, r0
	orrs	r2, r1
	strh	r2, [r3, #4]
.L080A13A8:
	movs	r4, #0
	adds	r0, r7, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r4, [r7, #6]
.L080A13B6:
	adds	r0, r7, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_080A12C8, .-func_080A12C8

@ ------------------------------------------------------------
@ func_080A13C4  @ ROM 0x0A13C4  (92 bytes, 45 ins)  [Stan: func_080A198C @ 080A198C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A13C4
	.type func_080A13C4, %function
func_080A13C4:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r3, sp
	movs	r4, #0x29
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x4c]
	adds	r0, r2, #0
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r3]
	movs	r5, #0xe0
	ldrb	r4, [r3, #1]
	movs	r1, #3
	adds	r0, r1, #0
	ands	r0, r4
	orrs	r0, r5
	strb	r0, [r3, #1]
	movs	r5, #2
	ldrh	r4, [r3, #2]
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r5
	strh	r0, [r3, #2]
	ldrb	r0, [r3, #3]
	ands	r1, r0
	movs	r0, #0x20
	orrs	r1, r0
	strb	r1, [r3, #3]
	movs	r1, #1
	ldrh	r0, [r3, #4]
	ands	r2, r0
	orrs	r2, r1
	strh	r2, [r3, #4]
	movs	r4, #0
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r4, [r6, #6]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_080A13C4, .-func_080A13C4

@ ------------------------------------------------------------
@ func_080A1424  @ ROM 0x0A1424  (88 bytes, 43 ins)  [Stan: func_080A19EC @ 080A19EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A1424
	.type func_080A1424, %function
func_080A1424:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r2, sp
	movs	r4, #0x17
	ldrh	r3, [r2]
	ldr	r1, [pc, #0x48]
	adds	r0, r1, #0
	ands	r0, r3
	orrs	r0, r4
	strh	r0, [r2]
	movs	r5, #0xc0
	ldrb	r3, [r2, #1]
	movs	r4, #3
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r5
	strb	r0, [r2, #1]
	movs	r5, #3
	ldrh	r3, [r2, #2]
	adds	r0, r1, #0
	ands	r0, r3
	orrs	r0, r5
	strh	r0, [r2, #2]
	movs	r5, #0
	ldrb	r0, [r2, #3]
	ands	r4, r0
	strb	r4, [r2, #3]
	movs	r3, #4
	ldrh	r0, [r2, #4]
	ands	r1, r0
	orrs	r1, r3
	strh	r1, [r2, #4]
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r5, [r6, #6]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x00004770
	.size func_080A1424, .-func_080A1424

@ ------------------------------------------------------------
@ func_080A1484  @ ROM 0x0A1484  (228 bytes, 114 ins)  [Stan: func_080A1A4C @ 080A1A4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A1484
	.type func_080A1484, %function
func_080A1484:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	movs	r2, #0
	movs	r3, #0xff
.L080A1494:
	adds	r1, r7, r2
	ldrb	r0, [r1]
	orrs	r0, r3
	strb	r0, [r1]
	adds	r2, #1
	cmp	r2, #6
	ble	.L080A1494
	ldrb	r1, [r7, #7]
	movs	r3, #8
	rsbs	r3, r3, #0
	adds	r0, r3, #0
	ands	r0, r1
	movs	r1, #6
	mov	ip, r1
	mov	r4, ip
	orrs	r0, r4
	movs	r1, #0x39
	rsbs	r1, r1, #0
	mov	sl, r1
	ands	r0, r1
	movs	r4, #0x30
	mov	sb, r4
	mov	r1, sb
	orrs	r0, r1
	movs	r1, #0x3f
	ands	r0, r1
	movs	r4, #0x80
	orrs	r0, r4
	strb	r0, [r7, #7]
	ldrb	r0, [r7, #8]
	movs	r1, #1
	orrs	r0, r1
	movs	r2, #0xf
	rsbs	r2, r2, #0
	ands	r0, r2
	movs	r1, #0xc
	mov	r8, r1
	mov	r4, r8
	orrs	r0, r4
	movs	r6, #0x71
	rsbs	r6, r6, #0
	ands	r0, r6
	movs	r5, #0x60
	orrs	r0, r5
	strb	r0, [r7, #8]
	ldrh	r1, [r7, #8]
	ldr	r0, [pc, #0x74]
	ands	r0, r1
	movs	r4, #0xc0
	lsls	r4, r4, #2
	adds	r1, r4, #0
	orrs	r0, r1
	strh	r0, [r7, #8]
	ldrb	r1, [r7, #9]
	movs	r4, #0x1d
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r1
	movs	r1, #0x18
	orrs	r0, r1
	movs	r1, #0x1f
	ands	r0, r1
	movs	r1, #0xc0
	orrs	r0, r1
	strb	r0, [r7, #9]
	ldrb	r0, [r7, #0xa]
	ands	r3, r0
	mov	r0, ip
	orrs	r3, r0
	mov	r1, sl
	ands	r3, r1
	mov	r0, sb
	orrs	r3, r0
	strb	r3, [r7, #0xa]
	ldrh	r1, [r7, #0xa]
	ldr	r0, [pc, #0x40]
	ands	r0, r1
	movs	r3, #0xc0
	lsls	r3, r3, #1
	adds	r1, r3, #0
	orrs	r0, r1
	strh	r0, [r7, #0xa]
	ldrb	r0, [r7, #0xb]
	ands	r2, r0
	mov	r0, r8
	orrs	r2, r0
	ands	r2, r6
	orrs	r2, r5
	movs	r1, #0x80
	orrs	r2, r1
	strb	r2, [r7, #0xb]
	ldrb	r1, [r7, #0xc]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r4
	movs	r1, #4
	orrs	r0, r1
	strb	r0, [r7, #0xc]
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC7F
	.word	0xFFFFFE3F
	.size func_080A1484, .-func_080A1484

@ ------------------------------------------------------------
@ func_080A1570  @ ROM 0x0A1570  (348 bytes, 87 ins)  [Stan: func_080A1B38 @ 080A1B38]
@   refs: 0x080A15C8, 0x080A1674, 0x08103F00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A1570
	.type func_080A1570, %function
func_080A1570:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	mov	r8, r1
	adds	r4, r2, #0
	adds	r5, r3, #0
	mov	r0, sp
	bl	func_0800EFCC
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	ldr	r3, [sp, #0x28]
	bl	func_080A1758
	adds	r6, r0, #0
	cmp	r6, #0
	bge	.L080A159A
	b	.L080A16BA
.L080A159A:
	ldr	r1, [pc, #0x24]
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0x12
	ble	.L080A15AC
	b	.L080A16BA
.L080A15AC:
	cmp	r0, #0xd
	bgt	.L080A165E
	movs	r1, #0x2a
	cmp	r0, #0xd
	bhi	.L080A1636
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08103F00
	.word	0x080A15C8
	.word	0x080A1600
	.word	0x080A1604
	.word	0x080A1608
	.word	0x080A160C
	.word	0x080A1610
	.word	0x080A1614
	.word	0x080A1618
	.word	0x080A161C
	.word	0x080A1620
	.word	0x080A1624
	.word	0x080A1628
	.word	0x080A162C
	.word	0x080A1630
	.word	0x080A1634
	.word	0xE018212A
	.word	0xE016212B
	.word	0xE014212C
	.word	0xE012212D
	.word	0xE010212E
	.word	0xE00E212F
	.word	0xE00C2130
	.word	0xE00A2131
	.word	0xE0082132
	.word	0xE0062133
	.word	0xE0042134
	.word	0xE0022135
	.word	0xE0002137
	.byte	0x28
	.byte	0x21
.L080A1636:
	add	r5, sp, #4
	add	r4, sp, #8
	adds	r0, r4, #0
	bl	func_0800DC88
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #9
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0xa
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	bl	func_0800EFE4
	b	.L080A16AC
.L080A165E:
	movs	r1, #0
	subs	r0, #0xe
	cmp	r0, #4
	bhi	.L080A169A
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A1674
	.word	0x080A1688
	.word	0x080A168C
	.word	0x080A1690
	.word	0x080A1694
	.word	0x080A1698
	.word	0xE0062100
	.word	0xE0042101
	.word	0xE0022102
	.word	0xE0002104
	.byte	0x32
	.byte	0x21
.L080A169A:
	add	r5, sp, #4
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DF30
	ldrb	r1, [r4]
	adds	r0, r5, #0
	bl	func_0800F020
.L080A16AC:
	ldr	r0, [sp, #4]
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r6, #0
	ldr	r2, [sp, #0x28]
	bl	func_080A16CC
.L080A16BA:
	ldr	r0, [sp]
	str	r0, [r7]
	adds	r0, r7, #0
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A1570, .-func_080A1570

@ ------------------------------------------------------------
@ func_080A16CC  @ ROM 0x0A16CC  (38 bytes, 18 ins)  [Stan: func_080A1C94 @ 080A1C94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A16CC
	.type func_080A16CC, %function
func_080A16CC:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080A18E0
	adds	r1, r0, #0
	lsrs	r0, r1, #3
	cmp	r0, #6
	bhi	.L080A16EC
	adds	r2, r4, r0
	movs	r0, #7
	ands	r0, r1
	movs	r1, #1
	lsls	r1, r0
	ldrb	r0, [r2]
	bics	r0, r1
	strb	r0, [r2]
.L080A16EC:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080A16CC, .-func_080A16CC

@ ------------------------------------------------------------
@ func_080A16F4  @ ROM 0x0A16F4  (98 bytes, 46 ins)  [Stan: func_080A1CBC @ 080A1CBC]
@   refs: 0x08103F00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A16F4
	.type func_080A16F4, %function
func_080A16F4:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r3, [pc, #0x30]
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #2
	adds	r2, r0, r3
	ldr	r1, [r2]
	str	r1, [sp]
	adds	r3, #4
	adds	r0, r0, r3
	ldr	r0, [r0]
	str	r0, [sp, #4]
	mov	r1, sp
	ldrh	r0, [r2, #8]
	strh	r0, [r1, #8]
	ldrh	r0, [r2, #0xa]
	strh	r0, [r1, #0xa]
	ldr	r0, [sp]
	cmp	r0, #0x14
	beq	.L080A1738
	cmp	r0, #0x14
	bgt	.L080A1730
	cmp	r0, #0x13
	beq	.L080A1734
	b	.L080A173C
	.word	0x3F000000
	.byte	0x10
	.byte	0x08
.L080A1730:
	cmp	r0, #0x15
	bne	.L080A173C
.L080A1734:
	movs	r0, #1
	b	.L080A173E
.L080A1738:
	movs	r0, #2
	b	.L080A173E
.L080A173C:
	movs	r0, #0
.L080A173E:
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080A16F4, .-func_080A16F4

@ ------------------------------------------------------------
@ func_080A1758  @ ROM 0x0A1758  (382 bytes, 190 ins)  [Stan: func_080A1D20 @ 080A1D20]
@   refs: 0x08103F00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A1758
	.type func_080A1758, %function
func_080A1758:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	str	r0, [sp, #0x10]
	mov	sl, r1
	adds	r5, r2, #0
	mov	sb, r3
	movs	r6, #0
	movs	r0, #0x1a
	mov	ip, r0
	cmp	r3, #1
	beq	.L080A1784
	cmp	r3, #1
	ble	.L080A179A
	cmp	r3, #2
	beq	.L080A178C
	cmp	r3, #3
	beq	.L080A1794
	b	.L080A179A
.L080A1784:
	movs	r6, #0x1a
	movs	r1, #0x3a
	mov	ip, r1
	b	.L080A179A
.L080A178C:
	movs	r6, #0x3a
	movs	r2, #0x5e
	mov	ip, r2
	b	.L080A179A
.L080A1794:
	movs	r6, #0x5e
	movs	r4, #0x60
	mov	ip, r4
.L080A179A:
	cmp	r6, ip
	bge	.L080A1816
	ldr	r0, [pc, #0x138]
	mov	r8, r0
	mov	r3, sp
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #2
	adds	r1, r0, #0
	adds	r1, #8
	mov	r7, r8
	adds	r4, r1, r7
	str	r0, [sp, #0x18]
.L080A17B4:
	mov	r0, r8
	adds	r0, #4
	ldr	r1, [sp, #0x18]
	adds	r0, r1, r0
	ldr	r0, [r0]
	cmp	r0, sl
	bne	.L080A1808
	movs	r2, #0
	ldrsh	r0, [r4, r2]
	movs	r7, #2
	ldrsh	r1, [r4, r7]
	strh	r0, [r3]
	strh	r1, [r3, #2]
	adds	r0, #0x10
	strh	r0, [r3, #4]
	adds	r1, #0x10
	strh	r1, [r3, #6]
	movs	r0, #0
	ldrsh	r2, [r3, r0]
	movs	r1, #4
	ldrsh	r0, [r5, r1]
	subs	r2, r2, r0
	movs	r7, #0
	ldrsh	r0, [r5, r7]
	movs	r7, #4
	ldrsh	r1, [r3, r7]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	movs	r7, #6
	ldrsh	r1, [r5, r7]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r5, r1]
	movs	r7, #6
	ldrsh	r1, [r3, r7]
	subs	r0, r0, r1
	ands	r2, r0
	cmp	r2, #0
	blt	.L080A1816
.L080A1808:
	adds	r4, #0xc
	ldr	r0, [sp, #0x18]
	adds	r0, #0xc
	str	r0, [sp, #0x18]
	adds	r6, #1
	cmp	r6, ip
	blt	.L080A17B4
.L080A1816:
	cmp	r6, ip
	bne	.L080A18AC
	movs	r6, #0x60
	movs	r1, #0x74
	mov	ip, r1
	ldr	r0, [pc, #0xb4]
	add	r3, sp, #8
	movs	r2, #0x90
	lsls	r2, r2, #3
	adds	r7, r0, r2
	ldr	r4, [pc, #0xb0]
	adds	r4, r4, r0
	mov	r8, r4
.L080A1830:
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, sl
	bne	.L080A1898
	movs	r2, #0x20
	movs	r4, #0x20
	str	r4, [sp, #0x14]
	ldr	r0, [r7]
	cmp	r0, #0x14
	bne	.L080A1846
	movs	r2, #0x30
.L080A1846:
	cmp	r0, #0x12
	bne	.L080A1850
	movs	r0, #0x10
	str	r0, [sp, #0x14]
	movs	r2, #0x10
.L080A1850:
	movs	r1, #8
	ldrsh	r0, [r7, r1]
	movs	r4, #0xa
	ldrsh	r1, [r7, r4]
	strh	r0, [r3]
	strh	r1, [r3, #2]
	adds	r0, r0, r2
	strh	r0, [r3, #4]
	ldr	r0, [sp, #0x14]
	adds	r1, r1, r0
	strh	r1, [r3, #6]
	movs	r1, #0
	ldrsh	r2, [r3, r1]
	movs	r4, #4
	ldrsh	r0, [r5, r4]
	subs	r2, r2, r0
	movs	r1, #0
	ldrsh	r0, [r5, r1]
	movs	r4, #4
	ldrsh	r1, [r3, r4]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	movs	r4, #6
	ldrsh	r1, [r5, r4]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r5, r1]
	movs	r4, #6
	ldrsh	r1, [r3, r4]
	subs	r0, r0, r1
	ands	r2, r0
	cmp	r2, #0
	blt	.L080A18A4
.L080A1898:
	adds	r7, #0xc
	movs	r0, #0xc
	add	r8, r0
	adds	r6, #1
	cmp	r6, ip
	blt	.L080A1830
.L080A18A4:
	cmp	r6, ip
	bne	.L080A18AC
	movs	r6, #1
	rsbs	r6, r6, #0
.L080A18AC:
	cmp	r6, #0
	blt	.L080A18C4
	ldr	r0, [sp, #0x10]
	adds	r1, r6, #0
	mov	r2, sb
	bl	func_080A190C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080A18C4
	movs	r6, #1
	rsbs	r6, r6, #0
.L080A18C4:
	adds	r0, r6, #0
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x08103F00
	.word	0x00000484
	.size func_080A1758, .-func_080A1758

@ ------------------------------------------------------------
@ func_080A18E0  @ ROM 0x0A18E0  (44 bytes, 22 ins)  [Stan: func_080A1EA8 @ 080A1EA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A18E0
	.type func_080A18E0, %function
func_080A18E0:
	push	{lr}
	adds	r0, r1, #0
	cmp	r0, #0x5f
	bhi	.L080A1906
	cmp	r2, #1
	beq	.L080A18FA
	cmp	r2, #1
	ble	.L080A1908
	cmp	r2, #2
	beq	.L080A18FE
	cmp	r2, #3
	beq	.L080A1902
	b	.L080A1908
.L080A18FA:
	subs	r0, #0x1a
	b	.L080A1908
.L080A18FE:
	subs	r0, #0x3a
	b	.L080A1908
.L080A1902:
	subs	r0, #0x5e
	b	.L080A1908
.L080A1906:
	subs	r0, #0x3c
.L080A1908:
	pop	{r1}
	bx	r1
	.size func_080A18E0, .-func_080A18E0

@ ------------------------------------------------------------
@ func_080A190C  @ ROM 0x0A190C  (32 bytes, 15 ins)  [Stan: func_080A1ED4 @ 080A1ED4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A190C
	.type func_080A190C, %function
func_080A190C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080A18E0
	adds	r2, r0, #0
	lsrs	r0, r2, #3
	adds	r4, r4, r0
	ldrb	r0, [r4]
	movs	r1, #7
	ands	r1, r2
	asrs	r0, r1
	movs	r1, #1
	ands	r0, r1
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080A190C, .-func_080A190C

@ ------------------------------------------------------------
@ func_080A192C  @ ROM 0x0A192C  (206 bytes, 17 ins)  [Stan: func_080A1EF4 @ 080A1EF4]
@   refs: 0x080A194C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A192C
	.type func_080A192C, %function
func_080A192C:
	push	{lr}
	adds	r2, r0, #0
	adds	r0, r1, #0
	movs	r1, #0
	cmp	r0, #0x5f
	bls	.L080A19F4
	subs	r0, #0x60
	cmp	r0, #0xe
	bhi	.L080A19F4
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A194C
	.word	0x080A1988
	.word	0x080A198E
	.word	0x080A1994
	.word	0x080A19A4
	.word	0x080A19AA
	.word	0x080A19B0
	.word	0x080A19B6
	.word	0x080A19BA
	.word	0x080A19C0
	.word	0x080A19C6
	.word	0x080A19CC
	.word	0x080A19D2
	.word	0x080A19D8
	.word	0x080A19DE
	.word	0x080A19EE
	.word	0x074079D0
	.word	0x79D0E031
	.word	0xE02E0680
	.word	0x098079D0
	.word	0x22017A11
	.word	0x00894011
	.word	0xE0274301
	.word	0x07007A10
	.word	0x7A10E023
	.word	0xE0200640
	.word	0x05808910
	.word	0x7A50E01D
	.word	0x7A50E01A
	.word	0xE0190941
	.word	0x07407A90
	.word	0x7A90E015
	.word	0xE0120680
	.word	0x05C08950
	.word	0x7AD0E00F
	.word	0xE00C0700
	.word	0x06407AD0
	.word	0x7AD0E009
	.word	0x7B1109C0
	.word	0x40112203
	.word	0x43010049
	.word	0x7B10E002
	.word	0x0F4106C0
.L080A19F4:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080A192C, .-func_080A192C

@ ------------------------------------------------------------
@ func_080A19FC  @ ROM 0x0A19FC  (584 bytes, 19 ins)  [Stan: func_080A1FC4 @ 080A1FC4]
@   refs: 0x080A1A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A19FC
	.type func_080A19FC, %function
func_080A19FC:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	cmp	r1, #0x5f
	bhi	.L080A1A06
	b	.L080A1C3E
.L080A1A06:
	adds	r0, r1, #0
	subs	r0, #0x60
	cmp	r0, #0xe
	bls	.L080A1A10
	b	.L080A1C3E
.L080A1A10:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A1A20
	.word	0x080A1A5C
	.word	0x080A1A7A
	.word	0x080A1A9A
	.word	0x080A1ACC
	.word	0x080A1AE6
	.word	0x080A1B06
	.word	0x080A1B28
	.word	0x080A1B42
	.word	0x080A1B5A
	.word	0x080A1B72
	.word	0x080A1B92
	.word	0x080A1BB4
	.word	0x080A1BCE
	.word	0x080A1BEE
	.word	0x080A1C20
	.word	0x074879D9
	.word	0x1A820F40
	.word	0xDA002A00
	.word	0x20072200
	.word	0x20084002
	.word	0x40084240
	.word	0x71D84310
	.word	0x79DCE0E1
	.word	0x0F4006A0
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x203900C9
	.word	0x40204240
	.word	0x71D84308
	.word	0x79DCE0D1
	.word	0x7A1809A1
	.word	0x40282501
	.word	0x43080080
	.word	0x2A001A82
	.word	0x2200DA00
	.word	0x40112103
	.word	0x203F0189
	.word	0x43084020
	.word	0x089171D8
	.word	0x7A1A4029
	.word	0x42402002
	.word	0xE0194010
	.word	0x07207A1C
	.word	0x1A810F40
	.word	0xDA002900
	.word	0x20072100
	.word	0x00494001
	.word	0x4240200F
	.word	0x7A1CE00B
	.word	0x0F400660
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x20710109
	.word	0x40204240
	.word	0x72184308
	.word	0x891CE09B
	.word	0x0F4005A0
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x480201C9
	.word	0x43084020
	.word	0xE08C8118
	.word	0xFFFFFC7F
	.word	0x06E07A5C
	.word	0x1A810F40
	.word	0xDA002900
	.word	0x20072100
	.word	0x00894001
	.word	0x4240201D
	.word	0x7A5CE007
	.word	0x1A800960
	.word	0xDA002800
	.word	0x01412000
	.word	0x4020201F
	.word	0x72584308
	.word	0x7A9CE071
	.word	0x0F400760
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x42402008
	.word	0x7A9CE00B
	.word	0x0F4006A0
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x203900C9
	.word	0x40204240
	.word	0x72984308
	.word	0x895CE055
	.word	0x0F4005E0
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x48020189
	.word	0x43084020
	.word	0xE0468158
	.word	0xFFFFFE3F
	.word	0x07207ADC
	.word	0x1A810F40
	.word	0xDA002900
	.word	0x20072100
	.word	0x00494001
	.word	0x4240200F
	.word	0x7ADCE00B
	.word	0x0F400660
	.word	0x29001A81
	.word	0x2100DA00
	.word	0x40012007
	.word	0x20710109
	.word	0x40204240
	.word	0x72D84308
	.word	0x7ADCE027
	.word	0x7B1809E1
	.word	0x40282503
	.word	0x43080040
	.word	0x2A001A82
	.word	0x2200DA00
	.word	0x40112101
	.word	0x207F01C9
	.word	0x43084020
	.word	0x085172D8
	.word	0x7B1A4029
	.word	0x42402004
	.word	0xE00C4010
	.word	0x06E07B1C
	.word	0x1A810F40
	.word	0xDA002900
	.word	0x20072100
	.word	0x00894001
	.word	0x4240201D
	.word	0x43084020
	.byte	0x18
	.byte	0x73
.L080A1C3E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080A19FC, .-func_080A19FC

@ ------------------------------------------------------------
@ func_080A1C44  @ ROM 0x0A1C44  (932 bytes, 414 ins)  [Stan: func_080A220C @ 080A220C]
@   refs: 0x080E768C, 0x080E7698, 0x084AE370, 0x084D5868, 0x084D668C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A1C44
	.type func_080A1C44, %function
func_080A1C44:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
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
	ldr	r0, [pc, #0x228]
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
	movs	r3, #0xf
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
	ldr	r1, [pc, #0x1c4]
	adds	r0, r4, #0
	bl	func_0805E410
	adds	r6, r7, #0
	adds	r6, #0x50
	ldr	r1, [pc, #0x1bc]
	adds	r0, r6, #0
	bl	func_0805E410
	movs	r1, #0x80
	adds	r1, r1, r7
	mov	sb, r1
	ldr	r1, [pc, #0x1b0]
	mov	r0, sb
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0xb0
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xc4
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	mov	r2, r8
	strb	r2, [r0, #0x10]
	strb	r2, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r2, [r0, #0x18]
	adds	r0, #0x1c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r0, r7, #0
	adds	r0, #0xf4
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
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r0, r7, r1
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r0, r7, r2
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
	movs	r0, #0xba
	lsls	r0, r0, #1
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0xbe
	lsls	r1, r1, #1
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xc2
	lsls	r2, r2, #1
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r3, #0xc6
	lsls	r3, r3, #1
	adds	r4, r7, r3
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xca
	lsls	r0, r0, #1
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r1, #0xce
	lsls	r1, r1, #1
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xd2
	lsls	r2, r2, #1
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r3, #0xd6
	lsls	r3, r3, #1
	adds	r4, r7, r3
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xef
	lsls	r0, r0, #1
	adds	r3, r7, r0
	ldrb	r1, [r3]
	movs	r6, #4
	rsbs	r6, r6, #0
	adds	r0, r6, #0
	ands	r0, r1
	movs	r1, #0x7d
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r3]
	movs	r1, #0x87
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r2, r8
	strb	r2, [r0, #4]
	strb	r2, [r0, #5]
	str	r5, [r0, #8]
	ldr	r0, [r7, #8]
	ldrb	r0, [r0, #0x11]
	strb	r0, [r3]
	ldr	r0, [r7, #8]
	ldrb	r0, [r0, #0x10]
	lsls	r1, r0, #0x1d
	lsrs	r0, r0, #3
	lsls	r2, r0, #3
	subs	r2, r2, r0
	lsrs	r1, r1, #0x1d
	adds	r1, r1, r2
	subs	r1, #1
	movs	r2, #0xf0
	lsls	r2, r2, #1
	adds	r0, r7, r2
	strh	r1, [r0]
	ldr	r0, [r7, #8]
	ldrb	r0, [r0, #0x12]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bhi	.L080A1EE0
	adds	r4, r3, #0
	ldrb	r3, [r4]
	lsls	r0, r3, #0x19
	lsrs	r2, r0, #0x1b
	cmp	r2, #0
	bne	.L080A1EA8
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	subs	r0, #1
	movs	r1, #3
	ands	r0, r1
	adds	r1, r6, #0
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r4]
	movs	r2, #0x1d
	b	.L080A1EAA
	.word	0x768C0000
	.word	0x5868080E
	.word	0x668C084D
	.word	0xE370084D
	.word	0x7698084A
	.byte	0x0E
	.byte	0x08
.L080A1EA8:
	subs	r2, #1
.L080A1EAA:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r4]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	movs	r3, #0xef
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #3
	bne	.L080A1EE0
	lsls	r0, r1, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1d
	bne	.L080A1EE0
	movs	r0, #0xf0
	lsls	r0, r0, #1
	adds	r1, r7, r0
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
.L080A1EE0:
	movs	r1, #0xef
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L080A1F14
	cmp	r0, #1
	bgt	.L080A1EFA
	cmp	r0, #0
	beq	.L080A1F04
	b	.L080A1F1C
.L080A1EFA:
	cmp	r0, #2
	beq	.L080A1F0C
	cmp	r0, #3
	beq	.L080A1F14
	b	.L080A1F1C
.L080A1F04:
	movs	r2, #0xf1
	lsls	r2, r2, #1
	adds	r1, r7, r2
	b	.L080A1F1A
.L080A1F0C:
	movs	r2, #0xf1
	lsls	r2, r2, #1
	adds	r1, r7, r2
	b	.L080A1F1A
.L080A1F14:
	movs	r3, #0xf1
	lsls	r3, r3, #1
	adds	r1, r7, r3
.L080A1F1A:
	strh	r0, [r1]
.L080A1F1C:
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_0809FE54
	cmp	r0, #0
	bne	.L080A1F54
	movs	r2, #0xf3
	lsls	r2, r2, #1
	adds	r1, r7, r2
	ldr	r0, [pc, #0x1c]
	strh	r0, [r1]
	movs	r3, #0xf4
	lsls	r3, r3, #1
	adds	r1, r7, r3
	movs	r0, #1
	rsbs	r0, r0, #0
	strh	r0, [r1]
	movs	r0, #0xf5
	lsls	r0, r0, #1
	adds	r1, r7, r0
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L080A1FD4
	.word	0x00001CD4
	.word	0x0000FFFF
.L080A1F54:
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x48]
	adds	r0, r0, r1
	bl	func_080A0EB8
	adds	r4, r0, #0
	movs	r3, #0xc8
	str	r3, [sp, #0x18]
	ldrb	r0, [r4]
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
	bls	.L080A1F7E
	adds	r0, r2, #0
.L080A1F7E:
	ldr	r0, [r0]
	subs	r0, #1
	movs	r2, #0xf3
	lsls	r2, r2, #1
	adds	r1, r7, r2
	strh	r0, [r1]
	ldrb	r0, [r4, #1]
	lsls	r0, r0, #0x1e
	lsrs	r1, r0, #0x1e
	cmp	r1, #1
	beq	.L080A1FBE
	cmp	r1, #1
	bgt	.L080A1FA4
	cmp	r1, #0
	beq	.L080A1FAE
	b	.L080A1FC6
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L080A1FA4:
	cmp	r1, #2
	beq	.L080A1FB6
	cmp	r1, #3
	beq	.L080A1FBE
	b	.L080A1FC6
.L080A1FAE:
	movs	r3, #0xf4
	lsls	r3, r3, #1
	adds	r0, r7, r3
	b	.L080A1FC4
.L080A1FB6:
	movs	r3, #0xf4
	lsls	r3, r3, #1
	adds	r0, r7, r3
	b	.L080A1FC4
.L080A1FBE:
	movs	r2, #0xf4
	lsls	r2, r2, #1
	adds	r0, r7, r2
.L080A1FC4:
	strh	r1, [r0]
.L080A1FC6:
	ldrb	r0, [r4, #1]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	movs	r3, #0xf5
	lsls	r3, r3, #1
	adds	r1, r7, r3
.L080A1FD4:
	strh	r0, [r1]
	adds	r0, r7, #0
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A1C44, .-func_080A1C44

@ ------------------------------------------------------------
@ func_080A1FE8  @ ROM 0x0A1FE8  (912 bytes, 122 ins)  [Stan: func_080A25B0 @ 080A25B0]
@   refs: 0x080A20B0, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A1FE8
	.type func_080A1FE8, %function
func_080A1FE8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	mov	sl, r0
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080A25DC
	adds	r0, r7, #0
	bl	func_080A2A74
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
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
	movs	r6, #0
	str	r6, [r4]
	str	r6, [r4, #4]
	ldr	r0, [pc, #0x6c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x60]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r0, [pc, #0x48]
	adds	r1, r7, r0
	movs	r0, #2
	strb	r0, [r1]
	movs	r1, #0x85
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r6, [r0]
	mov	r8, r6
	add	r2, sp, #8
	mov	sb, r2
	mov	r3, sp
	adds	r3, #0xc
	str	r3, [sp, #0x14]
.L080A2078:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	movs	r6, #0x85
	lsls	r6, r6, #2
	adds	r0, r7, r6
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r0, #4
	bls	.L080A2094
	b	.L080A231C
.L080A2094:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x00000216
	.word	0x080A20B0
	.word	0x080A20C4
	.word	0x080A2108
	.word	0x080A22BC
	.word	0x080A22DC
	.word	0x080A230C
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x2285E124
	.word	0x18B90092
	.word	0x4B0AE0FA
	.word	0x780118C8
	.word	0x00B62688
	.word	0x700119B8
	.word	0x004921F1
	.word	0x88011878
	.word	0x18F83334
	.word	0x21007001
	.word	0x3E085651
	.word	0x800119B8
	.word	0x0000E0B3
	.word	0x000001ED
	.word	0x24FF2500
	.word	0xF7661C38
	.word	0x2110FBE5
	.word	0x28004008
	.word	0x20F2D00E
	.word	0x18390040
	.word	0x28057808
	.word	0x3001D804
	.word	0x1C217008
	.word	0xE0004001
	.word	0x22F22100
	.word	0xE02B0052
	.word	0xF7661C38
	.word	0x2120FBCF
	.word	0x28004008
	.word	0x23F2D00F
	.word	0x18F9005B
	.word	0x28007808
	.word	0x3801D004
	.word	0x1C217008
	.word	0xE0004001
	.word	0x26F22106
	.word	0x19B80076
	.word	0x1C38E015
	.word	0xFBB8F766
	.word	0x40082180
	.word	0xD0172800
	.word	0x18394804
	.word	0x28047808
	.word	0x3001D806
	.word	0x1C217008
	.word	0xE0024001
	.word	0x000001E5
	.word	0x4A042100
	.word	0x700118B8
	.word	0x301C1C38
	.word	0xF76621CB
	.word	0xE01EFCEB
	.word	0x000001E5
	.word	0xF7661C38
	.word	0x2140FB99
	.word	0x28004008
	.word	0x4B05D015
	.word	0x780818F9
	.word	0xD0072800
	.word	0x70083801
	.word	0x40011C21
	.word	0x0000E003
	.word	0x000001E5
	.word	0x4E2C2105
	.word	0x700119B8
	.word	0x301C1C38
	.word	0xF76621CB
	.word	0x20F2FCCB
	.word	0x183A0040
	.word	0x18784926
	.word	0x00C87801
	.word	0x78121A40
	.word	0x22DA1880
	.word	0x18B90052
	.word	0x78081809
	.word	0xD0002800
	.word	0x2D002501
	.word	0xE781D100
	.word	0xF7661C38
	.word	0x2101FB63
	.word	0x28004008
	.word	0x2386D03A
	.word	0x18F9009B
	.word	0x80082063
	.word	0x26012301
	.word	0x46B44276
	.word	0x004020F2
	.word	0x1D39183D
	.word	0x18BC4A13
	.word	0x007626F6
	.word	0x2000198A
	.word	0x45605610
	.word	0x3602D00F
	.word	0x78001988
	.word	0x782E0900
	.word	0xD10842B0
	.word	0x19884E0C
	.word	0x07007800
	.word	0x78260F00
	.word	0xD10042B0
	.word	0x3104E73B
	.word	0x2B093301
	.word	0x4807DDE4
	.word	0x20001839
	.word	0x22857008
	.word	0x18B90092
	.word	0x80082002
	.word	0x0000E04E
	.word	0x000001E5
	.word	0x000001EF
	.word	0x00000216
	.word	0x1C382400
	.word	0xFB20F766
	.word	0x40082102
	.word	0xD1062800
	.word	0xF7661C38
	.word	0x2108FB19
	.word	0x28004008
	.word	0x2401D000
	.word	0xD0352C00
	.word	0x009B2385
	.word	0x200318F9
	.word	0xE02F8008
	.word	0x19B84E06
	.word	0x06007800
	.word	0x28021600
	.word	0x2085D128
	.word	0x18390080
	.word	0x80082001
	.word	0x0000E022
	.word	0x00000216
	.word	0x490A9801
	.word	0x2201300C
	.word	0xF7672301
	.word	0x1C38F84B
	.word	0xFB2CF766
	.word	0x99016882
	.word	0xF0306912
	.word	0x2285FEE9
	.word	0x18B90092
	.word	0x80082004
	.word	0x0000E00A
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x46982301
.L080A231C:
	adds	r0, r7, #0
	bl	func_080A2378
	adds	r0, r7, #0
	bl	func_080A2CDC
	mov	r6, r8
	cmp	r6, #0
	bne	.L080A2330
	b	.L080A2078
.L080A2330:
	movs	r0, #0
	str	r0, [sp, #8]
	mov	r1, sb
	str	r1, [sp, #0xc]
	ldr	r2, [sp, #0x14]
	str	r0, [r2, #4]
	str	r0, [r1]
	mov	r3, sl
	str	r0, [r3]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080A2354
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A2354:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080A2366
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A2366:
	mov	r0, sl
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A1FE8, .-func_080A1FE8

@ ------------------------------------------------------------
@ func_080A2378  @ ROM 0x0A2378  (606 bytes, 47 ins)  [Stan: func_080A2940 @ 080A2940]
@   refs: 0x080A23D8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A2378
	.type func_080A2378, %function
func_080A2378:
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
	bls	.L080A23CA
	b	.L080A25C8
.L080A23CA:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A23D8
	.word	0x080A23F4
	.word	0x080A25C8
	.word	0x080A25C8
	.word	0x080A2416
	.word	0x080A25C8
	.word	0x080A25C8
	.word	0x080A25C8
	.word	0x187C4905
	.word	0x56202000
	.word	0xD1072800
	.word	0xF7AE6938
	.word	0x2003FB77
	.word	0xE0DD7020
	.word	0x00000216
	.word	0x70202002
	.word	0x4A06E0D8
	.word	0x200018BC
	.word	0x28055620
	.word	0x6938D108
	.word	0xFB72F7AE
	.word	0x70202001
	.word	0x0000E0CC
	.word	0x00000216
	.word	0xD0002803
	.word	0x2005E0C6
	.word	0x21867020
	.word	0x18780089
	.word	0x28128800
	.word	0xE0B5D900
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x080A245C
	.word	0x080A24A8
	.word	0x080A24B4
	.word	0x080A24C0
	.word	0x080A24CC
	.word	0x080A24D8
	.word	0x080A24E4
	.word	0x080A24F0
	.word	0x080A24FC
	.word	0x080A2508
	.word	0x080A2514
	.word	0x080A2520
	.word	0x080A252C
	.word	0x080A2538
	.word	0x080A2544
	.word	0x080A2550
	.word	0x080A255C
	.word	0x080A2568
	.word	0x080A2574
	.word	0x080A25A0
	.word	0x49016938
	.word	0x0000E07A
	.word	0x081044B0
	.word	0x49016938
	.word	0x0000E074
	.word	0x081044F8
	.word	0x49016938
	.word	0x0000E06E
	.word	0x0810451C
	.word	0x49016938
	.word	0x0000E068
	.word	0x08104568
	.word	0x49016938
	.word	0x0000E062
	.word	0x081045B0
	.word	0x49016938
	.word	0x0000E05C
	.word	0x081045FC
	.word	0x49016938
	.word	0x0000E056
	.word	0x08104644
	.word	0x49016938
	.word	0x0000E050
	.word	0x0810468C
	.word	0x49016938
	.word	0x0000E04A
	.word	0x081046D8
	.word	0x49016938
	.word	0x0000E044
	.word	0x08104718
	.word	0x49016938
	.word	0x0000E03E
	.word	0x08104760
	.word	0x49016938
	.word	0x0000E038
	.word	0x081047AC
	.word	0x49016938
	.word	0x0000E032
	.word	0x081047F8
	.word	0x49016938
	.word	0x0000E02C
	.word	0x08104840
	.word	0x49016938
	.word	0x0000E026
	.word	0x08104864
	.word	0x49016938
	.word	0x0000E020
	.word	0x08104888
	.word	0x49016938
	.word	0x0000E01A
	.word	0x081048A8
	.word	0x480868BC
	.word	0x1C201824
	.word	0xFC6AF7FD
	.word	0x1C201C01
	.word	0xF976F7FD
	.word	0x00922289
	.word	0x600818B9
	.word	0x49026938
	.word	0xE0073A08
	.word	0x00001CD4
	.word	0x081048DC
	.word	0x49046938
	.word	0x00922287
	.word	0x220018BB
	.word	0xFAD2F7AE
	.word	0x0000E00A
	.word	0x081048FC
	.word	0x49076938
	.word	0x00922287
	.word	0x220018BB
	.word	0xFAC6F7AE
.L080A25C8:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0810491C
	.size func_080A2378, .-func_080A2378

@ ------------------------------------------------------------
@ func_080A25DC  @ ROM 0x0A25DC  (1172 bytes, 503 ins)  [Stan: func_080A2BA4 @ 080A2BA4]
@   refs: 0x084D5430, 0x084D5458, 0x084D5508, 0x084D556C, 0x084D5808
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A25DC
	.type func_080A25DC, %function
func_080A25DC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x54
	adds	r7, r0, #0
	bl	func_08008920
	mov	r1, sp
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	ldr	r1, [pc, #0x3c4]
	movs	r0, #0
	movs	r2, #0x20
	bl	func_08008EC0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x3b8]
	mov	sb, r0
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	mov	r1, sb
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x3ac]
	mov	r8, r1
	adds	r0, r4, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r6, [pc, #0x3a4]
	adds	r0, r4, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x39c]
	mov	r1, sb
	bl	func_080D07E4
	ldr	r0, [pc, #0x398]
	mov	r1, r8
	bl	func_080D07E4
	ldr	r0, [pc, #0x394]
	adds	r1, r6, #0
	bl	func_080D07E4
	ldr	r0, [pc, #0x390]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	ldr	r0, [pc, #0x388]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #2
	bl	func_08008E6C
	adds	r0, r7, #0
	bl	func_08008920
	mov	r1, sp
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r4, #0
	strh	r2, [r0]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r5, [pc, #0x364]
	adds	r1, r5, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r6, [pc, #0x358]
	adds	r1, r6, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	adds	r0, r7, #0
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x34c]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	add	r5, sp, #4
	str	r4, [sp, #4]
	strh	r4, [r5, #4]
	add	r6, sp, #0xc
	str	r4, [sp, #0xc]
	strh	r4, [r6, #4]
	add	r0, sp, #0x14
	str	r4, [sp, #0x14]
	strh	r4, [r0, #4]
	add	r0, sp, #0x1c
	str	r4, [sp, #0x1c]
	strh	r4, [r0, #4]
	adds	r1, r7, #0
	adds	r1, #0x80
	add	r4, sp, #0x24
	adds	r0, r4, #0
	movs	r2, #0
	bl	func_0805E4D4
	adds	r1, r5, #0
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r6, [sp, #0x14]
	mov	sb, r6
	movs	r1, #0xd6
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x300]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	mov	sl, r4
	cmp	r0, #0
	beq	.L080A2738
	mov	r3, sp
	ldrh	r2, [r3, #0x18]
.L080A2738:
	mov	r0, sb
	bl	func_08008E6C
	ldr	r4, [sp, #0xc]
	movs	r5, #0xd2
	lsls	r5, r5, #1
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r6, [pc, #0x2dc]
	adds	r1, r0, r6
	ldr	r0, [sp, #0xc]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080A275E
	mov	r0, sp
	ldrh	r2, [r0, #0x10]
.L080A275E:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r1, #0xb0
	adds	r1, r1, r7
	mov	r8, r1
	mov	r0, r8
	movs	r1, #0
	bl	func_0805E5A4
	mov	r2, r8
	ldr	r1, [r2]
	ldr	r3, [r1]
	ldrh	r2, [r2, #0xc]
	adds	r4, r7, #0
	adds	r4, #0xb4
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
	add	r1, sp, #4
	mov	r0, sl
	ldm	r0!, {r3, r5, r6}
	stm	r1!, {r3, r5, r6}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r6, [sp, #0x14]
	movs	r3, #0xbe
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x26c]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	mov	r5, r8
	str	r4, [sp, #0x48]
	cmp	r0, #0
	beq	.L080A27CC
	mov	r0, sp
	ldrh	r2, [r0, #0x18]
.L080A27CC:
	adds	r0, r6, #0
	bl	func_08008E6C
	adds	r0, r5, #0
	movs	r1, #0xf
	bl	func_0805E5A4
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x48]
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
	add	r1, sp, #4
	mov	r0, sl
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x14]
	movs	r6, #0xc2
	lsls	r6, r6, #1
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x208]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080A282C
	mov	r3, sp
	ldrh	r2, [r3, #0x18]
.L080A282C:
	adds	r0, r4, #0
	bl	func_08008E6C
	adds	r0, r5, #0
	movs	r1, #0x15
	bl	func_0805E5A4
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x48]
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
	add	r1, sp, #4
	mov	r0, sl
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4, r5}
	stm	r1!, {r3, r4, r5}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r4, [sp, #0x14]
	movs	r3, #0xc6
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x1a8]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080A288C
	mov	r6, sp
	ldrh	r2, [r6, #0x18]
.L080A288C:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r5, #0
	movs	r6, #0
	adds	r0, r7, #0
	adds	r0, #0xe0
	str	r0, [sp, #0x4c]
	adds	r1, r7, #0
	adds	r1, #0xe4
	str	r1, [sp, #0x50]
	mov	sb, sl
.L080A28A4:
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0805E5A4
	mov	r2, r8
	ldr	r1, [r2]
	ldr	r3, [r1]
	ldrh	r2, [r2, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x48]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x24
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #4
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	lsls	r1, r6, #1
	movs	r4, #0xa0
	lsls	r4, r4, #1
	adds	r0, r7, r4
	adds	r0, r0, r1
	strh	r5, [r0]
	ldr	r4, [sp, #0xc]
	movs	r1, #0xba
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r5
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x12c]
	adds	r1, r0, r2
	ldr	r0, [sp, #0xc]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080A290E
	mov	r3, sp
	ldrh	r2, [r3, #0x10]
.L080A290E:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r0, #0
	beq	.L080A2920
	mov	r4, sp
	ldrh	r1, [r4, #0x10]
.L080A2920:
	lsrs	r0, r1, #5
	adds	r5, r5, r0
	adds	r6, #1
	cmp	r6, #0x15
	ble	.L080A28A4
	ldr	r0, [sp, #0x4c]
	movs	r1, #0
	bl	func_0805E5A4
	ldr	r5, [sp, #0x4c]
	ldr	r1, [r5]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r6, [sp, #0x50]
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
	add	r1, sp, #4
	mov	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r4, [sp, #0x14]
	movs	r5, #0xce
	lsls	r5, r5, #1
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r6, [pc, #0xb0]
	adds	r1, r0, r6
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080A2986
	mov	r0, sp
	ldrh	r2, [r0, #0x18]
.L080A2986:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r5, #0
	movs	r4, #0
	ldr	r1, [sp, #0x4c]
	mov	r8, r1
	mov	r2, sp
	adds	r2, #0xc
	str	r2, [sp, #0x44]
	mov	sb, sl
.L080A299C:
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0805E5A4
	mov	r3, r8
	ldr	r1, [r3]
	ldr	r3, [r1]
	mov	r6, r8
	ldrh	r2, [r6, #0xc]
	lsls	r2, r2, #2
	ldr	r6, [sp, #0x50]
	ldr	r0, [r6]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x24
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #4
	mov	r0, sb
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	lsls	r1, r4, #1
	movs	r6, #0xb6
	lsls	r6, r6, #1
	adds	r0, r7, r6
	adds	r0, r0, r1
	strh	r5, [r0]
	ldr	r6, [sp, #0xc]
	movs	r1, #0xca
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	b	.L080A2A30
	.word	0x7FE00000
	.word	0xE0000600
	.word	0xE8000600
	.word	0xF0000600
	.word	0x54300600
	.word	0x5458084D
	.word	0x5508084D
	.word	0x556C084D
	.word	0x5808084D
	.word	0x1C43084D
	.word	0x1D410000
	.word	0x1E420000
	.word	0x02000000
	.word	0x00000500
	.byte	0x01
	.byte	0x06
.L080A2A30:
	adds	r0, r0, r5
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x38]
	adds	r1, r0, r2
	ldr	r0, [sp, #0xc]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080A2A44
	mov	r3, sp
	ldrh	r2, [r3, #0x10]
.L080A2A44:
	adds	r0, r6, #0
	bl	func_08008E6C
	ldr	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r0, #0
	beq	.L080A2A56
	ldr	r6, [sp, #0x44]
	ldrh	r1, [r6, #4]
.L080A2A56:
	lsrs	r0, r1, #5
	adds	r5, r5, r0
	adds	r4, #1
	cmp	r4, #3
	ble	.L080A299C
	add	sp, #0x54
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x06010000
	.size func_080A25DC, .-func_080A25DC

@ ------------------------------------------------------------
@ func_080A2A74  @ ROM 0x0A2A74  (606 bytes, 293 ins)  [Stan: func_080A303C @ 080A303C]
@   refs: 0x0810448B
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A2A74
	.type func_080A2A74, %function
func_080A2A74:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	mov	r8, r0
	movs	r1, #0
	movs	r3, #0
	movs	r4, #0xda
	lsls	r4, r4, #1
	add	r4, r8
.L080A2A8C:
	lsls	r0, r1, #3
	adds	r2, r1, #1
	subs	r0, r0, r1
	movs	r1, #6
	adds	r0, r0, r4
	adds	r0, #6
.L080A2A98:
	strb	r3, [r0]
	subs	r0, #1
	subs	r1, #1
	cmp	r1, #0
	bge	.L080A2A98
	adds	r1, r2, #0
	cmp	r1, #5
	ble	.L080A2A8C
	movs	r3, #0xff
	movs	r1, #0xf6
	lsls	r1, r1, #1
	add	r1, r8
	movs	r2, #9
.L080A2AB2:
	ldrb	r0, [r1]
	orrs	r0, r3
	strb	r0, [r1]
	adds	r1, #4
	subs	r2, #1
	cmp	r2, #0
	bge	.L080A2AB2
	movs	r0, #0xf0
	lsls	r0, r0, #1
	add	r0, r8
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	lsls	r1, r1, #2
	movs	r4, #0xf1
	lsls	r4, r4, #1
	mov	r3, r8
	adds	r5, r3, r4
	movs	r7, #0
	ldrsh	r0, [r5, r7]
	adds	r1, r1, r0
	lsls	r0, r1, #1
	movs	r1, #7
	bl	func_080D0688
	mov	sb, r0
	movs	r0, #0
	str	r0, [sp]
	movs	r1, #1
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	movs	r3, #0xef
	lsls	r3, r3, #1
	add	r3, r8
	str	r3, [sp, #0xc]
	movs	r7, #4
	add	r7, r8
	mov	sl, r7
	movs	r6, #0xf9
	lsls	r6, r6, #1
	add	r6, r8
	str	r5, [sp, #0x18]
	str	r0, [sp, #0x24]
.L080A2B08:
	ldr	r1, [sp, #0x24]
	add	r1, sb
	movs	r0, #0xda
	lsls	r0, r0, #1
	add	r0, r8
	adds	r0, r0, r1
	mov	r1, sp
	ldrb	r1, [r1, #8]
	strb	r1, [r0]
	ldr	r2, [sp, #0xc]
	ldrb	r0, [r2]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	ldr	r3, [sp, #8]
	cmp	r0, r3
	bne	.L080A2B3E
	movs	r0, #0xf2
	lsls	r0, r0, #1
	add	r0, r8
	mov	r4, sb
	strb	r4, [r0]
	ldr	r0, [pc, #0x104]
	add	r0, r8
	mov	r7, sp
	ldrb	r7, [r7]
	strb	r7, [r0]
.L080A2B3E:
	movs	r5, #0
	mov	r0, sb
	adds	r0, #1
	str	r0, [sp, #0x20]
	ldr	r1, [sp, #8]
	adds	r1, #1
	str	r1, [sp, #0x1c]
	movs	r2, #0xf1
	lsls	r2, r2, #1
	add	r2, r8
	str	r2, [sp, #0x10]
	movs	r0, #0xf
	ldr	r3, [sp]
	adds	r4, r3, #0
	ands	r4, r0
	str	r4, [sp, #0x2c]
	ldr	r4, [pc, #0xe0]
	ldr	r7, [sp, #4]
	lsls	r0, r7, #2
	add	r0, r8
	mov	ip, r0
	mov	r0, sb
	lsls	r0, r0, #4
	str	r0, [sp, #0x14]
	movs	r2, #0xf7
	lsls	r2, r2, #1
	add	r2, ip
.L080A2B74:
	lsls	r1, r5, #1
	str	r1, [sp, #0x28]
	ldrb	r1, [r4]
	ldr	r3, [sp, #0x10]
	movs	r7, #0
	ldrsh	r0, [r3, r7]
	cmp	r1, r0
	bne	.L080A2BDA
	ldr	r0, [pc, #0xb8]
	adds	r0, #1
	ldr	r1, [sp, #0x28]
	adds	r0, r1, r0
	ldrb	r0, [r0]
	ldr	r3, [sp, #8]
	cmp	r0, r3
	bne	.L080A2BDA
	movs	r0, #0xf6
	lsls	r0, r0, #1
	add	r0, ip
	strb	r5, [r0]
	ldr	r0, [pc, #0xa4]
	add	r0, ip
	strb	r3, [r0]
	ldrb	r1, [r2]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	movs	r1, #0xf
	ands	r0, r1
	ldr	r3, [sp, #0x14]
	orrs	r0, r3
	strb	r0, [r2]
	ldr	r3, [pc, #0x8c]
	add	r3, ip
	ldrb	r1, [r3]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	ldr	r7, [sp, #0x2c]
	orrs	r0, r7
	strb	r0, [r3]
	adds	r2, #4
	movs	r0, #4
	add	ip, r0
	add	sl, r0
	adds	r6, #4
	ldr	r1, [sp, #4]
	adds	r1, #1
	str	r1, [sp, #4]
.L080A2BDA:
	adds	r4, #2
	adds	r5, #1
	cmp	r5, #0x10
	ble	.L080A2B74
	movs	r0, #0xf0
	lsls	r0, r0, #1
	add	r0, r8
	movs	r3, #0
	ldrsh	r2, [r0, r3]
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r2, r0
	beq	.L080A2C9C
	movs	r0, #0xf4
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r4, [sp, #0x18]
	movs	r7, #0
	ldrsh	r1, [r4, r7]
	movs	r3, #0
	ldrsh	r0, [r0, r3]
	cmp	r1, r0
	bne	.L080A2C9C
	movs	r0, #0xf5
	lsls	r0, r0, #1
	add	r0, r8
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	ldr	r7, [sp, #8]
	cmp	r7, r0
	bne	.L080A2C9C
	movs	r0, #0xf3
	lsls	r0, r0, #1
	add	r0, r8
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	cmp	r2, r0
	bne	.L080A2C4C
	movs	r1, #0xf6
	lsls	r1, r1, #1
	add	r1, sl
	movs	r0, #0x11
	strb	r0, [r1]
	ldrb	r1, [r6]
	subs	r0, #0x21
	ands	r0, r1
	movs	r1, #2
	b	.L080A2C5E
	.word	0x01E50000
	.word	0x448B0000
	.word	0x01ED0810
	.word	0x01EF0000
	.byte	0x00
	.byte	0x00
.L080A2C4C:
	movs	r1, #0xf6
	lsls	r1, r1, #1
	add	r1, sl
	movs	r0, #0x12
	strb	r0, [r1]
	ldrb	r1, [r6]
	subs	r0, #0x22
	ands	r0, r1
	movs	r1, #3
.L080A2C5E:
	orrs	r0, r1
	strb	r0, [r6]
	ldr	r0, [pc, #0x70]
	add	r0, sl
	mov	r2, sp
	ldrb	r2, [r2, #8]
	strb	r2, [r0]
	mov	r3, sb
	lsls	r2, r3, #4
	ldrb	r1, [r6]
	movs	r0, #0xf
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r6]
	ldr	r3, [pc, #0x5c]
	add	r3, sl
	ldr	r1, [sp]
	movs	r4, #0xf
	ands	r1, r4
	ldrb	r2, [r3]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	movs	r7, #4
	add	sl, r7
	adds	r6, #4
	ldr	r0, [sp, #4]
	adds	r0, #1
	str	r0, [sp, #4]
.L080A2C9C:
	ldr	r1, [sp, #0x20]
	mov	sb, r1
	cmp	r1, #6
	ble	.L080A2CB4
	movs	r2, #0
	mov	sb, r2
	ldr	r3, [sp, #0x24]
	adds	r3, #7
	str	r3, [sp, #0x24]
	ldr	r4, [sp]
	adds	r4, #1
	str	r4, [sp]
.L080A2CB4:
	ldr	r7, [sp, #0x1c]
	lsls	r0, r7, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #8]
	cmp	r0, #0x1e
	bhi	.L080A2CC2
	b	.L080A2B08
.L080A2CC2:
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000001ED
	.word	0x000001EF
	.size func_080A2A74, .-func_080A2A74

@ ------------------------------------------------------------
@ func_080A2CDC  @ ROM 0x0A2CDC  (738 bytes, 348 ins)  [Stan: func_080A32A4 @ 080A32A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A2CDC
	.type func_080A2CDC, %function
func_080A2CDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	adds	r6, r0, #0
	add	r1, sp, #8
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0x14]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x1c]
	strb	r2, [r1, #0x18]
	add	r5, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r5, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	add	r1, sp, #0x3c
	str	r0, [sp, #0x3c]
	strh	r0, [r1, #4]
	movs	r0, #0x88
	lsls	r0, r0, #1
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r4, #0x8a
	lsls	r4, r4, #1
	adds	r0, r6, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x44
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x44
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r5, #0
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	add	r1, sp, #8
	movs	r3, #0x92
	lsls	r3, r3, #1
	adds	r0, r6, r3
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	add	r2, sp, #8
	movs	r7, #0xf2
	lsls	r7, r7, #1
	adds	r0, r6, r7
	ldrb	r1, [r0]
	lsls	r0, r1, #4
	adds	r0, r0, r1
	lsls	r0, r0, #1
	adds	r0, #0x10
	strh	r0, [r2]
	ldr	r1, [pc, #0x1a8]
	adds	r0, r6, r1
	ldrb	r1, [r0]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #0x30
	strh	r0, [r2, #2]
	movs	r2, #0xd2
	lsls	r2, r2, #1
	adds	r0, r6, r2
	ldr	r1, [r0, #4]
	bl	func_08007D54
	add	r1, sp, #8
	strh	r0, [r1, #6]
	movs	r3, #0xd6
	lsls	r3, r3, #1
	adds	r0, r6, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	add	r1, sp, #8
	strh	r0, [r1, #4]
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	adds	r0, r1, #0
	strb	r2, [r0, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x24]
	adds	r1, r0, #0
	movs	r2, #0
	mov	sl, r5
	mov	sb, r4
	cmp	r1, #0
	beq	.L080A2DDA
	ldrh	r2, [r5, #4]
.L080A2DDA:
	adds	r0, r3, #0
	add	r3, sp, #8
	bl	func_0805E6E0
	adds	r4, r6, #0
	adds	r4, #0xe0
	str	r4, [sp, #0x64]
	add	r7, sp, #8
	movs	r5, #0xf6
	lsls	r5, r5, #1
	adds	r4, r6, r5
	movs	r0, #9
	mov	r8, r0
.L080A2DF4:
	movs	r1, #0
	ldrsb	r1, [r4, r1]
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	beq	.L080A2EC6
	ldrb	r1, [r4, #2]
	lsls	r1, r1, #0x1c
	lsrs	r1, r1, #0x1c
	ldr	r0, [sp, #0x64]
	bl	func_0805E5A4
	ldr	r2, [sp, #0x64]
	ldr	r1, [r2]
	ldr	r3, [r1]
	ldrh	r2, [r2, #0xc]
	adds	r0, r6, #0
	adds	r0, #0xe4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x44
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sb
	mov	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	mov	r1, sl
	mov	r0, sb
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r3, r5}
	stm	r1!, {r3, r5}
	add	r1, sp, #8
	adds	r0, r6, #0
	adds	r0, #0xf4
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldr	r0, [r0]
	str	r0, [r1]
	ldrb	r1, [r4, #2]
	lsrs	r1, r1, #4
	lsls	r0, r1, #4
	adds	r0, r0, r1
	lsls	r0, r0, #1
	adds	r0, #0xa
	strh	r0, [r7]
	ldrb	r1, [r4, #3]
	lsls	r1, r1, #0x1c
	lsrs	r1, r1, #0x1c
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #0x2a
	strh	r0, [r7, #2]
	movs	r1, #0xca
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldrb	r2, [r4, #2]
	lsls	r2, r2, #0x1c
	lsrs	r2, r2, #0x1b
	movs	r3, #0xb6
	lsls	r3, r3, #1
	adds	r1, r6, r3
	adds	r1, r1, r2
	ldrh	r1, [r1]
	adds	r1, r1, r0
	strh	r1, [r7, #6]
	movs	r5, #0xce
	lsls	r5, r5, #1
	adds	r0, r6, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	strh	r0, [r7, #4]
	movs	r1, #1
	movs	r0, #1
	strh	r0, [r7, #8]
	strb	r1, [r7, #0x18]
	adds	r0, r6, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x24]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080A2EBE
	mov	r0, sl
	ldrh	r2, [r0, #4]
.L080A2EBE:
	adds	r0, r3, #0
	add	r3, sp, #8
	bl	func_0805E6E0
.L080A2EC6:
	adds	r4, #4
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r8, r1
	mov	r2, r8
	cmp	r2, #0
	bge	.L080A2DF4
	movs	r3, #0xf0
	lsls	r3, r3, #1
	adds	r0, r6, r3
	ldrh	r0, [r0]
	adds	r0, #1
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0xc8
	ble	.L080A2EEA
	movs	r3, #0xc8
.L080A2EEA:
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	movs	r0, #3
	str	r0, [sp]
	movs	r4, #0
	str	r4, [sp, #4]
	adds	r0, r6, #0
	movs	r1, #0x11
	movs	r2, #1
	bl	func_081FBB00
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0x41
	movs	r2, #2
	movs	r3, #0xa
	mov	r8, r8
	mov	r8, r8
	movs	r5, #0xf1
	lsls	r5, r5, #1
	adds	r0, r6, r5
	movs	r7, #0
	ldrsh	r3, [r0, r7]
	adds	r3, #0xb
	str	r4, [sp]
	adds	r0, r6, #0
	movs	r1, #0x80
	movs	r2, #2
	bl	func_080A3050
	movs	r5, #0xa
.L080A2F28:
	movs	r0, #0
	cmp	r4, #0
	bne	.L080A2F38
	movs	r0, #1
	b	.L080A2F3E
	.word	0x01E50000
	.byte	0x00
	.byte	0x00
.L080A2F38:
	cmp	r4, #6
	bne	.L080A2F3E
	movs	r0, #2
.L080A2F3E:
	adds	r3, r4, #0
	adds	r3, #0xf
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #0x15
	bl	func_080A3050
	adds	r5, #0x22
	adds	r4, #1
	cmp	r4, #6
	ble	.L080A2F28
	movs	r2, #0
.L080A2F58:
	movs	r5, #0
	lsls	r1, r2, #3
	adds	r0, r2, #1
	mov	sb, r0
	subs	r1, r1, r2
	movs	r7, #2
	lsls	r0, r2, #2
	adds	r0, r0, r2
	lsls	r0, r0, #2
	mov	r8, r0
	movs	r2, #0xda
	lsls	r2, r2, #1
	adds	r1, r1, r2
	adds	r4, r1, r6
.L080A2F74:
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080A2F9E
	movs	r1, #0
	cmp	r5, #0
	bne	.L080A2F84
	movs	r1, #1
	b	.L080A2F8A
.L080A2F84:
	cmp	r5, #6
	bne	.L080A2F8A
	movs	r1, #2
.L080A2F8A:
	ldrb	r3, [r4]
	movs	r0, #2
	str	r0, [sp]
	str	r1, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r7, #0
	mov	r2, r8
	adds	r2, #0x2a
	bl	func_080A2FC0
.L080A2F9E:
	adds	r4, #1
	adds	r7, #0x22
	adds	r5, #1
	cmp	r5, #6
	ble	.L080A2F74
	mov	r2, sb
	cmp	r2, #5
	ble	.L080A2F58
	add	sp, #0x68
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A2CDC, .-func_080A2CDC

@ ------------------------------------------------------------
@ func_080A2FC0  @ ROM 0x0A2FC0  (142 bytes, 68 ins)  [Stan: func_080A3588 @ 080A3588]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A2FC0
	.type func_080A2FC0, %function
func_080A2FC0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	mov	sl, r0
	adds	r7, r1, #0
	mov	sb, r2
	adds	r6, r3, #0
	ldr	r4, [sp, #0x24]
	movs	r0, #0
	mov	r8, r0
	cmp	r4, #1
	ble	.L080A2FF6
	subs	r4, #1
	movs	r5, #0xa
	cmp	r4, #1
	ble	.L080A2FF2
.L080A2FE6:
	lsls	r0, r5, #2
	adds	r0, r0, r5
	lsls	r5, r0, #1
	subs	r4, #1
	cmp	r4, #1
	bgt	.L080A2FE6
.L080A2FF2:
	adds	r4, r5, #0
	b	.L080A303A
.L080A2FF6:
	movs	r4, #1
.L080A2FF8:
	cmp	r4, #1
	bne	.L080A3000
	movs	r0, #1
	mov	r8, r0
.L080A3000:
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D0680
	adds	r5, r0, #0
	cmp	r5, #0
	bne	.L080A3014
	mov	r0, r8
	cmp	r0, #0
	beq	.L080A3028
.L080A3014:
	ldr	r0, [sp, #0x28]
	str	r0, [sp]
	mov	r0, sl
	adds	r1, r7, #0
	mov	r2, sb
	adds	r3, r5, #0
	bl	func_080A3050
	movs	r0, #1
	mov	r8, r0
.L080A3028:
	adds	r7, #0x10
	adds	r0, r5, #0
	muls	r0, r4, r0
	subs	r6, r6, r0
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0680
	adds	r4, r0, #0
.L080A303A:
	cmp	r4, #0
	bgt	.L080A2FF8
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A2FC0, .-func_080A2FC0

@ ------------------------------------------------------------
@ func_080A3050  @ ROM 0x0A3050  (300 bytes, 143 ins)  [Stan: func_080A3618 @ 080A3618]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3050
	.type func_080A3050, %function
func_080A3050:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x5c
	adds	r7, r0, #0
	mov	r8, r1
	mov	sb, r2
	adds	r5, r3, #0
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
	add	r1, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r1, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	adds	r4, r7, #0
	adds	r4, #0xb0
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0805E5A4
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	adds	r0, r7, #0
	adds	r0, #0xb4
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
	adds	r0, r6, #0
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	mov	r1, sp
	adds	r0, r7, #0
	adds	r0, #0xc4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r0, sp
	mov	r3, r8
	strh	r3, [r0]
	mov	r4, sb
	strh	r4, [r0, #2]
	movs	r1, #0xba
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r2, sp
	lsls	r5, r5, #1
	movs	r3, #0xa0
	lsls	r3, r3, #1
	adds	r1, r7, r3
	adds	r1, r1, r5
	ldrh	r1, [r1]
	adds	r1, r1, r0
	strh	r1, [r2, #6]
	ldr	r4, [sp, #0x78]
	cmp	r4, #1
	beq	.L080A312E
	cmp	r4, #1
	bgt	.L080A311E
	cmp	r4, #0
	beq	.L080A3126
	b	.L080A3146
.L080A311E:
	ldr	r0, [sp, #0x78]
	cmp	r0, #2
	beq	.L080A3136
	b	.L080A3146
.L080A3126:
	movs	r1, #0xbe
	lsls	r1, r1, #1
	adds	r0, r7, r1
	b	.L080A313C
.L080A312E:
	movs	r2, #0xc2
	lsls	r2, r2, #1
	adds	r0, r7, r2
	b	.L080A313C
.L080A3136:
	movs	r3, #0xc6
	lsls	r3, r3, #1
	adds	r0, r7, r3
.L080A313C:
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
.L080A3146:
	mov	r1, sp
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	mov	r0, sp
	strb	r2, [r0, #0x18]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080A3166
	ldrh	r2, [r6, #4]
.L080A3166:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	add	sp, #0x5c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A3050, .-func_080A3050

@ ------------------------------------------------------------
@ func_080A317C  @ ROM 0x0A317C  (44 bytes, 20 ins)  [Stan: func_080A3744 @ 080A3744]
@   refs: 0x080E76A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A317C
	.type func_080A317C, %function
func_080A317C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0x8a
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080A1C44
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76A8
	.size func_080A317C, .-func_080A317C

@ ------------------------------------------------------------
@ func_080A31AC  @ ROM 0x0A31AC  (52 bytes, 24 ins)  [Stan: func_080A3774 @ 080A3774]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A31AC
	.type func_080A31AC, %function
func_080A31AC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_080A1FE8
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080A31CE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A31CE:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080A31AC, .-func_080A31AC

@ ------------------------------------------------------------
@ func_080A31E0  @ ROM 0x0A31E0  (342 bytes, 155 ins)  [Stan: func_080A37A8 @ 080A37A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A31E0
	.type func_080A31E0, %function
func_080A31E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x40
	mov	sl, r0
	adds	r5, r1, #0
	ldr	r0, [r5, #8]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C6B8
	adds	r1, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bne	.L080A321C
	ldr	r0, [r5, #4]
	movs	r2, #0
	str	r2, [r5, #4]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #0x20]
	str	r0, [sp, #0x24]
	str	r2, [r1]
	mov	r2, sl
	str	r0, [r2]
	b	.L080A3242
.L080A321C:
	ldr	r0, [r5, #8]
	movs	r2, #0x82
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800C874
	mov	r8, r0
	cmp	r0, #0
	bne	.L080A3256
	ldr	r1, [r5, #4]
	str	r0, [r5, #4]
	str	r1, [sp]
	mov	r0, sp
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	mov	r2, r8
	str	r2, [r0]
	mov	r0, sl
	str	r1, [r0]
.L080A3242:
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080A3324
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	b	.L080A3324
.L080A3256:
	add	r7, sp, #4
	adds	r0, r7, #0
	bl	func_080B36C4
	ldr	r0, [r5, #8]
	movs	r3, #0xc8
	str	r3, [sp, #0x30]
	ldrb	r0, [r0, #0x10]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #0x34]
	add	r2, sp, #0x34
	add	r0, sp, #0x30
	cmp	r3, r1
	bls	.L080A327E
	adds	r0, r2, #0
.L080A327E:
	ldr	r0, [r0]
	movs	r1, #0
	mov	sb, r1
	strb	r0, [r7, #0x10]
	mov	r0, r8
	bl	func_0809AC2C
	adds	r6, r0, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L080A329A
	movs	r4, #0xc
.L080A329A:
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r7, r4
	mov	r2, sb
	strb	r2, [r0]
	mov	r0, r8
	bl	func_0809AC60
	strb	r0, [r7, #0x11]
	add	r6, sp, #0x18
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080BC2CC
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_080BC330
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080A32D6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A32D6:
	adds	r0, r6, #0
	bl	func_080BC324
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080A32E8
	mov	r0, r8
	bl	func_0809ACA4
.L080A32E8:
	ldr	r4, [r5, #4]
	adds	r0, r6, #0
	bl	func_080BC324
	strb	r0, [r4, #0xc]
	ldr	r1, [r5, #4]
	mov	r0, sb
	str	r0, [r5, #4]
	str	r1, [sp]
	mov	r2, sp
	str	r2, [sp, #0x38]
	str	r1, [sp, #0x3c]
	adds	r0, r2, #0
	mov	r2, sb
	str	r2, [r0]
	mov	r0, sl
	str	r1, [r0]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080A331C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A331C:
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080BC2F4
.L080A3324:
	mov	r0, sl
	add	sp, #0x40
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A31E0, .-func_080A31E0

@ ------------------------------------------------------------
@ func_080A3338  @ ROM 0x0A3338  (248 bytes, 84 ins)  [Stan: func_080A3900 @ 080A3900]
@   refs: 0x080A3368
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3338
	.type func_080A3338, %function
func_080A3338:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x1c
	mov	sb, r0
	adds	r5, r1, #0
	add	r1, sp, #0xc
	movs	r0, #2
	str	r0, [sp, #0xc]
	movs	r0, #0x12
	strb	r0, [r1, #4]
	ldr	r0, [r5, #0xc]
	subs	r0, #0x24
	adds	r4, r1, #0
	cmp	r0, #6
	bhi	.L080A33A0
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A3368
	.word	0x080A3384
	.word	0x080A3388
	.word	0x080A338C
	.word	0x080A3390
	.word	0x080A3394
	.word	0x080A3398
	.word	0x080A339C
	.word	0xE00A2000
	.word	0xE0082002
	.word	0xE0062003
	.word	0xE0042004
	.word	0xE0022005
	.word	0xE0002006
	.word	0x90032001
.L080A33A0:
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x8c]
	adds	r0, r0, r1
	ldr	r1, [r5, #0xc]
	bl	func_080A0368
	adds	r6, r0, #0
	movs	r1, #2
	bl	func_0809E0C0
	movs	r1, #0
	mov	r8, r1
	strb	r0, [r4, #4]
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_080B3618
	add	r7, sp, #8
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_080B3670
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080A33DE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A33DE:
	mov	r0, sp
	bl	func_080B36AC
	adds	r4, r0, #0
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x18
	adds	r0, r6, #0
	movs	r1, #2
	adds	r2, r4, #0
	bl	func_0809E134
	ldr	r0, [r5, #4]
	strb	r4, [r0, #0xc]
	ldr	r4, [r5, #8]
	mov	r0, sp
	bl	func_080B36B8
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08011478
	ldr	r0, [r5, #4]
	mov	r1, r8
	str	r1, [r5, #4]
	str	r7, [sp, #0x14]
	str	r0, [sp, #0x18]
	str	r1, [sp, #8]
	mov	r1, sb
	str	r0, [r1]
	mov	r0, sp
	movs	r1, #2
	bl	func_080B3640
	mov	r0, sb
	add	sp, #0x1c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001CD4
	.size func_080A3338, .-func_080A3338

@ ------------------------------------------------------------
@ func_080A3434  @ ROM 0x0A3434  (248 bytes, 84 ins)  [Stan: func_080A39FC @ 080A39FC]
@   refs: 0x080A3464
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3434
	.type func_080A3434, %function
func_080A3434:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x1c
	mov	sb, r0
	adds	r5, r1, #0
	add	r1, sp, #0xc
	movs	r0, #4
	str	r0, [sp, #0xc]
	movs	r0, #0x12
	strb	r0, [r1, #4]
	ldr	r0, [r5, #0xc]
	subs	r0, #0x24
	adds	r4, r1, #0
	cmp	r0, #6
	bhi	.L080A349C
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A3464
	.word	0x080A3480
	.word	0x080A3484
	.word	0x080A3488
	.word	0x080A348C
	.word	0x080A3490
	.word	0x080A3494
	.word	0x080A3498
	.word	0xE00A2000
	.word	0xE0082002
	.word	0xE0062003
	.word	0xE0042004
	.word	0xE0022005
	.word	0xE0002006
	.word	0x90032001
.L080A349C:
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x8c]
	adds	r0, r0, r1
	ldr	r1, [r5, #0xc]
	bl	func_080A0368
	adds	r6, r0, #0
	movs	r1, #0
	bl	func_0809E0C0
	movs	r1, #0
	mov	r8, r1
	strb	r0, [r4, #4]
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_080C0748
	add	r7, sp, #8
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_080C07BC
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080A34DA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A34DA:
	mov	r0, sp
	bl	func_080C07A0
	adds	r4, r0, #0
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x18
	adds	r0, r6, #0
	movs	r1, #0
	adds	r2, r4, #0
	bl	func_0809E134
	ldr	r0, [r5, #4]
	strb	r4, [r0, #0xc]
	ldr	r4, [r5, #8]
	mov	r0, sp
	bl	func_080C07AC
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08011444
	ldr	r0, [r5, #4]
	mov	r1, r8
	str	r1, [r5, #4]
	str	r7, [sp, #0x14]
	str	r0, [sp, #0x18]
	str	r1, [sp, #8]
	mov	r1, sb
	str	r0, [r1]
	mov	r0, sp
	movs	r1, #2
	bl	func_080C0770
	mov	r0, sb
	add	sp, #0x1c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001CD4
	.size func_080A3434, .-func_080A3434

@ ------------------------------------------------------------
@ func_080A3530  @ ROM 0x0A3530  (248 bytes, 84 ins)  [Stan: func_080A3AF8 @ 080A3AF8]
@   refs: 0x080A3560
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3530
	.type func_080A3530, %function
func_080A3530:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x1c
	mov	sb, r0
	adds	r5, r1, #0
	add	r1, sp, #0xc
	movs	r0, #3
	str	r0, [sp, #0xc]
	movs	r0, #0xf
	strb	r0, [r1, #4]
	ldr	r0, [r5, #0xc]
	subs	r0, #0x24
	adds	r4, r1, #0
	cmp	r0, #6
	bhi	.L080A3598
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080A3560
	.word	0x080A357C
	.word	0x080A3580
	.word	0x080A3584
	.word	0x080A3588
	.word	0x080A358C
	.word	0x080A3590
	.word	0x080A3594
	.word	0xE00A2000
	.word	0xE0082002
	.word	0xE0062003
	.word	0xE0042004
	.word	0xE0022005
	.word	0xE0002006
	.word	0x90032001
.L080A3598:
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x8c]
	adds	r0, r0, r1
	ldr	r1, [r5, #0xc]
	bl	func_080A0368
	adds	r6, r0, #0
	movs	r1, #1
	bl	func_0809E0C0
	movs	r1, #0
	mov	r8, r1
	strb	r0, [r4, #4]
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_080C78CC
	add	r7, sp, #8
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_080C7940
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080A35D6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A35D6:
	mov	r0, sp
	bl	func_080C7924
	adds	r4, r0, #0
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x18
	adds	r0, r6, #0
	movs	r1, #1
	adds	r2, r4, #0
	bl	func_0809E134
	ldr	r0, [r5, #4]
	strb	r4, [r0, #0xc]
	ldr	r4, [r5, #8]
	mov	r0, sp
	bl	func_080C7930
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080114A8
	ldr	r0, [r5, #4]
	mov	r1, r8
	str	r1, [r5, #4]
	str	r7, [sp, #0x14]
	str	r0, [sp, #0x18]
	str	r1, [sp, #8]
	mov	r1, sb
	str	r0, [r1]
	mov	r0, sp
	movs	r1, #2
	bl	func_080C78F4
	mov	r0, sb
	add	sp, #0x1c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001CD4
	.size func_080A3530, .-func_080A3530

@ ------------------------------------------------------------
@ func_080A362C  @ ROM 0x0A362C  (42 bytes, 19 ins)  [Stan: func_080A3BF4 @ 080A3BF4]
@   refs: 0x080E76B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A362C
	.type func_080A362C, %function
func_080A362C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080A3648
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A3648:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E76B8
	.word	0x4C05B530
	.word	0x680D6004
	.word	0x600C2400
	.word	0x60826045
	.word	0xBC3060C3
	.word	0x4708BC02
	.word	0x080E76B8
	.size func_080A362C, .-func_080A362C

@ ------------------------------------------------------------
@ func_080A3678  @ ROM 0x0A3678  (42 bytes, 19 ins)  [Stan: func_080A3C40 @ 080A3C40]
@   refs: 0x080E76C8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3678
	.type func_080A3678, %function
func_080A3678:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080A3694
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A3694:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E76C8
	.word	0x4C05B530
	.word	0x680D6004
	.word	0x600C2400
	.word	0x60826045
	.word	0xBC3060C3
	.word	0x4708BC02
	.word	0x080E76C8
	.size func_080A3678, .-func_080A3678

@ ------------------------------------------------------------
@ func_080A36C4  @ ROM 0x0A36C4  (42 bytes, 19 ins)  [Stan: func_080A3C8C @ 080A3C8C]
@   refs: 0x080E76D8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A36C4
	.type func_080A36C4, %function
func_080A36C4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x24]
	str	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080A36E0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080A36E0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E76D8
	.word	0x4C05B530
	.word	0x680D6004
	.word	0x600C2400
	.word	0x60826045
	.word	0xBC3060C3
	.word	0x4708BC02
	.word	0x080E76D8
	.word	0x4B05B510
	.word	0x680C6003
	.word	0x600B2300
	.word	0x60826044
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x080E76E8
	.size func_080A36C4, .-func_080A36C4

@ ------------------------------------------------------------
@ func_080A372C  @ ROM 0x0A372C  (380 bytes, 23 ins)  [Stan: func_080A3CF4 @ 080A3CF4]
@   refs: 0x080A374C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A372C
	.type func_080A372C, %function
func_080A372C:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r5, r1, #0
	movs	r1, #0
	ldr	r0, [r5, #0xc]
	cmp	r0, #5
	bhi	.L080A3794
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A374C
	.word	0x080A3764
	.word	0x080A376C
	.word	0x080A3774
	.word	0x080A377C
	.word	0x080A3784
	.word	0x080A378C
	.word	0xE0194900
	.word	0x08104958
	.word	0xE0154900
	.word	0x08104960
	.word	0xE0114900
	.word	0x08104968
	.word	0xE00D4900
	.word	0x08104970
	.word	0xE0094900
	.word	0x08104978
	.word	0xE0054900
	.word	0x08104980
.L080A3794:
	ldr	r0, [r5, #4]
	str	r1, [r5, #4]
	str	r0, [r6]
	b	.L080A389E
	.word	0x22004668
	.word	0xFC6EF763
	.word	0x4669A802
	.word	0xFC98F763
	.word	0x29009902
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF02F2103
	.word	0x68E8FC87
	.word	0xD85B2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x080A37D4
	.word	0x080A37EC
	.word	0x080A37F6
	.word	0x080A3806
	.word	0x080A3816
	.word	0x080A383A
	.word	0x080A3860
	.word	0x301468A8
	.word	0xFA28F766
	.word	0x68A8E016
	.word	0x00C921BE
	.word	0x7C291840
	.word	0xFDD6F769
	.word	0x68A8E00E
	.word	0x00C921BE
	.word	0x7C291840
	.word	0xFDE2F769
	.word	0x68A8E006
	.word	0x00C92182
	.word	0x7C291840
	.word	0xF828F769
	.word	0x2C001C04
	.word	0x4668D031
	.word	0xFC74F763
	.word	0x1C201C01
	.word	0xFA20F7F7
	.word	0x68A8E029
	.word	0x18404907
	.word	0xFDFCF7FC
	.word	0x2C001C04
	.word	0x4668D021
	.word	0xFC64F763
	.word	0x1C201C01
	.word	0xFE80F7FA
	.word	0x0000E019
	.word	0x00001CD4
	.word	0x480568AC
	.word	0x46681824
	.word	0xFC56F763
	.word	0x1C201C01
	.word	0xF88AF76B
	.word	0x0000E00B
	.word	0x00001BD8
	.word	0x20006869
	.word	0x60316068
	.word	0x21024668
	.word	0xFC10F763
	.word	0x6869E007
	.word	0x60682000
	.word	0x46686031
	.word	0xF7632102
	.byte	0x07
	.byte	0xFC
.L080A389E:
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x9E04B570
	.word	0x60044C05
	.word	0x2400680D
	.word	0x6045600C
	.word	0x60C36082
	.word	0xBC707406
	.word	0x4708BC02
	.word	0x080E76F8
	.size func_080A372C, .-func_080A372C

@ ------------------------------------------------------------
@ func_080A38C8  @ ROM 0x0A38C8  (176 bytes, 85 ins)  [Stan: func_080A3E90 @ 080A3E90]
@   refs: 0x081049BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A38C8
	.type func_080A38C8, %function
func_080A38C8:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r0, r1, #0
	adds	r4, r2, #0
	bl	func_080A3FE0
	str	r0, [sp, #4]
	cmp	r0, #7
	bne	.L080A38E2
	movs	r0, #0
	str	r0, [sp]
	b	.L080A3966
.L080A38E2:
	movs	r1, #3
	ldrh	r0, [r4]
	lsls	r2, r0, #0x1b
	lsrs	r0, r2, #3
	movs	r3, #0xfa
	lsls	r3, r3, #0x18
	adds	r0, r0, r3
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080A38FA
	movs	r1, #0
	b	.L080A391C
.L080A38FA:
	lsrs	r0, r2, #3
	movs	r3, #0xf7
	lsls	r3, r3, #0x18
	adds	r0, r0, r3
	lsrs	r0, r0, #0x18
	cmp	r0, #7
	bhi	.L080A390C
	movs	r1, #1
	b	.L080A391C
.L080A390C:
	lsrs	r0, r2, #3
	movs	r2, #0xef
	lsls	r2, r2, #0x18
	adds	r0, r0, r2
	lsrs	r0, r0, #0x18
	cmp	r0, #2
	bhi	.L080A391C
	movs	r1, #2
.L080A391C:
	ldr	r2, [pc, #0x58]
	lsls	r1, r1, #1
	ldr	r0, [sp, #4]
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r1, r2
	ldrh	r0, [r1]
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #0x12
	lsrs	r1, r1, #0x10
	ldr	r2, [pc, #0x48]
	ldr	r0, [sp]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp]
	movs	r4, #0
	bl	func_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #4]
	cmp	r1, #6
	bgt	.L080A3956
	cmp	r1, #0
	blt	.L080A3956
	movs	r1, #6
	bl	func_080D0688
	adds	r4, r0, #5
.L080A3956:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #0x11
	ldr	r2, [pc, #0x20]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp]
.L080A3966:
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r5]
	str	r1, [r5, #4]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r2}
	bx	r2
	.word	0x081049BC
	.word	0xFFFF0000
	.word	0x0000FFFF
	.size func_080A38C8, .-func_080A38C8

@ ------------------------------------------------------------
@ func_080A3984  @ ROM 0x0A3984  (1626 bytes, 419 ins)  [Stan: func_080A3F4C @ 080A3F4C]
@   refs: 0x080A3BC8, 0x08104994, 0x0810499C, 0x081049F4, 0x08104A18, 0x08104A1A, 0x08104A21, 0x08104A28 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3984
	.type func_080A3984, %function
func_080A3984:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa4
	str	r0, [sp, #0x90]
	str	r1, [sp, #0x94]
	mov	sb, r3
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x98]
	movs	r7, #0
	mov	r5, sp
	ldr	r0, [pc, #0x6c]
	str	r0, [sp]
	movs	r4, #0
	strh	r7, [r5, #4]
	add	r0, sp, #8
	bl	func_0800EFCC
	strb	r4, [r5, #0xc]
	strb	r4, [r5, #0xd]
	movs	r0, #0x3b
	str	r0, [sp, #0x10]
	strb	r4, [r5, #0x14]
	movs	r6, #0
	bl	func_080D099C
	asrs	r0, r0, #8
	movs	r1, #0x64
	bl	func_080D0688
	movs	r4, #0
	movs	r3, #0
	ldr	r1, [pc, #0x48]
	lsls	r0, r0, #0x18
	asrs	r5, r0, #0x18
	ldr	r2, [sp, #0x94]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	adds	r1, r0, r1
.L080A39D8:
	ldrb	r2, [r1]
	movs	r0, #0
	ldrsb	r0, [r1, r0]
	cmp	r0, #0
	ble	.L080A39F2
	lsls	r0, r4, #0x18
	asrs	r0, r0, #0x18
	adds	r0, r0, r2
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r5, r0
	blt	.L080A3A18
.L080A39F2:
	adds	r1, #1
	adds	r3, #1
	cmp	r3, #4
	ble	.L080A39D8
.L080A39FA:
	movs	r5, #0
	movs	r2, #0
	lsls	r0, r6, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #2
	beq	.L080A3A2C
	cmp	r0, #2
	bgt	.L080A3A1E
	cmp	r0, #1
	beq	.L080A3A28
	b	.L080A3A3E
	.word	0x08104994
	.word	0x081049F4
.L080A3A18:
	lsls	r0, r3, #0x18
	lsrs	r6, r0, #0x18
	b	.L080A39FA
.L080A3A1E:
	cmp	r0, #3
	beq	.L080A3A32
	cmp	r0, #4
	beq	.L080A3A38
	b	.L080A3A3E
.L080A3A28:
	movs	r2, #3
	b	.L080A3A42
.L080A3A2C:
	movs	r5, #4
	movs	r2, #7
	b	.L080A3A42
.L080A3A32:
	movs	r5, #8
	movs	r2, #0x34
	b	.L080A3A42
.L080A3A38:
	movs	r5, #0x35
	movs	r2, #0x3a
	b	.L080A3A42
.L080A3A3E:
	movs	r7, #1
	rsbs	r7, r7, #0
.L080A3A42:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r7, r0
	bne	.L080A3A4C
	b	.L080A3ED4
.L080A3A4C:
	movs	r3, #0
	mov	sl, r3
	movs	r7, #0
	movs	r4, #0
	mov	r8, r4
	movs	r1, #0
	mov	r0, sp
	adds	r0, #0x18
	str	r0, [sp, #0xa0]
	mov	r3, sp
	adds	r3, #0x48
	str	r3, [sp, #0x9c]
	adds	r2, #1
	mov	ip, r2
	adds	r4, r0, #0
	movs	r2, #0
.L080A3A6C:
	adds	r0, r4, r1
	strb	r2, [r0]
	adds	r0, r3, r1
	strb	r2, [r0]
	adds	r1, #1
	cmp	r1, #0x2c
	ble	.L080A3A6C
	adds	r4, r5, #0
	cmp	r4, ip
	bge	.L080A3B44
	mov	r1, sb
	ldrb	r0, [r1, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r5, r0, #0x1e
	lsls	r3, r4, #5
.L080A3A8A:
	cmp	r5, #1
	beq	.L080A3AAC
	cmp	r5, #1
	bgt	.L080A3A98
	cmp	r5, #0
	beq	.L080A3AA2
	b	.L080A3ACA
.L080A3A98:
	cmp	r5, #2
	beq	.L080A3AB8
	cmp	r5, #3
	beq	.L080A3AC4
	b	.L080A3ACA
.L080A3AA2:
	ldr	r2, [pc, #4]
	b	.L080A3AC6
	.word	0x4A1A0000
	.byte	0x10
	.byte	0x08
.L080A3AAC:
	ldr	r0, [pc, #4]
	adds	r0, r0, r3
	mov	r8, r0
	b	.L080A3ACA
	.word	0x08104A21
.L080A3AB8:
	ldr	r1, [pc, #4]
	adds	r1, r1, r3
	mov	r8, r1
	b	.L080A3ACA
	.word	0x08104A28
.L080A3AC4:
	ldr	r2, [pc, #0x58]
.L080A3AC6:
	adds	r2, r2, r3
	mov	r8, r2
.L080A3ACA:
	ldr	r0, [sp, #0x94]
	add	r0, r8
	ldrb	r2, [r0]
	movs	r1, #0
	ldrsb	r1, [r0, r1]
	adds	r6, r0, #0
	cmp	r1, #0
	beq	.L080A3B3C
	cmp	r1, #0
	bge	.L080A3AE4
	rsbs	r0, r1, #0
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
.L080A3AE4:
	lsls	r0, r2, #0x18
	movs	r1, #0xff
	lsls	r1, r1, #0x18
	adds	r0, r0, r1
	lsrs	r2, r0, #0x18
	ldr	r0, [sp, #0x98]
	cmp	r0, #6
	beq	.L080A3AF8
	cmp	r2, #7
	bne	.L080A3AFA
.L080A3AF8:
	ldr	r2, [sp, #0x98]
.L080A3AFA:
	lsls	r0, r2, #0x18
	asrs	r0, r0, #0x18
	ldr	r1, [sp, #0x98]
	cmp	r1, r0
	bne	.L080A3B3C
	movs	r0, #0
	ldrsb	r0, [r6, r0]
	cmp	r0, #0
	ble	.L080A3B24
	lsls	r0, r7, #0x18
	asrs	r0, r0, #0x18
	ldr	r2, [sp, #0x9c]
	adds	r1, r2, r0
	strb	r4, [r1]
	adds	r0, #1
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	b	.L080A3B3C
	.word	0x4A2F0000
	.byte	0x10
	.byte	0x08
.L080A3B24:
	cmp	r0, #0
	bge	.L080A3B3C
	mov	r1, sl
	lsls	r0, r1, #0x18
	asrs	r0, r0, #0x18
	ldr	r2, [sp, #0xa0]
	adds	r1, r2, r0
	strb	r4, [r1]
	adds	r0, #1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	mov	sl, r0
.L080A3B3C:
	adds	r3, #0x20
	adds	r4, #1
	cmp	r4, ip
	blt	.L080A3A8A
.L080A3B44:
	cmp	r7, #0
	bne	.L080A3B50
	mov	r3, sl
	cmp	r3, #0
	bne	.L080A3B50
	b	.L080A3E8E
.L080A3B50:
	lsls	r0, r7, #0x18
	cmp	r0, #0
	ble	.L080A3B76
	mov	r4, sl
	lsls	r0, r4, #0x18
	cmp	r0, #0
	ble	.L080A3B76
	bl	func_080D099C
	asrs	r0, r0, #8
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r0, #0x45
	bgt	.L080A3B74
	movs	r0, #0
	mov	sl, r0
	b	.L080A3B76
.L080A3B74:
	movs	r7, #0
.L080A3B76:
	lsls	r0, r7, #0x18
	asrs	r1, r0, #0x18
	mov	r2, sl
	lsls	r0, r2, #0x18
	asrs	r0, r0, #0x18
	cmp	r1, r0
	ble	.L080A3B8C
	adds	r7, r1, #0
	ldr	r3, [sp, #0x9c]
	mov	r8, r3
	b	.L080A3B92
.L080A3B8C:
	adds	r7, r0, #0
	ldr	r4, [sp, #0xa0]
	mov	r8, r4
.L080A3B92:
	cmp	r7, #1
	ble	.L080A3BA6
	bl	func_080D099C
	asrs	r0, r0, #8
	adds	r1, r7, #0
	bl	func_080D0688
	adds	r7, r0, #0
	b	.L080A3BA8
.L080A3BA6:
	movs	r7, #0
.L080A3BA8:
	mov	r1, r8
	adds	r0, r1, r7
	movs	r7, #0
	ldrsb	r7, [r0, r7]
	subs	r0, r7, #2
	cmp	r0, #0x38
	bls	.L080A3BB8
	b	.L080A3E92
.L080A3BB8:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A3BC8
	.word	0x080A3CAC
	.word	0x080A3CC0
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3E92
	.word	0x080A3CD4
	.word	0x080A3D68
	.word	0x080A3D92
	.word	0x080A3DA4
	.word	0x080A3E08
	.word	0x080A3E72
	.word	0x018020B2
	.word	0x21024448
	.word	0xFDCEF7F8
	.word	0xD1002800
	.word	0xE0E6E0E9
	.word	0x018020B2
	.word	0x21034448
	.word	0xFDC4F7F8
	.word	0xD1002800
	.word	0xE0DCE0DF
	.word	0x018020B2
	.word	0x21354448
	.word	0xFDBAF7F8
	.word	0xD0002800
	.word	0xA91EE0D3
	.word	0x8A4A8008
	.word	0x4010481B
	.word	0x7CCA8248
	.word	0x42402011
	.word	0x74C84010
	.word	0x327A466A
	.word	0xA8222300
	.word	0x38028003
	.word	0xDAFB4290
	.word	0x25002600
	.word	0x44484813
	.word	0x42867800
	.word	0x1C0CDA1B
	.word	0x44484811
	.word	0x1C2A1C21
	.word	0xFB40F7F6
	.word	0x287A8820
	.word	0x287AD005
	.word	0x2881DB09
	.word	0x2880DC07
	.word	0x7CE1DB05
	.word	0x40082010
	.word	0xD0002800
	.word	0x35013601
	.word	0x44484805
	.word	0x42857800
	.word	0x2E02DBE4
	.word	0xE09CDD00
	.word	0x0000E099
	.word	0xFFFFF000
	.word	0x00002C1A
	.word	0x00002214
	.word	0x018020B2
	.word	0x21364448
	.word	0xFD70F7F8
	.word	0xD0002800
	.word	0x464AE089
	.word	0x06C07C90
	.word	0x23F808C0
	.word	0x18C0061B
	.word	0x280B0E00
	.word	0xE080D900
	.word	0x20B2E07D
	.word	0x44480180
	.word	0xF7F82137
	.word	0x2800FD5B
	.word	0xE074D077
	.word	0x018020B2
	.word	0x21384448
	.word	0xFD52F7F8
	.word	0xD16C2800
	.word	0x464C2500
	.word	0x1C203454
	.word	0xF767213D
	.word	0x0600F9A1
	.word	0xD0042800
	.word	0x213D1C20
	.word	0xF9A8F767
	.word	0x1C201C05
	.word	0xF767213E
	.word	0x0600F995
	.word	0xD0042800
	.word	0x213E1C20
	.word	0xF99CF767
	.word	0x1C20182D
	.word	0xF767213F
	.word	0x0600F989
	.word	0xD0042800
	.word	0x213F1C20
	.word	0xF990F767
	.word	0x2DC7182D
	.word	0xE042D845
	.word	0x01AD25B2
	.word	0x1C28444D
	.word	0xF7F82139
	.word	0x2800FD1F
	.word	0x1C28D139
	.word	0xF7F82135
	.word	0x4241FD19
	.word	0x0FCC4301
	.word	0x21361C28
	.word	0xFD12F7F8
	.word	0xD0002800
	.word	0x1C283401
	.word	0xF7F82137
	.word	0x2800FD0B
	.word	0x1C60D002
	.word	0x0E040600
	.word	0x21381C28
	.word	0xFD02F7F8
	.word	0xD0022800
	.word	0x06001C60
	.word	0x1C280E04
	.word	0xF7F8213A
	.word	0x2800FCF9
	.word	0x1C60D002
	.word	0x0E040600
	.word	0xD8102C04
	.word	0x20B2E00D
	.word	0x44480180
	.word	0xF7F8213A
	.word	0x2800FCEB
	.word	0x4648D105
	.word	0xF82EF76D
	.word	0x28000600
	.byte	0x01
	.byte	0xD1
.L080A3E8E:
	movs	r7, #1
	rsbs	r7, r7, #0
.L080A3E92:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r7, r0
	beq	.L080A3ED4
	cmp	r7, #7
	bgt	.L080A3EFC
	cmp	r7, #2
	beq	.L080A3EE0
	add	r4, sp, #0x8c
	ldr	r1, [pc, #0x34]
	lsls	r0, r7, #2
	adds	r0, r0, r1
	ldr	r5, [r0]
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800DF30
	ldrb	r1, [r4]
	ldr	r0, [sp, #0xa0]
	bl	func_0800F020
	ldr	r0, [sp, #0x18]
	str	r0, [sp, #8]
	mov	r4, sp
	adds	r4, #0x8d
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF38
	str	r0, [sp]
.L080A3ED4:
	mov	r1, sp
	movs	r0, #0
	strh	r0, [r1, #4]
	b	.L080A3F84
	.word	0x0810499C
.L080A3EE0:
	mov	r1, sp
	movs	r4, #0
	movs	r0, #1
	strb	r0, [r1, #0xc]
	movs	r0, #0xb2
	lsls	r0, r0, #6
	add	r0, sb
	movs	r1, #2
	bl	func_0809C8B4
	str	r0, [sp]
	mov	r0, sp
	strh	r4, [r0, #4]
	b	.L080A3F84
.L080A3EFC:
	mov	r2, sp
	ldr	r1, [pc, #0x38]
	lsls	r0, r7, #5
	adds	r0, r0, r1
	ldrb	r1, [r0]
	strh	r1, [r2, #4]
	ldrb	r1, [r0, #1]
	mov	r0, sp
	ldrh	r0, [r0, #4]
	subs	r6, r1, r0
	cmp	r6, #0
	ble	.L080A3F2A
	bl	func_080D099C
	mov	r5, sp
	mov	r4, sp
	asrs	r0, r0, #8
	adds	r1, r6, #1
	bl	func_080D0688
	ldrh	r1, [r4, #4]
	adds	r1, r1, r0
	strh	r1, [r5, #4]
.L080A3F2A:
	movs	r1, #0xa2
	mov	r0, sp
	ldrh	r0, [r0, #4]
	cmp	r0, #0x19
	bhi	.L080A3F3C
	movs	r1, #0xa0
	b	.L080A3F42
	.word	0x08104A18
.L080A3F3C:
	cmp	r0, #0x31
	bhi	.L080A3F42
	movs	r1, #0xa1
.L080A3F42:
	add	r4, sp, #0x1c
	adds	r0, r4, #0
	bl	func_0800DC88
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x1d
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x1e
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	ldr	r0, [sp, #0xa0]
	bl	func_0800EFE4
	ldr	r0, [sp, #0x18]
	str	r0, [sp, #8]
	movs	r0, #0xb2
	lsls	r0, r0, #6
	add	r0, sb
	adds	r1, r7, #0
	bl	func_0809C8B4
	str	r0, [sp]
	cmp	r7, #0x34
	ble	.L080A3F84
	mov	r1, sp
	movs	r0, #1
	strb	r0, [r1, #0xd]
	str	r7, [sp, #0x10]
.L080A3F84:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r7, r0
	beq	.L080A3FC0
	movs	r4, #0xb2
	lsls	r4, r4, #6
	add	r4, sb
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0809C85C
	movs	r5, #0
	cmp	r0, #0
	bne	.L080A3FA2
	movs	r5, #1
.L080A3FA2:
	mov	r0, sp
	ldrh	r2, [r0, #4]
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0809C7D0
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r5, #0
	bne	.L080A3FC0
	cmp	r0, #0
	beq	.L080A3FC0
	mov	r1, sp
	movs	r0, #1
	strb	r0, [r1, #0x14]
.L080A3FC0:
	ldr	r1, [sp, #0x90]
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [sp, #0x90]
	add	sp, #0xa4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A3984, .-func_080A3984

@ ------------------------------------------------------------
@ func_080A3FE0  @ ROM 0x0A3FE0  (166 bytes, 79 ins)  [Stan: func_080A45A8 @ 080A45A8]
@   refs: 0x08105184
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A3FE0
	.type func_080A3FE0, %function
func_080A3FE0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r2, r0, #0
	movs	r0, #7
	mov	r8, r0
	ldrb	r1, [r2, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r2, #2]
	ldr	r3, [pc, #0x74]
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080A4004
	adds	r0, #7
.L080A4004:
	asrs	r5, r0, #3
	ldrb	r1, [r2, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r2, #4]
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080A401C
	adds	r0, #7
.L080A401C:
	asrs	r3, r0, #3
	movs	r4, #0
	ldrh	r0, [r2]
	ldr	r6, [pc, #0x48]
	lsls	r0, r0, #0x16
	lsrs	r7, r0, #0x16
	adds	r2, r6, #0
	mov	ip, r2
	movs	r1, #0
.L080A402E:
	ldr	r0, [r2]
	cmp	r7, r0
	bne	.L080A4070
	adds	r0, r6, #4
	adds	r0, r1, r0
	ldr	r0, [r0]
	cmp	r5, r0
	blt	.L080A4070
	mov	r0, ip
	adds	r0, #0xc
	adds	r0, r1, r0
	ldr	r0, [r0]
	cmp	r5, r0
	bgt	.L080A4070
	mov	r0, ip
	adds	r0, #8
	adds	r0, r1, r0
	ldr	r0, [r0]
	cmp	r3, r0
	blt	.L080A4070
	mov	r0, ip
	adds	r0, #0x10
	adds	r0, r1, r0
	ldr	r0, [r0]
	cmp	r3, r0
	bgt	.L080A4070
	ldr	r2, [r2, #0x14]
	mov	r8, r2
	b	.L080A407A
	.word	0x000003FF
	.word	0x08105184
.L080A4070:
	adds	r2, #0x18
	adds	r1, #0x18
	adds	r4, #1
	cmp	r4, #7
	ble	.L080A402E
.L080A407A:
	mov	r0, r8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A3FE0, .-func_080A3FE0

@ ------------------------------------------------------------
@ func_080A4088  @ ROM 0x0A4088  (70 bytes, 31 ins)  [Stan: func_080A4650 @ 080A4650]
@   refs: 0x08105250
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A4088
	.type func_080A4088, %function
func_080A4088:
	push	{r4, lr}
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r4, [pc, #0x2c]
	lsls	r3, r3, #2
	lsls	r2, r2, #4
	adds	r3, r3, r2
	adds	r3, r3, r4
	ldr	r3, [r3]
	lsls	r2, r0, #4
	subs	r2, r2, r0
	lsls	r2, r2, #2
	adds	r2, r2, r1
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	movs	r0, #0
	ldrh	r1, [r3]
	ldr	r4, [pc, #0x14]
.L080A40B0:
	cmp	r1, r4
	beq	.L080A40C8
	cmp	r1, r2
	bhi	.L080A40C8
	ldrb	r0, [r3, #2]
	adds	r3, #4
	ldrh	r1, [r3]
	b	.L080A40B0
	.word	0x08105250
	.word	0x0000FFFF
.L080A40C8:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080A4088, .-func_080A4088

@ ------------------------------------------------------------
@ func_080A40D0  @ ROM 0x0A40D0  (16 bytes, 8 ins)  [Stan: GetMapData @ 080A4698]
@   refs: 0x08105A24
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A40D0
	.type func_080A40D0, %function
func_080A40D0:
	adds	r1, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	bx	lr
	movs	r0, r0
	.word	0x08105A24
	.size func_080A40D0, .-func_080A40D0

@ ------------------------------------------------------------
@ func_080A40E4  @ ROM 0x0A40E4  (144 bytes, 67 ins)  [Stan: func_080A46AC @ 080A46AC]
@   refs: 0x080E7708
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A40E4
	.type func_080A40E4, %function
func_080A40E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r5, r2, #0
	mov	r8, r3
	ldr	r0, [sp, #0x20]
	mov	sb, r0
	ldr	r0, [pc, #0x78]
	str	r0, [r6, #0x24]
	adds	r4, r6, #0
	stm	r4!, {r7}
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	movs	r1, #0
	movs	r2, #0
	strh	r0, [r6, #0xc]
	mov	r0, sp
	strb	r1, [r0]
	str	r2, [r6, #0x10]
	mov	r2, sb
	cmp	r2, #0x10
	bhi	.L080A413C
	adds	r0, r6, #0
	adds	r0, #0x14
	mov	r1, sp
	ldrb	r1, [r1]
	bl	func_080D323C
	mov	r0, sb
	str	r0, [r6, #0x10]
.L080A413C:
	movs	r5, #0
	cmp	r5, sb
	bhs	.L080A4164
	adds	r4, r6, #0
	adds	r4, #0x14
.L080A4146:
	ldr	r0, [r7]
	mov	r2, r8
	adds	r2, #4
	mov	r8, r2
	subs	r2, #4
	ldm	r2!, {r1}
	ldr	r2, [r0, #0x48]
	adds	r0, r7, #0
	bl	func_080D30CC
	strb	r0, [r4]
	adds	r4, #1
	adds	r5, #1
	cmp	r5, sb
	blo	.L080A4146
.L080A4164:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7708
	.size func_080A40E4, .-func_080A40E4

@ ------------------------------------------------------------
@ func_080A4178  @ ROM 0x0A4178  (110 bytes, 50 ins)  [Stan: func_080A4740 @ 080A4740]
@   refs: 0x080E7708
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A4178
	.type func_080A4178, %function
func_080A4178:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	mov	r8, r2
	mov	sb, r3
	ldr	r0, [pc, #0x5c]
	str	r0, [r5, #0x24]
	adds	r4, r5, #0
	stm	r4!, {r6}
	adds	r0, r4, #0
	bl	func_0800787C
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	movs	r1, #0
	movs	r2, #0
	strh	r0, [r5, #0xc]
	movs	r4, #1
	mov	r0, sp
	strb	r1, [r0]
	str	r2, [r5, #0x10]
	adds	r0, r5, #0
	adds	r0, #0x14
	mov	r1, sp
	ldrb	r1, [r1]
	movs	r2, #1
	bl	func_080D323C
	str	r4, [r5, #0x10]
	ldr	r0, [r6]
	ldr	r2, [r0, #0x48]
	adds	r0, r6, #0
	mov	r1, sb
	bl	func_080D30CC
	strb	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7708
	.size func_080A4178, .-func_080A4178

@ ------------------------------------------------------------
@ func_080A41EC  @ ROM 0x0A41EC  (82 bytes, 37 ins)  [Stan: func_080A47B4 @ 080A47B4]
@   refs: 0x080E7708
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A41EC
	.type func_080A41EC, %function
func_080A41EC:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x4c]
	str	r0, [r5, #0x24]
	movs	r6, #0
	ldr	r0, [r5, #0x10]
	cmp	r6, r0
	bhs	.L080A4218
	adds	r4, r5, #0
	adds	r4, #0x14
.L080A4202:
	ldr	r0, [r5]
	ldr	r2, [r0]
	ldrb	r1, [r4]
	ldr	r2, [r2, #0x4c]
	bl	func_080D30CC
	adds	r4, #1
	adds	r6, #1
	ldr	r0, [r5, #0x10]
	cmp	r6, r0
	blo	.L080A4202
.L080A4218:
	adds	r4, r5, #4
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080A4238
	adds	r0, r5, #0
	bl	func_08000608
.L080A4238:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E7708
	.size func_080A41EC, .-func_080A41EC

@ ------------------------------------------------------------
@ func_080A4244  @ ROM 0x0A4244  (310 bytes, 147 ins)  [Stan: func_080A480C @ 080A480C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A4244
	.type func_080A4244, %function
func_080A4244:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r5, r1, #0
	ldr	r6, [r2]
	movs	r4, #0
	cmp	r6, #0
	beq	.L080A425C
	ldrh	r4, [r2, #4]
.L080A425C:
	cmp	r4, #0
	bne	.L080A4262
	b	.L080A436A
.L080A4262:
	adds	r0, #4
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	mov	r0, sp
	adds	r1, r6, #0
	adds	r3, r4, #0
	bl	func_08008F14
	mov	sb, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080A42A4
	cmp	r1, #0
	beq	.L080A4296
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A4296:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080A436A
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080A42A4:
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
	bhs	.L080A42BE
	adds	r0, r2, #0
.L080A42BE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080A42DE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080A42DA
	mov	r0, r8
	bl	func_080D3378
.L080A42DA:
	ldr	r1, [r5]
	b	.L080A42E2
.L080A42DE:
	movs	r0, #0
	mov	r8, r0
.L080A42E2:
	adds	r4, r0, #0
	str	r4, [sp, #0x18]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080A4306
.L080A42EE:
	cmp	r3, #0
	beq	.L080A42FE
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A42FE:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080A42EE
.L080A4306:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L080A4322
	cmp	r4, #0
	beq	.L080A431E
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A431E:
	adds	r4, #0x10
	b	.L080A4344
.L080A4322:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080A4342
.L080A432A:
	cmp	r2, #0
	beq	.L080A433A
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A433A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080A432A
.L080A4342:
	adds	r4, r2, #0
.L080A4344:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080A4354
.L080A434E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080A434E
.L080A4354:
	cmp	r1, #0
	beq	.L080A435E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080A435E:
	ldr	r0, [sp, #0x18]
	add	r0, r8
	ldr	r1, [sp, #0x18]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080A436A:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A4244, .-func_080A4244

@ ------------------------------------------------------------
@ func_080A437C  @ ROM 0x0A437C  (92 bytes, 45 ins)  [Stan: func_080A4944 @ 080A4944]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A437C
	.type func_080A437C, %function
func_080A437C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	mov	sl, r2
	ldr	r3, [r1]
	movs	r2, #0
	cmp	r3, #0
	beq	.L080A4396
	ldrh	r2, [r1, #4]
.L080A4396:
	cmp	r2, #0
	beq	.L080A43CA
	ldr	r1, [r0]
	mov	r8, r1
	lsrs	r2, r2, #5
	mov	sb, r2
	adds	r6, r3, #0
	movs	r7, #0
	cmp	r7, sb
	bhs	.L080A43CA
	adds	r5, r0, #0
	adds	r5, #0x14
.L080A43AE:
	mov	r1, r8
	ldr	r0, [r1]
	ldrb	r2, [r5]
	ldr	r4, [r0, #0x54]
	mov	r0, r8
	adds	r1, r6, #0
	mov	r3, sl
	bl	func_080D30D4
	adds	r5, #1
	adds	r7, #1
	adds	r6, #0x20
	cmp	r7, sb
	blo	.L080A43AE
.L080A43CA:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A437C, .-func_080A437C

@ ------------------------------------------------------------
@ func_080A43D8  @ ROM 0x0A43D8  (92 bytes, 44 ins)  [Stan: func_080A49A0 @ 080A49A0]
@   refs: 0x080E5C5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A43D8
	.type func_080A43D8, %function
func_080A43D8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	adds	r1, r3, #0
	ldr	r2, [sp, #0x1c]
	ldr	r3, [sp, #0x20]
	ldr	r4, [sp, #0x24]
	add	r0, sp, #0x28
	ldrb	r0, [r0]
	mov	r8, r0
	str	r4, [sp]
	adds	r0, r7, #0
	bl	func_080A40E4
	ldr	r0, [pc, #0x34]
	str	r0, [r7, #0x24]
	adds	r0, r7, #0
	adds	r0, #0x28
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_0805E568
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x3d
	mov	r1, r8
	strb	r1, [r0]
	adds	r0, #1
	strb	r2, [r0]
	adds	r0, r7, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5C5C
	.size func_080A43D8, .-func_080A43D8

@ ------------------------------------------------------------
@ func_080A4438  @ ROM 0x0A4438  (72 bytes, 34 ins)  [Stan: func_080A4A00 @ 080A4A00]
@   refs: 0x080E5C5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A4438
	.type func_080A4438, %function
func_080A4438:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	adds	r1, r3, #0
	ldr	r2, [sp, #0x14]
	ldr	r3, [sp, #0x18]
	add	r0, sp, #0x1c
	ldrb	r6, [r0]
	adds	r0, r7, #0
	bl	func_080A4178
	ldr	r0, [pc, #0x2c]
	str	r0, [r7, #0x24]
	adds	r0, r7, #0
	adds	r0, #0x28
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_0805E568
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x3d
	strb	r6, [r0]
	adds	r0, #1
	strb	r2, [r0]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5C5C
	.word	0xB085B570
	.word	0x1C0D1C04
	.word	0x68A11C16
	.word	0x43084248
	.word	0xDB012800
	.word	0xE0112000
	.word	0x1C2289A1
	.word	0x980A3210
	.word	0x980B9000
	.word	0x980C9001
	.word	0x91039002
	.word	0x1C289204
	.word	0x1C1A1C31
	.word	0x4C039B09
	.word	0xFE0AF02E
	.word	0xBC70B005
	.word	0x4708BC02
	.word	0x030004DC
	.size func_080A4438, .-func_080A4438

@ ------------------------------------------------------------
@ func_080A44CC  @ ROM 0x0A44CC  (206 bytes, 100 ins)  [Stan: func_080A4A94 @ 080A4A94]
@   refs: 0x080E7714, 0x080E773C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A44CC
	.type func_080A44CC, %function
func_080A44CC:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x90
	ldr	r0, [pc, #0xc4]
	str	r0, [r1]
	movs	r0, #0x8d
	lsls	r0, r0, #2
	str	r0, [r4]
	movs	r0, #0x42
	str	r0, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r0, [r4, #0xc]
	subs	r1, #0x68
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	str	r0, [r4, #0x2c]
	adds	r1, #6
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	strb	r0, [r1, #1]
	strb	r0, [r1, #2]
	adds	r1, #4
	strb	r0, [r1]
	adds	r2, r4, #0
	adds	r2, #0x5c
	str	r0, [r4, #0x5c]
	str	r0, [r2, #4]
	ldr	r1, [pc, #0x4c]
	str	r1, [r2, #8]
	adds	r1, r4, #0
	adds	r1, #0x8c
	str	r0, [r1]
	movs	r5, #0
	adds	r6, r4, #0
	adds	r6, #0x1c
.L080A4562:
	movs	r0, #0xf0
	lsls	r0, r0, #1
	bl	func_080005E4
	stm	r6!, {r0}
	adds	r5, #1
	cmp	r5, #2
	bls	.L080A4562
	movs	r5, #0
	adds	r6, r4, #0
	adds	r6, #0x10
.L080A4578:
	movs	r0, #0xf2
	lsls	r0, r0, #7
	bl	func_080005E4
	stm	r6!, {r0}
	adds	r5, #1
	cmp	r5, #2
	bls	.L080A4578
	movs	r0, #0xf2
	lsls	r0, r0, #8
	bl	func_080005E4
	str	r0, [r4, #0x2c]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7714
	.word	0x080E773C
	.size func_080A44CC, .-func_080A44CC

@ ------------------------------------------------------------
@ func_080A45A4  @ ROM 0x0A45A4  (122 bytes, 56 ins)  [Stan: func_080A4B6C @ 080A4B6C]
@   refs: 0x080E7714
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A45A4
	.type func_080A45A4, %function
func_080A45A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r6, r0, #0
	mov	sb, r1
	adds	r1, r6, #0
	adds	r1, #0x90
	ldr	r0, [pc, #0x68]
	str	r0, [r1]
	ldr	r0, [r6, #0x2c]
	cmp	r0, #0
	beq	.L080A45C2
	bl	func_08000614
.L080A45C2:
	movs	r5, #0
	adds	r7, r6, #0
	adds	r7, #0x1c
	movs	r0, #0x5c
	adds	r0, r0, r6
	mov	r8, r0
	adds	r4, r6, #0
	adds	r4, #0x10
.L080A45D2:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080A45DC
	bl	func_08000614
.L080A45DC:
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #2
	bls	.L080A45D2
	movs	r5, #0
	adds	r4, r7, #0
.L080A45E8:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080A45F2
	bl	func_08000614
.L080A45F2:
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #2
	bls	.L080A45E8
	mov	r0, r8
	movs	r1, #2
	bl	func_080098B4
	movs	r0, #1
	mov	r1, sb
	ands	r0, r1
	cmp	r0, #0
	beq	.L080A4612
	adds	r0, r6, #0
	bl	func_08000608
.L080A4612:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E7714
	.size func_080A45A4, .-func_080A45A4

@ ------------------------------------------------------------
@ func_080A4624  @ ROM 0x0A4624  (858 bytes, 39 ins)  [Stan: func_080A4BEC @ 080A4BEC]
@   refs: 0x080A4670
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A4624
	.type func_080A4624, %function
func_080A4624:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	adds	r3, r2, #0
	adds	r3, #0x8c
	ldr	r0, [r3]
	cmp	r0, #0
	beq	.L080A4658
	adds	r1, r2, #0
	adds	r1, #0x84
	ldr	r0, [r2, #8]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r2, #8]
	adds	r1, r2, #0
	adds	r1, #0x88
	ldr	r0, [r2, #0xc]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r2, #0xc]
	ldr	r0, [r3]
	subs	r0, #1
	str	r0, [r3]
	adds	r1, r2, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080A4658:
	ldr	r0, [r2, #4]
	cmp	r0, #0x3f
	bls	.L080A4660
	b	.L080A4978
.L080A4660:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A4670
	.word	0x080A4910
	.word	0x080A4940
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A48B0
	.word	0x080A48E0
	.word	0x080A4870
	.word	0x080A4890
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4770
	.word	0x080A47D0
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4850
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4978
	.word	0x080A4830
	.word	0x080A4978
	.word	0x080A4910
	.word	0x080A4910
	.word	0x33401C13
	.word	0x78984913
	.word	0x24003001
	.word	0x25FF7098
	.word	0x0E000600
	.word	0x42888909
	.word	0x709CD302
	.word	0x70582001
	.word	0x33441C13
	.word	0x7898490C
	.word	0x70983001
	.word	0x89094028
	.word	0xD3024288
	.word	0x2001709C
	.word	0x32487058
	.word	0x78904907
	.word	0x70903001
	.word	0x89094028
	.word	0xD2004288
	.word	0x7094E0DC
	.word	0x0000E0D8
	.word	0x08106CD4
	.word	0x08106CE0
	.word	0x08106CEC
	.word	0x33401C13
	.word	0x78984913
	.word	0x24003001
	.word	0x25FF7098
	.word	0x0E000600
	.word	0x42888909
	.word	0x709CD302
	.word	0x70582001
	.word	0x33441C13
	.word	0x7898490C
	.word	0x70983001
	.word	0x89094028
	.word	0xD3024288
	.word	0x2001709C
	.word	0x32487058
	.word	0x78904907
	.word	0x70903001
	.word	0x89094028
	.word	0xD2004288
	.word	0x7094E0AC
	.word	0x0000E0A8
	.word	0x08106CF8
	.word	0x08106D04
	.word	0x08106D10
	.word	0x49063250
	.word	0x30017890
	.word	0x06007090
	.word	0x89090E00
	.word	0xD2004288
	.word	0x2000E098
	.word	0xE0937090
	.word	0x08106D40
	.word	0x49063254
	.word	0x30017890
	.word	0x06007090
	.word	0x89090E00
	.word	0xD2004288
	.word	0x2000E088
	.word	0xE0837090
	.word	0x08106D28
	.word	0x4906324C
	.word	0x30017890
	.word	0x06007090
	.word	0x89090E00
	.word	0xD3794288
	.word	0x70902000
	.word	0x0000E074
	.word	0x08106D1C
	.word	0x4906324C
	.word	0x30017890
	.word	0x06007090
	.word	0x89090E00
	.word	0xD3694288
	.word	0x70902000
	.word	0x0000E064
	.word	0x08106D34
	.word	0x33381C13
	.word	0x78984908
	.word	0x25003001
	.word	0x24FF7098
	.word	0x0E000600
	.word	0x42888909
	.word	0x709DD302
	.word	0x70582001
	.word	0x4902323C
	.word	0x0000E046
	.word	0x08106CA4
	.word	0x08106CB0
	.word	0x33381C13
	.word	0x78984908
	.word	0x25003001
	.word	0x24FF7098
	.word	0x0E000600
	.word	0x42888909
	.word	0x709DD302
	.word	0x70582001
	.word	0x4902323C
	.word	0x0000E02E
	.word	0x08106CBC
	.word	0x08106CC8
	.word	0x33301C13
	.word	0x78984908
	.word	0x25003001
	.word	0x24FF7098
	.word	0x0E000600
	.word	0x42888909
	.word	0x709DD302
	.word	0x70582001
	.word	0x49023234
	.word	0x0000E016
	.word	0x08106C5C
	.word	0x08106C74
	.word	0x33301C13
	.word	0x7898490E
	.word	0x25003001
	.word	0x24FF7098
	.word	0x0E000600
	.word	0x42888909
	.word	0x709DD302
	.word	0x70582001
	.word	0x49083234
	.word	0x30017890
	.word	0x40207090
	.word	0x42888909
	.word	0x7095D302
	.word	0x70502001
.L080A4978:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x08106C68
	.word	0x08106C80
	.size func_080A4624, .-func_080A4624

@ ------------------------------------------------------------
@ func_080A4988  @ ROM 0x0A4988  (1820 bytes, 343 ins)  [Stan: func_080A4F50 @ 080A4F50]
@   refs: 0x080A4C50, 0x08106ED0, 0x08106EDC, 0x08106EE8, 0x08106EF4, 0x08106F00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A4988
	.type func_080A4988, %function
func_080A4988:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	adds	r6, r0, #0
	mov	sl, r1
	str	r2, [sp, #0x1c]
	str	r3, [sp, #0x20]
	adds	r4, r6, #0
	adds	r4, #0x29
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080A49A8
	b	.L080A4AFA
.L080A49A8:
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	movs	r2, #0xa
	ldrsh	r1, [r6, r2]
	mov	ip, r1
	movs	r3, #0xe
	ldrsh	r7, [r6, r3]
	ldrh	r0, [r0, #0x20]
	str	r0, [sp, #0x24]
	mov	r0, ip
	cmp	r1, #0
	bge	.L080A49C4
	adds	r0, #7
.L080A49C4:
	asrs	r1, r0, #3
	adds	r0, r7, #0
	cmp	r7, #0
	bge	.L080A49CE
	adds	r0, r7, #7
.L080A49CE:
	asrs	r0, r0, #3
	ldr	r5, [sp, #0x24]
	muls	r0, r5, r0
	adds	r1, r1, r0
	str	r1, [sp, #0x28]
	movs	r0, #0
	str	r0, [sp, #0x2c]
	str	r4, [sp, #0x38]
	adds	r1, r6, #0
	adds	r1, #0x10
	str	r1, [sp, #0x34]
	adds	r2, r6, #0
	adds	r2, #0x80
	str	r2, [sp, #0x48]
	ldr	r3, [sp, #0x20]
	ldr	r3, [r3, #8]
	str	r3, [sp, #0x40]
	adds	r4, r6, #0
	adds	r4, #0x5c
	str	r4, [sp, #0x44]
	mov	r5, sp
	str	r5, [sp, #0x30]
	movs	r0, #0x68
	adds	r0, r0, r6
	mov	r8, r0
	movs	r1, #0
	str	r1, [sp, #0x4c]
.L080A4A04:
	ldr	r2, [sp, #0x2c]
	lsls	r4, r2, #2
	ldr	r3, [sp, #0x34]
	adds	r0, r3, r4
	ldr	r5, [r0]
	cmp	r5, #0
	beq	.L080A4AC8
	ldr	r0, [pc, #0xa0]
	adds	r0, r4, r0
	ldr	r0, [r0]
	str	r0, [sp, #0x50]
	ldr	r0, [pc, #0x9c]
	adds	r0, r4, r0
	ldr	r2, [r0]
	ldr	r0, [pc, #0x98]
	adds	r0, r4, r0
	ldr	r0, [r0]
	mov	sb, r0
	lsls	r1, r0, #8
	movs	r3, #0xf8
	lsls	r3, r3, #5
	adds	r0, r3, #0
	ands	r1, r0
	movs	r0, #0x40
	orrs	r1, r0
	orrs	r2, r1
	ldr	r0, [sp, #0x30]
	strh	r2, [r0]
	ldr	r1, [sp, #0x50]
	movs	r0, #0xfc
	lsls	r0, r0, #0x18
	adds	r3, r1, r0
	ldr	r1, [sp, #0x1c]
	adds	r3, r1, r3
	strh	r2, [r3]
	ldr	r0, [pc, #0x74]
	adds	r0, r4, r0
	ldr	r1, [r0]
	mov	r2, sp
	mov	r0, ip
	cmp	r0, #0
	bge	.L080A4A5A
	adds	r0, #7
.L080A4A5A:
	asrs	r0, r0, #3
	lsls	r0, r0, #3
	mov	r3, ip
	subs	r0, r3, r0
	strh	r0, [r2]
	movs	r2, #0xfc
	lsls	r2, r2, #0x18
	adds	r1, r1, r2
	ldr	r3, [sp, #0x1c]
	adds	r1, r3, r1
	strh	r0, [r1]
	ldr	r0, [pc, #0x50]
	adds	r0, r4, r0
	ldr	r0, [r0]
	mov	r2, sp
	adds	r1, r7, #0
	cmp	r7, #0
	bge	.L080A4A80
	adds	r1, r7, #7
.L080A4A80:
	asrs	r1, r1, #3
	lsls	r1, r1, #3
	subs	r1, r7, r1
	strh	r1, [r2]
	movs	r4, #0xfc
	lsls	r4, r4, #0x18
	adds	r0, r0, r4
	ldr	r2, [sp, #0x1c]
	adds	r0, r2, r0
	strh	r1, [r0]
	ldr	r3, [sp, #0x28]
	lsls	r0, r3, #1
	adds	r0, r5, r0
	mov	r4, r8
	str	r0, [r4]
	adds	r1, r6, #0
	adds	r1, #0x6c
	ldr	r5, [sp, #0x4c]
	adds	r1, r1, r5
	mov	r2, sb
	lsls	r0, r2, #0xb
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r0, r0, r3
	str	r0, [r1]
	b	.L080A4ACC
	.word	0x08106EE8
	.word	0x08106EDC
	.word	0x08106ED0
	.word	0x08106EF4
	.word	0x08106F00
.L080A4AC8:
	mov	r4, r8
	str	r5, [r4]
.L080A4ACC:
	movs	r5, #8
	add	r8, r5
	ldr	r0, [sp, #0x4c]
	adds	r0, #8
	str	r0, [sp, #0x4c]
	ldr	r1, [sp, #0x2c]
	adds	r1, #1
	str	r1, [sp, #0x2c]
	cmp	r1, #2
	bls	.L080A4A04
	movs	r4, #0
	mov	r2, sp
	ldrh	r3, [r2, #0x24]
	ldr	r2, [sp, #0x48]
	strh	r3, [r2]
	ldr	r5, [sp, #0x40]
	ldr	r2, [r5, #0x10]
	ldr	r0, [sp, #0x20]
	ldr	r1, [sp, #0x44]
	bl	func_080D30CC
	ldr	r7, [sp, #0x38]
	strb	r4, [r7]
.L080A4AFA:
	adds	r4, r6, #0
	adds	r4, #0x28
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080A4B18
	adds	r0, r6, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	ldr	r2, [r0, #0x1c]
	adds	r0, r6, #0
	mov	r1, sl
	bl	func_080D30CC
	movs	r0, #0
	strb	r0, [r4]
.L080A4B18:
	adds	r0, r6, #0
	adds	r0, #0x2a
	ldrb	r1, [r0]
	str	r0, [sp, #0x3c]
	cmp	r1, #0
	bne	.L080A4B26
	b	.L080A4C38
.L080A4B26:
	ldr	r1, [r6, #0x24]
	add	r0, sp, #4
	ldr	r2, [pc, #0x30]
	movs	r3, #0xf0
	lsls	r3, r3, #1
	bl	func_08008F14
	add	r0, sp, #4
	mov	r8, r0
	mov	r2, sl
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L080A4B60
	cmp	r1, #0
	beq	.L080A4B52
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A4B52:
	mov	r7, sl
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080A4C32
	.word	0x05000020
.L080A4B60:
	str	r1, [sp, #0x54]
	movs	r0, #1
	str	r0, [sp, #0x18]
	mov	r0, sl
	ldr	r1, [r0]
	ldr	r2, [sp, #0x54]
	subs	r0, r2, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x14]
	add	r2, sp, #0x18
	add	r0, sp, #0x14
	cmp	r4, #1
	bhs	.L080A4B7C
	adds	r0, r2, #0
.L080A4B7C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080A4B9E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080A4B98
	mov	r0, sb
	bl	func_080D3378
.L080A4B98:
	mov	r3, sl
	ldr	r1, [r3]
	b	.L080A4BA2
.L080A4B9E:
	movs	r0, #0
	mov	sb, r0
.L080A4BA2:
	adds	r4, r0, #0
	str	r4, [sp, #0x58]
	adds	r2, r1, #0
	adds	r3, r4, #0
	ldr	r4, [sp, #0x54]
	cmp	r2, r4
	beq	.L080A4BCA
.L080A4BB0:
	cmp	r3, #0
	beq	.L080A4BC0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A4BC0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x54]
	cmp	r2, r5
	bne	.L080A4BB0
.L080A4BCA:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x18]
	cmp	r0, #1
	bne	.L080A4BE6
	cmp	r4, #0
	beq	.L080A4BE2
	adds	r0, r4, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A4BE2:
	adds	r4, #0x10
	b	.L080A4C08
.L080A4BE6:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080A4C06
.L080A4BEE:
	cmp	r2, #0
	beq	.L080A4BFE
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A4BFE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080A4BEE
.L080A4C06:
	adds	r4, r2, #0
.L080A4C08:
	mov	r0, sl
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080A4C1A
.L080A4C14:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080A4C14
.L080A4C1A:
	cmp	r1, #0
	beq	.L080A4C24
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080A4C24:
	ldr	r0, [sp, #0x58]
	add	r0, sb
	ldr	r1, [sp, #0x58]
	mov	r2, sl
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080A4C32:
	movs	r0, #0
	ldr	r3, [sp, #0x3c]
	strb	r0, [r3]
.L080A4C38:
	ldr	r0, [r6, #4]
	cmp	r0, #0x41
	bls	.L080A4C40
	b	.L080A5094
.L080A4C40:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A4C50
	.word	0x080A4F20
	.word	0x080A4FA4
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A4E90
	.word	0x080A4ED8
	.word	0x080A4E78
	.word	0x080A4E84
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A4D58
	.word	0x080A4DDC
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A4E6C
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A505C
	.word	0x080A505C
	.word	0x080A505C
	.word	0x080A505C
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A5094
	.word	0x080A4E60
	.word	0x080A5094
	.word	0x080A4F20
	.word	0x080A4F20
	.word	0x080A505C
	.word	0x080A505C
	.word	0x34401C34
	.word	0x78604D1C
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFBBAF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x34441C34
	.word	0x78604D0F
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFB9EF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x34481C34
	.word	0xE1244D02
	.word	0x08106CD4
	.word	0x08106CE0
	.word	0x08106CEC
	.word	0x34401C34
	.word	0x78604D1C
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFB78F000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x34441C34
	.word	0x78604D0F
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFB5CF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x34481C34
	.word	0xE0E24D02
	.word	0x08106CF8
	.word	0x08106D04
	.word	0x08106D10
	.word	0x34501C34
	.word	0xE0D84D00
	.word	0x08106D40
	.word	0x34541C34
	.word	0xE0D24D00
	.word	0x08106D28
	.word	0x344C1C34
	.word	0xE0CC4D00
	.word	0x08106D1C
	.word	0x344C1C34
	.word	0xE0C64D00
	.word	0x08106D34
	.word	0x34381C34
	.word	0x78604D0E
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFB1EF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x343C1C34
	.word	0xE0A44D01
	.word	0x08106CA4
	.word	0x08106CB0
	.word	0x34381C34
	.word	0x78604D0E
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFAFAF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x343C1C34
	.word	0xE0804D01
	.word	0x08106CBC
	.word	0x08106CC8
	.word	0x31581C31
	.word	0x28007808
	.word	0x3801D016
	.word	0x06007008
	.word	0x28000E00
	.word	0x4903D108
	.word	0x22001C30
	.word	0xF0004653
	.word	0xE009FAD3
	.word	0x08106C8C
	.word	0xD105280A
	.word	0x1C304912
	.word	0x46532201
	.word	0xFAC8F000
	.word	0x34301C34
	.word	0x78604D0F
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFABAF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x34341C34
	.word	0xE0404D02
	.word	0x08106C8C
	.word	0x08106C5C
	.word	0x08106C74
	.word	0x31581C31
	.word	0x28007808
	.word	0x3801D016
	.word	0x06007008
	.word	0x28000E00
	.word	0x4903D108
	.word	0x22001C30
	.word	0xF0004653
	.word	0xE009FA91
	.word	0x08106C94
	.word	0xD105280A
	.word	0x1C30491F
	.word	0x46532201
	.word	0xFA86F000
	.word	0x34301C34
	.word	0x78604D1C
	.word	0xD0152800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFA78F000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D000
	.word	0x34341C34
	.word	0x78604D0F
	.word	0xD0392800
	.word	0x70672700
	.word	0x1C307822
	.word	0x46531C29
	.word	0xFA5CF000
	.word	0x88416868
	.word	0x78202200
	.word	0x70203001
	.word	0x0E000600
	.word	0xD1004288
	.word	0x2A002201
	.word	0x7027D024
	.word	0x0000E022
	.word	0x08106C94
	.word	0x08106C68
	.word	0x08106C80
	.word	0x31581C31
	.word	0x28007808
	.word	0x3801D016
	.word	0x06007008
	.word	0x28000E00
	.word	0x4903D108
	.word	0x22001C30
	.word	0xF0004653
	.word	0xE009FA35
	.word	0x08106C9C
	.word	0xD105280A
	.word	0x1C304906
	.word	0x46532201
	.word	0xFA2AF000
.L080A5094:
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08106C9C
	.size func_080A4988, .-func_080A4988

@ ------------------------------------------------------------
@ func_080A50A8  @ ROM 0x0A50A8  (98 bytes, 48 ins)  [Stan: func_080A5670 @ 080A5670]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A50A8
	.type func_080A50A8, %function
func_080A50A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	mov	r8, r0
	ldrh	r0, [r0, #0x24]
	lsls	r0, r0, #1
	mov	sb, r0
	ldr	r0, [pc, #0x50]
	mov	sl, r0
	movs	r1, #0
.L080A50C0:
	lsls	r2, r1, #3
	mov	r0, r8
	adds	r0, #0xc
	adds	r0, r0, r2
	ldr	r0, [r0]
	adds	r7, r1, #1
	cmp	r0, #0
	beq	.L080A50F4
	adds	r5, r0, #0
	mov	r0, r8
	adds	r0, #0x10
	adds	r0, r0, r2
	ldr	r4, [r0]
	movs	r1, #0xa8
	lsls	r1, r1, #3
	adds	r6, r4, r1
.L080A50E0:
	adds	r0, r5, #0
	adds	r1, r4, #0
	ldr	r2, [pc, #0x28]
	mov	r3, sl
	bl	func_080D0674
	add	r5, sb
	adds	r4, #0x40
	cmp	r4, r6
	bne	.L080A50E0
.L080A50F4:
	adds	r1, r7, #0
	cmp	r1, #2
	bls	.L080A50C0
	movs	r0, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x040000D4
	.word	0x8000001F
	.size func_080A50A8, .-func_080A50A8

@ ------------------------------------------------------------
@ func_080A5114  @ ROM 0x0A5114  (126 bytes, 61 ins)  [Stan: func_080A56DC @ 080A56DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5114
	.type func_080A5114, %function
func_080A5114:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	mov	r8, r0
	adds	r5, r1, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	ldr	r3, [sp, #0x14]
	ldrh	r0, [r5]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	mov	r4, r8
	str	r0, [r4]
	ldrb	r4, [r5, #1]
	lsrs	r4, r4, #2
	ldrh	r0, [r5, #2]
	ldr	r6, [pc, #0x5c]
	ands	r0, r6
	lsls	r0, r0, #6
	orrs	r0, r4
	lsls	r0, r0, #0x10
	mov	r4, r8
	str	r0, [r4, #8]
	ldrb	r4, [r5, #3]
	lsrs	r4, r4, #2
	ldrh	r0, [r5, #4]
	ands	r0, r6
	lsls	r0, r0, #6
	orrs	r0, r4
	lsls	r0, r0, #0x10
	mov	r4, r8
	str	r0, [r4, #0xc]
	mov	r0, r8
	adds	r0, #0x90
	ldr	r0, [r0]
	ldr	r4, [r0, #0x14]
	mov	r0, r8
	bl	func_080D30D4
	ldrb	r0, [r5, #1]
	lsrs	r0, r0, #2
	ldrh	r1, [r5, #2]
	ands	r1, r6
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	ldrb	r0, [r5, #3]
	lsrs	r0, r0, #2
	ldrh	r2, [r5, #4]
	ands	r2, r6
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	mov	r0, r8
	bl	func_080A5398
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_080A5114, .-func_080A5114

@ ------------------------------------------------------------
@ func_080A5198  @ ROM 0x0A5198  (394 bytes, 192 ins)  [Stan: func_080A5760 @ 080A5760]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5198
	.type func_080A5198, %function
func_080A5198:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r4, r0, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #0xc]
	adds	r7, r4, #0
	adds	r7, #0x90
	ldr	r0, [r7]
	ldr	r1, [r0, #0x18]
	adds	r0, r4, #0
	bl	func_080D30C8
	str	r0, [r4, #4]
	bl	func_080A40D0
	adds	r5, r0, #0
	ldr	r0, [r5, #0x1c]
	cmp	r0, #0
	beq	.L080A5252
	ldr	r0, [r5, #0x18]
	cmp	r0, #0
	beq	.L080A5252
	movs	r6, #0
	mov	ip, r7
	adds	r0, r4, #0
	adds	r0, #0x28
	str	r0, [sp, #0x24]
	adds	r1, r4, #0
	adds	r1, #0x30
	str	r1, [sp, #0x28]
	adds	r2, r4, #0
	adds	r2, #0x34
	str	r2, [sp, #0x2c]
	adds	r0, #0x10
	str	r0, [sp, #0x30]
	movs	r1, #0x3c
	adds	r1, r1, r4
	mov	r8, r1
	movs	r2, #0x40
	adds	r2, r2, r4
	mov	sb, r2
	movs	r0, #0x44
	adds	r0, r0, r4
	mov	sl, r0
	adds	r1, r4, #0
	adds	r1, #0x48
	str	r1, [sp, #0x10]
	adds	r2, r4, #0
	adds	r2, #0x4c
	str	r2, [sp, #0x14]
	adds	r0, r4, #0
	adds	r0, #0x50
	str	r0, [sp, #0x18]
	adds	r1, #0xc
	str	r1, [sp, #0x1c]
	adds	r2, #0xc
	str	r2, [sp, #0x20]
	ldrh	r0, [r5, #0x22]
	cmp	r6, r0
	bhs	.L080A52AC
.L080A521A:
	movs	r3, #0
	ldrh	r0, [r5, #0x20]
	adds	r7, r6, #1
	cmp	r3, r0
	bhs	.L080A5248
.L080A5224:
	adds	r1, r6, #0
	muls	r1, r0, r1
	adds	r1, r3, r1
	ldr	r0, [r5, #0x1c]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	ldr	r2, [r4, #0x2c]
	lsls	r1, r1, #2
	adds	r1, r1, r2
	ldr	r2, [r5, #0x18]
	lsls	r0, r0, #2
	adds	r0, r0, r2
	ldr	r0, [r0]
	str	r0, [r1]
	adds	r3, #1
	ldrh	r0, [r5, #0x20]
	cmp	r3, r0
	blo	.L080A5224
.L080A5248:
	adds	r6, r7, #0
	ldrh	r1, [r5, #0x22]
	cmp	r6, r1
	blo	.L080A521A
	b	.L080A52AC
.L080A5252:
	movs	r0, #0
	str	r0, [sp]
	ldr	r1, [r4, #0x2c]
	movs	r0, #0xf2
	lsls	r0, r0, #8
	adds	r2, r1, r0
	mov	r3, sp
	movs	r0, #0x90
	adds	r0, r0, r4
	mov	ip, r0
	adds	r0, r4, #0
	adds	r0, #0x28
	str	r0, [sp, #0x24]
	adds	r0, #8
	str	r0, [sp, #0x28]
	adds	r0, #4
	str	r0, [sp, #0x2c]
	adds	r0, #4
	str	r0, [sp, #0x30]
	movs	r0, #0x3c
	adds	r0, r0, r4
	mov	r8, r0
	movs	r0, #0x40
	adds	r0, r0, r4
	mov	sb, r0
	movs	r0, #0x44
	adds	r0, r0, r4
	mov	sl, r0
	adds	r0, r4, #0
	adds	r0, #0x48
	str	r0, [sp, #0x10]
	adds	r0, #4
	str	r0, [sp, #0x14]
	adds	r0, #4
	str	r0, [sp, #0x18]
	adds	r0, #4
	str	r0, [sp, #0x1c]
	adds	r0, #4
	str	r0, [sp, #0x20]
	cmp	r1, r2
	beq	.L080A52AC
.L080A52A4:
	ldr	r0, [r3]
	stm	r1!, {r0}
	cmp	r1, r2
	bne	.L080A52A4
.L080A52AC:
	mov	r1, ip
	ldr	r0, [r1]
	ldr	r1, [r0, #0x20]
	adds	r0, r4, #0
	bl	func_080D30C8
	adds	r0, r4, #0
	ldr	r1, [sp, #4]
	bl	func_080A574C
	adds	r0, r4, #0
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #0xc]
	bl	func_080A5834
	movs	r0, #0
	movs	r1, #1
	ldr	r2, [sp, #0x24]
	strb	r1, [r2]
	ldr	r1, [sp, #0x28]
	strb	r0, [r1]
	strb	r0, [r1, #1]
	ldr	r2, [sp, #0x2c]
	strb	r0, [r2]
	strb	r0, [r2, #1]
	ldr	r1, [sp, #0x30]
	strb	r0, [r1]
	strb	r0, [r1, #1]
	mov	r2, r8
	strb	r0, [r2]
	strb	r0, [r2, #1]
	mov	r1, sb
	strb	r0, [r1]
	strb	r0, [r1, #1]
	mov	r2, sl
	strb	r0, [r2]
	strb	r0, [r2, #1]
	ldr	r1, [sp, #0x10]
	strb	r0, [r1]
	strb	r0, [r1, #1]
	ldr	r2, [sp, #0x14]
	strb	r0, [r2]
	strb	r0, [r2, #1]
	ldr	r1, [sp, #0x18]
	strb	r0, [r1]
	strb	r0, [r1, #1]
	ldr	r2, [sp, #0x1c]
	strb	r0, [r2]
	strb	r0, [r2, #1]
	ldr	r1, [sp, #0x20]
	strb	r0, [r1]
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A5198, .-func_080A5198

@ ------------------------------------------------------------
@ func_080A5324  @ ROM 0x0A5324  (116 bytes, 57 ins)  [Stan: func_080A58EC @ 080A58EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5324
	.type func_080A5324, %function
func_080A5324:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	adds	r4, r2, #0
	mov	sb, r3
	movs	r0, #0xa
	ldrsh	r5, [r1, r0]
	movs	r3, #0xe
	ldrsh	r2, [r1, r3]
	mov	sl, r2
	adds	r6, r5, #0
	adds	r6, #0x78
	movs	r0, #0x50
	add	r0, sl
	mov	r8, r0
	ldr	r0, [r1, #4]
	bl	func_080A40D0
	ldrh	r1, [r0, #0x20]
	lsls	r1, r1, #3
	ldrh	r0, [r0, #0x22]
	lsls	r0, r0, #3
	subs	r4, r4, r6
	mov	r3, sb
	mov	r6, r8
	subs	r2, r3, r6
	adds	r5, r5, r4
	cmp	r5, #0
	bge	.L080A5368
	movs	r5, #0
	b	.L080A5370
.L080A5368:
	subs	r1, #0xf0
	cmp	r5, r1
	ble	.L080A5370
	adds	r5, r1, #0
.L080A5370:
	mov	r3, sl
	adds	r1, r3, r2
	cmp	r1, #0
	bge	.L080A537C
	movs	r1, #0
	b	.L080A5384
.L080A537C:
	subs	r0, #0xa0
	cmp	r1, r0
	ble	.L080A5384
	adds	r1, r0, #0
.L080A5384:
	strh	r5, [r7]
	strh	r1, [r7, #2]
	adds	r0, r7, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A5324, .-func_080A5324

@ ------------------------------------------------------------
@ func_080A5398  @ ROM 0x0A5398  (92 bytes, 45 ins)  [Stan: func_080A5960 @ 080A5960]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5398
	.type func_080A5398, %function
func_080A5398:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r3, r2, #0
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080A5324
	ldr	r0, [sp]
	str	r0, [sp, #4]
	add	r2, sp, #4
	adds	r3, r2, #0
	movs	r0, #0xa
	ldrsh	r1, [r5, r0]
	movs	r4, #0
	ldrsh	r0, [r2, r4]
	cmp	r1, r0
	beq	.L080A53D0
	adds	r1, r5, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	movs	r1, #0
	ldrsh	r0, [r2, r1]
	lsls	r0, r0, #0x10
	str	r0, [r5, #8]
.L080A53D0:
	movs	r2, #0xe
	ldrsh	r1, [r5, r2]
	movs	r4, #2
	ldrsh	r0, [r3, r4]
	cmp	r1, r0
	beq	.L080A53EC
	adds	r1, r5, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	lsls	r0, r0, #0x10
	str	r0, [r5, #0xc]
.L080A53EC:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080A5398, .-func_080A5398

@ ------------------------------------------------------------
@ func_080A53F4  @ ROM 0x0A53F4  (222 bytes, 104 ins)  [Stan: func_080A59BC @ 080A59BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A53F4
	.type func_080A53F4, %function
func_080A53F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	adds	r7, r3, #0
	mov	r0, sp
	adds	r1, r6, #0
	adds	r2, r4, #0
	adds	r3, r5, #0
	bl	func_080A5324
	ldr	r0, [sp]
	str	r0, [sp, #4]
	add	r5, sp, #4
	cmp	r7, #0
	bne	.L080A5420
	movs	r7, #1
.L080A5420:
	movs	r0, #0xa
	ldrsh	r1, [r6, r0]
	movs	r2, #0
	ldrsh	r0, [r5, r2]
	subs	r3, r0, r1
	movs	r0, #0xe
	ldrsh	r1, [r6, r0]
	movs	r2, #2
	ldrsh	r0, [r5, r2]
	subs	r2, r0, r1
	cmp	r3, #0
	bne	.L080A543C
	cmp	r2, #0
	beq	.L080A54BC
.L080A543C:
	adds	r1, r3, #0
	muls	r1, r3, r1
	adds	r0, r2, #0
	muls	r0, r2, r0
	adds	r2, r1, r0
	movs	r4, #0
	ldr	r3, [pc, #0x6c]
	movs	r0, #0x84
	adds	r0, r0, r6
	mov	r8, r0
	movs	r1, #0x88
	adds	r1, r1, r6
	mov	sb, r1
	movs	r0, #0x8c
	adds	r0, r0, r6
	mov	sl, r0
	cmp	r2, r3
	bhi	.L080A546C
.L080A5460:
	adds	r4, #1
	lsls	r1, r4, #1
	adds	r0, r2, #0
	lsls	r0, r1
	cmp	r0, r3
	bls	.L080A5460
.L080A546C:
	lsls	r0, r4, #1
	lsls	r2, r0
	adds	r0, r2, #0
	bl	func_080D2F2C
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	asrs	r0, r4
	adds	r1, r7, #0
	bl	func_080D0692
	adds	r4, r0, #0
	cmp	r4, #0
	bne	.L080A548A
	movs	r4, #1
.L080A548A:
	movs	r1, #0
	ldrsh	r0, [r5, r1]
	lsls	r0, r0, #0x10
	ldr	r1, [r6, #8]
	subs	r0, r0, r1
	adds	r1, r4, #0
	bl	func_080D0680
	mov	r2, r8
	str	r0, [r2]
	movs	r1, #2
	ldrsh	r0, [r5, r1]
	lsls	r0, r0, #0x10
	ldr	r1, [r6, #0xc]
	subs	r0, r0, r1
	adds	r1, r4, #0
	bl	func_080D0680
	mov	r2, sb
	str	r0, [r2]
	mov	r0, sl
	str	r4, [r0]
	b	.L080A54C2
	.word	0x3FFFFFFF
.L080A54BC:
	adds	r0, r6, #0
	adds	r0, #0x8c
	str	r2, [r0]
.L080A54C2:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A53F4, .-func_080A53F4

@ ------------------------------------------------------------
@ func_080A54D4  @ ROM 0x0A54D4  (20 bytes, 10 ins)  [Stan: func_080A5A9C @ 080A5A9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A54D4
	.type func_080A54D4, %function
func_080A54D4:
	push	{lr}
	movs	r1, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080A54E2
	movs	r1, #1
.L080A54E2:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080A54D4, .-func_080A54D4

@ ------------------------------------------------------------
@ func_080A54E8  @ ROM 0x0A54E8  (296 bytes, 144 ins)  [Stan: func_080A5AB0 @ 080A5AB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A54E8
	.type func_080A54E8, %function
func_080A54E8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r4, r1, #0
	adds	r5, r3, #0
	ldr	r1, [r4, #4]
	ldrh	r3, [r1]
	adds	r1, #4
	adds	r0, r3, #0
	muls	r0, r2, r0
	lsls	r0, r0, #5
	adds	r1, r1, r0
	ldrh	r2, [r4]
	lsls	r3, r3, #5
	lsls	r2, r2, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	mov	r0, sp
	bl	func_08008F14
	mov	sb, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080A553A
	cmp	r1, #0
	beq	.L080A5532
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A5532:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080A5600
.L080A553A:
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
	bhs	.L080A5554
	adds	r0, r2, #0
.L080A5554:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080A5574
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080A5570
	mov	r0, r8
	bl	func_080D3378
.L080A5570:
	ldr	r1, [r5]
	b	.L080A5578
.L080A5574:
	movs	r0, #0
	mov	r8, r0
.L080A5578:
	adds	r4, r0, #0
	str	r4, [sp, #0x18]
	adds	r2, r1, #0
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L080A559C
.L080A5584:
	cmp	r3, #0
	beq	.L080A5594
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A5594:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L080A5584
.L080A559C:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L080A55B8
	cmp	r4, #0
	beq	.L080A55B4
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A55B4:
	adds	r4, #0x10
	b	.L080A55DA
.L080A55B8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080A55D8
.L080A55C0:
	cmp	r2, #0
	beq	.L080A55D0
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A55D0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080A55C0
.L080A55D8:
	adds	r4, r2, #0
.L080A55DA:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080A55EA
.L080A55E4:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080A55E4
.L080A55EA:
	cmp	r1, #0
	beq	.L080A55F4
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080A55F4:
	ldr	r0, [sp, #0x18]
	add	r0, r8
	ldr	r1, [sp, #0x18]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080A5600:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A54E8, .-func_080A54E8

@ ------------------------------------------------------------
@ func_080A5610  @ ROM 0x0A5610  (232 bytes, 114 ins)  [Stan: func_080A5BD8 @ 080A5BD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5610
	.type func_080A5610, %function
func_080A5610:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	str	r0, [sp]
	mov	r8, r1
	str	r2, [sp, #4]
	str	r3, [sp, #8]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	str	r0, [sp, #0xc]
	mov	r0, r8
	ldrb	r6, [r0]
	ldrb	r1, [r0, #1]
	mov	sb, r1
	adds	r0, #4
	str	r0, [sp, #0x10]
	movs	r3, #0
.L080A563C:
	lsls	r2, r3, #2
	ldr	r4, [sp, #0x10]
	adds	r1, r2, r4
	ldr	r0, [r1]
	adds	r3, #1
	mov	sl, r3
	cmp	r0, #0
	beq	.L080A568A
	movs	r4, #0
	cmp	r4, sb
	bhs	.L080A568A
	ldr	r0, [sp]
	adds	r0, #0x10
	adds	r3, r0, r2
	str	r1, [sp, #0x18]
	movs	r5, #0
.L080A565C:
	ldr	r7, [sp, #8]
	adds	r0, r7, r4
	ldr	r1, [sp, #0xc]
	muls	r0, r1, r0
	ldr	r2, [r3]
	lsls	r0, r0, #1
	ldr	r7, [sp, #4]
	lsls	r1, r7, #1
	adds	r1, r1, r2
	adds	r0, r0, r1
	ldr	r2, [sp, #0x18]
	ldr	r1, [r2]
	adds	r1, r5, r1
	lsls	r2, r6, #1
	str	r3, [sp, #0x14]
	bl	func_080D314C
	lsls	r0, r6, #1
	adds	r5, r5, r0
	adds	r4, #1
	ldr	r3, [sp, #0x14]
	cmp	r4, sb
	blo	.L080A565C
.L080A568A:
	mov	r3, sl
	cmp	r3, #2
	bls	.L080A563C
	mov	r3, r8
	ldr	r0, [r3, #0x14]
	cmp	r0, #0
	beq	.L080A56E8
	ldr	r0, [r3, #0x10]
	cmp	r0, #0
	beq	.L080A56E8
	movs	r2, #0
	cmp	r2, sb
	bhs	.L080A56E8
	ldr	r4, [sp, #4]
	lsls	r4, r4, #2
	mov	sl, r4
.L080A56AA:
	adds	r1, r2, #0
	muls	r1, r6, r1
	mov	r7, r8
	ldr	r0, [r7, #0x14]
	adds	r3, r0, r1
	ldr	r0, [sp]
	ldr	r1, [r0, #0x2c]
	add	r1, sl
	ldr	r4, [sp, #8]
	adds	r0, r4, r2
	ldr	r7, [sp, #0xc]
	muls	r0, r7, r0
	lsls	r0, r0, #2
	adds	r5, r1, r0
	movs	r4, #0
	adds	r2, #1
	cmp	r4, r6
	bhs	.L080A56E4
.L080A56CE:
	ldrb	r0, [r3]
	mov	r7, r8
	ldr	r1, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	stm	r5!, {r0}
	adds	r3, #1
	adds	r4, #1
	cmp	r4, r6
	blo	.L080A56CE
.L080A56E4:
	cmp	r2, sb
	blo	.L080A56AA
.L080A56E8:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A5610, .-func_080A5610

@ ------------------------------------------------------------
@ func_080A56F8  @ ROM 0x0A56F8  (78 bytes, 36 ins)  [Stan: func_080A5CC0 @ 080A5CC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A56F8
	.type func_080A56F8, %function
func_080A56F8:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	ldr	r0, [r7, #4]
	bl	func_080A40D0
	adds	r5, r0, #0
	movs	r6, #0
	adds	r4, r7, #0
	adds	r4, #0x10
.L080A570A:
	lsls	r1, r6, #2
	adds	r0, r5, #0
	adds	r0, #0xc
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080A5720
	ldr	r1, [r4]
	bl	func_080D07E4
	b	.L080A5730
.L080A5720:
	ldr	r1, [r4]
	ldrh	r2, [r5, #0x20]
	ldrh	r0, [r5, #0x22]
	lsls	r0, r0, #1
	muls	r2, r0, r2
	ldr	r0, [pc, #0x1c]
	bl	func_08008EC0
.L080A5730:
	adds	r4, #4
	adds	r6, #1
	cmp	r6, #2
	bls	.L080A570A
	adds	r1, r7, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x03FF03FF
	.size func_080A56F8, .-func_080A56F8

@ ------------------------------------------------------------
@ func_080A574C  @ ROM 0x0A574C  (162 bytes, 75 ins)  [Stan: func_080A5D14 @ 080A5D14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A574C
	.type func_080A574C, %function
func_080A574C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	cmp	r1, #1
	beq	.L080A579E
	cmp	r1, #1
	bgt	.L080A575E
	cmp	r1, #0
	beq	.L080A5782
	b	.L080A57E0
.L080A575E:
	cmp	r1, #2
	beq	.L080A57C0
	cmp	r1, #3
	bne	.L080A57E0
	adds	r4, r5, #0
	adds	r4, #0x90
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #3
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #0
	b	.L080A57B8
.L080A5782:
	adds	r4, r5, #0
	adds	r4, #0x90
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #1
	b	.L080A57B8
.L080A579E:
	adds	r4, r5, #0
	adds	r4, #0x90
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #1
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #2
.L080A57B8:
	movs	r2, #1
	bl	func_080D30D0
	b	.L080A57E0
.L080A57C0:
	adds	r4, r5, #0
	adds	r4, #0x90
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #2
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [r4]
	ldr	r3, [r0, #0x24]
	adds	r0, r5, #0
	movs	r1, #3
	movs	r2, #1
	bl	func_080D30D0
.L080A57E0:
	adds	r1, r5, #0
	adds	r1, #0x2a
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080A574C, .-func_080A574C

@ ------------------------------------------------------------
@ func_080A57F0  @ ROM 0x0A57F0  (68 bytes, 30 ins)  [Stan: func_080A5DB8 @ 080A5DB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A57F0
	.type func_080A57F0, %function
func_080A57F0:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r7, r1, #0
	adds	r5, r2, #0
	ldr	r0, [r4, #4]
	bl	func_080A40D0
	adds	r6, r0, #0
	ldr	r0, [r6, #4]
	lsls	r5, r5, #2
	adds	r4, #0x1c
	adds	r4, r4, r5
	ldr	r1, [r4]
	bl	func_080D07E4
	cmp	r7, #0
	blt	.L080A582E
	cmp	r7, #2
	ble	.L080A581C
	cmp	r7, #3
	beq	.L080A5826
	b	.L080A582E
.L080A581C:
	ldr	r0, [r6, #4]
	ldr	r1, [r4]
	bl	func_080D07E4
	b	.L080A582E
.L080A5826:
	ldr	r0, [r6, #8]
	ldr	r1, [r4]
	bl	func_080D07E4
.L080A582E:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080A57F0, .-func_080A57F0

@ ------------------------------------------------------------
@ func_080A5834  @ ROM 0x0A5834  (148 bytes, 73 ins)  [Stan: func_080A5DFC @ 080A5DFC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5834
	.type func_080A5834, %function
func_080A5834:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	mov	sl, r0
	mov	sb, r1
	movs	r0, #0
	str	r0, [sp]
	movs	r0, #0x1f
	ands	r1, r0
	mov	sb, r1
	mov	r0, sl
	ldr	r0, [r0, #0x20]
	mov	r8, r0
	mov	r1, sl
	ldr	r7, [r1, #0x1c]
	ldr	r6, [r1, #0x24]
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #5
	str	r2, [sp, #4]
.L080A5862:
	movs	r0, #0x20
	rsbs	r0, r0, #0
	adds	r1, r0, #0
	adds	r0, r5, #0
	ands	r0, r1
	mov	r1, sb
	orrs	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x50]
	ands	r5, r1
	orrs	r5, r0
	ldr	r0, [pc, #0x50]
	adds	r1, r0, #0
	adds	r0, r5, #0
	ands	r0, r1
	ldr	r1, [sp, #4]
	orrs	r0, r1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r1, [pc, #0x44]
	ands	r5, r1
	orrs	r5, r0
	adds	r0, r6, #0
	adds	r1, r7, #0
	mov	r2, r8
	adds	r3, r5, #0
	ldr	r4, [pc, #0x38]
	bl	func_080D30D4
	movs	r0, #0x20
	add	r8, r0
	adds	r7, #0x20
	adds	r6, #0x20
	ldr	r1, [sp]
	adds	r1, #1
	str	r1, [sp]
	cmp	r1, #0xe
	bls	.L080A5862
	mov	r1, sl
	adds	r1, #0x2a
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.word	0xFFFFFC1F
	.word	0xFFFF0000
	.word	0x03000C2C
	.size func_080A5834, .-func_080A5834

@ ------------------------------------------------------------
@ func_080A58D8  @ ROM 0x0A58D8  (22 bytes, 9 ins)  [Stan: func_080A5EA0 @ 080A5EA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A58D8
	.type func_080A58D8, %function
func_080A58D8:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	bl	func_080D07E4
	pop	{r0}
	bx	r0
	.size func_080A58D8, .-func_080A58D8

@ ------------------------------------------------------------
@ func_080A58F0  @ ROM 0x0A58F0  (190 bytes, 92 ins)  [Stan: func_080A5EB8 @ 080A5EB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A58F0
	.type func_080A58F0, %function
func_080A58F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r2, r1, #0
	ldrh	r0, [r2]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r0, #1
	bne	.L080A59A0
	ldr	r0, [r5]
	cmp	r0, #1
	bne	.L080A59A0
	ldr	r0, [r5, #4]
	cmp	r0, #8
	bne	.L080A59A0
	ldrb	r1, [r2, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r2, #2]
	ldr	r3, [pc, #0x78]
	mov	r8, r3
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080A592C
	adds	r0, #7
.L080A592C:
	asrs	r3, r0, #3
	ldrb	r1, [r2, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r2, #4]
	mov	r2, r8
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080A5946
	adds	r0, #7
.L080A5946:
	asrs	r2, r0, #3
	mov	r1, sp
	mov	r0, sp
	strh	r3, [r0]
	strh	r2, [r1, #2]
	movs	r0, #8
	bl	func_080A40D0
	ldrh	r2, [r0, #0x20]
	movs	r4, #0
	adds	r7, r5, #0
	adds	r7, #0x10
	mov	r1, sp
	movs	r3, #0
	ldrsh	r0, [r1, r3]
	lsls	r6, r0, #1
	movs	r3, #2
	ldrsh	r0, [r1, r3]
	muls	r0, r2, r0
	lsls	r5, r0, #1
	mov	r3, r8
	movs	r2, #8
.L080A5972:
	adds	r0, r7, r2
	ldr	r0, [r0]
	adds	r0, r0, r6
	adds	r0, r0, r5
	ldrh	r0, [r0]
	adds	r1, r3, #0
	ands	r1, r0
	cmp	r1, r3
	beq	.L080A5998
	adds	r0, r1, #0
	subs	r0, #0x58
	cmp	r0, #0x3c
	bls	.L080A5990
	cmp	r1, #0x33
	bhi	.L080A59A0
.L080A5990:
	movs	r0, #1
	b	.L080A59A2
	.word	0x000003FF
.L080A5998:
	subs	r2, #4
	adds	r4, #1
	cmp	r4, #2
	bls	.L080A5972
.L080A59A0:
	movs	r0, #0
.L080A59A2:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080A58F0, .-func_080A58F0

@ ------------------------------------------------------------
@ func_080A59B0  @ ROM 0x0A59B0  (158 bytes, 78 ins)  [Stan: func_080A5F78 @ 080A5F78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A59B0
	.type func_080A59B0, %function
func_080A59B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	mov	r8, r2
	mov	sb, r3
	ldr	r0, [r5, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	mov	sl, r0
	movs	r6, #0
	ldr	r0, [sp, #0x24]
	cmp	r6, r0
	bhs	.L080A5A36
	lsls	r4, r4, #2
	str	r4, [sp]
.L080A59DA:
	movs	r4, #0
	adds	r1, r6, #1
	mov	ip, r1
	cmp	r4, sb
	bhs	.L080A5A2E
	adds	r0, r5, #0
	adds	r0, #0x10
	ldr	r2, [sp]
	adds	r7, r0, r2
.L080A59EC:
	mov	r3, r8
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	adds	r1, r1, r4
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	adds	r0, r0, r6
	mov	r3, sl
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	lsls	r2, r1, #1
	ldr	r0, [r7]
	adds	r0, r0, r2
	ldr	r2, [pc, #0x44]
	strh	r2, [r0]
	ldr	r2, [r5, #0x2c]
	lsls	r1, r1, #2
	adds	r2, r1, r2
	ldrb	r3, [r2]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r3
	strb	r0, [r2]
	ldr	r0, [r5, #0x2c]
	adds	r1, r1, r0
	ldrh	r2, [r1, #2]
	movs	r0, #1
	ands	r0, r2
	strh	r0, [r1, #2]
	adds	r4, #1
	cmp	r4, sb
	blo	.L080A59EC
.L080A5A2E:
	mov	r6, ip
	ldr	r3, [sp, #0x24]
	cmp	r6, r3
	blo	.L080A59DA
.L080A5A36:
	adds	r1, r5, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_080A59B0, .-func_080A59B0

@ ------------------------------------------------------------
@ func_080A5A54  @ ROM 0x0A5A54  (8 bytes, 4 ins)  [Stan: func_080A601C @ 080A601C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5A54
	.type func_080A5A54, %function
func_080A5A54:
	adds	r0, #0x58
	movs	r1, #0x14
	strb	r1, [r0]
	bx	lr
	.size func_080A5A54, .-func_080A5A54

@ ------------------------------------------------------------
@ func_080A5A5C  @ ROM 0x0A5A5C  (78 bytes, 33 ins)  [Stan: func_080A6024 @ 080A6024]
@   refs: 0x081067D4, 0x08106F0C, 0x08106F14
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5A5C
	.type func_080A5A5C, %function
func_080A5A5C:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r2, r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x24
	blt	.L080A5A9C
	cmp	r0, #0x25
	ble	.L080A5A72
	cmp	r0, #0x40
	beq	.L080A5A8C
	b	.L080A5A9C
.L080A5A72:
	ldr	r1, [pc, #0x10]
	ldr	r0, [pc, #0x10]
	adds	r0, r2, r0
	ldrb	r2, [r0]
	adds	r0, r4, #0
	movs	r3, #8
	bl	func_080A5610
	b	.L080A5A9C
	.word	0x081067D4
	.word	0x08106F0C
.L080A5A8C:
	ldr	r1, [pc, #0x1c]
	ldr	r0, [pc, #0x20]
	adds	r0, r2, r0
	ldrb	r2, [r0]
	adds	r0, r4, #0
	movs	r3, #4
	bl	func_080A5610
.L080A5A9C:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081067D4
	.word	0x08106F14
	.size func_080A5A5C, .-func_080A5A5C

@ ------------------------------------------------------------
@ func_080A5AB4  @ ROM 0x0A5AB4  (178 bytes, 68 ins)  [Stan: func_080A607C @ 080A607C]
@   refs: 0x081067BC, 0x08106F18, 0x08106F38, 0x08106F48, 0x08106F68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5AB4
	.type func_080A5AB4, %function
func_080A5AB4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r2, r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x27
	beq	.L080A5B04
	cmp	r0, #0x27
	bgt	.L080A5ACA
	cmp	r0, #0x26
	beq	.L080A5AD0
	b	.L080A5B58
.L080A5ACA:
	cmp	r0, #0x41
	beq	.L080A5B48
	b	.L080A5B58
.L080A5AD0:
	cmp	r2, #0xf
	bls	.L080A5AF4
	ldr	r1, [pc, #0x14]
	ldr	r3, [pc, #0x18]
	adds	r0, r2, #0
	subs	r0, #0x10
	lsls	r0, r0, #1
	adds	r2, r0, r3
	ldrb	r2, [r2]
	adds	r3, #1
	adds	r0, r0, r3
	ldrb	r3, [r0]
	b	.L080A5B38
	.word	0x67BC0000
	.word	0x6F180810
	.byte	0x10
	.byte	0x08
.L080A5AF4:
	ldr	r1, [pc, #4]
	ldr	r0, [pc, #8]
	b	.L080A5B2C
	.word	0x67BC0000
	.word	0x6F380810
	.byte	0x10
	.byte	0x08
.L080A5B04:
	cmp	r2, #0xf
	bls	.L080A5B28
	ldr	r1, [pc, #0x14]
	ldr	r3, [pc, #0x18]
	adds	r0, r2, #0
	subs	r0, #0x10
	lsls	r0, r0, #1
	adds	r2, r0, r3
	ldrb	r2, [r2]
	adds	r3, #1
	adds	r0, r0, r3
	ldrb	r3, [r0]
	b	.L080A5B38
	.word	0x67BC0000
	.word	0x6F180810
	.byte	0x10
	.byte	0x08
.L080A5B28:
	ldr	r1, [pc, #0x14]
	ldr	r0, [pc, #0x18]
.L080A5B2C:
	lsls	r3, r2, #1
	adds	r2, r3, r0
	ldrb	r2, [r2]
	adds	r0, #1
	adds	r3, r3, r0
	ldrb	r3, [r3]
.L080A5B38:
	adds	r0, r4, #0
	bl	func_080A5610
	b	.L080A5B58
	.word	0x081067BC
	.word	0x08106F48
.L080A5B48:
	ldr	r1, [pc, #0x1c]
	ldr	r0, [pc, #0x20]
	adds	r0, r2, r0
	ldrb	r2, [r0]
	adds	r0, r4, #0
	movs	r3, #5
	bl	func_080A5610
.L080A5B58:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081067BC
	.word	0x08106F68
	.size func_080A5AB4, .-func_080A5AB4

@ ------------------------------------------------------------
@ func_080A5B70  @ ROM 0x0A5B70  (86 bytes, 35 ins)  [Stan: func_080A6138 @ 080A6138]
@   refs: 0x081065C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5B70
	.type func_080A5B70, %function
func_080A5B70:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5B98
	cmp	r0, #0x2a
	bgt	.L080A5B84
	cmp	r0, #0x29
	beq	.L080A5B8A
	b	.L080A5BB8
.L080A5B84:
	cmp	r0, #0x2b
	beq	.L080A5BAC
	b	.L080A5BB8
.L080A5B8A:
	ldr	r1, [pc, #8]
	adds	r0, r4, #0
	movs	r2, #0x19
	b	.L080A5B9E
	.word	0x65C40000
	.byte	0x10
	.byte	0x08
.L080A5B98:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0x28
.L080A5B9E:
	movs	r3, #0xf
	bl	func_080A5610
	b	.L080A5BB8
	.word	0x65C40000
	.byte	0x10
	.byte	0x08
.L080A5BAC:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x36
	movs	r3, #0xf
	bl	func_080A5610
.L080A5BB8:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081065C4
	.size func_080A5B70, .-func_080A5B70

@ ------------------------------------------------------------
@ func_080A5BCC  @ ROM 0x0A5BCC  (86 bytes, 35 ins)  [Stan: func_080A6194 @ 080A6194]
@   refs: 0x081065DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5BCC
	.type func_080A5BCC, %function
func_080A5BCC:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5BF4
	cmp	r0, #0x2a
	bgt	.L080A5BE0
	cmp	r0, #0x29
	beq	.L080A5BE6
	b	.L080A5C14
.L080A5BE0:
	cmp	r0, #0x2b
	beq	.L080A5C08
	b	.L080A5C14
.L080A5BE6:
	ldr	r1, [pc, #8]
	adds	r0, r4, #0
	movs	r2, #0x19
	b	.L080A5BFA
	.word	0x65DC0000
	.byte	0x10
	.byte	0x08
.L080A5BF4:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0x28
.L080A5BFA:
	movs	r3, #0xf
	bl	func_080A5610
	b	.L080A5C14
	.word	0x65DC0000
	.byte	0x10
	.byte	0x08
.L080A5C08:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x36
	movs	r3, #0xf
	bl	func_080A5610
.L080A5C14:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081065DC
	.size func_080A5BCC, .-func_080A5BCC

@ ------------------------------------------------------------
@ func_080A5C28  @ ROM 0x0A5C28  (62 bytes, 26 ins)  [Stan: func_080A61F0 @ 080A61F0]
@   refs: 0x081065F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5C28
	.type func_080A5C28, %function
func_080A5C28:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5C38
	cmp	r0, #0x2b
	beq	.L080A5C4C
	b	.L080A5C58
.L080A5C38:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0xb
	movs	r3, #3
	bl	func_080A5610
	b	.L080A5C58
	.word	0x65F40000
	.byte	0x10
	.byte	0x08
.L080A5C4C:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x13
	movs	r3, #3
	bl	func_080A5610
.L080A5C58:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081065F4
	.size func_080A5C28, .-func_080A5C28

@ ------------------------------------------------------------
@ func_080A5C6C  @ ROM 0x0A5C6C  (62 bytes, 26 ins)  [Stan: func_080A6234 @ 080A6234]
@   refs: 0x0810660C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5C6C
	.type func_080A5C6C, %function
func_080A5C6C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5C7C
	cmp	r0, #0x2b
	beq	.L080A5C90
	b	.L080A5C9C
.L080A5C7C:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0xb
	movs	r3, #3
	bl	func_080A5610
	b	.L080A5C9C
	.word	0x660C0000
	.byte	0x10
	.byte	0x08
.L080A5C90:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x13
	movs	r3, #3
	bl	func_080A5610
.L080A5C9C:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0810660C
	.size func_080A5C6C, .-func_080A5C6C

@ ------------------------------------------------------------
@ func_080A5CB0  @ ROM 0x0A5CB0  (62 bytes, 26 ins)  [Stan: func_080A6278 @ 080A6278]
@   refs: 0x08106624
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5CB0
	.type func_080A5CB0, %function
func_080A5CB0:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5CC0
	cmp	r0, #0x2b
	beq	.L080A5CD4
	b	.L080A5CE0
.L080A5CC0:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0xf
	movs	r3, #2
	bl	func_080A5610
	b	.L080A5CE0
	.word	0x66240000
	.byte	0x10
	.byte	0x08
.L080A5CD4:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x17
	movs	r3, #2
	bl	func_080A5610
.L080A5CE0:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08106624
	.size func_080A5CB0, .-func_080A5CB0

@ ------------------------------------------------------------
@ func_080A5CF4  @ ROM 0x0A5CF4  (62 bytes, 26 ins)  [Stan: func_080A62BC @ 080A62BC]
@   refs: 0x0810663C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5CF4
	.type func_080A5CF4, %function
func_080A5CF4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5D04
	cmp	r0, #0x2b
	beq	.L080A5D18
	b	.L080A5D24
.L080A5D04:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0xf
	movs	r3, #2
	bl	func_080A5610
	b	.L080A5D24
	.word	0x663C0000
	.byte	0x10
	.byte	0x08
.L080A5D18:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x17
	movs	r3, #2
	bl	func_080A5610
.L080A5D24:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0810663C
	.size func_080A5CF4, .-func_080A5CF4

@ ------------------------------------------------------------
@ func_080A5D38  @ ROM 0x0A5D38  (86 bytes, 35 ins)  [Stan: func_080A6300 @ 080A6300]
@   refs: 0x08106684
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5D38
	.type func_080A5D38, %function
func_080A5D38:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5D60
	cmp	r0, #0x2a
	bgt	.L080A5D4C
	cmp	r0, #0x29
	beq	.L080A5D52
	b	.L080A5D88
.L080A5D4C:
	cmp	r0, #0x2b
	beq	.L080A5D74
	b	.L080A5D88
.L080A5D52:
	ldr	r1, [pc, #8]
	adds	r0, r4, #0
	movs	r2, #1
	b	.L080A5D66
	.word	0x66840000
	.byte	0x10
	.byte	0x08
.L080A5D60:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0x10
.L080A5D66:
	movs	r3, #0x11
	bl	func_080A5610
	b	.L080A5D80
	.word	0x66840000
	.byte	0x10
	.byte	0x08
.L080A5D74:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x18
	movs	r3, #0x11
	bl	func_080A5610
.L080A5D80:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080A5D88:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08106684
	.size func_080A5D38, .-func_080A5D38

@ ------------------------------------------------------------
@ func_080A5D94  @ ROM 0x0A5D94  (86 bytes, 35 ins)  [Stan: func_080A635C @ 080A635C]
@   refs: 0x0810666C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5D94
	.type func_080A5D94, %function
func_080A5D94:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x2a
	beq	.L080A5DBC
	cmp	r0, #0x2a
	bgt	.L080A5DA8
	cmp	r0, #0x29
	beq	.L080A5DAE
	b	.L080A5DE4
.L080A5DA8:
	cmp	r0, #0x2b
	beq	.L080A5DD0
	b	.L080A5DE4
.L080A5DAE:
	ldr	r1, [pc, #8]
	adds	r0, r4, #0
	movs	r2, #1
	b	.L080A5DC2
	.word	0x666C0000
	.byte	0x10
	.byte	0x08
.L080A5DBC:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #0x10
.L080A5DC2:
	movs	r3, #0x11
	bl	func_080A5610
	b	.L080A5DDC
	.word	0x666C0000
	.byte	0x10
	.byte	0x08
.L080A5DD0:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0x18
	movs	r3, #0x11
	bl	func_080A5610
.L080A5DDC:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080A5DE4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0810666C
	.size func_080A5D94, .-func_080A5D94

@ ------------------------------------------------------------
@ func_080A5DF0  @ ROM 0x0A5DF0  (98 bytes, 40 ins)  [Stan: func_080A63B8 @ 080A63B8]
@   refs: 0x08106C0C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5DF0
	.type func_080A5DF0, %function
func_080A5DF0:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0x25
	beq	.L080A5E30
	cmp	r0, #0x25
	bgt	.L080A5E04
	cmp	r0, #0x24
	beq	.L080A5E1C
	b	.L080A5E4C
.L080A5E04:
	cmp	r0, #0x40
	bne	.L080A5E4C
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #1
	movs	r3, #0xd
	bl	func_080A5610
	b	.L080A5E44
	.word	0x6C0C0000
	.byte	0x10
	.byte	0x08
.L080A5E1C:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	movs	r2, #1
	movs	r3, #0x11
	bl	func_080A5610
	b	.L080A5E44
	.word	0x6C0C0000
	.byte	0x10
	.byte	0x08
.L080A5E30:
	ldr	r2, [pc, #0x20]
	movs	r3, #0xd
	cmp	r1, #0
	bne	.L080A5E3A
	movs	r3, #0x11
.L080A5E3A:
	adds	r0, r4, #0
	adds	r1, r2, #0
	movs	r2, #1
	bl	func_080A5610
.L080A5E44:
	adds	r1, r4, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080A5E4C:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08106C0C
	.size func_080A5DF0, .-func_080A5DF0

@ ------------------------------------------------------------
@ func_080A5E58  @ ROM 0x0A5E58  (26 bytes, 12 ins)  [Stan: func_080A6420 @ 080A6420]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5E58
	.type func_080A5E58, %function
func_080A5E58:
	push	{lr}
	sub	sp, #4
	ldr	r0, [r0]
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #1
	movs	r2, #0
	movs	r3, #0
	bl	func_0803A638
	add	sp, #4
	pop	{r1}
	bx	r1
	.size func_080A5E58, .-func_080A5E58

@ ------------------------------------------------------------
@ func_080A5E74  @ ROM 0x0A5E74  (32 bytes, 15 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5E74
	.type func_080A5E74, %function
func_080A5E74:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	muls	r0, r5, r0
	adds	r4, r4, r0
	lsls	r4, r4, #2
	ldr	r0, [r6, #0x2c]
	adds	r0, r0, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x47706840
	.word	0x47706800
	.word	0x5E40210E
	.word	0x00004770
	.word	0x5E40210A
	.word	0x00004770
	.size func_080A5E74, .-func_080A5E74

@ ------------------------------------------------------------
@ func_080A5EAC  @ ROM 0x0A5EAC  (62 bytes, 29 ins)  [Stan: func_080A6474 @ 080A6474]
@   refs: 0x080E774C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5EAC
	.type func_080A5EAC, %function
func_080A5EAC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_080A44CC
	adds	r1, r5, #0
	adds	r1, #0x90
	ldr	r0, [pc, #0x30]
	str	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x94
	str	r4, [r0]
	adds	r0, #4
	movs	r4, #0
	strb	r4, [r0]
	adds	r0, #4
	bl	func_080E3B94
	adds	r0, r5, #0
	adds	r0, #0xb4
	strb	r4, [r0]
	strb	r4, [r0, #1]
	strb	r4, [r0, #2]
	adds	r0, #4
	strb	r4, [r0]
	strb	r4, [r0, #1]
	strb	r4, [r0, #2]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E774C
	.size func_080A5EAC, .-func_080A5EAC

@ ------------------------------------------------------------
@ func_080A5EF0  @ ROM 0x0A5EF0  (94 bytes, 46 ins)  [Stan: func_080A64B8 @ 080A64B8]
@   refs: 0x08106E80, 0x08106E8C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5EF0
	.type func_080A5EF0, %function
func_080A5EF0:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	bl	func_080A4624
	adds	r0, r4, #0
	adds	r0, #0x94
	ldr	r1, [r0]
	ldr	r0, [r4]
	cmp	r0, #6
	bne	.L080A5F48
	ldr	r2, [pc, #0x48]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r3, r0, #0x1e
	cmp	r3, #1
	bne	.L080A5F48
	adds	r2, r4, #0
	adds	r2, #0xb4
	ldr	r1, [pc, #0x3c]
	ldrb	r0, [r2, #2]
	adds	r0, #1
	movs	r6, #0
	strb	r0, [r2, #2]
	movs	r5, #0xff
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldrh	r1, [r1, #8]
	cmp	r0, r1
	blo	.L080A5F30
	strb	r6, [r2, #2]
	strb	r3, [r2, #1]
.L080A5F30:
	adds	r2, r4, #0
	adds	r2, #0xb8
	ldr	r1, [pc, #0x20]
	ldrb	r0, [r2, #2]
	adds	r0, #1
	strb	r0, [r2, #2]
	ands	r0, r5
	ldrh	r1, [r1, #8]
	cmp	r0, r1
	blo	.L080A5F48
	strb	r6, [r2, #2]
	strb	r3, [r2, #1]
.L080A5F48:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000021A0
	.word	0x08106E80
	.word	0x08106E8C
	.size func_080A5EF0, .-func_080A5EF0

@ ------------------------------------------------------------
@ func_080A5F5C  @ ROM 0x0A5F5C  (272 bytes, 122 ins)  [Stan: func_080A6524 @ 080A6524]
@   refs: 0x08106C54, 0x08106E80, 0x08106E8C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A5F5C
	.type func_080A5F5C, %function
func_080A5F5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	adds	r6, r1, #0
	bl	func_080A4988
	adds	r4, r5, #0
	adds	r4, #0x94
	ldr	r0, [r4]
	ldr	r1, [r5]
	cmp	r1, #6
	beq	.L080A5FD8
	cmp	r1, #0x1d
	bne	.L080A6062
	adds	r1, r5, #0
	adds	r1, #0x98
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L080A6062
	movs	r0, #0
	strb	r0, [r1]
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BF9C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080A5FC4
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BFF4
	cmp	r0, #0x5f
	bne	.L080A5FB8
	ldr	r1, [pc, #8]
	adds	r0, r5, #0
	movs	r2, #1
	b	.L080A5FCA
	.word	0x6C540000
	.byte	0x10
	.byte	0x08
.L080A5FB8:
	ldr	r1, [pc, #4]
	adds	r0, r5, #0
	movs	r2, #2
	b	.L080A5FCA
	.word	0x08106C54
.L080A5FC4:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, #0
	movs	r2, #0
.L080A5FCA:
	adds	r3, r6, #0
	bl	func_080A54E8
	b	.L080A6062
	.word	0x6C540000
	.byte	0x10
	.byte	0x08
.L080A5FD8:
	ldr	r1, [pc, #0x90]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A6062
	adds	r4, r5, #0
	adds	r4, #0xb4
	ldr	r7, [pc, #0x84]
	ldrb	r0, [r4, #1]
	cmp	r0, #0
	beq	.L080A6024
	movs	r0, #0
	mov	r8, r0
	mov	r1, r8
	strb	r1, [r4, #1]
	ldrb	r2, [r4]
	adds	r0, r5, #0
	adds	r1, r7, #0
	adds	r3, r6, #0
	bl	func_080A54E8
	ldr	r0, [r7, #4]
	ldrh	r1, [r0, #2]
	movs	r2, #0
	ldrb	r0, [r4]
	adds	r0, #1
	strb	r0, [r4]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, r1
	bne	.L080A601C
	movs	r2, #1
.L080A601C:
	cmp	r2, #0
	beq	.L080A6024
	mov	r0, r8
	strb	r0, [r4]
.L080A6024:
	adds	r4, r5, #0
	adds	r4, #0xb8
	ldr	r7, [pc, #0x48]
	ldrb	r0, [r4, #1]
	cmp	r0, #0
	beq	.L080A6062
	movs	r1, #0
	mov	r8, r1
	mov	r0, r8
	strb	r0, [r4, #1]
	ldrb	r2, [r4]
	adds	r0, r5, #0
	adds	r1, r7, #0
	adds	r3, r6, #0
	bl	func_080A54E8
	ldr	r0, [r7, #4]
	ldrh	r1, [r0, #2]
	movs	r2, #0
	ldrb	r0, [r4]
	adds	r0, #1
	strb	r0, [r4]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, r1
	bne	.L080A605A
	movs	r2, #1
.L080A605A:
	cmp	r2, #0
	beq	.L080A6062
	mov	r1, r8
	strb	r1, [r4]
.L080A6062:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000021A0
	.word	0x08106E80
	.word	0x08106E8C
	.size func_080A5F5C, .-func_080A5F5C

@ ------------------------------------------------------------
@ func_080A6078  @ ROM 0x0A6078  (30 bytes, 14 ins)  [Stan: func_080A6640 @ 080A6640]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A6078
	.type func_080A6078, %function
func_080A6078:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080A5198
	adds	r1, r4, #0
	adds	r1, #0xb4
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r1, #1]
	adds	r4, #0xb8
	strb	r0, [r4]
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080A6078, .-func_080A6078

@ ------------------------------------------------------------
@ func_080A6098  @ ROM 0x0A6098  (504 bytes, 229 ins)  [Stan: func_080A6660 @ 080A6660]
@   refs: 0x080A6294, 0x0810687C, 0x08106D4C, 0x08106D78, 0x08106DA4, 0x08106DD0, 0x08106DFC, 0x08106E28 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A6098
	.type func_080A6098, %function
func_080A6098:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	mov	r8, r0
	bl	func_080A56F8
	mov	r0, r8
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r6, r0, #0
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r0, #0x2e
	bgt	.L080A60C6
	cmp	r0, #0x2d
	bge	.L080A60CC
	b	.L080A60D2
.L080A60C6:
	cmp	r0, #0x2f
	beq	.L080A60D0
	b	.L080A60D2
.L080A60CC:
	movs	r6, #1
	b	.L080A60D2
.L080A60D0:
	movs	r6, #3
.L080A60D2:
	mov	r0, r8
	adds	r0, #0x94
	ldr	r4, [r0]
	ldr	r2, [pc, #0x34]
	adds	r7, r4, r2
	mov	r3, r8
	ldr	r2, [r3]
	mov	sb, r0
	cmp	r2, #6
	beq	.L080A611C
	cmp	r2, #6
	ble	.L080A60EC
	b	.L080A623E
.L080A60EC:
	cmp	r2, #1
	beq	.L080A60F2
	b	.L080A623E
.L080A60F2:
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L080A6102
	b	.L080A623E
.L080A6102:
	ldr	r1, [pc, #0x14]
	mov	r0, r8
	movs	r2, #0x17
	movs	r3, #0x11
	bl	func_080A5610
	b	.L080A623E
	.word	0x0000214C
	.word	0x0000219C
	.word	0x0810687C
.L080A611C:
	ldr	r2, [pc, #0x134]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A6136
	ldr	r1, [pc, #0x12c]
	mov	r0, r8
	movs	r2, #0x13
	movs	r3, #0x11
	bl	func_080A5610
.L080A6136:
	ldr	r3, [pc, #0x124]
	adds	r0, r4, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A6150
	ldr	r1, [pc, #0x118]
	mov	r0, r8
	movs	r2, #0x16
	movs	r3, #0x10
	bl	func_080A5610
.L080A6150:
	ldr	r0, [pc, #0x110]
	adds	r5, r4, r0
	ldrh	r0, [r5]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A616A
	ldr	r1, [pc, #0x108]
	mov	r0, r8
	movs	r2, #0x13
	movs	r3, #0x11
	bl	func_080A5610
.L080A616A:
	ldr	r1, [pc, #0x100]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A6184
	ldr	r1, [pc, #0xec]
	mov	r0, r8
	movs	r2, #0x13
	movs	r3, #0x11
	bl	func_080A5610
.L080A6184:
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A61A6
	ldr	r1, [pc, #0xe0]
	mov	r0, r8
	movs	r2, #8
	movs	r3, #0xc
	bl	func_080A5610
	ldr	r1, [pc, #0xd8]
	mov	r0, r8
	movs	r2, #0x11
	movs	r3, #0xf
	bl	func_080A5610
.L080A61A6:
	ldr	r2, [pc, #0xd0]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A61C0
	ldr	r1, [pc, #0xc4]
	mov	r0, r8
	movs	r2, #0x17
	movs	r3, #0x17
	bl	func_080A5610
.L080A61C0:
	ldr	r3, [pc, #0xbc]
	adds	r0, r4, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A61DA
	ldr	r1, [pc, #0xa0]
	mov	r0, r8
	movs	r2, #8
	movs	r3, #0xc
	bl	func_080A5610
.L080A61DA:
	ldr	r1, [pc, #0xa8]
	adds	r0, r4, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A6200
	ldr	r1, [pc, #0x84]
	mov	r0, r8
	movs	r2, #8
	movs	r3, #0xc
	bl	func_080A5610
	ldr	r1, [pc, #0x7c]
	mov	r0, r8
	movs	r2, #0x11
	movs	r3, #0xf
	bl	func_080A5610
.L080A6200:
	ldr	r2, [pc, #0x84]
	adds	r0, r4, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A621A
	ldr	r1, [pc, #0x60]
	mov	r0, r8
	movs	r2, #8
	movs	r3, #0xc
	bl	func_080A5610
.L080A621A:
	adds	r0, r7, #0
	adds	r0, #0x4c
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	cmp	r0, #1
	bne	.L080A623E
	ldr	r1, [pc, #0x64]
	mov	r0, r8
	movs	r2, #0x1b
	movs	r3, #0x1a
	bl	func_080A5610
	ldr	r1, [pc, #0x34]
	mov	r0, r8
	movs	r2, #0x13
	movs	r3, #0x11
	bl	func_080A5610
.L080A623E:
	mov	r3, r8
	ldr	r2, [r3, #4]
	cmp	r2, #0x3d
	bls	.L080A624A
	bl	func_080A6EA6
.L080A624A:
	lsls	r0, r2, #2
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r1, #0xa9
	movs	r0, r0
	ldr	r4, [r4, #0x58]
	lsrs	r0, r2, #0x20
	movs	r1, #0xa0
	movs	r0, r0
	ldr	r4, [r2, #0x64]
	lsrs	r0, r2, #0x20
	movs	r1, #0x9a
	movs	r0, r0
	ldr	r0, [r7, #0x54]
	lsrs	r0, r2, #0x20
	movs	r1, #0x9b
	movs	r0, r0
	ldr	r4, [r1, #0x54]
	lsrs	r0, r2, #0x20
	ldr	r4, [r7, #0x5c]
	lsrs	r0, r2, #0x20
	movs	r1, #0x9d
	movs	r0, r0
	ldr	r0, [r2, #0x5c]
	lsrs	r0, r2, #0x20
	movs	r1, #0x9e
	movs	r0, r0
	movs	r1, #0xa1
	movs	r0, r0
	movs	r1, #0xa2
	movs	r0, r0
	ldr	r0, [r5, #0x60]
	lsrs	r0, r2, #0x20
	.word	0x080A6294
	.word	0x080A6650
	.word	0x080A67B0
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A660C
	.word	0x080A6628
	.word	0x080A638C
	.word	0x080A63C0
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6E60
	.word	0x080A6E80
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A63E0
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A63EC
	.word	0x080A63F8
	.word	0x080A642C
	.word	0x080A6558
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A640C
	.word	0x080A6544
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6C98
	.word	0x080A6CEA
	.word	0x080A6D74
	.word	0x080A6DCE
	.word	0x080A6EA6
	.word	0x080A691C
	.word	0x080A69D8
	.word	0x080A6B14
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6420
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A6EA6
	.word	0x080A64A0
	.word	0x080A64A0
	.word	0x080A64A0
	.word	0x080A64A0
	.word	0x080A6EA6
	.word	0x080A64A0
	.word	0xD1052E01
	.word	0x46404909
	.word	0x2319220A
	.word	0xF93AF7FF
	.word	0x68084649
	.word	0xFD4AF76A
	.word	0x28000600
	.word	0xF000D101
	.word	0x4903FD7C
	.word	0x22174640
	.word	0x0000E2AB
	.word	0x08106864
	.word	0x08106834
	.word	0x6810464A
	.word	0xFD38F76A
	.word	0x28000600
	.word	0xF000D101
	.word	0x4902FD6A
	.word	0x22174640
	.word	0x0000E299
	.word	0x0810684C
	.word	0x21004640
	.word	0xFF50F003
	.word	0xFD5DF000
	.word	0x21014640
	.word	0xFF4AF003
	.word	0xFD57F000
	.word	0x21024640
	.word	0xFF44F003
	.word	0x21034640
	.word	0xFF40F003
	.word	0xFD4DF000
	.word	0x21064640
	.word	0xFF3AF003
	.word	0x21074640
	.word	0xFF36F003
	.word	0xFD43F000
	.word	0x21084640
	.word	0xFF30F003
	.word	0xFD3DF000
	.word	0x6819464B
	.word	0x18884A19
	.word	0x06407800
	.word	0x28020F80
	.word	0x7C0AD121
	.word	0x0F520752
	.word	0x07987C4B
	.word	0x065B0F80
	.word	0x32060EDB
	.word	0x1A090101
	.word	0x01100049
	.word	0x00C01A80
	.word	0x18591809
	.word	0xD9042906
	.word	0x21071C08
	.word	0xF94DF02A
	.word	0x20071C01
	.word	0x29034001
	.word	0x4909D105
	.word	0x22284640
	.word	0xF7FF231D
	.word	0x4640F8C7
	.word	0xF0032104
	.word	0x4640FEFF
	.word	0xF0032105
	.word	0xF000FEFB
	.word	0x0000FD08
	.word	0x00002186
	.word	0x08106954
	.word	0x38381C10
	.word	0xD81C2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x080A64B8
	.word	0x080A64E2
	.word	0x080A64DC
	.word	0x080A64D6
	.word	0x080A64D0
	.word	0x080A64E2
	.word	0x080A64E2
	.word	0x46822007
	.word	0x2107E007
	.word	0xE004468A
	.word	0x46922207
	.word	0x2307E001
	.word	0x4649469A
	.word	0x4A026808
	.word	0x27001886
	.word	0x0000E021
	.word	0x00002E58
	.word	0x1C7B2500
	.word	0xE0144699
	.word	0x1C291C30
	.word	0xF7F61C3A
	.word	0x1C04FF01
	.word	0x1C291C30
	.word	0xF7F71C3A
	.word	0x0069FAE7
	.word	0x007A3102
	.word	0x90004452
	.word	0x1C234640
	.word	0xFD28F003
	.word	0x1C303501
	.word	0xFED6F7F6
	.word	0xD3E54285
	.word	0x1C30464F
	.word	0xFEDAF7F6
	.word	0xD3DB4287
	.word	0xFCB1F000
	.word	0x210A4640
	.word	0xFE9EF003
	.word	0x210B4640
	.word	0xFE9AF003
	.word	0xFCA7F000
	.word	0x21094640
	.word	0xFE94F003
	.word	0x68084649
	.word	0x18804A04
	.word	0xF826F769
	.word	0xD0052800
	.word	0xD00D2801
	.word	0x0000E01A
	.word	0x00001C38
	.word	0x46404903
	.word	0x23142221
	.word	0xF844F7FF
	.word	0x0000E010
	.word	0x081068C4
	.word	0x6818464B
	.word	0x1840490F
	.word	0xF9F2F768
	.word	0xD1052807
	.word	0x4640490D
	.word	0x23142221
	.word	0xF832F7FF
	.word	0xF0034640
	.word	0x0600FEBB
	.word	0xD0052800
	.word	0x46404908
	.word	0x23172221
	.word	0xF826F7FF
	.word	0xD0132E01
	.word	0xDC092E01
	.word	0xD00B2E00
	.word	0xFC69F000
	.word	0x00001BD8
	.word	0x081068C4
	.word	0x081068DC
	.word	0xD0092E02
	.word	0xFC5FF000
	.word	0xE0064900
	.word	0x0810690C
	.word	0xE0024900
	.word	0x08106924
	.word	0x46404903
	.word	0x2314220C
	.word	0xF806F7FF
	.word	0xFC4FF000
	.word	0x0810693C
	.word	0x6810464A
	.word	0xFC0EF76A
	.word	0x28000600
	.word	0xF000D101
	.word	0x4901FC44
	.word	0x0000E00C
	.word	0x08106804
	.word	0x6818464B
	.word	0xFC00F76A
	.word	0x28000600
	.word	0xF000D101
	.word	0x4904FC36
	.word	0x223C4640
	.word	0xF7FE2300
	.word	0xF000FFE5
	.word	0x0000FC2E
	.word	0x0810681C
	.word	0x24002000
	.word	0x1E411C46
	.word	0x00429107
	.word	0x212B9208
	.word	0x434B1C03
	.word	0x96029301
	.word	0x434A1C32
	.word	0x23229203
	.word	0x4648469A
	.word	0x4A0D6801
	.word	0x9B011889
	.word	0x008018E0
	.word	0x1C0A180D
	.word	0x20001C2F
	.word	0xDB072C00
	.word	0xDB052E00
	.word	0xDC032C2A
	.word	0x29189902
	.word	0x2001DC00
	.word	0xD0072800
	.word	0x18E09B03
	.word	0x18110080
	.word	0x0000E003
	.word	0x000009DC
	.word	0x98072100
	.word	0x2C002300
	.word	0x2800DB06
	.word	0x2C2ADB04
	.word	0x2818DC02
	.word	0x2301DC00
	.word	0xD0052B00
	.word	0x4358232B
	.word	0x00801820
	.word	0xE0001812
	.word	0x1C382200
	.word	0xFC2EF764
	.word	0x46409000
	.word	0x9A084651
	.word	0x1C2B3216
	.word	0xFD0CF003
	.word	0x44822002
	.word	0x2C2A3401
	.word	0x1C30D9BB
	.word	0xD9A82818
	.word	0x68084649
	.word	0x005222FA
	.word	0xF7651880
	.word	0x2801FBF3
	.word	0x2801D00A
	.word	0x2802D302
	.word	0xE015D010
	.word	0x46404901
	.word	0xE004221A
	.word	0x08106474
	.word	0x46404903
	.word	0x23032212
	.word	0xFF6EF7FE
	.word	0x0000E008
	.word	0x081064A4
	.word	0x46404908
	.word	0x2302220A
	.word	0xFF64F7FE
	.word	0x6818464B
	.word	0x00C921BE
	.word	0xF7661840
	.word	0x2800FB77
	.word	0x2801D004
	.word	0xE011D00C
	.word	0x081064D4
	.word	0x46404903
	.word	0x2302223A
	.word	0xFF50F7FE
	.word	0x0000E008
	.word	0x08106504
	.word	0x46404908
	.word	0x2302223A
	.word	0xFF46F7FE
	.word	0x6810464A
	.word	0x00DB2382
	.word	0xF76518C0
	.word	0x2800FED7
	.word	0x2801D004
	.word	0xE384D006
	.word	0x08106534
	.word	0xE0B24900
	.word	0x08106564
	.word	0xE0AE4900
	.word	0x08106594
	.word	0x24002000
	.word	0x1E411C46
	.word	0x00429109
	.word	0x212B920A
	.word	0x434B1C03
	.word	0x96059304
	.word	0x434A1C32
	.word	0x23229206
	.word	0x4648469A
	.word	0x4A0D6801
	.word	0x9B041889
	.word	0x008018E0
	.word	0x1C0A180D
	.word	0x20001C2F
	.word	0xDB072C00
	.word	0xDB052E00
	.word	0xDC032C2A
	.word	0x29189905
	.word	0x2001DC00
	.word	0xD0072800
	.word	0x18E09B06
	.word	0x18110080
	.word	0x0000E003
	.word	0x000009DC
	.word	0x98092100
	.word	0x2C002300
	.word	0x2800DB06
	.word	0x2C2ADB04
	.word	0x2818DC02
	.word	0x2301DC00
	.word	0xD0052B00
	.word	0x4358232B
	.word	0x00801820
	.word	0xE0001812
	.word	0x1C382200
	.word	0xFB7EF764
	.word	0x46409000
	.word	0x9A0A4651
	.word	0x1C2B3216
	.word	0xFC5CF003
	.word	0x44822002
	.word	0x2C2A3401
	.word	0x1C30D9BB
	.word	0xD9A82818
	.word	0x68084649
	.word	0x005222FA
	.word	0xF7651880
	.word	0x2801FB43
	.word	0x2801D00A
	.word	0x2802D302
	.word	0xE015D010
	.word	0x46404901
	.word	0xE004221A
	.word	0x0810648C
	.word	0x46404903
	.word	0x23032212
	.word	0xFEBEF7FE
	.word	0x0000E008
	.word	0x081064BC
	.word	0x46404908
	.word	0x2302220A
	.word	0xFEB4F7FE
	.word	0x6818464B
	.word	0x00C921BE
	.word	0xF7661840
	.word	0x2800FAC7
	.word	0x2801D004
	.word	0xE011D00C
	.word	0x081064EC
	.word	0x46404903
	.word	0x2302223A
	.word	0xFEA0F7FE
	.word	0x0000E008
	.word	0x0810651C
	.word	0x46404908
	.word	0x2302223A
	.word	0xFE96F7FE
	.word	0x6810464A
	.word	0x00DB2382
	.word	0xF76518C0
	.word	0x2800FE27
	.word	0x2801D004
	.word	0xE2D4D006
	.word	0x0810654C
	.word	0xE0024900
	.word	0x0810657C
	.word	0x46404903
	.word	0x2334220E
	.word	0xFE7EF7FE
	.word	0x0000E2C7
	.word	0x081065AC
	.word	0x4640490A
	.word	0x230F2219
	.word	0xFE74F7FE
	.word	0x68084649
	.word	0x005222FA
	.word	0xF7651880
	.word	0x2800FAFD
	.word	0xF765D014
	.word	0x0600F90B
	.word	0xD0052800
	.word	0xE0044901
	.word	0x081065DC
	.word	0x0810666C
	.word	0x46404903
	.word	0x23112201
	.word	0xFE5AF7FE
	.word	0x0000E008
	.word	0x08106684
	.word	0x46404918
	.word	0x23112201
	.word	0xFE50F7FE
	.word	0x6818464B
	.word	0x006424FA
	.word	0xF7651900
	.word	0x0600FAFF
	.word	0xD0052800
	.word	0x46404911
	.word	0x23062213
	.word	0xFE40F7FE
	.word	0x68084649
	.word	0xF7651900
	.word	0x0600FAF9
	.word	0xD0052800
	.word	0x4640490B
	.word	0x23022208
	.word	0xFE32F7FE
	.word	0x6810464A
	.word	0xF7651900
	.word	0x0600FAEF
	.word	0xD1002800
	.word	0x4905E273
	.word	0x22054640
	.word	0x0000E098
	.word	0x08106654
	.word	0x081066FC
	.word	0x08106714
	.word	0x0810672C
	.word	0x4640491E
	.word	0x230F2228
	.word	0xFE16F7FE
	.word	0x6818464B
	.word	0x006424FA
	.word	0xF7651900
	.word	0x0600FADD
	.word	0xD0052800
	.word	0x46404917
	.word	0x23012202
	.word	0xFE06F7FE
	.word	0x68084649
	.word	0xF7651900
	.word	0x2800FA77
	.word	0x4912D005
	.word	0x220B4640
	.word	0xF7FE2303
	.word	0x464AFDF9
	.word	0x19006810
	.word	0xFA76F765
	.word	0xD0052800
	.word	0x4640490C
	.word	0x2302220F
	.word	0xFDECF7FE
	.word	0x6818464B
	.word	0xF7651900
	.word	0x2800FA77
	.word	0xF765D01A
	.word	0x0600F885
	.word	0xD00B2800
	.word	0xE00A4904
	.word	0x081065DC
	.word	0x0810669C
	.word	0x0810660C
	.word	0x0810663C
	.word	0x0810666C
	.word	0x46404903
	.word	0x23112210
	.word	0xFDCEF7FE
	.word	0x0000E008
	.word	0x08106684
	.word	0x46404920
	.word	0x23112210
	.word	0xFDC4F7FE
	.word	0x68084649
	.word	0x006424FA
	.word	0xF7651900
	.word	0x0600FA6F
	.word	0xD0052800
	.word	0x46404919
	.word	0x230A2217
	.word	0xFDB4F7FE
	.word	0x6810464A
	.word	0xF7651900
	.word	0x0600FA65
	.word	0xD0052800
	.word	0x46404913
	.word	0x23062222
	.word	0xFDA6F7FE
	.word	0x6818464B
	.word	0xF7651900
	.word	0x0600FA5F
	.word	0xD0052800
	.word	0x4640490D
	.word	0x23022217
	.word	0xFD98F7FE
	.word	0x68084649
	.word	0xF7651900
	.word	0x0600FA55
	.word	0xD1002800
	.word	0x4907E1D9
	.word	0x22144640
	.word	0xF7FE2303
	.word	0xE1D2FD89
	.word	0x08106654
	.word	0x081066E4
	.word	0x081066FC
	.word	0x08106714
	.word	0x0810672C
	.word	0x4640491E
	.word	0x230F2236
	.word	0xFD78F7FE
	.word	0x6810464A
	.word	0x006424FA
	.word	0xF7651900
	.word	0x0600FA3F
	.word	0xD0052800
	.word	0x46404917
	.word	0x2301220A
	.word	0xFD68F7FE
	.word	0x6818464B
	.word	0xF7651900
	.word	0x2800F9D9
	.word	0x4912D005
	.word	0x22134640
	.word	0xF7FE2303
	.word	0x4649FD5B
	.word	0x19006808
	.word	0xF9D8F765
	.word	0xD0052800
	.word	0x4640490C
	.word	0x23022217
	.word	0xFD4EF7FE
	.word	0x6810464A
	.word	0xF7651900
	.word	0x2800F9D9
	.word	0xF764D01A
	.word	0x0600FFE7
	.word	0xD00B2800
	.word	0xE00A4904
	.word	0x081065DC
	.word	0x0810669C
	.word	0x0810660C
	.word	0x0810663C
	.word	0x0810666C
	.word	0x46404903
	.word	0x23112218
	.word	0xFD30F7FE
	.word	0x0000E008
	.word	0x08106684
	.word	0x46404930
	.word	0x23112218
	.word	0xFD26F7FE
	.word	0x4640492E
	.word	0x23012204
	.word	0xFD20F7FE
	.word	0x6818464B
	.word	0x006424FA
	.word	0xF7651900
	.word	0x0600F9C7
	.word	0xD0052800
	.word	0x46404927
	.word	0x23052234
	.word	0xFD10F7FE
	.word	0x68084649
	.word	0xF7651900
	.word	0x0600F9BD
	.word	0xD0052800
	.word	0x46404921
	.word	0x230A221F
	.word	0xFD02F7FE
	.word	0x6810464A
	.word	0xF7651900
	.word	0x0600F9B3
	.word	0xD0052800
	.word	0x4640491B
	.word	0x2306222A
	.word	0xFCF4F7FE
	.word	0x6818464B
	.word	0xF7651900
	.word	0x0600F9AD
	.word	0xD0052800
	.word	0x46404915
	.word	0x2302221F
	.word	0xFCE6F7FE
	.word	0x68084649
	.word	0xF7651900
	.word	0x0600F9A3
	.word	0xD0052800
	.word	0x4640490F
	.word	0x2303221C
	.word	0xFCD8F7FE
	.word	0x6810464A
	.word	0xF7651900
	.word	0x0600F97D
	.word	0xD1002800
	.word	0x4640E119
	.word	0xF003210C
	.word	0xE114FB07
	.word	0x08106654
	.word	0x081066B4
	.word	0x081066CC
	.word	0x081066E4
	.word	0x081066FC
	.word	0x08106714
	.word	0x0810672C
	.word	0x6818464B
	.word	0x00C92182
	.word	0x24001845
	.word	0x1C28E00B
	.word	0xF7651C21
	.word	0x0600FC65
	.word	0xD0032800
	.word	0x1C214640
	.word	0xFED0F7FE
	.word	0x1C283401
	.word	0xFC46F765
	.word	0xD3EE4284
	.word	0x6810464A
	.word	0x00DB2382
	.word	0x210018C0
	.word	0xFCC0F765
	.word	0x28000600
	.word	0xE0E2D100
	.word	0x21004640
	.word	0xF884F7FF
	.word	0x4649E0DD
	.word	0x22826808
	.word	0x188500D2
	.word	0xE00B2400
	.word	0x1C211C28
	.word	0xFC3CF765
	.word	0x28000600
	.word	0x4640D003
	.word	0xF7FE1C21
	.word	0x3401FEA7
	.word	0xF7651C28
	.word	0x4284FC1D
	.word	0x1C28D3EE
	.word	0xFC42F765
	.word	0x28000600
	.word	0x4912D005
	.word	0x22024640
	.word	0xF7FE2305
	.word	0x464BFC6F
	.word	0x24826818
	.word	0x190000E4
	.word	0xF7652100
	.word	0x0600FC8B
	.word	0xD0032800
	.word	0x21004640
	.word	0xF850F7FF
	.word	0x68084649
	.word	0x21011900
	.word	0xFC7EF765
	.word	0x28000600
	.word	0xE0A0D100
	.word	0x21014640
	.word	0xF842F7FF
	.word	0x0000E09B
	.word	0x08106774
	.word	0x6810464A
	.word	0x00DB23BE
	.word	0x240018C5
	.word	0x1C28E00B
	.word	0xF7661C21
	.word	0x0600F87F
	.word	0xD0032800
	.word	0x1C214640
	.word	0xFE8EF7FE
	.word	0x1C283401
	.word	0xF85AF766
	.word	0xD3EE4284
	.word	0xE00C2400
	.word	0x1C211C28
	.word	0xF882F766
	.word	0x28000600
	.word	0x1C21D004
	.word	0x46403110
	.word	0xFE7AF7FE
	.word	0x1C283401
	.word	0xF85AF766
	.word	0xD3ED4284
	.word	0x4649E06B
	.word	0x22BE6808
	.word	0x188500D2
	.word	0xE00B2400
	.word	0x1C211C28
	.word	0xF852F766
	.word	0x28000600
	.word	0x4640D003
	.word	0xF7FE1C21
	.word	0x3401FE61
	.word	0xF7661C28
	.word	0x4284F82D
	.word	0x2400D3EE
	.word	0x1C28E00C
	.word	0xF7661C21
	.word	0x0600F855
	.word	0xD0042800
	.word	0x31101C21
	.word	0xF7FE4640
	.word	0x3401FE4D
	.word	0xF7661C28
	.word	0x4284F82D
	.word	0x1C28D3ED
	.word	0xF85AF766
	.word	0x28000600
	.word	0x4909D005
	.word	0x220C4640
	.word	0xF7FE2305
	.word	0x1C28FBE9
	.word	0xF852F766
	.word	0x28000600
	.word	0x4904D02D
	.word	0x22084640
	.word	0xF7FE2305
	.word	0xE026FBDD
	.word	0x081067A4
	.word	0x0810678C
	.word	0x6818464B
	.word	0xFFE0F769
	.word	0x28000600
	.word	0x4903D01B
	.word	0x22244640
	.word	0xF7FE2302
	.word	0xE014FBCB
	.word	0x08106894
	.word	0x4640490E
	.word	0x23202220
	.word	0xFBC2F7FE
	.word	0x68084649
	.word	0xFFCAF769
	.word	0x28000600
	.word	0x4909D005
	.word	0x22244640
	.word	0xF7FE2302
	.word	0x4640FBB5
	.word	0xFC22F003
	.word	0xBC38B00B
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x081067EC
	.word	0x081068AC
	.size func_080A6098, .-func_080A6098

@ ------------------------------------------------------------
@ func_080A6EC4  @ ROM 0x0A6EC4  (112 bytes, 47 ins)  [Stan: func_080A748C @ 080A748C]
@   refs: 0x080A6F38, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A6EC4
	.type func_080A6EC4, %function
func_080A6EC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c4
	str	r0, [sp, #0x190]
	adds	r7, r1, #0
	bl	func_080A58D8
	ldr	r0, [sp, #0x190]
	adds	r0, #0x94
	ldr	r0, [r0]
	ldr	r1, [pc, #0x24]
	adds	r1, r0, r1
	str	r1, [sp, #0x194]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r6, r0, #0
	ldr	r1, [pc, #0x18]
	mov	r0, sp
	bl	func_0805E410
	ldr	r2, [sp, #0x190]
	ldr	r0, [r2]
	cmp	r0, #0x2e
	bgt	.L080A6F0C
	cmp	r0, #0x2d
	bge	.L080A6F12
	b	.L080A6F18
	.word	0x214C0000
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L080A6F0C:
	cmp	r0, #0x2f
	beq	.L080A6F16
	b	.L080A6F18
.L080A6F12:
	movs	r6, #1
	b	.L080A6F18
.L080A6F16:
	movs	r6, #3
.L080A6F18:
	ldr	r3, [sp, #0x190]
	ldr	r0, [r3, #4]
	adds	r3, #0x9c
	str	r3, [sp, #0x1b4]
	cmp	r0, #0x33
	bls	.L080A6F28
	bl	func_080A8C5C
.L080A6F28:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A6F38
	.word	0x080A7ACC
	.word	0x080A8074
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A885E
	.word	0x080A8C5C
	.word	0x080A873C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C4A
	.word	0x080A8C4A
	.word	0x080A8C4A
	.word	0x080A8C4A
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A7008
	.word	0x080A7008
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8C5C
	.word	0x080A8328
	.word	0x2000AD0C
	.word	0x80A8900C
	.word	0x900EAC0E
	.word	0xA91080A0
	.word	0x80889010
	.word	0x9012A912
	.word	0x98648088
	.word	0x68003094
	.word	0x007626FA
	.word	0x96661986
	.word	0xF7641C30
	.word	0x0600FFCF
	.word	0x319C9964
	.word	0x2800916D
	.word	0xE0A2D100
	.word	0xA81C9C00
	.word	0x466968E3
	.word	0x005222EC
	.word	0xF83EF02C
	.word	0x8802981C
	.word	0x6923A814
	.word	0xF02C4669
	.word	0xAC14F837
	.word	0x1C211C20
	.word	0xF02C2220
	.word	0xA90CF86F
	.word	0xC82C1C20
	.word	0xC84CC12C
	.word	0xC860C14C
	.word	0x980EC160
	.word	0x23001C01
	.word	0xD0012900
	.word	0x8F834668
	.word	0x4A0A1C20
	.word	0xFF40F761
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D00E
	.word	0x1C08D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x68786001
	.word	0x60783010
	.word	0x0000E069
	.word	0x060045A0
	.word	0x2001468A
	.word	0x6839901F
	.word	0x1A684655
	.word	0x941E1104
	.word	0xA81EAD1F
	.word	0x2C011C0B
	.word	0x1C28D200
	.word	0x18206800
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xFCCAF028
	.word	0x280046A0
	.word	0x4640D102
	.word	0xF942F02C
	.word	0xE001683B
	.word	0x46802000
	.word	0x956F1C05
	.word	0x1C2B1C1A
	.word	0x369C9E64
	.word	0x4552966D
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45523310
	.word	0x1C1DD1F3
	.word	0x2801981F
	.word	0x2D00D109
	.word	0x1C28D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x35106001
	.word	0x1C03E010
	.word	0x2B001C2A
	.word	0x2A00D00B
	.word	0x1C10D005
	.word	0xC9704649
	.word	0x6809C070
	.word	0x3B016001
	.word	0x2B003210
	.word	0x1C15D1F3
	.word	0x683B6879
	.word	0x428B1C18
	.word	0x3010D002
	.word	0xD1FC4288
	.word	0xD0022B00
	.word	0xF0281C18
	.word	0x986FFCB3
	.word	0x9E6F4440
	.word	0x607D603E
	.word	0x986660F8
	.word	0xFF12F764
	.word	0x28000600
	.word	0xE0A5D100
	.word	0xAC209D00
	.word	0x68EB1C20
	.word	0x4A1A4669
	.word	0xFF94F02B
	.word	0x88026820
	.word	0x692BA814
	.word	0xF02B4669
	.word	0xAC14FF8D
	.word	0x1C211C20
	.word	0xF02B2220
	.word	0xA90CFFC5
	.word	0xC82C1C20
	.word	0xC84CC12C
	.word	0xC860C14C
	.word	0x980EC160
	.word	0x23001C01
	.word	0xD0012900
	.word	0x8F834668
	.word	0x4A0B1C20
	.word	0xFE96F761
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D010
	.word	0x1C08D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x68786001
	.word	0x60783010
	.word	0x0000E06C
	.word	0x00000109
	.word	0x06004620
	.word	0x20019170
	.word	0x6008A923
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A822
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0281C20
	.word	0x46A0FC1D
	.word	0xD1022800
	.word	0xF02C4640
	.word	0x683BF895
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x9E701C2B
	.word	0xD00C42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFC06F028
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0xF7649866
	.word	0x0600FE6D
	.word	0xD1002800
	.word	0x9D00E0A4
	.word	0x1C20AC24
	.word	0x466968EB
	.word	0x005222AD
	.word	0xFEE6F02B
	.word	0x88026820
	.word	0x692BA814
	.word	0xF02B4669
	.word	0xAC14FEDF
	.word	0x1C211C20
	.word	0xF02B2220
	.word	0xA90CFF17
	.word	0xC82C1C20
	.word	0xC84CC12C
	.word	0xC860C14C
	.word	0x980EC160
	.word	0x23001C01
	.word	0xD0012900
	.word	0x8F834668
	.word	0x4A0A1C20
	.word	0xFDE8F761
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D00E
	.word	0x1C08D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x68786001
	.word	0x60783010
	.word	0x0000E06A
	.word	0x060046A0
	.word	0x20019170
	.word	0x6008A927
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A826
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0281C20
	.word	0x46A0FB71
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFFE9
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x9E701C2B
	.word	0xD00C42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFB5AF028
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0xF7649866
	.word	0x0600FDBD
	.word	0xD1002800
	.word	0x9D00E0A2
	.word	0x1C20AC28
	.word	0x466968EB
	.word	0xF02B22CC
	.word	0x6820FE3B
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFE34F02B
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFE6CF02B
	.word	0x1C20A90C
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x1C01980E
	.word	0x29002300
	.word	0x4668D001
	.word	0x1C208F83
	.word	0xF7614A09
	.word	0x46A1FD3D
	.word	0x68F86879
	.word	0xD00D4281
	.word	0xD0052900
	.word	0x46491C08
	.word	0xC01CC91C
	.word	0x60016809
	.word	0x30106878
	.word	0xE0696078
	.word	0x06004720
	.word	0x20019170
	.word	0x6008A92B
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A82A
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0281C20
	.word	0x46A0FAC7
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFF3F
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x9E701C2B
	.word	0xD00C42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFAB0F028
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0xF7649866
	.word	0x0600FD27
	.word	0xD1002800
	.word	0x9D00E0A4
	.word	0x1C20AC2C
	.word	0x466968EB
	.word	0xF02B4A19
	.word	0x6820FD91
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFD8AF02B
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFDC2F02B
	.word	0x1C20A90C
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x1C01980E
	.word	0x29002300
	.word	0x4668D001
	.word	0x1C208F83
	.word	0xF7614A0A
	.word	0x46A1FC93
	.word	0x68F86879
	.word	0xD00F4281
	.word	0xD0052900
	.word	0x46491C08
	.word	0xC01CC91C
	.word	0x60016809
	.word	0x30106878
	.word	0xE06B6078
	.word	0x00000147
	.word	0x060047A0
	.word	0x20019170
	.word	0x6008A92F
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A82E
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0281C20
	.word	0x46A0FA1B
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFE93
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x9E701C2B
	.word	0xD00C42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFA04F028
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0xF7649866
	.word	0x0600FC77
	.word	0xD1002800
	.word	0x9D00E0A4
	.word	0x1C20AC30
	.word	0x466968EB
	.word	0xF02B4A19
	.word	0x6820FCE5
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFCDEF02B
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFD16F02B
	.word	0x1C20A90C
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x1C01980E
	.word	0x29002300
	.word	0x4668D001
	.word	0x1C208F83
	.word	0xF7614A0A
	.word	0x46A1FBE7
	.word	0x68F86879
	.word	0xD00F4281
	.word	0xD0052900
	.word	0x46491C08
	.word	0xC01CC91C
	.word	0x60016809
	.word	0x30106878
	.word	0xE06B6078
	.word	0x00000139
	.word	0x06004820
	.word	0x20019170
	.word	0x6008A933
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A832
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0281C20
	.word	0x46A0F96F
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFDE7
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x9E701C2B
	.word	0xD00C42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xF958F028
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0xF7649866
	.word	0x0600FBC3
	.word	0xD1002800
	.word	0x9D00E0A2
	.word	0x1C20AC34
	.word	0x466968EB
	.word	0xF02B2240
	.word	0x6820FC39
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFC32F02B
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFC6AF02B
	.word	0x1C20A90C
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x1C01980E
	.word	0x29002300
	.word	0x4668D001
	.word	0x1C208F83
	.word	0xF7614A09
	.word	0x46A1FB3B
	.word	0x68F86879
	.word	0xD00D4281
	.word	0xD0052900
	.word	0x46491C08
	.word	0xC01CC91C
	.word	0x60016809
	.word	0x30106878
	.word	0xE0696078
	.word	0x060048A0
	.word	0x20019170
	.word	0x6008A937
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A836
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0281C20
	.word	0x46A0F8C5
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFD3D
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x9E701C2B
	.word	0xD00C42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xF8AEF028
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0xF7649866
	.word	0x0600FB29
	.word	0xD1012800
	.word	0xF95CF001
	.word	0xAC389D00
	.word	0x68EB1C20
	.word	0x22C84669
	.word	0xF02B0052
	.word	0x6820FB8D
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFB86F02B
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFBBEF02B
	.word	0x1C20A90C
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x1C01980E
	.word	0x29002300
	.word	0x4668D001
	.word	0x1C208F83
	.word	0xF7614A14
	.word	0x46A1FA8F
	.word	0x68F86879
	.word	0xD0014281
	.word	0xF8ABF001
	.word	0x20019170
	.word	0x6008A93B
	.word	0x9D70683B
	.word	0x11041AE8
	.word	0x6004A83A
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00E
	.word	0xF0281C20
	.word	0x46A0F825
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFC9D
	.word	0x0000E004
	.word	0x06004920
	.word	0x46802000
	.word	0x956F1C05
	.word	0x1C2B1C1A
	.word	0x42B29E70
	.word	0x2B00D00C
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x98703310
	.word	0xD1F24282
	.word	0x46521C1D
	.word	0x29016811
	.word	0x2D00D109
	.word	0x1C28D005
	.word	0xC9584649
	.word	0x6809C058
	.word	0x35106001
	.word	0x1C0BE010
	.word	0x2B001C2A
	.word	0x2A00D00B
	.word	0x1C10D005
	.word	0xC9704649
	.word	0x6809C070
	.word	0x3B016001
	.word	0x2B003210
	.word	0x1C15D1F3
	.word	0x683B6879
	.word	0x428B1C18
	.word	0xF001D101
	.word	0x3010F8B8
	.word	0xD1FC4288
	.word	0xF8B3F001
	.word	0xA80C490F
	.word	0x23E64A0F
	.word	0xF761011B
	.word	0xAA0CFA1D
	.word	0x68794691
	.word	0x428168F8
	.word	0x2900D016
	.word	0x1C08D005
	.word	0xC938A90C
	.word	0x6809C038
	.word	0x68786001
	.word	0x60783010
	.word	0x30949864
	.word	0x9964906C
	.word	0x916D319C
	.word	0x0000E073
	.word	0x0845B664
	.word	0x06005FC0
	.word	0x20014688
	.word	0x6008A93D
	.word	0x4642683B
	.word	0x11041AD0
	.word	0x6004A83C
	.word	0x4294680A
	.word	0x1C08D200
	.word	0x18206800
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xFF9EF027
	.word	0x280046A2
	.word	0x4650D102
	.word	0xFC16F02B
	.word	0xE001683B
	.word	0x46822000
	.word	0x956F1C05
	.word	0x46AC1C1A
	.word	0x33949B64
	.word	0x9C64936C
	.word	0x946D349C
	.word	0xD00D4542
	.word	0x2D004665
	.word	0x4660D005
	.word	0xC9381C11
	.word	0x6809C038
	.word	0x32106001
	.word	0x44842010
	.word	0xD1F14542
	.word	0x993D4665
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC01CC91C
	.word	0x60016809
	.word	0xE0133510
	.word	0x1C2A4688
	.word	0xD00E2900
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC038C938
	.word	0x60016809
	.word	0x426D2501
	.word	0x321044A8
	.word	0x28004640
	.word	0x1C15D1F0
	.word	0x683B6879
	.word	0x428B1C18
	.word	0x3010D002
	.word	0xD1FC4288
	.word	0xD0022B00
	.word	0xF0271C18
	.word	0x986FFF7F
	.word	0x996F4450
	.word	0x607D6039
	.word	0x2E0160F8
	.word	0xE07ED100
	.word	0xDC022E01
	.word	0xD0042E00
	.word	0x2E02E17E
	.word	0xE0F6D100
	.word	0x490AE17A
	.word	0x4A0AA80C
	.word	0x015B238F
	.word	0xF97EF761
	.word	0x4691AA0C
	.word	0x68F86879
	.word	0xD00B4281
	.word	0xD1002900
	.word	0x1C08E0FA
	.word	0xC938A90C
	.word	0xE0F3C038
	.word	0x0841EF70
	.word	0x06006E20
	.word	0x20019170
	.word	0x6008A93F
	.word	0x9E70683B
	.word	0x11041AF0
	.word	0x6004A83E
	.word	0x468A680A
	.word	0xD2004294
	.word	0x68004650
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0271C20
	.word	0x46A0FF09
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFB81
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0xE0091C2B
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0x42829870
	.word	0x1C1DD1F2
	.word	0x68114652
	.word	0xD1092901
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC058C958
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C0B
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD100428B
	.word	0x3010E0FD
	.word	0xD1FC4288
	.word	0x490AE0F9
	.word	0x4A0AA80C
	.word	0x015B238F
	.word	0xF908F761
	.word	0x4691AA0C
	.word	0x68F86879
	.word	0xD00B4281
	.word	0xD1002900
	.word	0x1C08E084
	.word	0xC938A90C
	.word	0xE07DC038
	.word	0x08420200
	.word	0x06006E20
	.word	0xA9414688
	.word	0x683A600E
	.word	0x1AB04646
	.word	0xA8401104
	.word	0x1C0D6004
	.word	0xA9406808
	.word	0x42841C13
	.word	0x1C29D200
	.word	0x18206808
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xFE92F027
	.word	0x2800946F
	.word	0x1C20D102
	.word	0xFB0AF02B
	.word	0xE002683B
	.word	0x21002000
	.word	0x1C05916F
	.word	0x1C1A46AA
	.word	0x45424653
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45423310
	.word	0x1C1DD1F3
	.word	0x6800A841
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC01CC91C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFE7CF027
	.word	0x4450986F
	.word	0x603E4656
	.word	0x490CE082
	.word	0x4A0CA80C
	.word	0x015B238F
	.word	0xF888F761
	.word	0x4681A80C
	.word	0x68F86879
	.word	0xD00F4281
	.word	0xD0052900
	.word	0xA90C1C08
	.word	0xC01CC91C
	.word	0x60016809
	.word	0x30106878
	.word	0xE06B6078
	.word	0x0841DA7C
	.word	0x06006E20
	.word	0x2001468A
	.word	0x6008A943
	.word	0x4655683A
	.word	0x11041AA8
	.word	0x6004A842
	.word	0x68081C0D
	.word	0x1C13A942
	.word	0xD2004284
	.word	0x68081C29
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0271C20
	.word	0x46A0FE0D
	.word	0xD1022800
	.word	0xF02B4640
	.word	0x683BFA85
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x45521C2B
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45523310
	.word	0x1C1DD1F3
	.word	0x6800A843
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC04CC94C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFDF8F027
	.word	0x4440986F
	.word	0x6039996F
	.word	0x60F8607D
	.word	0x98644956
	.word	0x1C3B2200
	.word	0xFAEEF7FD
	.word	0x9A6C4C54
	.word	0x25FA6810
	.word	0x1940006D
	.word	0xF81CF764
	.word	0x98641C02
	.word	0x1C3B1C21
	.word	0xFAE0F7FD
	.word	0x46992306
	.word	0x9C6CAE0C
	.word	0x252246A2
	.word	0x464846A8
	.word	0x90693001
	.word	0x49491C30
	.word	0xF02B2203
	.word	0x9964F903
	.word	0xF7FC6848
	.word	0x8C00F8C1
	.word	0x4344464C
	.word	0x00644444
	.word	0x69509A64
	.word	0x46531905
	.word	0x21FA6818
	.word	0x18400049
	.word	0xFFF4F763
	.word	0x78011830
	.word	0x786A0109
	.word	0x4010200F
	.word	0x70684308
	.word	0x69909A64
	.word	0x46531905
	.word	0x24FA6818
	.word	0x19000064
	.word	0xFFE2F763
	.word	0x78011830
	.word	0x786A0109
	.word	0x4010200F
	.word	0x70684308
	.word	0x44A82501
	.word	0x28234640
	.word	0x9969D9C8
	.word	0x29084689
	.word	0x4C2DD9BF
	.word	0x68109A6C
	.word	0x006D25FA
	.word	0xF7631940
	.word	0x1C02FFCD
	.word	0x1C219864
	.word	0xF7FD1C3B
	.word	0x2307FA8D
	.word	0xAE0C4699
	.word	0x46A29C6C
	.word	0x46A82531
	.word	0x30014648
	.word	0x1C30906A
	.word	0x22034921
	.word	0xF8B0F02B
	.word	0x68489964
	.word	0xF86EF7FC
	.word	0x464C8C00
	.word	0x44444344
	.word	0x9A640064
	.word	0x19056950
	.word	0x68184653
	.word	0x004921FA
	.word	0xF7631840
	.word	0x1830FFA5
	.word	0x01097801
	.word	0x200F786A
	.word	0x43084010
	.word	0x9A647068
	.word	0x19056990
	.word	0x68184653
	.word	0x006424FA
	.word	0xF7631900
	.word	0x1830FF93
	.word	0x01097801
	.word	0x200F786A
	.word	0x43084010
	.word	0x25017068
	.word	0x464044A8
	.word	0xD9C82833
	.word	0x4689996A
	.word	0xD9BF290A
	.word	0xE14A4C05
	.word	0x08106C8C
	.word	0x08106C24
	.word	0x08106F76
	.word	0x08106C34
	.word	0x08106F79
	.word	0x08106C44
	.word	0xA80C490F
	.word	0x23E64A0F
	.word	0xF760011B
	.word	0xAC0CFF49
	.word	0x687946A0
	.word	0x428168F8
	.word	0x2900D016
	.word	0x1C08D005
	.word	0xC964A90C
	.word	0x6809C064
	.word	0x68786001
	.word	0x60783010
	.word	0x33949B64
	.word	0x9C64936C
	.word	0x946D349C
	.word	0x0000E072
	.word	0x0845C7F4
	.word	0x06005FC0
	.word	0x2001468A
	.word	0x6008A945
	.word	0x4655683A
	.word	0x11041AA8
	.word	0x6004A844
	.word	0x68081C0D
	.word	0x1C13A944
	.word	0xD2004284
	.word	0x68081C29
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0271C20
	.word	0x46A1FCC7
	.word	0xD1022800
	.word	0xF02B4648
	.word	0x683BF93F
	.word	0x2000E001
	.word	0x1C054681
	.word	0x1C1A956F
	.word	0x9E641C2B
	.word	0x966C3694
	.word	0x309C9864
	.word	0x4552906D
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45523310
	.word	0x1C1DD1F3
	.word	0x6800A845
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46411C28
	.word	0xC01CC91C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46411C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFCACF027
	.word	0x4448986F
	.word	0x603E9E6F
	.word	0x60F8607D
	.word	0x9864495D
	.word	0x1C3B2200
	.word	0xF9A2F7FD
	.word	0x996C4C5B
	.word	0x25FA6808
	.word	0x1940006D
	.word	0xFED0F763
	.word	0x98641C02
	.word	0x1C3B1C21
	.word	0xF994F7FD
	.word	0x46912206
	.word	0x9B6CAE0C
	.word	0x2422469A
	.word	0x464D46A0
	.word	0x956B3501
	.word	0x49501C30
	.word	0xF02A2203
	.word	0x9964FFB7
	.word	0xF7FB6848
	.word	0x8C00FF75
	.word	0x4344464C
	.word	0x00644444
	.word	0x69509A64
	.word	0x46531905
	.word	0x21FA6818
	.word	0x18400049
	.word	0xFEA8F763
	.word	0x78011830
	.word	0x786A0109
	.word	0x4010200F
	.word	0x70684308
	.word	0x69909A64
	.word	0x46531905
	.word	0x24FA6818
	.word	0x19000064
	.word	0xFE96F763
	.word	0x78011830
	.word	0x786A0109
	.word	0x4010200F
	.word	0x70684308
	.word	0x44A82501
	.word	0x28234640
	.word	0x996BD9C8
	.word	0x29084689
	.word	0x4C34D9BF
	.word	0x68109A6C
	.word	0x006D25FA
	.word	0xF7631940
	.word	0x1C02FE81
	.word	0x1C219864
	.word	0xF7FD1C3B
	.word	0x2307F941
	.word	0xAE0C4699
	.word	0x46A29C6C
	.word	0x46A82531
	.word	0x30014648
	.word	0x1C30906E
	.word	0x22034928
	.word	0xFF64F02A
	.word	0x68489964
	.word	0xFF22F7FB
	.word	0x464C8C00
	.word	0x44444344
	.word	0x9A640064
	.word	0x19056950
	.word	0x68184653
	.word	0x004921FA
	.word	0xF7631840
	.word	0x1830FE59
	.word	0x01097801
	.word	0x200F786A
	.word	0x43084010
	.word	0x9A647068
	.word	0x19056990
	.word	0x68184653
	.word	0x006424FA
	.word	0xF7631900
	.word	0x1830FE47
	.word	0x01097801
	.word	0x200F786A
	.word	0x43084010
	.word	0x25017068
	.word	0x464044A8
	.word	0xD9C82833
	.word	0x4689996E
	.word	0xD9BF290A
	.word	0x9A6C4C0C
	.word	0x23FA6810
	.word	0x18C0005B
	.word	0xFE26F763
	.word	0x98641C02
	.word	0x1C3B1C21
	.word	0xF8EEF7FD
	.word	0xFCA6F000
	.word	0x08106C94
	.word	0x08106C2C
	.word	0x08106F7C
	.word	0x08106C3C
	.word	0x08106F79
	.word	0x08106C4C
	.word	0x2000AD0C
	.word	0x80A8900C
	.word	0x46A0AC0E
	.word	0x80A0900E
	.word	0x9010A910
	.word	0xA9128088
	.word	0x80889012
	.word	0xD1002E01
	.word	0x2E01E0A7
	.word	0x2E00DC02
	.word	0xE183D008
	.word	0xD1002E02
	.word	0x9E64E148
	.word	0x966D369C
	.word	0xFC7CF000
	.word	0xA8469C00
	.word	0x466968E3
	.word	0xF02A4A24
	.word	0xA846FEAF
	.word	0x88026800
	.word	0x6923A814
	.word	0xF02A4669
	.word	0xAC14FEA7
	.word	0x1C211C20
	.word	0xF02A2220
	.word	0x1C29FEDF
	.word	0xC82C1C20
	.word	0xC84CC12C
	.word	0xC860C14C
	.word	0x990EC160
	.word	0x29002300
	.word	0x4640D001
	.word	0x1C208883
	.word	0xF7604A15
	.word	0x46A1FDB1
	.word	0x68F86879
	.word	0xD0004281
	.word	0x468AE143
	.word	0xA9492001
	.word	0x683A6008
	.word	0x1AB04656
	.word	0xA8481104
	.word	0x1C0D6004
	.word	0xA9486808
	.word	0x42841C13
	.word	0x1C29D200
	.word	0x18206808
	.word	0xD00F2800
	.word	0x1C200104
	.word	0xFB46F027
	.word	0x280046A0
	.word	0x4640D102
	.word	0xFFBEF02A
	.word	0xE005683B
	.word	0x0000012F
	.word	0x06003000
	.word	0x46802000
	.word	0x956F1C05
	.word	0x1C2B1C1A
	.word	0x309C9864
	.word	0x4552906D
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45523310
	.word	0x1C1DD1F3
	.word	0x6800A849
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC01CC91C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFB2AF027
	.word	0x4440986F
	.word	0x603E9E6F
	.word	0x9C00E3D4
	.word	0x68E3A84A
	.word	0x4A1B4669
	.word	0xFE14F02A
	.word	0x6800A84A
	.word	0xA8148802
	.word	0x46696923
	.word	0xFE0CF02A
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFE44F02A
	.word	0x1C201C29
	.word	0xC12CC82C
	.word	0xC12CC82C
	.word	0xC10CC80C
	.word	0x2300990E
	.word	0xD0012900
	.word	0x88AB4645
	.word	0x4A0C1C20
	.word	0xFD16F760
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D012
	.word	0x1C08D005
	.word	0xC94C4649
	.word	0x6809C04C
	.word	0x68786001
	.word	0x60783010
	.word	0x349C9C64
	.word	0xE3A5946D
	.word	0x00000151
	.word	0x06003000
	.word	0xA94D4688
	.word	0x683A600E
	.word	0x1AA84645
	.word	0xA84C1104
	.word	0x1C0D6004
	.word	0xA94C6808
	.word	0x42841C13
	.word	0x1C29D200
	.word	0x18206808
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xFA9AF027
	.word	0x2800946F
	.word	0x1C20D102
	.word	0xFF12F02A
	.word	0xE002683B
	.word	0x26002000
	.word	0x1C05966F
	.word	0x1C1A46AA
	.word	0x98644653
	.word	0x906D309C
	.word	0xD00B4542
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0xD1F34542
	.word	0xA84D1C1D
	.word	0x28016800
	.word	0x2D00D109
	.word	0x1C28D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x35106001
	.word	0x1C03E010
	.word	0x2B001C2A
	.word	0x2A00D00B
	.word	0x1C10D005
	.word	0xC9704649
	.word	0x6809C070
	.word	0x3B016001
	.word	0x2B003210
	.word	0x1C15D1F3
	.word	0x683B6879
	.word	0x428B1C18
	.word	0x3010D002
	.word	0xD1FC4288
	.word	0xD0022B00
	.word	0xF0271C18
	.word	0x986FFA81
	.word	0x46564450
	.word	0xE32B603E
	.word	0xA84E9C00
	.word	0x466968E3
	.word	0x00522288
	.word	0xFD6AF02A
	.word	0x6800A84E
	.word	0xA8148802
	.word	0x46696923
	.word	0xFD62F02A
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFD9AF02A
	.word	0x1C201C29
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x2300990E
	.word	0xD0012900
	.word	0x88834640
	.word	0x4A0B1C20
	.word	0xFC6CF760
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D010
	.word	0x1C08D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x68786001
	.word	0x60783010
	.word	0x359C9D64
	.word	0xE2FB956D
	.word	0x06003000
	.word	0x2001468A
	.word	0x6008A951
	.word	0x4656683A
	.word	0x11041AB0
	.word	0x6004A850
	.word	0x68081C0D
	.word	0x1C13A950
	.word	0xD2004284
	.word	0x68081C29
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0271C20
	.word	0x46A0F9F1
	.word	0xD1022800
	.word	0xF02A4640
	.word	0x683BFE69
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x98641C2B
	.word	0x906D309C
	.word	0xD00B4552
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0xD1F34552
	.word	0xA8511C1D
	.word	0x28016800
	.word	0x2D00D109
	.word	0x1C28D005
	.word	0xC91C4649
	.word	0x6809C01C
	.word	0x35106001
	.word	0x1C03E010
	.word	0x2B001C2A
	.word	0x2A00D00B
	.word	0x1C10D005
	.word	0xC9704649
	.word	0x6809C070
	.word	0x3B016001
	.word	0x2B003210
	.word	0x1C15D1F3
	.word	0x683B6879
	.word	0x428B1C18
	.word	0x3010D002
	.word	0xD1FC4288
	.word	0xD0022B00
	.word	0xF0271C18
	.word	0x986FF9D9
	.word	0x9E6F4440
	.word	0xE283603E
	.word	0x309C9864
	.word	0x2E01906D
	.word	0xE08AD000
	.word	0x490BA80C
	.word	0x23804A0B
	.word	0xFBE0F760
	.word	0x4689A90C
	.word	0x68F86879
	.word	0xD00F4281
	.word	0xD0052900
	.word	0x46491C08
	.word	0xC01CC91C
	.word	0x60016809
	.word	0x30106878
	.word	0xE0726078
	.word	0x06007D00
	.word	0x06007C80
	.word	0xA9534688
	.word	0x683A600E
	.word	0x1AA84645
	.word	0xA8521104
	.word	0x1C0D6004
	.word	0xA9526808
	.word	0x42841C13
	.word	0x1C29D200
	.word	0x18206808
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xF966F027
	.word	0x280046A2
	.word	0x4650D102
	.word	0xFDDEF02A
	.word	0xE001683B
	.word	0x46822000
	.word	0x956F1C05
	.word	0x46AC1C1A
	.word	0x309C9864
	.word	0x4542906D
	.word	0x4661D00D
	.word	0xD0052900
	.word	0x1C114660
	.word	0xC038C938
	.word	0x60016809
	.word	0x20103210
	.word	0x45424484
	.word	0x4665D1F1
	.word	0x6800A853
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC01CC91C
	.word	0x60016809
	.word	0xE0133510
	.word	0x1C2A4680
	.word	0xD00E2800
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC038C938
	.word	0x60016809
	.word	0x426D2501
	.word	0x321044A8
	.word	0x28004640
	.word	0x1C15D1F0
	.word	0x683B6879
	.word	0x428B1C18
	.word	0x3010D002
	.word	0xD1FC4288
	.word	0xD0022B00
	.word	0xF0271C18
	.word	0x986FF949
	.word	0x996F4450
	.word	0x607D6039
	.word	0xAD0C60F8
	.word	0x900C2000
	.word	0xAA0E80A8
	.word	0x900E4690
	.word	0xA9108090
	.word	0x80889010
	.word	0x9012A912
	.word	0x2E018088
	.word	0xE0A0D100
	.word	0xDC022E01
	.word	0xD0042E00
	.word	0x2E02E1E8
	.word	0xE137D100
	.word	0x9C00E1E4
	.word	0x68E3A854
	.word	0x4A184669
	.word	0xFC18F02A
	.word	0x6800A854
	.word	0xA8148802
	.word	0x46696923
	.word	0xFC10F02A
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFC48F02A
	.word	0x1C201C29
	.word	0xC168C868
	.word	0xC12CC82C
	.word	0xC144C844
	.word	0x2300990E
	.word	0xD0012900
	.word	0x88AB4645
	.word	0x4A091C20
	.word	0xFB1AF760
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D00C
	.word	0xE13CD100
	.word	0x46491C08
	.word	0xC04CC94C
	.word	0x0000E135
	.word	0x0000012F
	.word	0x06007C00
	.word	0x2001468A
	.word	0x6008A957
	.word	0x4654683A
	.word	0x11041AA0
	.word	0x6004A856
	.word	0x68081C0D
	.word	0x1C13A956
	.word	0xD2004284
	.word	0x68081C29
	.word	0x28001820
	.word	0x0104D00B
	.word	0xF0271C20
	.word	0x46A0F8A3
	.word	0xD1022800
	.word	0xF02A4640
	.word	0x683BFD1B
	.word	0x2000E001
	.word	0x1C054680
	.word	0x1C1A956F
	.word	0x45521C2B
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45523310
	.word	0x1C1DD1F3
	.word	0x6800A857
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC04CC94C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD100428B
	.word	0x3010E13B
	.word	0xD1FC4288
	.word	0x9C00E137
	.word	0x68E3A858
	.word	0x4A184669
	.word	0xFB80F02A
	.word	0x6800A858
	.word	0xA8148802
	.word	0x46696923
	.word	0xFB78F02A
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFBB0F02A
	.word	0x1C201C29
	.word	0xC12CC82C
	.word	0xC12CC82C
	.word	0xC10CC80C
	.word	0x2300990E
	.word	0xD0012900
	.word	0x88AB4645
	.word	0x4A091C20
	.word	0xFA82F760
	.word	0x687946A1
	.word	0x428168F8
	.word	0x2900D00C
	.word	0xE0A4D100
	.word	0x46491C08
	.word	0xC04CC94C
	.word	0x0000E09D
	.word	0x00000151
	.word	0x06007C00
	.word	0xA95B4688
	.word	0x683A600E
	.word	0x1AA04644
	.word	0xA85A1104
	.word	0x1C0D6004
	.word	0xA95A6808
	.word	0x42841C13
	.word	0x1C29D200
	.word	0x18206808
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xF80CF027
	.word	0x2800946F
	.word	0x1C20D102
	.word	0xFC84F02A
	.word	0xE002683B
	.word	0x25002000
	.word	0x1C05956F
	.word	0x1C1A46AA
	.word	0x45424653
	.word	0x2B00D00B
	.word	0x1C18D005
	.word	0xC9701C11
	.word	0x6809C070
	.word	0x32106001
	.word	0x45423310
	.word	0x1C1DD1F3
	.word	0x6800A85B
	.word	0xD1092801
	.word	0xD0052D00
	.word	0x46491C28
	.word	0xC04CC94C
	.word	0x60016809
	.word	0xE0103510
	.word	0x1C2A1C03
	.word	0xD00B2B00
	.word	0xD0052A00
	.word	0x46491C10
	.word	0xC070C970
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F32B00
	.word	0x68791C15
	.word	0x1C18683B
	.word	0xD002428B
	.word	0x42883010
	.word	0x2B00D1FC
	.word	0x1C18D002
	.word	0xFFF6F026
	.word	0x4450986F
	.word	0xE0A04651
	.word	0xA85C9C00
	.word	0x466968E3
	.word	0x00522288
	.word	0xFAE0F02A
	.word	0x6800A85C
	.word	0xA8148802
	.word	0x46696923
	.word	0xFAD8F02A
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFB10F02A
	.word	0x1C201C29
	.word	0xC12CC82C
	.word	0xC14CC84C
	.word	0xC160C860
	.word	0x2300990E
	.word	0xD0012900
	.word	0x88834640
	.word	0x4A0A1C20
	.word	0xF9E2F760
	.word	0x687946A1
	.word	0x428168F8
	.size func_080A6EC4, .-func_080A6EC4

@ ------------------------------------------------------------
@ func_080A8B5A  @ ROM 0x0A8B5A  (1150 bytes, 418 ins)  [Stan: sub_080A9122 @ 080A9122]
@   refs: 0x080E4E68, 0x08106D4C, 0x08106D78, 0x08106DA4, 0x08106DD0, 0x08106DFC, 0x08106E28, 0x08106E54
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A8B5A
	.type func_080A8B5A, %function
func_080A8B5A:
	cmp	r1, #0
	beq	.L080A8B6A
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A8B6A:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080A8C5C
	.word	0x7C000000
	.word	0x468A0600
	.word	0xA95F2001
	.word	0x683A6008
	.word	0x1AA84655
	.word	0xA85E1104
	.word	0x1C0D6004
	.word	0xA95E6808
	.word	0x42841C13
	.word	0x1C29D200
	.word	0x18206808
	.word	0xD00B2800
	.word	0x1C200104
	.word	0xFF69F026
	.word	0x280046A0
	.word	0x4640D102
	.word	0xFBE1F02A
	.word	0xE001683B
	.word	0x46802000
	.word	0x956F1C05
	.word	0x1C2B1C1A
	.word	0xD00B4552
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC070C970
	.word	0x60016809
	.word	0x33103210
	.word	0xD1F34552
	.word	0xA85F1C1D
	.word	0x28016800
	.word	0x2D00D109
	.word	0x1C28D005
	.word	0xC94C4649
	.word	0x6809C04C
	.word	0x35106001
	.word	0x1C03E010
	.word	0x2B001C2A
	.word	0x2A00D00B
	.word	0x1C10D005
	.word	0xC9704649
	.word	0x6809C070
	.word	0x3B016001
	.word	0x2B003210
	.word	0x1C15D1F3
	.word	0x683B6879
	.word	0x428B1C18
	.word	0x3010D002
	.word	0xD1FC4288
	.word	0xD0022B00
	.word	0xF0261C18
	.word	0x986FFF54
	.word	0x996F4440
	.word	0x607D6039
	.word	0xE00860F8
	.word	0x98644909
	.word	0x1C3B2200
	.word	0xFC49F7FC
	.word	0x329C9A64
	.byte	0x6D
	.byte	0x92
.L080A8C5C:
	ldr	r3, [sp, #0x190]
	ldr	r0, [r3]
	cmp	r0, #8
	bne	.L080A8C66
	b	.L080A8E2A
.L080A8C66:
	cmp	r0, #8
	bgt	.L080A8C74
	cmp	r0, #6
	beq	.L080A8C84
	b	.L080A8E2A
	.word	0x08106C9C
.L080A8C74:
	cmp	r0, #0x1d
	beq	.L080A8C7A
	b	.L080A8E2A
.L080A8C7A:
	ldr	r1, [sp, #0x190]
	adds	r1, #0x98
	movs	r0, #1
	strb	r0, [r1]
	b	.L080A8E2A
.L080A8C84:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x5d
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8CA8
	ldr	r1, [pc, #0x22c]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8CA8
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r1, r1, r4
	bl	func_080D07E4
.L080A8CA8:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x54
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8CCC
	ldr	r1, [pc, #0x20c]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8CCC
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r5, #0xc0
	lsls	r5, r5, #0x13
	adds	r1, r1, r5
	bl	func_080D07E4
.L080A8CCC:
	ldr	r1, [sp, #0x194]
	adds	r1, #0x4e
	ldrh	r0, [r1]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x1e
	adds	r4, r1, #0
	cmp	r0, #1
	bne	.L080A8CF2
	ldr	r1, [pc, #0x1e8]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8CF2
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r6, #0xc0
	lsls	r6, r6, #0x13
	adds	r1, r1, r6
	bl	func_080D07E4
.L080A8CF2:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x4f
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8D16
	ldr	r1, [pc, #0x1c4]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8D16
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r2, #0xc0
	lsls	r2, r2, #0x13
	adds	r1, r1, r2
	bl	func_080D07E4
.L080A8D16:
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8D4C
	ldr	r1, [pc, #0x1a8]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8D36
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r1, r1, r3
	bl	func_080D07E4
.L080A8D36:
	ldr	r1, [pc, #0x198]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8D4C
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r1, r1, r4
	bl	func_080D07E4
.L080A8D4C:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x51
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8D70
	ldr	r1, [pc, #0x178]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8D70
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r5, #0xc0
	lsls	r5, r5, #0x13
	adds	r1, r1, r5
	bl	func_080D07E4
.L080A8D70:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x52
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8D94
	ldr	r1, [pc, #0x14c]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8D94
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r6, #0xc0
	lsls	r6, r6, #0x13
	adds	r1, r1, r6
	bl	func_080D07E4
.L080A8D94:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x55
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8DCE
	ldr	r1, [pc, #0x128]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8DB8
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r2, #0xc0
	lsls	r2, r2, #0x13
	adds	r1, r1, r2
	bl	func_080D07E4
.L080A8DB8:
	ldr	r1, [pc, #0x114]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8DCE
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r1, r1, r3
	bl	func_080D07E4
.L080A8DCE:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x56
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A8DF2
	ldr	r1, [pc, #0xec]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8DF2
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r1, r1, r4
	bl	func_080D07E4
.L080A8DF2:
	ldr	r0, [sp, #0x194]
	adds	r0, #0x4c
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	cmp	r0, #1
	bne	.L080A8E2A
	ldr	r1, [pc, #0xd8]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8E14
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r5, #0xc0
	lsls	r5, r5, #0x13
	adds	r1, r1, r5
	bl	func_080D07E4
.L080A8E14:
	ldr	r1, [pc, #0xb0]
	ldr	r0, [r1, #0x18]
	cmp	r0, #0
	beq	.L080A8E2A
	ldr	r1, [r1, #0x1c]
	lsls	r1, r1, #5
	movs	r6, #0xc0
	lsls	r6, r6, #0x13
	adds	r1, r1, r6
	bl	func_080D07E4
.L080A8E2A:
	ldr	r0, [sp, #0x1b4]
	bl	func_080AA948
	mov	sl, r0
	ldr	r0, [sp, #0x1b4]
	bl	func_080AA954
	str	r0, [sp, #0x19c]
	mov	r1, sl
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080A8E48
	b	.L080A8FC4
.L080A8E48:
	mov	r0, sp
	adds	r0, #0x30
	str	r0, [sp, #0x1a0]
.L080A8E4E:
	mov	r1, sl
	ldr	r0, [r1, #0x10]
	movs	r1, #0
	bl	func_080AA960
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	ldr	r4, [sp]
	add	r0, sp, #0x180
	ldr	r3, [r4, #0xc]
	mov	r1, sp
	bl	func_080D30D0
	add	r0, sp, #0x180
	ldr	r0, [r0]
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x1a0]
	ldr	r3, [r4, #0x10]
	mov	r1, sp
	bl	func_080D30D0
	ldr	r0, [sp, #0x38]
	adds	r1, r0, #0
	mov	r3, sl
	ldrh	r2, [r3, #0x14]
	add	r0, sp, #0x38
	movs	r3, #0
	cmp	r1, #0
	beq	.L080A8E8C
	ldrh	r3, [r0, #4]
.L080A8E8C:
	lsls	r2, r2, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r2, r2, r4
	add	r0, sp, #0x50
	bl	func_08008F14
	add	r5, sp, #0x50
	mov	sb, r5
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L080A8EDC
	cmp	r1, #0
	beq	.L080A8EB6
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A8EB6:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L080A8FAC
	.word	0x6DA40000
	.word	0x6E540810
	.word	0x6D780810
	.word	0x6D4C0810
	.word	0x6DFC0810
	.word	0x6DD00810
	.word	0x6E280810
	.byte	0x10
	.byte	0x08
.L080A8EDC:
	str	r1, [sp, #0x1c0]
	movs	r0, #1
	add	r5, sp, #0x18c
	str	r0, [r5]
	ldr	r2, [r7]
	ldr	r4, [sp, #0x1c0]
	subs	r0, r4, r2
	asrs	r4, r0, #4
	add	r0, sp, #0x188
	str	r4, [r0]
	ldr	r1, [r5]
	adds	r3, r2, #0
	cmp	r4, r1
	bhs	.L080A8EFA
	adds	r0, r5, #0
.L080A8EFA:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080A8F1A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080A8F16
	mov	r0, r8
	bl	func_080D3378
.L080A8F16:
	ldr	r3, [r7]
	b	.L080A8F1E
.L080A8F1A:
	movs	r0, #0
	mov	r8, r0
.L080A8F1E:
	adds	r5, r0, #0
	str	r5, [sp, #0x1bc]
	adds	r2, r3, #0
	adds	r3, r5, #0
	ldr	r5, [sp, #0x1c0]
	cmp	r2, r5
	beq	.L080A8F46
.L080A8F2C:
	cmp	r3, #0
	beq	.L080A8F3C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A8F3C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x1c0]
	cmp	r2, r6
	bne	.L080A8F2C
.L080A8F46:
	adds	r5, r3, #0
	add	r0, sp, #0x18c
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080A8F64
	cmp	r5, #0
	beq	.L080A8F60
	adds	r0, r5, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A8F60:
	adds	r5, #0x10
	b	.L080A8F86
.L080A8F64:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080A8F84
.L080A8F6C:
	cmp	r2, #0
	beq	.L080A8F7C
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080A8F7C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080A8F6C
.L080A8F84:
	adds	r5, r2, #0
.L080A8F86:
	ldr	r1, [r7, #4]
	ldr	r3, [r7]
	adds	r0, r3, #0
	cmp	r3, r1
	beq	.L080A8F96
.L080A8F90:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080A8F90
.L080A8F96:
	cmp	r3, #0
	beq	.L080A8FA0
	adds	r0, r3, #0
	bl	func_080CFAE4
.L080A8FA0:
	ldr	r0, [sp, #0x1bc]
	add	r0, r8
	ldr	r6, [sp, #0x1bc]
	str	r6, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L080A8FAC:
	mov	r0, sl
	bl	func_080E22C8
	mov	sl, r0
	mov	r1, sl
	ldr	r0, [sp, #0x19c]
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080A8FC4
	b	.L080A8E4E
.L080A8FC4:
	ldr	r0, [pc, #0x10]
	str	r0, [sp]
	add	sp, #0x1c4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080A8B5A, .-func_080A8B5A

@ ------------------------------------------------------------
@ func_080A8FDC  @ ROM 0x0A8FDC  (3254 bytes, 635 ins)  [Stan: func_080A95A4 @ 080A95A4]
@   refs: 0x080A9134, 0x080E4E68, 0x08106D4C, 0x08106D78, 0x08106DA4, 0x08106DD0, 0x08106DFC, 0x08106E28 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A8FDC
	.type func_080A8FDC, %function
func_080A8FDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe8
	adds	r7, r0, #0
	str	r1, [sp, #0xd8]
	mov	sb, r2
	adds	r4, r7, #0
	adds	r4, #0x94
	ldr	r0, [r4]
	ldr	r1, [pc, #0x2c]
	adds	r1, r0, r1
	str	r1, [sp, #0xdc]
	ldr	r0, [r7, #4]
	bl	func_080A40D0
	adds	r5, r0, #0
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r6, r0, #0
	ldr	r0, [r4]
	ldr	r4, [r0, #8]
	ldr	r1, [pc, #0x14]
	mov	r0, sp
	bl	func_0805E410
	ldr	r0, [r7]
	cmp	r0, #0x2e
	bgt	.L080A902C
	cmp	r0, #0x2d
	bge	.L080A9032
	b	.L080A9044
	.word	0x0000214C
	.word	0x083ED9FC
.L080A902C:
	cmp	r0, #0x2f
	beq	.L080A903C
	b	.L080A9044
.L080A9032:
	movs	r6, #1
	movs	r2, #1
	str	r2, [sp, #0xd8]
	movs	r4, #0
	b	.L080A9044
.L080A903C:
	movs	r6, #3
	movs	r3, #1
	str	r3, [sp, #0xd8]
	movs	r4, #4
.L080A9044:
	ldr	r0, [r7, #4]
	cmp	r0, #0x10
	beq	.L080A905E
	cmp	r0, #0x11
	beq	.L080A909C
	ldr	r4, [sp, #0xd8]
	cmp	r4, #0
	blt	.L080A9116
	cmp	r4, #2
	ble	.L080A90F0
	cmp	r4, #3
	beq	.L080A9104
	b	.L080A9116
.L080A905E:
	ldr	r0, [sp, #0xd8]
	cmp	r0, #0
	blt	.L080A9116
	cmp	r0, #2
	ble	.L080A906E
	cmp	r0, #3
	beq	.L080A9084
	b	.L080A9116
.L080A906E:
	cmp	r4, #0
	bne	.L080A907A
	ldr	r0, [r5, #4]
	mov	r1, sb
	lsls	r2, r1, #2
	b	.L080A90F6
.L080A907A:
	ldr	r0, [pc, #4]
	b	.L080A90F2
	.word	0xAB8C0000
	.byte	0x49
	.byte	0x08
.L080A9084:
	cmp	r4, #0
	bne	.L080A9090
	ldr	r0, [r5, #8]
	mov	r4, sb
	lsls	r2, r4, #2
	b	.L080A90F6
.L080A9090:
	ldr	r0, [pc, #4]
	mov	r1, sb
	lsls	r2, r1, #2
	b	.L080A90F6
	.word	0x0849ACBC
.L080A909C:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x5d
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A90B4
	ldr	r0, [pc, #4]
	b	.L080A90F2
	.word	0xAD480000
	.byte	0x49
	.byte	0x08
.L080A90B4:
	ldr	r0, [sp, #0xd8]
	cmp	r0, #0
	blt	.L080A9116
	cmp	r0, #2
	ble	.L080A90C4
	cmp	r0, #3
	beq	.L080A90D8
	b	.L080A9116
.L080A90C4:
	cmp	r4, #0
	bne	.L080A90D0
	ldr	r0, [r5, #4]
	mov	r1, sb
	lsls	r2, r1, #2
	b	.L080A90F6
.L080A90D0:
	ldr	r0, [pc, #0]
	b	.L080A90F2
	.word	0x0849D0E0
.L080A90D8:
	cmp	r4, #0
	bne	.L080A90E4
	ldr	r0, [r5, #8]
	mov	r4, sb
	lsls	r2, r4, #2
	b	.L080A90F6
.L080A90E4:
	ldr	r0, [pc, #4]
	mov	r1, sb
	lsls	r2, r1, #2
	b	.L080A90F6
	.word	0x0849D214
.L080A90F0:
	ldr	r0, [r5, #4]
.L080A90F2:
	mov	r3, sb
	lsls	r2, r3, #2
.L080A90F6:
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D07E4
	b	.L080A9116
.L080A9104:
	ldr	r0, [r5, #8]
	mov	r4, sb
	lsls	r2, r4, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D07E4
.L080A9116:
	ldr	r0, [r7, #4]
	movs	r1, #0x9c
	adds	r1, r1, r7
	mov	r8, r1
	cmp	r0, #0x33
	bls	.L080A9124
	b	.L080A987A
.L080A9124:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080A9134
	.word	0x080A9204
	.word	0x080A9314
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A957C
	.word	0x080A987A
	.word	0x080A957C
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A93A4
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A96F4
	.word	0x080A96F4
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A987A
	.word	0x080A9420
	.word	0x2A039A36
	.word	0x4807D010
	.word	0x009C464B
	.word	0x351C1C3D
	.word	0x68091929
	.word	0x00522280
	.word	0x22601889
	.word	0xFE24F75F
	.word	0x0000E00F
	.word	0x0845C4C4
	.word	0x464B4809
	.word	0x1C3D009C
	.word	0x1929351C
	.word	0x22806809
	.word	0x18890052
	.word	0xF75F2260
	.word	0x2E01FE13
	.word	0x2E01D012
	.word	0x2E00DC04
	.word	0xE022D005
	.word	0x0845C6A4
	.word	0xD0152E02
	.word	0x4803E01D
	.word	0x68091929
	.word	0x005B23B0
	.word	0xE00718C9
	.word	0x08420150
	.word	0x19294804
	.word	0x22B06809
	.word	0x18890052
	.word	0xF75F2280
	.word	0xE00AFDF5
	.word	0x084213E0
	.word	0x1929481E
	.word	0x23B06809
	.word	0x18C9005B
	.word	0xF75F2280
	.word	0x209CFDE9
	.word	0x468019C0
	.word	0x29039936
	.word	0xE2E8D000
	.word	0xAA1C192C
	.word	0x7811230A
	.word	0x42402020
	.word	0x43184008
	.word	0x23A07010
	.word	0x8811009B
	.word	0x40084811
	.word	0x80104318
	.word	0x46926820
	.word	0x961D4E0F
	.word	0xAB14AA0C
	.word	0xD003429A
	.word	0x32028016
	.word	0xD1FB429A
	.word	0x22902609
	.word	0x18840052
	.word	0x46504D09
	.word	0x1C206803
	.word	0x1C22A90C
	.word	0xFEF0F029
	.word	0x36013420
	.word	0xD3F42E0F
	.word	0x0000E2BB
	.word	0x0841EC5C
	.word	0xFFFFFC1F
	.word	0x000014A5
	.word	0x03000C2C
	.word	0x4649481F
	.word	0x1C39008A
	.word	0x188C311C
	.word	0x22806821
	.word	0x18890052
	.word	0xF75F2260
	.word	0x239CFD9F
	.word	0x469819DB
	.word	0x28039836
	.word	0xE29ED000
	.word	0x230AAA1E
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48118811
	.word	0x43184008
	.word	0x68208010
	.word	0x4C0F4692
	.word	0xAA0C941F
	.word	0x429AAB14
	.word	0x8014D003
	.word	0x429A3202
	.word	0x2508D1FB
	.word	0x00492180
	.word	0x4E091844
	.word	0x68134652
	.word	0xA90C1C20
	.word	0xF0291C22
	.word	0x3420FEA9
	.word	0x2D0F3501
	.word	0xE272D3F4
	.word	0x0845D654
	.word	0xFFFFFC1F
	.word	0x000014A5
	.word	0x03000C2C
	.word	0x2B039B36
	.word	0x2E00D016
	.word	0x2E02D002
	.word	0xE0FED004
	.word	0xE0154800
	.word	0x08470E40
	.word	0x464B4805
	.word	0x1C39009A
	.word	0x1889311C
	.word	0x31C06809
	.word	0xF75F2220
	.word	0xE0EEFD4D
	.word	0x08470E80
	.word	0xD0022E00
	.word	0xD0112E02
	.word	0x4807E248
	.word	0x008A4649
	.word	0x311C1C39
	.word	0x68091889
	.word	0x222031C0
	.word	0xFD3AF75F
	.word	0x19D2229C
	.word	0xE23C4690
	.word	0x08470E60
	.word	0x464B4805
	.word	0x1C39009A
	.word	0x1889311C
	.word	0x31C06809
	.word	0xF75F2220
	.word	0xE0CAFD29
	.word	0x08470EA0
	.word	0x4680A80C
	.word	0x900C2000
	.word	0x80884641
	.word	0x900EA90E
	.word	0xAA108088
	.word	0x90104692
	.word	0xA9128090
	.word	0x80889012
	.word	0xD0392E01
	.word	0xDC022E01
	.word	0xD0032E00
	.word	0x2E02E0AB
	.word	0xE0AED064
	.word	0xAC209D00
	.word	0x68EB1C20
	.word	0x4A154669
	.word	0xFE36F029
	.word	0x88026820
	.word	0x692BA814
	.word	0xF0294669
	.word	0xAC14FE2F
	.word	0x1C211C20
	.word	0xF0292220
	.word	0x4640FE67
	.word	0xC00ECC0E
	.word	0xC00ECC0E
	.word	0xC006CC06
	.word	0x464C9B10
	.word	0x1C3800A1
	.word	0x1840301C
	.word	0x22B06800
	.word	0x18810052
	.word	0x2B002200
	.word	0x4654D001
	.word	0x1C1888A2
	.word	0xFCDEF75F
	.word	0x0000E1E0
	.word	0x0000012F
	.word	0xAC229D00
	.word	0x68EB1C20
	.word	0x4A154669
	.word	0xFE04F029
	.word	0x88026820
	.word	0x692BA814
	.word	0xF0294669
	.word	0xAC14FDFD
	.word	0x1C211C20
	.word	0xF0292220
	.word	0x4640FE35
	.word	0xC00ECC0E
	.word	0xC00ECC0E
	.word	0xC006CC06
	.word	0x464C9B10
	.word	0x1C3800A1
	.word	0x1840301C
	.word	0x22B06800
	.word	0x18810052
	.word	0x2B002200
	.word	0x4654D001
	.word	0x1C1888A2
	.word	0xFCACF75F
	.word	0x0000E1AE
	.word	0x00000151
	.word	0xAC249D00
	.word	0x68EB1C20
	.word	0x22884669
	.word	0xF0290052
	.word	0x6820FDD1
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFDCAF029
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFE02F029
	.word	0xCC0E4640
	.word	0xCC0EC00E
	.word	0xCC06C00E
	.word	0x9B10C006
	.word	0x00A1464C
	.word	0x301C1C38
	.word	0x68001840
	.word	0x005222B0
	.word	0x22001881
	.word	0xD0012B00
	.word	0x88A24654
	.word	0xF75F1C18
	.word	0xE17BFC79
	.word	0x4688A90C
	.word	0x900C2000
	.word	0xA90E8088
	.word	0x8088900E
	.word	0x4692AA10
	.word	0x80909010
	.word	0x9012A912
	.word	0x2E018088
	.word	0x2E01D041
	.word	0x2E00DC05
	.word	0x239CD009
	.word	0x469819DB
	.word	0x2E02E165
	.word	0x249CD06B
	.word	0x46A019E4
	.word	0x2298E15F
	.word	0x98360052
	.word	0xD0002803
	.word	0x9D003A01
	.word	0x1C20AC26
	.word	0x466968EB
	.word	0xFD7EF029
	.word	0x88026820
	.word	0x692BA814
	.word	0xF0294669
	.word	0xAC14FD77
	.word	0x1C211C20
	.word	0xF0292220
	.word	0x4640FDAF
	.word	0xC00ECC0E
	.word	0xC00ECC0E
	.word	0xC006CC06
	.word	0x464C9B10
	.word	0x1C3800A1
	.word	0x1840301C
	.word	0x22B06800
	.word	0x18810052
	.word	0x2B002200
	.word	0x4654D001
	.word	0x1C1888A2
	.word	0xFC26F75F
	.word	0x22A9E128
	.word	0x99360052
	.word	0xD0002903
	.word	0x9D003A01
	.word	0x1C20AC28
	.word	0x466968EB
	.word	0xFD4AF029
	.word	0x88026820
	.word	0x692BA814
	.word	0xF0294669
	.word	0xAC14FD43
	.word	0x1C211C20
	.word	0xF0292220
	.word	0x4640FD7B
	.word	0xC00ECC0E
	.word	0xC00ECC0E
	.word	0xC00CCC0C
	.word	0x464C9B10
	.word	0x1C3800A1
	.word	0x1840301C
	.word	0x22B06800
	.word	0x18810052
	.word	0x2B002200
	.word	0x4654D001
	.word	0x1C1888A2
	.word	0xFBF2F75F
	.word	0x4A19E0F4
	.word	0x29039936
	.word	0x3A01D000
	.word	0xAC2A9D00
	.word	0x68EB1C20
	.word	0xF0294669
	.word	0x6820FD17
	.word	0xA8148802
	.word	0x4669692B
	.word	0xFD10F029
	.word	0x1C20AC14
	.word	0x22201C21
	.word	0xFD48F029
	.word	0xCC0E4640
	.word	0xCC0EC00E
	.word	0xCC0CC00E
	.word	0x9B10C00C
	.word	0x00A1464C
	.word	0x301C1C38
	.word	0x68001840
	.word	0x005222B0
	.word	0x22001881
	.word	0xD0012B00
	.word	0x88A24654
	.word	0xF75F1C18
	.word	0xE0C1FBBF
	.word	0x00000111
	.word	0x468AA90C
	.word	0x900C2000
	.word	0xA90E8088
	.word	0x8088900E
	.word	0x3240466A
	.word	0x90109238
	.word	0xA9128090
	.word	0x80889012
	.word	0xAC2C9D00
	.word	0x68EB1C20
	.word	0x4AE34669
	.word	0xFCD6F029
	.word	0x88026820
	.word	0x692BA814
	.word	0xF0294669
	.word	0xAE14FCCF
	.word	0x1C311C30
	.word	0xF0292220
	.word	0x4651FD07
	.word	0xC81C1C30
	.word	0xC81CC11C
	.word	0xC818C11C
	.word	0x9810C118
	.word	0x46481C03
	.word	0x1C380081
	.word	0x1840301C
	.word	0x68004680
	.word	0x005222A0
	.word	0x22001881
	.word	0xD0012B00
	.word	0x88A29C38
	.word	0xF75F1C18
	.word	0x9D00FB7B
	.word	0x1C20AC2E
	.word	0x466968EB
	.word	0xF0294ACB
	.word	0x6820FCA5
	.word	0x1C308802
	.word	0x4669692B
	.word	0xFC9EF029
	.word	0x1C311C30
	.word	0xF0292220
	.word	0x4651FCD7
	.word	0xC81C1C30
	.word	0xC81CC11C
	.word	0xC80CC11C
	.word	0x9B10C10C
	.word	0x68204644
	.word	0x005222B0
	.word	0x22001881
	.word	0xD0012B00
	.word	0x88A29C38
	.word	0xF75F1C18
	.word	0x9D00FB51
	.word	0x1C20AC30
	.word	0x466968EB
	.word	0xF0292240
	.word	0x6820FC7B
	.word	0x1C308802
	.word	0x4669692B
	.word	0xFC74F029
	.word	0x1C311C30
	.word	0xF0292220
	.word	0x4651FCAD
	.word	0xC81C1C30
	.word	0xC81CC11C
	.word	0xC80CC11C
	.word	0x9B10C10C
	.word	0x68204644
	.word	0x005222C0
	.word	0x22001881
	.word	0xD0012B00
	.word	0x88A29C38
	.word	0xF75F1C18
	.word	0x9D00FB27
	.word	0x1C20AC32
	.word	0x466968EB
	.word	0x005222C8
	.word	0xFC50F029
	.word	0x88026820
	.word	0x692B1C30
	.word	0xF0294669
	.word	0x1C30FC49
	.word	0x22201C31
	.word	0xFC82F029
	.word	0x1C304651
	.word	0xC11CC81C
	.word	0xC11CC81C
	.word	0xC10CC80C
	.word	0x46449B10
	.word	0x22D06820
	.word	0x18810052
	.word	0x2B002200
	.word	0x9C38D001
	.word	0x1C1888A2
	.word	0xFAFCF75F
	.word	0x19C0209C
	.byte	0x80
	.byte	0x46
.L080A987A:
	ldr	r0, [r7]
	cmp	r0, #6
	beq	.L080A9882
	b	.L080A9BDE
.L080A9882:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x5d
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A98DC
	ldr	r2, [pc, #0x220]
	movs	r0, #0
	ldr	r1, [sp, #0xd8]
	cmp	r1, #3
	bne	.L080A989C
	movs	r0, #4
.L080A989C:
	adds	r1, r2, #0
	adds	r1, #0x20
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080A98DC
	adds	r0, r2, #0
	adds	r0, #0x29
	ldrb	r0, [r0]
	lsls	r4, r0, #8
	movs	r0, #0
	ldr	r3, [sp, #0xd8]
	cmp	r3, #3
	bne	.L080A98BA
	movs	r0, #4
.L080A98BA:
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	r3, sb
	lsls	r1, r3, #2
	adds	r3, r7, #0
	adds	r3, #0x1c
	adds	r3, r3, r1
	adds	r1, r2, #0
	adds	r1, #0x28
	ldrb	r2, [r1]
	subs	r2, #1
	lsls	r2, r2, #5
	ldr	r1, [r3]
	adds	r1, r1, r2
	lsrs	r2, r4, #3
	bl	func_08008E6C
.L080A98DC:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x54
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A9918
	ldr	r3, [pc, #0x1cc]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9918
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9918:
	ldr	r1, [sp, #0xdc]
	adds	r1, #0x4e
	ldrh	r0, [r1]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x1e
	adds	r5, r1, #0
	cmp	r0, #1
	bne	.L080A9956
	ldr	r3, [pc, #0x190]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9956
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9956:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x4f
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A9992
	ldr	r3, [pc, #0x154]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9992
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9992:
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A99F8
	ldr	r3, [pc, #0x120]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A99CA
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A99CA:
	ldr	r3, [pc, #0xf8]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A99F8
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A99F8:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x51
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A9A34
	ldr	r3, [pc, #0xc0]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9A34
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9A34:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x52
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A9A70
	ldr	r3, [pc, #0x7c]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9A70
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9A70:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x55
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A9AFE
	ldr	r3, [pc, #0x40]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9AD0
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	b	.L080A9ACC
	.word	0x01090000
	.word	0x01470000
	.word	0x6DA40000
	.word	0x6E540810
	.word	0x6D780810
	.word	0x6D4C0810
	.word	0x6DFC0810
	.word	0x6DD00810
	.byte	0x10
	.byte	0x08
.L080A9ACC:
	bl	func_08008E6C
.L080A9AD0:
	ldr	r3, [pc, #0x1c0]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9AFE
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9AFE:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x56
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080A9B3A
	ldr	r3, [pc, #0x188]
	ldr	r4, [r3, #0x20]
	cmp	r4, #0
	beq	.L080A9B3A
	adds	r0, r3, #0
	adds	r0, #0x29
	ldrb	r2, [r0]
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r1, r7, #0
	adds	r1, #0x1c
	adds	r1, r1, r0
	adds	r0, r3, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	subs	r0, #1
	lsls	r0, r0, #5
	ldr	r1, [r1]
	adds	r1, r1, r0
	lsls	r2, r2, #5
	adds	r0, r4, #0
	bl	func_08008E6C
.L080A9B3A:
	ldr	r0, [sp, #0xdc]
	adds	r0, #0x4c
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	cmp	r0, #1
	bne	.L080A9BDE
	ldr	r2, [pc, #0x154]
	movs	r0, #0
	ldr	r3, [sp, #0xd8]
	cmp	r3, #3
	bne	.L080A9B52
	movs	r0, #4
.L080A9B52:
	adds	r1, r2, #0
	adds	r1, #0x20
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080A9B92
	adds	r0, r2, #0
	adds	r0, #0x29
	ldrb	r0, [r0]
	lsls	r4, r0, #8
	movs	r0, #0
	ldr	r3, [sp, #0xd8]
	cmp	r3, #3
	bne	.L080A9B70
	movs	r0, #4
.L080A9B70:
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	r3, sb
	lsls	r1, r3, #2
	adds	r3, r7, #0
	adds	r3, #0x1c
	adds	r3, r3, r1
	adds	r1, r2, #0
	adds	r1, #0x28
	ldrb	r2, [r1]
	subs	r2, #1
	lsls	r2, r2, #5
	ldr	r1, [r3]
	adds	r1, r1, r2
	lsrs	r2, r4, #3
	bl	func_08008E6C
.L080A9B92:
	ldr	r2, [pc, #0x10c]
	movs	r0, #0
	ldr	r4, [sp, #0xd8]
	cmp	r4, #3
	bne	.L080A9B9E
	movs	r0, #4
.L080A9B9E:
	adds	r1, r2, #0
	adds	r1, #0x20
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080A9BDE
	adds	r0, r2, #0
	adds	r0, #0x29
	ldrb	r0, [r0]
	lsls	r4, r0, #8
	movs	r0, #0
	ldr	r3, [sp, #0xd8]
	cmp	r3, #3
	bne	.L080A9BBC
	movs	r0, #4
.L080A9BBC:
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	r3, sb
	lsls	r1, r3, #2
	adds	r3, r7, #0
	adds	r3, #0x1c
	adds	r3, r3, r1
	adds	r1, r2, #0
	adds	r1, #0x28
	ldrb	r2, [r1]
	subs	r2, #1
	lsls	r2, r2, #5
	ldr	r1, [r3]
	adds	r1, r1, r2
	lsrs	r2, r4, #3
	bl	func_08008E6C
.L080A9BDE:
	mov	r0, r8
	bl	func_080AA948
	adds	r5, r0, #0
	mov	r0, r8
	bl	func_080AA954
	mov	r8, r0
	adds	r1, r5, #0
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080A9C74
	mov	r4, sp
	adds	r4, #0x30
	str	r4, [sp, #0xe4]
	mov	r0, sb
	lsls	r1, r0, #2
	adds	r0, r7, #0
	adds	r0, #0x1c
	adds	r0, r0, r1
	mov	sl, r0
.L080A9C0C:
	ldr	r0, [r5, #0x10]
	adds	r6, r5, #0
	adds	r6, #0x14
	movs	r1, #0
	ldr	r2, [sp, #0xd8]
	cmp	r2, #3
	bne	.L080A9C1C
	movs	r1, #1
.L080A9C1C:
	bl	func_080AA960
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	ldr	r4, [sp]
	add	r0, sp, #0xd0
	ldr	r3, [r4, #0xc]
	mov	r1, sp
	bl	func_080D30D0
	add	r0, sp, #0xd0
	ldr	r0, [r0]
	ldrh	r2, [r0]
	ldr	r0, [sp, #0xe4]
	ldr	r3, [r4, #0x10]
	mov	r1, sp
	bl	func_080D30D0
	ldr	r3, [sp, #0x40]
	ldrb	r0, [r6, #2]
	lsls	r0, r0, #5
	mov	r4, sl
	ldr	r1, [r4]
	adds	r1, r1, r0
	add	r0, sp, #0x40
	movs	r2, #0
	cmp	r3, #0
	beq	.L080A9C58
	ldrh	r2, [r0, #4]
.L080A9C58:
	adds	r0, r3, #0
	bl	func_08008E6C
	adds	r0, r5, #0
	bl	func_080E22C8
	adds	r5, r0, #0
	adds	r1, r5, #0
	mov	r0, r8
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080A9C0C
.L080A9C74:
	adds	r0, r7, #0
	ldr	r1, [sp, #0xd8]
	mov	r2, sb
	bl	func_080A9CA8
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	add	sp, #0xe8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08106DFC
	.word	0x08106D4C
	.word	0x08106E28
	.word	0x08106D78
	.word	0x080E4E68
	.size func_080A8FDC, .-func_080A8FDC

@ ------------------------------------------------------------
@ func_080A9CA8  @ ROM 0x0A9CA8  (706 bytes, 324 ins)  [Stan: func_080AA270 @ 080AA270]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A9CA8
	.type func_080A9CA8, %function
func_080A9CA8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x4c
	adds	r6, r0, #0
	adds	r5, r1, #0
	mov	sb, r2
	adds	r4, r6, #0
	adds	r4, #0x94
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	sl, r0
	ldr	r1, [r6]
	ldr	r0, [r4]
	adds	r0, #8
	cmp	r1, #0x2e
	beq	.L080A9CE4
	cmp	r1, #0x2e
	ble	.L080A9CDC
	cmp	r1, #0x2f
	beq	.L080A9CE8
	b	.L080A9CEC
.L080A9CDC:
	cmp	r1, #0x2c
	blt	.L080A9CEC
	movs	r7, #0
	b	.L080A9CEE
.L080A9CE4:
	movs	r7, #1
	b	.L080A9CEE
.L080A9CE8:
	movs	r7, #2
	b	.L080A9CEE
.L080A9CEC:
	ldr	r7, [r0]
.L080A9CEE:
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	movs	r4, #1
	adds	r1, r4, #0
	eors	r1, r0
	mov	r8, r1
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	adds	r1, r4, #0
	eors	r1, r0
	str	r1, [sp, #0x48]
	movs	r4, #0
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080A9D28
	subs	r0, r7, #1
	cmp	r0, #1
	bhi	.L080A9D28
	movs	r4, #1
.L080A9D28:
	cmp	r4, #0
	beq	.L080A9D94
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r3, r6, #0
	adds	r3, #0x1c
	adds	r3, r3, r0
	add	r2, sp, #0x20
	movs	r4, #0xa
	ldrb	r1, [r2]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	movs	r4, #0xa0
	lsls	r4, r4, #2
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x38]
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	ldr	r0, [r3]
	adds	r6, r2, #0
	ldr	r2, [pc, #0x30]
	str	r2, [sp, #0x24]
	mov	r1, sp
	adds	r5, r6, #0
	cmp	sp, r6
	beq	.L080A9D6C
.L080A9D64:
	strh	r2, [r1]
	adds	r1, #2
	cmp	r1, r5
	bne	.L080A9D64
.L080A9D6C:
	movs	r5, #0
	adds	r4, r0, #0
	ldr	r7, [pc, #0x1c]
.L080A9D72:
	ldr	r3, [r6]
	adds	r0, r4, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D30E0
	adds	r4, #0x20
	adds	r5, #1
	cmp	r5, #0xf
	blo	.L080A9D72
	b	.L080A9F5A
	.word	0xFFFFFC1F
	.word	0x000031AE
	.word	0x03000C2C
.L080A9D94:
	mov	r0, r8
	cmp	r0, #0
	beq	.L080A9E72
	cmp	r5, #1
	beq	.L080A9E72
	cmp	r5, #1
	bgt	.L080A9DA8
	cmp	r5, #0
	beq	.L080A9DAE
	b	.L080A9E72
.L080A9DA8:
	cmp	r5, #2
	beq	.L080A9E14
	b	.L080A9E72
.L080A9DAE:
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r3, r6, #0
	adds	r3, #0x1c
	adds	r3, r3, r0
	add	r2, sp, #0x28
	movs	r4, #9
	ldrb	r1, [r2]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	movs	r4, #0xa8
	lsls	r4, r4, #2
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x3c]
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	ldr	r0, [r3]
	mov	r8, r2
	adds	r4, #0x23
	str	r4, [sp, #0x2c]
	mov	r1, sp
	add	r2, sp, #0x20
	cmp	sp, r2
	beq	.L080A9DEE
.L080A9DE6:
	strh	r4, [r1]
	adds	r1, #2
	cmp	r1, r2
	bne	.L080A9DE6
.L080A9DEE:
	movs	r5, #0
	adds	r4, r0, #0
	ldr	r7, [pc, #0x1c]
.L080A9DF4:
	mov	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D30E0
	adds	r4, #0x20
	adds	r5, #1
	cmp	r5, #0xf
	blo	.L080A9DF4
	b	.L080A9E72
	.word	0xFFFFFC1F
	.word	0x03000C2C
.L080A9E14:
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r3, r6, #0
	adds	r3, #0x1c
	adds	r3, r3, r0
	add	r2, sp, #0x30
	movs	r4, #3
	ldrb	r1, [r2]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	movs	r4, #0xd8
	lsls	r4, r4, #2
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x50]
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	ldr	r3, [r3]
	mov	r8, r2
	movs	r0, #0x1f
	str	r0, [sp, #0x34]
	mov	r0, sp
	add	r1, sp, #0x20
	cmp	sp, r1
	beq	.L080A9E56
	movs	r2, #0x1f
.L080A9E4E:
	strh	r2, [r0]
	adds	r0, #2
	cmp	r0, r1
	bne	.L080A9E4E
.L080A9E56:
	movs	r5, #0
	adds	r4, r3, #0
	ldr	r7, [pc, #0x30]
.L080A9E5C:
	mov	r0, r8
	ldr	r3, [r0]
	adds	r0, r4, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D30E0
	adds	r4, #0x20
	adds	r5, #1
	cmp	r5, #0xf
	blo	.L080A9E5C
.L080A9E72:
	ldr	r1, [sp, #0x48]
	cmp	r1, #0
	beq	.L080A9F5A
	mov	r0, sl
	cmp	r0, #1
	beq	.L080A9F5A
	cmp	r0, #1
	bgt	.L080A9E90
	cmp	r0, #0
	beq	.L080A9E98
	b	.L080A9F5A
	.word	0xFFFFFC1F
	.word	0x03000C2C
.L080A9E90:
	mov	r1, sl
	cmp	r1, #2
	beq	.L080A9F00
	b	.L080A9F5A
.L080A9E98:
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r3, r6, #0
	adds	r3, #0x1c
	adds	r3, r3, r0
	add	r2, sp, #0x38
	movs	r4, #4
	ldrb	r1, [r2]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	movs	r4, #0xd0
	lsls	r4, r4, #2
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x38]
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	ldr	r0, [r3]
	adds	r7, r2, #0
	ldr	r5, [pc, #0x30]
	str	r5, [sp, #0x3c]
	mov	r1, sp
	add	r2, sp, #0x20
	cmp	sp, r2
	beq	.L080A9ED8
.L080A9ED0:
	strh	r5, [r1]
	adds	r1, #2
	cmp	r1, r2
	bne	.L080A9ED0
.L080A9ED8:
	movs	r5, #0
	adds	r4, r0, #0
	ldr	r6, [pc, #0x1c]
.L080A9EDE:
	ldr	r3, [r7]
	adds	r0, r4, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D30DC
	adds	r4, #0x20
	adds	r5, #1
	cmp	r5, #0xf
	blo	.L080A9EDE
	b	.L080A9F5A
	.word	0xFFFFFC1F
	.word	0x000003DF
	.word	0x03000C2C
.L080A9F00:
	mov	r1, sb
	lsls	r0, r1, #2
	adds	r3, r6, #0
	adds	r3, #0x1c
	adds	r3, r3, r0
	add	r2, sp, #0x40
	movs	r4, #4
	ldrb	r1, [r2]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	movs	r4, #0xd0
	lsls	r4, r4, #2
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x48]
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	ldr	r0, [r3]
	adds	r7, r2, #0
	ldr	r5, [pc, #0x40]
	str	r5, [sp, #0x44]
	mov	r1, sp
	add	r2, sp, #0x20
	cmp	sp, r2
	beq	.L080A9F40
.L080A9F38:
	strh	r5, [r1]
	adds	r1, #2
	cmp	r1, r2
	bne	.L080A9F38
.L080A9F40:
	movs	r5, #0
	adds	r4, r0, #0
	ldr	r6, [pc, #0x2c]
.L080A9F46:
	ldr	r3, [r7]
	adds	r0, r4, #0
	mov	r1, sp
	adds	r2, r4, #0
	bl	func_080D30DC
	adds	r4, #0x20
	adds	r5, #1
	cmp	r5, #0xf
	blo	.L080A9F46
.L080A9F5A:
	add	sp, #0x4c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC1F
	.word	0x0000559F
	.word	0x03000C2C
	.size func_080A9CA8, .-func_080A9CA8

@ ------------------------------------------------------------
@ func_080A9F78  @ ROM 0x0A9F78  (398 bytes, 114 ins)  [Stan: func_080AA540 @ 080AA540]
@   refs: 0x080AA014
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080A9F78
	.type func_080A9F78, %function
func_080A9F78:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	mov	sb, r0
	mov	sl, r1
	adds	r7, r2, #0
	str	r3, [sp]
	ldr	r5, [sp, #0x24]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	mov	r8, r0
	cmp	r5, #0
	beq	.L080A9FF4
	subs	r0, r7, #1
	mov	r1, r8
	muls	r1, r0, r1
	adds	r0, r1, #0
	mov	r2, sb
	ldr	r1, [r2, #0x18]
	lsls	r0, r0, #1
	mov	r3, sl
	lsls	r4, r3, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	adds	r1, r5, #0
	movs	r2, #4
	bl	func_080D314C
	mov	r0, r8
	muls	r0, r7, r0
	mov	r2, sb
	ldr	r1, [r2, #0x14]
	lsls	r0, r0, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	adds	r1, r5, #4
	movs	r2, #4
	bl	func_080D314C
	adds	r0, r7, #1
	mov	r3, r8
	muls	r3, r0, r3
	adds	r0, r3, #0
	mov	r2, sb
	ldr	r1, [r2, #0x14]
	lsls	r0, r0, #1
	adds	r4, r4, r1
	adds	r0, r0, r4
	adds	r1, r5, #0
	adds	r1, #8
	movs	r2, #4
	bl	func_080D314C
	mov	r1, sb
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080A9FF4:
	movs	r3, #0
	mov	ip, r3
	mov	r6, r8
	muls	r6, r7, r6
	adds	r5, r7, #1
	ldr	r0, [sp]
	cmp	r0, #4
	bhi	.L080AA0B2
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080AA014
	.word	0x080AA0B2
	.word	0x080AA0B2
	.word	0x080AA028
	.word	0x080AA058
	.word	0x080AA0A8
	.word	0x437E4646
	.word	0x198A4651
	.word	0x6AD8464B
	.word	0x18120092
	.word	0x46411C7D
	.word	0x44514369
	.word	0x18090089
	.word	0x4C026848
	.word	0x4B024020
	.word	0x0000E016
	.word	0xFFFE0003
	.word	0x00000F48
	.word	0x437E4646
	.word	0x198A4651
	.word	0x6AD8464B
	.word	0x18120092
	.word	0x46411C7D
	.word	0x44514369
	.word	0x18090089
	.word	0x4C0A6848
	.word	0x4B0A4020
	.word	0x60484318
	.word	0x40206808
	.word	0x60084318
	.word	0x40206850
	.word	0x60504318
	.word	0x40206810
	.word	0x60104318
	.word	0x46842000
	.word	0x0000E009
	.word	0xFFFE0003
	.word	0x00000F4C
	.word	0x468C2101
	.word	0x437E4646
	.byte	0x7D
	.byte	0x1C
.L080AA0B2:
	mov	r2, sl
	adds	r4, r2, r6
	mov	r3, sb
	ldr	r0, [r3, #0x2c]
	lsls	r4, r4, #2
	adds	r4, r4, r0
	mov	r1, r8
	muls	r1, r5, r1
	add	r1, sl
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldrb	r3, [r1, #4]
	movs	r2, #2
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	ands	r0, r3
	mov	r3, ip
	orrs	r0, r3
	strb	r0, [r1, #4]
	mov	r5, ip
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
	.size func_080A9F78, .-func_080A9F78

@ ------------------------------------------------------------
@ func_080AA108  @ ROM 0x0AA108  (378 bytes, 180 ins)  [Stan: func_080AA6D0 @ 080AA6D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA108
	.type func_080AA108, %function
func_080AA108:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	str	r1, [sp]
	adds	r6, r2, #0
	str	r3, [sp, #4]
	ldr	r0, [r7, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	mov	sl, r0
	ldr	r0, [sp, #4]
	bl	func_0800AF00
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L080AA16A
	mov	r0, sl
	muls	r0, r6, r0
	ldr	r1, [r7, #0x10]
	lsls	r0, r0, #1
	ldr	r2, [sp]
	lsls	r4, r2, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	adds	r1, r5, #0
	movs	r2, #4
	bl	func_080D314C
	adds	r0, r6, #1
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	ldr	r1, [r7, #0x10]
	lsls	r0, r0, #1
	adds	r4, r4, r1
	adds	r0, r0, r4
	adds	r1, r5, #4
	movs	r2, #4
	bl	func_080D314C
	adds	r1, r7, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080AA16A:
	mov	r5, sl
	muls	r5, r6, r5
	adds	r2, r6, #1
	str	r2, [sp, #8]
	ldr	r0, [sp, #0x2c]
	cmp	r0, #0
	beq	.L080AA1C6
	subs	r0, r6, #1
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	ldr	r1, [r7, #0x18]
	lsls	r0, r0, #1
	ldr	r2, [sp]
	lsls	r4, r2, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	ldr	r1, [sp, #0x2c]
	movs	r2, #4
	bl	func_080D314C
	ldr	r1, [r7, #0x14]
	lsls	r0, r5, #1
	adds	r1, r4, r1
	adds	r0, r0, r1
	ldr	r1, [sp, #0x2c]
	adds	r1, #4
	movs	r2, #4
	bl	func_080D314C
	ldr	r1, [sp, #8]
	mov	r0, sl
	muls	r0, r1, r0
	ldr	r1, [r7, #0x14]
	lsls	r0, r0, #1
	adds	r4, r4, r1
	adds	r0, r0, r4
	ldr	r1, [sp, #0x2c]
	adds	r1, #8
	movs	r2, #4
	bl	func_080D314C
	adds	r1, r7, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
.L080AA1C6:
	ldr	r0, [sp, #4]
	bl	func_0800A084
	ldr	r2, [sp]
	adds	r2, r2, r5
	mov	r8, r2
	ldr	r2, [r7, #0x2c]
	mov	r1, r8
	lsls	r1, r1, #2
	mov	r8, r1
	adds	r1, r1, r2
	mov	sb, r1
	ldr	r1, [sp, #8]
	mov	r4, sl
	muls	r4, r1, r4
	ldr	r1, [sp]
	adds	r4, r1, r4
	lsls	r4, r4, #2
	adds	r2, r4, r2
	movs	r6, #1
	adds	r5, r6, #0
	ands	r5, r0
	ldrb	r3, [r2, #4]
	movs	r1, #2
	rsbs	r1, r1, #0
	adds	r0, r1, #0
	ands	r0, r3
	orrs	r0, r5
	strb	r0, [r2, #4]
	ldrb	r3, [r2]
	adds	r0, r1, #0
	ands	r0, r3
	orrs	r0, r5
	strb	r0, [r2]
	mov	r0, sb
	ldrb	r2, [r0, #4]
	adds	r0, r1, #0
	ands	r0, r2
	orrs	r0, r5
	mov	r2, sb
	strb	r0, [r2, #4]
	ldrb	r0, [r2]
	ands	r1, r0
	orrs	r1, r5
	strb	r1, [r2]
	ldr	r0, [sp, #4]
	bl	func_0800A0AC
	ldr	r1, [r7, #0x2c]
	add	r8, r1
	movs	r2, #4
	add	r2, r8
	mov	sb, r2
	adds	r4, r4, r1
	adds	r3, r4, #4
	lsls	r5, r0, #1
	ldrh	r2, [r3, #2]
	adds	r1, r6, #0
	ands	r1, r2
	orrs	r1, r5
	strh	r1, [r3, #2]
	ldr	r1, [pc, #0x40]
	adds	r5, r1, #0
	ands	r0, r5
	lsls	r3, r0, #1
	ldrh	r2, [r4, #2]
	adds	r1, r6, #0
	ands	r1, r2
	orrs	r1, r3
	strh	r1, [r4, #2]
	ands	r0, r5
	lsls	r3, r0, #1
	mov	r1, sb
	ldrh	r2, [r1, #2]
	adds	r1, r6, #0
	ands	r1, r2
	orrs	r1, r3
	mov	r2, sb
	strh	r1, [r2, #2]
	ands	r0, r5
	lsls	r0, r0, #1
	mov	r2, r8
	ldrh	r1, [r2, #2]
	ands	r6, r1
	orrs	r6, r0
	strh	r6, [r2, #2]
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00007FFF
	.size func_080AA108, .-func_080AA108

@ ------------------------------------------------------------
@ func_080AA288  @ ROM 0x0AA288  (70 bytes, 32 ins)  [Stan: func_080AA850 @ 080AA850]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA288
	.type func_080AA288, %function
func_080AA288:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r5, #0
	adds	r4, #0x94
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	ldr	r1, [r4]
	ldr	r2, [pc, #0x30]
	adds	r1, r1, r2
	movs	r3, #0
	cmp	r0, #3
	bne	.L080AA2AA
	movs	r3, #1
.L080AA2AA:
	mov	r0, sp
	adds	r2, r6, #0
	bl	func_0809BF48
	ldr	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp, #8]
	adds	r0, r5, #0
	bl	func_080A5610
	adds	r1, r5, #0
	adds	r1, #0x29
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000034D8
	.size func_080AA288, .-func_080AA288

@ ------------------------------------------------------------
@ func_080AA2D4  @ ROM 0x0AA2D4  (26 bytes, 12 ins)  [Stan: func_080AA89C @ 080AA89C]
@   refs: 0x081068F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA2D4
	.type func_080AA2D4, %function
func_080AA2D4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x14]
	movs	r2, #0x21
	movs	r3, #0x14
	bl	func_080A5610
	adds	r4, #0x29
	movs	r0, #1
	strb	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081068F4
	.size func_080AA2D4, .-func_080AA2D4

@ ------------------------------------------------------------
@ func_080AA2F4  @ ROM 0x0AA2F4  (26 bytes, 12 ins)  [Stan: func_080AA8BC @ 080AA8BC]
@   refs: 0x081068F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA2F4
	.type func_080AA2F4, %function
func_080AA2F4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x14]
	movs	r2, #0x21
	movs	r3, #0x17
	bl	func_080A5610
	adds	r4, #0x29
	movs	r0, #1
	strb	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081068F4
	.size func_080AA2F4, .-func_080AA2F4

@ ------------------------------------------------------------
@ func_080AA314  @ ROM 0x0AA314  (20 bytes, 10 ins)  [Stan: func_080AA8DC @ 080AA8DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA314
	.type func_080AA314, %function
func_080AA314:
	push	{lr}
	adds	r1, r0, #0
	ldr	r0, [r1]
	cmp	r0, #0x1d
	bne	.L080AA324
	adds	r1, #0x98
	movs	r0, #1
	strb	r0, [r1]
.L080AA324:
	pop	{r0}
	bx	r0
	.size func_080AA314, .-func_080AA314

@ ------------------------------------------------------------
@ func_080AA328  @ ROM 0x0AA328  (208 bytes, 88 ins)  [Stan: func_080AA8F0 @ 080AA8F0]
@   refs: 0x08106F80
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA328
	.type func_080AA328, %function
func_080AA328:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	adds	r5, r0, #0
	adds	r5, #0x94
	ldr	r0, [r5]
	ldr	r1, [pc, #0x70]
	adds	r7, r0, r1
	adds	r0, r7, #0
	bl	func_0809FF3C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080AA3EE
	adds	r0, r7, #0
	bl	func_0809FE54
	cmp	r0, #0
	bne	.L080AA3EE
	ldr	r0, [r5]
	ldr	r2, [pc, #0x58]
	adds	r4, r0, r2
	movs	r6, #0
	adds	r0, r4, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080AA374
	adds	r0, r4, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x18
	strb	r1, [r0]
	bl	func_0800DB10
	cmp	r0, #0x4b
	beq	.L080AA39C
.L080AA374:
	ldr	r0, [r5]
	ldr	r3, [pc, #0x34]
	adds	r0, r0, r3
	movs	r1, #0x4b
	bl	func_0800F90C
	adds	r4, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r4, r0
	bne	.L080AA39C
	ldr	r0, [r5]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r0, r1
	movs	r1, #0x4b
	bl	func_0800B524
	cmp	r0, r4
	beq	.L080AA39E
.L080AA39C:
	movs	r6, #1
.L080AA39E:
	cmp	r6, #0
	beq	.L080AA3B4
	b	.L080AA3EE
	.word	0x00001CD4
	.word	0x00001C34
	.word	0x00001C38
.L080AA3B0:
	movs	r0, #1
	b	.L080AA3F0
.L080AA3B4:
	mov	r1, sp
	ldr	r0, [pc, #0x40]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r6, #0
	mov	r5, sp
.L080AA3C4:
	ldr	r1, [r5]
	adds	r0, r7, #0
	bl	func_0809FC30
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L080AA3E6
	bl	func_0809DED0
	ldr	r1, [pc, #0x24]
	cmp	r0, r1
	bls	.L080AA3E6
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #3
	bls	.L080AA3B0
.L080AA3E6:
	adds	r5, #4
	adds	r6, #1
	cmp	r6, #5
	bls	.L080AA3C4
.L080AA3EE:
	movs	r0, #0
.L080AA3F0:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x08106F80
	.word	0x0000C34F
	.size func_080AA328, .-func_080AA328

@ ------------------------------------------------------------
@ func_080AA400  @ ROM 0x0AA400  (750 bytes, 187 ins)  [Stan: func_080AA9C8 @ 080AA9C8]
@   refs: 0x080AA450
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA400
	.type func_080AA400, %function
func_080AA400:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	ldr	r0, [r6]
	cmp	r1, r0
	beq	.L080AA41A
	b	.L080AA6DE
.L080AA41A:
	mov	r2, sp
	ldr	r1, [pc, #0x28]
	mov	r0, sp
	strh	r1, [r0]
	movs	r0, #0xff
	strb	r0, [r2, #2]
	movs	r5, #0
	mov	r8, r5
	mov	sl, r5
	movs	r0, #0
	str	r0, [sp, #0xc]
	movs	r1, #0
	str	r1, [sp, #0x10]
	ldr	r2, [r4]
	cmp	r2, #0x15
	bls	.L080AA43C
	b	.L080AA5B4
.L080AA43C:
	lsls	r0, r2, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000FFFF
	.word	0x080AA450
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4A8
	.word	0x080AA4E8
	.word	0x080AA4B8
	.word	0x080AA58C
	.word	0x080AA538
	.word	0x319C1C31
	.word	0xF000A801
	.word	0x9801F9E5
	.word	0xE07D9000
	.word	0x68702501
	.word	0xD002280E
	.word	0xD005280F
	.word	0x4801E10B
	.word	0xE0034680
	.word	0x08462DE4
	.word	0x46884903
	.word	0x46822004
	.word	0x91032104
	.word	0xE0684801
	.word	0x08463F48
	.word	0x000003CB
	.word	0x68702501
	.word	0xD019280D
	.word	0xDC02280D
	.word	0xD00F280C
	.word	0x280EE0F1
	.word	0x280FD002
	.word	0xE0ECD006
	.word	0x46884901
	.word	0x0000E00E
	.word	0x084626D8
	.word	0xE0084800
	.word	0x0846383C
	.word	0x46884901
	.word	0x0000E004
	.word	0x08470E38
	.word	0x46804803
	.word	0x468A2102
	.word	0x90032002
	.word	0x0000E040
	.word	0x08470EE0
	.word	0x68702501
	.word	0xD019280D
	.word	0xDC02280D
	.word	0xD00F280C
	.word	0x280EE0C9
	.word	0x280FD002
	.word	0xE0C4D006
	.word	0x46884901
	.word	0x0000E00E
	.word	0x084637EC
	.word	0xE0084800
	.word	0x08464950
	.word	0x46884901
	.word	0x0000E004
	.word	0x08470EC0
	.word	0x46804804
	.word	0x468A2104
	.word	0x90032004
	.word	0x008921F3
	.word	0xE0159104
	.word	0x08470EE8
	.word	0x68702501
	.word	0xD002280E
	.word	0xD005280F
	.word	0x4801E0A1
	.word	0xE0034680
	.word	0x084626A8
	.word	0x4688492E
	.word	0x46822006
	.word	0x91032104
	.word	0x9004482C
.L080AA5B4:
	ldr	r0, [r6, #4]
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	str	r0, [sp, #0x14]
	movs	r1, #8
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080AA5C8
	adds	r0, #7
.L080AA5C8:
	asrs	r2, r0, #3
	movs	r0, #0xa
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L080AA5D4
	adds	r1, #7
.L080AA5D4:
	asrs	r1, r1, #3
	add	r0, sp, #8
	strh	r2, [r0]
	strh	r1, [r0, #2]
	cmp	r5, #0
	beq	.L080AA668
	adds	r1, r6, #0
	adds	r1, #0x29
	str	r1, [sp, #0x18]
	mov	r0, r8
	cmp	r0, #0
	beq	.L080AA6D8
	movs	r7, #0
	ldr	r1, [sp, #0xc]
	cmp	r7, r1
	bhs	.L080AA6D8
.L080AA5F4:
	movs	r5, #0
	adds	r0, r7, #1
	mov	sb, r0
	cmp	r5, sl
	bhs	.L080AA654
	mov	r0, sl
	muls	r0, r7, r0
	ldr	r1, [sp, #0x10]
	lsls	r1, r1, #1
	mov	ip, r1
	lsls	r0, r0, #1
	mov	r1, r8
	adds	r4, r1, r0
.L080AA60E:
	mov	r0, sp
	movs	r1, #8
	ldrsh	r2, [r0, r1]
	adds	r2, r2, r5
	add	r0, sp, #8
	movs	r1, #2
	ldrsh	r0, [r0, r1]
	adds	r0, r0, r7
	ldr	r1, [sp, #0x14]
	muls	r0, r1, r0
	adds	r2, r2, r0
	lsls	r1, r2, #1
	ldr	r0, [r6, #0x14]
	adds	r0, r0, r1
	ldrh	r1, [r4]
	strh	r1, [r0]
	ldr	r3, [r6, #0x2c]
	lsls	r2, r2, #2
	adds	r3, r2, r3
	ldrb	r0, [r3]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r0, [r6, #0x2c]
	adds	r2, r2, r0
	ldrh	r1, [r2, #2]
	movs	r0, #1
	ands	r0, r1
	mov	r1, ip
	orrs	r0, r1
	strh	r0, [r2, #2]
	adds	r4, #2
	adds	r5, #1
	cmp	r5, sl
	blo	.L080AA60E
.L080AA654:
	mov	r7, sb
	ldr	r0, [sp, #0xc]
	cmp	r7, r0
	blo	.L080AA5F4
	b	.L080AA6D8
	.word	0x380C0000
	.word	0x03C90846
	.byte	0x00
	.byte	0x00
.L080AA668:
	movs	r5, #0
	adds	r1, r6, #0
	adds	r1, #0x29
	str	r1, [sp, #0x18]
	mov	r7, sp
	ldr	r0, [sp, #0x10]
	lsls	r0, r0, #1
	mov	sb, r0
.L080AA678:
	movs	r4, #0
	lsls	r1, r5, #1
	mov	ip, r1
	adds	r0, r5, #1
	mov	r8, r0
.L080AA682:
	mov	r1, sp
	movs	r0, #8
	ldrsh	r3, [r1, r0]
	adds	r3, r3, r4
	add	r0, sp, #8
	movs	r1, #2
	ldrsh	r0, [r0, r1]
	adds	r0, r0, r5
	ldr	r1, [sp, #0x14]
	muls	r0, r1, r0
	adds	r3, r3, r0
	lsls	r0, r3, #1
	ldr	r2, [r6, #0x14]
	adds	r2, r2, r0
	ldrh	r1, [r7]
	adds	r1, r1, r4
	add	r1, ip
	ldrb	r0, [r7, #2]
	adds	r0, #1
	lsls	r0, r0, #0xc
	orrs	r1, r0
	strh	r1, [r2]
	ldr	r2, [r6, #0x2c]
	lsls	r3, r3, #2
	adds	r2, r3, r2
	ldrb	r0, [r2]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r2]
	ldr	r0, [r6, #0x2c]
	adds	r3, r3, r0
	ldrh	r1, [r3, #2]
	movs	r0, #1
	ands	r0, r1
	mov	r1, sb
	orrs	r0, r1
	strh	r0, [r3, #2]
	adds	r4, #1
	cmp	r4, #1
	bls	.L080AA682
	mov	r5, r8
	cmp	r5, #1
	bls	.L080AA678
.L080AA6D8:
	movs	r0, #1
	ldr	r1, [sp, #0x18]
	strb	r0, [r1]
.L080AA6DE:
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AA400, .-func_080AA400

@ ------------------------------------------------------------
@ func_080AA6F0  @ ROM 0x0AA6F0  (340 bytes, 31 ins)  [Stan: func_080AACB8 @ 080AACB8]
@   refs: 0x080AA71C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA6F0
	.type func_080AA6F0, %function
func_080AA6F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldr	r0, [r5, #4]
	cmp	r0, #0xf
	bhi	.L080AA7BA
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080AA71C
	.word	0x080AA7A6
	.word	0x080AA7BA
	.word	0x080AA7BA
	.word	0x080AA7BA
	.word	0x080AA77A
	.word	0x080AA7BA
	.word	0x080AA7BA
	.word	0x080AA7BA
	.word	0x080AA770
	.word	0x080AA7BA
	.word	0x080AA78C
	.word	0x080AA796
	.word	0x080AA78C
	.word	0x080AA796
	.word	0x080AA75C
	.word	0x080AA766
	.word	0x309C1C28
	.word	0x008921F2
	.word	0x1C28E01B
	.word	0x21F9309C
	.word	0xE0160089
	.word	0x309C1C28
	.word	0x008921B0
	.word	0x1C28E011
	.word	0x4902309C
	.word	0xF000220C
	.word	0xE01FF863
	.word	0x000003E6
	.word	0x309C1C28
	.word	0x008921F8
	.word	0x1C28E003
	.word	0x21AD309C
	.word	0x22090089
	.word	0xF854F000
	.word	0x1C28E010
	.word	0x2100309C
	.word	0xF0002200
	.word	0x4640F84D
	.word	0xD0072802
	.byte	0x3E
	.byte	0xE0
.L080AA7BA:
	adds	r0, r5, #0
	adds	r0, #0x9c
	movs	r1, #0
	movs	r2, #0
	bl	func_080AA84C
	b	.L080AA838
	.word	0x30941C28
	.word	0x491D6800
	.word	0x481D1846
	.word	0x00514642
	.word	0x3001180A
	.word	0x780F1809
	.word	0x42BC7814
	.word	0x1C30D213
	.word	0x46421C21
	.word	0xF88EF7F7
	.word	0x28000600
	.word	0x4668D008
	.word	0x1C221C31
	.word	0xFF7AF7F6
	.word	0x46691C28
	.word	0xFDFCF7FF
	.word	0x42BC3401
	.word	0x2460D3EB
	.word	0x1C211C30
	.word	0xF7F74642
	.word	0x0600F879
	.word	0xD0082800
	.word	0x1C314668
	.word	0xF7F61C22
	.word	0x1C28FF65
	.word	0xF7FF4669
	.word	0x3401FDE7
	.word	0xD9EB2C73
.L080AA838:
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000034C8
	.word	0x08106F98
	.size func_080AA6F0, .-func_080AA6F0

@ ------------------------------------------------------------
@ func_080AA84C  @ ROM 0x0AA84C  (48 bytes, 23 ins)  [Stan: func_080AAE14 @ 080AAE14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA84C
	.type func_080AA84C, %function
func_080AA84C:
	push	{r4, lr}
	str	r1, [r0]
	str	r2, [r0, #4]
	adds	r4, r0, #0
	adds	r4, #8
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L080AA876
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
.L080AA876:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080AA84C, .-func_080AA84C

@ ------------------------------------------------------------
@ func_080AA87C  @ ROM 0x0AA87C  (204 bytes, 99 ins)  [Stan: func_080AAE44 @ 080AAE44]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA87C
	.type func_080AA87C, %function
func_080AA87C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x28
	adds	r7, r0, #0
	adds	r5, r1, #0
	str	r2, [sp, #0x20]
	adds	r0, r2, #0
	cmp	r0, #0xd
	bne	.L080AA8A0
	ldr	r0, [pc, #8]
	movs	r1, #0xb
	strh	r0, [r7]
	strb	r1, [r7, #2]
	b	.L080AA938
	.word	0x000003E6
.L080AA8A0:
	mov	r8, sp
	adds	r1, r5, #0
	adds	r1, #8
	add	r2, sp, #0x20
	mov	ip, r2
	ldr	r4, [r1, #4]
	ldr	r2, [r4, #4]
	mov	sb, r1
	cmp	r2, #0
	beq	.L080AA8D0
	adds	r6, r0, #0
.L080AA8B6:
	movs	r3, #0
	ldr	r0, [r2, #0x10]
	cmp	r0, r6
	bge	.L080AA8C0
	movs	r3, #1
.L080AA8C0:
	cmp	r3, #0
	bne	.L080AA8CA
	adds	r4, r2, #0
	ldr	r2, [r4, #8]
	b	.L080AA8CC
.L080AA8CA:
	ldr	r2, [r2, #0xc]
.L080AA8CC:
	cmp	r2, #0
	bne	.L080AA8B6
.L080AA8D0:
	ldr	r3, [r1, #4]
	cmp	r4, r3
	beq	.L080AA8E8
	movs	r2, #0
	mov	r0, ip
	ldr	r1, [r0]
	ldr	r0, [r4, #0x10]
	cmp	r1, r0
	bge	.L080AA8E4
	movs	r2, #1
.L080AA8E4:
	cmp	r2, #0
	beq	.L080AA8EA
.L080AA8E8:
	adds	r4, r3, #0
.L080AA8EA:
	mov	r2, r8
	str	r4, [r2]
	mov	r0, sb
	ldr	r1, [r0, #4]
	str	r1, [sp, #4]
	movs	r2, #0
	ldr	r0, [sp]
	cmp	r0, r1
	bne	.L080AA8FE
	movs	r2, #1
.L080AA8FE:
	cmp	r2, #0
	beq	.L080AA932
	add	r0, sp, #8
	add	r3, sp, #0x24
	ldr	r1, [r5]
	ldr	r2, [r5, #4]
	strh	r1, [r3]
	strb	r2, [r3, #2]
	ldr	r2, [sp, #0x20]
	str	r2, [sp, #0x18]
	ldr	r1, [sp, #0x24]
	str	r1, [sp, #0x1c]
	str	r2, [sp, #0x10]
	str	r1, [sp, #0x14]
	mov	r1, sb
	add	r2, sp, #0x10
	bl	func_080E3A9C
	ldr	r0, [sp, #8]
	str	r0, [sp]
	ldr	r0, [r5]
	adds	r0, #4
	str	r0, [r5]
	ldr	r0, [r5, #4]
	adds	r0, #1
	str	r0, [r5, #4]
.L080AA932:
	ldr	r0, [sp]
	ldr	r0, [r0, #0x14]
	str	r0, [r7]
.L080AA938:
	adds	r0, r7, #0
	add	sp, #0x28
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AA87C, .-func_080AA87C

@ ------------------------------------------------------------
@ func_080AA948  @ ROM 0x0AA948  (12 bytes, 6 ins)  [Stan: func_080AAF10 @ 080AAF10]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA948
	.type func_080AA948, %function
func_080AA948:
	sub	sp, #4
	ldr	r0, [r0, #0xc]
	ldr	r0, [r0, #8]
	str	r0, [sp]
	add	sp, #4
	bx	lr
	.size func_080AA948, .-func_080AA948

@ ------------------------------------------------------------
@ func_080AA954  @ ROM 0x0AA954  (12 bytes, 6 ins)  [Stan: func_080AAF1C @ 080AAF1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA954
	.type func_080AA954, %function
func_080AA954:
	sub	sp, #4
	ldr	r0, [r0, #0xc]
	str	r0, [sp]
	add	sp, #4
	bx	lr
	movs	r0, r0
	.size func_080AA954, .-func_080AA954

@ ------------------------------------------------------------
@ func_080AA960  @ ROM 0x0AA960  (16 bytes, 8 ins)  [Stan: func_080AAF28 @ 080AAF28]
@   refs: 0x08106FA0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA960
	.type func_080AA960, %function
func_080AA960:
	lsls	r1, r1, #0x18
	ldr	r2, [pc, #0xc]
	lsrs	r1, r1, #0x17
	lsls	r0, r0, #2
	adds	r1, r1, r0
	adds	r1, r1, r2
	ldrh	r0, [r1]
	bx	lr
	.word	0x08106FA0
	.size func_080AA960, .-func_080AA960

@ ------------------------------------------------------------
@ func_080AA974  @ ROM 0x0AA974  (96 bytes, 43 ins)  [Stan: func_080AAF3C @ 080AAF3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AA974
	.type func_080AA974, %function
func_080AA974:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #0x94
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	sb, r0
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BEF4
	mov	r8, r0
	ldr	r0, [r4]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C540
	adds	r5, r0, #0
	ldr	r0, [r4]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE44
	ldr	r1, [r6]
	str	r0, [sp]
	adds	r0, r1, #0
	mov	r1, sb
	mov	r2, r8
	adds	r3, r5, #0
	bl	func_0803A638
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C02B500
	.word	0xD0072900
	.word	0x28026810
	.word	0x6AD0D104
	.word	0x021222B0
	.word	0xFA40F75E
	.word	0x4700BC01
	.word	0x6840B500
	.word	0xFB6CF7F9
	.word	0x78003024
	.word	0x4708BC02
	.size func_080AA974, .-func_080AA974

@ ------------------------------------------------------------
@ func_080AAA00  @ ROM 0x0AAA00  (796 bytes, 283 ins)  [Stan: func_080AAFC8 @ 080AAFC8]
@   refs: 0x080AAB18, 0x080AAB90
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AAA00
	.type func_080AAA00, %function
func_080AAA00:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa8
	str	r0, [sp, #0x7c]
	str	r1, [sp, #0x80]
	adds	r4, r2, #0
	movs	r0, #0xfa
	lsls	r0, r0, #2
	bl	func_080005D4
	mov	sl, r0
	ldr	r1, [sp, #0x80]
	str	r1, [r0]
	cmp	r4, #0xd
	beq	.L080AAA36
	cmp	r4, #0xd
	bgt	.L080AAA2E
	cmp	r4, #1
	beq	.L080AAA36
	b	.L080AAA32
.L080AAA2E:
	cmp	r4, #0xf
	beq	.L080AAA36
.L080AAA32:
	movs	r1, #0
	b	.L080AAA38
.L080AAA36:
	movs	r1, #1
.L080AAA38:
	movs	r0, #0
	mov	r2, sl
	strb	r1, [r2, #4]
	strb	r0, [r2, #5]
	strb	r0, [r2, #6]
	mov	r0, sl
	adds	r0, #8
	movs	r1, #9
	movs	r3, #0xd4
	lsls	r3, r3, #2
	add	r3, sl
	str	r3, [sp, #0x9c]
	movs	r4, #0xda
	lsls	r4, r4, #2
	add	r4, sl
	str	r4, [sp, #0x88]
	mov	r2, sp
	adds	r2, #0x74
	str	r2, [sp, #0x94]
	mov	r3, sp
	adds	r3, #0x54
	str	r3, [sp, #0x90]
	mov	r4, sp
	adds	r4, #0x44
	str	r4, [sp, #0x8c]
	movs	r5, #0
	movs	r3, #1
	rsbs	r3, r3, #0
.L080AAA70:
	strb	r5, [r0]
	strb	r5, [r0, #1]
	movs	r2, #1
	movs	r4, #0x54
	adds	r4, r4, r0
	mov	sb, r4
	subs	r1, #1
	mov	r8, r1
	adds	r1, r0, #4
.L080AAA82:
	str	r5, [r1]
	strh	r5, [r1, #4]
	str	r5, [r1, #8]
	strh	r5, [r1, #0xc]
	str	r5, [r1, #0x10]
	strh	r5, [r1, #0x14]
	str	r5, [r1, #0x18]
	strh	r5, [r1, #0x1c]
	adds	r1, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080AAA82
	adds	r4, r0, #0
	adds	r4, #0x44
	movs	r6, #1
	movs	r1, #0
	movs	r7, #1
	rsbs	r7, r7, #0
.L080AAAA6:
	adds	r0, r4, #0
	str	r1, [sp, #0xa0]
	str	r3, [sp, #0xa4]
	bl	func_0800787C
	ldr	r1, [sp, #0xa0]
	str	r1, [r4, #4]
	adds	r4, #8
	subs	r6, #1
	ldr	r3, [sp, #0xa4]
	cmp	r6, r7
	bne	.L080AAAA6
	mov	r0, sb
	mov	r1, r8
	cmp	r1, r3
	bne	.L080AAA70
	movs	r0, #0
	ldr	r1, [sp, #0x9c]
	str	r0, [r1]
	ldr	r0, [sp, #0x88]
	movs	r1, #0xf
	ldr	r2, [sp, #0x80]
	ldr	r3, [r2]
	movs	r4, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080AAADA:
	strb	r4, [r0, #4]
	adds	r0, #8
	subs	r1, #1
	cmp	r1, r2
	bne	.L080AAADA
	ldr	r1, [r3, #0x64]
	ldr	r0, [sp, #0x80]
	bl	func_080D30C8
	mov	r8, r0
	movs	r3, #0
.L080AAAF0:
	movs	r0, #0x54
	muls	r0, r3, r0
	adds	r0, #8
	add	r0, sl
	str	r0, [sp, #0x84]
	mov	r4, sp
	mov	r1, sl
	ldrb	r0, [r1, #4]
	cmp	r0, #0
	beq	.L080AAB7C
	cmp	r3, #9
	bls	.L080AAB0A
	b	.L080AABF4
.L080AAB0A:
	lsls	r0, r3, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080AAB18
	.word	0x080AABB8
	.word	0x080AAB48
	.word	0x080AAB40
	.word	0x080AAB4E
	.word	0x080AAB58
	.word	0x080AABD8
	.word	0x080AAB60
	.word	0x080AAB66
	.word	0x080AAB6C
	.word	0x080AAB72
	.word	0xE0584A00
	.word	0x000001A1
	.word	0x005222D0
	.word	0x4A01E053
	.word	0x0000E051
	.word	0x000001A3
	.word	0xE04C4A00
	.word	0x0000019F
	.word	0x005222D1
	.word	0x22D2E047
	.word	0xE0440052
	.word	0x005222CF
	.word	0x4A01E041
	.word	0x0000E03F
	.word	0x0000019D
.L080AAB7C:
	cmp	r3, #9
	bhi	.L080AABF4
	lsls	r0, r3, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080AAB90
	.word	0x080AABB8
	.word	0x080AABC8
	.word	0x080AABBE
	.word	0x080AABCC
	.word	0x080AABD4
	.word	0x080AABD8
	.word	0x080AABE0
	.word	0x080AABE6
	.word	0x080AABEC
	.word	0x080AABF0
	.word	0x005222EB
	.word	0x4A01E01B
	.word	0x0000E019
	.word	0x00000117
	.word	0xE01422D3
	.word	0xE0124A00
	.word	0x000001AD
	.word	0xE00E224D
	.word	0xE00C4A00
	.word	0x00000145
	.word	0x005222C4
	.word	0x22D9E007
	.word	0xE0040052
	.word	0xE002223E
	.word	0xE000223C
.L080AABF4:
	movs	r2, #0
	adds	r6, r4, #0
	mov	sb, r2
	movs	r0, #0
	strb	r0, [r6]
	strb	r0, [r6, #1]
	movs	r2, #1
	adds	r3, #1
	str	r3, [sp, #0x98]
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	adds	r0, r6, #4
.L080AAC0E:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080AAC0E
	adds	r4, r6, #0
	adds	r4, #0x44
	movs	r5, #1
	movs	r1, #0
	movs	r7, #1
	rsbs	r7, r7, #0
.L080AAC32:
	adds	r0, r4, #0
	str	r1, [sp, #0xa0]
	bl	func_0800787C
	ldr	r1, [sp, #0xa0]
	str	r1, [r4, #4]
	adds	r4, #8
	subs	r5, #1
	cmp	r5, r7
	bne	.L080AAC32
	movs	r7, #0
	adds	r5, r6, #4
.L080AAC4A:
	mov	r2, r8
	ldr	r4, [r2]
	ldr	r0, [sp, #0x94]
	ldr	r3, [r4, #0xc]
	mov	r1, r8
	mov	r2, sb
	bl	func_080D30D0
	lsls	r1, r7, #2
	ldr	r0, [sp, #0x74]
	adds	r0, r0, r1
	ldrh	r2, [r0]
	add	r0, sp, #0x54
	ldr	r3, [r4, #0x10]
	mov	r1, r8
	bl	func_080D30D0
	add	r0, sp, #0x54
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r5, #0
	ldr	r0, [sp, #0x90]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r0, [r5, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L080AAC90
	ldrh	r1, [r5, #0xc]
.L080AAC90:
	cmp	r1, #0
	beq	.L080AACAA
	ldr	r0, [r5, #0x10]
	movs	r1, #0
	cmp	r0, #0
	beq	.L080AAC9E
	ldrh	r1, [r5, #0x14]
.L080AAC9E:
	cmp	r1, #0
	beq	.L080AACAA
	adds	r5, #0x20
	adds	r7, #1
	cmp	r7, #1
	bls	.L080AAC4A
.L080AACAA:
	ldr	r0, [sp, #0x84]
	mov	r1, sp
	bl	func_080E3BD0
	ldr	r4, [sp, #0x90]
	ldr	r0, [sp, #0x8c]
	cmp	r0, r4
	beq	.L080AACD2
	add	r5, sp, #0x44
.L080AACBC:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r5, r4
	bne	.L080AACBC
.L080AACD2:
	ldr	r3, [sp, #0x98]
	cmp	r3, #9
	bhi	.L080AACDA
	b	.L080AAAF0
.L080AACDA:
	ldr	r1, [sp, #0x80]
	ldr	r0, [r1]
	ldr	r2, [r0, #0x48]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	adds	r2, r0, #0
	ldr	r1, [sp, #0x9c]
	ldr	r0, [r1]
	cmp	r0, #0xf
	bhi	.L080AAD04
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L080AACFC
	strb	r2, [r0]
.L080AACFC:
	ldr	r2, [sp, #0x9c]
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L080AAD04:
	mov	r3, sl
	ldr	r4, [sp, #0x7c]
	str	r3, [r4]
	adds	r0, r4, #0
	add	sp, #0xa8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AAA00, .-func_080AAA00

@ ------------------------------------------------------------
@ func_080AAD1C  @ ROM 0x0AAD1C  (156 bytes, 73 ins)  [Stan: func_080AB2E4 @ 080AB2E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AAD1C
	.type func_080AAD1C, %function
func_080AAD1C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	mov	sl, r0
	str	r1, [sp]
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080AAD98
	mov	r8, r0
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r4, #0xd4
	lsls	r4, r4, #2
	add	r4, r8
	movs	r1, #0xd5
	lsls	r1, r1, #2
	add	r1, r8
	ldrb	r1, [r1]
	ldr	r2, [r2, #0x4c]
	bl	func_080D30CC
	mov	r0, r8
	adds	r0, #8
	cmp	r0, #0
	beq	.L080AAD92
	adds	r6, r4, #0
	cmp	r0, r6
	beq	.L080AAD92
	movs	r5, #0xe5
	lsls	r5, r5, #2
	add	r5, r8
.L080AAD60:
	subs	r5, #0x54
	subs	r6, #0x54
	movs	r0, #8
	add	r0, r8
	mov	sb, r0
	cmp	r5, #0
	beq	.L080AAD8E
	adds	r4, r6, #0
	adds	r4, #0x54
	cmp	r5, r4
	beq	.L080AAD8E
	adds	r7, r5, #0
.L080AAD78:
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r7, r4
	bne	.L080AAD78
.L080AAD8E:
	cmp	sb, r6
	bne	.L080AAD60
.L080AAD92:
	mov	r0, r8
	bl	func_08000608
.L080AAD98:
	movs	r0, #1
	ldr	r1, [sp]
	ands	r0, r1
	cmp	r0, #0
	beq	.L080AADA8
	mov	r0, sl
	bl	func_08000608
.L080AADA8:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AAD1C, .-func_080AAD1C

@ ------------------------------------------------------------
@ func_080AADB8  @ ROM 0x0AADB8  (144 bytes, 71 ins)  [Stan: func_080AB380 @ 080AB380]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AADB8
	.type func_080AADB8, %function
func_080AADB8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	ldr	r0, [r0]
	mov	r8, r0
	movs	r3, #0
	movs	r4, #0
	movs	r2, #0
	movs	r5, #0
	movs	r1, #0xda
	lsls	r1, r1, #2
	add	r1, r8
.L080AADD2:
	ldrb	r0, [r1, #4]
	cmp	r0, #0
	beq	.L080AADEA
	adds	r3, #1
	ldrb	r0, [r1, #5]
	cmp	r0, #1
	bls	.L080AADE6
	subs	r0, #1
	strb	r0, [r1, #5]
	b	.L080AADEA
.L080AADE6:
	strb	r5, [r1, #4]
	adds	r4, #1
.L080AADEA:
	adds	r1, #8
	adds	r2, #1
	cmp	r2, #0xf
	bls	.L080AADD2
	cmp	r3, #0
	beq	.L080AAE3C
	cmp	r4, r3
	bne	.L080AAE3C
	movs	r1, #0
.L080AADFC:
	movs	r0, #0x54
	muls	r0, r1, r0
	adds	r0, #8
	mov	r2, r8
	adds	r5, r2, r0
	ldrb	r0, [r5]
	adds	r7, r1, #1
	cmp	r0, #0
	beq	.L080AAE36
	movs	r6, #0
	movs	r2, #0
	adds	r4, r5, #0
	adds	r4, #0x48
.L080AAE16:
	lsls	r0, r6, #3
	adds	r0, r0, r5
	adds	r0, #0x44
	ldr	r1, [r4]
	str	r2, [sp]
	bl	func_08007C30
	ldr	r2, [sp]
	str	r2, [r4]
	adds	r4, #8
	adds	r6, #1
	cmp	r6, #1
	bls	.L080AAE16
	movs	r0, #0
	strb	r0, [r5]
	strb	r0, [r5, #1]
.L080AAE36:
	adds	r1, r7, #0
	cmp	r1, #9
	bls	.L080AADFC
.L080AAE3C:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AADB8, .-func_080AADB8

@ ------------------------------------------------------------
@ func_080AAE48  @ ROM 0x0AAE48  (632 bytes, 304 ins)  [Stan: func_080AB410 @ 080AB410]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AAE48
	.type func_080AAE48, %function
func_080AAE48:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	str	r1, [sp, #0x2c]
	adds	r6, r2, #0
	ldr	r0, [r0]
	str	r0, [sp, #0x30]
	ldr	r0, [r0]
	str	r0, [sp, #0x34]
	ldr	r1, [sp, #0x30]
	ldrb	r0, [r1, #5]
	cmp	r0, #0
	bne	.L080AAE6A
	b	.L080AAFDA
.L080AAE6A:
	movs	r1, #0
.L080AAE6C:
	movs	r0, #0x54
	muls	r0, r1, r0
	adds	r0, #8
	ldr	r2, [sp, #0x30]
	adds	r2, r2, r0
	mov	sl, r2
	ldrb	r0, [r2]
	adds	r1, #1
	str	r1, [sp, #0x40]
	cmp	r0, #0
	bne	.L080AAE84
	b	.L080AAFCC
.L080AAE84:
	ldrb	r0, [r2, #1]
	cmp	r0, #0
	bne	.L080AAE8C
	b	.L080AAFCC
.L080AAE8C:
	movs	r3, #0
	mov	sb, r3
.L080AAE90:
	mov	r5, sb
	lsls	r4, r5, #5
	mov	r7, sl
	adds	r0, r4, r7
	ldr	r5, [r0, #0xc]
	mov	r1, sb
	lsls	r0, r1, #3
	add	r0, sl
	adds	r0, #0x44
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	add	r4, sl
	adds	r4, #0xc
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AAEB8
	ldrh	r3, [r4, #4]
.L080AAEB8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x14
	adds	r1, r5, #0
	bl	func_08008F14
	mov	r5, sp
	adds	r5, #0x14
	str	r5, [sp, #0x38]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AAEF4
	cmp	r1, #0
	beq	.L080AAEE4
	adds	r0, r1, #0
	add	r1, sp, #0x14
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AAEE4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r4, #1
	add	sb, r4
	b	.L080AAFBE
	.word	0x06010000
.L080AAEF4:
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
	bhs	.L080AAF0E
	adds	r0, r2, #0
.L080AAF0E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AAF2E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AAF2A
	mov	r0, r8
	bl	func_080D3378
.L080AAF2A:
	ldr	r1, [r6]
	b	.L080AAF32
.L080AAF2E:
	movs	r0, #0
	mov	r8, r0
.L080AAF32:
	adds	r5, r0, #0
	str	r5, [sp, #0x4c]
	adds	r2, r1, #0
	adds	r3, r5, #0
	movs	r7, #1
	add	sb, r7
	b	.L080AAF54
.L080AAF40:
	cmp	r3, #0
	beq	.L080AAF50
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AAF50:
	adds	r2, #0x10
	adds	r3, #0x10
.L080AAF54:
	ldr	r0, [sp, #0x48]
	cmp	r2, r0
	bne	.L080AAF40
	adds	r5, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L080AAF76
	cmp	r5, #0
	beq	.L080AAF72
	adds	r0, r5, #0
	ldr	r1, [sp, #0x38]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AAF72:
	adds	r5, #0x10
	b	.L080AAF98
.L080AAF76:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AAF96
.L080AAF7E:
	cmp	r2, #0
	beq	.L080AAF8E
	adds	r0, r2, #0
	ldr	r1, [sp, #0x38]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AAF8E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AAF7E
.L080AAF96:
	adds	r5, r2, #0
.L080AAF98:
	ldr	r2, [r6, #4]
	ldr	r1, [r6]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L080AAFA8
.L080AAFA2:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080AAFA2
.L080AAFA8:
	cmp	r1, #0
	beq	.L080AAFB2
	adds	r0, r1, #0
	bl	func_080CFAE4
.L080AAFB2:
	ldr	r0, [sp, #0x4c]
	add	r0, r8
	ldr	r7, [sp, #0x4c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AAFBE:
	mov	r0, sb
	cmp	r0, #1
	bhi	.L080AAFC6
	b	.L080AAE90
.L080AAFC6:
	movs	r0, #0
	mov	r1, sl
	strb	r0, [r1, #1]
.L080AAFCC:
	ldr	r1, [sp, #0x40]
	cmp	r1, #9
	bhi	.L080AAFD4
	b	.L080AAE6C
.L080AAFD4:
	movs	r0, #0
	ldr	r2, [sp, #0x30]
	strb	r0, [r2, #5]
.L080AAFDA:
	ldr	r3, [sp, #0x30]
	ldrb	r0, [r3, #6]
	cmp	r0, #0
	beq	.L080AB00E
	ldr	r4, [sp, #0x34]
	ldr	r3, [r4]
	ldr	r5, [sp, #0x30]
	movs	r7, #0xd9
	lsls	r7, r7, #2
	adds	r0, r5, r7
	ldrb	r1, [r0]
	movs	r0, #0x54
	muls	r0, r1, r0
	adds	r0, r0, r5
	ldr	r1, [r0, #0x1c]
	movs	r2, #0xd5
	lsls	r2, r2, #2
	adds	r0, r5, r2
	ldrb	r2, [r0]
	ldr	r4, [r3, #0x54]
	ldr	r0, [sp, #0x34]
	movs	r3, #1
	bl	func_080D30D4
	movs	r0, #0
	strb	r0, [r5, #6]
.L080AB00E:
	ldr	r3, [sp, #0x34]
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	adds	r0, r3, #0
	bl	func_080D30C8
	str	r0, [sp, #0x3c]
	ldr	r4, [sp, #0x34]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x1c]
	adds	r0, r4, #0
	bl	func_080D30C8
	mov	sl, r0
	movs	r5, #0
	mov	r8, r5
	ldr	r7, [sp, #0x30]
	movs	r0, #0xd4
	lsls	r0, r0, #2
	adds	r7, r7, r0
	mov	sb, r7
	ldr	r1, [sp, #0x30]
	movs	r2, #0xda
	lsls	r2, r2, #2
	adds	r7, r1, r2
.L080AB040:
	ldrb	r0, [r7, #4]
	cmp	r0, #0
	beq	.L080AB0A4
	ldrb	r1, [r7, #6]
	movs	r0, #0x54
	muls	r0, r1, r0
	adds	r0, #8
	ldr	r4, [sp, #0x30]
	adds	r3, r4, r0
	movs	r1, #0
	ldrb	r0, [r7, #5]
	cmp	r0, #6
	bhi	.L080AB05C
	movs	r1, #1
.L080AB05C:
	movs	r5, #2
	ldrsh	r6, [r7, r5]
	movs	r5, #0x80
	lsls	r5, r5, #8
	subs	r5, r5, r6
	movs	r0, #0
	ldrsh	r2, [r7, r0]
	ldr	r4, [sp, #0x3c]
	subs	r2, r2, r4
	mov	r0, sl
	subs	r6, r6, r0
	lsls	r4, r1, #5
	adds	r4, #4
	adds	r4, r3, r4
	lsls	r0, r1, #3
	adds	r0, #0x44
	adds	r0, r3, r0
	ldr	r1, [r0, #4]
	str	r2, [sp, #0x44]
	bl	func_08007D54
	str	r5, [sp]
	str	r4, [sp, #4]
	ldr	r1, [sp, #0x34]
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	mov	r3, sb
	str	r3, [sp, #0x10]
	ldr	r0, [sp, #0x2c]
	ldr	r2, [sp, #0x44]
	adds	r1, r2, #0
	adds	r2, r6, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #0x20]
	bl	func_080D30D4
.L080AB0A4:
	adds	r7, #8
	movs	r4, #1
	add	r8, r4
	mov	r5, r8
	cmp	r5, #0xf
	bls	.L080AB040
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x030004DC
	.size func_080AAE48, .-func_080AAE48

@ ------------------------------------------------------------
@ func_080AB0C4  @ ROM 0x0AB0C4  (250 bytes, 94 ins)  [Stan: func_080AB68C @ 080AB68C]
@   refs: 0x080AB11C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB0C4
	.type func_080AB0C4, %function
func_080AB0C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r2, #0
	adds	r2, r3, #0
	ldr	r7, [r0]
	movs	r4, #0
.L080AB0D6:
	lsls	r0, r4, #3
	movs	r3, #0xda
	lsls	r3, r3, #2
	adds	r0, r0, r3
	adds	r3, r7, r0
	ldrb	r0, [r3, #4]
	cmp	r0, #0
	bne	.L080AB1AA
	strh	r1, [r3]
	strh	r5, [r3, #2]
	movs	r0, #1
	strb	r0, [r3, #4]
	movs	r0, #0xc
	strb	r0, [r3, #5]
	strb	r2, [r3, #6]
	movs	r0, #0x54
	muls	r0, r2, r0
	adds	r0, r0, r7
	ldrb	r0, [r0, #8]
	movs	r1, #0xd9
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sb, r1
	cmp	r0, #0
	bne	.L080AB1A0
	cmp	r2, #9
	bhi	.L080AB148
	lsls	r0, r2, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080AB11C
	.word	0x080AB148
	.word	0x080AB144
	.word	0x080AB144
	.word	0x080AB148
	.word	0x080AB148
	.word	0x080AB148
	.word	0x080AB14C
	.word	0x080AB14C
	.word	0x080AB150
	.word	0x080AB154
	.word	0xE0062102
.L080AB148:
	movs	r1, #3
	b	.L080AB156
	.word	0xE0022105
	.word	0xE0002104
	.byte	0x06
	.byte	0x21
.L080AB156:
	movs	r0, #0x54
	adds	r5, r2, #0
	muls	r5, r0, r5
	adds	r5, r5, r7
	adds	r5, #8
	mov	r8, r1
	movs	r6, #0
	movs	r3, #0xd9
	lsls	r3, r3, #2
	adds	r3, r3, r7
	mov	sb, r3
	adds	r4, r5, #0
	adds	r4, #0x44
.L080AB170:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	str	r2, [sp]
	bl	func_08007C30
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08007B5C
	str	r0, [r4, #4]
	rsbs	r1, r0, #0
	orrs	r1, r0
	ldr	r2, [sp]
	cmp	r1, #0
	bge	.L080AB19C
	adds	r4, #8
	adds	r6, #1
	cmp	r6, #1
	bls	.L080AB170
	movs	r0, #1
	strb	r0, [r5]
	strb	r0, [r5, #1]
.L080AB19C:
	movs	r0, #1
	strb	r0, [r7, #5]
.L080AB1A0:
	movs	r0, #1
	strb	r0, [r7, #6]
	mov	r0, sb
	strb	r2, [r0]
	b	.L080AB1B0
.L080AB1AA:
	adds	r4, #1
	cmp	r4, #0xf
	bls	.L080AB0D6
.L080AB1B0:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AB0C4, .-func_080AB0C4

@ ------------------------------------------------------------
@ func_080AB1C0  @ ROM 0x0AB1C0  (24 bytes, 11 ins)  [Stan: func_080AB788 @ 080AB788]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB1C0
	.type func_080AB1C0, %function
func_080AB1C0:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080D099C
	ldr	r1, [pc, #0xc]
	ands	r1, r0
	adds	r0, r1, #0
	muls	r0, r4, r0
	lsrs	r0, r0, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x0000FFFF
	.size func_080AB1C0, .-func_080AB1C0

@ ------------------------------------------------------------
@ func_080AB1DC  @ ROM 0x0AB1DC  (134 bytes, 67 ins)  [Stan: func_080AB7A4 @ 080AB7A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB1DC
	.type func_080AB1DC, %function
func_080AB1DC:
	push	{lr}
	cmp	r0, #1
	beq	.L080AB20C
	cmp	r0, #1
	bgt	.L080AB1EC
	cmp	r0, #0
	beq	.L080AB1F6
	b	.L080AB25E
.L080AB1EC:
	cmp	r0, #2
	beq	.L080AB222
	cmp	r0, #3
	beq	.L080AB238
	b	.L080AB25E
.L080AB1F6:
	cmp	r1, #1
	beq	.L080AB250
	cmp	r1, #1
	bgt	.L080AB204
	cmp	r1, #0
	beq	.L080AB258
	b	.L080AB20C
.L080AB204:
	cmp	r1, #2
	beq	.L080AB25C
	cmp	r1, #3
	beq	.L080AB254
.L080AB20C:
	cmp	r1, #1
	beq	.L080AB25C
	cmp	r1, #1
	bgt	.L080AB21A
	cmp	r1, #0
	beq	.L080AB254
	b	.L080AB222
.L080AB21A:
	cmp	r1, #2
	beq	.L080AB250
	cmp	r1, #3
	beq	.L080AB258
.L080AB222:
	cmp	r1, #1
	beq	.L080AB258
	cmp	r1, #1
	bgt	.L080AB230
	cmp	r1, #0
	beq	.L080AB25C
	b	.L080AB238
.L080AB230:
	cmp	r1, #2
	beq	.L080AB254
	cmp	r1, #3
	beq	.L080AB250
.L080AB238:
	cmp	r1, #1
	beq	.L080AB254
	cmp	r1, #1
	bgt	.L080AB246
	cmp	r1, #0
	beq	.L080AB250
	b	.L080AB25E
.L080AB246:
	cmp	r1, #2
	beq	.L080AB258
	cmp	r1, #3
	beq	.L080AB25C
	b	.L080AB25E
.L080AB250:
	movs	r0, #3
	b	.L080AB25E
.L080AB254:
	movs	r0, #1
	b	.L080AB25E
.L080AB258:
	movs	r0, #0
	b	.L080AB25E
.L080AB25C:
	movs	r0, #2
.L080AB25E:
	pop	{r1}
	bx	r1
	.size func_080AB1DC, .-func_080AB1DC

@ ------------------------------------------------------------
@ func_080AB264  @ ROM 0x0AB264  (48 bytes, 23 ins)  [Stan: func_080AB82C @ 080AB82C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB264
	.type func_080AB264, %function
func_080AB264:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0x64
	bl	func_080AB1C0
	adds	r3, r0, #0
	movs	r1, #0
	ldrb	r2, [r4]
.L080AB276:
	cmp	r3, r2
	blo	.L080AB28C
	adds	r1, #1
	cmp	r1, r5
	bhs	.L080AB28A
	lsls	r0, r1, #2
	adds	r0, r0, r4
	ldrb	r0, [r0]
	adds	r2, r2, r0
	b	.L080AB276
.L080AB28A:
	movs	r1, #0
.L080AB28C:
	adds	r0, r1, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080AB264, .-func_080AB264

@ ------------------------------------------------------------
@ func_080AB294  @ ROM 0x0AB294  (116 bytes, 56 ins)  [Stan: func_080AB85C @ 080AB85C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB294
	.type func_080AB294, %function
func_080AB294:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	ldr	r0, [r7, #0x28]
	str	r0, [r7]
	movs	r0, #0x14
	adds	r0, r0, r7
	mov	r8, r0
	adds	r6, r7, #0
	adds	r6, #0x20
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	mov	r0, r8
	adds	r1, r6, #0
	adds	r2, r7, #0
	movs	r3, #0
	bl	func_080ABB5C
	ldr	r0, [r7, #0x30]
	cmp	r0, #0
	beq	.L080AB2F8
	ldr	r3, [r7]
	adds	r3, r3, r0
	movs	r0, #0x20
	ldrsh	r4, [r7, r0]
	movs	r0, #2
	ldrsh	r1, [r6, r0]
	movs	r0, #4
	ldrsh	r5, [r6, r0]
	movs	r0, #6
	ldrsh	r6, [r6, r0]
	add	r2, sp, #8
	adds	r0, r2, #0
	strh	r4, [r0]
	adds	r1, r3, r1
	strh	r1, [r2, #2]
	strh	r5, [r2, #4]
	adds	r3, r3, r6
	strh	r3, [r2, #6]
	mov	r0, r8
	adds	r1, r2, #0
	bl	func_080ABAA8
	adds	r1, r0, #0
	movs	r0, #1
	eors	r1, r0
	b	.L080AB2FA
.L080AB2F8:
	movs	r1, #0
.L080AB2FA:
	strb	r1, [r7, #0x10]
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AB294, .-func_080AB294

@ ------------------------------------------------------------
@ func_080AB308  @ ROM 0x0AB308  (118 bytes, 57 ins)  [Stan: func_080AB8D0 @ 080AB8D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB308
	.type func_080AB308, %function
func_080AB308:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	ldr	r0, [r7, #0x28]
	rsbs	r0, r0, #0
	str	r0, [r7, #4]
	movs	r0, #0x14
	adds	r0, r0, r7
	mov	r8, r0
	adds	r6, r7, #0
	adds	r6, #0x20
	adds	r3, r7, #4
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	mov	r0, r8
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080ABB5C
	ldr	r0, [r7, #0x30]
	cmp	r0, #0
	beq	.L080AB36E
	ldr	r3, [r7, #4]
	subs	r3, r3, r0
	movs	r0, #0x20
	ldrsh	r4, [r7, r0]
	movs	r0, #2
	ldrsh	r1, [r6, r0]
	movs	r0, #4
	ldrsh	r5, [r6, r0]
	movs	r0, #6
	ldrsh	r6, [r6, r0]
	add	r2, sp, #8
	adds	r0, r2, #0
	strh	r4, [r0]
	adds	r1, r3, r1
	strh	r1, [r2, #2]
	strh	r5, [r2, #4]
	adds	r3, r3, r6
	strh	r3, [r2, #6]
	mov	r0, r8
	adds	r1, r2, #0
	bl	func_080ABAA8
	adds	r1, r0, #0
	movs	r0, #1
	eors	r1, r0
	b	.L080AB370
.L080AB36E:
	movs	r1, #0
.L080AB370:
	strb	r1, [r7, #0x11]
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AB308, .-func_080AB308

@ ------------------------------------------------------------
@ func_080AB380  @ ROM 0x0AB380  (122 bytes, 59 ins)  [Stan: func_080AB948 @ 080AB948]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB380
	.type func_080AB380, %function
func_080AB380:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	ldr	r0, [r7, #0x28]
	rsbs	r0, r0, #0
	str	r0, [r7, #8]
	movs	r0, #0x14
	adds	r0, r0, r7
	mov	r8, r0
	adds	r6, r7, #0
	adds	r6, #0x20
	adds	r0, r7, #0
	adds	r0, #8
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	mov	r0, r8
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_080ABB5C
	ldr	r0, [r7, #0x2c]
	cmp	r0, #0
	beq	.L080AB3EA
	ldr	r1, [r7, #8]
	subs	r1, r1, r0
	movs	r0, #0x20
	ldrsh	r2, [r7, r0]
	movs	r0, #2
	ldrsh	r4, [r6, r0]
	movs	r0, #4
	ldrsh	r5, [r6, r0]
	movs	r0, #6
	ldrsh	r6, [r6, r0]
	add	r3, sp, #8
	adds	r2, r1, r2
	adds	r0, r3, #0
	strh	r2, [r0]
	strh	r4, [r3, #2]
	adds	r1, r1, r5
	strh	r1, [r3, #4]
	strh	r6, [r3, #6]
	mov	r0, r8
	adds	r1, r3, #0
	bl	func_080ABAA8
	adds	r1, r0, #0
	movs	r0, #1
	eors	r1, r0
	b	.L080AB3EC
.L080AB3EA:
	movs	r1, #0
.L080AB3EC:
	strb	r1, [r7, #0x12]
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AB380, .-func_080AB380

@ ------------------------------------------------------------
@ func_080AB3FC  @ ROM 0x0AB3FC  (120 bytes, 58 ins)  [Stan: func_080AB9C4 @ 080AB9C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB3FC
	.type func_080AB3FC, %function
func_080AB3FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	ldr	r0, [r7, #0x28]
	str	r0, [r7, #0xc]
	movs	r0, #0x14
	adds	r0, r0, r7
	mov	r8, r0
	adds	r6, r7, #0
	adds	r6, #0x20
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r7, #0
	adds	r0, #0xc
	str	r0, [sp, #4]
	mov	r0, r8
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_080ABB5C
	ldr	r0, [r7, #0x2c]
	cmp	r0, #0
	beq	.L080AB464
	ldr	r1, [r7, #0xc]
	adds	r1, r1, r0
	movs	r0, #0x20
	ldrsh	r2, [r7, r0]
	movs	r0, #2
	ldrsh	r4, [r6, r0]
	movs	r0, #4
	ldrsh	r5, [r6, r0]
	movs	r0, #6
	ldrsh	r6, [r6, r0]
	add	r3, sp, #8
	adds	r2, r1, r2
	adds	r0, r3, #0
	strh	r2, [r0]
	strh	r4, [r3, #2]
	adds	r1, r1, r5
	strh	r1, [r3, #4]
	strh	r6, [r3, #6]
	mov	r0, r8
	adds	r1, r3, #0
	bl	func_080ABAA8
	adds	r1, r0, #0
	movs	r0, #1
	eors	r1, r0
	b	.L080AB466
.L080AB464:
	movs	r1, #0
.L080AB466:
	strb	r1, [r7, #0x13]
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AB3FC, .-func_080AB3FC

@ ------------------------------------------------------------
@ func_080AB474  @ ROM 0x0AB474  (84 bytes, 41 ins)  [Stan: func_080ABA3C @ 080ABA3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB474
	.type func_080AB474, %function
func_080AB474:
	push	{r4, lr}
	sub	sp, #0x34
	adds	r4, r0, #0
	mov	r1, sp
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r0, [sp, #0xc]
	strb	r0, [r1, #0x10]
	strb	r0, [r1, #0x11]
	strb	r0, [r1, #0x12]
	strb	r0, [r1, #0x13]
	add	r1, sp, #0x14
	str	r0, [sp, #0x14]
	str	r0, [r1, #4]
	strh	r0, [r1, #8]
	strh	r0, [r1, #0xa]
	add	r1, sp, #0x20
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	movs	r1, #1
	str	r1, [sp, #0x28]
	str	r0, [sp, #0x2c]
	str	r0, [sp, #0x30]
	mov	r0, sp
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	strb	r1, [r0, #0x12]
	strb	r1, [r0, #0x13]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #0x34
	bl	func_080D314C
	adds	r0, r4, #0
	add	sp, #0x34
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080AB474, .-func_080AB474

@ ------------------------------------------------------------
@ func_080AB4C8  @ ROM 0x0AB4C8  (270 bytes, 131 ins)  [Stan: func_080ABA90 @ 080ABA90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB4C8
	.type func_080AB4C8, %function
func_080AB4C8:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r7, r2, #0
	movs	r0, #0x20
	ldrsh	r1, [r4, r0]
	movs	r2, #4
	ldrsh	r0, [r6, r2]
	cmp	r1, r0
	bge	.L080AB550
	movs	r0, #0
	ldrsh	r1, [r6, r0]
	movs	r2, #0x24
	ldrsh	r0, [r4, r2]
	cmp	r1, r0
	bge	.L080AB550
	movs	r0, #0x26
	ldrsh	r1, [r4, r0]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	subs	r5, r1, r0
	cmp	r5, #0
	bgt	.L080AB51C
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB508
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L080AB50A
.L080AB508:
	adds	r0, r1, #0
.L080AB50A:
	adds	r0, r5, r0
	cmp	r0, #0
	ble	.L080AB51C
	rsbs	r0, r5, #0
	str	r0, [r4]
	cmp	r7, #1
	bne	.L080AB51C
	movs	r0, #0
	strb	r0, [r4, #0x10]
.L080AB51C:
	movs	r0, #0x22
	ldrsh	r1, [r4, r0]
	movs	r2, #6
	ldrsh	r0, [r6, r2]
	subs	r5, r1, r0
	cmp	r5, #0
	blt	.L080AB550
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L080AB53C
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L080AB53E
.L080AB53C:
	adds	r0, r1, #0
.L080AB53E:
	adds	r0, r5, r0
	cmp	r0, #0
	bge	.L080AB550
	rsbs	r0, r5, #0
	str	r0, [r4, #4]
	cmp	r7, #1
	bne	.L080AB550
	movs	r0, #0
	strb	r0, [r4, #0x11]
.L080AB550:
	movs	r0, #0x22
	ldrsh	r1, [r4, r0]
	movs	r2, #6
	ldrsh	r0, [r6, r2]
	cmp	r1, r0
	bge	.L080AB5D0
	movs	r0, #2
	ldrsh	r1, [r6, r0]
	movs	r2, #0x26
	ldrsh	r0, [r4, r2]
	cmp	r1, r0
	bge	.L080AB5D0
	movs	r0, #0x20
	ldrsh	r1, [r4, r0]
	movs	r2, #4
	ldrsh	r0, [r6, r2]
	subs	r5, r1, r0
	cmp	r5, #0
	blt	.L080AB59C
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L080AB588
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L080AB58A
.L080AB588:
	adds	r0, r1, #0
.L080AB58A:
	adds	r0, r5, r0
	cmp	r0, #0
	bge	.L080AB59C
	rsbs	r0, r5, #0
	str	r0, [r4, #8]
	cmp	r7, #1
	bne	.L080AB59C
	movs	r0, #0
	strb	r0, [r4, #0x12]
.L080AB59C:
	movs	r0, #0x24
	ldrsh	r1, [r4, r0]
	movs	r2, #0
	ldrsh	r0, [r6, r2]
	subs	r5, r1, r0
	cmp	r5, #0
	bgt	.L080AB5D0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB5BC
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L080AB5BE
.L080AB5BC:
	adds	r0, r1, #0
.L080AB5BE:
	adds	r0, r5, r0
	cmp	r0, #0
	ble	.L080AB5D0
	rsbs	r0, r5, #0
	str	r0, [r4, #0xc]
	cmp	r7, #1
	bne	.L080AB5D0
	movs	r0, #0
	strb	r0, [r4, #0x13]
.L080AB5D0:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AB4C8, .-func_080AB4C8

@ ------------------------------------------------------------
@ func_080AB5D8  @ ROM 0x0AB5D8  (34 bytes, 16 ins)  [Stan: func_080ABBA0 @ 080ABBA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB5D8
	.type func_080AB5D8, %function
func_080AB5D8:
	push	{lr}
	sub	sp, #8
	adds	r2, r0, #0
	ldr	r0, [r2, #0x24]
	str	r0, [r2]
	adds	r0, r2, #0
	adds	r0, #0x10
	adds	r1, r2, #0
	adds	r1, #0x1c
	movs	r3, #0
	str	r3, [sp]
	str	r3, [sp, #4]
	bl	func_080ABDC0
	add	sp, #8
	pop	{r0}
	bx	r0
	.size func_080AB5D8, .-func_080AB5D8

@ ------------------------------------------------------------
@ func_080AB5FC  @ ROM 0x0AB5FC  (38 bytes, 18 ins)  [Stan: func_080ABBC4 @ 080ABBC4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB5FC
	.type func_080AB5FC, %function
func_080AB5FC:
	push	{lr}
	sub	sp, #8
	adds	r2, r0, #0
	ldr	r0, [r2, #0x24]
	rsbs	r0, r0, #0
	str	r0, [r2, #4]
	adds	r0, r2, #0
	adds	r0, #0x10
	adds	r1, r2, #0
	adds	r1, #0x1c
	adds	r3, r2, #4
	movs	r2, #0
	str	r2, [sp]
	str	r2, [sp, #4]
	bl	func_080ABDC0
	add	sp, #8
	pop	{r0}
	bx	r0
	.size func_080AB5FC, .-func_080AB5FC

@ ------------------------------------------------------------
@ func_080AB624  @ ROM 0x0AB624  (40 bytes, 19 ins)  [Stan: func_080ABBEC @ 080ABBEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB624
	.type func_080AB624, %function
func_080AB624:
	push	{lr}
	sub	sp, #8
	adds	r2, r0, #0
	ldr	r0, [r2, #0x24]
	rsbs	r0, r0, #0
	str	r0, [r2, #8]
	adds	r0, r2, #0
	adds	r0, #0x10
	adds	r1, r2, #0
	adds	r1, #0x1c
	adds	r2, #8
	str	r2, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #0
	bl	func_080ABDC0
	add	sp, #8
	pop	{r0}
	bx	r0
	.size func_080AB624, .-func_080AB624

@ ------------------------------------------------------------
@ func_080AB64C  @ ROM 0x0AB64C  (42 bytes, 20 ins)  [Stan: func_080ABC14 @ 080ABC14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB64C
	.type func_080AB64C, %function
func_080AB64C:
	push	{lr}
	sub	sp, #8
	adds	r3, r0, #0
	ldr	r0, [r3, #0x24]
	str	r0, [r3, #0xc]
	adds	r0, r3, #0
	adds	r0, #0x10
	adds	r1, r3, #0
	adds	r1, #0x1c
	movs	r2, #0
	str	r2, [sp]
	adds	r2, r3, #0
	adds	r2, #0xc
	str	r2, [sp, #4]
	movs	r2, #0
	movs	r3, #0
	bl	func_080ABDC0
	add	sp, #8
	pop	{r0}
	bx	r0
	.size func_080AB64C, .-func_080AB64C

@ ------------------------------------------------------------
@ func_080AB678  @ ROM 0x0AB678  (536 bytes, 255 ins)  [Stan: func_080ABC40 @ 080ABC40]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB678
	.type func_080AB678, %function
func_080AB678:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	ldr	r4, [sp, #0x44]
	subs	r2, r2, r0
	str	r2, [sp, #0x10]
	subs	r3, r3, r1
	mov	sl, r3
	adds	r1, r2, #0
	cmp	r2, #0
	bge	.L080AB696
	rsbs	r1, r2, #0
.L080AB696:
	mov	r0, sl
	cmp	r0, #0
	bge	.L080AB69E
	rsbs	r0, r0, #0
.L080AB69E:
	movs	r2, #0
	str	r2, [sp, #0x14]
	lsls	r2, r1, #1
	lsls	r3, r0, #1
	adds	r0, r3, r0
	cmp	r2, r0
	ble	.L080AB6B2
	movs	r5, #1
	str	r5, [sp, #0x14]
	b	.L080AB6BE
.L080AB6B2:
	adds	r0, r2, r1
	cmp	r0, r3
	bge	.L080AB6BE
	movs	r0, #1
	rsbs	r0, r0, #0
	str	r0, [sp, #0x14]
.L080AB6BE:
	ldr	r1, [pc, #0x30]
	str	r1, [sp, #0x18]
	movs	r2, #0
	str	r2, [sp, #0x1c]
	movs	r5, #0
	str	r5, [sp, #0x20]
.L080AB6CA:
	ldr	r7, [sp, #0x20]
	ldr	r0, [sp, #0x48]
	adds	r1, r7, #0
	bl	func_080AB1DC
	adds	r5, r0, #0
	movs	r0, #1
	mov	r8, r0
	movs	r1, #0
	mov	sb, r1
	movs	r1, #1
	cmp	r5, #1
	beq	.L080AB73C
	cmp	r5, #1
	bgt	.L080AB6F4
	cmp	r5, #0
	beq	.L080AB6FE
	b	.L080AB800
	.word	0xFFFF0000
	.byte	0xFF
	.byte	0x7F
.L080AB6F4:
	cmp	r5, #2
	beq	.L080AB776
	cmp	r5, #3
	beq	.L080AB7B6
	b	.L080AB800
.L080AB6FE:
	movs	r0, #0
	mov	r2, sl
	cmp	r2, #0
	bgt	.L080AB708
	movs	r0, #1
.L080AB708:
	mov	r8, r0
	ldr	r0, [sp, #0x14]
	lsrs	r0, r0, #0x1f
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB724
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L080AB726
.L080AB724:
	adds	r0, r1, #0
.L080AB726:
	cmp	r0, #0
	bne	.L080AB7FE
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB738
	adds	r0, r4, #0
	bl	func_080AB294
.L080AB738:
	ldrb	r0, [r4, #0x10]
	b	.L080AB7F8
.L080AB73C:
	mov	r1, sl
	mvns	r0, r1
	lsrs	r0, r0, #0x1f
	mov	r8, r0
	ldr	r2, [sp, #0x14]
	lsrs	r2, r2, #0x1f
	mov	sb, r2
	movs	r6, #0
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L080AB75E
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L080AB760
.L080AB75E:
	adds	r0, r1, #0
.L080AB760:
	cmp	r0, #0
	bne	.L080AB7FE
	ldr	r1, [r4, #0x28]
	ldr	r0, [r4, #4]
	cmn	r0, r1
	bge	.L080AB772
	adds	r0, r4, #0
	bl	func_080AB308
.L080AB772:
	ldrb	r0, [r4, #0x11]
	b	.L080AB7F8
.L080AB776:
	ldr	r1, [sp, #0x10]
	mvns	r0, r1
	lsrs	r0, r0, #0x1f
	mov	r8, r0
	movs	r0, #0
	ldr	r2, [sp, #0x14]
	cmp	r2, #0
	ble	.L080AB788
	movs	r0, #1
.L080AB788:
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L080AB79E
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L080AB7A0
.L080AB79E:
	adds	r0, r1, #0
.L080AB7A0:
	cmp	r0, #0
	bne	.L080AB7FE
	ldr	r1, [r4, #0x28]
	ldr	r0, [r4, #8]
	cmn	r0, r1
	bge	.L080AB7B2
	adds	r0, r4, #0
	bl	func_080AB380
.L080AB7B2:
	ldrb	r0, [r4, #0x12]
	b	.L080AB7F8
.L080AB7B6:
	movs	r0, #0
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	bgt	.L080AB7C0
	movs	r0, #1
.L080AB7C0:
	mov	r8, r0
	movs	r0, #0
	ldr	r2, [sp, #0x14]
	cmp	r2, #0
	ble	.L080AB7CC
	movs	r0, #1
.L080AB7CC:
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB7E2
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L080AB7E4
.L080AB7E2:
	adds	r0, r1, #0
.L080AB7E4:
	cmp	r0, #0
	bne	.L080AB7FE
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB7F6
	adds	r0, r4, #0
	bl	func_080AB3FC
.L080AB7F6:
	ldrb	r0, [r4, #0x13]
.L080AB7F8:
	cmp	r0, #0
	bne	.L080AB7FE
	movs	r6, #1
.L080AB7FE:
	adds	r1, r6, #0
.L080AB800:
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	r0, r8
	cmp	r0, #0
	beq	.L080AB80C
	movs	r3, #1
.L080AB80C:
	rsbs	r0, r1, #0
	orrs	r0, r1
	asrs	r1, r0, #0x1f
	movs	r0, #8
	ands	r1, r0
	cmp	r7, #2
	bgt	.L080AB82A
	cmp	r7, #1
	bge	.L080AB826
	cmp	r7, #0
	bne	.L080AB82A
	movs	r2, #0
	b	.L080AB82C
.L080AB826:
	movs	r2, #1
	b	.L080AB82C
.L080AB82A:
	movs	r2, #2
.L080AB82C:
	mov	r0, sb
	cmp	r0, #0
	beq	.L080AB838
	lsls	r0, r3, #1
	adds	r0, r1, r0
	b	.L080AB83A
.L080AB838:
	adds	r0, r1, r3
.L080AB83A:
	adds	r0, r0, r2
	ldr	r1, [sp, #0x18]
	cmp	r0, r1
	bne	.L080AB850
	ldr	r2, [sp, #0x1c]
	lsls	r0, r2, #2
	add	r0, sp, r0
	str	r5, [r0]
	adds	r2, #1
	str	r2, [sp, #0x1c]
	b	.L080AB85E
.L080AB850:
	ldr	r1, [sp, #0x18]
	cmp	r0, r1
	bge	.L080AB85E
	str	r5, [sp]
	movs	r2, #1
	str	r2, [sp, #0x1c]
	str	r0, [sp, #0x18]
.L080AB85E:
	ldr	r5, [sp, #0x20]
	adds	r5, #1
	str	r5, [sp, #0x20]
	cmp	r5, #3
	bgt	.L080AB86A
	b	.L080AB6CA
.L080AB86A:
	mov	r4, sp
	ldr	r0, [sp, #0x1c]
	cmp	r0, #1
	bls	.L080AB87A
	bl	func_080AB1C0
	lsls	r0, r0, #2
	b	.L080AB87C
.L080AB87A:
	movs	r0, #0
.L080AB87C:
	adds	r0, r4, r0
	ldr	r0, [r0]
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AB678, .-func_080AB678

@ ------------------------------------------------------------
@ func_080AB890  @ ROM 0x0AB890  (534 bytes, 254 ins)  [Stan: func_080ABE58 @ 080ABE58]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AB890
	.type func_080AB890, %function
func_080AB890:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	ldr	r4, [sp, #0x44]
	subs	r2, r2, r0
	str	r2, [sp, #0x10]
	subs	r3, r3, r1
	mov	sl, r3
	adds	r1, r2, #0
	cmp	r2, #0
	bge	.L080AB8AE
	rsbs	r1, r2, #0
.L080AB8AE:
	mov	r0, sl
	cmp	r0, #0
	bge	.L080AB8B6
	rsbs	r0, r0, #0
.L080AB8B6:
	movs	r2, #0
	str	r2, [sp, #0x14]
	lsls	r2, r1, #1
	lsls	r3, r0, #1
	adds	r0, r3, r0
	cmp	r2, r0
	ble	.L080AB8CA
	movs	r5, #1
	str	r5, [sp, #0x14]
	b	.L080AB8D6
.L080AB8CA:
	adds	r0, r2, r1
	cmp	r0, r3
	bge	.L080AB8D6
	movs	r0, #1
	rsbs	r0, r0, #0
	str	r0, [sp, #0x14]
.L080AB8D6:
	ldr	r1, [pc, #0x30]
	str	r1, [sp, #0x18]
	movs	r2, #0
	str	r2, [sp, #0x1c]
	movs	r5, #0
	str	r5, [sp, #0x20]
.L080AB8E2:
	ldr	r7, [sp, #0x20]
	ldr	r0, [sp, #0x48]
	adds	r1, r7, #0
	bl	func_080AB1DC
	adds	r5, r0, #0
	movs	r0, #1
	mov	r8, r0
	movs	r1, #0
	mov	sb, r1
	movs	r1, #1
	cmp	r5, #1
	beq	.L080AB954
	cmp	r5, #1
	bgt	.L080AB90C
	cmp	r5, #0
	beq	.L080AB916
	b	.L080ABA18
	.word	0xFFFF0000
	.byte	0xFF
	.byte	0x7F
.L080AB90C:
	cmp	r5, #2
	beq	.L080AB98E
	cmp	r5, #3
	beq	.L080AB9CE
	b	.L080ABA18
.L080AB916:
	movs	r0, #0
	mov	r2, sl
	cmp	r2, #0
	bgt	.L080AB920
	movs	r0, #1
.L080AB920:
	mov	r8, r0
	ldr	r0, [sp, #0x14]
	lsrs	r0, r0, #0x1f
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB93C
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L080AB93E
.L080AB93C:
	adds	r0, r1, #0
.L080AB93E:
	cmp	r0, #0
	bne	.L080ABA16
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB950
	adds	r0, r4, #0
	bl	func_080AB294
.L080AB950:
	ldrb	r0, [r4, #0x10]
	b	.L080ABA10
.L080AB954:
	mov	r1, sl
	mvns	r0, r1
	lsrs	r0, r0, #0x1f
	mov	r8, r0
	ldr	r2, [sp, #0x14]
	lsrs	r2, r2, #0x1f
	mov	sb, r2
	movs	r6, #0
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L080AB976
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L080AB978
.L080AB976:
	adds	r0, r1, #0
.L080AB978:
	cmp	r0, #0
	bne	.L080ABA16
	ldr	r1, [r4, #0x28]
	ldr	r0, [r4, #4]
	cmn	r0, r1
	bge	.L080AB98A
	adds	r0, r4, #0
	bl	func_080AB308
.L080AB98A:
	ldrb	r0, [r4, #0x11]
	b	.L080ABA10
.L080AB98E:
	ldr	r1, [sp, #0x10]
	mvns	r0, r1
	lsrs	r0, r0, #0x1f
	mov	r8, r0
	movs	r0, #0
	ldr	r2, [sp, #0x14]
	cmp	r2, #0
	ble	.L080AB9A0
	movs	r0, #1
.L080AB9A0:
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L080AB9B6
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L080AB9B8
.L080AB9B6:
	adds	r0, r1, #0
.L080AB9B8:
	cmp	r0, #0
	bne	.L080ABA16
	ldr	r1, [r4, #0x28]
	ldr	r0, [r4, #8]
	cmn	r0, r1
	bge	.L080AB9CA
	adds	r0, r4, #0
	bl	func_080AB380
.L080AB9CA:
	ldrb	r0, [r4, #0x12]
	b	.L080ABA10
.L080AB9CE:
	movs	r0, #0
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	bgt	.L080AB9D8
	movs	r0, #1
.L080AB9D8:
	mov	r8, r0
	movs	r0, #0
	ldr	r2, [sp, #0x14]
	cmp	r2, #0
	ble	.L080AB9E4
	movs	r0, #1
.L080AB9E4:
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080AB9FA
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L080AB9FC
.L080AB9FA:
	adds	r0, r1, #0
.L080AB9FC:
	cmp	r0, #0
	bne	.L080ABA16
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L080ABA0E
	adds	r0, r4, #0
	bl	func_080AB3FC
.L080ABA0E:
	ldrb	r0, [r4, #0x13]
.L080ABA10:
	cmp	r0, #0
	bne	.L080ABA16
	movs	r6, #1
.L080ABA16:
	adds	r1, r6, #0
.L080ABA18:
	movs	r3, #1
	mov	r0, r8
	cmp	r0, #0
	beq	.L080ABA22
	subs	r3, #2
.L080ABA22:
	rsbs	r0, r1, #0
	orrs	r0, r1
	asrs	r1, r0, #0x1f
	movs	r0, #8
	ands	r1, r0
	cmp	r7, #2
	bgt	.L080ABA40
	cmp	r7, #1
	bge	.L080ABA3C
	cmp	r7, #0
	bne	.L080ABA40
	movs	r2, #0
	b	.L080ABA42
.L080ABA3C:
	movs	r2, #1
	b	.L080ABA42
.L080ABA40:
	movs	r2, #2
.L080ABA42:
	mov	r0, sb
	cmp	r0, #0
	beq	.L080ABA4E
	lsls	r0, r3, #1
	adds	r0, r1, r0
	b	.L080ABA50
.L080ABA4E:
	adds	r0, r1, r3
.L080ABA50:
	adds	r0, r0, r2
	ldr	r1, [sp, #0x18]
	cmp	r0, r1
	bne	.L080ABA66
	ldr	r2, [sp, #0x1c]
	lsls	r0, r2, #2
	add	r0, sp, r0
	str	r5, [r0]
	adds	r2, #1
	str	r2, [sp, #0x1c]
	b	.L080ABA74
.L080ABA66:
	ldr	r1, [sp, #0x18]
	cmp	r0, r1
	bge	.L080ABA74
	str	r5, [sp]
	movs	r2, #1
	str	r2, [sp, #0x1c]
	str	r0, [sp, #0x18]
.L080ABA74:
	ldr	r5, [sp, #0x20]
	adds	r5, #1
	str	r5, [sp, #0x20]
	cmp	r5, #3
	bgt	.L080ABA80
	b	.L080AB8E2
.L080ABA80:
	mov	r4, sp
	ldr	r0, [sp, #0x1c]
	cmp	r0, #1
	bls	.L080ABA90
	bl	func_080AB1C0
	lsls	r0, r0, #2
	b	.L080ABA92
.L080ABA90:
	movs	r0, #0
.L080ABA92:
	adds	r0, r4, r0
	ldr	r0, [r0]
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AB890, .-func_080AB890

@ ------------------------------------------------------------
@ func_080ABAA8  @ ROM 0x0ABAA8  (178 bytes, 89 ins)  [Stan: func_080AC070 @ 080AC070]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080ABAA8
	.type func_080ABAA8, %function
func_080ABAA8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r2, r0, #0
	ldrh	r0, [r1]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x13
	str	r0, [sp]
	movs	r3, #4
	ldrsh	r0, [r1, r3]
	adds	r0, #7
	asrs	r0, r0, #3
	mov	r8, r0
	ldrh	r0, [r1, #2]
	lsls	r0, r0, #0x10
	asrs	r3, r0, #0x13
	movs	r4, #6
	ldrsh	r0, [r1, r4]
	adds	r0, #7
	asrs	r0, r0, #3
	mov	sl, r0
	ldr	r7, [r2]
	ldrh	r0, [r2, #8]
	mov	sb, r0
	cmp	r7, #0
	beq	.L080ABB48
	ldr	r1, [sp]
	cmp	r1, #0
	blt	.L080ABB48
	cmp	r8, sb
	bhi	.L080ABB48
	cmp	r3, #0
	blt	.L080ABB48
	ldrh	r4, [r2, #0xa]
	cmp	sl, r4
	bgt	.L080ABB48
	ldr	r2, [r2, #4]
	mov	ip, r2
	adds	r6, r3, #0
	cmp	r6, sl
	bge	.L080ABB44
	mov	r5, sb
	muls	r5, r6, r5
.L080ABB04:
	ldr	r2, [sp]
	cmp	r2, r8
	bge	.L080ABB3C
	adds	r0, r2, r5
	lsls	r4, r0, #2
	mov	r1, ip
	adds	r0, r5, r1
	adds	r3, r2, r0
.L080ABB14:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080ABB22
	ldrb	r0, [r3]
	lsls	r0, r0, #2
	adds	r0, r7, r0
	b	.L080ABB24
.L080ABB22:
	adds	r0, r7, r4
.L080ABB24:
	ldr	r1, [r0]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	bne	.L080ABB48
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	blt	.L080ABB48
	adds	r4, #4
	adds	r3, #1
	adds	r2, #1
	cmp	r2, r8
	blt	.L080ABB14
.L080ABB3C:
	add	r5, sb
	adds	r6, #1
	cmp	r6, sl
	blt	.L080ABB04
.L080ABB44:
	movs	r0, #0
	b	.L080ABB4A
.L080ABB48:
	movs	r0, #1
.L080ABB4A:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080ABAA8, .-func_080ABAA8

@ ------------------------------------------------------------
@ func_080ABB5C  @ ROM 0x0ABB5C  (612 bytes, 306 ins)  [Stan: func_080AC124 @ 080AC124]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080ABB5C
	.type func_080ABB5C, %function
func_080ABB5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r4, r0, #0
	str	r1, [sp]
	str	r2, [sp, #4]
	str	r3, [sp, #8]
	ldrh	r0, [r1]
	lsls	r0, r0, #0x10
	asrs	r7, r0, #0x13
	movs	r2, #4
	ldrsh	r0, [r1, r2]
	adds	r0, #7
	asrs	r0, r0, #3
	str	r0, [sp, #0xc]
	ldrh	r0, [r1, #2]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x13
	str	r0, [sp, #0x10]
	movs	r3, #6
	ldrsh	r1, [r1, r3]
	adds	r0, r1, #7
	asrs	r0, r0, #3
	str	r0, [sp, #0x14]
	ldr	r0, [r4]
	mov	r8, r0
	ldrh	r2, [r4, #8]
	mov	sb, r2
	ldr	r3, [r4, #4]
	mov	sl, r3
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L080ABC18
	ldr	r2, [r0]
	str	r2, [sp, #0x18]
	ldr	r3, [sp, #0x14]
	lsls	r0, r3, #3
	subs	r6, r0, r1
	cmp	r6, r2
	bge	.L080ABC18
	ldrh	r0, [r4, #0xa]
	subs	r0, #1
	str	r0, [sp, #0x1c]
	mov	ip, r3
	cmp	r3, r0
	bgt	.L080ABC14
	mov	r5, sb
	muls	r5, r3, r5
.L080ABBC2:
	adds	r4, r7, #0
	ldr	r0, [sp, #0xc]
	cmp	r7, r0
	bge	.L080ABC00
	adds	r0, r7, r5
	lsls	r3, r0, #2
	mov	r1, sl
	adds	r0, r5, r1
	adds	r2, r7, r0
.L080ABBD4:
	mov	r0, sl
	cmp	r0, #0
	beq	.L080ABBE2
	ldrb	r0, [r2]
	lsls	r0, r0, #2
	add	r0, r8
	b	.L080ABBE6
.L080ABBE2:
	mov	r1, r8
	adds	r0, r1, r3
.L080ABBE6:
	ldr	r1, [r0]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	bne	.L080ABC14
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	blt	.L080ABC14
	adds	r3, #4
	adds	r2, #1
	adds	r4, #1
	ldr	r0, [sp, #0xc]
	cmp	r4, r0
	blt	.L080ABBD4
.L080ABC00:
	adds	r6, #8
	ldr	r1, [sp, #0x18]
	cmp	r6, r1
	bge	.L080ABC18
	add	r5, sb
	movs	r2, #1
	add	ip, r2
	ldr	r3, [sp, #0x1c]
	cmp	ip, r3
	ble	.L080ABBC2
.L080ABC14:
	ldr	r0, [sp, #4]
	str	r6, [r0]
.L080ABC18:
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080ABCA2
	ldr	r2, [r1]
	str	r2, [sp, #0x20]
	ldr	r3, [sp, #0x10]
	lsls	r1, r3, #3
	ldr	r2, [sp]
	movs	r3, #2
	ldrsh	r0, [r2, r3]
	subs	r1, r1, r0
	mov	ip, r1
	ldr	r0, [sp, #0x20]
	cmp	ip, r0
	ble	.L080ABCA2
	ldr	r6, [sp, #0x10]
	subs	r6, #1
	cmp	r6, #0
	blt	.L080ABC9C
	mov	r5, sb
	muls	r5, r6, r5
	mov	r1, sb
	rsbs	r1, r1, #0
	str	r1, [sp, #0x30]
.L080ABC48:
	adds	r4, r7, #0
	ldr	r2, [sp, #0xc]
	cmp	r7, r2
	bge	.L080ABC86
	adds	r0, r7, r5
	lsls	r3, r0, #2
	mov	r1, sl
	adds	r0, r5, r1
	adds	r1, r7, r0
.L080ABC5A:
	mov	r2, sl
	cmp	r2, #0
	beq	.L080ABC68
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	add	r0, r8
	b	.L080ABC6C
.L080ABC68:
	mov	r2, r8
	adds	r0, r2, r3
.L080ABC6C:
	ldr	r2, [r0]
	lsls	r0, r2, #0x1f
	cmp	r0, #0
	bne	.L080ABC9C
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	blt	.L080ABC9C
	adds	r3, #4
	adds	r1, #1
	adds	r4, #1
	ldr	r0, [sp, #0xc]
	cmp	r4, r0
	blt	.L080ABC5A
.L080ABC86:
	movs	r1, #8
	rsbs	r1, r1, #0
	add	ip, r1
	ldr	r2, [sp, #0x20]
	cmp	ip, r2
	ble	.L080ABCA2
	ldr	r3, [sp, #0x30]
	adds	r5, r5, r3
	subs	r6, #1
	cmp	r6, #0
	bge	.L080ABC48
.L080ABC9C:
	mov	r0, ip
	ldr	r1, [sp, #8]
	str	r0, [r1]
.L080ABCA2:
	ldr	r2, [sp, #0x54]
	cmp	r2, #0
	beq	.L080ABD22
	ldr	r3, [r2]
	mov	ip, r3
	lsls	r1, r7, #3
	ldr	r2, [sp]
	movs	r3, #0
	ldrsh	r0, [r2, r3]
	subs	r6, r1, r0
	cmp	r6, ip
	ble	.L080ABD22
	subs	r5, r7, #1
	cmp	r5, #0
	blt	.L080ABD1E
	ldr	r1, [sp, #0x10]
	lsls	r0, r1, #2
	mov	r2, sb
	muls	r2, r0, r2
	str	r2, [sp, #0x2c]
.L080ABCCA:
	ldr	r4, [sp, #0x10]
	ldr	r3, [sp, #0x14]
	cmp	r4, r3
	bge	.L080ABD12
	lsls	r0, r5, #2
	ldr	r1, [sp, #0x2c]
	adds	r3, r1, r0
	mov	r1, sb
	muls	r1, r4, r1
	mov	r2, sl
	adds	r0, r5, r2
	adds	r1, r1, r0
	mov	r0, sb
	lsls	r7, r0, #2
.L080ABCE6:
	mov	r2, sl
	cmp	r2, #0
	beq	.L080ABCF4
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	add	r0, r8
	b	.L080ABCF8
.L080ABCF4:
	mov	r2, r8
	adds	r0, r2, r3
.L080ABCF8:
	ldr	r2, [r0]
	lsls	r0, r2, #0x1f
	cmp	r0, #0
	bne	.L080ABD1E
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	blt	.L080ABD1E
	adds	r3, r3, r7
	add	r1, sb
	adds	r4, #1
	ldr	r0, [sp, #0x14]
	cmp	r4, r0
	blt	.L080ABCE6
.L080ABD12:
	subs	r6, #8
	cmp	r6, ip
	ble	.L080ABD22
	subs	r5, #1
	cmp	r5, #0
	bge	.L080ABCCA
.L080ABD1E:
	ldr	r1, [sp, #0x54]
	str	r6, [r1]
.L080ABD22:
	ldr	r2, [sp, #0x58]
	cmp	r2, #0
	beq	.L080ABDB0
	ldr	r3, [r2]
	str	r3, [sp, #0x24]
	ldr	r0, [sp, #0xc]
	lsls	r1, r0, #3
	ldr	r2, [sp]
	movs	r3, #4
	ldrsh	r0, [r2, r3]
	subs	r6, r1, r0
	ldr	r0, [sp, #0x24]
	cmp	r6, r0
	bge	.L080ABDB0
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r1, sb
	mov	ip, r1
	ldr	r5, [sp, #0xc]
	cmp	r5, ip
	bgt	.L080ABDAC
	ldr	r2, [sp, #0x10]
	lsls	r0, r2, #2
	mov	r3, sb
	muls	r3, r0, r3
	str	r3, [sp, #0x28]
.L080ABD56:
	ldr	r3, [sp, #0x10]
	ldr	r0, [sp, #0x14]
	cmp	r3, r0
	bge	.L080ABD9E
	lsls	r0, r5, #2
	ldr	r1, [sp, #0x28]
	adds	r4, r1, r0
	mov	r1, sb
	muls	r1, r3, r1
	mov	r2, sl
	adds	r0, r5, r2
	adds	r1, r1, r0
	mov	r0, sb
	lsls	r7, r0, #2
.L080ABD72:
	mov	r2, sl
	cmp	r2, #0
	beq	.L080ABD80
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	add	r0, r8
	b	.L080ABD84
.L080ABD80:
	mov	r2, r8
	adds	r0, r2, r4
.L080ABD84:
	ldr	r2, [r0]
	lsls	r0, r2, #0x1f
	cmp	r0, #0
	bne	.L080ABDAC
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	blt	.L080ABDAC
	adds	r4, r4, r7
	add	r1, sb
	adds	r3, #1
	ldr	r0, [sp, #0x14]
	cmp	r3, r0
	blt	.L080ABD72
.L080ABD9E:
	adds	r6, #8
	ldr	r1, [sp, #0x24]
	cmp	r6, r1
	bge	.L080ABDB0
	adds	r5, #1
	cmp	r5, ip
	ble	.L080ABD56
.L080ABDAC:
	ldr	r2, [sp, #0x58]
	str	r6, [r2]
.L080ABDB0:
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080ABB5C, .-func_080ABB5C

@ ------------------------------------------------------------
@ func_080ABDC0  @ ROM 0x0ABDC0  (584 bytes, 292 ins)  [Stan: func_080AC388 @ 080AC388]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080ABDC0
	.type func_080ABDC0, %function
func_080ABDC0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	adds	r4, r0, #0
	str	r1, [sp]
	str	r2, [sp, #4]
	str	r3, [sp, #8]
	ldrh	r0, [r1]
	lsls	r0, r0, #0x10
	asrs	r6, r0, #0x13
	movs	r2, #4
	ldrsh	r0, [r1, r2]
	adds	r0, #7
	asrs	r0, r0, #3
	mov	sl, r0
	ldrh	r0, [r1, #2]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x13
	str	r0, [sp, #0xc]
	movs	r3, #6
	ldrsh	r1, [r1, r3]
	adds	r0, r1, #7
	asrs	r0, r0, #3
	str	r0, [sp, #0x10]
	ldr	r7, [r4]
	mov	ip, r7
	ldrh	r0, [r4, #8]
	mov	r8, r0
	ldr	r2, [r4, #4]
	mov	sb, r2
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L080ABE74
	ldr	r7, [r3]
	str	r7, [sp, #0x14]
	ldr	r2, [sp, #0x10]
	lsls	r0, r2, #3
	subs	r5, r0, r1
	cmp	r5, r7
	bge	.L080ABE74
	ldrh	r0, [r4, #0xa]
	subs	r0, #1
	str	r0, [sp, #0x18]
	str	r2, [sp, #0x2c]
	cmp	r2, r0
	bgt	.L080ABE70
	mov	r4, r8
	muls	r4, r2, r4
.L080ABE26:
	adds	r3, r6, #0
	cmp	r6, sl
	bge	.L080ABE5A
	adds	r0, r6, r4
	lsls	r2, r0, #2
	mov	r7, sb
	adds	r0, r4, r7
	adds	r1, r6, r0
.L080ABE36:
	mov	r0, sb
	cmp	r0, #0
	beq	.L080ABE44
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	add	r0, ip
	b	.L080ABE48
.L080ABE44:
	mov	r7, ip
	adds	r0, r7, r2
.L080ABE48:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080ABE70
	adds	r2, #4
	adds	r1, #1
	adds	r3, #1
	cmp	r3, sl
	blt	.L080ABE36
.L080ABE5A:
	adds	r5, #8
	ldr	r0, [sp, #0x14]
	cmp	r5, r0
	bge	.L080ABE74
	add	r4, r8
	ldr	r1, [sp, #0x2c]
	adds	r1, #1
	str	r1, [sp, #0x2c]
	ldr	r2, [sp, #0x18]
	cmp	r1, r2
	ble	.L080ABE26
.L080ABE70:
	ldr	r3, [sp, #4]
	str	r5, [r3]
.L080ABE74:
	ldr	r7, [sp, #8]
	cmp	r7, #0
	beq	.L080ABEF4
	ldr	r0, [r7]
	str	r0, [sp, #0x1c]
	ldr	r2, [sp, #0xc]
	lsls	r1, r2, #3
	ldr	r3, [sp]
	movs	r7, #2
	ldrsh	r0, [r3, r7]
	subs	r1, r1, r0
	str	r1, [sp, #0x2c]
	ldr	r0, [sp, #0x1c]
	cmp	r1, r0
	ble	.L080ABEF4
	adds	r5, r2, #0
	subs	r5, #1
	cmp	r5, #0
	blt	.L080ABEEE
	mov	r4, r8
	muls	r4, r5, r4
	mov	r1, r8
	rsbs	r1, r1, #0
	str	r1, [sp, #0x28]
.L080ABEA4:
	adds	r3, r6, #0
	cmp	r6, sl
	bge	.L080ABED8
	adds	r0, r6, r4
	lsls	r1, r0, #2
	mov	r2, sb
	adds	r0, r4, r2
	adds	r2, r6, r0
.L080ABEB4:
	mov	r7, sb
	cmp	r7, #0
	beq	.L080ABEC2
	ldrb	r0, [r2]
	lsls	r0, r0, #2
	add	r0, ip
	b	.L080ABEC6
.L080ABEC2:
	mov	r7, ip
	adds	r0, r7, r1
.L080ABEC6:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080ABEEE
	adds	r1, #4
	adds	r2, #1
	adds	r3, #1
	cmp	r3, sl
	blt	.L080ABEB4
.L080ABED8:
	ldr	r0, [sp, #0x2c]
	subs	r0, #8
	str	r0, [sp, #0x2c]
	ldr	r1, [sp, #0x1c]
	cmp	r0, r1
	ble	.L080ABEF4
	ldr	r2, [sp, #0x28]
	adds	r4, r4, r2
	subs	r5, #1
	cmp	r5, #0
	bge	.L080ABEA4
.L080ABEEE:
	ldr	r3, [sp, #0x2c]
	ldr	r7, [sp, #8]
	str	r3, [r7]
.L080ABEF4:
	ldr	r0, [sp, #0x50]
	cmp	r0, #0
	beq	.L080ABF72
	ldr	r1, [r0]
	str	r1, [sp, #0x2c]
	lsls	r1, r6, #3
	ldr	r2, [sp]
	movs	r3, #0
	ldrsh	r0, [r2, r3]
	subs	r5, r1, r0
	ldr	r7, [sp, #0x2c]
	cmp	r5, r7
	ble	.L080ABF72
	subs	r4, r6, #1
	cmp	r4, #0
	blt	.L080ABF6E
	ldr	r1, [sp, #0xc]
	lsls	r0, r1, #2
	mov	r2, r8
	muls	r2, r0, r2
	str	r2, [sp, #0x24]
.L080ABF1E:
	ldr	r3, [sp, #0xc]
	ldr	r6, [sp, #0x10]
	cmp	r3, r6
	bge	.L080ABF60
	lsls	r0, r4, #2
	ldr	r7, [sp, #0x24]
	adds	r2, r7, r0
	mov	r1, r8
	muls	r1, r3, r1
	mov	r6, sb
	adds	r0, r4, r6
	adds	r1, r1, r0
	mov	r7, r8
	lsls	r6, r7, #2
.L080ABF3A:
	mov	r0, sb
	cmp	r0, #0
	beq	.L080ABF48
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	add	r0, ip
	b	.L080ABF4C
.L080ABF48:
	mov	r7, ip
	adds	r0, r7, r2
.L080ABF4C:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080ABF6E
	adds	r2, r2, r6
	add	r1, r8
	adds	r3, #1
	ldr	r0, [sp, #0x10]
	cmp	r3, r0
	blt	.L080ABF3A
.L080ABF60:
	subs	r5, #8
	ldr	r1, [sp, #0x2c]
	cmp	r5, r1
	ble	.L080ABF72
	subs	r4, #1
	cmp	r4, #0
	bge	.L080ABF1E
.L080ABF6E:
	ldr	r2, [sp, #0x50]
	str	r5, [r2]
.L080ABF72:
	ldr	r3, [sp, #0x54]
	cmp	r3, #0
	beq	.L080ABFF8
	ldr	r6, [r3]
	str	r6, [sp, #0x20]
	mov	r7, sl
	lsls	r1, r7, #3
	ldr	r2, [sp]
	movs	r3, #4
	ldrsh	r0, [r2, r3]
	subs	r5, r1, r0
	cmp	r5, r6
	bge	.L080ABFF8
	mov	r6, r8
	subs	r6, #1
	str	r6, [sp, #0x2c]
	mov	r4, sl
	cmp	r4, r6
	bgt	.L080ABFF4
	ldr	r7, [sp, #0xc]
	lsls	r0, r7, #2
	mov	r1, r8
	muls	r1, r0, r1
	mov	sl, r1
.L080ABFA2:
	ldr	r2, [sp, #0xc]
	ldr	r3, [sp, #0x10]
	cmp	r2, r3
	bge	.L080ABFE4
	lsls	r0, r4, #2
	mov	r6, sl
	adds	r3, r6, r0
	mov	r1, r8
	muls	r1, r2, r1
	mov	r7, sb
	adds	r0, r4, r7
	adds	r1, r1, r0
	mov	r0, r8
	lsls	r6, r0, #2
.L080ABFBE:
	mov	r7, sb
	cmp	r7, #0
	beq	.L080ABFCC
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	add	r0, ip
	b	.L080ABFD0
.L080ABFCC:
	mov	r7, ip
	adds	r0, r7, r3
.L080ABFD0:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080ABFF4
	adds	r3, r3, r6
	add	r1, r8
	adds	r2, #1
	ldr	r0, [sp, #0x10]
	cmp	r2, r0
	blt	.L080ABFBE
.L080ABFE4:
	adds	r5, #8
	ldr	r1, [sp, #0x20]
	cmp	r5, r1
	bge	.L080ABFF8
	adds	r4, #1
	ldr	r2, [sp, #0x2c]
	cmp	r4, r2
	ble	.L080ABFA2
.L080ABFF4:
	ldr	r3, [sp, #0x54]
	str	r5, [r3]
.L080ABFF8:
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080ABDC0, .-func_080ABDC0

@ ------------------------------------------------------------
@ func_080AC008  @ ROM 0x0AC008  (164 bytes, 82 ins)  [Stan: func_080AC5D0 @ 080AC5D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC008
	.type func_080AC008, %function
func_080AC008:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r4, r0, #0
	adds	r0, r2, #0
	subs	r0, #8
	asrs	r3, r0, #3
	subs	r0, r1, #6
	asrs	r0, r0, #3
	mov	sl, r0
	adds	r2, #3
	asrs	r2, r2, #3
	mov	r8, r2
	adds	r1, #5
	asrs	r7, r1, #3
	cmp	r3, r8
	bgt	.L080AC050
	cmp	sl, r7
	bgt	.L080AC050
	ldrh	r0, [r4, #8]
	mov	sb, r0
	cmp	r3, #0
	blt	.L080AC050
	mov	r1, sl
	cmp	r1, #0
	blt	.L080AC050
	ldrh	r0, [r4, #0xa]
	cmp	r8, r0
	bhs	.L080AC050
	cmp	r7, sb
	bhs	.L080AC050
	ldr	r6, [r4]
	cmp	r6, #0
	bne	.L080AC054
.L080AC050:
	movs	r0, #0
	b	.L080AC09E
.L080AC054:
	ldr	r4, [r4, #4]
	mov	ip, r4
	adds	r5, r3, #0
	cmp	r5, r8
	bgt	.L080AC09C
	mov	r4, sb
	muls	r4, r5, r4
.L080AC062:
	mov	r3, sl
	cmp	r3, r7
	bgt	.L080AC094
	adds	r0, r3, r4
	lsls	r2, r0, #2
	mov	r1, ip
	adds	r0, r4, r1
	adds	r1, r3, r0
.L080AC072:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080AC080
	ldrb	r0, [r1]
	lsls	r0, r0, #2
	adds	r0, r6, r0
	b	.L080AC082
.L080AC080:
	adds	r0, r6, r2
.L080AC082:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080AC050
	adds	r2, #4
	adds	r1, #1
	adds	r3, #1
	cmp	r3, r7
	ble	.L080AC072
.L080AC094:
	add	r4, sb
	adds	r5, #1
	cmp	r5, r8
	ble	.L080AC062
.L080AC09C:
	movs	r0, #1
.L080AC09E:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AC008, .-func_080AC008

@ ------------------------------------------------------------
@ func_080AC0AC  @ ROM 0x0AC0AC  (414 bytes, 190 ins)  [Stan: func_080AC674 @ 080AC674]
@   refs: 0x08311B84, 0x083ED1BC, 0x083ED9FC, 0x08479108, 0x08480BDC, 0x084A3678, 0x084A4E14, 0x084A4F3C ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC0AC
	.type func_080AC0AC, %function
func_080AC0AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r5, r0, #0
	mov	sl, r1
	ldr	r0, [r1]
	movs	r1, #0
	mov	r2, sl
	str	r1, [r2]
	str	r0, [r5]
	movs	r7, #0xca
	lsls	r7, r7, #1
	adds	r0, r5, r7
	str	r1, [r0]
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r3, r5, r0
	movs	r2, #0x15
	movs	r1, #0xff
	mov	ip, r1
	movs	r4, #0
	movs	r7, #1
	mov	r8, r7
	movs	r6, #1
	rsbs	r6, r6, #0
	adds	r0, #0xa0
	adds	r1, r5, r0
.L080AC0E8:
	ldrb	r0, [r1]
	mov	r7, ip
	orrs	r0, r7
	strb	r0, [r1]
	strb	r4, [r1, #1]
	strb	r4, [r1, #2]
	mov	r0, r8
	strb	r0, [r1, #3]
	adds	r1, #0x84
	subs	r2, #1
	cmp	r2, r6
	bne	.L080AC0E8
	ldr	r1, [pc, #0x148]
	adds	r4, r3, r1
	movs	r6, #0xc
	ldr	r2, [pc, #0x148]
	adds	r7, r3, r2
	ldr	r0, [pc, #0x148]
	adds	r0, r0, r3
	mov	r8, r0
	ldr	r1, [pc, #0x144]
	adds	r1, r5, r1
	str	r1, [sp, #8]
	adds	r2, r5, #4
	str	r2, [sp, #4]
	movs	r0, #0xca
	lsls	r0, r0, #1
	adds	r0, r5, r0
	str	r0, [sp, #0xc]
	movs	r1, #0
	mov	sb, r1
.L080AC126:
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	adds	r1, r0, #0
	str	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	strb	r0, [r4, #8]
	movs	r0, #0xff
	strb	r0, [r4, #9]
	mov	r2, sb
	strb	r2, [r4, #0xa]
	adds	r4, #0xc
	subs	r6, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r6, r0
	bne	.L080AC126
	movs	r4, #0
	strb	r4, [r7]
	mov	r7, r8
	strb	r4, [r7]
	movs	r1, #0xdb
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r1, [pc, #0xf8]
	bl	func_0805E410
	movs	r2, #0xde
	lsls	r2, r2, #4
	adds	r0, r5, r2
	ldr	r1, [pc, #0xf0]
	bl	func_0805E410
	movs	r7, #0xe1
	lsls	r7, r7, #4
	adds	r0, r5, r7
	ldr	r1, [pc, #0xe8]
	bl	func_0805E410
	movs	r1, #0xe4
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r1, [pc, #0xe0]
	bl	func_0805E410
	movs	r2, #0xe7
	lsls	r2, r2, #4
	adds	r0, r5, r2
	ldr	r1, [pc, #0xd8]
	bl	func_0805E410
	adds	r7, #0x90
	adds	r0, r5, r7
	ldr	r1, [pc, #0xd4]
	bl	func_0805E410
	movs	r1, #0xed
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r1, [pc, #0xcc]
	bl	func_0805E410
	movs	r2, #0xf0
	lsls	r2, r2, #4
	adds	r0, r5, r2
	ldr	r1, [pc, #0xc4]
	bl	func_0805E410
	adds	r7, #0x90
	adds	r0, r5, r7
	ldr	r1, [pc, #0xbc]
	bl	func_0805E410
	movs	r1, #0xf6
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r1, [pc, #0xb4]
	bl	func_0805E410
	movs	r2, #0xf9
	lsls	r2, r2, #4
	adds	r0, r5, r2
	ldr	r1, [pc, #0xac]
	bl	func_0805E410
	adds	r7, #0x90
	adds	r0, r5, r7
	ldr	r1, [pc, #0xa8]
	bl	func_0805E410
	movs	r1, #0xff
	lsls	r1, r1, #4
	adds	r0, r5, r1
	ldr	r1, [pc, #0xa0]
	bl	func_0805E410
	movs	r2, #0x81
	lsls	r2, r2, #5
	adds	r0, r5, r2
	str	r4, [r0]
	adds	r7, #0x64
	adds	r0, r5, r7
	str	r4, [r0]
	ldr	r0, [pc, #0x90]
	adds	r1, r5, r0
	str	r4, [r1]
	movs	r0, #0
	ldr	r2, [sp, #8]
	strh	r4, [r2]
	strh	r4, [r2, #2]
	strb	r0, [r1, #9]
	str	r4, [sp]
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #0xc]
	cmp	r0, r1
	beq	.L080AC220
	movs	r2, #0
.L080AC21A:
	stm	r0!, {r2}
	cmp	r0, r1
	bne	.L080AC21A
.L080AC220:
	mov	r7, sl
	ldr	r1, [r7]
	cmp	r1, #0
	beq	.L080AC238
	adds	r0, r1, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC238:
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000B78
	.word	0x00000C14
	.word	0x00000C15
	.word	0x0000102C
	.word	0x08311B84
	.word	0x083ED9FC
	.word	0x084A5068
	.word	0x08480BDC
	.word	0x084A3678
	.word	0x084A4F3C
	.word	0x084A4E14
	.word	0x083ED1BC
	.word	0x084ADBDC
	.word	0x084ACE34
	.word	0x084AD4D0
	.word	0x084ABF08
	.word	0x08479108
	.word	0x00001028
	.size func_080AC0AC, .-func_080AC0AC

@ ------------------------------------------------------------
@ func_080AC294  @ ROM 0x0AC294  (256 bytes, 120 ins)  [Stan: func_080AC85C @ 080AC85C]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC294
	.type func_080AC294, %function
func_080AC294:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r7, r1, #0
	movs	r6, #0
	adds	r4, r5, #4
.L080AC29E:
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080AC2B0
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC2B0:
	adds	r4, #4
	adds	r6, #1
	cmp	r6, #0x63
	bls	.L080AC29E
	ldr	r1, [pc, #0xd8]
	adds	r0, r5, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080AC2CE
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC2CE:
	ldr	r2, [pc, #0xc8]
	adds	r0, r5, r2
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080AC2DE
	movs	r1, #3
	bl	func_080AAD1C
.L080AC2DE:
	movs	r1, #0x81
	lsls	r1, r1, #5
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080AC2F0
	movs	r1, #3
	bl	func_0803AA0C
.L080AC2F0:
	movs	r2, #0xff
	lsls	r2, r2, #4
	adds	r0, r5, r2
	ldr	r1, [pc, #0xa4]
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	movs	r0, #0xd1
	lsls	r0, r0, #4
	adds	r6, r5, r0
	cmp	r6, #0
	beq	.L080AC36A
	ldr	r1, [pc, #0x50]
	adds	r4, r5, r1
	cmp	r6, r4
	beq	.L080AC36A
.L080AC354:
	subs	r4, #0xc
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	cmp	r6, r4
	bne	.L080AC354
.L080AC36A:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.L080AC380
	adds	r0, r1, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC380:
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080AC38E
	adds	r0, r5, #0
	bl	func_08000608
.L080AC38E:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001028
	.word	0x00001024
	.word	0x080E4E68
	.word	0x00000DAC
	.size func_080AC294, .-func_080AC294

@ ------------------------------------------------------------
@ func_080AC3A4  @ ROM 0x0AC3A4  (126 bytes, 56 ins)  [Stan: func_080AC96C @ 080AC96C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC3A4
	.type func_080AC3A4, %function
func_080AC3A4:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	lsls	r0, r5, #5
	adds	r0, r0, r5
	lsls	r0, r0, #2
	adds	r0, r4, r0
	adds	r6, r0, #0
	adds	r6, #0xa0
	ldrb	r0, [r6]
	mvns	r0, r0
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x1f
	cmp	r7, #0
	beq	.L080AC3DC
	movs	r2, #0
	ldrsb	r2, [r6, r2]
	ldr	r0, [pc, #0x10]
	adds	r1, r4, r0
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #2
	adds	r1, r1, r0
.L080AC3D2:
	ldrb	r0, [r1, #8]
	b	.L080AC41C
	.word	0x0B780000
	.byte	0x00
	.byte	0x00
.L080AC3DC:
	ldr	r0, [pc, #0x30]
	adds	r2, r4, r0
	ldrb	r3, [r2]
	cmp	r3, #0xd
	bhs	.L080AC418
	adds	r1, r3, #0
	adds	r0, r1, #1
	strb	r0, [r2]
	ldr	r0, [pc, #0x24]
	adds	r2, r4, r0
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r1, r2, r0
	movs	r0, #9
	ldrsb	r0, [r1, r0]
	cmp	r0, r5
	beq	.L080AC404
	strb	r5, [r1, #9]
	strb	r7, [r1, #0xa]
.L080AC404:
	movs	r0, #0
	ldrsb	r0, [r6, r0]
	cmp	r0, r3
	beq	.L080AC3D2
	strb	r3, [r6]
	b	.L080AC3D2
	.word	0x00000C14
	.word	0x00000B78
.L080AC418:
	movs	r0, #1
	rsbs	r0, r0, #0
.L080AC41C:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AC3A4, .-func_080AC3A4

@ ------------------------------------------------------------
@ func_080AC424  @ ROM 0x0AC424  (240 bytes, 109 ins)  [Stan: func_080AC9EC @ 080AC9EC]
@   refs: 0x080E7774, 0x080E7870
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC424
	.type func_080AC424, %function
func_080AC424:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0xe4]
	str	r0, [r6]
	ldr	r1, [pc, #0xe4]
	adds	r0, r6, #0
	stm	r0!, {r1}
	ldr	r2, [r7]
	movs	r1, #0
	str	r1, [r7]
	str	r2, [sp, #4]
	add	r1, sp, #4
	bl	func_080AC0AC
	ldr	r0, [r6, #4]
	add	r1, sp, #8
	movs	r5, #0x30
	ldrh	r3, [r1]
	ldr	r4, [pc, #0xcc]
	adds	r2, r4, #0
	ands	r2, r3
	orrs	r2, r5
	strh	r2, [r1]
	ldrb	r5, [r1, #1]
	movs	r3, #3
	adds	r2, r3, #0
	ands	r2, r5
	strb	r2, [r1, #1]
	ldrh	r5, [r1, #2]
	adds	r2, r4, #0
	ands	r2, r5
	strh	r2, [r1, #2]
	ldrb	r2, [r1, #3]
	ands	r3, r2
	strb	r3, [r1, #3]
	ldrh	r2, [r1, #4]
	ands	r4, r2
	strh	r4, [r1, #4]
	movs	r2, #0x1e
	str	r2, [sp]
	movs	r2, #0
	movs	r3, #0
	bl	func_080A5114
	movs	r0, #0xa0
	bl	func_080005D4
	adds	r1, r6, #0
	bl	func_0803A8C4
	ldr	r1, [pc, #0x90]
	adds	r5, r6, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AC4A2
	cmp	r0, #0
	beq	.L080AC4A2
	movs	r1, #3
	bl	func_0803AA0C
.L080AC4A2:
	str	r4, [r5]
	ldr	r0, [pc, #0x7c]
	adds	r4, r6, r0
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080AC4BA
	cmp	r0, #0
	beq	.L080AC4BA
	movs	r1, #3
	bl	func_080AAD1C
.L080AC4BA:
	str	r5, [r4]
	movs	r0, #4
	bl	func_080005D4
	ldr	r1, [r6, #4]
	ldr	r2, [r1, #4]
	adds	r1, r6, #0
	bl	func_080AAA00
	ldr	r1, [pc, #0x54]
	adds	r5, r6, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AC4E2
	cmp	r0, #0
	beq	.L080AC4E2
	movs	r1, #3
	bl	func_080AAD1C
.L080AC4E2:
	str	r4, [r5]
	movs	r4, #0
.L080AC4E6:
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080ACED4
	adds	r4, #1
	cmp	r4, #0x63
	bls	.L080AC4E6
	ldr	r1, [r7]
	cmp	r1, #0
	beq	.L080AC50A
	adds	r0, r1, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC50A:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7870
	.word	0x080E7774
	.word	0xFFFFFC00
	.word	0x00001024
	.word	0x00001028
	.size func_080AC424, .-func_080AC424

@ ------------------------------------------------------------
@ func_080AC528  @ ROM 0x0AC528  (288 bytes, 133 ins)  [Stan: func_080ACAF0 @ 080ACAF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC528
	.type func_080AC528, %function
func_080AC528:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldr	r0, [r6, #4]
	adds	r1, r0, #0
	adds	r1, #0x90
	ldr	r1, [r1]
	ldr	r1, [r1, #0xc]
	bl	func_080D30C8
	ldr	r1, [pc, #0x4c]
	adds	r0, r6, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080AC54C
	bl	func_080AADB8
.L080AC54C:
	ldr	r0, [pc, #0x40]
	adds	r1, r6, r0
	ldr	r4, [r1]
	rsbs	r0, r4, #0
	orrs	r0, r4
	cmp	r0, #0
	bge	.L080AC610
	adds	r5, r1, #0
	ldrb	r2, [r5, #8]
	cmp	r2, #0
	beq	.L080AC5C6
	ldrb	r0, [r5, #9]
	subs	r0, #1
	movs	r2, #0
	strb	r0, [r5, #9]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080AC594
	ldr	r1, [r5]
	cmp	r2, r1
	beq	.L080AC586
	cmp	r1, #0
	beq	.L080AC586
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC586:
	movs	r0, #0
	str	r0, [r5]
	b	.L080AC5BA
	.word	0x00001028
	.word	0x0000102C
.L080AC594:
	ldr	r4, [r5]
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080AC5B8
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080AC5BA
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	strb	r0, [r1]
	b	.L080AC5BA
.L080AC5B8:
	strb	r2, [r1]
.L080AC5BA:
	ldrb	r0, [r5, #0xa]
	adds	r0, #1
	movs	r1, #7
	ands	r0, r1
	strb	r0, [r5, #0xa]
	b	.L080AC610
.L080AC5C6:
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080AC5EC
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	adds	r2, r0, #0
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L080AC5E8
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	strb	r0, [r1]
.L080AC5E8:
	adds	r0, r2, #0
	b	.L080AC5F0
.L080AC5EC:
	strb	r2, [r1]
	movs	r0, #2
.L080AC5F0:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L080AC610
	movs	r4, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080AC60E
	cmp	r1, #0
	beq	.L080AC60E
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AC60E:
	str	r4, [r5]
.L080AC610:
	adds	r4, r6, #0
	adds	r4, #8
	movs	r1, #0xcc
	lsls	r1, r1, #1
	adds	r5, r6, r1
	mov	r0, sp
	ldr	r1, [r7]
	str	r1, [sp]
	movs	r1, #0
	strb	r1, [r0, #4]
	cmp	r4, r5
	beq	.L080AC640
.L080AC628:
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080AC63A
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x2c]
	adds	r0, r1, #0
	mov	r1, sp
	bl	func_080D30CC
.L080AC63A:
	adds	r4, #4
	cmp	r4, r5
	bne	.L080AC628
.L080AC640:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080AC528, .-func_080AC528

@ ------------------------------------------------------------
@ func_080AC648  @ ROM 0x0AC648  (1920 bytes, 837 ins)  [Stan: func_080ACC10 @ 080ACC10]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AC648
	.type func_080AC648, %function
func_080AC648:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x288]
	add	sp, r4
	ldr	r2, [pc, #0x288]
	add	r2, sp, r2
	str	r0, [r2]
	mov	sb, r1
	movs	r0, #0
	ldr	r1, [pc, #0x280]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r3, [r2]
	movs	r4, #0xce
	lsls	r4, r4, #1
	adds	r1, r3, r4
	movs	r2, #0x20
	ldr	r0, [pc, #0x270]
	add	r0, sp, r0
	ldr	r0, [r0]
.L080AC676:
	strb	r0, [r1]
	subs	r2, #1
	adds	r1, #1
	cmp	r2, #0
	bgt	.L080AC676
	ldr	r5, [pc, #0x25c]
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r0, [r5, #4]
	adds	r1, r0, #0
	adds	r1, #0x90
	ldr	r4, [r1]
	mov	r6, sb
	ldr	r1, [r6]
	ldr	r2, [r6, #4]
	ldr	r3, [r6, #0xc]
	ldr	r4, [r4, #0x10]
	bl	func_080D30D4
	ldr	r7, [pc, #0x248]
	adds	r0, r5, r7
	ldr	r2, [r0]
	ldr	r1, [r6]
	adds	r4, r2, #0
	adds	r4, #0x9c
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080AC6B8
	adds	r0, r2, #0
	bl	func_0803AA6C
	movs	r0, #0
	strb	r0, [r4]
.L080AC6B8:
	ldr	r0, [pc, #0x224]
	add	r0, sp, r0
	ldr	r0, [r0]
	movs	r1, #0xce
	lsls	r1, r1, #1
	adds	r4, r0, r1
	movs	r1, #0xdb
	lsls	r1, r1, #4
	adds	r0, r0, r1
	ldrb	r1, [r0]
	ldr	r3, [pc, #0x210]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r5, [pc, #0x218]
	adds	r2, r3, r5
	strb	r1, [r2]
	movs	r3, #0
	ldr	r5, [pc, #0x214]
	add	r5, sp, r5
	str	r0, [r5]
	movs	r6, #0xca
	lsls	r6, r6, #4
	add	r6, sp, r6
	str	r2, [r6]
	ldrb	r7, [r2]
	cmp	r3, r7
	bhs	.L080AC726
	ldr	r0, [pc, #0x1f0]
	add	r0, sp, r0
	ldr	r0, [r0]
	movs	r1, #0xde
	lsls	r1, r1, #1
	adds	r5, r0, r1
	ldr	r1, [pc, #0x1f8]
	adds	r2, r0, r1
.L080AC6FE:
	ldrb	r0, [r2]
	lsrs	r0, r0, #7
	cmp	r0, #0
	bne	.L080AC718
	movs	r0, #0
	ldrsb	r0, [r2, r0]
	lsls	r1, r0, #5
	adds	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, r5, r1
	adds	r1, #0x80
	movs	r0, #0xff
	strb	r0, [r1]
.L080AC718:
	adds	r2, #0xc
	adds	r3, #1
	ldr	r6, [pc, #0x1d8]
	adds	r0, r4, r6
	ldrb	r0, [r0]
	cmp	r3, r0
	blo	.L080AC6FE
.L080AC726:
	ldr	r7, [pc, #0x1d4]
	adds	r0, r4, r7
	movs	r2, #0
	strb	r2, [r0]
	mov	r1, sb
	ldr	r0, [r1, #8]
	ldrb	r1, [r0]
	movs	r0, #0x7c
	subs	r0, r0, r1
	movs	r3, #0xc7
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r0, [r3]
	cmp	r0, #0x80
	bls	.L080AC746
	b	.L080ACB06
.L080AC746:
	add	r0, sp, #0x14
	strb	r2, [r0]
	add	r0, sp, #0x18
	movs	r1, #3
	ldr	r5, [pc, #0x190]
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r4, [r5]
	adds	r6, r5, #0
	adds	r6, #8
	movs	r2, #0xcc
	lsls	r2, r2, #1
	adds	r2, r5, r2
	ldr	r3, [pc, #0x19c]
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r5, [pc, #0x19c]
	add	r5, sp, r5
	adds	r7, #0x84
	add	r7, sp, r7
	str	r5, [r7]
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080AC776:
	str	r3, [r0]
	movs	r5, #0x81
	lsls	r5, r5, #2
	adds	r0, r0, r5
	subs	r1, #1
	cmp	r1, r2
	bne	.L080AC776
	ldr	r1, [r4, #0x18]
	ldr	r7, [pc, #0x158]
	add	r7, sp, r7
	ldr	r0, [r7]
	bl	func_080D30C8
	adds	r4, r0, #0
	ldr	r1, [pc, #0x14c]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r0, [r1]
	ldr	r1, [r0, #0x1c]
	ldr	r2, [pc, #0x140]
	add	r2, sp, r2
	ldr	r0, [r2]
	bl	func_080D30C8
	ldr	r5, [pc, #0x160]
	add	r5, sp, r5
	mov	r3, sb
	ldr	r1, [r3]
	ldr	r2, [r3, #4]
	str	r1, [r5]
	str	r2, [r5, #4]
	add	r7, sp, #0x14
	str	r7, [r5, #8]
	strh	r4, [r5, #0xc]
	strh	r0, [r5, #0xe]
	mov	r8, r6
	movs	r0, #0xbc
	lsls	r0, r0, #1
	add	r0, r8
	ldr	r1, [pc, #0x144]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080AC7DC
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x1c]
	adds	r0, r1, #0
	adds	r1, r5, #0
	bl	func_080D30CC
.L080AC7DC:
	ldr	r2, [pc, #0x100]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r3, [pc, #0x12c]
	adds	r0, r2, r3
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080AC7F4
	ldr	r2, [r5]
	add	r1, sp, #0x14
	bl	func_080AAE48
.L080AC7F4:
	ldr	r3, [pc, #0xe8]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r4, [pc, #0x118]
	adds	r6, r3, r4
	ldr	r1, [r6]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080AC80A
	b	.L080ACA6A
.L080AC80A:
	ldr	r4, [pc, #0x10c]
	add	r4, sp, r4
	ldr	r1, [r5]
	ldr	r2, [r5, #8]
	ldr	r0, [pc, #0x104]
	add	r0, sp, r0
	str	r1, [r0]
	str	r2, [r4, #4]
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	ldr	r7, [pc, #0xc0]
	add	r7, sp, r7
	ldr	r0, [r7]
	bl	func_080D30C8
	adds	r7, r0, #0
	ldr	r1, [pc, #0xb4]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r0, [r1]
	ldr	r1, [r0, #0x1c]
	ldr	r2, [pc, #0xa8]
	add	r2, sp, r2
	ldr	r0, [r2]
	bl	func_080D30C8
	adds	r2, r0, #0
	ldr	r5, [r6]
	rsbs	r0, r5, #0
	orrs	r0, r5
	cmp	r0, #0
	blt	.L080AC84C
	b	.L080ACA6A
.L080AC84C:
	ldrb	r0, [r6, #8]
	cmp	r0, #0
	bne	.L080AC854
	b	.L080AC990
.L080AC854:
	ldrb	r0, [r6, #0xa]
	cmp	r0, #2
	bhi	.L080AC85C
	b	.L080ACA6A
.L080AC85C:
	movs	r3, #4
	ldrsh	r0, [r6, r3]
	subs	r0, r0, r7
	ldr	r4, [pc, #0xb8]
	add	r4, sp, r4
	str	r0, [r4]
	movs	r7, #6
	ldrsh	r1, [r6, r7]
	subs	r2, r1, r2
	ldr	r0, [pc, #0xb0]
	add	r0, sp, r0
	str	r2, [r0]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r1
	mov	sl, r0
	adds	r6, r5, #0
	ldr	r4, [pc, #0xa4]
	add	r4, sp, r4
	ldr	r1, [r5, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r7, r4, #0
	movs	r1, #0xc6
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r3, [r1]
	adds	r0, r5, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080AC92C
	ldrh	r0, [r5, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r4, sl
	str	r4, [sp]
	str	r7, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r5, [pc, #0x54]
	add	r5, sp, r5
	ldr	r1, [r5]
	ldr	r3, [pc, #0x54]
	add	r3, sp, r3
	ldr	r2, [r3]
	movs	r3, #0xaa
	ldr	r4, [pc, #0x54]
	bl	func_080D30D4
	b	.L080AC92E
	.word	0xF3500000
	.word	0x0C6CFFFF
	.word	0x0C580000
	.word	0x10240000
	.word	0x0DB10000
	.word	0x0C9C0000
	.word	0x0D1D0000
	.word	0x0C150000
	.word	0x0C140000
	.word	0x0CA40000
	.word	0x08280000
	.word	0x0C280000
	.word	0x0C740000
	.word	0x10280000
	.word	0x102C0000
	.word	0x0C5C0000
	.word	0x0C780000
	.word	0x0C7C0000
	.word	0x0C380000
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L080AC92C:
	movs	r0, #0
.L080AC92E:
	cmp	r0, #0
	bne	.L080AC934
	b	.L080ACA6A
.L080AC934:
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	bne	.L080AC942
	b	.L080ACA6A
.L080AC942:
	ldr	r4, [pc, #0x28]
	add	r4, sp, r4
	ldr	r1, [r4]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080AC970
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L080AC98A
	.word	0x0C5C0000
	.byte	0x00
	.byte	0x00
.L080AC970:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080AC98A
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L080AC98A:
	movs	r0, #0
	strb	r0, [r5]
	b	.L080ACA6A
.L080AC990:
	movs	r1, #4
	ldrsh	r0, [r6, r1]
	subs	r0, r0, r7
	movs	r3, #0xc8
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r0, [r3]
	movs	r4, #6
	ldrsh	r1, [r6, r4]
	subs	r2, r1, r2
	mov	sl, r2
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r7, r0, r1
	ldr	r4, [pc, #0x54]
	add	r4, sp, r4
	ldr	r1, [r5, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r6, r4, #0
	movs	r0, #0xc6
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r3, [r0]
	adds	r0, r5, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080ACA0C
	ldrh	r0, [r5, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x10
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	movs	r2, #0xc8
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r1, [r2]
	mov	r2, sl
	movs	r3, #0xaa
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L080ACA0E
	.word	0x00000C38
	.word	0x030004DC
.L080ACA0C:
	movs	r0, #0
.L080ACA0E:
	cmp	r0, #0
	beq	.L080ACA6A
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L080ACA6A
	ldr	r3, [pc, #0x28]
	add	r3, sp, r3
	ldr	r1, [r3]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080ACA4C
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L080ACA66
	.word	0x0C5C0000
	.byte	0x00
	.byte	0x00
.L080ACA4C:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080ACA66
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L080ACA66:
	movs	r0, #0
	strb	r0, [r7]
.L080ACA6A:
	ldr	r4, [pc, #0x24]
	add	r4, sp, r4
	ldr	r4, [r4]
	movs	r5, #0xcc
	lsls	r5, r5, #1
	adds	r0, r4, r5
	ldr	r5, [r0]
	cmp	r5, #0x64
	blo	.L080ACA7E
	movs	r5, #0
.L080ACA7E:
	lsls	r0, r5, #2
	mov	r7, r8
	adds	r6, r7, r0
	ldr	r0, [pc, #0xc]
	add	r0, sp, r0
	ldr	r7, [r0]
	adds	r4, r6, #0
	b	.L080ACAC2
	.word	0x0C6C0000
	.word	0x0CA40000
	.byte	0x00
	.byte	0x00
.L080ACA98:
	ldr	r3, [pc, #0x148]
	add	r3, sp, r3
	ldr	r3, [r3]
	cmp	r4, r3
	beq	.L080ACAB6
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L080ACAB6
	ldr	r0, [r3, #0x14]
	ldr	r1, [pc, #0x13c]
	add	r1, sp, r1
	ldr	r2, [r0, #0x1c]
	adds	r0, r3, #0
	bl	func_080D30CC
.L080ACAB6:
	adds	r4, #4
	cmp	r4, r7
	bne	.L080ACABE
	mov	r4, r8
.L080ACABE:
	cmp	r4, r6
	beq	.L080ACAD8
.L080ACAC2:
	add	r0, sp, #0x14
	ldrb	r0, [r0]
	movs	r1, #0xc7
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r1, [r1]
	cmp	r0, r1
	blo	.L080ACA98
	mov	r2, r8
	subs	r0, r4, r2
	asrs	r5, r0, #2
.L080ACAD8:
	ldr	r3, [pc, #0x110]
	add	r3, sp, r3
	ldr	r3, [r3]
	movs	r4, #0xcc
	lsls	r4, r4, #1
	adds	r0, r3, r4
	str	r5, [r0]
	mov	r4, sb
	ldr	r1, [r4, #8]
	add	r0, sp, #0x14
	bl	func_08094510
	ldr	r5, [pc, #0xfc]
	add	r5, sp, r5
	ldr	r0, [r5]
	add	r6, sp, #0x18
	cmp	r6, r0
	beq	.L080ACB06
	adds	r1, r6, #0
.L080ACAFE:
	ldr	r7, [pc, #0xf4]
	adds	r0, r0, r7
	cmp	r1, r0
	bne	.L080ACAFE
.L080ACB06:
	movs	r1, #0xce
	lsls	r1, r1, #1
	ldr	r0, [pc, #0xe0]
	add	r0, sp, r0
	ldr	r0, [r0]
	adds	r1, r0, r1
	ldr	r0, [pc, #0xe4]
	add	r0, sp, r0
	str	r1, [r0]
	mov	r1, sb
	ldr	r6, [r1]
	movs	r2, #0
	ldr	r3, [pc, #0xdc]
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r4, [pc, #0xd8]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldrb	r4, [r4]
	ldr	r5, [pc, #0xd4]
	add	r5, sp, r5
	str	r4, [r5]
	cmp	r2, r4
	blo	.L080ACB38
	b	.L080ACD62
.L080ACB38:
	ldr	r5, [pc, #0xbc]
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r7, [pc, #0xc8]
	adds	r0, r5, r7
	ldr	r7, [pc, #0xb8]
	add	r7, sp, r7
	ldr	r7, [r7]
	lsls	r1, r7, #1
	adds	r1, r1, r7
	lsls	r1, r1, #2
	adds	r0, r0, r1
	mov	r8, r0
	ldrb	r0, [r0, #9]
	lsrs	r0, r0, #7
	adds	r3, r7, #0
	adds	r3, #1
	ldr	r4, [pc, #0xb0]
	add	r4, sp, r4
	str	r3, [r4]
	cmp	r0, #0
	beq	.L080ACB66
	b	.L080ACD4A
.L080ACB66:
	mov	r5, r8
	movs	r1, #9
	ldrsb	r1, [r5, r1]
	ldr	r7, [pc, #0x88]
	add	r7, sp, r7
	ldr	r2, [r7]
	adds	r2, #0x20
	lsls	r0, r1, #5
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r7, r2, r0
	adds	r4, r7, #0
	adds	r4, #0x82
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080ACB8E
	ldrb	r0, [r5, #0xa]
	cmp	r0, #0
	beq	.L080ACB8E
	b	.L080ACD4A
.L080ACB8E:
	mov	r0, r8
	ldrb	r2, [r0, #8]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x78]
	adds	r2, r2, r1
	add	r0, sp, #0x14
	adds	r1, r7, #0
	movs	r3, #0x20
	bl	func_08008F14
	mov	r2, sp
	adds	r2, #0x14
	movs	r3, #0xc9
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080ACC18
	cmp	r1, #0
	beq	.L080ACBC6
	adds	r0, r1, #0
	add	r1, sp, #0x14
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080ACBC6:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	ldr	r3, [pc, #0x44]
	add	r3, sp, r3
	str	r4, [r3]
	ldr	r5, [pc, #0x28]
	add	r5, sp, r5
	ldr	r4, [r5]
	adds	r4, #1
	ldr	r5, [pc, #0x30]
	add	r5, sp, r5
	str	r4, [r5]
	b	.L080ACD2C
	.word	0x0C740000
	.word	0x0C280000
	.word	0x0C6C0000
	.word	0x0C980000
	.word	0xFDFC0000
	.word	0x0C84FFFF
	.word	0x0C880000
	.word	0x0C9C0000
	.word	0x0C8C0000
	.word	0x0B780000
	.word	0x0C940000
	.word	0x02000000
	.word	0x0CAC0500
	.byte	0x00
	.byte	0x00
.L080ACC18:
	ldr	r0, [pc, #0x3c]
	add	r0, sp, r0
	str	r1, [r0]
	movs	r0, #1
	ldr	r2, [pc, #0x38]
	add	r2, sp, r2
	str	r0, [r2]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	ldr	r0, [pc, #0x30]
	add	r0, sp, r0
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L080ACC3A
	adds	r0, r2, #0
.L080ACC3A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080ACC64
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080ACC68
	mov	r0, sl
	bl	func_080D3378
	b	.L080ACC68
	.word	0x00000CA8
	.word	0x00000C68
	.word	0x00000C64
.L080ACC64:
	movs	r0, #0
	mov	sl, r0
.L080ACC68:
	adds	r4, r0, #0
	mov	sb, r4
	ldr	r2, [r6]
	mov	r3, sb
	adds	r7, #0x82
	ldr	r4, [pc, #0x14]
	add	r4, sp, r4
	str	r7, [r4]
	ldr	r7, [pc, #0x10]
	add	r7, sp, r7
	ldr	r5, [r7]
	adds	r5, #1
	ldr	r7, [pc, #0xc]
	add	r7, sp, r7
	str	r5, [r7]
	b	.L080ACCA8
	.word	0x00000CAC
	.word	0x00000C88
	.word	0x00000C94
.L080ACC94:
	cmp	r3, #0
	beq	.L080ACCA4
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080ACCA4:
	adds	r2, #0x10
	adds	r3, #0x10
.L080ACCA8:
	ldr	r0, [pc, #0x2c]
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r2, r0
	bne	.L080ACC94
	adds	r4, r3, #0
	ldr	r0, [pc, #0x24]
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080ACCE0
	cmp	r4, #0
	beq	.L080ACCD4
	adds	r0, r4, #0
	movs	r2, #0xc9
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r1, [r2]
	ldm	r1!, {r3, r5, r7}
	stm	r0!, {r3, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080ACCD4:
	adds	r4, #0x10
	b	.L080ACD08
	.word	0x00000CA8
	.word	0x00000C68
.L080ACCE0:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080ACD06
.L080ACCE8:
	cmp	r2, #0
	beq	.L080ACCFE
	adds	r0, r2, #0
	movs	r4, #0xc9
	lsls	r4, r4, #4
	add	r4, sp, r4
	ldr	r1, [r4]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080ACCFE:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080ACCE8
.L080ACD06:
	adds	r4, r2, #0
.L080ACD08:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080ACD18
.L080ACD12:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080ACD12
.L080ACD18:
	cmp	r0, #0
	beq	.L080ACD20
	bl	func_080CFAE4
.L080ACD20:
	mov	r0, sl
	add	r0, sb
	mov	r5, sb
	str	r5, [r6]
	str	r4, [r6, #4]
	str	r0, [r6, #0xc]
.L080ACD2C:
	movs	r0, #0
	ldr	r7, [pc, #0x98]
	add	r7, sp, r7
	ldr	r7, [r7]
	strb	r0, [r7]
	mov	r1, r8
	ldrb	r0, [r1, #0xa]
	cmp	r0, #0
	bne	.L080ACD4A
	ldrb	r0, [r1, #9]
	lsrs	r0, r0, #7
	cmp	r0, #0
	bne	.L080ACD4A
	movs	r0, #1
	strb	r0, [r1, #0xa]
.L080ACD4A:
	ldr	r2, [pc, #0x80]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r3, [pc, #0x7c]
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r4, [pc, #0x7c]
	add	r4, sp, r4
	ldr	r3, [r4]
	cmp	r2, r3
	bhs	.L080ACD62
	b	.L080ACB38
.L080ACD62:
	ldr	r5, [pc, #0x74]
	add	r5, sp, r5
	ldr	r5, [r5]
	movs	r6, #0xce
	lsls	r6, r6, #1
	adds	r1, r5, r6
	ldr	r6, [pc, #0x6c]
	add	r6, sp, r6
	ldr	r6, [r6]
	ldrb	r4, [r6]
	movs	r7, #0xca
	lsls	r7, r7, #4
	add	r7, sp, r7
	ldr	r7, [r7]
	ldrb	r7, [r7]
	cmp	r4, r7
	bhs	.L080ACDB4
	movs	r5, #0xff
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	adds	r1, r0, r1
	ldr	r3, [pc, #0x44]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r6, [pc, #0x48]
	adds	r2, r3, r6
.L080ACD9C:
	ldrb	r3, [r1]
	lsrs	r0, r3, #7
	cmp	r0, #0
	bne	.L080ACDAA
	adds	r0, r3, #0
	orrs	r0, r5
	strb	r0, [r1]
.L080ACDAA:
	adds	r1, #0xc
	adds	r4, #1
	ldrb	r6, [r2]
	cmp	r4, r6
	blo	.L080ACD9C
.L080ACDB4:
	movs	r3, #0xcb
	lsls	r3, r3, #4
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000CAC
	.word	0x00000C94
	.word	0x00000C88
	.word	0x00000C8C
	.word	0x00000C6C
	.word	0x00000C9C
	.word	0x00000B81
	.word	0x00000DB1
	.size func_080AC648, .-func_080AC648

@ ------------------------------------------------------------
@ func_080ACDE8  @ ROM 0x0ACDE8  (228 bytes, 103 ins)  [Stan: func_080AD3B0 @ 080AD3B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080ACDE8
	.type func_080ACDE8, %function
func_080ACDE8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r4, r6, #0
	adds	r4, #8
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r5, r6, r0
	cmp	r4, r5
	beq	.L080ACE14
.L080ACDFE:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L080ACE0E
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x14]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080ACE0E:
	adds	r4, #4
	cmp	r4, r5
	bne	.L080ACDFE
.L080ACE14:
	ldr	r1, [pc, #0xb4]
	adds	r4, r6, r1
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080ACE2A
	cmp	r0, #0
	beq	.L080ACE2A
	movs	r1, #3
	bl	func_0803AA0C
.L080ACE2A:
	str	r5, [r4]
	ldr	r0, [pc, #0xa0]
	adds	r4, r6, r0
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L080ACE42
	cmp	r0, #0
	beq	.L080ACE42
	movs	r1, #3
	bl	func_080AAD1C
.L080ACE42:
	str	r5, [r4]
	ldr	r0, [r6, #4]
	movs	r1, #0x1e
	str	r1, [sp]
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_080A5114
	movs	r0, #0xa0
	bl	func_080005D4
	adds	r1, r6, #0
	bl	func_0803A8C4
	ldr	r1, [pc, #0x68]
	adds	r5, r6, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080ACE76
	cmp	r0, #0
	beq	.L080ACE76
	movs	r1, #3
	bl	func_0803AA0C
.L080ACE76:
	str	r4, [r5]
	movs	r0, #4
	bl	func_080005D4
	ldr	r1, [r6, #4]
	ldr	r2, [r1, #4]
	adds	r1, r6, #0
	bl	func_080AAA00
	ldr	r1, [pc, #0x44]
	adds	r5, r6, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080ACE9E
	cmp	r0, #0
	beq	.L080ACE9E
	movs	r1, #3
	bl	func_080AAD1C
.L080ACE9E:
	str	r4, [r5]
	adds	r4, r6, #0
	adds	r4, #8
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r5, r6, r0
	cmp	r4, r5
	beq	.L080ACEC4
.L080ACEAE:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L080ACEBE
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x10]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080ACEBE:
	adds	r4, #4
	cmp	r4, r5
	bne	.L080ACEAE
.L080ACEC4:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001024
	.word	0x00001028
	.size func_080ACDE8, .-func_080ACDE8

@ ------------------------------------------------------------
@ func_080ACED4  @ ROM 0x0ACED4  (310 bytes, 52 ins)  [Stan: func_080AD49C @ 080AD49C]
@   refs: 0x080ACF1C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080ACED4
	.type func_080ACED4, %function
func_080ACED4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	mov	sb, r1
	adds	r1, r7, #0
	adds	r1, #8
	mov	r2, sb
	lsls	r0, r2, #2
	adds	r4, r1, r0
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080ACF02
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #0
	str	r0, [r4]
.L080ACF02:
	movs	r5, #0
	mov	r0, sb
	subs	r0, #0x5e
	cmp	r0, #5
	bhi	.L080ACFE2
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080ACF1C
	.word	0x080ACF34
	.word	0x080ACF3C
	.word	0x080ACF3C
	.word	0x080ACF3C
	.word	0x080ACFA4
	.word	0x080ACFA4
	.word	0xF77F1C38
	.word	0xE051F835
	.word	0xF7532030
	.word	0x1C05FB49
	.word	0x248DA903
	.word	0x200000A4
	.word	0x880A4680
	.word	0x1C184B12
	.word	0x43204010
	.word	0x26008008
	.word	0x2203784C
	.word	0x40201C10
	.word	0x884C7048
	.word	0x40201C18
	.word	0x78C88048
	.word	0x70CA4002
	.word	0x40038888
	.word	0xAC01808B
	.word	0x22061C20
	.word	0xF8E4F026
	.word	0x464271A6
	.word	0x1C289200
	.word	0xAA011C39
	.word	0xF7842302
	.word	0x4802FF6D
	.word	0xE0226168
	.word	0xFFFFFC00
	.word	0x080E7834
	.word	0xF7532018
	.word	0xAA01FB15
	.word	0x00AD258D
	.word	0x4C168813
	.word	0x40191C21
	.word	0x80114329
	.word	0x23037855
	.word	0x40291C19
	.word	0x88557051
	.word	0x40291C21
	.word	0x78D18051
	.word	0x70D3400B
	.word	0x400C8891
	.word	0x1C398094
	.word	0xFD3CF78A
	.byte	0x05
	.byte	0x1C
.L080ACFE2:
	cmp	r5, #0
	beq	.L080ACFFC
	adds	r0, r7, #0
	adds	r0, #8
	mov	r2, sb
	lsls	r1, r2, #2
	adds	r0, r0, r1
	str	r5, [r0]
	ldr	r0, [r5, #0x14]
	ldr	r1, [r0, #0x10]
	adds	r0, r5, #0
	bl	func_080D30C8
.L080ACFFC:
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC00
	.size func_080ACED4, .-func_080ACED4

@ ------------------------------------------------------------
@ func_080AD010  @ ROM 0x0AD010  (190 bytes, 27 ins)  [Stan: func_080AD5D8 @ 080AD5D8]
@   refs: 0x080AD028
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD010
	.type func_080AD010, %function
func_080AD010:
	push	{lr}
	adds	r3, r0, #0
	cmp	r1, #0x1a
	bhi	.L080AD0B4
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080AD028
	.word	0x080AD094
	.word	0x080AD098
	.word	0x080AD098
	.word	0x080AD09C
	.word	0x080AD098
	.word	0x080AD09C
	.word	0x080AD0A8
	.word	0x080AD0A8
	.word	0x080AD0A8
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0A0
	.word	0x080AD0A4
	.word	0x080AD0A4
	.word	0x080AD0A4
	.word	0x080AD0A4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0B4
	.word	0x080AD0A8
	.word	0xE0182000
	.word	0xE0162001
	.word	0xE0142002
	.word	0xE0122003
	.word	0xE0102004
	.word	0xE00E2005
.L080AD0AC:
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r2, #0
	b	.L080AD0CA
.L080AD0B4:
	movs	r2, #6
	ldr	r0, [pc, #0x18]
	adds	r1, r3, r0
.L080AD0BA:
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L080AD0AC
	adds	r1, #0x84
	adds	r2, #1
	cmp	r2, #0x16
	blo	.L080AD0BA
	movs	r0, #0x15
.L080AD0CA:
	pop	{r1}
	bx	r1
	.word	0x00000555
	.size func_080AD010, .-func_080AD010

@ ------------------------------------------------------------
@ func_080AD0D4  @ ROM 0x0AD0D4  (136 bytes, 63 ins)  [Stan: func_080AD69C @ 080AD69C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD0D4
	.type func_080AD0D4, %function
func_080AD0D4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	mov	sb, r1
	adds	r4, r2, #0
	ldr	r0, [pc, #0xc]
	cmp	r4, r0
	bls	.L080AD0F8
	movs	r0, #0
	str	r0, [r5]
	str	r0, [r5, #4]
	strh	r0, [r5, #8]
	b	.L080AD14A
	.word	0x00000233
.L080AD0F8:
	mov	r1, sb
	ldr	r0, [r1, #4]
	ldr	r7, [r0]
	cmp	r7, r4
	bne	.L080AD106
	ldr	r0, [r0, #4]
	b	.L080AD116
.L080AD106:
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	movs	r1, #1
	movs	r2, #0
	movs	r3, #0
	bl	func_0803A638
.L080AD116:
	bl	func_080A40D0
	ldrh	r6, [r0, #0x20]
	ldrh	r1, [r0, #0x22]
	mov	r8, r1
	cmp	r7, r4
	bne	.L080AD13E
	mov	r0, sb
	ldr	r4, [r0, #4]
	ldr	r0, [r4, #4]
	bl	func_080A40D0
	movs	r1, #0
	ldr	r0, [r4, #0x2c]
	str	r0, [r5]
	str	r1, [r5, #4]
	strh	r6, [r5, #8]
	mov	r1, r8
	strh	r1, [r5, #0xa]
	b	.L080AD14C
.L080AD13E:
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r0, #0x18]
	str	r0, [r5]
	str	r1, [r5, #4]
	strh	r6, [r5, #8]
	mov	r0, r8
.L080AD14A:
	strh	r0, [r5, #0xa]
.L080AD14C:
	adds	r0, r5, #0
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AD0D4, .-func_080AD0D4

@ ------------------------------------------------------------
@ func_080AD15C  @ ROM 0x0AD15C  (76 bytes, 33 ins)  [Stan: func_080AD724 @ 080AD724]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD15C
	.type func_080AD15C, %function
func_080AD15C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0xf2
	lsls	r0, r0, #1
	bl	func_080005D4
	bl	func_080CF3AC
	str	r0, [sp, #4]
	ldr	r0, [pc, #0x34]
	bl	func_080005D4
	add	r1, sp, #4
	bl	func_080AC424
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080AD19E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AD19E:
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x00001038
	.word	0x47706840
	.word	0x47706840
	.size func_080AD15C, .-func_080AD15C

@ ------------------------------------------------------------
@ func_080AD1B4  @ ROM 0x0AD1B4  (322 bytes, 147 ins)  [Stan: func_080AD77C @ 080AD77C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD1B4
	.type func_080AD1B4, %function
func_080AD1B4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x1c
	adds	r6, r0, #0
	adds	r4, r1, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	mov	sb, r2
	ldr	r1, [r6]
	ldrh	r2, [r4]
	lsls	r2, r2, #0x16
	lsrs	r2, r2, #0x16
	add	r0, sp, #0xc
	ldr	r3, [r1, #0x34]
	adds	r1, r6, #0
	bl	func_080D30D0
	ldrb	r0, [r4, #1]
	lsrs	r0, r0, #2
	ldrh	r1, [r4, #2]
	ldr	r5, [pc, #0xc4]
	ands	r1, r5
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	ldrb	r0, [r4, #3]
	lsrs	r0, r0, #2
	ldrh	r2, [r4, #4]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r0
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	add	r0, sp, #0xc
	bl	func_080AC008
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	mov	r8, r0
	ldrb	r0, [r4, #1]
	lsrs	r0, r0, #2
	ldrh	r1, [r4, #2]
	ands	r1, r5
	lsls	r1, r1, #6
	orrs	r1, r0
	ldrb	r2, [r4, #3]
	lsrs	r2, r2, #2
	ldrh	r0, [r4, #4]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r2
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	add	r2, sp, #0x18
	strh	r1, [r2]
	strh	r0, [r2, #2]
	ldr	r0, [r6]
	ldr	r1, [r0, #0x64]
	adds	r0, r6, #0
	bl	func_080D30C8
	ldr	r1, [pc, #0x70]
	adds	r4, r6, r1
	adds	r7, r0, #0
	ldr	r0, [sp, #0x18]
	str	r0, [r4, #4]
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L080AD25A
	cmp	r1, #0
	beq	.L080AD25A
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AD25A:
	str	r5, [r4]
	mov	r0, r8
	strb	r0, [r4, #8]
	mov	r5, r8
	cmp	r5, #0
	beq	.L080AD2B0
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	add	r2, sp, #8
	movs	r1, #0
	strb	r1, [r2]
	adds	r1, r7, #0
	mov	r2, sb
	adds	r3, r6, #0
	bl	func_080A4438
	adds	r5, r0, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L080AD29C
	cmp	r1, #0
	beq	.L080AD29C
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AD29C:
	str	r5, [r4]
	movs	r1, #0
	movs	r0, #0x10
	strb	r0, [r4, #9]
	strb	r1, [r4, #0xa]
	b	.L080AD2E8
	.word	0x000003FF
	.word	0x0000102C
.L080AD2B0:
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	add	r1, sp, #8
	strb	r5, [r1]
	adds	r1, r7, #0
	ldr	r2, [pc, #0x30]
	adds	r3, r6, #0
	bl	func_080A4438
	adds	r5, r0, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L080AD2E4
	cmp	r1, #0
	beq	.L080AD2E4
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AD2E4:
	str	r5, [r4]
	movs	r0, #0
.L080AD2E8:
	add	sp, #0x1c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000001A9
	.size func_080AD1B4, .-func_080AD1B4

@ ------------------------------------------------------------
@ func_080AD2FC  @ ROM 0x0AD2FC  (112 bytes, 27 ins)  [Stan: func_080AD8C4 @ 080AD8C4]
@   refs: 0x080AD31C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD2FC
	.type func_080AD2FC, %function
func_080AD2FC:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r7, r2, #0
	adds	r4, r3, #0
	movs	r2, #0
	movs	r3, #0
	cmp	r4, #8
	bhi	.L080AD350
	lsls	r0, r4, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080AD31C
	.word	0x080AD340
	.word	0x080AD340
	.word	0x080AD340
	.word	0x080AD340
	.word	0x080AD346
	.word	0x080AD350
	.word	0x080AD34C
	.word	0x080AD34C
	.word	0x080AD34C
	.word	0x23102208
	.word	0x2208E004
	.word	0xE001230B
	.word	0x23202210
.L080AD350:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	lsls	r1, r6, #4
	adds	r1, r1, r2
	lsls	r2, r7, #4
	adds	r3, #0x38
	adds	r2, r2, r3
	adds	r3, r4, #0
	bl	func_080AB0C4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001028
	.size func_080AD2FC, .-func_080AD2FC

@ ------------------------------------------------------------
@ func_080AD370  @ ROM 0x0AD370  (12 bytes, 5 ins)  [Stan: func_080AD938 @ 080AD938]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD370
	.type func_080AD370, %function
func_080AD370:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080CF844
	pop	{r0}
	bx	r0
	.size func_080AD370, .-func_080AD370

@ ------------------------------------------------------------
@ func_080AD37C  @ ROM 0x0AD37C  (12 bytes, 5 ins)  [Stan: func_080AD944 @ 080AD944]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD37C
	.type func_080AD37C, %function
func_080AD37C:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5DF0
	pop	{r0}
	bx	r0
	.size func_080AD37C, .-func_080AD37C

@ ------------------------------------------------------------
@ func_080AD388  @ ROM 0x0AD388  (14 bytes, 6 ins)  [Stan: func_080AD950 @ 080AD950]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD388
	.type func_080AD388, %function
func_080AD388:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5D94
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_080AD388, .-func_080AD388

@ ------------------------------------------------------------
@ func_080AD398  @ ROM 0x0AD398  (14 bytes, 6 ins)  [Stan: func_080AD960 @ 080AD960]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD398
	.type func_080AD398, %function
func_080AD398:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5D38
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_080AD398, .-func_080AD398

@ ------------------------------------------------------------
@ func_080AD3A8  @ ROM 0x0AD3A8  (12 bytes, 5 ins)  [Stan: func_080AD970 @ 080AD970]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3A8
	.type func_080AD3A8, %function
func_080AD3A8:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5A5C
	pop	{r0}
	bx	r0
	.size func_080AD3A8, .-func_080AD3A8

@ ------------------------------------------------------------
@ func_080AD3B4  @ ROM 0x0AD3B4  (12 bytes, 5 ins)  [Stan: func_080AD97C @ 080AD97C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3B4
	.type func_080AD3B4, %function
func_080AD3B4:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5AB4
	pop	{r0}
	bx	r0
	.size func_080AD3B4, .-func_080AD3B4

@ ------------------------------------------------------------
@ func_080AD3C0  @ ROM 0x0AD3C0  (12 bytes, 5 ins)  [Stan: func_080AD988 @ 080AD988]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3C0
	.type func_080AD3C0, %function
func_080AD3C0:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5CF4
	pop	{r0}
	bx	r0
	.size func_080AD3C0, .-func_080AD3C0

@ ------------------------------------------------------------
@ func_080AD3CC  @ ROM 0x0AD3CC  (12 bytes, 5 ins)  [Stan: func_080AD994 @ 080AD994]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3CC
	.type func_080AD3CC, %function
func_080AD3CC:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5CB0
	pop	{r0}
	bx	r0
	.size func_080AD3CC, .-func_080AD3CC

@ ------------------------------------------------------------
@ func_080AD3D8  @ ROM 0x0AD3D8  (12 bytes, 5 ins)  [Stan: func_080AD9A0 @ 080AD9A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3D8
	.type func_080AD3D8, %function
func_080AD3D8:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5C6C
	pop	{r0}
	bx	r0
	.size func_080AD3D8, .-func_080AD3D8

@ ------------------------------------------------------------
@ func_080AD3E4  @ ROM 0x0AD3E4  (12 bytes, 5 ins)  [Stan: func_080AD9AC @ 080AD9AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3E4
	.type func_080AD3E4, %function
func_080AD3E4:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5C28
	pop	{r0}
	bx	r0
	.size func_080AD3E4, .-func_080AD3E4

@ ------------------------------------------------------------
@ func_080AD3F0  @ ROM 0x0AD3F0  (12 bytes, 5 ins)  [Stan: func_080AD9B8 @ 080AD9B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3F0
	.type func_080AD3F0, %function
func_080AD3F0:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5BCC
	pop	{r0}
	bx	r0
	.size func_080AD3F0, .-func_080AD3F0

@ ------------------------------------------------------------
@ func_080AD3FC  @ ROM 0x0AD3FC  (12 bytes, 5 ins)  [Stan: func_080AD9C4 @ 080AD9C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD3FC
	.type func_080AD3FC, %function
func_080AD3FC:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5B70
	pop	{r0}
	bx	r0
	.size func_080AD3FC, .-func_080AD3FC

@ ------------------------------------------------------------
@ func_080AD408  @ ROM 0x0AD408  (12 bytes, 5 ins)  [Stan: func_080AD9D0 @ 080AD9D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD408
	.type func_080AD408, %function
func_080AD408:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5A54
	pop	{r0}
	bx	r0
	.word	0x18404901
	.word	0x00004770
	.word	0x00000FF4
	.word	0x18404901
	.word	0x00004770
	.word	0x00000FC4
	.word	0x18404901
	.word	0x00004770
	.word	0x00000F94
	.word	0x18404901
	.word	0x00004770
	.word	0x00000F64
	.word	0x18404901
	.word	0x00004770
	.word	0x00000F34
	.word	0x18404901
	.word	0x00004770
	.word	0x00000F04
	.word	0x18404901
	.word	0x00004770
	.word	0x00000ED4
	.word	0x18404901
	.word	0x00004770
	.word	0x00000EA4
	.word	0x18404901
	.word	0x00004770
	.word	0x00000E74
	.word	0x18404901
	.word	0x00004770
	.word	0x00000E44
	.word	0x18404901
	.word	0x00004770
	.word	0x00000E14
	.word	0x18404901
	.word	0x00004770
	.word	0x00000DE4
	.word	0x18404901
	.word	0x00004770
	.word	0x00000DB4
	.word	0x18404901
	.word	0x47706800
	.word	0x00001024
	.size func_080AD408, .-func_080AD408

@ ------------------------------------------------------------
@ func_080AD4BC  @ ROM 0x0AD4BC  (34 bytes, 15 ins)  [Stan: func_080ADA84 @ 080ADA84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD4BC
	.type func_080AD4BC, %function
func_080AD4BC:
	push	{lr}
	sub	sp, #4
	adds	r0, r1, #0
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #1
	movs	r2, #0
	movs	r3, #0
	bl	func_0803A638
	bl	func_080A40D0
	ldrh	r0, [r0, #0x22]
	lsls	r0, r0, #3
	add	sp, #4
	pop	{r1}
	bx	r1
	.size func_080AD4BC, .-func_080AD4BC

@ ------------------------------------------------------------
@ func_080AD4E0  @ ROM 0x0AD4E0  (34 bytes, 15 ins)  [Stan: func_080ADAA8 @ 080ADAA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD4E0
	.type func_080AD4E0, %function
func_080AD4E0:
	push	{lr}
	sub	sp, #4
	adds	r0, r1, #0
	movs	r1, #0
	str	r1, [sp]
	movs	r1, #1
	movs	r2, #0
	movs	r3, #0
	bl	func_0803A638
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	lsls	r0, r0, #3
	add	sp, #4
	pop	{r1}
	bx	r1
	.size func_080AD4E0, .-func_080AD4E0

@ ------------------------------------------------------------
@ func_080AD504  @ ROM 0x0AD504  (48 bytes, 23 ins)  [Stan: func_080ADACC @ 080ADACC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD504
	.type func_080AD504, %function
func_080AD504:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	lsls	r5, r3, #0x18
	lsrs	r5, r5, #0x18
	movs	r0, #0xde
	lsls	r0, r0, #1
	adds	r4, r4, r0
	lsls	r0, r2, #5
	adds	r0, r0, r2
	lsls	r0, r0, #2
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r4, #0
	adds	r1, #0x82
	movs	r0, #1
	strb	r0, [r1]
	adds	r4, #0x83
	strb	r5, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080AD504, .-func_080AD504

@ ------------------------------------------------------------
@ func_080AD534  @ ROM 0x0AD534  (40 bytes, 19 ins)  [Stan: func_080ADAFC @ 080ADAFC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD534
	.type func_080AD534, %function
func_080AD534:
	push	{r4, lr}
	movs	r2, #0xce
	lsls	r2, r2, #1
	adds	r3, r0, r2
	adds	r4, r3, r1
	ldrb	r0, [r4]
	adds	r2, r0, #0
	subs	r2, #0x10
	cmp	r2, #0
	bge	.L080AD554
	adds	r0, r3, #0
	bl	func_080AC3A4
	adds	r2, r0, #0
	adds	r0, #0x10
	strb	r0, [r4]
.L080AD554:
	adds	r0, r2, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x1852014A
	.word	0x18800092
	.word	0x18404902
	.word	0x70012100
	.word	0x00004770
	.word	0x0000023D
	.word	0x00893008
	.word	0x68001840
	.word	0x00004770
	.word	0x00893008
	.word	0x68001840
	.word	0x00004770
	.size func_080AD534, .-func_080AD534

@ ------------------------------------------------------------
@ func_080AD58C  @ ROM 0x0AD58C  (36 bytes, 17 ins)  [Stan: func_080ADB54 @ 080ADB54]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD58C
	.type func_080AD58C, %function
func_080AD58C:
	push	{r4, lr}
	adds	r0, #8
	lsls	r1, r1, #2
	adds	r4, r0, r1
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080AD5AA
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #0
	str	r0, [r4]
.L080AD5AA:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080AD58C, .-func_080AD58C

@ ------------------------------------------------------------
@ func_080AD5B0  @ ROM 0x0AD5B0  (12 bytes, 5 ins)  [Stan: func_080ADB78 @ 080ADB78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD5B0
	.type func_080AD5B0, %function
func_080AD5B0:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A54D4
	pop	{r1}
	bx	r1
	.word	0x210E6840
	.word	0x47705E40
	.word	0x210A6840
	.word	0x47705E40
	.word	0x68006840
	.word	0x00004770
	.size func_080AD5B0, .-func_080AD5B0

@ ------------------------------------------------------------
@ func_080AD5D4  @ ROM 0x0AD5D4  (12 bytes, 5 ins)  [Stan: func_080ADB9C @ 080ADB9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD5D4
	.type func_080AD5D4, %function
func_080AD5D4:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A53F4
	pop	{r0}
	bx	r0
	.size func_080AD5D4, .-func_080AD5D4

@ ------------------------------------------------------------
@ func_080AD5E0  @ ROM 0x0AD5E0  (12 bytes, 5 ins)  [Stan: func_080ADBA8 @ 080ADBA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD5E0
	.type func_080AD5E0, %function
func_080AD5E0:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5398
	pop	{r0}
	bx	r0
	.size func_080AD5E0, .-func_080AD5E0

@ ------------------------------------------------------------
@ func_080AD5EC  @ ROM 0x0AD5EC  (72 bytes, 35 ins)  [Stan: func_080ADBB4 @ 080ADBB4]
@   refs: 0x0810703E
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD5EC
	.type func_080AD5EC, %function
func_080AD5EC:
	push	{r4, lr}
	sub	sp, #8
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	lsrs	r1, r1, #0x1e
	lsls	r2, r2, #0x19
	lsrs	r2, r2, #0x1b
	lsls	r0, r1, #4
	subs	r0, r0, r1
	lsls	r0, r0, #1
	adds	r0, r0, r2
	str	r0, [sp, #4]
	ldr	r0, [pc, #0x2c]
	adds	r4, r0, #0
	adds	r4, #0x19
	movs	r1, #0
	str	r1, [sp]
	adds	r1, r4, #0
	add	r2, sp, #4
	movs	r3, #0
	bl	func_080E0620
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, r4
	beq	.L080AD62A
	ldr	r0, [sp, #4]
	ldrb	r1, [r1]
	cmp	r0, r1
	blo	.L080AD62A
	movs	r2, #1
.L080AD62A:
	adds	r0, r2, #0
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x0810703E
	.size func_080AD5EC, .-func_080AD5EC

@ ------------------------------------------------------------
@ func_080AD638  @ ROM 0x0AD638  (48 bytes, 23 ins)  [Stan: func_080ADC00 @ 080ADC00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD638
	.type func_080AD638, %function
func_080AD638:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x20
	bl	func_080005D4
	adds	r2, r0, #0
	movs	r0, #0
	str	r0, [r2]
	strh	r0, [r2, #4]
	adds	r1, r2, #0
	adds	r1, #8
	str	r0, [r2, #8]
	strh	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r2, #0x10]
	strh	r0, [r1, #4]
	adds	r1, #8
	str	r0, [r2, #0x18]
	strh	r0, [r1, #4]
	str	r2, [r4]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x4646B570
	.word	0xB08EB440
	.word	0x1C0D4680
	.word	0xF7522020
	.word	0x1C06FFAD
	.word	0x4668490D
	.word	0xFEC6F7B0
	.word	0xA80C9C00
	.word	0x466968E3
	.word	0xF0251C2A
	.word	0x980CFD1F
	.word	0x1C308802
	.word	0x46696923
	.word	0xFD18F025
	.word	0x90004805
	.word	0x60064640
	.word	0xBC08B00E
	.word	0xBC704698
	.word	0x4708BC02
	.word	0x082B3AE0
	.word	0x080E4E68
	.size func_080AD638, .-func_080AD638

@ ------------------------------------------------------------
@ func_080AD6BC  @ ROM 0x0AD6BC  (32 bytes, 14 ins)  [Stan: func_080ADC84 @ 080ADC84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD6BC
	.type func_080AD6BC, %function
func_080AD6BC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	bl	func_08000608
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080AD6D6
	adds	r0, r5, #0
	bl	func_08000608
.L080AD6D6:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080AD6BC, .-func_080AD6BC

@ ------------------------------------------------------------
@ func_080AD6DC  @ ROM 0x0AD6DC  (90 bytes, 41 ins)  [Stan: func_080ADCA4 @ 080ADCA4]
@   refs: 0x080E4E68, 0x082B3AE0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD6DC
	.type func_080AD6DC, %function
func_080AD6DC:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x58
	mov	r8, r1
	ldr	r4, [r0]
	ldr	r1, [pc, #0x4c]
	add	r0, sp, #0x20
	bl	func_0805E410
	add	r6, sp, #0x20
	ldr	r5, [sp, #0x20]
	add	r0, sp, #0x50
	ldr	r3, [r5, #0xc]
	adds	r1, r6, #0
	mov	r2, r8
	bl	func_080D30D0
	ldr	r0, [sp, #0x50]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r5, #0x10]
	adds	r1, r6, #0
	bl	func_080D30D0
	ldr	r0, [pc, #0x2c]
	str	r0, [sp, #0x20]
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	add	sp, #0x58
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x082B3AE0
	.word	0x080E4E68
	.size func_080AD6DC, .-func_080AD6DC

@ ------------------------------------------------------------
@ func_080AD740  @ ROM 0x0AD740  (24 bytes, 12 ins)  [Stan: func_080ADD08 @ 080ADD08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD740
	.type func_080AD740, %function
func_080AD740:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	ldr	r1, [r1]
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	ldm	r1!, {r3, r4}
	stm	r2!, {r3, r4}
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080AD740, .-func_080AD740

@ ------------------------------------------------------------
@ func_080AD758  @ ROM 0x0AD758  (26 bytes, 12 ins)  [Stan: func_080ADD20 @ 080ADD20]
@   refs: 0x080E4E68, 0x082B3AE0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD758
	.type func_080AD758, %function
func_080AD758:
	push	{lr}
	sub	sp, #0x30
	ldr	r1, [pc, #0x14]
	mov	r0, sp
	bl	func_0805E410
	mov	r0, sp
	ldrh	r0, [r0, #0x20]
	ldr	r1, [pc, #0xc]
	str	r1, [sp]
	add	sp, #0x30
	pop	{r1}
	bx	r1
	.word	0x082B3AE0
	.word	0x080E4E68
	.size func_080AD758, .-func_080AD758

@ ------------------------------------------------------------
@ func_080AD77C  @ ROM 0x0AD77C  (24 bytes, 12 ins)  [Stan: func_080ADD44 @ 080ADD44]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD77C
	.type func_080AD77C, %function
func_080AD77C:
	movs	r2, #0
	str	r2, [r0]
	movs	r3, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	strh	r1, [r0, #4]
	strh	r2, [r0, #6]
	str	r2, [r0, #8]
	str	r2, [r0, #0xc]
	str	r2, [r0, #0x10]
	strb	r3, [r0, #0x14]
	bx	lr
	.size func_080AD77C, .-func_080AD77C

@ ------------------------------------------------------------
@ func_080AD794  @ ROM 0x0AD794  (28 bytes, 14 ins)  [Stan: func_080ADD5C @ 080ADD5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD794
	.type func_080AD794, %function
func_080AD794:
	str	r1, [r0, #8]
	str	r2, [r0, #0xc]
	movs	r3, #0
	str	r3, [r0, #0x10]
	strb	r3, [r0, #0x14]
	rsbs	r2, r1, #0
	orrs	r2, r1
	lsrs	r2, r2, #0x1f
	str	r2, [r0]
	strh	r3, [r0, #6]
	bx	lr
	movs	r0, r0
	strh	r1, [r0, #4]
	bx	lr
	.size func_080AD794, .-func_080AD794

@ ------------------------------------------------------------
@ func_080AD7B0  @ ROM 0x0AD7B0  (454 bytes, 154 ins)  [Stan: func_080ADD78 @ 080ADD78]
@   refs: 0x080AD840
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD7B0
	.type func_080AD7B0, %function
func_080AD7B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	adds	r7, r0, #0
	mov	r8, r1
	mov	sl, r2
	movs	r0, #0
	str	r0, [sp, #0x24]
	adds	r0, r7, #0
	bl	func_080AD978
	adds	r6, r0, #0
	ldr	r0, [r7]
	cmp	r0, #2
	bne	.L080AD7F6
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0, #0x14]
	mov	r0, sl
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080AD7EA
	movs	r6, #0
	b	.L080AD81A
.L080AD7EA:
	movs	r0, #1
	str	r0, [r7]
	b	.L080AD81A
	.word	0x60382002
	.byte	0xAD
	.byte	0xE0
.L080AD7F6:
	movs	r4, #0
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0, #0xc]
	mov	r0, sl
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
	ldrh	r0, [r7, #4]
	cmp	r0, #0
	bne	.L080AD812
	movs	r0, #1
	orrs	r1, r0
.L080AD812:
	cmp	r1, #0
	beq	.L080AD818
	movs	r4, #1
.L080AD818:
	str	r4, [sp, #0x24]
.L080AD81A:
	ldr	r5, [r7, #0x10]
	cmp	r5, #0
	bne	.L080AD822
	ldr	r5, [r7, #8]
.L080AD822:
	movs	r0, #0
	mov	sb, r0
	b	.L080AD930
.L080AD828:
	ldrb	r2, [r5]
	adds	r5, #1
	cmp	r2, #0xd
	bhi	.L080AD878
	lsls	r0, r2, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080AD840
	.word	0x080AD8E6
	.word	0x080AD878
	.word	0x080AD878
	.word	0x080AD878
	.word	0x080AD878
	.word	0x080AD91C
	.word	0x080AD878
	.word	0x080AD878
	.word	0x080AD878
	.word	0x080AD878
	.word	0x080AD900
	.word	0x080AD878
	.word	0x080AD908
	.word	0x080AD8F8
.L080AD878:
	cmp	r2, #0x1f
	bls	.L080AD930
	mov	r1, sb
	orrs	r1, r2
	mov	sb, r1
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r2, [r0, #0xc]
	mov	r0, r8
	mov	r1, sb
	bl	func_080D30CC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080AD89C
	movs	r0, #0
	mov	sb, r0
	b	.L080AD914
.L080AD89C:
	ldr	r2, [r7, #0xc]
	cmp	r2, #0
	beq	.L080AD8DE
	ldr	r0, [r7, #0x10]
	cmp	r0, #0
	bne	.L080AD8DE
	ldr	r1, [r2]
	mov	r0, sp
	ldr	r3, [r1, #0xc]
	adds	r1, r2, #0
	mov	r2, sb
	bl	func_080D30D0
	mov	r0, sp
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080AD8D6
	movs	r1, #0
	mov	sb, r1
	adds	r4, r7, #0
	adds	r4, #0x14
	add	r1, sp, #4
	adds	r0, r4, #0
	bl	func_080D32E0
	str	r5, [r7, #8]
	str	r4, [r7, #0x10]
	adds	r5, r4, #0
	b	.L080AD930
.L080AD8D6:
	mov	r0, sb
	lsls	r0, r0, #8
	mov	sb, r0
	b	.L080AD930
.L080AD8DE:
	mov	r1, sb
	lsls	r1, r1, #8
	mov	sb, r1
	b	.L080AD930
	.word	0x28006938
	.word	0x2000D003
	.word	0x68BD6138
	.word	0x2500E01D
	.word	0x4641E02C
	.word	0x69016808
	.word	0x4641E006
	.word	0x69416808
	.word	0x4641E002
	.word	0x69816808
	.word	0xF0254640
	.byte	0xDA
	.byte	0xFB
.L080AD914:
	cmp	r6, #0
	beq	.L080AD930
	subs	r6, #1
	b	.L080AD930
	.word	0x68084651
	.word	0x46506901
	.word	0xFBD0F025
	.word	0x28000600
	.word	0xE75FD000
.L080AD930:
	cmp	r5, #0
	beq	.L080AD952
	ldr	r0, [sp, #0x24]
	cmp	r0, #0
	bne	.L080AD93E
	cmp	r6, #0
	beq	.L080AD952
.L080AD93E:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0, #0x1c]
	mov	r0, r8
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080AD952
	b	.L080AD828
.L080AD952:
	ldr	r0, [r7, #0x10]
	cmp	r0, #0
	beq	.L080AD95C
	str	r5, [r7, #0x10]
	b	.L080AD964
.L080AD95C:
	str	r5, [r7, #8]
	cmp	r5, #0
	bne	.L080AD964
	str	r5, [r7]
.L080AD964:
	ldr	r0, [r7]
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080AD7B0, .-func_080AD7B0

@ ------------------------------------------------------------
@ func_080AD978  @ ROM 0x0AD978  (44 bytes, 22 ins)  [Stan: func_080ADF40 @ 080ADF40]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD978
	.type func_080AD978, %function
func_080AD978:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	ldrh	r0, [r2, #6]
	adds	r5, r0, #0
	ldrh	r0, [r2, #4]
	adds	r1, r5, r0
	adds	r4, r1, #0
	movs	r0, #0xff
	ands	r0, r1
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AD992
	adds	r3, r1, #0
.L080AD992:
	strh	r3, [r2, #6]
	adds	r0, r4, #0
	asrs	r1, r0, #8
	adds	r0, r5, #0
	asrs	r0, r0, #8
	subs	r0, r1, r0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080AD978, .-func_080AD978

@ ------------------------------------------------------------
@ func_080AD9A4  @ ROM 0x0AD9A4  (1354 bytes, 576 ins)  [Stan: func_080ADF6C @ 080ADF6C]
@   refs: 0x080E4FA0, 0x080E4FB0, 0x080E4FC0, 0x080E7930, 0x08311B84, 0x084A3678, 0x084B1FCC, 0x084C0FBC ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AD9A4
	.type func_080AD9A4, %function
func_080AD9A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x40
	adds	r6, r0, #0
	str	r1, [sp, #0x14]
	bl	func_0800844C
	ldr	r0, [pc, #0x3bc]
	str	r0, [r6, #4]
	movs	r0, #2
	add	r7, sp, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
.L080AD9C4:
	subs	r0, #1
	cmp	r0, r1
	bne	.L080AD9C4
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
	movs	r2, #0x83
	lsls	r2, r2, #3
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
	ldr	r1, [pc, #0x368]
	bl	func_0805E410
	ldr	r2, [pc, #0x364]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x35c]
	bl	func_0805E410
	movs	r2, #0x84
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x34c]
	bl	func_0805E410
	ldr	r2, [pc, #0x34c]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x344]
	bl	func_0805E410
	movs	r2, #0x85
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x334]
	bl	func_0805E410
	ldr	r2, [pc, #0x330]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x328]
	bl	func_0805E410
	movs	r2, #0x86
	lsls	r2, r2, #3
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x318]
	bl	func_0805E410
	ldr	r2, [pc, #0x318]
	adds	r1, r6, r2
	str	r0, [r1]
	movs	r0, #0x30
	bl	func_080005D4
	ldr	r1, [pc, #0x310]
	bl	func_0805E410
	movs	r2, #0x87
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
	ldr	r0, [pc, #0x2f0]
	str	r0, [r5, #8]
	adds	r0, r5, #0
	adds	r0, #0xc
	bl	func_08009308
	ldr	r1, [pc, #0x2e8]
	adds	r0, r6, r1
	str	r5, [r0]
	movs	r2, #0x8c
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #0x28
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
	adds	r3, r6, r2
	movs	r0, #4
	ldr	r4, [pc, #0x1d8]
	adds	r5, r6, r4
	ldr	r1, [pc, #0x1d8]
	adds	r7, r6, r1
	ldr	r2, [pc, #0x1d8]
	adds	r2, r2, r6
	mov	ip, r2
	adds	r4, #0x28
	adds	r4, r4, r6
	mov	r8, r4
	adds	r1, #0x28
	adds	r1, r1, r6
	mov	sb, r1
	ldr	r2, [pc, #0x1c8]
	adds	r2, r2, r6
	mov	sl, r2
	movs	r4, #0x89
	lsls	r4, r4, #4
	adds	r4, r6, r4
	str	r4, [sp, #0x18]
	ldr	r1, [pc, #0x1c0]
	adds	r1, r6, r1
	str	r1, [sp, #0x1c]
	movs	r2, #0x8a
	lsls	r2, r2, #4
	adds	r2, r6, r2
	str	r2, [sp, #0x20]
	ldr	r4, [pc, #0x1b4]
	adds	r4, r6, r4
	str	r4, [sp, #0x24]
	movs	r1, #0x8b
	lsls	r1, r1, #4
	adds	r1, r6, r1
	str	r1, [sp, #0x28]
	ldr	r2, [pc, #0x1ac]
	adds	r2, r6, r2
	str	r2, [sp, #0x2c]
	movs	r4, #0x8c
	lsls	r4, r4, #4
	adds	r4, r6, r4
	str	r4, [sp, #0x30]
	ldr	r1, [pc, #0x1a0]
	adds	r1, r6, r1
	str	r1, [sp, #0x34]
	movs	r2, #0x8d
	lsls	r2, r2, #4
	adds	r2, r6, r2
	str	r2, [sp, #0x38]
	ldr	r4, [pc, #0x198]
	adds	r4, r6, r4
	str	r4, [sp, #0x3c]
	movs	r2, #0
	movs	r1, #1
	rsbs	r1, r1, #0
.L080ADC46:
	stm	r3!, {r2}
	subs	r0, #1
	cmp	r0, r1
	bne	.L080ADC46
	ldr	r0, [pc, #0x188]
	adds	r1, r6, r0
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080ADC5A:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080ADC5A
	movs	r2, #4
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	movs	r4, #0xaf
	lsls	r4, r4, #3
	adds	r0, r6, r4
.L080ADC70:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080ADC70
	movs	r0, #0xc3
	lsls	r0, r0, #3
	adds	r1, r6, r0
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080ADC96:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080ADC96
	ldr	r2, [pc, #0x13c]
	adds	r1, r6, r2
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080ADCAA:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080ADCAA
	movs	r2, #4
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	movs	r4, #0xc8
	lsls	r4, r4, #3
	adds	r0, r6, r4
.L080ADCC0:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080ADCC0
	movs	r0, #0xdc
	lsls	r0, r0, #3
	adds	r1, r6, r0
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080ADCE6:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080ADCE6
	ldr	r2, [pc, #0xf0]
	adds	r1, r6, r2
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080ADCFA:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080ADCFA
	movs	r4, #0xe1
	lsls	r4, r4, #3
	adds	r1, r6, r4
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080ADD10:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L080ADD10
	movs	r2, #4
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
	ldr	r4, [pc, #0xc0]
	adds	r0, r6, r4
.L080ADD24:
	str	r1, [r0]
	strh	r1, [r0, #4]
	str	r1, [r0, #8]
	strh	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	strh	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	strh	r1, [r0, #0x1c]
	adds	r0, #0x20
	subs	r2, #1
	cmp	r2, r3
	bne	.L080ADD24
	movs	r4, #0
	ldr	r1, [pc, #0xa8]
	adds	r0, r6, r1
	str	r4, [r0]
	movs	r2, #0xf8
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #8
	adds	r0, r6, r1
	str	r4, [r0]
	strh	r4, [r0, #4]
	str	r4, [r5]
	strh	r4, [r5, #4]
	str	r4, [r7]
	strh	r4, [r7, #4]
	mov	r2, ip
	str	r4, [r2]
	strh	r4, [r2, #4]
	adds	r1, #0x20
	adds	r0, r6, r1
	str	r4, [r0]
	movs	r2, #0xfd
	lsls	r2, r2, #3
	adds	r0, r6, r2
	str	r4, [r0]
	adds	r1, #8
	adds	r0, r6, r1
	b	.L080ADDEC
	.word	0x79300000
	.word	0x4718080E
	.word	0x041C084C
	.word	0x3FAC0000
	.word	0x6708084C
	.word	0x0424084C
	.word	0x1B840000
	.word	0x0FBC0831
	.word	0x042C084C
	.word	0x36780000
	.word	0x1FCC084A
	.word	0x0434084B
	.word	0x38400000
	.word	0x4FC0084C
	.word	0x043C080E
	.word	0x07CC0000
	.word	0x07D40000
	.word	0x07DC0000
	.word	0x08040000
	.word	0x08980000
	.word	0x08A80000
	.word	0x08B80000
	.word	0x08C80000
	.word	0x08D80000
	.word	0x05640000
	.word	0x062C0000
	.word	0x06F40000
	.word	0x071C0000
	.word	0x07BC0000
	.byte	0x00
	.byte	0x00
.L080ADDEC:
	str	r4, [r0]
	strh	r4, [r0, #4]
	mov	r2, r8
	str	r4, [r2]
	strh	r4, [r2, #4]
	mov	r0, sb
	str	r4, [r0]
	strh	r4, [r0, #4]
	mov	r1, sl
	str	r4, [r1]
	strh	r4, [r1, #4]
	ldr	r2, [pc, #0xec]
	adds	r0, r6, r2
	movs	r1, #0
	bl	func_08008B5C
	movs	r1, #0x81
	lsls	r1, r1, #4
	adds	r0, r6, r1
	movs	r1, #1
	bl	func_08008B5C
	ldr	r2, [pc, #0xd8]
	adds	r0, r6, r2
	movs	r1, #2
	bl	func_08008B5C
	ldr	r1, [pc, #0xd4]
	adds	r0, r6, r1
	movs	r1, #3
	bl	func_08008B5C
	ldr	r2, [pc, #0xcc]
	adds	r0, r6, r2
	movs	r1, #4
	bl	func_08008B5C
	movs	r1, #0x82
	lsls	r1, r1, #4
	adds	r0, r6, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0xbc]
	str	r1, [r0, #8]
	ldr	r2, [pc, #0xbc]
	adds	r0, r6, r2
	str	r4, [r0]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0xb8]
	str	r1, [r0, #8]
	ldr	r0, [pc, #0xb8]
	adds	r5, r6, r0
	adds	r0, r5, #0
	bl	func_0800787C
	str	r4, [r5, #4]
	ldr	r0, [sp, #0x18]
	bl	func_0800787C
	ldr	r1, [sp, #0x18]
	str	r4, [r1, #4]
	ldr	r0, [sp, #0x1c]
	bl	func_0800787C
	ldr	r2, [sp, #0x1c]
	str	r4, [r2, #4]
	ldr	r0, [sp, #0x20]
	bl	func_0800787C
	ldr	r0, [sp, #0x20]
	str	r4, [r0, #4]
	ldr	r0, [sp, #0x24]
	bl	func_0800787C
	ldr	r1, [sp, #0x24]
	str	r4, [r1, #4]
	ldr	r0, [sp, #0x28]
	bl	func_0800787C
	ldr	r2, [sp, #0x28]
	str	r4, [r2, #4]
	ldr	r0, [sp, #0x2c]
	bl	func_0800787C
	ldr	r0, [sp, #0x2c]
	str	r4, [r0, #4]
	ldr	r0, [sp, #0x30]
	bl	func_0800787C
	ldr	r1, [sp, #0x30]
	str	r4, [r1, #4]
	ldr	r0, [sp, #0x34]
	bl	func_0800787C
	ldr	r2, [sp, #0x34]
	str	r4, [r2, #4]
	ldr	r0, [sp, #0x38]
	bl	func_0800787C
	ldr	r0, [sp, #0x38]
	str	r4, [r0, #4]
	ldr	r0, [sp, #0x3c]
	bl	func_0800787C
	ldr	r1, [sp, #0x3c]
	str	r4, [r1, #4]
	movs	r2, #0x91
	lsls	r2, r2, #4
	adds	r0, r6, r2
	str	r4, [r0]
	movs	r4, #0x93
	lsls	r4, r4, #4
	adds	r1, r6, r4
	ldr	r2, [sp, #0x14]
	ldr	r0, [r2]
	str	r0, [r1]
	ldrb	r1, [r2, #4]
	adds	r4, #8
	adds	r0, r6, r4
	strb	r1, [r0]
	adds	r0, r6, #0
	add	sp, #0x40
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000080C
	.word	0x00000814
	.word	0x00000818
	.word	0x0000081C
	.word	0x080E4FB0
	.word	0x0000082C
	.word	0x080E4FA0
	.word	0x00000888
	.word	0x18404901
	.word	0x47707800
	.word	0x0000092C
	.size func_080AD9A4, .-func_080AD9A4

@ ------------------------------------------------------------
@ func_080ADF1C  @ ROM 0x0ADF1C  (462 bytes, 169 ins)  [Stan: func_080AE4E4 @ 080AE4E4]
@   refs: 0x080ADFC8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080ADF1C
	.type func_080ADF1C, %function
func_080ADF1C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #0x1c]
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_080AE0F8
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	ldr	r0, [pc, #0x70]
	adds	r4, r7, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x6c]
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
	bl	func_080B03F4
	adds	r0, r7, #0
	bl	func_080B04E4
	adds	r0, r7, #0
	bl	func_080AE208
	adds	r0, r7, #0
	bl	func_080AE2CC
	ldr	r1, [pc, #0x3c]
	adds	r0, r7, r1
	movs	r1, #0x22
	bl	func_08008B74
	ldr	r1, [pc, #0x38]
	adds	r0, r7, r1
	ldr	r0, [r0]
	mov	r1, sp
	adds	r1, #0x10
	str	r1, [sp, #0x24]
	adds	r1, #4
	str	r1, [sp, #0x28]
	cmp	r0, #5
	beq	.L080AE00C
.L080ADF9A:
	adds	r0, r7, #0
	bl	func_080087D0
	ldr	r1, [pc, #0x1c]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #4
	bhi	.L080AE002
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000043C
	.word	0x00000889
	.word	0x0000080C
	.word	0x00000838
	.word	0x080ADFC8
	.word	0x080ADFDC
	.word	0x080ADFE4
	.word	0x080ADFEC
	.word	0x080ADFF4
	.word	0x080ADFFC
	.word	0xF0021C38
	.word	0xE00EFB0D
	.word	0xF0031C38
	.word	0xE00AFACD
	.word	0xF0031C38
	.word	0xE006FBBB
	.word	0xF0031C38
	.word	0xE002FBE7
	.word	0xF0031C38
	.byte	0xA3
	.byte	0xFD
.L080AE002:
	ldr	r1, [pc, #0xe8]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #5
	bne	.L080ADF9A
.L080AE00C:
	ldr	r0, [pc, #0xe0]
	adds	r4, r7, r0
	ldr	r2, [r4]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080AE03A
	ldr	r1, [pc, #0xd4]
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
.L080AE03A:
	ldr	r0, [r4]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	bge	.L080AE0B2
	movs	r1, #0x83
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x20]
	movs	r0, #0x81
	lsls	r0, r0, #4
	adds	r0, r0, r7
	mov	sl, r0
.L080AE056:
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
	bl	func_080AF24C
	ldr	r1, [pc, #0x4c]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r0, [r0]
	rsbs	r2, r0, #0
	orrs	r2, r0
	cmp	r2, #0
	blt	.L080AE056
.L080AE0B2:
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
	beq	.L080AE0D8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080AE0D8:
	ldr	r0, [sp, #0x1c]
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000838
	.word	0x0000043C
	.word	0x00000889
	.size func_080ADF1C, .-func_080ADF1C

@ ------------------------------------------------------------
@ func_080AE0F8  @ ROM 0x0AE0F8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AE0F8
	.type func_080AE0F8, %function
func_080AE0F8:
	push	{lr}
	bl	func_0800872C
	pop	{r0}
	bx	r0
	.size func_080AE0F8, .-func_080AE0F8

@ ------------------------------------------------------------
@ func_080AE104  @ ROM 0x0AE104  (240 bytes, 100 ins)  [Stan: func_080AE6CC @ 080AE6CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AE104
	.type func_080AE104, %function
func_080AE104:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [pc, #0xe8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x89
	lsls	r0, r0, #4
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x8a
	lsls	r0, r0, #4
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xa8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x8b
	lsls	r0, r0, #4
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x7c]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x8c
	lsls	r0, r0, #4
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x54]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08007B5C
	str	r0, [r4, #4]
	movs	r0, #0x8d
	lsls	r0, r0, #4
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x28]
	adds	r5, r5, r0
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r5, #4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00000888
	.word	0x000008A8
	.word	0x000008B8
	.word	0x000008C8
	.word	0x000008D8
	.size func_080AE104, .-func_080AE104

@ ------------------------------------------------------------
@ func_080AE208  @ ROM 0x0AE208  (160 bytes, 70 ins)  [Stan: func_080AE7D0 @ 080AE7D0]
@   refs: 0x084B5D9C, 0x084B5FD4, 0x084B6060, 0x084B7AA8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AE208
	.type func_080AE208, %function
func_080AE208:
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
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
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
	ldr	r3, [pc, #0x40]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	mov	r0, sb
	bl	func_08008920
	mov	r2, sp
	ldr	r3, [pc, #0x34]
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
	.word	0x084B5D9C
	.word	0x084B5FD4
	.word	0x084B6060
	.word	0x084B7AA8
	.word	0x00001E41
	.word	0x00001F42
	.size func_080AE208, .-func_080AE208

@ ------------------------------------------------------------
@ func_080AE2CC  @ ROM 0x0AE2CC  (3922 bytes, 1802 ins)  [Stan: func_080AE894 @ 080AE894]
@   refs: 0x080F97D4, 0x08107070, 0x08107084
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AE2CC
	.type func_080AE2CC, %function
func_080AE2CC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe0
	mov	sb, r0
	ldr	r0, [pc, #0x114]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x114]
	movs	r2, #0x20
	bl	func_08008E6C
	mov	r0, sb
	bl	func_080AE104
	ldr	r1, [pc, #0x108]
	ldr	r0, [pc, #0x10c]
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r1, #2
	ldr	r0, [pc, #0x108]
	ldrh	r0, [r0]
	strh	r0, [r1]
	adds	r1, #2
	movs	r0, #0x1f
	strh	r0, [r1]
	adds	r1, #2
	ldr	r2, [pc, #0xfc]
	adds	r0, r2, #0
	strh	r0, [r1]
	movs	r1, #0x88
	lsls	r1, r1, #3
	add	r1, sb
	movs	r0, #0
	movs	r2, #8
	bl	func_08008EC0
	ldr	r0, [pc, #0xec]
	add	r0, sb
	ldrb	r0, [r0]
	add	r1, sp, #0x10
	movs	r2, #0
	bl	func_0804E98C
	ldr	r1, [pc, #0xe4]
	movs	r3, #0xf8
	lsls	r3, r3, #2
	adds	r0, r3, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r4, [pc, #0xdc]
	adds	r0, r4, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r5, [pc, #0xd8]
	adds	r0, r5, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r6, [pc, #0xd4]
	adds	r0, r6, #0
	strh	r0, [r1]
	adds	r1, #2
	ldr	r7, [pc, #0xd0]
	adds	r0, r7, #0
	strh	r0, [r1]
	add	r0, sp, #0x70
	movs	r5, #4
	movs	r6, #2
	movs	r1, #0
	mov	r8, r1
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x70]
	mov	r4, sb
	adds	r4, #0xc
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_0804E5C8
	movs	r2, #1
	mov	sl, r2
	add	r0, sp, #0x74
	strh	r5, [r0]
	strh	r6, [r0, #2]
	ldr	r0, [sp, #0x74]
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
	ldr	r0, [pc, #0x88]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	lsls	r2, r2, #5
	ldr	r6, [pc, #0x7c]
	adds	r2, r2, r6
	add	r0, sp, #0x18
	adds	r1, r4, #0
	bl	func_08008F14
	add	r7, sp, #0x18
	mov	r8, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080AE428
	cmp	r1, #0
	beq	.L080AE3CE
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE3CE:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	mov	r5, sp
	adds	r5, #0x80
	str	r5, [sp, #0xc4]
	mov	r6, sp
	adds	r6, #0x28
	str	r6, [sp, #0xb8]
	mov	r7, sp
	adds	r7, #0x48
	str	r7, [sp, #0xbc]
	mov	r0, sp
	adds	r0, #0x4c
	str	r0, [sp, #0xc0]
	b	.L080AE506
	.word	0x97D40000
	.word	0x03C0080F
	.word	0x024A0500
	.word	0x03C20500
	.word	0x03C40500
	.word	0x675E0500
	.word	0x090B0000
	.word	0x02400000
	.word	0x03030500
	.word	0x4F150000
	.word	0x7FFF0000
	.word	0x52F80000
	.word	0x08880000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080AE428:
	str	r1, [sp, #0xd8]
	mov	r1, sl
	str	r1, [sp, #0x7c]
	ldr	r0, [r5]
	ldr	r2, [sp, #0xd8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x78]
	add	r1, sp, #0x7c
	add	r0, sp, #0x78
	cmp	r4, #1
	bhs	.L080AE442
	adds	r0, r1, #0
.L080AE442:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AE460
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080AE464
	mov	r0, sl
	bl	func_080D3378
	b	.L080AE464
.L080AE460:
	movs	r0, #0
	mov	sl, r0
.L080AE464:
	adds	r6, r0, #0
	str	r6, [sp, #0xdc]
	ldr	r2, [r5]
	adds	r3, r6, #0
	mov	r4, sp
	adds	r4, #0x80
	str	r4, [sp, #0xc4]
	mov	r6, sp
	adds	r6, #0x28
	str	r6, [sp, #0xb8]
	mov	r7, sp
	adds	r7, #0x48
	str	r7, [sp, #0xbc]
	mov	r0, sp
	adds	r0, #0x4c
	str	r0, [sp, #0xc0]
	ldr	r1, [sp, #0xd8]
	cmp	r2, r1
	beq	.L080AE4A4
.L080AE48A:
	cmp	r3, #0
	beq	.L080AE49A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE49A:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AE48A
.L080AE4A4:
	adds	r6, r3, #0
	ldr	r0, [sp, #0x7c]
	cmp	r0, #1
	bne	.L080AE4C0
	cmp	r6, #0
	beq	.L080AE4BC
	adds	r0, r6, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE4BC:
	adds	r6, #0x10
	b	.L080AE4E2
.L080AE4C0:
	adds	r3, r0, #0
	adds	r2, r6, #0
	cmp	r3, #0
	beq	.L080AE4E0
.L080AE4C8:
	cmp	r2, #0
	beq	.L080AE4D8
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE4D8:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AE4C8
.L080AE4E0:
	adds	r6, r2, #0
.L080AE4E2:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AE4F2
.L080AE4EC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AE4EC
.L080AE4F2:
	cmp	r0, #0
	beq	.L080AE4FA
	bl	func_080CFAE4
.L080AE4FA:
	ldr	r0, [sp, #0xdc]
	add	r0, sl
	ldr	r7, [sp, #0xdc]
	str	r7, [r5]
	str	r6, [r5, #4]
	str	r0, [r5, #0xc]
.L080AE506:
	movs	r4, #0x88
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [pc, #0x138]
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
	ldr	r0, [sp, #0x80]
	ldr	r1, [sp, #0x84]
	str	r0, [r4]
	str	r1, [r4, #4]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x108]
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x96
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080AE562
	bl	func_08000608
.L080AE562:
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
	beq	.L080AE590
	bl	func_08000608
.L080AE590:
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
	movs	r5, #0x89
	lsls	r5, r5, #4
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #3
	strh	r0, [r1, #4]
	movs	r4, #0x97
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
	ldr	r0, [sp, #0xb8]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r0, [sp, #0xb8]
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r6, r7}
	stm	r4!, {r1, r6, r7}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	mov	r0, sb
	bl	func_08008918
	adds	r6, r0, #0
	movs	r4, #0x98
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
	beq	.L080AE616
	ldrh	r3, [r4, #4]
.L080AE616:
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
	beq	.L080AE658
	cmp	r1, #0
	beq	.L080AE640
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE640:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AE71E
	.word	0x00000888
	.word	0x0000041C
	.word	0x000004B4
	.word	0x06010000
.L080AE658:
	str	r1, [sp, #0xd8]
	mov	r4, r8
	str	r4, [sp, #0x8c]
	ldr	r0, [r6]
	adds	r5, r1, #0
	subs	r0, r5, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x88]
	add	r1, sp, #0x8c
	add	r0, sp, #0x88
	cmp	r4, #1
	bhs	.L080AE672
	adds	r0, r1, #0
.L080AE672:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AE690
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AE694
	mov	r0, r8
	bl	func_080D3378
	b	.L080AE694
.L080AE690:
	movs	r0, #0
	mov	r8, r0
.L080AE694:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd8]
	cmp	r2, r7
	beq	.L080AE6BC
.L080AE6A2:
	cmp	r3, #0
	beq	.L080AE6B2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE6B2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AE6A2
.L080AE6BC:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x8c]
	cmp	r0, #1
	bne	.L080AE6D8
	cmp	r5, #0
	beq	.L080AE6D4
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE6D4:
	adds	r5, #0x10
	b	.L080AE6FA
.L080AE6D8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AE6F8
.L080AE6E0:
	cmp	r2, #0
	beq	.L080AE6F0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE6F0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AE6E0
.L080AE6F8:
	adds	r5, r2, #0
.L080AE6FA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AE70A
.L080AE704:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AE704
.L080AE70A:
	cmp	r0, #0
	beq	.L080AE712
	bl	func_080CFAE4
.L080AE712:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AE71E:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x99
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080AE738
	ldrh	r3, [r2, #4]
.L080AE738:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AE76C
	cmp	r1, #0
	beq	.L080AE75E
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE75E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AE834
	.word	0x02600000
	.byte	0x00
	.byte	0x05
.L080AE76C:
	str	r1, [sp, #0xd8]
	movs	r0, #1
	add	r1, sp, #0x94
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x90
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080AE788
	adds	r0, r1, #0
.L080AE788:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AE7A6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AE7AA
	mov	r0, r8
	bl	func_080D3378
	b	.L080AE7AA
.L080AE7A6:
	movs	r0, #0
	mov	r8, r0
.L080AE7AA:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd8]
	cmp	r2, r7
	beq	.L080AE7D2
.L080AE7B8:
	cmp	r3, #0
	beq	.L080AE7C8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE7C8:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AE7B8
.L080AE7D2:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x94]
	cmp	r1, #1
	bne	.L080AE7EE
	cmp	r5, #0
	beq	.L080AE7EA
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE7EA:
	adds	r5, #0x10
	b	.L080AE810
.L080AE7EE:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AE80E
.L080AE7F6:
	cmp	r2, #0
	beq	.L080AE806
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE806:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AE7F6
.L080AE80E:
	adds	r5, r2, #0
.L080AE810:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AE820
.L080AE81A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AE81A
.L080AE820:
	cmp	r0, #0
	beq	.L080AE828
	bl	func_080CFAE4
.L080AE828:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AE834:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x118]
	add	r1, sb
	ldr	r1, [r1]
	movs	r3, #0x80
	lsls	r3, r3, #1
	movs	r2, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r7, #0x9b
	lsls	r7, r7, #3
	add	r7, sb
	ldr	r0, [r7]
	cmp	r4, r0
	beq	.L080AE85C
	bl	func_08000608
.L080AE85C:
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
	ldr	r6, [pc, #0xd8]
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080AE88C
	bl	func_08000608
.L080AE88C:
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
	movs	r5, #0x8a
	lsls	r5, r5, #4
	add	r5, sb
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r6]
	movs	r0, #4
	strh	r0, [r1, #4]
	ldr	r0, [r6]
	movs	r1, #1
	movs	r2, #1
	mov	r8, r2
	mov	r3, r8
	strh	r3, [r0, #8]
	ldr	r0, [r6]
	strb	r1, [r0, #0x18]
	movs	r4, #0x9c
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
	movs	r4, #0x9d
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
	beq	.L080AE922
	ldrh	r3, [r4, #4]
.L080AE922:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x34]
	adds	r2, r2, r4
	add	r0, sp, #0x18
	adds	r1, r7, #0
	bl	func_08008F14
	add	r5, sp, #0x18
	mov	sl, r5
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AE960
	cmp	r1, #0
	beq	.L080AE94C
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE94C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AEA28
	.word	0x00000424
	.word	0x000004DC
	.word	0x06010000
.L080AE960:
	str	r1, [sp, #0xd8]
	add	r1, sp, #0x9c
	mov	r4, r8
	str	r4, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0x98
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080AE97C
	adds	r0, r1, #0
.L080AE97C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AE99A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AE99E
	mov	r0, r8
	bl	func_080D3378
	b	.L080AE99E
.L080AE99A:
	movs	r0, #0
	mov	r8, r0
.L080AE99E:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd8]
	cmp	r2, r7
	beq	.L080AE9C6
.L080AE9AC:
	cmp	r3, #0
	beq	.L080AE9BC
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE9BC:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AE9AC
.L080AE9C6:
	adds	r5, r3, #0
	ldr	r1, [sp, #0x9c]
	cmp	r1, #1
	bne	.L080AE9E2
	cmp	r5, #0
	beq	.L080AE9DE
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE9DE:
	adds	r5, #0x10
	b	.L080AEA04
.L080AE9E2:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AEA02
.L080AE9EA:
	cmp	r2, #0
	beq	.L080AE9FA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AE9FA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AE9EA
.L080AEA02:
	adds	r5, r2, #0
.L080AEA04:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AEA14
.L080AEA0E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AEA0E
.L080AEA14:
	cmp	r0, #0
	beq	.L080AEA1C
	bl	func_080CFAE4
.L080AEA1C:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AEA28:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0x9e
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080AEA42
	ldrh	r3, [r2, #4]
.L080AEA42:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AEA74
	cmp	r1, #0
	beq	.L080AEA68
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEA68:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AEB3C
	.word	0x05000280
.L080AEA74:
	str	r1, [sp, #0xd8]
	movs	r0, #1
	add	r1, sp, #0xa4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080AEA90
	adds	r0, r1, #0
.L080AEA90:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AEAAE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AEAB2
	mov	r0, r8
	bl	func_080D3378
	b	.L080AEAB2
.L080AEAAE:
	movs	r0, #0
	mov	r8, r0
.L080AEAB2:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd8]
	cmp	r2, r7
	beq	.L080AEADA
.L080AEAC0:
	cmp	r3, #0
	beq	.L080AEAD0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEAD0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AEAC0
.L080AEADA:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xa4]
	cmp	r1, #1
	bne	.L080AEAF6
	cmp	r5, #0
	beq	.L080AEAF2
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEAF2:
	adds	r5, #0x10
	b	.L080AEB18
.L080AEAF6:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AEB16
.L080AEAFE:
	cmp	r2, #0
	beq	.L080AEB0E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEB0E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AEAFE
.L080AEB16:
	adds	r5, r2, #0
.L080AEB18:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AEB28
.L080AEB22:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AEB22
.L080AEB28:
	cmp	r0, #0
	beq	.L080AEB30
	bl	func_080CFAE4
.L080AEB30:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AEB3C:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x85
	lsls	r1, r1, #3
	add	r1, sb
	mov	r8, r1
	ldr	r1, [r1]
	movs	r7, #0x80
	lsls	r7, r7, #1
	movs	r2, #0
	adds	r3, r7, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r6, #0xa0
	lsls	r6, r6, #3
	add	r6, sb
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080AEB6A
	bl	func_08000608
.L080AEB6A:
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
	ldr	r5, [pc, #0x100]
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AEB9A
	bl	func_08000608
.L080AEB9A:
	str	r4, [r5]
	ldr	r0, [r6]
	strh	r7, [r0, #0x10]
	ldr	r1, [r5]
	movs	r0, #0x8e
	lsls	r0, r0, #4
	add	r0, sb
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r1, [r5]
	movs	r0, #0x40
	strh	r0, [r1, #2]
	ldr	r4, [r5]
	movs	r0, #0x8b
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #5
	strh	r0, [r1, #4]
	ldr	r0, [r5]
	movs	r1, #1
	strh	r1, [r0, #8]
	ldr	r0, [r5]
	strb	r1, [r0, #0x18]
	movs	r0, #0x14
	bl	func_080005D4
	mov	r2, r8
	ldr	r1, [r2]
	movs	r2, #0
	adds	r3, r7, #0
	bl	func_0805E568
	adds	r4, r0, #0
	movs	r5, #0xa5
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AEBF6
	bl	func_08000608
.L080AEBF6:
	str	r4, [r5]
	ldr	r1, [pc, #0x98]
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r4, #0xa6
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r0, [r5]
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
	ldm	r0!, {r3, r5, r6}
	stm	r4!, {r3, r5, r6}
	ldm	r0!, {r1, r2, r7}
	stm	r4!, {r1, r2, r7}
	ldm	r0!, {r3, r5}
	stm	r4!, {r3, r5}
	mov	r0, sb
	bl	func_08008918
	adds	r5, r0, #0
	movs	r4, #0xa7
	lsls	r4, r4, #3
	add	r4, sb
	ldr	r7, [r4]
	ldr	r0, [pc, #0x50]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AEC5C
	ldrh	r3, [r4, #4]
.L080AEC5C:
	adds	r6, r5, #0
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
	beq	.L080AECA0
	cmp	r1, #0
	beq	.L080AEC88
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEC88:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AED64
	.word	0x00000504
	.word	0x0000091A
	.word	0x000008A8
	.word	0x06010000
.L080AECA0:
	str	r1, [sp, #0xd8]
	add	r1, sp, #0xac
	movs	r5, #1
	str	r5, [r1]
	ldr	r0, [r6]
	ldr	r7, [sp, #0xd8]
	subs	r0, r7, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xa8
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080AECBC
	adds	r0, r1, #0
.L080AECBC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AECDA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AECDE
	mov	r0, r8
	bl	func_080D3378
	b	.L080AECDE
.L080AECDA:
	movs	r0, #0
	mov	r8, r0
.L080AECDE:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L080AECFC
.L080AECE8:
	cmp	r3, #0
	beq	.L080AECF8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AECF8:
	adds	r2, #0x10
	adds	r3, #0x10
.L080AECFC:
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AECE8
	adds	r5, r3, #0
	ldr	r1, [sp, #0xac]
	cmp	r1, #1
	bne	.L080AED1E
	cmp	r5, #0
	beq	.L080AED1A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AED1A:
	adds	r5, #0x10
	b	.L080AED40
.L080AED1E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AED3E
.L080AED26:
	cmp	r2, #0
	beq	.L080AED36
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AED36:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AED26
.L080AED3E:
	adds	r5, r2, #0
.L080AED40:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AED50
.L080AED4A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AED4A
.L080AED50:
	cmp	r0, #0
	beq	.L080AED58
	bl	func_080CFAE4
.L080AED58:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AED64:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	movs	r2, #0xa8
	lsls	r2, r2, #3
	add	r2, sb
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080AED7E
	ldrh	r3, [r2, #4]
.L080AED7E:
	adds	r6, r4, #0
	add	r0, sp, #0x18
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	add	r0, sp, #0x18
	mov	sl, r0
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AEDB0
	cmp	r1, #0
	beq	.L080AEDA4
	adds	r0, r1, #0
	add	r1, sp, #0x18
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEDA4:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AEE78
	.word	0x050003A0
.L080AEDB0:
	str	r1, [sp, #0xd8]
	movs	r0, #1
	add	r1, sp, #0xb4
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r5, [sp, #0xd8]
	subs	r0, r5, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb0
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L080AEDCC
	adds	r0, r1, #0
.L080AEDCC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AEDEA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080AEDEE
	mov	r0, r8
	bl	func_080D3378
	b	.L080AEDEE
.L080AEDEA:
	movs	r0, #0
	mov	r8, r0
.L080AEDEE:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r7, [sp, #0xd8]
	cmp	r2, r7
	beq	.L080AEE16
.L080AEDFC:
	cmp	r3, #0
	beq	.L080AEE0C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEE0C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L080AEDFC
.L080AEE16:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb4]
	cmp	r1, #1
	bne	.L080AEE32
	cmp	r5, #0
	beq	.L080AEE2E
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEE2E:
	adds	r5, #0x10
	b	.L080AEE54
.L080AEE32:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080AEE52
.L080AEE3A:
	cmp	r2, #0
	beq	.L080AEE4A
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AEE4A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080AEE3A
.L080AEE52:
	adds	r5, r2, #0
.L080AEE54:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AEE64
.L080AEE5E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AEE5E
.L080AEE64:
	cmp	r0, #0
	beq	.L080AEE6C
	bl	func_080CFAE4
.L080AEE6C:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AEE78:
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
	ldr	r5, [pc, #0x384]
	add	r5, sb
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AEEA6
	bl	func_08000608
.L080AEEA6:
	str	r4, [r5]
	ldr	r0, [pc, #0x378]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #0xd
	strh	r0, [r1, #4]
	ldr	r1, [r5]
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	ldr	r0, [r5]
	strb	r2, [r0, #0x18]
	ldr	r1, [r5]
	movs	r0, #0x40
	strh	r0, [r1, #2]
	add	r1, sp, #0x18
	ldr	r0, [pc, #0x358]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r5, r6}
	stm	r1!, {r5, r6}
	movs	r7, #0
	mov	sl, r7
	movs	r0, #0
	mov	r8, r0
	movs	r6, #0
	movs	r5, #0xdc
	lsls	r5, r5, #3
	add	r5, sb
	ldr	r7, [pc, #0x338]
	add	r7, sb
	mov	r1, sp
	adds	r1, #0x18
	str	r1, [sp, #0xd4]
.L080AEEF2:
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	strh	r6, [r4]
	strh	r6, [r4, #2]
	strh	r6, [r4, #4]
	strh	r6, [r4, #6]
	strh	r6, [r4, #8]
	str	r6, [r4, #0xc]
	mov	r2, r8
	strb	r2, [r4, #0x10]
	strb	r2, [r4, #0x11]
	str	r6, [r4, #0x14]
	strb	r2, [r4, #0x18]
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AEF1A
	bl	func_08000608
.L080AEF1A:
	str	r4, [r5]
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	strh	r0, [r4, #6]
	ldr	r1, [r5]
	movs	r0, #0xd
	strh	r0, [r1, #4]
	ldr	r1, [r5]
	movs	r0, #1
	strh	r0, [r1, #8]
	ldr	r0, [r5]
	movs	r3, #1
	strb	r3, [r0, #0x18]
	ldm	r5!, {r1}
	ldr	r4, [sp, #0xd4]
	ldm	r4!, {r0}
	str	r4, [sp, #0xd4]
	strh	r0, [r1]
	movs	r0, #1
	add	sl, r0
	mov	r1, sl
	cmp	r1, #4
	ble	.L080AEEF2
	ldr	r0, [sp, #0xbc]
	ldr	r1, [pc, #0x2dc]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
	movs	r5, #0
	mov	sl, r5
	mov	r6, sb
	str	r6, [sp, #0xd0]
	movs	r7, #0xaa
	lsls	r7, r7, #3
	add	r7, sb
	mov	r8, r7
.L080AEF70:
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x2b8]
	add	r1, sb
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	mov	r0, sl
	lsls	r6, r0, #2
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r4, r0
	beq	.L080AEF98
	bl	func_08000608
.L080AEF98:
	mov	r2, r8
	str	r4, [r2]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r3, #0
	strh	r3, [r4]
	strh	r3, [r4, #2]
	strh	r3, [r4, #4]
	strh	r3, [r4, #6]
	strh	r3, [r4, #8]
	movs	r5, #0
	str	r5, [r4, #0xc]
	movs	r7, #0
	strb	r7, [r4, #0x10]
	movs	r0, #0
	strb	r0, [r4, #0x11]
	str	r5, [r4, #0x14]
	strb	r0, [r4, #0x18]
	mov	r1, sb
	adds	r5, r6, r1
	ldr	r7, [pc, #0x26c]
	adds	r5, r5, r7
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AEFD2
	bl	func_08000608
.L080AEFD2:
	str	r4, [r5]
	ldr	r2, [sp, #0xd0]
	adds	r0, r2, r7
	ldr	r2, [r0]
	mov	r3, sl
	lsls	r1, r3, #3
	ldr	r4, [sp, #0xbc]
	adds	r0, r4, r1
	ldr	r0, [r0]
	strh	r0, [r2]
	mov	r5, sb
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r2, [r0]
	ldr	r0, [sp, #0xc0]
	adds	r1, r0, r1
	ldr	r0, [r1]
	strh	r0, [r2, #2]
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r4, [r0]
	ldr	r0, [pc, #0x238]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r6
	strh	r0, [r4, #6]
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #9
	strh	r0, [r1, #4]
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #1
	strh	r0, [r1, #8]
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r0, [r0]
	movs	r1, #1
	strb	r1, [r0, #0x18]
	ldr	r2, [sp, #0xd0]
	adds	r2, #4
	str	r2, [sp, #0xd0]
	movs	r3, #4
	add	r8, r3
	movs	r4, #1
	add	sl, r4
	mov	r5, sl
	cmp	r5, #4
	ble	.L080AEF70
	movs	r6, #0
	mov	sl, r6
	mov	r7, sb
	str	r7, [sp, #0xcc]
	movs	r0, #0xc3
	lsls	r0, r0, #3
	add	r0, sb
	mov	r8, r0
.L080AF04C:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x85
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	mov	r1, sl
	lsls	r6, r1, #2
	mov	r2, r8
	ldr	r0, [r2]
	cmp	r4, r0
	beq	.L080AF076
	bl	func_08000608
.L080AF076:
	mov	r3, r8
	str	r4, [r3]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0
	strh	r0, [r4]
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	strh	r0, [r4, #6]
	strh	r0, [r4, #8]
	str	r0, [r4, #0xc]
	movs	r5, #0
	strb	r5, [r4, #0x10]
	strb	r5, [r4, #0x11]
	str	r0, [r4, #0x14]
	strb	r5, [r4, #0x18]
	mov	r7, sb
	adds	r5, r6, r7
	ldr	r7, [pc, #0x19c]
	adds	r5, r5, r7
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AF0AC
	bl	func_08000608
.L080AF0AC:
	str	r4, [r5]
	ldr	r1, [sp, #0xcc]
	movs	r2, #0xc3
	lsls	r2, r2, #3
	adds	r0, r1, r2
	ldr	r0, [r0]
	movs	r3, #0x80
	lsls	r3, r3, #1
	strh	r3, [r0, #0x10]
	mov	r4, sb
	adds	r0, r6, r4
	adds	r0, r0, r7
	ldr	r1, [r0]
	mov	r0, sp
	adds	r0, r0, r6
	adds	r0, #0x18
	ldr	r0, [r0]
	strh	r0, [r1]
	adds	r0, r6, r4
	adds	r0, r0, r7
	ldr	r1, [r0]
	ldr	r0, [pc, #0x168]
	add	r0, sb
	add	r0, sl
	ldrb	r0, [r0]
	strh	r0, [r1, #2]
	adds	r0, r6, r4
	adds	r0, r0, r7
	ldr	r4, [r0]
	movs	r0, #0x8c
	lsls	r0, r0, #4
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r6
	strh	r0, [r4, #6]
	mov	r5, sb
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #0xa
	strh	r0, [r1, #4]
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #1
	strh	r0, [r1, #8]
	adds	r0, r6, r5
	adds	r0, r0, r7
	ldr	r0, [r0]
	movs	r6, #1
	strb	r6, [r0, #0x18]
	ldr	r7, [sp, #0xcc]
	adds	r7, #4
	str	r7, [sp, #0xcc]
	movs	r0, #4
	add	r8, r0
	movs	r1, #1
	add	sl, r1
	mov	r2, sl
	cmp	r2, #4
	ble	.L080AF04C
	movs	r3, #0
	mov	sl, r3
	mov	r4, sb
	str	r4, [sp, #0xc8]
	ldr	r5, [pc, #0x110]
	add	r5, sb
	mov	r8, r5
.L080AF138:
	movs	r0, #0x14
	bl	func_080005D4
	movs	r1, #0x86
	lsls	r1, r1, #3
	add	r1, sb
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	adds	r4, r0, #0
	mov	r7, sl
	lsls	r6, r7, #2
	mov	r1, r8
	ldr	r0, [r1]
	cmp	r4, r0
	beq	.L080AF162
	bl	func_08000608
.L080AF162:
	mov	r2, r8
	str	r4, [r2]
	movs	r0, #0x1c
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r3, #0
	strh	r3, [r4]
	strh	r3, [r4, #2]
	strh	r3, [r4, #4]
	strh	r3, [r4, #6]
	strh	r3, [r4, #8]
	movs	r5, #0
	str	r5, [r4, #0xc]
	movs	r7, #0
	strb	r7, [r4, #0x10]
	movs	r0, #0
	strb	r0, [r4, #0x11]
	str	r5, [r4, #0x14]
	strb	r0, [r4, #0x18]
	mov	r1, sb
	adds	r5, r6, r1
	movs	r7, #0xe1
	lsls	r7, r7, #3
	adds	r5, r5, r7
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080AF19E
	bl	func_08000608
.L080AF19E:
	str	r4, [r5]
	ldr	r2, [sp, #0xc8]
	adds	r0, r2, r7
	ldr	r1, [r0]
	mov	r0, sp
	adds	r0, r0, r6
	adds	r0, #0x18
	ldr	r0, [r0]
	subs	r0, #0x11
	strh	r0, [r1]
	mov	r3, sb
	adds	r0, r6, r3
	adds	r0, r0, r7
	ldr	r1, [r0]
	ldr	r0, [pc, #0x84]
	add	r0, sb
	add	r0, sl
	ldrb	r0, [r0]
	subs	r0, #0x18
	strh	r0, [r1, #2]
	adds	r0, r6, r3
	adds	r0, r0, r7
	ldr	r4, [r0]
	ldr	r0, [pc, #0x78]
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r0, r0, r6
	strh	r0, [r4, #6]
	mov	r4, sb
	adds	r0, r6, r4
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #0xb
	strh	r0, [r1, #4]
	adds	r0, r6, r4
	adds	r0, r0, r7
	ldr	r1, [r0]
	movs	r0, #1
	strh	r0, [r1, #8]
	adds	r0, r6, r4
	adds	r0, r0, r7
	ldr	r0, [r0]
	movs	r5, #1
	strb	r5, [r0, #0x18]
	ldr	r6, [sp, #0xc8]
	adds	r6, #4
	str	r6, [sp, #0xc8]
	movs	r7, #4
	add	r8, r7
	movs	r0, #1
	add	sl, r0
	mov	r1, sl
	cmp	r1, #4
	ble	.L080AF138
	add	sp, #0xe0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000052C
	.word	0x000008A8
	.word	0x08107070
	.word	0x08107084
	.word	0x0000042C
	.word	0x00000564
	.word	0x000008B8
	.word	0x0000062C
	.word	0x000008E1
	.word	0x000006F4
	.word	0x000008C8
	.size func_080AE2CC, .-func_080AE2CC

@ ------------------------------------------------------------
@ func_080AF24C  @ ROM 0x0AF24C  (3814 bytes, 1748 ins)  [Stan: func_080AF814 @ 080AF814]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080AF24C
	.type func_080AF24C, %function
func_080AF24C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x98
	adds	r7, r0, #0
	ldr	r1, [pc, #0x204]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080AF2E2
	movs	r2, #0x89
	lsls	r2, r2, #3
	adds	r4, r7, r2
	movs	r3, #2
	str	r3, [sp, #0x60]
.L080AF26E:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080AF28E
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [r4]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080AF28E:
	adds	r4, #8
	ldr	r5, [sp, #0x60]
	subs	r5, #1
	str	r5, [sp, #0x60]
	cmp	r5, #0
	bge	.L080AF26E
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r6, #0x8d
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AF2B2
	ldrh	r2, [r0, #4]
.L080AF2B2:
	ldr	r3, [pc, #0x1b0]
	adds	r0, r7, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r5, #0x92
	lsls	r5, r5, #3
	adds	r0, r7, r5
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AF2D6
	ldrh	r2, [r0, #4]
.L080AF2D6:
	ldr	r6, [pc, #0x190]
	adds	r0, r7, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080AF2E2:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	movs	r0, #0x88
	lsls	r0, r0, #3
	adds	r1, r7, r0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080AF30C
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [r1]
	str	r1, [r0]
	ldr	r4, [pc, #0x168]
	adds	r1, r7, r4
	ldrh	r1, [r1]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080AF30C:
	ldr	r5, [pc, #0x160]
	adds	r0, r7, r5
	ldr	r0, [r0]
	cmp	r0, #1
	beq	.L080AF320
	ldr	r6, [pc, #0x15c]
	adds	r0, r7, r6
	ldr	r0, [r0]
	cmp	r0, #2
	bne	.L080AF344
.L080AF320:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r1, #0x97
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r1, [r0]
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AF338
	ldrh	r2, [r0, #4]
.L080AF338:
	ldr	r3, [pc, #0x13c]
	adds	r0, r7, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080AF344:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r5, #0x9c
	lsls	r5, r5, #3
	adds	r3, r7, r5
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AF35E
	ldrh	r2, [r3, #4]
.L080AF35E:
	ldr	r6, [pc, #0x11c]
	adds	r0, r7, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r1, [pc, #0x114]
	adds	r0, r7, r1
	ldr	r1, [r0]
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r0, r7, r2
	ldrb	r0, [r0]
	strh	r0, [r1]
	ldr	r3, [pc, #0xf8]
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L080AF38E
	ldr	r4, [pc, #0xe8]
	adds	r0, r7, r4
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080AF3B6
.L080AF38E:
	ldr	r6, [pc, #0xf4]
	adds	r5, r7, r6
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.L080AF3B6
	movs	r1, #0xa0
	lsls	r1, r1, #3
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	bl	func_080B33C4
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r0, #0
	strb	r0, [r5]
.L080AF3B6:
	movs	r2, #0xa0
	lsls	r2, r2, #3
	adds	r5, r7, r2
	ldr	r0, [r5]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080AF3CA
	b	.L080AF676
.L080AF3CA:
	movs	r3, #0xa1
	lsls	r3, r3, #3
	adds	r4, r7, r3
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
	ldm	r0!, {r1, r5, r6}
	stm	r4!, {r1, r5, r6}
	ldm	r0!, {r2, r3, r5}
	stm	r4!, {r2, r3, r5}
	ldm	r0!, {r1, r6}
	stm	r4!, {r1, r6}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	movs	r2, #0xa2
	lsls	r2, r2, #3
	adds	r4, r7, r2
	ldr	r3, [r4]
	mov	r8, r3
	movs	r6, #0x8b
	lsls	r6, r6, #4
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AF42A
	ldrh	r3, [r4, #4]
.L080AF42A:
	str	r5, [sp, #0x90]
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x58]
	adds	r2, r2, r0
	mov	r0, sp
	mov	r1, r8
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080AF48C
	cmp	r1, #0
	beq	.L080AF454
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF454:
	ldr	r5, [sp, #0x90]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080AF55A
	.word	0x092A0000
	.word	0x04640000
	.word	0x048C0000
	.word	0x04440000
	.word	0x083C0000
	.word	0x08380000
	.word	0x04B40000
	.word	0x04DC0000
	.word	0x05040000
	.word	0x09290000
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L080AF48C:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r6, [sp, #0x90]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r1, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L080AF4A6
	adds	r0, r1, #0
.L080AF4A6:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AF4C4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AF4C8
	mov	r0, sb
	bl	func_080D3378
	b	.L080AF4C8
.L080AF4C4:
	movs	r0, #0
	mov	sb, r0
.L080AF4C8:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r0, [sp, #0x90]
	ldr	r2, [r0]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080AF4EE
.L080AF4D6:
	cmp	r3, #0
	beq	.L080AF4E6
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF4E6:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080AF4D6
.L080AF4EE:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080AF50A
	cmp	r5, #0
	beq	.L080AF506
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF506:
	adds	r5, #0x10
	b	.L080AF532
.L080AF50A:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AF530
.L080AF512:
	cmp	r2, #0
	beq	.L080AF522
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF522:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L080AF512
.L080AF530:
	adds	r5, r2, #0
.L080AF532:
	ldr	r6, [sp, #0x90]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AF544
.L080AF53E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AF53E
.L080AF544:
	cmp	r0, #0
	beq	.L080AF54C
	bl	func_080CFAE4
.L080AF54C:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	ldr	r2, [sp, #0x90]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080AF55A:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0xa3
	lsls	r3, r3, #3
	adds	r2, r7, r3
	ldr	r0, [r2]
	adds	r1, r0, #0
	movs	r3, #0
	cmp	r1, #0
	beq	.L080AF574
	ldrh	r3, [r2, #4]
.L080AF574:
	str	r4, [sp, #0x90]
	mov	r0, sp
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L080AF5A8
	cmp	r1, #0
	beq	.L080AF598
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF598:
	ldr	r1, [sp, #0x90]
	ldr	r0, [r1, #4]
	adds	r0, #0x10
	str	r0, [r1, #4]
	b	.L080AF676
	.word	0x02A00000
	.byte	0x00
	.byte	0x05
.L080AF5A8:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x2c]
	ldr	r2, [sp, #0x90]
	ldr	r0, [r2]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x28]
	add	r1, sp, #0x2c
	add	r0, sp, #0x28
	cmp	r4, #1
	bhs	.L080AF5C2
	adds	r0, r1, #0
.L080AF5C2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AF5E0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AF5E4
	mov	r0, sb
	bl	func_080D3378
	b	.L080AF5E4
.L080AF5E0:
	movs	r0, #0
	mov	sb, r0
.L080AF5E4:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r3, [sp, #0x90]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L080AF60A
.L080AF5F2:
	cmp	r3, #0
	beq	.L080AF602
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF602:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L080AF5F2
.L080AF60A:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x2c]
	cmp	r0, #1
	bne	.L080AF626
	cmp	r5, #0
	beq	.L080AF622
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF622:
	adds	r5, #0x10
	b	.L080AF64E
.L080AF626:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AF64C
.L080AF62E:
	cmp	r2, #0
	beq	.L080AF63E
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF63E:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L080AF62E
.L080AF64C:
	adds	r5, r2, #0
.L080AF64E:
	ldr	r6, [sp, #0x90]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AF660
.L080AF65A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AF65A
.L080AF660:
	cmp	r0, #0
	beq	.L080AF668
	bl	func_080CFAE4
.L080AF668:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	ldr	r2, [sp, #0x90]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L080AF676:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	movs	r5, #0xa1
	lsls	r5, r5, #3
	adds	r3, r7, r5
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AF690
	ldrh	r2, [r3, #4]
.L080AF690:
	ldr	r6, [pc, #0x10c]
	adds	r0, r7, r6
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
	movs	r0, #0
	str	r0, [sp, #0x60]
	movs	r1, #0xe1
	lsls	r1, r1, #3
	adds	r1, r7, r1
	str	r1, [sp, #0x80]
	movs	r2, #0
	str	r2, [sp, #0x84]
	movs	r3, #0
	str	r3, [sp, #0x88]
	ldr	r4, [pc, #0xf0]
	adds	r4, r7, r4
	str	r4, [sp, #0x8c]
.L080AF6B6:
	ldr	r5, [sp, #0x80]
	ldr	r1, [r5]
	ldr	r6, [pc, #0xec]
	adds	r0, r7, r6
	ldr	r2, [sp, #0x60]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	subs	r0, #0x18
	strh	r0, [r1, #2]
	ldr	r3, [pc, #0xe0]
	adds	r0, r7, r3
	ldr	r4, [sp, #0x84]
	adds	r0, r0, r4
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080AF6D8
	b	.L080AF9D4
.L080AF6D8:
	ldr	r5, [pc, #0xd4]
	adds	r0, r7, r5
	adds	r6, r0, r2
	ldrb	r0, [r6]
	adds	r5, r4, r7
	cmp	r0, #0
	beq	.L080AF704
	ldr	r1, [pc, #0xcc]
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x60]
	bl	func_080B3428
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r2, #0
	strb	r2, [r6]
.L080AF704:
	ldr	r3, [pc, #0xac]
	adds	r4, r5, r3
	ldr	r0, [r4]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080AF716
	b	.L080AF9A8
.L080AF716:
	ldr	r0, [r4]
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
	ldr	r1, [sp, #0x8c]
	mov	r0, sp
	ldm	r0!, {r4, r5, r6}
	stm	r1!, {r4, r5, r6}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r5, r6}
	stm	r1!, {r5, r6}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r0, [sp, #0x8c]
	ldr	r5, [r0, #8]
	ldr	r1, [pc, #0x60]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r3, [sp, #0x84]
	adds	r2, r3, r0
	ldr	r6, [sp, #0x8c]
	ldr	r0, [r6, #8]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AF76E
	ldrh	r3, [r6, #0xc]
.L080AF76E:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x48]
	adds	r2, r2, r0
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AF7C0
	cmp	r1, #0
	beq	.L080AF798
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF798:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AF88A
	.word	0x00000504
	.word	0x0000071C
	.word	0x000008E1
	.word	0x0000085C
	.word	0x0000091F
	.word	0x000006F4
	.word	0x000008C8
	.word	0x06010000
.L080AF7C0:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x30]
	add	r1, sp, #0x34
	add	r0, sp, #0x30
	cmp	r4, #1
	bhs	.L080AF7D8
	adds	r0, r1, #0
.L080AF7D8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AF7F6
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AF7FA
	mov	r0, sb
	bl	func_080D3378
	b	.L080AF7FA
.L080AF7F6:
	movs	r0, #0
	mov	sb, r0
.L080AF7FA:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080AF822
.L080AF806:
	mov	r5, ip
	cmp	r5, #0
	beq	.L080AF818
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF818:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080AF806
.L080AF822:
	mov	r5, ip
	ldr	r0, [sp, #0x34]
	cmp	r0, #1
	bne	.L080AF83E
	cmp	r5, #0
	beq	.L080AF83A
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF83A:
	adds	r5, #0x10
	b	.L080AF866
.L080AF83E:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AF864
.L080AF846:
	cmp	r2, #0
	beq	.L080AF856
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF856:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080AF846
.L080AF864:
	adds	r5, r2, #0
.L080AF866:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AF876
.L080AF870:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AF870
.L080AF876:
	cmp	r0, #0
	beq	.L080AF87E
	bl	func_080CFAE4
.L080AF87E:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AF88A:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r2, [sp, #0x88]
	adds	r0, r2, r7
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r2, r2, r7
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AF8AA
	ldrh	r3, [r2, #4]
.L080AF8AA:
	adds	r6, r5, #0
	mov	r0, sp
	adds	r1, r4, #0
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AF8E0
	cmp	r1, #0
	beq	.L080AF8D0
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF8D0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AF9A8
	.word	0x0000072C
	.word	0x05000360
.L080AF8E0:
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
	bhs	.L080AF8F8
	adds	r0, r1, #0
.L080AF8F8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AF916
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AF91A
	mov	r0, sb
	bl	func_080D3378
	b	.L080AF91A
.L080AF916:
	movs	r0, #0
	mov	sb, r0
.L080AF91A:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080AF940
.L080AF926:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080AF936
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF936:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080AF926
.L080AF940:
	mov	r5, ip
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080AF95C
	cmp	r5, #0
	beq	.L080AF958
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF958:
	adds	r5, #0x10
	b	.L080AF984
.L080AF95C:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AF982
.L080AF964:
	cmp	r2, #0
	beq	.L080AF974
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AF974:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080AF964
.L080AF982:
	adds	r5, r2, #0
.L080AF984:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AF994
.L080AF98E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AF98E
.L080AF994:
	cmp	r0, #0
	beq	.L080AF99C
	bl	func_080CFAE4
.L080AF99C:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AF9A8:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r2, [sp, #0x88]
	adds	r0, r2, r7
	ldr	r1, [pc, #0x148]
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r3, r2, r7
	adds	r3, r3, r1
	ldr	r0, [r3]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080AF9C8
	ldrh	r2, [r3, #4]
.L080AF9C8:
	ldr	r6, [sp, #0x80]
	ldr	r3, [r6]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
.L080AF9D4:
	ldr	r0, [sp, #0x80]
	adds	r0, #4
	str	r0, [sp, #0x80]
	ldr	r1, [sp, #0x84]
	adds	r1, #4
	str	r1, [sp, #0x84]
	ldr	r2, [sp, #0x88]
	adds	r2, #0x20
	str	r2, [sp, #0x88]
	ldr	r3, [sp, #0x8c]
	adds	r3, #0x20
	str	r3, [sp, #0x8c]
	ldr	r4, [sp, #0x60]
	adds	r4, #1
	str	r4, [sp, #0x60]
	cmp	r4, #4
	bgt	.L080AF9F8
	b	.L080AF6B6
.L080AF9F8:
	movs	r5, #0
	str	r5, [sp, #0x60]
	ldr	r6, [pc, #0x104]
	adds	r6, r7, r6
	str	r6, [sp, #0x70]
	movs	r0, #0
	str	r0, [sp, #0x74]
	movs	r1, #0
	str	r1, [sp, #0x78]
	movs	r2, #0xc8
	lsls	r2, r2, #3
	adds	r2, r7, r2
	str	r2, [sp, #0x7c]
.L080AFA12:
	ldr	r3, [sp, #0x70]
	ldr	r1, [r3]
	ldr	r4, [pc, #0xf0]
	adds	r0, r7, r4
	ldr	r5, [sp, #0x60]
	adds	r0, r0, r5
	ldrb	r0, [r0]
	strh	r0, [r1, #2]
	ldr	r6, [pc, #0xe8]
	adds	r0, r7, r6
	ldr	r1, [sp, #0x74]
	adds	r0, r0, r1
	ldr	r0, [r0]
	subs	r0, #5
	cmp	r0, #1
	bhi	.L080AFA34
	b	.L080AFD2E
.L080AFA34:
	ldr	r2, [pc, #0xd8]
	adds	r0, r7, r2
	adds	r6, r0, r5
	ldrb	r0, [r6]
	adds	r5, r1, r7
	cmp	r0, #0
	beq	.L080AFA62
	movs	r3, #0xc3
	lsls	r3, r3, #3
	adds	r0, r5, r3
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x60]
	bl	func_080B340C
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	movs	r4, #0
	strb	r4, [r6]
.L080AFA62:
	movs	r6, #0xc3
	lsls	r6, r6, #3
	adds	r4, r5, r6
	ldr	r0, [r4]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L080AFA76
	b	.L080AFD00
.L080AFA76:
	ldr	r0, [r4]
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
	ldr	r1, [sp, #0x7c]
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r6, [sp, #0x7c]
	ldr	r5, [r6, #8]
	movs	r1, #0x8c
	lsls	r1, r1, #4
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r3, [sp, #0x74]
	adds	r2, r3, r0
	ldr	r0, [r6, #8]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AFACE
	ldrh	r3, [r6, #0xc]
.L080AFACE:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x40]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AFB18
	cmp	r1, #0
	beq	.L080AFAF8
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFAF8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AFBE2
	.word	0x0000071C
	.word	0x0000062C
	.word	0x000008E1
	.word	0x00000848
	.word	0x0000091A
	.word	0x06010000
.L080AFB18:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x44]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x40]
	add	r1, sp, #0x44
	add	r0, sp, #0x40
	cmp	r4, #1
	bhs	.L080AFB30
	adds	r0, r1, #0
.L080AFB30:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AFB4E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AFB52
	mov	r0, sb
	bl	func_080D3378
	b	.L080AFB52
.L080AFB4E:
	movs	r0, #0
	mov	sb, r0
.L080AFB52:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080AFB7A
.L080AFB5E:
	mov	r4, ip
	cmp	r4, #0
	beq	.L080AFB70
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFB70:
	adds	r2, #0x10
	movs	r5, #0x10
	add	ip, r5
	cmp	r2, r8
	bne	.L080AFB5E
.L080AFB7A:
	mov	r5, ip
	ldr	r0, [sp, #0x44]
	cmp	r0, #1
	bne	.L080AFB96
	cmp	r5, #0
	beq	.L080AFB92
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFB92:
	adds	r5, #0x10
	b	.L080AFBBE
.L080AFB96:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AFBBC
.L080AFB9E:
	cmp	r2, #0
	beq	.L080AFBAE
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFBAE:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080AFB9E
.L080AFBBC:
	adds	r5, r2, #0
.L080AFBBE:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AFBCE
.L080AFBC8:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AFBC8
.L080AFBCE:
	cmp	r0, #0
	beq	.L080AFBD6
	bl	func_080CFAE4
.L080AFBD6:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AFBE2:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r2, [sp, #0x78]
	adds	r0, r2, r7
	movs	r1, #0xca
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r2, r2, r7
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AFC04
	ldrh	r3, [r2, #4]
.L080AFC04:
	adds	r6, r5, #0
	mov	r0, sp
	adds	r1, r4, #0
	ldr	r2, [pc, #0x28]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AFC38
	cmp	r1, #0
	beq	.L080AFC2A
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFC2A:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AFD00
	.word	0x03400000
	.byte	0x00
	.byte	0x05
.L080AFC38:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L080AFC50
	adds	r0, r1, #0
.L080AFC50:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AFC6E
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AFC72
	mov	r0, sb
	bl	func_080D3378
	b	.L080AFC72
.L080AFC6E:
	movs	r0, #0
	mov	sb, r0
.L080AFC72:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080AFC98
.L080AFC7E:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080AFC8E
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFC8E:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080AFC7E
.L080AFC98:
	mov	r5, ip
	ldr	r0, [sp, #0x4c]
	cmp	r0, #1
	bne	.L080AFCB4
	cmp	r5, #0
	beq	.L080AFCB0
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFCB0:
	adds	r5, #0x10
	b	.L080AFCDC
.L080AFCB4:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AFCDA
.L080AFCBC:
	cmp	r2, #0
	beq	.L080AFCCC
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFCCC:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080AFCBC
.L080AFCDA:
	adds	r5, r2, #0
.L080AFCDC:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AFCEC
.L080AFCE6:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AFCE6
.L080AFCEC:
	cmp	r0, #0
	beq	.L080AFCF4
	bl	func_080CFAE4
.L080AFCF4:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AFD00:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r5, r0, #0
	ldr	r2, [sp, #0x78]
	adds	r0, r2, r7
	movs	r1, #0xc8
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r3, r2, r7
	adds	r3, r3, r1
	ldr	r0, [r3]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080AFD22
	ldrh	r2, [r3, #4]
.L080AFD22:
	ldr	r6, [sp, #0x70]
	ldr	r3, [r6]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
.L080AFD2E:
	ldr	r0, [sp, #0x70]
	adds	r0, #4
	str	r0, [sp, #0x70]
	ldr	r1, [sp, #0x74]
	adds	r1, #4
	str	r1, [sp, #0x74]
	ldr	r2, [sp, #0x78]
	adds	r2, #0x20
	str	r2, [sp, #0x78]
	ldr	r3, [sp, #0x7c]
	adds	r3, #0x20
	str	r3, [sp, #0x7c]
	ldr	r4, [sp, #0x60]
	adds	r4, #1
	str	r4, [sp, #0x60]
	cmp	r4, #4
	bgt	.L080AFD52
	b	.L080AFA12
.L080AFD52:
	ldr	r6, [pc, #0x164]
	adds	r5, r7, r6
	ldr	r1, [r5]
	movs	r2, #0x8e
	lsls	r2, r2, #4
	adds	r0, r7, r2
	ldrb	r0, [r0]
	strh	r0, [r1]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	adds	r6, #4
	adds	r3, r7, r6
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AFD7A
	ldrh	r2, [r3, #4]
.L080AFD7A:
	ldr	r3, [r5]
	adds	r0, r4, #0
	bl	func_0805E6E0
	movs	r0, #0
	str	r0, [sp, #0x60]
	movs	r1, #0xa6
	lsls	r1, r1, #3
	adds	r6, r7, r1
	movs	r2, #0xdc
	lsls	r2, r2, #3
	adds	r5, r7, r2
.L080AFD92:
	ldr	r1, [r5]
	ldr	r3, [pc, #0x124]
	adds	r0, r7, r3
	ldr	r4, [sp, #0x60]
	adds	r0, r0, r4
	ldrb	r0, [r0]
	strh	r0, [r1, #2]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r0, [r6]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080AFDB4
	ldrh	r2, [r6, #4]
.L080AFDB4:
	ldm	r5!, {r3}
	adds	r0, r4, #0
	bl	func_0805E6E0
	ldr	r0, [sp, #0x60]
	adds	r0, #1
	str	r0, [sp, #0x60]
	cmp	r0, #4
	ble	.L080AFD92
	movs	r1, #0
	str	r1, [sp, #0x60]
.L080AFDCA:
	ldr	r2, [sp, #0x60]
	lsls	r0, r2, #2
	movs	r3, #0x87
	lsls	r3, r3, #4
	adds	r1, r7, r3
	adds	r1, r1, r0
	ldr	r1, [r1]
	adds	r2, #1
	str	r2, [sp, #0x64]
	str	r0, [sp, #0x68]
	cmp	r1, #2
	bne	.L080AFDE4
	b	.L080B00E8
.L080AFDE4:
	adds	r0, r0, r7
	movs	r5, #0xaa
	lsls	r5, r5, #3
	adds	r0, r0, r5
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x60]
	bl	func_080B33F0
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r4, [sp, #0x68]
	adds	r0, r4, r7
	adds	r0, r0, r5
	ldr	r0, [r0]
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	ldr	r5, [sp, #0x60]
	lsls	r5, r5, #5
	str	r5, [sp, #0x6c]
	adds	r1, r4, r7
	cmp	r0, #0
	blt	.L080AFE1E
	b	.L080B00B4
.L080AFE1E:
	adds	r5, r5, r7
	movs	r6, #0xaf
	lsls	r6, r6, #3
	adds	r4, r5, r6
	movs	r2, #0xaa
	lsls	r2, r2, #3
	adds	r0, r1, r2
	ldr	r0, [r0]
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
	ldm	r0!, {r1, r3, r6}
	stm	r4!, {r1, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r4!, {r2, r3, r6}
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	movs	r3, #0xb0
	lsls	r3, r3, #3
	adds	r5, r5, r3
	ldr	r6, [r5]
	mov	r8, r6
	ldr	r1, [pc, #0x50]
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r3, [sp, #0x68]
	adds	r2, r3, r0
	ldr	r0, [r5]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AFE86
	ldrh	r3, [r5, #4]
.L080AFE86:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	mov	r0, sp
	mov	r1, r8
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AFEC8
	cmp	r1, #0
	beq	.L080AFEB0
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFEB0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080AFF98
	.word	0x0000052C
	.word	0x000008E1
	.word	0x000008B8
	.word	0x06010000
.L080AFEC8:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x54]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x50]
	add	r1, sp, #0x54
	add	r0, sp, #0x50
	cmp	r4, #1
	bhs	.L080AFEE0
	adds	r0, r1, #0
.L080AFEE0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080AFEFE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080AFF02
	mov	r0, sb
	bl	func_080D3378
	b	.L080AFF02
.L080AFEFE:
	movs	r0, #0
	mov	sb, r0
.L080AFF02:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r2, [r6]
	mov	ip, r5
	ldr	r4, [sp, #0x60]
	adds	r4, #1
	str	r4, [sp, #0x64]
	cmp	r2, r8
	beq	.L080AFF30
.L080AFF14:
	mov	r5, ip
	cmp	r5, #0
	beq	.L080AFF26
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFF26:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080AFF14
.L080AFF30:
	mov	r5, ip
	ldr	r0, [sp, #0x54]
	cmp	r0, #1
	bne	.L080AFF4C
	cmp	r5, #0
	beq	.L080AFF48
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFF48:
	adds	r5, #0x10
	b	.L080AFF74
.L080AFF4C:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080AFF72
.L080AFF54:
	cmp	r2, #0
	beq	.L080AFF64
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFF64:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080AFF54
.L080AFF72:
	adds	r5, r2, #0
.L080AFF74:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080AFF84
.L080AFF7E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080AFF7E
.L080AFF84:
	cmp	r0, #0
	beq	.L080AFF8C
	bl	func_080CFAE4
.L080AFF8C:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080AFF98:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r2, [sp, #0x6c]
	adds	r0, r2, r7
	movs	r1, #0xb1
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r2, r2, r7
	adds	r2, r2, r1
	ldr	r0, [r2]
	movs	r3, #0
	cmp	r0, #0
	beq	.L080AFFBA
	ldrh	r3, [r2, #4]
.L080AFFBA:
	adds	r6, r5, #0
	mov	r0, sp
	adds	r1, r4, #0
	ldr	r2, [pc, #0x24]
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080AFFEC
	cmp	r1, #0
	beq	.L080AFFE0
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080AFFE0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080B00B4
	.word	0x05000320
.L080AFFEC:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x5c]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x58]
	add	r1, sp, #0x5c
	add	r0, sp, #0x58
	cmp	r4, #1
	bhs	.L080B0004
	adds	r0, r1, #0
.L080B0004:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080B0022
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080B0026
	mov	r0, sb
	bl	func_080D3378
	b	.L080B0026
.L080B0022:
	movs	r0, #0
	mov	sb, r0
.L080B0026:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080B004C
.L080B0032:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080B0042
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B0042:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080B0032
.L080B004C:
	mov	r5, ip
	ldr	r0, [sp, #0x5c]
	cmp	r0, #1
	bne	.L080B0068
	cmp	r5, #0
	beq	.L080B0064
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B0064:
	adds	r5, #0x10
	b	.L080B0090
.L080B0068:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080B008E
.L080B0070:
	cmp	r2, #0
	beq	.L080B0080
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080B0080:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080B0070
.L080B008E:
	adds	r5, r2, #0
.L080B0090:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080B00A0
.L080B009A:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080B009A
.L080B00A0:
	cmp	r0, #0
	beq	.L080B00A8
	bl	func_080CFAE4
.L080B00A8:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080B00B4:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r6, r0, #0
	ldr	r2, [sp, #0x6c]
	adds	r0, r2, r7
	movs	r1, #0xaf
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r4, [r0]
	adds	r5, r2, r7
	adds	r5, r5, r1
	ldr	r0, [r5]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080B00D6
	ldrh	r2, [r5, #4]
.L080B00D6:
	ldr	r3, [sp, #0x68]
	adds	r0, r3, r7
	ldr	r5, [pc, #0x58]
	adds	r0, r0, r5
	ldr	r3, [r0]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0805E6E0
.L080B00E8:
	ldr	r6, [sp, #0x64]
	str	r6, [sp, #0x60]
	cmp	r6, #4
	bgt	.L080B00F2
	b	.L080AFDCA
.L080B00F2:
	ldr	r1, [pc, #0x44]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080B0122
	adds	r0, r7, #0
	bl	func_08008928
	adds	r4, r0, #0
	ldr	r2, [pc, #0x34]
	adds	r3, r7, r2
	ldr	r0, [r3]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080B0114
	ldrh	r2, [r3, #4]
.L080B0114:
	movs	r3, #0xfd
	lsls	r3, r3, #3
	adds	r0, r7, r3
	ldr	r3, [r0]
	adds	r0, r4, #0
	bl	func_0805E6E0
.L080B0122:
	add	sp, #0x98
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000564
	.word	0x0000092B
	.word	0x000007EC
	.size func_080AF24C, .-func_080AF24C
