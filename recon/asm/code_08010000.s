@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08010000 - 0x08020000
@  file offset: 0x010000 - 0x020000
@  functions : 300
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_08010004  @ ROM 0x010004  (40 bytes, 20 ins)  [Stan: func_08010024 @ 08010024]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010004
	.type func_08010004, %function
func_08010004:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	adds	r5, r3, #4
	ldr	r0, [r3]
	adds	r0, #4
	adds	r0, r3, r0
	adds	r2, r0, #0
	adds	r1, r5, #0
	ldr	r4, [r3]
	cmp	r1, r2
	beq	.L08010020
.L0801001A:
	adds	r1, #1
	cmp	r1, r2
	bne	.L0801001A
.L08010020:
	subs	r0, r0, r5
	subs	r0, r4, r0
	str	r0, [r3]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08010004, .-func_08010004

@ ------------------------------------------------------------
@ func_0801002C  @ ROM 0x01002C  (164 bytes, 74 ins)  [Stan: func_0801004C @ 0801004C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801002C
	.type func_0801002C, %function
func_0801002C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	adds	r7, r0, #0
	adds	r5, r1, #0
	mov	r0, sp
	bl	func_08008988
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #0xd9
	lsls	r2, r2, #2
	adds	r0, r5, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08010050
	add	r4, sp, #8
	str	r1, [sp, #8]
	b	.L08010056
.L08010050:
	add	r4, sp, #8
	movs	r0, #1
	str	r0, [sp, #8]
.L08010056:
	movs	r0, #8
	bl	func_080005D4
	ldr	r1, [r5, #4]
	adds	r2, r4, #0
	bl	func_08011DA4
	adds	r5, r0, #0
	ldr	r1, [sp, #4]
	adds	r6, r4, #0
	cmp	r5, r1
	beq	.L0801007E
	cmp	r1, #0
	beq	.L0801007E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801007E:
	str	r5, [sp, #4]
	ldr	r0, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #4]
	str	r0, [sp, #8]
	adds	r0, r6, #0
	bl	func_0800082C
	str	r4, [sp, #8]
	add	r0, sp, #0x14
	str	r6, [sp, #0x14]
	str	r4, [r0, #4]
	str	r4, [r6]
	str	r4, [r7]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080100AC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080100AC:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080100BE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080100BE:
	mov	r0, sp
	movs	r1, #2
	bl	func_08008A70
	adds	r0, r7, #0
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x68004802
	.word	0x18404902
	.word	0x00004770
	.word	0x0300040C
	.word	0x00000524
	.word	0x68004802
	.word	0x18404902
	.word	0x00004770
	.word	0x0300040C
	.word	0x000004DC
	.word	0x68004802
	.word	0x008921DE
	.word	0x47701840
	.word	0x0300040C
	.word	0x68004802
	.word	0x008921DB
	.word	0x47701840
	.word	0x0300040C
	.word	0x68004802
	.word	0x008921DA
	.word	0x47701840
	.word	0x0300040C
	.word	0x47702019
	.word	0x68004801
	.word	0x47703008
	.word	0x0300040C
	.size func_0801002C, .-func_0801002C

@ ------------------------------------------------------------
@ func_08010138  @ ROM 0x010138  (64 bytes, 28 ins)  [Stan: func_08010158 @ 08010158]
@   refs: 0x080E5038
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010138
	.type func_08010138, %function
func_08010138:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r4]
	ldr	r1, [pc, #0x38]
	movs	r0, #0
	str	r0, [r1]
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080D761C
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_0803EB3C
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L0801016A
	movs	r1, #3
	bl	func_080D3C38
.L0801016A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5038
	.word	0x0300040C
	.word	0x4647B5F0
	.word	0x1C06B480
	.word	0x482A4688
	.word	0x68096030
	.word	0x46402400
	.word	0x60716004
	.word	0x30081C30
	.word	0xF96CF02F
	.word	0x008921D9
	.word	0x70041870
	.word	0x008020DB
	.word	0x700C1831
	.word	0x6048201D
	.word	0x008921DD
	.word	0x78111872
	.word	0x4008383D
	.word	0x43082106
	.word	0x88117010
	.word	0x4008481B
	.word	0x21DE8010
	.word	0x18700089
	.word	0x31146004
	.word	0x60041870
	.word	0x00C9219A
	.word	0x60041870
	.word	0x18344815
	.word	0x27012505
	.word	0x1C20427F
	.word	0xFB7AF0C3
	.word	0x3D01340C
	.word	0xD1F842BD
	.word	0x18744910
	.word	0x27012503
	.word	0x1C20427F
	.word	0xFB3CF0C3
	.word	0x3D01340C
	.word	0xD1F842BD
	.word	0x6006480B
	.word	0x68084641
	.word	0xD0022800
	.word	0xF0C32103
	.word	0x1C30FD09
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.word	0x080E5038
	.word	0xFFFFF81F
	.word	0x000004DC
	.word	0x00000524
	.word	0x0300040C
	.word	0x4647B5F0
	.word	0xB081B480
	.word	0x1C0D1C07
	.word	0x46981C16
	.word	0x482D9C07
	.word	0x482D6038
	.word	0xF9B8F7F0
	.word	0x1C299400
	.word	0x46431C32
	.word	0xF864F000
	.word	0x60791C01
	.word	0x30081C38
	.word	0xF8FEF02F
	.word	0x008020D9
	.word	0x23001839
	.word	0x70082001
	.word	0x008020DA
	.word	0x20AB1839
	.word	0x20DB6008
	.word	0x18390080
	.word	0x201D700B
	.word	0x21DD6048
	.word	0x187A0089
	.word	0x383D7811
	.word	0x21064008
	.word	0x70104308
	.word	0x48198811
	.word	0x80104008
	.word	0x008921DE
	.word	0x60031878
	.word	0x18783114
	.word	0x219A6003
	.word	0x187800C9
	.word	0x48136003
	.word	0x2505183C
	.word	0x42762601
	.word	0xF0C31C20
	.word	0x340CFB05
	.word	0x42B53D01
	.word	0x490ED1F8
	.word	0x2503187C
	.word	0x42762601
	.word	0xF0C31C20
	.word	0x340CFAC7
	.word	0x42B53D01
	.word	0x4809D1F8
	.word	0x1C386007
	.word	0xBC08B001
	.word	0xBCF04698
	.word	0x4708BC02
	.word	0x080E5038
	.word	0x000034F4
	.word	0xFFFFF81F
	.word	0x000004DC
	.word	0x00000524
	.word	0x0300040C
	.size func_08010138, .-func_08010138

@ ------------------------------------------------------------
@ func_08010328  @ ROM 0x010328  (14 bytes, 6 ins)  [Stan: func_08010348 @ 08010348]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010328
	.type func_08010328, %function
func_08010328:
	push	{lr}
.L0801032A:
	bl	func_080D099C
	cmp	r0, #0
	beq	.L0801032A
	pop	{r1}
	bx	r1
	.size func_08010328, .-func_08010328

@ ------------------------------------------------------------
@ func_08010338  @ ROM 0x010338  (2798 bytes, 1228 ins)  [Stan: func_08010358 @ 08010358]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010338
	.type func_08010338, %function
func_08010338:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xa8
	str	r0, [sp, #0x48]
	mov	sl, r2
	add	r0, sp, #0xc
	mov	sb, r0
	strb	r3, [r0]
	ldr	r7, [sp, #0xc8]
	ldr	r3, [sp, #0x48]
	ldrb	r2, [r3]
	movs	r3, #2
	rsbs	r3, r3, #0
	adds	r0, r3, #0
	ands	r0, r2
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	subs	r2, #2
	ands	r0, r2
	subs	r2, #4
	ands	r0, r2
	subs	r2, #8
	ands	r0, r2
	ldr	r2, [sp, #0x48]
	strb	r0, [r2]
	ldr	r0, [r2]
	ldr	r2, [pc, #0x258]
	ands	r0, r2
	ldr	r2, [sp, #0x48]
	str	r0, [r2]
	ldrh	r2, [r2, #2]
	ldr	r0, [pc, #0x254]
	ands	r0, r2
	ldr	r2, [sp, #0x48]
	strh	r0, [r2, #2]
	ldrb	r2, [r2, #3]
	movs	r0, #0x7f
	rsbs	r0, r0, #0
	ands	r0, r2
	movs	r2, #0x7f
	ands	r0, r2
	ldr	r2, [sp, #0x48]
	strb	r0, [r2, #3]
	ldrb	r0, [r2, #4]
	ands	r3, r0
	strb	r3, [r2, #4]
	movs	r0, #0x1d
	str	r0, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	movs	r3, #1
	mov	r8, r3
	subs	r3, #5
	ands	r3, r4
	movs	r2, #4
	subs	r0, #0x9a
	ands	r3, r0
	orrs	r3, r2
	add	r4, sp, #8
	adds	r0, #0x5d
	ands	r0, r6
	movs	r2, #6
	orrs	r0, r2
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x214]
	ands	r2, r6
	orrs	r2, r0
	movs	r6, #0
	ldr	r0, [pc, #0x210]
	ands	r2, r0
	mov	r0, r8
	strb	r0, [r4]
	strb	r3, [r4, #1]
	strh	r2, [r4, #2]
	ldr	r2, [sp, #0x48]
	adds	r2, #8
	ldr	r3, [sp, #0x48]
	str	r5, [r3, #8]
	str	r5, [r2, #4]
	ldr	r0, [sp, #8]
	str	r0, [r2, #8]
	adds	r0, r3, #0
	adds	r0, #0x14
	bl	func_08009A50
	ldr	r1, [sp, #0x48]
	ldr	r2, [pc, #0x1f0]
	adds	r0, r1, r2
	bl	func_0809A5C4
	ldr	r3, [sp, #0x48]
	ldr	r1, [pc, #0x1e8]
	adds	r0, r3, r1
	mov	r1, sl
	mov	r2, sb
	bl	func_0800E334
	ldr	r2, [sp, #0x48]
	ldr	r3, [pc, #0x1e0]
	adds	r0, r2, r3
	adds	r1, r7, #0
	bl	func_0809B40C
	ldr	r7, [sp, #0x48]
	movs	r1, #0xe5
	lsls	r1, r1, #5
	adds	r0, r7, r1
	bl	func_0800FF6C
	ldr	r2, [pc, #0x1cc]
	adds	r1, r7, r2
	movs	r4, #0x8d
	lsls	r4, r4, #2
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x1c8]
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
	ldr	r3, [pc, #0x1a4]
	adds	r0, r7, r3
	bl	func_0809E920
	ldr	r1, [pc, #0x1a0]
	adds	r0, r7, r1
	bl	func_0809C0F4
	bl	func_08010328
	ldr	r3, [pc, #0x198]
	adds	r2, r7, r3
	str	r0, [r2]
	str	r5, [r2, #4]
	ldr	r1, [pc, #0x194]
	adds	r0, r7, r1
	strb	r6, [r0]
	adds	r3, #0x24
	adds	r0, r7, r3
	strb	r6, [r0]
	adds	r1, #0x20
	adds	r0, r7, r1
	strb	r6, [r0]
	str	r5, [sp, #0x10]
	subs	r3, #0x1c
	adds	r0, r7, r3
	movs	r1, #8
	add	r4, sp, #0x14
	ldr	r6, [pc, #0x17c]
	adds	r5, r7, r6
	ldr	r3, [pc, #0x17c]
	adds	r6, r7, r3
	add	r7, sp, #0x18
	mov	r3, sp
	adds	r3, #0x20
	str	r3, [sp, #0x8c]
	adds	r3, #8
	str	r3, [sp, #0x90]
	adds	r3, #8
	str	r3, [sp, #0x94]
	adds	r3, #8
	str	r3, [sp, #0x98]
	adds	r3, #8
	str	r3, [sp, #0x9c]
	movs	r3, #0
.L080104A8:
	strb	r3, [r0]
	subs	r1, #1
	adds	r0, #1
	cmp	r1, #0
	bgt	.L080104A8
	movs	r0, #0
	str	r0, [sp, #0x14]
	adds	r0, r2, #0
	adds	r0, #0x10
	movs	r1, #4
	ldr	r2, [r4]
.L080104BE:
	strb	r2, [r0]
	subs	r1, #1
	adds	r0, #1
	cmp	r1, #0
	bgt	.L080104BE
	ldr	r1, [sp, #0x48]
	ldr	r2, [pc, #0x140]
	adds	r0, r1, r2
	bl	func_080114D8
	ldr	r3, [sp, #0x48]
	ldr	r1, [pc, #0x138]
	adds	r0, r3, r1
	bl	func_0809A2E4
	ldr	r3, [sp, #0x48]
	ldr	r0, [pc, #0x134]
	adds	r2, r3, r0
	ldrb	r0, [r5]
	movs	r1, #3
	orrs	r0, r1
	strb	r0, [r5]
	ldr	r0, [r2, #0x2c]
	ldr	r1, [pc, #0x128]
	ands	r0, r1
	str	r0, [r2, #0x2c]
	ldrb	r1, [r6]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x11
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x10
	ands	r0, r1
	subs	r1, #0x20
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r6]
	ldr	r1, [pc, #0x10c]
	adds	r0, r3, r1
	movs	r1, #9
	movs	r2, #0
	movs	r3, #1
	rsbs	r3, r3, #0
.L0801051A:
	strb	r2, [r0]
	strh	r2, [r0, #2]
	adds	r0, #4
	subs	r1, #1
	cmp	r1, r3
	bne	.L0801051A
	ldr	r2, [sp, #0x48]
	ldr	r3, [pc, #0xf4]
	adds	r0, r2, r3
	bl	func_080114F0
	ldr	r6, [sp, #0x48]
	movs	r1, #0xb2
	lsls	r1, r1, #6
	adds	r0, r6, r1
	bl	func_0809C7B0
	ldr	r2, [pc, #0xe4]
	adds	r0, r6, r2
	bl	func_0809C8C4
	movs	r3, #0xd2
	lsls	r3, r3, #6
	adds	r0, r6, r3
	bl	func_0809BB7C
	ldr	r0, [pc, #0xd8]
	adds	r2, r6, r0
	movs	r3, #2
	movs	r5, #0x10
	rsbs	r5, r5, #0
	movs	r4, #1
	rsbs	r4, r4, #0
.L0801055C:
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	strb	r0, [r2]
	adds	r2, #0x10
	subs	r3, #1
	cmp	r3, r4
	bne	.L0801055C
	ldr	r1, [sp, #0x48]
	ldr	r2, [pc, #0xbc]
	adds	r0, r1, r2
	movs	r1, #0
	strb	r1, [r0]
	ldr	r3, [sp, #0x48]
	ldr	r6, [pc, #0xb4]
	adds	r0, r3, r6
	strb	r1, [r0]
	ldr	r1, [pc, #0xb4]
	adds	r0, r3, r1
	bl	func_080A1480
	ldr	r2, [sp, #0x48]
	ldr	r3, [pc, #0xac]
	adds	r0, r2, r3
	bl	func_0809BF1C
	ldr	r6, [sp, #0x48]
	ldr	r1, [pc, #0xa8]
	adds	r0, r6, r1
	bl	func_0809BA20
	ldr	r2, [pc, #0x4c]
	adds	r0, r6, r2
	movs	r1, #0x32
	bl	func_0809ACE0
	movs	r0, #0
	ldr	r3, [pc, #0x98]
	adds	r6, r6, r3
	mov	r8, r6
	str	r7, [sp, #0x4c]
.L080105AE:
	movs	r6, #0
	str	r6, [sp, #0x50]
	adds	r0, #1
	str	r0, [sp, #0x80]
.L080105B6:
	movs	r7, #1
	cmp	r7, #0
	beq	.L08010644
	bl	func_080D099C
	movs	r1, #0x2a
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x18
	b	.L08010656
	.word	0xFFFC1FFF
	.word	0xFFFFFE03
	.word	0xFFFFFF00
	.word	0xFFFFF81F
	.word	0x00001AA8
	.word	0x00001BD8
	.word	0x00001C70
	.word	0x00001CCC
	.word	0xFFFFFC00
	.word	0x00001CD4
	.word	0x0000214C
	.word	0x000021CC
	.word	0x000021E0
	.word	0x00002C48
	.word	0x00002C4A
	.word	0x00002210
	.word	0x00002214
	.word	0x00002C1C
	.word	0xFFF80003
	.word	0x00002C4C
	.word	0x00002C74
	.word	0x00002E58
	.word	0x00003494
	.word	0x000034C4
	.word	0x000034C5
	.word	0x000034C8
	.word	0x000034D8
	.word	0x000034DC
	.word	0x000009DC
.L08010644:
	bl	func_080D099C
	movs	r1, #0x2b
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x19
.L08010656:
	bl	func_080D0706
	adds	r7, r0, #0
	movs	r1, #0x2b
	adds	r0, r7, #0
	muls	r0, r1, r0
	mov	sb, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, r8
	mov	sl, r0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010710
	movs	r2, #1
	cmp	r2, #0
	beq	.L080106B8
	adds	r5, r6, #1
	mov	r3, sb
	adds	r0, r5, r3
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010710
	adds	r0, r7, #1
	movs	r1, #0x2b
	adds	r4, r0, #0
	muls	r4, r1, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010710
	adds	r0, r5, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010710
.L080106B8:
	mov	r2, sl
	ldr	r0, [r2]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010710
	movs	r3, #1
	cmp	r3, #0
	beq	.L08010706
	adds	r2, r6, #1
	mov	r1, sb
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010710
	adds	r0, r7, #1
	movs	r3, #0x2b
	adds	r1, r0, #0
	muls	r1, r3, r1
	adds	r0, r6, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010710
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010710
.L08010706:
	ldr	r0, [sp, #0x4c]
	str	r6, [r0]
	str	r7, [r0, #4]
	movs	r0, #1
	b	.L0801071E
.L08010710:
	ldr	r1, [sp, #0x50]
	adds	r1, #1
	str	r1, [sp, #0x50]
	cmp	r1, #0x63
	bhi	.L0801071C
	b	.L080105B6
.L0801071C:
	movs	r0, #0
.L0801071E:
	cmp	r0, #0
	beq	.L08010782
	ldr	r0, [sp, #0x18]
	ldr	r2, [sp, #0x4c]
	ldr	r1, [r2, #4]
	movs	r3, #0x2b
	muls	r1, r3, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x1f
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x18]
	adds	r0, #1
	ldr	r6, [sp, #0x4c]
	ldr	r1, [r6, #4]
	movs	r7, #0x2b
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x20
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x18]
	ldr	r1, [r6, #4]
	adds	r1, #1
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x21
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x18]
	adds	r0, #1
	ldr	r1, [r6, #4]
	adds	r1, #1
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x22
	movs	r2, #8
	bl	func_0800A13C
.L08010782:
	ldr	r0, [sp, #0x80]
	cmp	r0, #9
	bhi	.L0801078A
	b	.L080105AE
.L0801078A:
	movs	r0, #0
	ldr	r1, [sp, #0x48]
	ldr	r2, [pc, #0x2c]
	adds	r1, r1, r2
	mov	r8, r1
	ldr	r3, [sp, #0x8c]
	str	r3, [sp, #0x54]
.L08010798:
	movs	r6, #0
	str	r6, [sp, #0x58]
	adds	r0, #1
	str	r0, [sp, #0x88]
.L080107A0:
	movs	r7, #1
	cmp	r7, #0
	beq	.L080107C0
	bl	func_080D099C
	movs	r1, #0x2a
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x18
	b	.L080107D2
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L080107C0:
	bl	func_080D099C
	movs	r1, #0x2b
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x19
.L080107D2:
	bl	func_080D0706
	adds	r7, r0, #0
	movs	r1, #0x2b
	adds	r0, r7, #0
	muls	r0, r1, r0
	mov	sb, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, r8
	mov	sl, r0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801088C
	movs	r2, #1
	cmp	r2, #0
	beq	.L08010834
	adds	r5, r6, #1
	mov	r3, sb
	adds	r0, r5, r3
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801088C
	adds	r0, r7, #1
	movs	r1, #0x2b
	adds	r4, r0, #0
	muls	r4, r1, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801088C
	adds	r0, r5, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801088C
.L08010834:
	mov	r2, sl
	ldr	r0, [r2]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0801088C
	movs	r3, #1
	cmp	r3, #0
	beq	.L08010882
	adds	r2, r6, #1
	mov	r1, sb
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0801088C
	adds	r0, r7, #1
	movs	r3, #0x2b
	adds	r1, r0, #0
	muls	r1, r3, r1
	adds	r0, r6, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0801088C
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0801088C
.L08010882:
	ldr	r0, [sp, #0x54]
	str	r6, [r0]
	str	r7, [r0, #4]
	movs	r0, #1
	b	.L08010898
.L0801088C:
	ldr	r1, [sp, #0x58]
	adds	r1, #1
	str	r1, [sp, #0x58]
	cmp	r1, #0x63
	bls	.L080107A0
	movs	r0, #0
.L08010898:
	cmp	r0, #0
	beq	.L080108FC
	ldr	r0, [sp, #0x20]
	ldr	r2, [sp, #0x54]
	ldr	r1, [r2, #4]
	movs	r3, #0x2b
	muls	r1, r3, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x23
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x20]
	adds	r0, #1
	ldr	r6, [sp, #0x54]
	ldr	r1, [r6, #4]
	movs	r7, #0x2b
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x24
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x20]
	ldr	r1, [r6, #4]
	adds	r1, #1
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x25
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x20]
	adds	r0, #1
	ldr	r1, [r6, #4]
	adds	r1, #1
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x26
	movs	r2, #8
	bl	func_0800A13C
.L080108FC:
	ldr	r0, [sp, #0x88]
	cmp	r0, #4
	bhi	.L08010904
	b	.L08010798
.L08010904:
	movs	r0, #0
	ldr	r1, [sp, #0x48]
	ldr	r2, [pc, #0x28]
	adds	r1, r1, r2
	mov	r8, r1
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #0x5c]
.L08010912:
	movs	r6, #0
	str	r6, [sp, #0x60]
	adds	r0, #1
	str	r0, [sp, #0xa4]
.L0801091A:
	movs	r7, #1
	cmp	r7, #0
	beq	.L08010938
	bl	func_080D099C
	movs	r1, #0x2a
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x18
	b	.L0801094A
	.word	0x000009DC
.L08010938:
	bl	func_080D099C
	movs	r1, #0x2b
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x19
.L0801094A:
	bl	func_080D0706
	adds	r7, r0, #0
	movs	r1, #0x2b
	adds	r0, r7, #0
	muls	r0, r1, r0
	mov	sb, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, r8
	mov	sl, r0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010A04
	movs	r2, #1
	cmp	r2, #0
	beq	.L080109AC
	adds	r5, r6, #1
	mov	r3, sb
	adds	r0, r5, r3
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010A04
	adds	r0, r7, #1
	movs	r1, #0x2b
	adds	r4, r0, #0
	muls	r4, r1, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010A04
	adds	r0, r5, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010A04
.L080109AC:
	mov	r2, sl
	ldr	r0, [r2]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010A04
	movs	r3, #1
	cmp	r3, #0
	beq	.L080109FA
	adds	r2, r6, #1
	mov	r1, sb
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010A04
	adds	r0, r7, #1
	movs	r3, #0x2b
	adds	r1, r0, #0
	muls	r1, r3, r1
	adds	r0, r6, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010A04
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010A04
.L080109FA:
	ldr	r0, [sp, #0x5c]
	str	r6, [r0]
	str	r7, [r0, #4]
	movs	r0, #1
	b	.L08010A10
.L08010A04:
	ldr	r1, [sp, #0x60]
	adds	r1, #1
	str	r1, [sp, #0x60]
	cmp	r1, #0x63
	bls	.L0801091A
	movs	r0, #0
.L08010A10:
	cmp	r0, #0
	beq	.L08010A74
	ldr	r0, [sp, #0x28]
	ldr	r2, [sp, #0x5c]
	ldr	r1, [r2, #4]
	movs	r3, #0x2b
	muls	r1, r3, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x1b
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x28]
	adds	r0, #1
	ldr	r6, [sp, #0x5c]
	ldr	r1, [r6, #4]
	movs	r7, #0x2b
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x1c
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x28]
	ldr	r1, [r6, #4]
	adds	r1, #1
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x1d
	movs	r2, #8
	bl	func_0800A13C
	ldr	r0, [sp, #0x28]
	adds	r0, #1
	ldr	r1, [r6, #4]
	adds	r1, #1
	muls	r1, r7, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x1e
	movs	r2, #8
	bl	func_0800A13C
.L08010A74:
	ldr	r0, [sp, #0xa4]
	cmp	r0, #9
	bhi	.L08010A7C
	b	.L08010912
.L08010A7C:
	movs	r1, #0
	ldr	r0, [sp, #0x48]
	ldr	r2, [pc, #0x28]
	adds	r0, r0, r2
	mov	r8, r0
	ldr	r3, [sp, #0x94]
	str	r3, [sp, #0x64]
.L08010A8A:
	movs	r6, #0
	str	r6, [sp, #0x68]
	adds	r1, #1
	str	r1, [sp, #0x7c]
.L08010A92:
	movs	r7, #0
	cmp	r7, #0
	beq	.L08010AB0
	bl	func_080D099C
	movs	r1, #0x2a
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x18
	b	.L08010AC2
	.word	0x000009DC
.L08010AB0:
	bl	func_080D099C
	movs	r1, #0x2b
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x19
.L08010AC2:
	bl	func_080D0706
	adds	r7, r0, #0
	movs	r1, #0x2b
	adds	r0, r7, #0
	muls	r0, r1, r0
	mov	sb, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, r8
	mov	sl, r0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010B7C
	movs	r2, #0
	cmp	r2, #0
	beq	.L08010B24
	adds	r5, r6, #1
	mov	r3, sb
	adds	r0, r5, r3
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010B7C
	adds	r0, r7, #1
	movs	r1, #0x2b
	adds	r4, r0, #0
	muls	r4, r1, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010B7C
	adds	r0, r5, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010B7C
.L08010B24:
	mov	r2, sl
	ldr	r0, [r2]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010B7C
	movs	r3, #0
	cmp	r3, #0
	beq	.L08010B72
	adds	r2, r6, #1
	mov	r1, sb
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010B7C
	adds	r0, r7, #1
	movs	r3, #0x2b
	adds	r1, r0, #0
	muls	r1, r3, r1
	adds	r0, r6, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010B7C
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010B7C
.L08010B72:
	ldr	r0, [sp, #0x64]
	str	r6, [r0]
	str	r7, [r0, #4]
	movs	r0, #1
	b	.L08010B88
.L08010B7C:
	ldr	r1, [sp, #0x68]
	adds	r1, #1
	str	r1, [sp, #0x68]
	cmp	r1, #0x63
	bls	.L08010A92
	movs	r0, #0
.L08010B88:
	cmp	r0, #0
	beq	.L08010BA4
	ldr	r0, [sp, #0x30]
	ldr	r3, [sp, #0x94]
	ldr	r2, [r3, #4]
	movs	r1, #0x2b
	muls	r1, r2, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x15
	movs	r2, #8
	bl	func_0800A13C
.L08010BA4:
	ldr	r1, [sp, #0x7c]
	ldr	r0, [pc, #0x38]
	cmp	r1, r0
	bhi	.L08010BAE
	b	.L08010A8A
.L08010BAE:
	movs	r0, #0
	ldr	r6, [sp, #0x48]
	ldr	r7, [pc, #0x30]
	adds	r6, r6, r7
	mov	r8, r6
	ldr	r1, [sp, #0x98]
	str	r1, [sp, #0x6c]
.L08010BBC:
	movs	r2, #0
	str	r2, [sp, #0x70]
	adds	r0, #1
	str	r0, [sp, #0x84]
.L08010BC4:
	movs	r3, #0
	cmp	r3, #0
	beq	.L08010BE8
	bl	func_080D099C
	movs	r1, #0x2a
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x18
	b	.L08010BFA
	.word	0x012B0000
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L08010BE8:
	bl	func_080D099C
	movs	r1, #0x2b
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x19
.L08010BFA:
	bl	func_080D0706
	adds	r7, r0, #0
	movs	r1, #0x2b
	adds	r0, r7, #0
	muls	r0, r1, r0
	mov	sb, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, r8
	mov	sl, r0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010CB4
	movs	r2, #0
	cmp	r2, #0
	beq	.L08010C5C
	adds	r5, r6, #1
	mov	r3, sb
	adds	r0, r5, r3
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010CB4
	adds	r0, r7, #1
	movs	r1, #0x2b
	adds	r4, r0, #0
	muls	r4, r1, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010CB4
	adds	r0, r5, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010CB4
.L08010C5C:
	mov	r2, sl
	ldr	r0, [r2]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010CB4
	movs	r3, #0
	cmp	r3, #0
	beq	.L08010CAA
	adds	r2, r6, #1
	mov	r1, sb
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010CB4
	adds	r0, r7, #1
	movs	r3, #0x2b
	adds	r1, r0, #0
	muls	r1, r3, r1
	adds	r0, r6, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010CB4
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010CB4
.L08010CAA:
	ldr	r0, [sp, #0x6c]
	str	r6, [r0]
	str	r7, [r0, #4]
	movs	r0, #1
	b	.L08010CC0
.L08010CB4:
	ldr	r1, [sp, #0x70]
	adds	r1, #1
	str	r1, [sp, #0x70]
	cmp	r1, #0x63
	bls	.L08010BC4
	movs	r0, #0
.L08010CC0:
	cmp	r0, #0
	beq	.L08010CDC
	ldr	r0, [sp, #0x38]
	ldr	r3, [sp, #0x98]
	ldr	r2, [r3, #4]
	movs	r1, #0x2b
	muls	r1, r2, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x16
	movs	r2, #8
	bl	func_0800A13C
.L08010CDC:
	ldr	r0, [sp, #0x84]
	cmp	r0, #0x31
	bhi	.L08010CE4
	b	.L08010BBC
.L08010CE4:
	movs	r0, #0
	ldr	r6, [sp, #0x48]
	ldr	r7, [pc, #0x28]
	adds	r6, r6, r7
	mov	r8, r6
	ldr	r1, [sp, #0x9c]
	str	r1, [sp, #0x74]
.L08010CF2:
	movs	r2, #0
	str	r2, [sp, #0x78]
	adds	r0, #1
	str	r0, [sp, #0xa0]
.L08010CFA:
	movs	r3, #0
	cmp	r3, #0
	beq	.L08010D18
	bl	func_080D099C
	movs	r1, #0x2a
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x18
	b	.L08010D2A
	.word	0x000009DC
.L08010D18:
	bl	func_080D099C
	movs	r1, #0x2b
	bl	func_080D0706
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0x19
.L08010D2A:
	bl	func_080D0706
	adds	r7, r0, #0
	movs	r1, #0x2b
	adds	r0, r7, #0
	muls	r0, r1, r0
	mov	sb, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, r8
	mov	sl, r0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010DE4
	movs	r2, #0
	cmp	r2, #0
	beq	.L08010D8C
	adds	r5, r6, #1
	mov	r3, sb
	adds	r0, r5, r3
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010DE4
	adds	r0, r7, #1
	movs	r1, #0x2b
	adds	r4, r0, #0
	muls	r4, r1, r4
	adds	r0, r6, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010DE4
	adds	r0, r5, r4
	lsls	r0, r0, #2
	add	r0, r8
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08010DE4
.L08010D8C:
	mov	r2, sl
	ldr	r0, [r2]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010DE4
	movs	r3, #0
	cmp	r3, #0
	beq	.L08010DDA
	adds	r2, r6, #1
	mov	r1, sb
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010DE4
	adds	r0, r7, #1
	movs	r3, #0x2b
	adds	r1, r0, #0
	muls	r1, r3, r1
	adds	r0, r6, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010DE4
	adds	r0, r2, r1
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r0, [r0]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08010DE4
.L08010DDA:
	ldr	r0, [sp, #0x74]
	str	r6, [r0]
	str	r7, [r0, #4]
	movs	r0, #1
	b	.L08010DF0
.L08010DE4:
	ldr	r1, [sp, #0x78]
	adds	r1, #1
	str	r1, [sp, #0x78]
	cmp	r1, #0x63
	bls	.L08010CFA
	movs	r0, #0
.L08010DF0:
	cmp	r0, #0
	beq	.L08010E0C
	ldr	r0, [sp, #0x40]
	ldr	r3, [sp, #0x9c]
	ldr	r2, [r3, #4]
	movs	r1, #0x2b
	muls	r1, r2, r1
	adds	r0, r0, r1
	lsls	r0, r0, #2
	add	r0, r8
	movs	r1, #0x17
	movs	r2, #8
	bl	func_0800A13C
.L08010E0C:
	ldr	r0, [sp, #0xa0]
	cmp	r0, #0x31
	bhi	.L08010E14
	b	.L08010CF2
.L08010E14:
	ldr	r0, [sp, #0x48]
	add	sp, #0xa8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08010338, .-func_08010338

@ ------------------------------------------------------------
@ func_08010E28  @ ROM 0x010E28  (8 bytes, 4 ins)  [Stan: func_08010E48 @ 08010E48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010E28
	.type func_08010E28, %function
func_08010E28:
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08010E28, .-func_08010E28

@ ------------------------------------------------------------
@ func_08010E30  @ ROM 0x010E30  (8 bytes, 4 ins)  [Stan: func_08010E50 @ 08010E50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010E30
	.type func_08010E30, %function
func_08010E30:
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08010E30, .-func_08010E30

@ ------------------------------------------------------------
@ func_08010E38  @ ROM 0x010E38  (8 bytes, 4 ins)  [Stan: func_08010E58 @ 08010E58]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010E38
	.type func_08010E38, %function
func_08010E38:
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08010E38, .-func_08010E38

@ ------------------------------------------------------------
@ func_08010E40  @ ROM 0x010E40  (8 bytes, 4 ins)  [Stan: func_08010E60 @ 08010E60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010E40
	.type func_08010E40, %function
func_08010E40:
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08010E40, .-func_08010E40

@ ------------------------------------------------------------
@ func_08010E48  @ ROM 0x010E48  (154 bytes, 65 ins)  [Stan: func_08010E68 @ 08010E68]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010E48
	.type func_08010E48, %function
func_08010E48:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	movs	r7, #1
	ldr	r1, [pc, #0x2c]
	adds	r0, r6, r1
	bl	func_0809AC60
	cmp	r0, #0xc7
	bhi	.L08010E5C
	movs	r7, #0
.L08010E5C:
	adds	r0, r6, #0
	adds	r0, #0x14
	bl	func_08009B08
	cmp	r0, #0
	beq	.L08010E72
	bl	func_0809AC60
	cmp	r0, #0xc7
	bhi	.L08010E72
	movs	r7, #0
.L08010E72:
	movs	r4, #0
	movs	r0, #0x82
	lsls	r0, r0, #3
	adds	r5, r6, r0
	b	.L08010E98
	.word	0x00001C70
.L08010E80:
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800C5AC
	cmp	r0, #0
	beq	.L08010E96
	bl	func_0809AC60
	cmp	r0, #0xc7
	bhi	.L08010E96
	movs	r7, #0
.L08010E96:
	adds	r4, #1
.L08010E98:
	adds	r0, r5, #0
	bl	func_0800C550
	cmp	r4, r0
	blo	.L08010E80
	movs	r4, #0
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r5, r6, r1
	b	.L08010ED0
.L08010EAC:
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800CEF0
	cmp	r0, #0
	bne	.L08010EC4
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800CF18
	cmp	r0, #0
	beq	.L08010ECE
.L08010EC4:
	bl	func_0809AC60
	cmp	r0, #0xc7
	bhi	.L08010ECE
	movs	r7, #0
.L08010ECE:
	adds	r4, #1
.L08010ED0:
	adds	r0, r5, #0
	bl	func_0800CE54
	cmp	r4, r0
	blo	.L08010EAC
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08010E48, .-func_08010E48

@ ------------------------------------------------------------
@ func_08010EE4  @ ROM 0x010EE4  (8 bytes, 4 ins)  [Stan: func_08010F04 @ 08010F04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010EE4
	.type func_08010EE4, %function
func_08010EE4:
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08010EE4, .-func_08010EE4

@ ------------------------------------------------------------
@ func_08010EEC  @ ROM 0x010EEC  (16 bytes, 8 ins)  [Stan: func_08010F0C @ 08010F0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010EEC
	.type func_08010EEC, %function
func_08010EEC:
	ldr	r0, [r0]
	lsls	r0, r0, #0xe
	lsrs	r0, r0, #0x1b
	bx	lr
	ldrh	r0, [r0, #2]
	lsls	r0, r0, #0x17
	lsrs	r0, r0, #0x19
	bx	lr
	.size func_08010EEC, .-func_08010EEC

@ ------------------------------------------------------------
@ func_08010EFC  @ ROM 0x010EFC  (8 bytes, 4 ins)  [Stan: func_08010F1C @ 08010F1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010EFC
	.type func_08010EFC, %function
func_08010EFC:
	ldrb	r0, [r0, #3]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1a
	bx	lr
	.size func_08010EFC, .-func_08010EFC

@ ------------------------------------------------------------
@ func_08010F04  @ ROM 0x010F04  (12 bytes, 6 ins)  [Stan: func_08010F24 @ 08010F24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010F04
	.type func_08010F04, %function
func_08010F04:
	ldrb	r1, [r0]
	movs	r2, #1
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_08010F04, .-func_08010F04

@ ------------------------------------------------------------
@ func_08010F10  @ ROM 0x010F10  (12 bytes, 6 ins)  [Stan: func_08010F30 @ 08010F30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010F10
	.type func_08010F10, %function
func_08010F10:
	ldrb	r1, [r0]
	movs	r2, #2
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_08010F10, .-func_08010F10

@ ------------------------------------------------------------
@ func_08010F1C  @ ROM 0x010F1C  (12 bytes, 6 ins)  [Stan: func_08010F3C @ 08010F3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010F1C
	.type func_08010F1C, %function
func_08010F1C:
	ldrb	r1, [r0]
	movs	r2, #4
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_08010F1C, .-func_08010F1C

@ ------------------------------------------------------------
@ func_08010F28  @ ROM 0x010F28  (12 bytes, 6 ins)  [Stan: func_08010F48 @ 08010F48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010F28
	.type func_08010F28, %function
func_08010F28:
	ldrb	r1, [r0]
	movs	r2, #8
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_08010F28, .-func_08010F28

@ ------------------------------------------------------------
@ func_08010F34  @ ROM 0x010F34  (1194 bytes, 398 ins)  [Stan: func_08010F54 @ 08010F54]
@   refs: 0x08011204, 0x080EFDAA
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08010F34
	.type func_08010F34, %function
func_08010F34:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r6, r0, #0
	ldrb	r1, [r6]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r6]
	ldr	r0, [r6, #0xc]
	str	r0, [r6, #8]
	ldrb	r0, [r6, #0x11]
	lsls	r1, r0, #0x1e
	movs	r3, #3
	lsrs	r1, r1, #0x1e
	movs	r4, #4
	rsbs	r4, r4, #0
	adds	r2, r4, #0
	mov	r5, sb
	ands	r2, r5
	orrs	r2, r1
	mov	sb, r2
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	adds	r5, r0, #1
	cmp	r0, #0x1e
	bne	.L08010F82
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	adds	r0, #1
	ands	r0, r3
	ands	r2, r4
	orrs	r2, r0
	mov	sb, r2
	movs	r5, #1
.L08010F82:
	movs	r0, #0
	mov	r8, r0
	movs	r2, #0
	movs	r1, #0x14
	adds	r1, r1, r6
	mov	sl, r1
	adds	r0, r6, #0
	adds	r0, #0x11
	str	r0, [sp, #0x18]
	adds	r1, r6, #0
	adds	r1, #8
	str	r1, [sp, #0x14]
	mov	r1, sb
	lsls	r0, r1, #0x1e
	lsrs	r3, r0, #0x1e
	ldr	r4, [pc, #0x128]
.L08010FA2:
	adds	r0, r2, r4
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r3, r0
	bne	.L08010FBA
	lsls	r0, r1, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r5, r0
	bne	.L08010FBA
	movs	r0, #1
	mov	r8, r0
.L08010FBA:
	adds	r2, #1
	cmp	r2, #0x18
	ble	.L08010FA2
	ldr	r1, [pc, #0x10c]
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_0809FE54
	cmp	r0, #0
	bne	.L08011036
	adds	r0, r4, #0
	bl	func_080A0EB8
	adds	r4, r0, #0
	mov	ip, r4
	movs	r3, #0xc8
	str	r3, [sp, #4]
	ldrb	r0, [r6, #0x10]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #8]
	add	r0, sp, #8
	add	r2, sp, #4
	cmp	r3, r1
	bls	.L08010FF6
	adds	r2, r0, #0
.L08010FF6:
	ldr	r7, [r2]
	str	r3, [sp, #0xc]
	ldrb	r0, [r4]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #0x10]
	add	r2, sp, #0x10
	add	r0, sp, #0xc
	cmp	r3, r1
	bls	.L08011014
	adds	r0, r2, #0
.L08011014:
	ldr	r0, [r0]
	cmp	r7, r0
	bne	.L08011036
	mov	r0, sb
	lsls	r1, r0, #0x1e
	mov	r0, ip
	ldrb	r2, [r0, #1]
	lsls	r0, r2, #0x1e
	cmp	r1, r0
	bne	.L08011036
	lsls	r0, r2, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	cmp	r5, r0
	bne	.L08011036
	movs	r1, #1
	mov	r8, r1
.L08011036:
	ldr	r5, [pc, #0x9c]
	adds	r4, r6, r5
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bne	.L08011052
	adds	r0, r4, #0
	bl	func_0809DEEC
	cmp	r0, #5
	bne	.L08011052
	movs	r0, #1
	mov	r8, r0
.L08011052:
	ldr	r1, [pc, #0x84]
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bne	.L0801106E
	adds	r0, r4, #0
	bl	func_0809DEEC
	cmp	r0, #5
	bne	.L0801106E
	movs	r5, #1
	mov	r8, r5
.L0801106E:
	ldr	r0, [pc, #0x6c]
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bne	.L0801108A
	adds	r0, r4, #0
	bl	func_0809DEEC
	cmp	r0, #5
	bne	.L0801108A
	movs	r1, #1
	mov	r8, r1
.L0801108A:
	ldr	r5, [pc, #0x54]
	adds	r4, r6, r5
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bne	.L080110A6
	adds	r0, r4, #0
	bl	func_0809DEEC
	cmp	r0, #5
	bne	.L080110A6
	movs	r0, #1
	mov	r8, r0
.L080110A6:
	ldr	r1, [pc, #0x3c]
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_0809DEE4
	cmp	r0, #4
	bne	.L080110C2
	adds	r0, r4, #0
	bl	func_0809DEEC
	cmp	r0, #5
	bne	.L080110C2
	movs	r5, #1
	mov	r8, r5
.L080110C2:
	mov	r0, r8
	cmp	r0, #1
	bne	.L080110E8
	movs	r0, #0
	b	.L0801114A
	.word	0x080EFDAA
	.word	0x00001CD4
	.word	0x00001D6C
	.word	0x00001E28
	.word	0x00001EB8
	.word	0x00001EE4
	.word	0x00001F38
.L080110E8:
	bl	func_080D099C
	asrs	r2, r0, #2
	movs	r0, #0xff
	ands	r2, r0
	mov	r1, sb
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L08011118
	cmp	r0, #1
	bgt	.L08011106
	cmp	r0, #0
	beq	.L08011110
	b	.L0801114C
.L08011106:
	cmp	r0, #2
	beq	.L0801112A
	cmp	r0, #3
	beq	.L08011136
	b	.L0801114C
.L08011110:
	cmp	r2, #0xb3
	bls	.L0801114A
	movs	r0, #1
	b	.L0801114A
.L08011118:
	cmp	r2, #0xe5
	bhi	.L08011120
	movs	r0, #0
	b	.L0801114A
.L08011120:
	subs	r2, #0xe6
	cmp	r2, #0xc
	bls	.L0801114A
	movs	r0, #3
	b	.L0801114A
.L0801112A:
	cmp	r2, #0xcd
	bhi	.L08011132
	movs	r0, #0
	b	.L0801114A
.L08011132:
	movs	r0, #1
	b	.L0801114A
.L08011136:
	cmp	r2, #0x7f
	bhi	.L0801113E
	movs	r0, #0
	b	.L0801114A
.L0801113E:
	subs	r2, #0x80
	cmp	r2, #0x65
	bhi	.L08011148
	movs	r0, #2
	b	.L0801114A
.L08011148:
	movs	r0, #4
.L0801114A:
	str	r0, [r6, #0xc]
.L0801114C:
	ldr	r1, [r6, #8]
	mov	r0, sl
	ldr	r2, [sp, #0x18]
	bl	func_08009C74
	ldrb	r1, [r6, #0x11]
	lsls	r0, r1, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r0, #0
	bne	.L08011180
	lsls	r0, r1, #0x1e
	lsrs	r7, r0, #0x1e
	ldr	r5, [pc, #0x78]
	adds	r4, r6, r5
	ldr	r1, [pc, #0x78]
	adds	r0, r6, r1
	cmp	r4, r0
	bhs	.L08011180
	adds	r5, r0, #0
.L08011172:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0800AB04
	adds	r4, #4
	cmp	r4, r5
	blo	.L08011172
.L08011180:
	ldr	r0, [pc, #0x64]
	adds	r5, r6, r0
	adds	r0, r5, #0
	bl	func_0800EE40
	ldr	r1, [pc, #0x60]
	adds	r0, r6, r1
	bl	func_0809B5E0
	ldr	r1, [pc, #0x5c]
	adds	r0, r6, r1
	bl	func_08011548
	ldr	r0, [pc, #0x58]
	adds	r4, r6, r0
	ldr	r1, [pc, #0x58]
	adds	r2, r6, r1
	mov	r0, sl
	str	r0, [sp]
	adds	r0, r4, #0
	ldr	r1, [sp, #0x14]
	adds	r3, r5, #0
	bl	func_080A0550
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0803D458
	ldr	r1, [pc, #0x40]
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_0809E5A8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080111CA
	b	.L08011308
.L080111CA:
	adds	r0, r4, #0
	bl	func_0809E5A0
	cmp	r0, #0xd
	bls	.L080111D6
	b	.L080112F8
.L080111D6:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x24]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x000009DC
	.word	0x00001AA8
	.word	0x00001BD8
	.word	0x00001C70
	.word	0x00002C74
	.word	0x00001CD4
	.word	0x0000214C
	.word	0x00001F64
	.word	0x08011204
	.word	0x080112F8
	.word	0x0801123C
	.word	0x0801125C
	.word	0x08011268
	.word	0x08011274
	.word	0x0801127C
	.word	0x0801128A
	.word	0x08011298
	.word	0x080112A6
	.word	0x080112B4
	.word	0x080112C2
	.word	0x080112D0
	.word	0x080112DE
	.word	0x080112EC
	.word	0x006D25FA
	.word	0x1C201974
	.word	0xFE56F7FA
	.word	0xD8032801
	.word	0xF7FA1C20
	.word	0xE051FED9
	.word	0xF7FA1C20
	.word	0xE04DFF41
	.word	0x00C92182
	.word	0xF7FB1870
	.word	0xE047FA73
	.word	0x00ED25BE
	.word	0xF7FB1970
	.word	0xE041FFC1
	.word	0xF7FF1C30
	.word	0xE03DFE4B
	.word	0x004921FA
	.word	0x21001870
	.word	0xFEF8F7FA
	.word	0x25FAE036
	.word	0x1970006D
	.word	0xF7FA2101
	.word	0xE02FFEF1
	.word	0x004921FA
	.word	0x21021870
	.word	0xFEEAF7FA
	.word	0x25FAE028
	.word	0x1970006D
	.word	0xF7FA2100
	.word	0xE021FEF5
	.word	0x004921FA
	.word	0x21011870
	.word	0xFEEEF7FA
	.word	0x25FAE01A
	.word	0x1970006D
	.word	0xF7FA2102
	.word	0xE013FEE7
	.word	0x004921FA
	.word	0x21001870
	.word	0xFEF2F7FA
	.word	0x25FAE00C
	.word	0x1970006D
	.word	0xF7FA2101
	.word	0xE005FEEB
	.word	0x004921FA
	.word	0x21021870
	.word	0xFEE4F7FA
.L080112F8:
	ldr	r5, [pc, #8]
	adds	r0, r6, r5
	bl	func_0809E60C
	b	.L0801130E
	.word	0x1F640000
	.byte	0x00
	.byte	0x00
.L08011308:
	adds	r0, r4, #0
	bl	func_0809E680
.L0801130E:
	ldr	r0, [pc, #0x24]
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_0809E718
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801138A
	adds	r0, r4, #0
	bl	func_0809E710
	cmp	r0, #0x24
	beq	.L08011358
	cmp	r0, #0x24
	bgt	.L08011338
	cmp	r0, #0x23
	beq	.L0801133E
	b	.L0801138A
	.word	0x1DAC0000
	.byte	0x00
	.byte	0x00
.L08011338:
	cmp	r0, #0x25
	beq	.L08011372
	b	.L0801138A
.L0801133E:
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r4, r6, r1
	adds	r0, r4, #0
	bl	func_0800C5A4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801138A
	adds	r0, r4, #0
	bl	func_0800C868
	b	.L0801138A
.L08011358:
	movs	r5, #0xbe
	lsls	r5, r5, #3
	adds	r4, r6, r5
	adds	r0, r4, #0
	bl	func_0800CEE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801138A
	adds	r0, r4, #0
	bl	func_0800D380
	b	.L0801138A
.L08011372:
	movs	r0, #0xbe
	lsls	r0, r0, #3
	adds	r4, r6, r0
	adds	r0, r4, #0
	bl	func_0800CEE8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801138A
	adds	r0, r4, #0
	bl	func_0800D398
.L0801138A:
	ldrb	r0, [r6, #0x11]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r0, #0
	bne	.L080113A4
	ldr	r1, [pc, #8]
	adds	r0, r6, r1
	bl	func_0809A8A4
	b	.L080113AC
	.word	0x1AA80000
	.byte	0x00
	.byte	0x00
.L080113A4:
	ldr	r5, [pc, #0x38]
	adds	r0, r6, r5
	bl	func_0809A7E0
.L080113AC:
	ldr	r1, [pc, #0x34]
	adds	r0, r6, r1
	bl	func_080A1484
	ldr	r5, [pc, #0x30]
	adds	r0, r6, r5
	bl	func_0809BB0C
	ldrb	r1, [r6, #3]
	movs	r0, #0x7f
	ands	r0, r1
	strb	r0, [r6, #3]
	ldrb	r1, [r6, #4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r6, #4]
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001AA8
	.word	0x000034C8
	.word	0x000034DC
	.size func_08010F34, .-func_08010F34

@ ------------------------------------------------------------
@ func_080113EC  @ ROM 0x0113EC  (68 bytes, 30 ins)  [Stan: func_0801140C @ 0801140C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080113EC
	.type func_080113EC, %function
func_080113EC:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r7, r4, #0
	adds	r7, #0x54
	adds	r0, r7, #0
	bl	func_0800B100
	adds	r5, r0, #0
	ldr	r0, [pc, #0x30]
	adds	r6, r4, r0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_0809A610
	ldr	r0, [pc, #0x28]
	adds	r4, r4, r0
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L0801141E
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_0809A610
	movs	r0, #0
	strb	r0, [r4]
.L0801141E:
	adds	r0, r7, #0
	bl	func_0800B22C
	rsbs	r0, r5, #0
	orrs	r0, r5
	lsrs	r0, r0, #0x1f
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001AA8
	.word	0x000034C5
	.size func_080113EC, .-func_080113EC

@ ------------------------------------------------------------
@ func_08011438  @ ROM 0x011438  (12 bytes, 6 ins)  [Stan: func_08011458 @ 08011458]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011438
	.type func_08011438, %function
func_08011438:
	ldrb	r1, [r0]
	movs	r2, #0x10
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_08011438, .-func_08011438

@ ------------------------------------------------------------
@ func_08011444  @ ROM 0x011444  (48 bytes, 24 ins)  [Stan: func_08011464 @ 08011464]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011444
	.type func_08011444, %function
func_08011444:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r2, r1, #0
	cmp	r2, #0x63
	bls	.L08011450
	movs	r2, #0x63
.L08011450:
	ldr	r3, [r4]
	lsls	r0, r3, #0xe
	lsrs	r0, r0, #0x1b
	cmp	r0, r2
	blo	.L0801145E
	movs	r0, #0
	b	.L0801146E
.L0801145E:
	movs	r1, #0x1f
	ands	r1, r2
	lsls	r1, r1, #0xd
	ldr	r0, [pc, #0xc]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r4]
	movs	r0, #1
.L0801146E:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xFFFC1FFF
	.size func_08011444, .-func_08011444

@ ------------------------------------------------------------
@ func_08011478  @ ROM 0x011478  (44 bytes, 22 ins)  [Stan: func_08011498 @ 08011498]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011478
	.type func_08011478, %function
func_08011478:
	push	{lr}
	adds	r3, r0, #0
	cmp	r1, #0x63
	bls	.L08011482
	movs	r1, #0x63
.L08011482:
	ldrh	r2, [r3, #2]
	lsls	r0, r2, #0x17
	lsrs	r0, r0, #0x19
	cmp	r0, r1
	blo	.L08011490
	movs	r0, #0
	b	.L080114A0
.L08011490:
	movs	r0, #0x7f
	ands	r1, r0
	lsls	r1, r1, #2
	ldr	r0, [pc, #0xc]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3, #2]
	movs	r0, #1
.L080114A0:
	pop	{r1}
	bx	r1
	.word	0xFFFFFE03
	.size func_08011478, .-func_08011478

@ ------------------------------------------------------------
@ func_080114A8  @ ROM 0x0114A8  (46 bytes, 23 ins)  [Stan: func_080114C8 @ 080114C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080114A8
	.type func_080114A8, %function
func_080114A8:
	push	{lr}
	adds	r3, r0, #0
	cmp	r1, #0x63
	bls	.L080114B2
	movs	r1, #0x63
.L080114B2:
	ldrb	r2, [r3, #3]
	lsls	r0, r2, #0x19
	lsrs	r0, r0, #0x1a
	cmp	r0, r1
	blo	.L080114C0
	movs	r0, #0
	b	.L080114D2
.L080114C0:
	movs	r0, #0x3f
	ands	r1, r0
	lsls	r1, r1, #1
	movs	r0, #0x7f
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3, #3]
	movs	r0, #1
.L080114D2:
	pop	{r1}
	bx	r1
	.size func_080114A8, .-func_080114A8

@ ------------------------------------------------------------
@ func_080114D8  @ ROM 0x0114D8  (24 bytes, 12 ins)  [Stan: func_080114F8 @ 080114F8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080114D8
	.type func_080114D8, %function
func_080114D8:
	ldrb	r2, [r0]
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	movs	r2, #2
	orrs	r1, r2
	movs	r2, #4
	orrs	r1, r2
	movs	r2, #8
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	.size func_080114D8, .-func_080114D8

@ ------------------------------------------------------------
@ func_080114F0  @ ROM 0x0114F0  (20 bytes, 10 ins)  [Stan: func_08011510 @ 08011510]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080114F0
	.type func_080114F0, %function
func_080114F0:
	movs	r1, #0x10
	str	r1, [r0]
	str	r1, [r0, #4]
	movs	r1, #0
	strb	r1, [r0, #8]
	bx	lr
	ldr	r0, [r0]
	bx	lr
	ldr	r0, [r0, #4]
	bx	lr
	.size func_080114F0, .-func_080114F0

@ ------------------------------------------------------------
@ func_08011504  @ ROM 0x011504  (26 bytes, 13 ins)  [Stan: func_08011524 @ 08011524]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011504
	.type func_08011504, %function
func_08011504:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0x10
	beq	.L08011518
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	bne	.L08011518
	movs	r2, #1
.L08011518:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x47706001
	.size func_08011504, .-func_08011504

@ ------------------------------------------------------------
@ func_08011524  @ ROM 0x011524  (12 bytes, 6 ins)  [Stan: func_08011544 @ 08011544]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011524
	.type func_08011524, %function
func_08011524:
	ldr	r1, [r0]
	str	r1, [r0, #4]
	movs	r1, #2
	strb	r1, [r0, #8]
	bx	lr
	movs	r0, r0
	.size func_08011524, .-func_08011524

@ ------------------------------------------------------------
@ func_08011530  @ ROM 0x011530  (24 bytes, 12 ins)  [Stan: func_08011550 @ 08011550]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011530
	.type func_08011530, %function
func_08011530:
	push	{lr}
	adds	r2, r0, #0
	ldr	r1, [r2, #4]
	ldr	r0, [r2]
	cmp	r1, r0
	bne	.L08011540
	movs	r0, #0x10
	str	r0, [r2]
.L08011540:
	movs	r0, #0x10
	str	r0, [r2, #4]
	pop	{r0}
	bx	r0
	.size func_08011530, .-func_08011530

@ ------------------------------------------------------------
@ func_08011548  @ ROM 0x011548  (30 bytes, 15 ins)  [Stan: func_08011568 @ 08011568]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011548
	.type func_08011548, %function
func_08011548:
	push	{lr}
	adds	r1, r0, #0
	ldr	r0, [r1]
	cmp	r0, #0x10
	beq	.L08011562
	ldr	r0, [r1, #4]
	cmp	r0, #0x10
	beq	.L08011562
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	beq	.L08011562
	subs	r0, #1
	strb	r0, [r1, #8]
.L08011562:
	pop	{r0}
	bx	r0
	.size func_08011548, .-func_08011548

@ ------------------------------------------------------------
@ func_08011568  @ ROM 0x011568  (32 bytes, 16 ins)  [Stan: func_08011588 @ 08011588]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011568
	.type func_08011568, %function
func_08011568:
	push	{lr}
	movs	r3, #0
	cmp	r0, #0
	beq	.L08011582
	cmp	r1, #0
	beq	.L08011582
	adds	r2, r0, #0
.L08011576:
	ldrb	r0, [r2]
	adds	r3, r3, r0
	adds	r2, #1
	subs	r1, #1
	cmp	r1, #0
	bne	.L08011576
.L08011582:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x47704800
	.word	0x000034FC
	.size func_08011568, .-func_08011568

@ ------------------------------------------------------------
@ func_08011590  @ ROM 0x011590  (154 bytes, 64 ins)  [Stan: func_080115B0 @ 080115B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011590
	.type func_08011590, %function
func_08011590:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	mov	r8, r4
	ldr	r6, [pc, #0x1c]
	str	r6, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, sp
	movs	r3, #4
	bl	func_080006A4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080115C8
	ldr	r0, [pc, #0xc]
	ldrh	r0, [r0]
	movs	r1, #0x80
	lsls	r1, r1, #9
	b	.L0801161C
	.word	0x000034F4
	.word	0x03000400
.L080115C8:
	adds	r4, #4
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r7, #0
	adds	r3, r6, #0
	bl	func_080006A4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080115EC
	ldr	r0, [pc, #8]
	ldrh	r0, [r0]
	movs	r1, #0x80
	lsls	r1, r1, #0xa
	b	.L0801161C
	.word	0x04000000
	.byte	0x00
	.byte	0x03
.L080115EC:
	ldr	r4, [pc, #0x20]
	add	r4, r8
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_08011568
	str	r0, [sp, #4]
	add	r2, sp, #4
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r3, #4
	bl	func_080006A4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08011614
	movs	r0, #0
	b	.L0801161E
	.word	0x000034F8
.L08011614:
	ldr	r0, [pc, #0x14]
	ldrh	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0xa
.L0801161C:
	orrs	r0, r1
.L0801161E:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x03000400
	.size func_08011590, .-func_08011590

@ ------------------------------------------------------------
@ func_08011630  @ ROM 0x011630  (736 bytes, 292 ins)  [Stan: func_08011650 @ 08011650]
@   refs: 0x080EFDD0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011630
	.type func_08011630, %function
func_08011630:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	str	r1, [sp, #0x14]
	mov	sl, r2
	adds	r6, r3, #0
	adds	r1, r7, #0
	adds	r1, #8
	movs	r0, #0
	mov	sb, r0
	str	r0, [r7, #8]
	str	r0, [r1, #4]
	mov	r2, sb
	strb	r2, [r1, #8]
	ldrb	r2, [r1, #9]
	movs	r4, #4
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r2
	movs	r3, #0x7d
	rsbs	r3, r3, #0
	mov	r8, r3
	ands	r0, r3
	strb	r0, [r1, #9]
	ldrb	r2, [r1, #0xa]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r1, #0xa]
	ldrh	r2, [r1, #0xa]
	ldr	r0, [pc, #0x1d8]
	ands	r0, r2
	strh	r0, [r1, #0xa]
	adds	r0, r7, #0
	adds	r0, #0x14
	ldr	r5, [pc, #0x1d4]
	adds	r1, r5, #0
	bl	func_08009A50
	ldr	r1, [pc, #0x1d0]
	adds	r0, r7, r1
	bl	func_0809A5C4
	ldr	r2, [pc, #0x1cc]
	adds	r0, r7, r2
	mov	r1, sp
	ldrb	r1, [r1]
	ands	r4, r1
	mov	r1, sp
	strb	r4, [r1]
	mov	r3, r8
	ands	r4, r3
	strb	r4, [r1]
	adds	r1, r5, #0
	mov	r2, sp
	bl	func_0800E334
	ldr	r1, [pc, #0x1b4]
	adds	r0, r7, r1
	adds	r1, r5, #0
	bl	func_0809B40C
	movs	r2, #0xe5
	lsls	r2, r2, #5
	adds	r0, r7, r2
	bl	func_0800FF6C
	ldr	r3, [pc, #0x1a4]
	adds	r1, r7, r3
	movs	r4, #0x8d
	lsls	r4, r4, #2
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x19c]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r4
	strh	r0, [r1]
	movs	r5, #0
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
	ldr	r1, [pc, #0x178]
	adds	r0, r7, r1
	bl	func_0809E920
	ldr	r2, [pc, #0x174]
	adds	r0, r7, r2
	bl	func_0809C0F4
	ldr	r3, [pc, #0x170]
	adds	r2, r7, r3
	movs	r0, #1
	str	r0, [r2]
	mov	r0, sb
	str	r0, [r2, #4]
	ldr	r1, [pc, #0x168]
	adds	r0, r7, r1
	strb	r5, [r0]
	adds	r3, #0x24
	adds	r0, r7, r3
	strb	r5, [r0]
	adds	r1, #0x20
	adds	r0, r7, r1
	strb	r5, [r0]
	mov	r3, sb
	str	r3, [sp, #4]
	subs	r1, #0x2c
	adds	r0, r7, r1
	movs	r1, #8
	add	r5, sp, #8
	add	r3, sp, #0xc
	mov	sb, r3
	movs	r3, #0
.L08011732:
	strb	r3, [r0]
	subs	r1, #1
	adds	r0, #1
	cmp	r1, #0
	bgt	.L08011732
	movs	r0, #0
	str	r0, [sp, #8]
	adds	r0, r2, #0
	adds	r0, #0x10
	movs	r1, #4
	ldr	r2, [pc, #0x134]
	adds	r4, r7, r2
	ldr	r3, [pc, #0x134]
	adds	r3, r3, r7
	mov	r8, r3
	ldr	r2, [r5]
.L08011752:
	strb	r2, [r0]
	subs	r1, #1
	adds	r0, #1
	cmp	r1, #0
	bgt	.L08011752
	ldr	r1, [pc, #0x124]
	adds	r0, r7, r1
	bl	func_080114D8
	ldr	r2, [pc, #0x120]
	adds	r0, r7, r2
	bl	func_0809A2E4
	ldr	r3, [pc, #0x11c]
	adds	r2, r7, r3
	ldrb	r0, [r4]
	movs	r1, #3
	orrs	r0, r1
	strb	r0, [r4]
	ldr	r0, [r2, #0x2c]
	ldr	r1, [pc, #0x114]
	ands	r0, r1
	str	r0, [r2, #0x2c]
	mov	r0, r8
	ldrb	r1, [r0]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x11
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x10
	ands	r0, r1
	subs	r1, #0x20
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	mov	r1, r8
	strb	r0, [r1]
	ldr	r2, [pc, #0xf0]
	adds	r0, r7, r2
	movs	r1, #9
	movs	r2, #0
	movs	r3, #1
	rsbs	r3, r3, #0
.L080117AC:
	strb	r2, [r0]
	strh	r2, [r0, #2]
	adds	r0, #4
	subs	r1, #1
	cmp	r1, r3
	bne	.L080117AC
	ldr	r3, [pc, #0xdc]
	adds	r0, r7, r3
	bl	func_080114F0
	movs	r1, #0xb2
	lsls	r1, r1, #6
	adds	r0, r7, r1
	bl	func_0809C7B0
	ldr	r2, [pc, #0xd0]
	adds	r0, r7, r2
	bl	func_0809C8C4
	movs	r3, #0xd2
	lsls	r3, r3, #6
	adds	r0, r7, r3
	bl	func_0809BB7C
	ldr	r0, [pc, #0xc0]
	adds	r2, r7, r0
	movs	r3, #2
	movs	r5, #0x10
	rsbs	r5, r5, #0
	movs	r4, #1
	rsbs	r4, r4, #0
.L080117EA:
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	strb	r0, [r2]
	adds	r2, #0x10
	subs	r3, #1
	cmp	r3, r4
	bne	.L080117EA
	ldr	r1, [pc, #0xa8]
	adds	r0, r7, r1
	bl	func_080A1480
	ldr	r2, [pc, #0xa4]
	adds	r0, r7, r2
	bl	func_0809BF1C
	ldr	r3, [pc, #0xa0]
	adds	r0, r7, r3
	bl	func_0809BA20
	movs	r5, #0
	str	r5, [r6]
	str	r5, [sp, #0xc]
	ldr	r0, [sp, #0x14]
	mov	r1, sb
	mov	r2, sl
	movs	r3, #4
	bl	func_080006E4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080118EE
	ldr	r4, [sp, #0xc]
	ldr	r0, [pc, #0x80]
	cmp	r4, r0
	bne	.L080118EE
	mov	r2, sl
	adds	r2, #4
	ldr	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r3, r4, #0
	bl	func_080006E4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080118B8
	ldr	r2, [pc, #0x6c]
	ldr	r0, [r6]
	movs	r1, #0x80
	lsls	r1, r1, #0xa
	b	.L080118F6
	.word	0xFFFFF81F
	.word	0x080EFDD0
	.word	0x00001AA8
	.word	0x00001BD8
	.word	0x00001C70
	.word	0x00001CCC
	.word	0xFFFFFC00
	.word	0x00001CD4
	.word	0x0000214C
	.word	0x000021CC
	.word	0x000021E0
	.word	0x00002C48
	.word	0x00002C4A
	.word	0x00002210
	.word	0x00002214
	.word	0x00002C1C
	.word	0xFFF80003
	.word	0x00002C4C
	.word	0x00002C74
	.word	0x00002E58
	.word	0x00003494
	.word	0x000034C8
	.word	0x000034D8
	.word	0x000034DC
	.word	0x000034F4
	.word	0x03000400
.L080118B8:
	ldr	r2, [pc, #0x1c]
	add	r2, sl
	str	r5, [sp, #0x10]
	add	r1, sp, #0x10
	ldr	r0, [sp, #0x14]
	movs	r3, #4
	bl	func_080006E4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080118E0
	ldr	r2, [pc, #0xc]
	ldr	r0, [r6]
	movs	r1, #0xc0
	lsls	r1, r1, #0xa
	b	.L080118F6
	.word	0x000034F8
	.word	0x03000400
.L080118E0:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08011568
	ldr	r1, [sp, #0x10]
	cmp	r0, r1
	beq	.L080118FE
.L080118EE:
	ldr	r2, [pc, #0x20]
	ldr	r0, [r6]
	movs	r1, #0x80
	lsls	r1, r1, #9
.L080118F6:
	orrs	r0, r1
	ldrh	r1, [r2]
	orrs	r0, r1
	str	r0, [r6]
.L080118FE:
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x03000400
	.size func_08011630, .-func_08011630

@ ------------------------------------------------------------
@ func_08011914  @ ROM 0x011914  (920 bytes, 399 ins)  [Stan: func_08011934 @ 08011934]
@   refs: 0x080EFEA4, 0x080EFEA8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011914
	.type func_08011914, %function
func_08011914:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #8]
	str	r1, [sp, #0xc]
	mov	sb, r2
	ldr	r1, [pc, #0x64]
	mov	r0, sp
	movs	r2, #3
	bl	func_080D314C
	add	r0, sp, #4
	ldr	r1, [pc, #0x5c]
	movs	r2, #2
	bl	func_080D314C
	movs	r0, #1
	str	r0, [sp, #0x10]
	movs	r1, #0
	mov	sl, r1
	ldr	r0, [sp, #8]
	adds	r0, #0x8c
	ldr	r0, [r0]
	movs	r2, #0x82
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800C550
	str	r0, [sp, #0x14]
	movs	r0, #0
	str	r0, [sp, #0x18]
	ldr	r1, [sp, #0x14]
	cmp	sl, r1
	bhs	.L08011A50
.L0801195E:
	ldr	r0, [sp, #8]
	adds	r0, #0x8c
	ldr	r0, [r0]
	movs	r2, #0x82
	lsls	r2, r2, #3
	adds	r0, r0, r2
	ldr	r1, [sp, #0x18]
	bl	func_0800C874
	adds	r7, r0, #0
	cmp	r7, #0
	beq	.L08011A44
	bl	func_0809AF4C
	ldr	r1, [sp, #0xc]
	cmp	r0, r1
	bne	.L08011A44
	ldr	r2, [sp, #0x10]
	cmp	r2, #0
	beq	.L08011994
	movs	r0, #0
	str	r0, [sp, #0x10]
	b	.L080119CA
	.word	0x080EFEA4
	.word	0x080EFEA8
.L08011994:
	ldr	r1, [pc, #0x104]
	mov	r8, r1
	mov	r0, sb
	bl	func_080D3330
	mov	r2, sb
	adds	r6, r2, r0
	ldr	r1, [pc, #0xfc]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080119CA
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080119B8
	adds	r4, r5, #0
.L080119B8:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r2, sp
	ldrb	r2, [r2, #0x10]
	strb	r2, [r0]
.L080119CA:
	adds	r0, r7, #0
	bl	func_0809AC2C
	adds	r7, r0, #0
	adds	r4, r7, #0
	mov	r0, sb
	bl	func_080D3330
	mov	r1, sb
	adds	r6, r1, r0
	ldr	r2, [pc, #0xc0]
	subs	r5, r2, r0
	cmp	r5, #0
	beq	.L08011A04
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080119F4
	adds	r4, r5, #0
.L080119F4:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011A04:
	movs	r0, #1
	add	sl, r0
	mov	r1, sl
	cmp	r1, #2
	bls	.L08011A44
	ldr	r7, [pc, #0x94]
	mov	r0, sb
	bl	func_080D3330
	mov	r2, sb
	adds	r6, r2, r0
	ldr	r1, [pc, #0x84]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08011A40
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011A30
	adds	r4, r5, #0
.L08011A30:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011A40:
	movs	r2, #0
	mov	sl, r2
.L08011A44:
	ldr	r0, [sp, #0x18]
	adds	r0, #1
	str	r0, [sp, #0x18]
	ldr	r1, [sp, #0x14]
	cmp	r0, r1
	blo	.L0801195E
.L08011A50:
	ldr	r4, [sp, #8]
	adds	r4, #0x8c
	ldr	r0, [r4]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800CE54
	str	r0, [sp, #0x1c]
	movs	r0, #0
	str	r0, [sp, #0x20]
	str	r4, [sp, #0x28]
	ldr	r1, [sp, #0x1c]
	cmp	r0, r1
	bhs	.L08011B64
.L08011A6E:
	ldr	r2, [sp, #0x28]
	ldr	r0, [r2]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r1, [sp, #0x20]
	bl	func_0800D3B0
	adds	r7, r0, #0
	cmp	r7, #0
	beq	.L08011B58
	bl	func_0809AF4C
	ldr	r2, [sp, #0xc]
	cmp	r0, r2
	bne	.L08011B58
	ldr	r0, [sp, #0x10]
	cmp	r0, #0
	beq	.L08011AA8
	movs	r1, #0
	str	r1, [sp, #0x10]
	b	.L08011ADE
	.word	0xFEA40000
	.word	0x0383080E
	.word	0xFEA80000
	.byte	0x0E
	.byte	0x08
.L08011AA8:
	ldr	r2, [pc, #0xf0]
	mov	r8, r2
	mov	r0, sb
	bl	func_080D3330
	mov	r1, sb
	adds	r6, r1, r0
	ldr	r2, [pc, #0xe8]
	subs	r5, r2, r0
	cmp	r5, #0
	beq	.L08011ADE
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011ACC
	adds	r4, r5, #0
.L08011ACC:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r1, sp
	ldrb	r1, [r1, #0x10]
	strb	r1, [r0]
.L08011ADE:
	adds	r0, r7, #0
	bl	func_0809AC2C
	mov	r8, r0
	mov	r6, r8
	mov	r0, sb
	bl	func_080D3330
	mov	r2, sb
	adds	r7, r2, r0
	ldr	r1, [pc, #0xac]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08011B18
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011B08
	adds	r4, r5, #0
.L08011B08:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011B18:
	movs	r2, #1
	add	sl, r2
	mov	r0, sl
	cmp	r0, #2
	bls	.L08011B58
	ldr	r7, [pc, #0x80]
	mov	r0, sb
	bl	func_080D3330
	mov	r1, sb
	adds	r6, r1, r0
	ldr	r2, [pc, #0x70]
	subs	r5, r2, r0
	cmp	r5, #0
	beq	.L08011B54
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011B44
	adds	r4, r5, #0
.L08011B44:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011B54:
	movs	r0, #0
	mov	sl, r0
.L08011B58:
	ldr	r1, [sp, #0x20]
	adds	r1, #1
	str	r1, [sp, #0x20]
	ldr	r2, [sp, #0x1c]
	cmp	r1, r2
	blo	.L08011A6E
.L08011B64:
	movs	r0, #0
	str	r0, [sp, #0x24]
	ldr	r1, [sp, #0x1c]
	cmp	r0, r1
	bhs	.L08011C64
.L08011B6E:
	ldr	r2, [sp, #0x28]
	ldr	r0, [r2]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r1, [sp, #0x24]
	bl	func_0800D3D8
	adds	r7, r0, #0
	cmp	r7, #0
	beq	.L08011C58
	bl	func_0809AF4C
	ldr	r2, [sp, #0xc]
	cmp	r0, r2
	bne	.L08011C58
	ldr	r0, [sp, #0x10]
	cmp	r0, #0
	beq	.L08011BA8
	movs	r1, #0
	str	r1, [sp, #0x10]
	b	.L08011BDE
	.word	0xFEA40000
	.word	0x0383080E
	.word	0xFEA80000
	.byte	0x0E
	.byte	0x08
.L08011BA8:
	ldr	r2, [pc, #0x100]
	mov	r8, r2
	mov	r0, sb
	bl	func_080D3330
	mov	r1, sb
	adds	r6, r1, r0
	ldr	r2, [pc, #0xf8]
	subs	r5, r2, r0
	cmp	r5, #0
	beq	.L08011BDE
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011BCC
	adds	r4, r5, #0
.L08011BCC:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	mov	r1, sp
	ldrb	r1, [r1, #0x10]
	strb	r1, [r0]
.L08011BDE:
	adds	r0, r7, #0
	bl	func_0809AC2C
	mov	r8, r0
	mov	r6, r8
	mov	r0, sb
	bl	func_080D3330
	mov	r2, sb
	adds	r7, r2, r0
	ldr	r1, [pc, #0xbc]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08011C18
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011C08
	adds	r4, r5, #0
.L08011C08:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011C18:
	movs	r2, #1
	add	sl, r2
	mov	r0, sl
	cmp	r0, #2
	bls	.L08011C58
	ldr	r7, [pc, #0x90]
	mov	r0, sb
	bl	func_080D3330
	mov	r1, sb
	adds	r6, r1, r0
	ldr	r2, [pc, #0x80]
	subs	r5, r2, r0
	cmp	r5, #0
	beq	.L08011C54
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011C44
	adds	r4, r5, #0
.L08011C44:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011C54:
	movs	r0, #0
	mov	sl, r0
.L08011C58:
	ldr	r1, [sp, #0x24]
	adds	r1, #1
	str	r1, [sp, #0x24]
	ldr	r2, [sp, #0x1c]
	cmp	r1, r2
	blo	.L08011B6E
.L08011C64:
	mov	r0, sl
	cmp	r0, #0
	beq	.L08011C9C
	ldr	r7, [pc, #0x48]
	mov	r0, sb
	bl	func_080D3330
	mov	r1, sb
	adds	r6, r1, r0
	ldr	r1, [pc, #0x38]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08011C9C
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08011C8C
	adds	r4, r5, #0
.L08011C8C:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08011C9C:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080EFEA4
	.word	0x00000383
	.word	0x080EFEA8
	.size func_08011914, .-func_08011914

@ ------------------------------------------------------------
@ func_08011CB8  @ ROM 0x011CB8  (210 bytes, 92 ins)  [Stan: func_08011CD8 @ 08011CD8]
@   refs: 0x080E4F10, 0x080E4F20, 0x080E4F30, 0x080E4FF4, 0x080E5018, 0x080E5028
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011CB8
	.type func_08011CB8, %function
func_08011CB8:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x4c
	adds	r5, r0, #0
	adds	r3, r5, #0
	adds	r3, #0x10
	ldr	r0, [pc, #0xc0]
	mov	sb, r0
	movs	r2, #0
	str	r2, [sp]
	str	r2, [sp, #4]
	ldr	r0, [pc, #0xbc]
	str	r0, [sp, #8]
	str	r3, [sp, #0xc]
	add	r0, sp, #0x10
	mov	r8, r0
	str	r2, [sp, #0x10]
	str	r2, [r0, #4]
	ldr	r0, [pc, #0xb0]
	str	r0, [sp, #0x18]
	str	r1, [sp, #0x1c]
	add	r6, sp, #0x20
	str	r2, [sp, #0x20]
	str	r2, [r6, #4]
	ldr	r0, [pc, #0xa8]
	str	r0, [sp, #0x28]
	str	r5, [sp, #0x2c]
	add	r4, sp, #0x30
	str	r2, [sp, #0x30]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0xa0]
	str	r0, [sp, #0x38]
	add	r1, sp, #0x40
	str	r1, [r4, #0xc]
	mov	r0, sb
	str	r0, [sp, #0x48]
	str	r2, [sp, #0x40]
	str	r2, [r1, #4]
	ldr	r0, [pc, #0x94]
	str	r0, [r1, #8]
	add	r0, sp, #0x3c
	str	r0, [r4, #0x10]
	str	r1, [r4, #0x14]
	adds	r1, r5, #0
	adds	r1, #0x6c
	adds	r0, r4, #0
	bl	func_08009948
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08009948
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_08009948
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_08009948
	adds	r5, #0x68
	adds	r0, r5, #0
	bl	func_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r0, r5, #0
	bl	func_08008AF8
	adds	r0, r5, #0
	bl	func_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x14]
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080098E4
	adds	r0, r6, #0
	movs	r1, #2
	bl	func_080098B4
	mov	r0, r8
	movs	r1, #2
	bl	func_080098B4
	mov	r0, sp
	movs	r1, #2
	bl	func_080098B4
	add	sp, #0x4c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E5028
	.word	0x080E4F30
	.word	0x080E4F20
	.word	0x080E4F10
	.word	0x080E4FF4
	.word	0x080E5018
	.size func_08011CB8, .-func_08011CB8

@ ------------------------------------------------------------
@ func_08011DA4  @ ROM 0x011DA4  (252 bytes, 117 ins)  [Stan: func_08011DC4 @ 08011DC4]
@   refs: 0x080E4FF4, 0x080E5018, 0x080E5048, 0x080E52A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011DA4
	.type func_08011DA4, %function
func_08011DA4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	adds	r5, r2, #0
	ldr	r0, [pc, #0xec]
	str	r0, [r6]
	movs	r0, #0xf8
	bl	func_080005D4
	adds	r7, r0, #0
	adds	r1, r7, #0
	adds	r1, #0xf4
	ldr	r0, [pc, #0xe0]
	str	r0, [r1]
	movs	r4, #0
	str	r4, [r7]
	str	r4, [r7, #4]
	adds	r0, r7, #0
	adds	r0, #8
	str	r4, [r0, #4]
	adds	r0, #8
	bl	func_080096B8
	adds	r0, r7, #0
	adds	r0, #0x68
	bl	func_08008988
	adds	r2, r7, #0
	adds	r2, #0x6c
	str	r4, [r7, #0x6c]
	str	r4, [r2, #4]
	ldr	r0, [pc, #0xbc]
	str	r0, [r2, #8]
	adds	r1, r7, #0
	adds	r1, #0x7c
	str	r1, [r2, #0xc]
	str	r4, [r7, #0x7c]
	str	r4, [r1, #4]
	ldr	r0, [pc, #0xb4]
	str	r0, [r1, #8]
	adds	r0, r7, #0
	adds	r0, #0x78
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	adds	r0, #0x10
	str	r6, [r0]
	adds	r0, #4
	mov	r1, r8
	str	r1, [r0]
	adds	r0, #4
	ldm	r5!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	adds	r0, r7, #0
	adds	r0, #0xa0
	str	r4, [r0]
	adds	r0, #4
	str	r4, [r0]
	adds	r0, #4
	str	r4, [r0]
	adds	r0, #4
	str	r4, [r0]
	adds	r0, #4
	str	r4, [r0]
	adds	r0, #4
	str	r4, [r0]
	adds	r0, #4
	str	r4, [r0]
	adds	r0, #4
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0xc0
	movs	r1, #1
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0xc4
	movs	r1, #2
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0xc8
	movs	r1, #3
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0xcc
	movs	r1, #4
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0xd0
	str	r4, [r0]
	str	r4, [r0, #4]
	adds	r0, #8
	str	r4, [r0, #4]
	adds	r0, #0x10
	strb	r4, [r0]
	adds	r0, #2
	strb	r4, [r0]
	adds	r0, #6
	str	r4, [r0]
	ldrh	r0, [r7, #0x14]
	movs	r1, #8
	orrs	r0, r1
	strh	r0, [r7, #0x14]
	ldr	r1, [pc, #0x2c]
	strh	r0, [r1]
	str	r7, [r6, #4]
	ldr	r0, [pc, #0x2c]
	ldr	r0, [r0]
	adds	r0, #8
	adds	r1, r6, #0
	bl	func_0803F514
	adds	r0, r6, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E52A4
	.word	0x080E5048
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x04000004
	.word	0x0300040C
	.size func_08011DA4, .-func_08011DA4

@ ------------------------------------------------------------
@ func_08011EB8  @ ROM 0x011EB8  (56 bytes, 25 ins)  [Stan: func_08011FE8 @ 08011FE8]
@   refs: 0x080E52A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011EB8
	.type func_08011EB8, %function
func_08011EB8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x30]
	str	r0, [r4]
	ldr	r0, [pc, #0x30]
	ldr	r0, [r0]
	adds	r0, #8
	bl	func_0803F520
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08011EE2
	adds	r0, r1, #0
	adds	r0, #0xf4
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08011EE2:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E52A4
	.word	0x0300040C
	.size func_08011EB8, .-func_08011EB8

@ ------------------------------------------------------------
@ func_08011EF8  @ ROM 0x011EF8  (58 bytes, 27 ins)  [Stan: func_08012028 @ 08012028]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011EF8
	.type func_08011EF8, %function
func_08011EF8:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_080D7930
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
	beq	.L08011F28
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08011F28:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08011EF8, .-func_08011EF8

@ ------------------------------------------------------------
@ func_08011F34  @ ROM 0x011F34  (64 bytes, 30 ins)  [Stan: func_08012064 @ 08012064]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011F34
	.type func_08011F34, %function
func_08011F34:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #8
	mov	r8, r1
	mov	sb, r2
	adds	r5, r3, #0
	ldr	r6, [sp, #0x20]
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	func_080D30C8
	adds	r2, r0, #0
	str	r5, [sp]
	str	r6, [sp, #4]
	adds	r0, r4, #0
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
	.size func_08011F34, .-func_08011F34

@ ------------------------------------------------------------
@ func_08011F74  @ ROM 0x011F74  (30 bytes, 14 ins)  [Stan: func_080120A4 @ 080120A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011F74
	.type func_08011F74, %function
func_08011F74:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	movs	r1, #0
	cmp	r0, #0
	beq	.L08011F8C
	ldr	r1, [r0, #8]
.L08011F8C:
	asrs	r0, r1, #0x10
	pop	{r1}
	bx	r1
	.size func_08011F74, .-func_08011F74

@ ------------------------------------------------------------
@ func_08011F94  @ ROM 0x011F94  (30 bytes, 14 ins)  [Stan: func_080120C4 @ 080120C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011F94
	.type func_08011F94, %function
func_08011F94:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	movs	r1, #0
	cmp	r0, #0
	beq	.L08011FAC
	ldr	r1, [r0, #0xc]
.L08011FAC:
	asrs	r0, r1, #0x10
	pop	{r1}
	bx	r1
	.size func_08011F94, .-func_08011F94

@ ------------------------------------------------------------
@ func_08011FB4  @ ROM 0x011FB4  (46 bytes, 21 ins)  [Stan: func_080120E4 @ 080120E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011FB4
	.type func_08011FB4, %function
func_08011FB4:
	push	{r4, lr}
	adds	r4, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08011FDC
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r4
	beq	.L08011FDC
	adds	r0, r1, #0
	adds	r1, r4, #0
	bl	func_08031F2C
.L08011FDC:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08011FB4, .-func_08011FB4

@ ------------------------------------------------------------
@ func_08011FE4  @ ROM 0x011FE4  (32 bytes, 15 ins)  [Stan: func_08012114 @ 08012114]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08011FE4
	.type func_08011FE4, %function
func_08011FE4:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08011FFE
	adds	r0, #0x20
	ldrb	r0, [r0]
	b	.L08012000
.L08011FFE:
	movs	r0, #0
.L08012000:
	pop	{r1}
	bx	r1
	.size func_08011FE4, .-func_08011FE4

@ ------------------------------------------------------------
@ func_08012004  @ ROM 0x012004  (32 bytes, 15 ins)  [Stan: func_08012134 @ 08012134]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012004
	.type func_08012004, %function
func_08012004:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	movs	r1, #0x8d
	lsls	r1, r1, #2
	cmp	r0, #0
	beq	.L0801201E
	ldrh	r1, [r0, #4]
.L0801201E:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_08012004, .-func_08012004

@ ------------------------------------------------------------
@ func_08012024  @ ROM 0x012024  (32 bytes, 15 ins)  [Stan: func_08012154 @ 08012154]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012024
	.type func_08012024, %function
func_08012024:
	push	{r4, lr}
	adds	r4, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L0801203E
	adds	r0, #0x21
	strb	r4, [r0]
.L0801203E:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08012024, .-func_08012024

@ ------------------------------------------------------------
@ func_08012044  @ ROM 0x012044  (38 bytes, 17 ins)  [Stan: func_08012174 @ 08012174]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012044
	.type func_08012044, %function
func_08012044:
	push	{r4, r5, lr}
	adds	r4, r2, #0
	adds	r5, r3, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08012064
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_0803209C
.L08012064:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08012044, .-func_08012044

@ ------------------------------------------------------------
@ func_0801206C  @ ROM 0x01206C  (38 bytes, 17 ins)  [Stan: func_0801219C @ 0801219C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801206C
	.type func_0801206C, %function
func_0801206C:
	push	{r4, r5, lr}
	adds	r4, r2, #0
	adds	r5, r3, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L0801208C
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_080320D0
.L0801208C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0801206C, .-func_0801206C

@ ------------------------------------------------------------
@ func_08012094  @ ROM 0x012094  (40 bytes, 19 ins)  [Stan: func_080121C4 @ 080121C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012094
	.type func_08012094, %function
func_08012094:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	adds	r1, r4, #0
	adds	r1, #0xe4
	str	r0, [r1]
	cmp	r0, #0
	beq	.L080120B6
	subs	r1, #0x48
	movs	r0, #0x16
	str	r0, [r1]
.L080120B6:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08012094, .-func_08012094

@ ------------------------------------------------------------
@ func_080120BC  @ ROM 0x0120BC  (44 bytes, 20 ins)  [Stan: func_080121EC @ 080121EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080120BC
	.type func_080120BC, %function
func_080120BC:
	push	{r4, lr}
	adds	r4, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080120E2
	ldrh	r0, [r1, #0x22]
	cmp	r0, r4
	beq	.L080120E2
	adds	r0, r1, #0
	adds	r1, r4, #0
	bl	func_08031F44
.L080120E2:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00004770
	.size func_080120BC, .-func_080120BC

@ ------------------------------------------------------------
@ func_080120EC  @ ROM 0x0120EC  (32 bytes, 14 ins)  [Stan: func_0801221C @ 0801221C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080120EC
	.type func_080120EC, %function
func_080120EC:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08012108
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	func_0801FCCC
.L08012108:
	pop	{r0}
	bx	r0
	.size func_080120EC, .-func_080120EC

@ ------------------------------------------------------------
@ func_0801210C  @ ROM 0x01210C  (56 bytes, 26 ins)  [Stan: func_0801223C @ 0801223C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801210C
	.type func_0801210C, %function
func_0801210C:
	push	{r4, r5, r6, lr}
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0801213E
	movs	r0, #0xa
	ldrsh	r2, [r4, r0]
	movs	r0, #0xe
	ldrsh	r3, [r4, r0]
	adds	r2, r2, r5
	adds	r3, r3, r6
	adds	r0, r4, #0
	adds	r0, #0x30
	ldrb	r1, [r0]
	adds	r0, r4, #0
	bl	func_08033918
.L0801213E:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0801210C, .-func_0801210C

@ ------------------------------------------------------------
@ func_08012144  @ ROM 0x012144  (42 bytes, 19 ins)  [Stan: func_08012274 @ 08012274]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012144
	.type func_08012144, %function
func_08012144:
	push	{r4, r5, lr}
	adds	r5, r2, #0
	adds	r4, r3, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08012168
	rsbs	r2, r4, #0
	orrs	r2, r4
	lsrs	r2, r2, #0x1f
	adds	r1, r5, #0
	bl	func_08032118
.L08012168:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08012144, .-func_08012144

@ ------------------------------------------------------------
@ func_08012170  @ ROM 0x012170  (28 bytes, 12 ins)  [Stan: func_080122A0 @ 080122A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012170
	.type func_08012170, %function
func_08012170:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08012188
	bl	func_0803215C
.L08012188:
	pop	{r0}
	bx	r0
	.size func_08012170, .-func_08012170

@ ------------------------------------------------------------
@ func_0801218C  @ ROM 0x01218C  (34 bytes, 15 ins)  [Stan: func_080122BC @ 080122BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801218C
	.type func_0801218C, %function
func_0801218C:
	push	{r4, lr}
	adds	r4, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L080121A8
	adds	r1, r4, #0
	bl	func_08032174
.L080121A8:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0801218C, .-func_0801218C

@ ------------------------------------------------------------
@ func_080121B0  @ ROM 0x0121B0  (164 bytes, 80 ins)  [Stan: func_080122E0 @ 080122E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080121B0
	.type func_080121B0, %function
func_080121B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	ldr	r0, [r0, #4]
	mov	sl, r0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r4, [r0]
	mov	ip, r4
	movs	r5, #0xb4
	add	ip, r5
	mov	r8, sp
	ldr	r7, [pc, #0x84]
	ands	r1, r7
	mov	r4, r8
	ldrh	r5, [r4]
	ldr	r6, [pc, #0x80]
	adds	r4, r6, #0
	ands	r4, r5
	orrs	r4, r1
	mov	r5, r8
	strh	r4, [r5]
	lsls	r2, r2, #0x10
	lsrs	r4, r2, #0x10
	movs	r7, #0x3f
	ands	r4, r7
	lsls	r4, r4, #2
	ldrb	r1, [r5, #1]
	mov	sb, r1
	movs	r5, #3
	adds	r1, r5, #0
	mov	r7, sb
	ands	r1, r7
	orrs	r1, r4
	mov	r4, r8
	strb	r1, [r4, #1]
	lsrs	r2, r2, #0x16
	ldr	r7, [pc, #0x50]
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
	ldr	r1, [pc, #0x2c]
	ands	r3, r1
	ldrh	r1, [r7, #4]
	ands	r6, r1
	orrs	r6, r3
	strh	r6, [r7, #4]
	mov	r2, ip
	ldr	r3, [r2]
	mov	r1, sp
	movs	r2, #1
	bl	func_080D30D0
	mov	r0, sl
	bl	func_080D76C0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.size func_080121B0, .-func_080121B0

@ ------------------------------------------------------------
@ func_0801225C  @ ROM 0x01225C  (22 bytes, 10 ins)  [Stan: func_0801238C @ 0801238C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801225C
	.type func_0801225C, %function
func_0801225C:
	push	{r4, lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r4, [r0]
	ldr	r4, [r4, #0x24]
	bl	func_080D30D4
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0801225C, .-func_0801225C

@ ------------------------------------------------------------
@ func_08012274  @ ROM 0x012274  (38 bytes, 18 ins)  [Stan: func_080123A4 @ 080123A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012274
	.type func_08012274, %function
func_08012274:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x28]
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08012294
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0x17
	str	r0, [r1]
.L08012294:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08012274, .-func_08012274

@ ------------------------------------------------------------
@ func_0801229C  @ ROM 0x01229C  (132 bytes, 56 ins)  [Stan: func_080123CC @ 080123CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801229C
	.type func_0801229C, %function
func_0801229C:
	push	{r4, r5, lr}
	adds	r5, r3, #0
	ldr	r4, [r0, #4]
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	adds	r0, #0xbc
	cmp	r1, #1
	beq	.L080122C6
	cmp	r1, #1
	bgt	.L080122B8
	cmp	r1, #0
	beq	.L080122BE
	b	.L080122D4
.L080122B8:
	cmp	r1, #2
	beq	.L080122CE
	b	.L080122D4
.L080122BE:
	adds	r1, r2, #0
	bl	func_08008B74
	b	.L080122D4
.L080122C6:
	adds	r1, r2, #0
	bl	func_08008B90
	b	.L080122D4
.L080122CE:
	adds	r1, r2, #0
	bl	func_08008BB8
.L080122D4:
	adds	r4, #0xbc
	adds	r0, r4, #0
	bl	func_08008CCC
	ldrh	r1, [r5]
	adds	r0, r4, #0
	bl	func_08008C30
	ldrh	r1, [r5, #2]
	adds	r0, r4, #0
	ldr	r2, [pc, #0x34]
	bl	func_08008C40
	movs	r0, #4
	ldrsh	r1, [r5, r0]
	adds	r0, r4, #0
	ldr	r2, [pc, #0x28]
	bl	func_08008C5C
	movs	r1, #6
	ldrsb	r1, [r5, r1]
	adds	r0, r4, #0
	ldr	r2, [pc, #0x1c]
	bl	func_08008C78
	ldrb	r1, [r5, #7]
	adds	r0, r4, #0
	ldr	r2, [pc, #0x14]
	bl	func_08008C94
	ldrb	r1, [r5, #8]
	adds	r0, r4, #0
	ldr	r2, [pc, #8]
	bl	func_08008CB0
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size func_0801229C, .-func_0801229C

@ ------------------------------------------------------------
@ func_08012324  @ ROM 0x012324  (14 bytes, 6 ins)  [Stan: func_08012454 @ 08012454]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012324
	.type func_08012324, %function
func_08012324:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xbc
	bl	func_08008BE8
	pop	{r0}
	bx	r0
	.size func_08012324, .-func_08012324

@ ------------------------------------------------------------
@ func_08012334  @ ROM 0x012334  (96 bytes, 44 ins)  [Stan: func_08012464 @ 08012464]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012334
	.type func_08012334, %function
func_08012334:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r1, #0
	adds	r7, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xd0
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08012358
.L08012346:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801236E
	adds	r4, #4
	cmp	r4, r5
	bne	.L08012346
.L08012358:
	subs	r0, r5, #4
	ldr	r3, [r0]
.L0801235C:
	lsls	r0, r7, #0x10
	lsrs	r1, r0, #0x10
	cmp	r6, #1
	beq	.L08012380
	cmp	r6, #1
	bgt	.L08012372
	cmp	r6, #0
	beq	.L08012378
	b	.L0801238E
.L0801236E:
	ldr	r3, [r4]
	b	.L0801235C
.L08012372:
	cmp	r6, #2
	beq	.L08012388
	b	.L0801238E
.L08012378:
	adds	r0, r3, #0
	bl	func_08008B74
	b	.L0801238E
.L08012380:
	adds	r0, r3, #0
	bl	func_08008B90
	b	.L0801238E
.L08012388:
	adds	r0, r3, #0
	bl	func_08008BB8
.L0801238E:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xF7F6B500
	.word	0xBC01FD2B
	.word	0x00004700
	.size func_08012334, .-func_08012334

@ ------------------------------------------------------------
@ func_080123A0  @ ROM 0x0123A0  (282 bytes, 123 ins)  [Stan: func_080124D0 @ 080124D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080123A0
	.type func_080123A0, %function
func_080123A0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	ldr	r7, [r0, #4]
	adds	r4, r7, #0
	adds	r4, #0xb4
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L080123C2
	cmp	r1, #0
	beq	.L080123C2
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080123C2:
	str	r5, [r4]
	adds	r4, r7, #0
	adds	r4, #0xb8
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L080123E0
	cmp	r1, #0
	beq	.L080123E0
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080123E0:
	str	r5, [r4]
	adds	r0, r7, #0
	adds	r0, #0xac
	ldr	r5, [r0]
	adds	r6, r0, #0
	cmp	r5, #0
	bne	.L0801249A
	adds	r0, #0x3c
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0801244A
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r0, sp, #0x10
	bl	func_08007714
	add	r1, sp, #0x10
	movs	r0, #1
	str	r0, [sp]
	add	r0, sp, #0xc
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0
	bl	func_08050A4C
	adds	r5, r6, #0
	adds	r4, r0, #0
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L08012436
	cmp	r0, #0
	beq	.L08012436
	movs	r1, #3
	bl	func_08050A98
.L08012436:
	str	r4, [r5]
	add	r0, sp, #0x10
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	b	.L0801249A
.L0801244A:
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	func_08008364
	add	r0, sp, #0x10
	bl	func_08007714
	add	r0, sp, #0x10
	str	r5, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0x1f
	movs	r3, #0
	bl	func_08050A4C
	adds	r5, r6, #0
	adds	r4, r0, #0
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L08012488
	cmp	r0, #0
	beq	.L08012488
	movs	r1, #3
	bl	func_08050A98
.L08012488:
	str	r4, [r5]
	add	r0, sp, #0x10
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
.L0801249A:
	ldr	r0, [r6]
	bl	func_08050AC0
	cmp	r0, #3
	beq	.L080124B2
	ldr	r0, [r6]
	bl	func_08050AE8
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0xe
	str	r0, [r1]
.L080124B2:
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080123A0, .-func_080123A0

@ ------------------------------------------------------------
@ func_080124BC  @ ROM 0x0124BC  (102 bytes, 48 ins)  [Stan: func_080125EC @ 080125EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080124BC
	.type func_080124BC, %function
func_080124BC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	adds	r5, r4, #0
	adds	r5, #0xb4
	movs	r6, #0
	ldr	r1, [r5]
	cmp	r6, r1
	beq	.L080124DC
	cmp	r1, #0
	beq	.L080124DC
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080124DC:
	str	r6, [r5]
	adds	r5, r4, #0
	adds	r5, #0xb8
	movs	r6, #0
	ldr	r1, [r5]
	cmp	r6, r1
	beq	.L080124FA
	cmp	r1, #0
	beq	.L080124FA
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080124FA:
	str	r6, [r5]
	adds	r5, r4, #0
	adds	r5, #0xac
	movs	r6, #0
	ldr	r0, [r5]
	cmp	r6, r0
	beq	.L08012512
	cmp	r0, #0
	beq	.L08012512
	movs	r1, #3
	bl	func_08050A98
.L08012512:
	str	r6, [r5]
	ldrh	r1, [r4, #0x10]
	ldr	r0, [pc, #0xc]
	ands	r0, r1
	strh	r0, [r4, #0x10]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000FEFF
	.size func_080124BC, .-func_080124BC

@ ------------------------------------------------------------
@ func_08012528  @ ROM 0x012528  (50 bytes, 21 ins)  [Stan: func_08012658 @ 08012658]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012528
	.type func_08012528, %function
func_08012528:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08012554
	bl	func_08050B00
	adds	r0, r4, #0
	bl	func_080D7740
	adds	r0, r4, #0
	bl	func_080D772C
	adds	r0, r4, #0
	bl	func_080D7718
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0xf
	str	r0, [r1]
.L08012554:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08012528, .-func_08012528

@ ------------------------------------------------------------
@ func_0801255C  @ ROM 0x01255C  (46 bytes, 22 ins)  [Stan: func_0801268C @ 0801268C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801255C
	.type func_0801255C, %function
func_0801255C:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08012584
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, #4
	ldr	r3, [r0]
	adds	r0, r1, #0
	adds	r1, r5, #0
	bl	func_08050B54
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0x10
	str	r0, [r1]
.L08012584:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0801255C, .-func_0801255C

@ ------------------------------------------------------------
@ func_0801258C  @ ROM 0x01258C  (40 bytes, 19 ins)  [Stan: func_080126BC @ 080126BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801258C
	.type func_0801258C, %function
func_0801258C:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r2, [r0]
	cmp	r2, #0
	beq	.L080125AE
	adds	r0, #4
	ldr	r3, [r0]
	adds	r0, r2, #0
	movs	r2, #0x40
	bl	func_08050B54
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0x11
	str	r0, [r1]
.L080125AE:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0801258C, .-func_0801258C

@ ------------------------------------------------------------
@ func_080125B4  @ ROM 0x0125B4  (52 bytes, 24 ins)  [Stan: func_080126E4 @ 080126E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080125B4
	.type func_080125B4, %function
func_080125B4:
	push	{r4, lr}
	ldr	r2, [r0, #4]
	adds	r0, r2, #0
	adds	r0, #0xac
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L080125E2
	subs	r0, #0x20
	ldr	r2, [r0]
	ldr	r3, [pc, #0x20]
	adds	r0, r2, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L080125E2
	ldr	r3, [pc, #0x18]
	adds	r0, r2, r3
	bl	func_0809F874
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08050BF4
.L080125E2:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00002210
	.word	0x00001CD4
	.size func_080125B4, .-func_080125B4

@ ------------------------------------------------------------
@ func_080125F0  @ ROM 0x0125F0  (40 bytes, 19 ins)  [Stan: func_08012720 @ 08012720]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080125F0
	.type func_080125F0, %function
func_080125F0:
	push	{lr}
	ldr	r2, [r0, #4]
	adds	r0, r2, #0
	adds	r0, #0xac
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L08012614
	subs	r0, #0x20
	ldr	r0, [r0]
	ldr	r2, [pc, #0x14]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L08012614
	adds	r0, r3, #0
	bl	func_08050BF4
.L08012614:
	pop	{r0}
	bx	r0
	.word	0x00002210
	.size func_080125F0, .-func_080125F0

@ ------------------------------------------------------------
@ func_0801261C  @ ROM 0x01261C  (20 bytes, 9 ins)  [Stan: func_0801274C @ 0801274C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801261C
	.type func_0801261C, %function
func_0801261C:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L0801262C
	bl	func_08050C00
.L0801262C:
	pop	{r0}
	bx	r0
	.size func_0801261C, .-func_0801261C

@ ------------------------------------------------------------
@ func_08012630  @ ROM 0x012630  (40 bytes, 19 ins)  [Stan: func_08012760 @ 08012760]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012630
	.type func_08012630, %function
func_08012630:
	push	{lr}
	ldr	r2, [r0, #4]
	adds	r0, r2, #0
	adds	r0, #0xac
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L08012654
	subs	r0, #0x20
	ldr	r0, [r0]
	ldr	r2, [pc, #0x14]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08012654
	adds	r0, r3, #0
	bl	func_08050BDC
.L08012654:
	pop	{r0}
	bx	r0
	.word	0x00002210
	.size func_08012630, .-func_08012630

@ ------------------------------------------------------------
@ func_0801265C  @ ROM 0x01265C  (20 bytes, 9 ins)  [Stan: func_0801278C @ 0801278C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801265C
	.type func_0801265C, %function
func_0801265C:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L0801266C
	bl	func_08050BE8
.L0801266C:
	pop	{r0}
	bx	r0
	.size func_0801265C, .-func_0801265C

@ ------------------------------------------------------------
@ func_08012670  @ ROM 0x012670  (166 bytes, 62 ins)  [Stan: func_080127A0 @ 080127A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012670
	.type func_08012670, %function
func_08012670:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08012710
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldr	r2, [r0]
	ldr	r3, [pc, #0x28]
	adds	r0, r2, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08012710
	cmp	r1, #0x1f
	beq	.L08012710
	ldr	r3, [pc, #0x1c]
	adds	r0, r2, r3
	bl	func_080A02B0
	cmp	r0, #0
	beq	.L08012710
	bl	func_0809DED0
	adds	r2, r0, #0
	ldr	r0, [pc, #0x10]
	cmp	r2, r0
	bls	.L080126BC
	movs	r1, #6
	b	.L08012706
	.word	0x00002210
	.word	0x00001CD4
	.word	0x0000EA5F
.L080126BC:
	ldr	r0, [pc, #8]
	cmp	r2, r0
	bls	.L080126CC
	movs	r1, #5
	b	.L08012706
	.word	0xC34F0000
	.byte	0x00
	.byte	0x00
.L080126CC:
	ldr	r0, [pc, #8]
	cmp	r2, r0
	bls	.L080126DC
	movs	r1, #4
	b	.L08012706
	.word	0x9C3F0000
	.byte	0x00
	.byte	0x00
.L080126DC:
	ldr	r0, [pc, #8]
	cmp	r2, r0
	bls	.L080126EC
	movs	r1, #3
	b	.L08012706
	.word	0x752F0000
	.byte	0x00
	.byte	0x00
.L080126EC:
	ldr	r0, [pc, #8]
	cmp	r2, r0
	bls	.L080126FC
	movs	r1, #2
	b	.L08012706
	.word	0x4E1F0000
	.byte	0x00
	.byte	0x00
.L080126FC:
	ldr	r0, [pc, #0x18]
	movs	r1, #0
	cmp	r2, r0
	bls	.L08012706
	movs	r1, #1
.L08012706:
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r0, [r0]
	bl	func_08050C0C
.L08012710:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0000270F
	.size func_08012670, .-func_08012670

@ ------------------------------------------------------------
@ func_0801271C  @ ROM 0x01271C  (20 bytes, 9 ins)  [Stan: func_0801284C @ 0801284C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801271C
	.type func_0801271C, %function
func_0801271C:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L0801272C
	bl	func_08050C18
.L0801272C:
	pop	{r0}
	bx	r0
	.size func_0801271C, .-func_0801271C

@ ------------------------------------------------------------
@ func_08012730  @ ROM 0x012730  (112 bytes, 54 ins)  [Stan: func_08012860 @ 08012860]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012730
	.type func_08012730, %function
func_08012730:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r6, r1, #0
	adds	r5, r3, #0
	ldr	r3, [sp, #0x20]
	ldr	r7, [sp, #0x24]
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08012798
	cmp	r2, #0
	beq	.L08012798
	cmp	r5, #0
	beq	.L08012798
	cmp	r3, #0
	bne	.L0801275E
	adds	r0, #4
	ldr	r0, [r0]
	str	r3, [sp]
	str	r3, [sp, #4]
	b	.L0801276C
.L0801275E:
	cmp	r7, #0
	bne	.L0801277A
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r0, [r0]
	str	r3, [sp]
	str	r7, [sp, #4]
.L0801276C:
	str	r0, [sp, #8]
	adds	r0, r1, #0
	adds	r1, r6, #0
	adds	r3, r5, #0
	bl	func_08050BBC
	b	.L08012790
.L0801277A:
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r0, [r0]
	str	r3, [sp]
	str	r7, [sp, #4]
	str	r0, [sp, #8]
	adds	r0, r1, #0
	adds	r1, r6, #0
	adds	r3, r5, #0
	bl	func_08050BBC
.L08012790:
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0x14
	str	r0, [r1]
.L08012798:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08012730, .-func_08012730

@ ------------------------------------------------------------
@ func_080127A0  @ ROM 0x0127A0  (172 bytes, 83 ins)  [Stan: func_080128D0 @ 080128D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080127A0
	.type func_080127A0, %function
func_080127A0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r5, r1, #0
	adds	r6, r2, #0
	ldr	r1, [sp, #0x24]
	ldr	r7, [sp, #0x28]
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r2, [r0]
	cmp	r2, #0
	beq	.L08012844
	cmp	r5, #0
	beq	.L08012844
	cmp	r6, #0
	beq	.L08012844
	cmp	r3, #0
	bne	.L080127DE
	adds	r0, #4
	ldr	r0, [r0]
	str	r3, [sp]
	str	r3, [sp, #4]
	str	r3, [sp, #8]
	str	r0, [sp, #0xc]
	adds	r0, r2, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	movs	r3, #0
	bl	func_08050B98
	b	.L0801283C
.L080127DE:
	cmp	r1, #0
	bne	.L080127EE
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r0, [r0]
	str	r1, [sp]
	str	r1, [sp, #4]
	b	.L08012812
.L080127EE:
	cmp	r7, #0
	bne	.L08012800
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r0, [r0]
	str	r1, [sp]
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	b	.L08012814
.L08012800:
	ldr	r0, [sp, #0x2c]
	cmp	r0, #0
	bne	.L08012822
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r0, [r0]
	str	r1, [sp]
	str	r7, [sp, #4]
	ldr	r1, [sp, #0x2c]
.L08012812:
	str	r1, [sp, #8]
.L08012814:
	str	r0, [sp, #0xc]
	adds	r0, r2, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_08050B98
	b	.L0801283C
.L08012822:
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r0, [r0]
	str	r1, [sp]
	str	r7, [sp, #4]
	ldr	r1, [sp, #0x2c]
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	adds	r0, r2, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_08050B98
.L0801283C:
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0x14
	str	r0, [r1]
.L08012844:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080127A0, .-func_080127A0

@ ------------------------------------------------------------
@ func_0801284C  @ ROM 0x01284C  (294 bytes, 23 ins)  [Stan: func_0801297C @ 0801297C]
@   refs: 0x08012874
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801284C
	.type func_0801284C, %function
func_0801284C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r1, #0
	add	r1, sp, #0x18
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	mov	r8, r3
	ldrb	r3, [r1]
	ldr	r4, [r0, #4]
	cmp	r5, #4
	bls	.L08012866
	b	.L08012968
.L08012866:
	lsls	r0, r5, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08012874
	.word	0x08012888
	.word	0x0801288E
	.word	0x08012894
	.word	0x08012898
	.word	0x0801289C
	.word	0x27002602
	.word	0x2601E008
	.word	0xE0052700
	.word	0xE0022602
	.word	0xE0002601
	.word	0x27012600
	.word	0xD00B2A01
	.word	0xDC022A01
	.word	0xD0032A00
	.word	0x2A02E05C
	.word	0xE059D008
	.word	0xE0064D00
	.word	0x00001112
	.word	0xE0024D00
	.word	0x00000889
	.word	0x46404D0D
	.word	0xD0192800
	.word	0x30A01C20
	.word	0x1C296800
	.word	0x1C3B1C32
	.word	0xFD52F7F6
	.word	0x319C1C21
	.word	0x60082012
	.word	0x2000314C
	.word	0x21007008
	.word	0xD1002E02
	.word	0x1C202101
	.word	0x700130E9
	.word	0x0000E036
	.word	0x00000444
	.word	0xD0072B00
	.word	0x30A81C20
	.word	0x68016800
	.word	0x680931B8
	.word	0xFBDAF0C0
	.word	0x30A01C20
	.word	0x1C296800
	.word	0x1C3B1C32
	.word	0xFD18F7F6
	.word	0x319C1C21
	.word	0x60082013
	.word	0x30E81C20
	.word	0x70014641
	.word	0x2E022100
	.word	0x2101D100
	.word	0x30E91C20
	.word	0x8A207001
	.word	0x011222E0
	.word	0x43081C11
	.word	0x2E018220
	.word	0x1C20D104
	.word	0x88013060
	.word	0xE0032280
	.word	0x30601C20
	.word	0x22C08801
	.word	0x80014311
.L08012968:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0801284C, .-func_0801284C

@ ------------------------------------------------------------
@ func_08012974  @ ROM 0x012974  (38 bytes, 17 ins)  [Stan: func_08012AA4 @ 08012AA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012974
	.type func_08012974, %function
func_08012974:
	push	{r4, r5, lr}
	sub	sp, #0x34
	adds	r5, r1, #0
	ldr	r4, [r0, #4]
	adds	r0, r2, #0
	mov	r1, sp
	movs	r2, #0
	bl	func_0804E98C
	adds	r4, #0xb0
	ldr	r0, [r4]
	adds	r1, r5, #0
	mov	r2, sp
	bl	func_0803B44C
	add	sp, #0x34
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08012974, .-func_08012974

@ ------------------------------------------------------------
@ func_0801299C  @ ROM 0x01299C  (16 bytes, 7 ins)  [Stan: func_08012ACC @ 08012ACC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801299C
	.type func_0801299C, %function
func_0801299C:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xb0
	ldr	r0, [r0]
	bl	func_0803B44C
	pop	{r0}
	bx	r0
	.size func_0801299C, .-func_0801299C

@ ------------------------------------------------------------
@ func_080129AC  @ ROM 0x0129AC  (38 bytes, 17 ins)  [Stan: func_08012ADC @ 08012ADC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080129AC
	.type func_080129AC, %function
func_080129AC:
	push	{r4, r5, lr}
	sub	sp, #0x34
	adds	r5, r1, #0
	ldr	r4, [r0, #4]
	adds	r0, r2, #0
	mov	r1, sp
	adds	r2, r3, #0
	bl	func_0804E98C
	adds	r4, #0xb0
	ldr	r0, [r4]
	adds	r1, r5, #0
	mov	r2, sp
	bl	func_0803B44C
	add	sp, #0x34
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080129AC, .-func_080129AC

@ ------------------------------------------------------------
@ func_080129D4  @ ROM 0x0129D4  (26 bytes, 11 ins)  [Stan: func_08012B04 @ 08012B04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080129D4
	.type func_080129D4, %function
func_080129D4:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [pc, #0x14]
	ldr	r0, [r0]
	adds	r0, #8
	bl	func_0803F4EC
	adds	r0, r4, #0
	bl	func_080D76F4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0300040C
	.size func_080129D4, .-func_080129D4

@ ------------------------------------------------------------
@ func_080129F4  @ ROM 0x0129F4  (130 bytes, 62 ins)  [Stan: func_08012B24 @ 08012B24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080129F4
	.type func_080129F4, %function
func_080129F4:
	push	{r4, lr}
	ldr	r0, [pc, #0x18]
	ldr	r3, [r0]
	movs	r0, #0xde
	lsls	r0, r0, #2
	adds	r4, r3, r0
	cmp	r2, #1
	beq	.L08012A3A
	cmp	r2, #1
	bgt	.L08012A14
	cmp	r2, #0
	beq	.L08012A1A
	b	.L08012A70
	.word	0x040C0000
	.byte	0x00
	.byte	0x03
.L08012A14:
	cmp	r2, #2
	beq	.L08012A4E
	b	.L08012A70
.L08012A1A:
	ldr	r0, [r4]
	cmp	r0, #1
	bhi	.L08012A70
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r2, r4, r0
	cmp	r2, #0
	beq	.L08012A32
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L08012A32:
	ldr	r0, [r4]
	adds	r0, #1
	str	r0, [r4]
	b	.L08012A70
.L08012A3A:
	movs	r0, #0xe3
	lsls	r0, r0, #2
	adds	r2, r3, r0
	ldr	r0, [r2]
	cmp	r0, #0x27
	bhi	.L08012A70
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r2, r0
	b	.L08012A5E
.L08012A4E:
	movs	r0, #0x9a
	lsls	r0, r0, #3
	adds	r2, r3, r0
	ldr	r0, [r2]
	cmp	r0, #0
	bne	.L08012A70
	ldr	r0, [pc, #0x1c]
	adds	r3, r3, r0
.L08012A5E:
	cmp	r3, #0
	beq	.L08012A6A
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L08012A6A:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08012A70:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000004D4
	.size func_080129F4, .-func_080129F4

@ ------------------------------------------------------------
@ func_08012A7C  @ ROM 0x012A7C  (16 bytes, 8 ins)  [Stan: func_08012BAC @ 08012BAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012A7C
	.type func_08012A7C, %function
func_08012A7C:
	ldr	r0, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #0xe0
	strh	r1, [r2]
	adds	r0, #0x9c
	movs	r1, #0x15
	str	r1, [r0]
	bx	lr
	.size func_08012A7C, .-func_08012A7C

@ ------------------------------------------------------------
@ func_08012A8C  @ ROM 0x012A8C  (140 bytes, 66 ins)
@   refs: 0x080E5274, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012A8C
	.type func_08012A8C, %function
func_08012A8C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #9
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012AF4
	cmp	r1, #0
	beq	.L08012AF4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012AF4:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012B10
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012B10:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5274
	.size func_08012A8C, .-func_08012A8C

@ ------------------------------------------------------------
@ func_08012B20  @ ROM 0x012B20  (154 bytes, 73 ins)  [Stan: func_08012C50 @ 08012C50]
@   refs: 0x080E5264, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012B20
	.type func_08012B20, %function
func_08012B20:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0xa
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	str	r1, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012B92
	cmp	r1, #0
	beq	.L08012B92
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012B92:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012BAE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012BAE:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5264
	.size func_08012B20, .-func_08012B20

@ ------------------------------------------------------------
@ func_08012BC4  @ ROM 0x012BC4  (140 bytes, 66 ins)  [Stan: func_08012CF4 @ 08012CF4]
@   refs: 0x080E5224, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012BC4
	.type func_08012BC4, %function
func_08012BC4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0xb
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012C2C
	cmp	r1, #0
	beq	.L08012C2C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012C2C:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012C48
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012C48:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5224
	.size func_08012BC4, .-func_08012BC4

@ ------------------------------------------------------------
@ func_08012C58  @ ROM 0x012C58  (140 bytes, 66 ins)  [Stan: func_08012D88 @ 08012D88]
@   refs: 0x080E5234, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012C58
	.type func_08012C58, %function
func_08012C58:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0xc
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012CC0
	cmp	r1, #0
	beq	.L08012CC0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012CC0:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012CDC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012CDC:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5234
	.size func_08012C58, .-func_08012C58

@ ------------------------------------------------------------
@ func_08012CEC  @ ROM 0x012CEC  (154 bytes, 73 ins)  [Stan: func_08012E1C @ 08012E1C]
@   refs: 0x080E5254, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012CEC
	.type func_08012CEC, %function
func_08012CEC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0xd
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x78]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x20
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x58]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	movs	r1, #0x51
	str	r1, [r0, #0xc]
	movs	r1, #0x5f
	str	r1, [r0, #0x10]
	str	r2, [r0, #0x14]
	str	r2, [r0, #0x18]
	strb	r2, [r0, #0x1c]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012D62
	cmp	r1, #0
	beq	.L08012D62
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012D62:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012D7E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012D7E:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5254
	.size func_08012CEC, .-func_08012CEC

@ ------------------------------------------------------------
@ func_08012D90  @ ROM 0x012D90  (140 bytes, 66 ins)  [Stan: func_08012EC0 @ 08012EC0]
@   refs: 0x080E5244, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012D90
	.type func_08012D90, %function
func_08012D90:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0xe
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012DF8
	cmp	r1, #0
	beq	.L08012DF8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012DF8:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012E14
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012E14:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5244
	.size func_08012D90, .-func_08012D90

@ ------------------------------------------------------------
@ func_08012E24  @ ROM 0x012E24  (140 bytes, 66 ins)  [Stan: func_0801323C @ 0801323C]
@   refs: 0x080E5214, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012E24
	.type func_08012E24, %function
func_08012E24:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0xf
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012E8C
	cmp	r1, #0
	beq	.L08012E8C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012E8C:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012EA8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012EA8:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5214
	.size func_08012E24, .-func_08012E24

@ ------------------------------------------------------------
@ func_08012EB8  @ ROM 0x012EB8  (142 bytes, 67 ins)  [Stan: func_080132D0 @ 080132D0]
@   refs: 0x080E51D4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012EB8
	.type func_08012EB8, %function
func_08012EB8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x10
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x6c]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x4c]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	str	r2, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012F22
	cmp	r1, #0
	beq	.L08012F22
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012F22:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012F3E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012F3E:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E51D4
	.size func_08012EB8, .-func_08012EB8

@ ------------------------------------------------------------
@ func_08012F50  @ ROM 0x012F50  (140 bytes, 66 ins)  [Stan: func_08013080 @ 08013080]
@   refs: 0x080E51F4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012F50
	.type func_08012F50, %function
func_08012F50:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x11
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08012FB8
	cmp	r1, #0
	beq	.L08012FB8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012FB8:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08012FD4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08012FD4:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E51F4
	.size func_08012F50, .-func_08012F50

@ ------------------------------------------------------------
@ func_08012FE4  @ ROM 0x012FE4  (140 bytes, 66 ins)  [Stan: func_08013114 @ 08013114]
@   refs: 0x080E5204, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08012FE4
	.type func_08012FE4, %function
func_08012FE4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x12
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801304C
	cmp	r1, #0
	beq	.L0801304C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801304C:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013068
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013068:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5204
	.size func_08012FE4, .-func_08012FE4

@ ------------------------------------------------------------
@ func_08013078  @ ROM 0x013078  (142 bytes, 67 ins)  [Stan: func_080131A8 @ 080131A8]
@   refs: 0x080E51E4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013078
	.type func_08013078, %function
func_08013078:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x13
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x6c]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x4c]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	str	r2, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080130E2
	cmp	r1, #0
	beq	.L080130E2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080130E2:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080130FE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080130FE:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E51E4
	.word	0xB087B5F0
	.word	0x20156846
	.word	0x20149000
	.word	0xFA5AF7ED
	.word	0x358C1C35
	.word	0x468C6829
	.word	0x4669AA04
	.word	0xC298C998
	.word	0x6001491A
	.word	0x60414661
	.word	0x32081C02
	.word	0xC998A904
	.word	0x9003C298
	.word	0xF7ED200C
	.word	0x9C03FA45
	.word	0x92032200
	.word	0x682B9404
	.word	0x60014912
	.word	0x60449204
	.word	0x35186083
	.word	0x68291C04
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFFAAF0BF
	.word	0x1C31602C
	.word	0x2018319C
	.word	0x99036008
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFF9CF0BF
	.word	0xBCF0B007
	.word	0x4700BC01
	.word	0x080E52B4
	.word	0x080E51A4
	.word	0xB087B5F0
	.word	0x20166846
	.word	0x20149000
	.word	0xFA10F7ED
	.word	0x358C1C35
	.word	0x468C6829
	.word	0x4669AA04
	.word	0xC298C998
	.word	0x6001491A
	.word	0x60414661
	.word	0x32081C02
	.word	0xC998A904
	.word	0x9003C298
	.word	0xF7ED200C
	.word	0x9C03F9FB
	.word	0x92032200
	.word	0x682B9404
	.word	0x60014912
	.word	0x60449204
	.word	0x35186083
	.word	0x68291C04
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFF60F0BF
	.word	0x1C31602C
	.word	0x2018319C
	.word	0x99036008
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFF52F0BF
	.word	0xBCF0B007
	.word	0x4700BC01
	.word	0x080E52B4
	.word	0x080E51C4
	.size func_08013078, .-func_08013078

@ ------------------------------------------------------------
@ func_08013238  @ ROM 0x013238  (154 bytes, 73 ins)  [Stan: func_08013364 @ 08013364]
@   refs: 0x080E5194, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013238
	.type func_08013238, %function
func_08013238:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0x17
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	str	r1, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080132AA
	cmp	r1, #0
	beq	.L080132AA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080132AA:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080132C6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080132C6:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5194
	.size func_08013238, .-func_08013238

@ ------------------------------------------------------------
@ func_080132DC  @ ROM 0x0132DC  (148 bytes, 70 ins)  [Stan: func_08013408 @ 08013408]
@   refs: 0x080E5194, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080132DC
	.type func_080132DC, %function
func_080132DC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x17
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r4, r6, #0
	adds	r4, #0x8c
	ldr	r1, [r4]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r5, r7}
	stm	r2!, {r3, r5, r7}
	ldr	r1, [pc, #0x70]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r5, r7}
	stm	r2!, {r3, r5, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r3, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r3, [sp, #0x10]
	ldr	r4, [r4]
	movs	r5, #0x80
	lsls	r5, r5, #5
	ldr	r1, [pc, #0x4c]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r3, [r0, #4]
	str	r4, [r0, #8]
	str	r5, [r0, #0xc]
	adds	r5, r6, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801334C
	cmp	r1, #0
	beq	.L0801334C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801334C:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013368
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013368:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5194
	.size func_080132DC, .-func_080132DC

@ ------------------------------------------------------------
@ func_08013378  @ ROM 0x013378  (146 bytes, 69 ins)  [Stan: func_080134A4 @ 080134A4]
@   refs: 0x080E5194, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013378
	.type func_08013378, %function
func_08013378:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x17
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r4, r6, #0
	adds	r4, #0x8c
	ldr	r1, [r4]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r5, r7}
	stm	r2!, {r3, r5, r7}
	ldr	r1, [pc, #0x70]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r5, r7}
	stm	r2!, {r3, r5, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r3, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r3, [sp, #0x10]
	ldr	r4, [r4]
	ldr	r5, [pc, #0x50]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r3, [r0, #4]
	str	r4, [r0, #8]
	str	r5, [r0, #0xc]
	adds	r5, r6, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080133E6
	cmp	r1, #0
	beq	.L080133E6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080133E6:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013402
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013402:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x00001001
	.word	0x080E5194
	.size func_08013378, .-func_08013378

@ ------------------------------------------------------------
@ func_08013418  @ ROM 0x013418  (140 bytes, 66 ins)  [Stan: func_08013544 @ 08013544]
@   refs: 0x080E50F4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013418
	.type func_08013418, %function
func_08013418:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x18
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013480
	cmp	r1, #0
	beq	.L08013480
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013480:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0801349C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801349C:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E50F4
	.size func_08013418, .-func_08013418

@ ------------------------------------------------------------
@ func_080134AC  @ ROM 0x0134AC  (140 bytes, 66 ins)  [Stan: func_080135D8 @ 080135D8]
@   refs: 0x080E5124, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080134AC
	.type func_080134AC, %function
func_080134AC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x19
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013514
	cmp	r1, #0
	beq	.L08013514
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013514:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013530
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013530:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5124
	.size func_080134AC, .-func_080134AC

@ ------------------------------------------------------------
@ func_08013540  @ ROM 0x013540  (140 bytes, 66 ins)  [Stan: func_0801366C @ 0801366C]
@   refs: 0x080E5104, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013540
	.type func_08013540, %function
func_08013540:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x1a
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080135A8
	cmp	r1, #0
	beq	.L080135A8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080135A8:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080135C4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080135C4:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5104
	.size func_08013540, .-func_08013540

@ ------------------------------------------------------------
@ func_080135D4  @ ROM 0x0135D4  (140 bytes, 66 ins)  [Stan: func_08013700 @ 08013700]
@   refs: 0x080E5114, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080135D4
	.type func_080135D4, %function
func_080135D4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x1b
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801363C
	cmp	r1, #0
	beq	.L0801363C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801363C:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013658
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013658:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5114
	.size func_080135D4, .-func_080135D4

@ ------------------------------------------------------------
@ func_08013668  @ ROM 0x013668  (140 bytes, 66 ins)  [Stan: func_08013794 @ 08013794]
@   refs: 0x080E5294, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013668
	.type func_08013668, %function
func_08013668:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x1c
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r3, #0
	str	r3, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r2, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [r0, #4]
	str	r3, [sp, #0x10]
	str	r4, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080136D0
	cmp	r1, #0
	beq	.L080136D0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080136D0:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080136EC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080136EC:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5294
	.size func_08013668, .-func_08013668

@ ------------------------------------------------------------
@ func_080136FC  @ ROM 0x0136FC  (142 bytes, 67 ins)  [Stan: func_08013828 @ 08013828]
@   refs: 0x080E5184, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080136FC
	.type func_080136FC, %function
func_080136FC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x1d
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x6c]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x4c]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	strb	r2, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013766
	cmp	r1, #0
	beq	.L08013766
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013766:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013782
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013782:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5184
	.size func_080136FC, .-func_080136FC

@ ------------------------------------------------------------
@ func_08013794  @ ROM 0x013794  (146 bytes, 69 ins)  [Stan: func_080138C0 @ 080138C0]
@   refs: 0x080E5184, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013794
	.type func_08013794, %function
func_08013794:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x1e
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r4, r6, #0
	adds	r4, #0x8c
	ldr	r1, [r4]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r5, r7}
	stm	r2!, {r3, r5, r7}
	ldr	r1, [pc, #0x70]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r5, r7}
	stm	r2!, {r3, r5, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r3, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r3, [sp, #0x10]
	ldr	r4, [r4]
	movs	r5, #1
	ldr	r1, [pc, #0x50]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r3, [r0, #4]
	str	r4, [r0, #8]
	strb	r5, [r0, #0xc]
	adds	r5, r6, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013802
	cmp	r1, #0
	beq	.L08013802
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013802:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0801381E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801381E:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5184
	.size func_08013794, .-func_08013794

@ ------------------------------------------------------------
@ func_08013830  @ ROM 0x013830  (140 bytes, 66 ins)  [Stan: func_0801395C @ 0801395C]
@   refs: 0x080E5074, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013830
	.type func_08013830, %function
func_08013830:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x1f
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013898
	cmp	r1, #0
	beq	.L08013898
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013898:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080138B4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080138B4:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5074
	.size func_08013830, .-func_08013830

@ ------------------------------------------------------------
@ func_080138C4  @ ROM 0x0138C4  (154 bytes, 73 ins)  [Stan: func_080139F0 @ 080139F0]
@   refs: 0x080E50D4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080138C4
	.type func_080138C4, %function
func_080138C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0x20
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	str	r1, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013936
	cmp	r1, #0
	beq	.L08013936
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013936:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013952
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013952:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E50D4
	.size func_080138C4, .-func_080138C4

@ ------------------------------------------------------------
@ func_08013968  @ ROM 0x013968  (154 bytes, 73 ins)  [Stan: func_08013A94 @ 08013A94]
@   refs: 0x080E50C4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013968
	.type func_08013968, %function
func_08013968:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0x21
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	str	r1, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080139DA
	cmp	r1, #0
	beq	.L080139DA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080139DA:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080139F6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080139F6:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E50C4
	.size func_08013968, .-func_08013968

@ ------------------------------------------------------------
@ func_08013A0C  @ ROM 0x013A0C  (154 bytes, 73 ins)  [Stan: func_08013B38 @ 08013B38]
@   refs: 0x080E50B4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013A0C
	.type func_08013A0C, %function
func_08013A0C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0x22
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	str	r1, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013A7E
	cmp	r1, #0
	beq	.L08013A7E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013A7E:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013A9A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013A9A:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E50B4
	.size func_08013A0C, .-func_08013A0C

@ ------------------------------------------------------------
@ func_08013AB0  @ ROM 0x013AB0  (140 bytes, 66 ins)  [Stan: func_08013BDC @ 08013BDC]
@   refs: 0x080E5084, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013AB0
	.type func_08013AB0, %function
func_08013AB0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x28
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013B18
	cmp	r1, #0
	beq	.L08013B18
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013B18:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013B34
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013B34:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5084
	.size func_08013AB0, .-func_08013AB0

@ ------------------------------------------------------------
@ func_08013B44  @ ROM 0x013B44  (140 bytes, 66 ins)  [Stan: func_08013C70 @ 08013C70]
@   refs: 0x080E5134, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013B44
	.type func_08013B44, %function
func_08013B44:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x2a
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013BAC
	cmp	r1, #0
	beq	.L08013BAC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013BAC:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013BC8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013BC8:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5134
	.size func_08013B44, .-func_08013B44

@ ------------------------------------------------------------
@ func_08013BD8  @ ROM 0x013BD8  (178 bytes, 86 ins)  [Stan: func_08013D04 @ 08013D04]
@   refs: 0x080E5054, 0x080E5064, 0x080E5284
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013BD8
	.type func_08013BD8, %function
func_08013BD8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	lsls	r4, r1, #0x18
	lsrs	r4, r4, #0x18
	ldr	r7, [r0, #4]
	movs	r0, #0x10
	bl	func_080005D4
	mov	r8, r0
	rsbs	r6, r4, #0
	orrs	r6, r4
	asrs	r6, r6, #0x1f
	movs	r0, #2
	ands	r6, r0
	adds	r0, r7, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	mov	sb, r0
	ldr	r0, [pc, #0x88]
	mov	r1, r8
	str	r0, [r1]
	mov	r0, sb
	str	r0, [r1, #4]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r1, [pc, #0x7c]
	str	r1, [r0]
	movs	r1, #0
	strb	r1, [r0, #4]
	adds	r4, r0, #6
	movs	r5, #0x8d
	lsls	r5, r5, #2
	ldrh	r2, [r0, #6]
	ldr	r3, [pc, #0x70]
	adds	r1, r3, #0
	ands	r1, r2
	orrs	r1, r5
	strh	r1, [r0, #6]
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
	ldr	r1, [pc, #0x4c]
	str	r1, [r0]
	mov	r1, sb
	str	r1, [r0, #0xc]
	str	r6, [r0, #0x10]
	mov	r1, r8
	str	r0, [r1, #8]
	str	r6, [r1, #0xc]
	adds	r5, r7, #0
	adds	r5, #0xa4
	mov	r4, r8
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013C74
	cmp	r1, #0
	beq	.L08013C74
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013C74:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E5054
	.word	0x080E5284
	.word	0xFFFFFC00
	.word	0x080E5064
	.size func_08013BD8, .-func_08013BD8

@ ------------------------------------------------------------
@ func_08013C9C  @ ROM 0x013C9C  (154 bytes, 73 ins)  [Stan: func_08013DC8 @ 08013DC8]
@   refs: 0x080E5094, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013C9C
	.type func_08013C9C, %function
func_08013C9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0x2c
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	str	r1, [r0, #0xc]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013D0E
	cmp	r1, #0
	beq	.L08013D0E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013D0E:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013D2A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013D2A:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5094
	.size func_08013C9C, .-func_08013C9C

@ ------------------------------------------------------------
@ func_08013D40  @ ROM 0x013D40  (132 bytes, 62 ins)  [Stan: func_08013E6C @ 08013E6C]
@   refs: 0x080E51B4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013D40
	.type func_08013D40, %function
func_08013D40:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x2d
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r1, r6, #0
	adds	r1, #0x8c
	ldr	r3, [r1]
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r4, r5, r7}
	stm	r2!, {r4, r5, r7}
	ldr	r1, [pc, #0x64]
	str	r1, [r0]
	str	r3, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	str	r0, [sp, #0xc]
	movs	r0, #8
	bl	func_080005D4
	ldr	r3, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r3, [r0, #4]
	adds	r5, r6, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013DA0
	cmp	r1, #0
	beq	.L08013DA0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013DA0:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013DBC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013DBC:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E51B4
	.size func_08013D40, .-func_08013D40

@ ------------------------------------------------------------
@ func_08013DCC  @ ROM 0x013DCC  (140 bytes, 65 ins)  [Stan: func_08013EF8 @ 08013EF8]
@   refs: 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013DCC
	.type func_08013DCC, %function
func_08013DCC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r6, [r0, #4]
	movs	r0, #0x2e
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r1, r6, #0
	adds	r1, #0x8c
	ldr	r3, [r1]
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r4, r5, r7}
	stm	r2!, {r4, r5, r7}
	ldr	r1, [pc, #0x64]
	str	r1, [r0]
	str	r3, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	movs	r1, #0
	str	r1, [sp, #0xc]
	str	r0, [sp, #0x10]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #0x10
	mov	r2, r8
	bl	func_0803B490
	adds	r5, r6, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013E30
	cmp	r1, #0
	beq	.L08013E30
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013E30:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013E4C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013E4C:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.size func_08013DCC, .-func_08013DCC

@ ------------------------------------------------------------
@ func_08013E5C  @ ROM 0x013E5C  (164 bytes, 78 ins)  [Stan: func_08013F88 @ 08013F88]
@   refs: 0x080E50A4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013E5C
	.type func_08013E5C, %function
func_08013E5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x1c
	mov	sb, r1
	mov	r8, r2
	ldr	r7, [r0, #4]
	movs	r0, #0x2b
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r7, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	ldr	r1, [pc, #0x78]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r6}
	stm	r2!, {r3, r4, r6}
	str	r0, [sp, #0xc]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x58]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, sb
	str	r1, [r0, #0xc]
	mov	r3, r8
	strb	r3, [r0, #0x10]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08013ED6
	cmp	r1, #0
	beq	.L08013ED6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013ED6:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08013EF2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08013EF2:
	add	sp, #0x1c
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E50A4
	.size func_08013E5C, .-func_08013E5C

@ ------------------------------------------------------------
@ func_08013F08  @ ROM 0x013F08  (22 bytes, 10 ins)  [Stan: func_08014034 @ 08014034]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F08
	.type func_08013F08, %function
func_08013F08:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x84
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013F08, .-func_08013F08

@ ------------------------------------------------------------
@ func_08013F20  @ ROM 0x013F20  (22 bytes, 10 ins)  [Stan: func_0801404C @ 0801404C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F20
	.type func_08013F20, %function
func_08013F20:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x88
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013F20, .-func_08013F20

@ ------------------------------------------------------------
@ func_08013F38  @ ROM 0x013F38  (22 bytes, 10 ins)  [Stan: func_08014064 @ 08014064]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F38
	.type func_08013F38, %function
func_08013F38:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x8c
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013F38, .-func_08013F38

@ ------------------------------------------------------------
@ func_08013F50  @ ROM 0x013F50  (22 bytes, 10 ins)  [Stan: func_0801407C @ 0801407C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F50
	.type func_08013F50, %function
func_08013F50:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x90
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013F50, .-func_08013F50

@ ------------------------------------------------------------
@ func_08013F68  @ ROM 0x013F68  (22 bytes, 10 ins)  [Stan: func_08014094 @ 08014094]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F68
	.type func_08013F68, %function
func_08013F68:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x94
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013F68, .-func_08013F68

@ ------------------------------------------------------------
@ func_08013F80  @ ROM 0x013F80  (22 bytes, 10 ins)  [Stan: func_080140AC @ 080140AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F80
	.type func_08013F80, %function
func_08013F80:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x98
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013F80, .-func_08013F80

@ ------------------------------------------------------------
@ func_08013F98  @ ROM 0x013F98  (22 bytes, 10 ins)  [Stan: func_080140C4 @ 080140C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013F98
	.type func_08013F98, %function
func_08013F98:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	adds	r2, #0x9c
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08013F98, .-func_08013F98

@ ------------------------------------------------------------
@ func_08013FB0  @ ROM 0x013FB0  (22 bytes, 10 ins)  [Stan: func_080140DC @ 080140DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013FB0
	.type func_08013FB0, %function
func_08013FB0:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	adds	r2, #0xa0
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08013FB0, .-func_08013FB0

@ ------------------------------------------------------------
@ func_08013FC8  @ ROM 0x013FC8  (22 bytes, 10 ins)  [Stan: func_080140F4 @ 080140F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013FC8
	.type func_08013FC8, %function
func_08013FC8:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0x80
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08013FC8, .-func_08013FC8

@ ------------------------------------------------------------
@ func_08013FE0  @ ROM 0x013FE0  (30 bytes, 13 ins)  [Stan: func_0801410C @ 0801410C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08013FE0
	.type func_08013FE0, %function
func_08013FE0:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x40]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08013FE0, .-func_08013FE0

@ ------------------------------------------------------------
@ func_08014000  @ ROM 0x014000  (54 bytes, 25 ins)  [Stan: func_0801412C @ 0801412C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014000
	.type func_08014000, %function
func_08014000:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x48]
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801402E
	adds	r1, r4, #0
	adds	r1, #0x9c
	movs	r0, #0x19
	str	r0, [r1]
	movs	r0, #1
	b	.L08014030
.L0801402E:
	movs	r0, #0
.L08014030:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08014000, .-func_08014000

@ ------------------------------------------------------------
@ func_08014038  @ ROM 0x014038  (52 bytes, 24 ins)  [Stan: func_08014164 @ 08014164]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014038
	.type func_08014038, %function
func_08014038:
	push	{r4, r5, r6, lr}
	adds	r6, r1, #0
	lsls	r5, r2, #0x18
	lsrs	r5, r5, #0x18
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r3, [r1, #0x5c]
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_080D30D0
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	movs	r0, #1
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_08014038, .-func_08014038

@ ------------------------------------------------------------
@ func_0801406C  @ ROM 0x01406C  (42 bytes, 19 ins)  [Stan: func_08014198 @ 08014198]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801406C
	.type func_0801406C, %function
func_0801406C:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x60]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	movs	r0, #1
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0801406C, .-func_0801406C

@ ------------------------------------------------------------
@ func_08014098  @ ROM 0x014098  (40 bytes, 18 ins)  [Stan: func_080141C4 @ 080141C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014098
	.type func_08014098, %function
func_08014098:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x4c]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08014098, .-func_08014098

@ ------------------------------------------------------------
@ func_080140C0  @ ROM 0x0140C0  (40 bytes, 18 ins)  [Stan: func_080141EC @ 080141EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080140C0
	.type func_080140C0, %function
func_080140C0:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x50]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080140C0, .-func_080140C0

@ ------------------------------------------------------------
@ func_080140E8  @ ROM 0x0140E8  (30 bytes, 13 ins)  [Stan: func_08014214 @ 08014214]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080140E8
	.type func_080140E8, %function
func_080140E8:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x54]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_080140E8, .-func_080140E8

@ ------------------------------------------------------------
@ func_08014108  @ ROM 0x014108  (22 bytes, 10 ins)  [Stan: func_08014234 @ 08014234]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014108
	.type func_08014108, %function
func_08014108:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0xa4
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08014108, .-func_08014108

@ ------------------------------------------------------------
@ func_08014120  @ ROM 0x014120  (22 bytes, 10 ins)  [Stan: func_0801424C @ 0801424C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014120
	.type func_08014120, %function
func_08014120:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	adds	r2, #0xa8
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r1}
	bx	r1
	.size func_08014120, .-func_08014120

@ ------------------------------------------------------------
@ func_08014138  @ ROM 0x014138  (42 bytes, 19 ins)  [Stan: func_08014264 @ 08014264]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014138
	.type func_08014138, %function
func_08014138:
	push	{r4, lr}
	adds	r4, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L0801415C
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x38]
	adds	r0, r1, #0
	adds	r1, r4, #0
	bl	func_080D30CC
.L0801415C:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08014138, .-func_08014138

@ ------------------------------------------------------------
@ func_08014164  @ ROM 0x014164  (38 bytes, 17 ins)  [Stan: func_08014290 @ 08014290]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014164
	.type func_08014164, %function
func_08014164:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08014186
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x38]
	adds	r0, r1, #0
	movs	r1, #0
	bl	func_080D30CC
.L08014186:
	pop	{r0}
	bx	r0
	.size func_08014164, .-func_08014164

@ ------------------------------------------------------------
@ func_0801418C  @ ROM 0x01418C  (26 bytes, 12 ins)  [Stan: func_080142B8 @ 080142B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801418C
	.type func_0801418C, %function
func_0801418C:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r3, #0x8c
	lsls	r3, r3, #1
	adds	r2, r2, r3
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_0801418C, .-func_0801418C

@ ------------------------------------------------------------
@ func_080141A8  @ ROM 0x0141A8  (26 bytes, 12 ins)  [Stan: func_080142D4 @ 080142D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080141A8
	.type func_080141A8, %function
func_080141A8:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0x8e
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_080141A8, .-func_080141A8

@ ------------------------------------------------------------
@ func_080141C4  @ ROM 0x0141C4  (16 bytes, 8 ins)  [Stan: func_080142F0 @ 080142F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080141C4
	.type func_080141C4, %function
func_080141C4:
	ldr	r0, [r0, #4]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	movs	r1, #1
	strb	r1, [r0]
	bx	lr
	.word	0x000034C4
	.size func_080141C4, .-func_080141C4

@ ------------------------------------------------------------
@ func_080141D8  @ ROM 0x0141D8  (16 bytes, 8 ins)  [Stan: func_08014304 @ 08014304]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080141D8
	.type func_080141D8, %function
func_080141D8:
	ldr	r0, [r0, #4]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	movs	r1, #0
	strb	r1, [r0]
	bx	lr
	.word	0x000034C4
	.size func_080141D8, .-func_080141D8

@ ------------------------------------------------------------
@ func_080141EC  @ ROM 0x0141EC  (100 bytes, 46 ins)  [Stan: func_08014318 @ 08014318]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080141EC
	.type func_080141EC, %function
func_080141EC:
	push	{r4, r5, r6, r7, lr}
	ldr	r4, [r0, #4]
	adds	r5, r4, #0
	adds	r5, #0xa8
	ldr	r0, [r5]
	ldr	r2, [r0]
	adds	r2, #0xbc
	ldr	r2, [r2]
	bl	func_080D30CC
	adds	r0, r4, #0
	adds	r0, #0xb4
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08014244
	adds	r6, r0, #0
	movs	r7, #0
	ldr	r0, [r5]
	ldr	r1, [r0]
	adds	r1, #0xb0
	ldr	r1, [r1]
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	adds	r3, r4, #0
	adds	r3, #0x8c
	cmp	r0, #0
	bne	.L08014234
	ldr	r0, [r3]
	ldrh	r1, [r0, #0x12]
	lsls	r1, r1, #0x15
	lsrs	r1, r1, #0x1a
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08014236
.L08014234:
	movs	r7, #1
.L08014236:
	adds	r2, r7, #0
	ldr	r1, [r3]
	adds	r1, #0x10
	adds	r0, r6, #0
	adds	r0, #8
	bl	func_0803CB10
.L08014244:
	adds	r0, r4, #0
	bl	func_080D76C0
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080141EC, .-func_080141EC

@ ------------------------------------------------------------
@ func_08014250  @ ROM 0x014250  (140 bytes, 66 ins)  [Stan: func_0801437C @ 0801437C]
@   refs: 0x080E50E4, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014250
	.type func_08014250, %function
func_08014250:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x23
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080142B8
	cmp	r1, #0
	beq	.L080142B8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080142B8:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080142D4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080142D4:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E50E4
	.size func_08014250, .-func_08014250

@ ------------------------------------------------------------
@ func_080142E4  @ ROM 0x0142E4  (162 bytes, 77 ins)  [Stan: func_08014410 @ 08014410]
@   refs: 0x080E5174, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080142E4
	.type func_080142E4, %function
func_080142E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	mov	r8, r1
	ldr	r7, [r0, #4]
	movs	r0, #0x24
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r6, r7, #0
	adds	r6, #0x8c
	ldr	r1, [r6]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	ldr	r1, [pc, #0x7c]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r5, [sp, #0xc]
	movs	r4, #0
	str	r4, [sp, #0xc]
	str	r5, [sp, #0x10]
	mov	r1, r8
	rsbs	r2, r1, #0
	orrs	r2, r1
	lsrs	r2, r2, #0x1f
	ldr	r3, [r6]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r4, [sp, #0x10]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	strb	r2, [r0, #0xc]
	adds	r5, r7, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801435E
	cmp	r1, #0
	beq	.L0801435E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801435E:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0801437A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801437A:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5174
	.size func_080142E4, .-func_080142E4

@ ------------------------------------------------------------
@ func_08014390  @ ROM 0x014390  (140 bytes, 66 ins)  [Stan: func_080144BC @ 080144BC]
@   refs: 0x080E5164, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014390
	.type func_08014390, %function
func_08014390:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x25
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080143F8
	cmp	r1, #0
	beq	.L080143F8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080143F8:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08014414
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08014414:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5164
	.size func_08014390, .-func_08014390

@ ------------------------------------------------------------
@ func_08014424  @ ROM 0x014424  (160 bytes, 76 ins)  [Stan: func_08014550 @ 08014550]
@   refs: 0x080E5154, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014424
	.type func_08014424, %function
func_08014424:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	lsls	r5, r1, #0x18
	lsrs	r5, r5, #0x18
	mov	r8, r5
	ldr	r7, [r0, #4]
	movs	r0, #0x26
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r6, r7, #0
	adds	r6, #0x8c
	ldr	r1, [r6]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	ldr	r1, [pc, #0x74]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	str	r0, [sp, #0xc]
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r6]
	ldr	r1, [pc, #0x54]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	mov	r1, r8
	strb	r1, [r0, #0xc]
	adds	r5, r7, #0
	adds	r5, #0xa4
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801449C
	cmp	r1, #0
	beq	.L0801449C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801449C:
	str	r4, [r5]
	adds	r1, r7, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080144B8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080144B8:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5154
	.size func_08014424, .-func_08014424

@ ------------------------------------------------------------
@ func_080144CC  @ ROM 0x0144CC  (140 bytes, 66 ins)  [Stan: func_080145F8 @ 080145F8]
@   refs: 0x080E5144, 0x080E52B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080144CC
	.type func_080144CC, %function
func_080144CC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	movs	r0, #0x27
	str	r0, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r1, [r5]
	mov	ip, r1
	add	r2, sp, #0x10
	mov	r1, sp
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	ldr	r1, [pc, #0x68]
	str	r1, [r0]
	mov	r1, ip
	str	r1, [r0, #4]
	adds	r2, r0, #0
	adds	r2, #8
	add	r1, sp, #0x10
	ldm	r1!, {r3, r4, r7}
	stm	r2!, {r3, r4, r7}
	str	r0, [sp, #0xc]
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r4, [sp, #0xc]
	movs	r2, #0
	str	r2, [sp, #0xc]
	str	r4, [sp, #0x10]
	ldr	r3, [r5]
	ldr	r1, [pc, #0x48]
	str	r1, [r0]
	str	r2, [sp, #0x10]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	adds	r5, #0x18
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08014534
	cmp	r1, #0
	beq	.L08014534
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08014534:
	str	r4, [r5]
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x18
	str	r0, [r1]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L08014550
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08014550:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E52B4
	.word	0x080E5144
	.word	0x30D06840
	.word	0x00004770
	.size func_080144CC, .-func_080144CC

@ ------------------------------------------------------------
@ func_08014568  @ ROM 0x014568  (26 bytes, 12 ins)  [Stan: func_08014694 @ 08014694]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014568
	.type func_08014568, %function
func_08014568:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r3, #0xa8
	lsls	r3, r3, #1
	adds	r2, r2, r3
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08014568, .-func_08014568

@ ------------------------------------------------------------
@ func_08014584  @ ROM 0x014584  (26 bytes, 12 ins)  [Stan: func_080146B0 @ 080146B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014584
	.type func_08014584, %function
func_08014584:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r3, #0xaa
	lsls	r3, r3, #1
	adds	r2, r2, r3
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08014584, .-func_08014584

@ ------------------------------------------------------------
@ func_080145A0  @ ROM 0x0145A0  (46 bytes, 21 ins)  [Stan: func_080146CC @ 080146CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080145A0
	.type func_080145A0, %function
func_080145A0:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0800C974
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	adds	r1, #0xac
	ldr	r2, [r1]
	adds	r1, r5, #0
	bl	func_080D30CC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080145A0, .-func_080145A0

@ ------------------------------------------------------------
@ func_080145D0  @ ROM 0x0145D0  (1010 bytes, 485 ins)  [Stan: func_080146FC @ 080146FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080145D0
	.type func_080145D0, %function
func_080145D0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x54
	ldr	r5, [r0, #4]
	adds	r0, r5, #0
	adds	r0, #0xea
	movs	r4, #1
	strb	r4, [r0]
	adds	r3, r5, #0
	adds	r3, #0xec
	strh	r1, [r3]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldrh	r0, [r5, #0x10]
	movs	r6, #0x80
	lsls	r6, r6, #1
	adds	r1, r6, #0
	orrs	r0, r1
	strh	r0, [r5, #0x10]
	mov	r1, sp
	ldr	r0, [pc, #0x78]
	strh	r0, [r1]
	strh	r0, [r5, #0x18]
	mov	r0, sp
	movs	r7, #0
	strh	r7, [r0]
	movs	r0, #0
	strh	r0, [r2, #0x10]
	mov	r0, sp
	movs	r1, #0
	strh	r1, [r0]
	strh	r1, [r5, #0x22]
	ldrh	r1, [r3]
	mov	r8, r5
	add	r0, sp, #4
	ldr	r2, [pc, #0x5c]
	movs	r3, #2
	bl	func_08008F68
	add	r2, sp, #4
	mov	sb, r2
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08014680
	cmp	r1, #0
	beq	.L08014640
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014640:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	movs	r7, #3
	lsls	r7, r7, #9
	str	r7, [sp, #0x38]
	movs	r0, #0
	str	r0, [sp, #0x3c]
	movs	r1, #0x1f
	lsls	r1, r1, #0xb
	str	r1, [sp, #0x40]
	adds	r2, r5, #0
	adds	r2, #0x60
	str	r2, [sp, #0x44]
	adds	r3, r5, #0
	adds	r3, #0xee
	str	r3, [sp, #0x30]
	adds	r4, r5, #0
	adds	r4, #0x62
	str	r4, [sp, #0x48]
	adds	r6, r5, #0
	adds	r6, #0xef
	str	r6, [sp, #0x34]
	adds	r7, r5, #0
	adds	r7, #0x9c
	str	r7, [sp, #0x2c]
	b	.L08014774
	.word	0x1F0C0000
	.word	0x00020000
	.byte	0x00
	.byte	0x05
.L08014680:
	str	r1, [sp, #0x4c]
	str	r4, [sp, #0x18]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x14]
	add	r1, sp, #0x18
	add	r0, sp, #0x14
	cmp	r4, #1
	bhs	.L08014696
	adds	r0, r1, #0
.L08014696:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080146B4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080146B8
	mov	r0, sl
	bl	func_080D3378
	b	.L080146B8
.L080146B4:
	movs	r0, #0
	mov	sl, r0
.L080146B8:
	adds	r4, r0, #0
	str	r4, [sp, #0x50]
	mov	r3, r8
	ldr	r2, [r3]
	adds	r3, r4, #0
	movs	r4, #3
	lsls	r4, r4, #9
	str	r4, [sp, #0x38]
	movs	r6, #0
	lsls	r6, r6, #0xc
	str	r6, [sp, #0x3c]
	movs	r7, #0x1f
	lsls	r7, r7, #0xb
	str	r7, [sp, #0x40]
	adds	r0, r5, #0
	adds	r0, #0x60
	str	r0, [sp, #0x44]
	adds	r1, r5, #0
	adds	r1, #0xee
	str	r1, [sp, #0x30]
	adds	r4, r5, #0
	adds	r4, #0x62
	str	r4, [sp, #0x48]
	adds	r6, r5, #0
	adds	r6, #0xef
	str	r6, [sp, #0x34]
	adds	r7, r5, #0
	adds	r7, #0x9c
	str	r7, [sp, #0x2c]
	b	.L08014708
.L080146F4:
	cmp	r3, #0
	beq	.L08014704
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014704:
	adds	r2, #0x10
	adds	r3, #0x10
.L08014708:
	ldr	r0, [sp, #0x4c]
	cmp	r2, r0
	bne	.L080146F4
	adds	r4, r3, #0
	ldr	r0, [sp, #0x18]
	cmp	r0, #1
	bne	.L0801472A
	cmp	r4, #0
	beq	.L08014726
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014726:
	adds	r4, #0x10
	b	.L0801474C
.L0801472A:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0801474A
.L08014732:
	cmp	r2, #0
	beq	.L08014742
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014742:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08014732
.L0801474A:
	adds	r4, r2, #0
.L0801474C:
	mov	r7, r8
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0801475E
.L08014758:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08014758
.L0801475E:
	cmp	r0, #0
	beq	.L08014766
	bl	func_080CFAE4
.L08014766:
	ldr	r0, [sp, #0x50]
	add	r0, sl
	ldr	r1, [sp, #0x50]
	mov	r2, r8
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L08014774:
	ldr	r1, [pc, #0x3c]
	ldr	r3, [sp, #0x38]
	movs	r4, #0xf4
	lsls	r4, r4, #1
	adds	r2, r3, r4
	mov	r8, r5
	lsls	r2, r2, #5
	movs	r6, #0xc0
	lsls	r6, r6, #0x13
	adds	r2, r2, r6
	mov	r0, sp
	movs	r3, #0x20
	bl	func_08008F68
	mov	sl, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080147B8
	cmp	r1, #0
	beq	.L080147AA
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080147AA:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08014884
	.word	0x11110000
	.byte	0x11
	.byte	0x11
.L080147B8:
	str	r1, [sp, #0x4c]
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
	bhs	.L080147D2
	adds	r0, r1, #0
.L080147D2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080147F0
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080147F4
	mov	r0, sb
	bl	func_080D3378
	b	.L080147F4
.L080147F0:
	movs	r0, #0
	mov	sb, r0
.L080147F4:
	adds	r4, r0, #0
	str	r4, [sp, #0x50]
	mov	r6, r8
	ldr	r2, [r6]
	adds	r3, r4, #0
	ldr	r7, [sp, #0x4c]
	cmp	r2, r7
	beq	.L0801481E
.L08014804:
	cmp	r3, #0
	beq	.L08014814
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014814:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x4c]
	cmp	r2, r0
	bne	.L08014804
.L0801481E:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x20]
	cmp	r0, #1
	bne	.L0801483A
	cmp	r4, #0
	beq	.L08014836
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014836:
	adds	r4, #0x10
	b	.L0801485C
.L0801483A:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0801485A
.L08014842:
	cmp	r2, #0
	beq	.L08014852
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014852:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08014842
.L0801485A:
	adds	r4, r2, #0
.L0801485C:
	mov	r7, r8
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0801486E
.L08014868:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08014868
.L0801486E:
	cmp	r0, #0
	beq	.L08014876
	bl	func_080CFAE4
.L08014876:
	ldr	r0, [sp, #0x50]
	add	r0, sb
	ldr	r1, [sp, #0x50]
	mov	r2, r8
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L08014884:
	movs	r3, #0xf0
	lsls	r3, r3, #8
	adds	r0, r3, #0
	ldr	r1, [sp, #0x3c]
	ands	r1, r0
	movs	r4, #0xf4
	lsls	r4, r4, #1
	orrs	r1, r4
	lsls	r0, r1, #0x10
	orrs	r1, r0
	ldr	r6, [sp, #0x40]
	movs	r7, #0xc0
	lsls	r7, r7, #0x13
	adds	r2, r6, r7
	mov	r0, sp
	movs	r3, #0xa0
	lsls	r3, r3, #3
	bl	func_08008F68
	mov	sb, sp
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080148CC
	cmp	r1, #0
	beq	.L080148C4
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080148C4:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0801498C
.L080148CC:
	mov	sl, r1
	movs	r0, #1
	str	r0, [sp, #0x28]
	ldr	r0, [r5]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x24]
	add	r1, sp, #0x28
	add	r0, sp, #0x24
	cmp	r4, #1
	bhs	.L080148E4
	adds	r0, r1, #0
.L080148E4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08014902
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08014906
	mov	r0, r8
	bl	func_080D3378
	b	.L08014906
.L08014902:
	movs	r0, #0
	mov	r8, r0
.L08014906:
	adds	r4, r0, #0
	str	r4, [sp, #0x50]
	ldr	r2, [r5]
	adds	r3, r4, #0
	cmp	r2, sl
	beq	.L0801492A
.L08014912:
	cmp	r3, #0
	beq	.L08014922
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014922:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, sl
	bne	.L08014912
.L0801492A:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x28]
	cmp	r0, #1
	bne	.L08014946
	cmp	r4, #0
	beq	.L08014942
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08014942:
	adds	r4, #0x10
	b	.L08014968
.L08014946:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L08014966
.L0801494E:
	cmp	r2, #0
	beq	.L0801495E
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0801495E:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0801494E
.L08014966:
	adds	r4, r2, #0
.L08014968:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08014978
.L08014972:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08014972
.L08014978:
	cmp	r0, #0
	beq	.L08014980
	bl	func_080CFAE4
.L08014980:
	ldr	r0, [sp, #0x50]
	add	r0, r8
	ldr	r1, [sp, #0x50]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0801498C:
	mov	r1, sp
	ldr	r2, [pc, #0x34]
	adds	r0, r2, #0
	strh	r0, [r1]
	ldr	r3, [sp, #0x44]
	strh	r0, [r3]
	movs	r2, #0
	movs	r0, #0x10
	ldr	r4, [sp, #0x30]
	strb	r0, [r4]
	ldr	r0, [pc, #0x24]
	strh	r0, [r1]
	ldr	r6, [sp, #0x48]
	strh	r0, [r6]
	ldr	r7, [sp, #0x34]
	strb	r2, [r7]
	movs	r0, #0x1a
	ldr	r1, [sp, #0x2c]
	str	r0, [r1]
	add	sp, #0x54
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00003E41
	.word	0x00001010
	.size func_080145D0, .-func_080145D0

@ ------------------------------------------------------------
@ func_080149CC  @ ROM 0x0149CC  (222 bytes, 101 ins)  [Stan: func_08014AF8 @ 08014AF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080149CC
	.type func_080149CC, %function
func_080149CC:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	ldr	r5, [r0, #4]
	adds	r4, r5, #0
	adds	r4, #0xa8
	movs	r6, #0
	ldr	r1, [r4]
	cmp	r6, r1
	beq	.L080149EE
	cmp	r1, #0
	beq	.L080149EE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080149EE:
	str	r6, [r4]
	adds	r4, r5, #0
	adds	r4, #0x8c
	ldr	r0, [r4]
	bl	func_08010F34
	adds	r6, r5, #0
	adds	r6, #0xa8
	ldr	r1, [r4]
	adds	r0, r5, #0
	adds	r0, #0x88
	ldr	r2, [r0]
	mov	r0, sp
	movs	r3, #0
	bl	func_0801F910
	ldr	r1, [sp]
	mov	r0, sp
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	movs	r0, #0
	str	r0, [sp]
	adds	r4, r1, #0
	ldr	r1, [r6]
	adds	r5, r6, #0
	cmp	r4, r1
	beq	.L08014A34
	cmp	r1, #0
	beq	.L08014A34
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08014A34:
	str	r4, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08014A48
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08014A48:
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0x9c
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	ldr	r0, [pc, #0x20]
	ldr	r1, [r0]
	movs	r2, #0xdb
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08014AA2
	adds	r2, #8
	adds	r0, r1, r2
	ldrh	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r1, r0, #0x1b
	cmp	r1, #5
	bhi	.L08014A8C
	movs	r0, #6
	b	.L08014A8E
	.word	0x0300040C
.L08014A8C:
	movs	r0, #0x1e
.L08014A8E:
	subs	r2, r0, r1
	ldr	r0, [r4, #0x14]
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r2, r2, #1
	rsbs	r2, r2, #0
	ldr	r3, [r0, #0x64]
	adds	r0, r4, #0
	bl	func_080D30D0
.L08014AA2:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080149CC, .-func_080149CC

@ ------------------------------------------------------------
@ func_08014AAC  @ ROM 0x014AAC  (52 bytes, 24 ins)  [Stan: func_08014BD8 @ 08014BD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014AAC
	.type func_08014AAC, %function
func_08014AAC:
	push	{r4, r5, lr}
	ldr	r0, [r0, #4]
	movs	r4, #1
	adds	r5, r0, #0
	adds	r5, #0xa8
.L08014AB6:
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08014AD4
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08014AD4:
	adds	r4, #1
	cmp	r4, #0x23
	bls	.L08014AB6
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08014AAC, .-func_08014AAC

@ ------------------------------------------------------------
@ func_08014AE0  @ ROM 0x014AE0  (40 bytes, 18 ins)  [Stan: func_08014C0C @ 08014C0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014AE0
	.type func_08014AE0, %function
func_08014AE0:
	push	{r4, r5, lr}
	adds	r4, r1, #0
	adds	r5, r2, #0
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r3, [r1, #0x64]
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_080D30D0
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08014AE0, .-func_08014AE0

@ ------------------------------------------------------------
@ func_08014B08  @ ROM 0x014B08  (244 bytes, 115 ins)  [Stan: func_08014C34 @ 08014C34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014B08
	.type func_08014B08, %function
func_08014B08:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	adds	r7, r1, #0
	str	r2, [sp, #0x3c]
	ldr	r0, [r0, #4]
	str	r0, [sp, #0x40]
	cmp	r7, #0
	bne	.L08014BEC
	adds	r0, #0x8c
	ldr	r0, [r0]
	mov	sl, r0
	movs	r0, #0x14
	add	sl, r0
	add	r1, sp, #0x34
	ldr	r0, [pc, #0xcc]
	mov	r8, r0
	mov	r0, r8
	ands	r3, r0
	ldrh	r2, [r1]
	ldr	r5, [pc, #0xc8]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r3
	strh	r0, [r1]
	ldr	r2, [sp, #0x64]
	lsls	r2, r2, #0x10
	lsrs	r3, r2, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r3, r0
	lsls	r3, r3, #2
	ldrb	r6, [r1, #1]
	movs	r4, #3
	adds	r0, r4, #0
	ands	r0, r6
	orrs	r0, r3
	strb	r0, [r1, #1]
	lsrs	r2, r2, #0x16
	mov	r3, r8
	ands	r2, r3
	ldrh	r3, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r1, #2]
	ldr	r2, [sp, #0x68]
	lsls	r2, r2, #0x10
	lsrs	r0, r2, #0x10
	mov	r3, sb
	ands	r0, r3
	lsls	r0, r0, #2
	ldrb	r3, [r1, #3]
	ands	r4, r3
	orrs	r4, r0
	strb	r4, [r1, #3]
	lsrs	r2, r2, #0x16
	mov	r0, r8
	ands	r2, r0
	ldrh	r0, [r1, #4]
	ands	r5, r0
	orrs	r5, r2
	strh	r5, [r1, #4]
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	strb	r7, [r4, #6]
	ldr	r3, [sp, #0x3c]
	lsls	r2, r3, #4
	subs	r2, r2, r3
	lsls	r2, r2, #3
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_0809B628
	mov	r0, sl
	mov	r1, sp
	bl	func_08009BEC
	ldr	r4, [sp, #0x40]
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x38]
	movs	r1, #0x2c
	bl	func_080D30CC
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2c
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08014BEC
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08014BEC
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08014BEC:
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.size func_08014B08, .-func_08014B08

@ ------------------------------------------------------------
@ func_08014C04  @ ROM 0x014C04  (42 bytes, 19 ins)  [Stan: func_08014D30 @ 08014D30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014C04
	.type func_08014C04, %function
func_08014C04:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	cmp	r1, #0
	bne	.L08014C28
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x3c]
	movs	r1, #0x2c
	bl	func_080D30CC
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	adds	r0, #0x14
	bl	func_08009C5C
.L08014C28:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08014C04, .-func_08014C04

@ ------------------------------------------------------------
@ func_08014C30  @ ROM 0x014C30  (30 bytes, 13 ins)  [Stan: func_08014D5C @ 08014D5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014C30
	.type func_08014C30, %function
func_08014C30:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x78]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08014C30, .-func_08014C30

@ ------------------------------------------------------------
@ func_08014C50  @ ROM 0x014C50  (30 bytes, 13 ins)  [Stan: func_08014D7C @ 08014D7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014C50
	.type func_08014C50, %function
func_08014C50:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x44]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08014C50, .-func_08014C50

@ ------------------------------------------------------------
@ func_08014C70  @ ROM 0x014C70  (978 bytes, 412 ins)  [Stan: func_08014D9C @ 08014D9C]
@   refs: 0x080EFEA4, 0x080EFEA8, 0x080EFEAC, 0x080EFEB0, 0x080EFEB8, 0x080EFEC8, 0x080EFEDC, 0x080EFEF8 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08014C70
	.type func_08014C70, %function
func_08014C70:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x368]
	add	sp, r4
	ldr	r0, [r0, #4]
	mov	sl, r0
	mov	r4, sl
	adds	r4, #0xf0
	movs	r7, #0
	ldr	r0, [r4]
	cmp	r7, r0
	beq	.L08014C92
	bl	func_08000608
.L08014C92:
	str	r7, [r4]
	mov	r0, sp
	strb	r7, [r0]
	ldr	r1, [pc, #0x34c]
	add	r0, sp, #0x384
	movs	r2, #3
	bl	func_080D314C
	ldr	r1, [pc, #0x348]
	add	r0, sp, #0x388
	movs	r2, #2
	bl	func_080D314C
	ldr	r1, [pc, #0x340]
	add	r0, sp, #0x38c
	movs	r2, #2
	bl	func_080D314C
	mov	sb, sp
	ldr	r0, [pc, #0x338]
	mov	r8, r0
	mov	r0, sp
	bl	func_080D3330
	mov	r1, sp
	adds	r6, r1, r0
	ldr	r1, [pc, #0x330]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014CEA
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014CDC
	adds	r4, r5, #0
.L08014CDC:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	strb	r7, [r0]
.L08014CEA:
	mov	r0, sl
	adds	r0, #0x8c
	ldr	r0, [r0]
	adds	r0, #0x14
	bl	func_08009AFC
	mov	r8, r0
	mov	r6, sb
	mov	r4, r8
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x2f0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014D2A
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014D1A
	adds	r4, r5, #0
.L08014D1A:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014D2A:
	ldr	r0, [pc, #0x2d0]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x2c0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014D5C
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014D4C
	adds	r4, r5, #0
.L08014D4C:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014D5C:
	ldr	r1, [pc, #0x288]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x28c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014D8E
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014D7E
	adds	r4, r5, #0
.L08014D7E:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014D8E:
	ldr	r0, [pc, #0x270]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x25c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014DC0
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014DB0
	adds	r4, r5, #0
.L08014DB0:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014DC0:
	ldr	r1, [pc, #0x224]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x228]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014DF2
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014DE2
	adds	r4, r5, #0
.L08014DE2:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014DF2:
	ldr	r0, [pc, #0x210]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x1f8]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014E24
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014E14
	adds	r4, r5, #0
.L08014E14:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014E24:
	ldr	r1, [pc, #0x1c4]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x1c4]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014E56
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014E46
	adds	r4, r5, #0
.L08014E46:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014E56:
	ldr	r0, [pc, #0x190]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x194]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014E88
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014E78
	adds	r4, r5, #0
.L08014E78:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014E88:
	ldr	r7, [pc, #0x164]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	ldr	r1, [pc, #0x164]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014EB8
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014EA8
	adds	r4, r5, #0
.L08014EA8:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014EB8:
	mov	r0, sl
	movs	r1, #2
	mov	r2, sp
	bl	func_08011914
	mov	r8, sp
	ldr	r7, [pc, #0x128]
	mov	r0, sp
	bl	func_080D3330
	mov	r1, sp
	adds	r6, r1, r0
	ldr	r1, [pc, #0x124]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014EF6
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014EE6
	adds	r4, r5, #0
.L08014EE6:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014EF6:
	mov	r6, r8
	ldr	r0, [pc, #0x10c]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0xf0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014F2A
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014F1A
	adds	r4, r5, #0
.L08014F1A:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014F2A:
	ldr	r1, [pc, #0xbc]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0xc0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014F5C
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014F4C
	adds	r4, r5, #0
.L08014F4C:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014F5C:
	ldr	r0, [pc, #0xac]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x8c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014F8E
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014F7E
	adds	r4, r5, #0
.L08014F7E:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014F8E:
	ldr	r7, [pc, #0x5c]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	ldr	r1, [pc, #0x5c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08014FBE
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08014FAE
	adds	r4, r5, #0
.L08014FAE:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08014FBE:
	movs	r0, #0xe1
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r4, r0, #0
	mov	r1, sp
	bl	func_080D32E0
	mov	r5, sl
	adds	r5, #0xf0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L08014FDC
	bl	func_08000608
.L08014FDC:
	str	r4, [r5]
	mov	r0, sl
	adds	r0, #0xac
	b	.L08015010
	.word	0xFFFFFC70
	.word	0x080EFEA4
	.word	0x080EFEA8
	.word	0x080EFEAC
	.word	0x080EFEB0
	.word	0x00000383
	.word	0x080EFEB8
	.word	0x080EFEC8
	.word	0x080EFEDC
	.word	0x080EFEF8
	.word	0x080EFF0C
.L08015010:
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0801502E
	adds	r0, #4
	ldr	r3, [r0]
	adds	r0, r1, #0
	adds	r1, r4, #0
	movs	r2, #0x80
	lsls	r2, r2, #1
	bl	func_08050B54
	mov	r1, sl
	adds	r1, #0x9c
	movs	r0, #0x10
	str	r0, [r1]
.L0801502E:
	movs	r3, #0xe4
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08014C70, .-func_08014C70

@ ------------------------------------------------------------
@ func_08015044  @ ROM 0x015044  (264 bytes, 117 ins)  [Stan: func_08015210 @ 08015210]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015044
	.type func_08015044, %function
func_08015044:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	ldr	r0, [r0, #4]
	mov	r8, r0
	mov	r5, r8
	adds	r5, #0x8c
	ldr	r0, [r5]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C550
	adds	r6, r0, #0
	movs	r4, #0
	cmp	r4, r6
	bhs	.L080150A6
	mov	r7, r8
	adds	r7, #0xa8
.L0801506A:
	ldr	r0, [r5]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800C874
	cmp	r0, #0
	beq	.L080150A0
	bl	func_0809AF4C
	cmp	r0, #2
	bne	.L080150A0
	ldr	r0, [r7]
	ldr	r2, [r0]
	adds	r1, r4, #0
	adds	r1, #0x2e
	ldr	r2, [r2, #0x3c]
	bl	func_080D30CC
	ldr	r0, [r5]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800C8FC
.L080150A0:
	adds	r4, #1
	cmp	r4, r6
	blo	.L0801506A
.L080150A6:
	mov	r4, r8
	adds	r4, #0x8c
	ldr	r0, [r4]
	ldr	r1, [pc, #0x9c]
	adds	r5, r0, r1
	adds	r0, r5, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	adds	r6, r4, #0
	cmp	r0, #0
	bne	.L080150EC
	adds	r0, r5, #0
	bl	func_0800F1E4
	cmp	r0, #3
	bne	.L080150EC
	ldr	r4, [r6]
	movs	r0, #0x82
	lsls	r0, r0, #3
	adds	r4, r4, r0
	adds	r0, r5, #0
	bl	func_0800F324
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800C874
	cmp	r0, #0
	bne	.L080150EC
	ldr	r0, [r6]
	ldr	r1, [pc, #0x64]
	adds	r0, r0, r1
	bl	func_0800F370
.L080150EC:
	ldr	r0, [r6]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE54
	adds	r7, r0, #0
	movs	r4, #0
	cmp	r4, r7
	bhs	.L08015142
	adds	r5, r6, #0
	mov	r6, r8
	adds	r6, #0xa8
.L08015106:
	ldr	r0, [r5]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800D400
	cmp	r0, #0
	beq	.L0801513C
	bl	func_0809AF4C
	cmp	r0, #2
	bne	.L0801513C
	ldr	r0, [r6]
	ldr	r2, [r0]
	adds	r1, r4, #0
	adds	r1, #0x36
	ldr	r2, [r2, #0x3c]
	bl	func_080D30CC
	ldr	r0, [r5]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800D4B4
.L0801513C:
	adds	r4, #1
	cmp	r4, r7
	blo	.L08015106
.L08015142:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001C2C
	.size func_08015044, .-func_08015044

@ ------------------------------------------------------------
@ func_08015150  @ ROM 0x015150  (978 bytes, 412 ins)  [Stan: func_0801531C @ 0801531C]
@   refs: 0x080EFEA4, 0x080EFEA8, 0x080EFEAC, 0x080EFEB0, 0x080EFEB8, 0x080EFEDC, 0x080EFEF8, 0x080EFF0C ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015150
	.type func_08015150, %function
func_08015150:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x368]
	add	sp, r4
	ldr	r0, [r0, #4]
	mov	sl, r0
	mov	r4, sl
	adds	r4, #0xf0
	movs	r7, #0
	ldr	r0, [r4]
	cmp	r7, r0
	beq	.L08015172
	bl	func_08000608
.L08015172:
	str	r7, [r4]
	mov	r0, sp
	strb	r7, [r0]
	ldr	r1, [pc, #0x34c]
	add	r0, sp, #0x384
	movs	r2, #3
	bl	func_080D314C
	ldr	r1, [pc, #0x348]
	add	r0, sp, #0x388
	movs	r2, #2
	bl	func_080D314C
	ldr	r1, [pc, #0x340]
	add	r0, sp, #0x38c
	movs	r2, #2
	bl	func_080D314C
	mov	sb, sp
	ldr	r0, [pc, #0x338]
	mov	r8, r0
	mov	r0, sp
	bl	func_080D3330
	mov	r1, sp
	adds	r6, r1, r0
	ldr	r1, [pc, #0x330]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080151CA
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080151BC
	adds	r4, r5, #0
.L080151BC:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r6, r4
	strb	r7, [r0]
.L080151CA:
	mov	r0, sl
	adds	r0, #0x8c
	ldr	r0, [r0]
	adds	r0, #0x14
	bl	func_08009AFC
	mov	r8, r0
	mov	r6, sb
	mov	r4, r8
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x2f0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801520A
	adds	r0, r4, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080151FA
	adds	r4, r5, #0
.L080151FA:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801520A:
	ldr	r0, [pc, #0x2d0]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x2c0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801523C
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0801522C
	adds	r4, r5, #0
.L0801522C:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801523C:
	ldr	r1, [pc, #0x288]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x28c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801526E
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0801525E
	adds	r4, r5, #0
.L0801525E:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801526E:
	ldr	r0, [pc, #0x270]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x25c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080152A0
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08015290
	adds	r4, r5, #0
.L08015290:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L080152A0:
	ldr	r1, [pc, #0x224]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x228]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080152D2
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080152C2
	adds	r4, r5, #0
.L080152C2:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L080152D2:
	ldr	r0, [pc, #0x210]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x1f8]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08015304
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080152F4
	adds	r4, r5, #0
.L080152F4:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08015304:
	ldr	r1, [pc, #0x1c4]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x1c4]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08015336
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08015326
	adds	r4, r5, #0
.L08015326:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08015336:
	ldr	r0, [pc, #0x190]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x194]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08015368
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08015358
	adds	r4, r5, #0
.L08015358:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L08015368:
	ldr	r7, [pc, #0x164]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	ldr	r1, [pc, #0x164]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L08015398
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L08015388
	adds	r4, r5, #0
.L08015388:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L08015398:
	mov	r0, sl
	movs	r1, #1
	mov	r2, sp
	bl	func_08011914
	mov	r8, sp
	ldr	r7, [pc, #0x128]
	mov	r0, sp
	bl	func_080D3330
	mov	r1, sp
	adds	r6, r1, r0
	ldr	r1, [pc, #0x124]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L080153D6
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080153C6
	adds	r4, r5, #0
.L080153C6:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L080153D6:
	mov	r6, r8
	ldr	r0, [pc, #0x10c]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0xf0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801540A
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L080153FA
	adds	r4, r5, #0
.L080153FA:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801540A:
	ldr	r1, [pc, #0xbc]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0xc0]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801543C
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0801542C
	adds	r4, r5, #0
.L0801542C:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801543C:
	ldr	r0, [pc, #0xac]
	mov	r8, r0
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r7, r6, r0
	ldr	r1, [pc, #0x8c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801546E
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0801545E
	adds	r4, r5, #0
.L0801545E:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801546E:
	ldr	r7, [pc, #0x5c]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r6, r6, r0
	ldr	r1, [pc, #0x5c]
	subs	r5, r1, r0
	cmp	r5, #0
	beq	.L0801549E
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, r5
	bls	.L0801548E
	adds	r4, r5, #0
.L0801548E:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
.L0801549E:
	movs	r0, #0xe1
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r4, r0, #0
	mov	r1, sp
	bl	func_080D32E0
	mov	r5, sl
	adds	r5, #0xf0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080154BC
	bl	func_08000608
.L080154BC:
	str	r4, [r5]
	mov	r0, sl
	adds	r0, #0xac
	b	.L080154F0
	.word	0xFFFFFC70
	.word	0x080EFEA4
	.word	0x080EFEA8
	.word	0x080EFEAC
	.word	0x080EFEB0
	.word	0x00000383
	.word	0x080EFEB8
	.word	0x080EFF28
	.word	0x080EFEDC
	.word	0x080EFEF8
	.word	0x080EFF0C
.L080154F0:
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0801550E
	adds	r0, #4
	ldr	r3, [r0]
	adds	r0, r1, #0
	adds	r1, r4, #0
	movs	r2, #0x80
	lsls	r2, r2, #1
	bl	func_08050B54
	mov	r1, sl
	adds	r1, #0x9c
	movs	r0, #0x10
	str	r0, [r1]
.L0801550E:
	movs	r3, #0xe4
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08015150, .-func_08015150

@ ------------------------------------------------------------
@ func_08015524  @ ROM 0x015524  (264 bytes, 117 ins)  [Stan: func_08015790 @ 08015790]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015524
	.type func_08015524, %function
func_08015524:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	ldr	r0, [r0, #4]
	mov	r8, r0
	mov	r5, r8
	adds	r5, #0x8c
	ldr	r0, [r5]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800C550
	adds	r6, r0, #0
	movs	r4, #0
	cmp	r4, r6
	bhs	.L08015586
	mov	r7, r8
	adds	r7, #0xa8
.L0801554A:
	ldr	r0, [r5]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800C874
	cmp	r0, #0
	beq	.L08015580
	bl	func_0809AF4C
	cmp	r0, #1
	bne	.L08015580
	ldr	r0, [r7]
	ldr	r2, [r0]
	adds	r1, r4, #0
	adds	r1, #0x2e
	ldr	r2, [r2, #0x3c]
	bl	func_080D30CC
	ldr	r0, [r5]
	movs	r1, #0x82
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800C8FC
.L08015580:
	adds	r4, #1
	cmp	r4, r6
	blo	.L0801554A
.L08015586:
	mov	r4, r8
	adds	r4, #0x8c
	ldr	r0, [r4]
	ldr	r1, [pc, #0x9c]
	adds	r5, r0, r1
	adds	r0, r5, #0
	bl	func_0800F170
	lsls	r0, r0, #0x18
	adds	r6, r4, #0
	cmp	r0, #0
	bne	.L080155CC
	adds	r0, r5, #0
	bl	func_0800F1E4
	cmp	r0, #3
	bne	.L080155CC
	ldr	r4, [r6]
	movs	r0, #0x82
	lsls	r0, r0, #3
	adds	r4, r4, r0
	adds	r0, r5, #0
	bl	func_0800F324
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800C874
	cmp	r0, #0
	bne	.L080155CC
	ldr	r0, [r6]
	ldr	r1, [pc, #0x64]
	adds	r0, r0, r1
	bl	func_0800F370
.L080155CC:
	ldr	r0, [r6]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE54
	adds	r7, r0, #0
	movs	r4, #0
	cmp	r4, r7
	bhs	.L08015622
	adds	r5, r6, #0
	mov	r6, r8
	adds	r6, #0xa8
.L080155E6:
	ldr	r0, [r5]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800D400
	cmp	r0, #0
	beq	.L0801561C
	bl	func_0809AF4C
	cmp	r0, #1
	bne	.L0801561C
	ldr	r0, [r6]
	ldr	r2, [r0]
	adds	r1, r4, #0
	adds	r1, #0x36
	ldr	r2, [r2, #0x3c]
	bl	func_080D30CC
	ldr	r0, [r5]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800D4B4
.L0801561C:
	adds	r4, #1
	cmp	r4, r7
	blo	.L080155E6
.L08015622:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001C2C
	.size func_08015524, .-func_08015524

@ ------------------------------------------------------------
@ func_08015630  @ ROM 0x015630  (46 bytes, 21 ins)  [Stan: func_0801589C @ 0801589C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015630
	.type func_08015630, %function
func_08015630:
	push	{r4, r5, lr}
	lsls	r5, r1, #0x10
	lsrs	r5, r5, #0x10
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r2, [r1, #0x68]
	adds	r1, r5, #0
	bl	func_080D30CC
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08015630, .-func_08015630

@ ------------------------------------------------------------
@ func_08015660  @ ROM 0x015660  (42 bytes, 19 ins)  [Stan: func_080158CC @ 080158CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015660
	.type func_08015660, %function
func_08015660:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0x80
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08015660, .-func_08015660

@ ------------------------------------------------------------
@ func_0801568C  @ ROM 0x01568C  (40 bytes, 18 ins)  [Stan: func_080158F8 @ 080158F8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801568C
	.type func_0801568C, %function
func_0801568C:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x7c]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0801568C, .-func_0801568C

@ ------------------------------------------------------------
@ func_080156B4  @ ROM 0x0156B4  (46 bytes, 21 ins)  [Stan: func_08015920 @ 08015920]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080156B4
	.type func_080156B4, %function
func_080156B4:
	push	{lr}
	adds	r3, r1, #0
	ldr	r1, [r0, #4]
	adds	r0, r3, #0
	subs	r0, #0x24
	cmp	r0, #6
	bhi	.L080156DC
	adds	r0, r1, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r3, #0
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L080156DC
	bl	func_080338B8
	b	.L080156DE
.L080156DC:
	movs	r0, #0
.L080156DE:
	pop	{r1}
	bx	r1
	.size func_080156B4, .-func_080156B4

@ ------------------------------------------------------------
@ func_080156E4  @ ROM 0x0156E4  (32 bytes, 14 ins)  [Stan: func_08015950 @ 08015950]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080156E4
	.type func_080156E4, %function
func_080156E4:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0x84
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_080156E4, .-func_080156E4

@ ------------------------------------------------------------
@ func_08015704  @ ROM 0x015704  (32 bytes, 14 ins)  [Stan: func_08015970 @ 08015970]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015704
	.type func_08015704, %function
func_08015704:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0x88
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08015704, .-func_08015704

@ ------------------------------------------------------------
@ func_08015724  @ ROM 0x015724  (32 bytes, 14 ins)  [Stan: func_08015990 @ 08015990]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015724
	.type func_08015724, %function
func_08015724:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0x8c
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08015724, .-func_08015724

@ ------------------------------------------------------------
@ func_08015744  @ ROM 0x015744  (1134 bytes, 545 ins)  [Stan: func_080159B0 @ 080159B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015744
	.type func_08015744, %function
func_08015744:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x88
	adds	r5, r1, #0
	adds	r6, r2, #0
	ldr	r7, [r0, #4]
	movs	r0, #0
	str	r0, [sp, #8]
	adds	r0, r7, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L0801576E
	b	.L080158AE
.L0801576E:
	ldrh	r1, [r3, #4]
	cmp	r5, #0
	bne	.L08015790
	cmp	r1, #0x33
	ble	.L08015790
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bgt	.L08015790
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r6, r0
	bne	.L080157AA
	movs	r1, #1
	b	.L080157AC
	.word	0x01330000
	.byte	0x00
	.byte	0x00
.L08015790:
	cmp	r5, #1
	bne	.L080157AA
	ldr	r0, [pc, #0x14c]
	cmp	r1, r0
	ble	.L080157AA
	ldr	r0, [pc, #0x14c]
	cmp	r1, r0
	bgt	.L080157AA
	ldr	r2, [pc, #0x148]
	adds	r0, r1, r2
	movs	r1, #1
	cmp	r6, r0
	beq	.L080157AC
.L080157AA:
	movs	r1, #0
.L080157AC:
	cmp	r1, #0
	beq	.L080158AE
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x3c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080157C8
	adds	r0, #7
.L080157C8:
	asrs	r2, r0, #3
	movs	r0, #2
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L080157D4
	adds	r1, #7
.L080157D4:
	asrs	r1, r1, #3
	add	r0, sp, #0x44
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080157FA
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L080157F4
	ldr	r0, [sp, #0x44]
	str	r0, [r1]
.L080157F4:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080157FA:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015804
	adds	r0, #7
.L08015804:
	asrs	r2, r0, #3
	movs	r0, #2
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015810
	adds	r1, #7
.L08015810:
	asrs	r1, r1, #3
	add	r0, sp, #0x48
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015836
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015830
	ldr	r0, [sp, #0x48]
	str	r0, [r1]
.L08015830:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015836:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015840
	adds	r0, #7
.L08015840:
	asrs	r2, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L0801584C
	adds	r1, #7
.L0801584C:
	asrs	r1, r1, #3
	add	r0, sp, #0x4c
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015872
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L0801586C
	ldr	r0, [sp, #0x4c]
	str	r0, [r1]
.L0801586C:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015872:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0801587C
	adds	r0, #7
.L0801587C:
	asrs	r2, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015888
	adds	r1, #7
.L08015888:
	asrs	r1, r1, #3
	add	r0, sp, #0x50
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080158AE
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L080158A8
	ldr	r0, [sp, #0x50]
	str	r0, [r1]
.L080158A8:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080158AE:
	adds	r4, r7, #0
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2b
	bl	func_080D30CC
	adds	r3, r0, #0
	mov	r8, r4
	cmp	r3, #0
	bne	.L080158C8
	b	.L08015A0E
.L080158C8:
	ldrh	r1, [r3, #4]
	cmp	r5, #0
	bne	.L080158F0
	cmp	r1, #0x33
	ble	.L080158F0
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bgt	.L080158F0
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r6, r0
	bne	.L0801590A
	movs	r1, #1
	b	.L0801590C
	.word	0x00000133
	.word	0x00000233
	.word	0xFFFFFECC
.L080158F0:
	cmp	r5, #1
	bne	.L0801590A
	ldr	r0, [pc, #0x148]
	cmp	r1, r0
	ble	.L0801590A
	ldr	r0, [pc, #0x148]
	cmp	r1, r0
	bgt	.L0801590A
	ldr	r2, [pc, #0x144]
	adds	r0, r1, r2
	movs	r1, #1
	cmp	r6, r0
	beq	.L0801590C
.L0801590A:
	movs	r1, #0
.L0801590C:
	cmp	r1, #0
	beq	.L08015A0E
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x54
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015928
	adds	r0, #7
.L08015928:
	asrs	r2, r0, #3
	movs	r0, #2
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015934
	adds	r1, #7
.L08015934:
	asrs	r1, r1, #3
	add	r0, sp, #0x5c
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L0801595A
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015954
	ldr	r0, [sp, #0x5c]
	str	r0, [r1]
.L08015954:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L0801595A:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015964
	adds	r0, #7
.L08015964:
	asrs	r2, r0, #3
	movs	r0, #2
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015970
	adds	r1, #7
.L08015970:
	asrs	r1, r1, #3
	add	r0, sp, #0x60
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015996
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015990
	ldr	r0, [sp, #0x60]
	str	r0, [r1]
.L08015990:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015996:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080159A0
	adds	r0, #7
.L080159A0:
	asrs	r2, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L080159AC
	adds	r1, #7
.L080159AC:
	asrs	r1, r1, #3
	add	r0, sp, #0x64
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080159D2
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L080159CC
	ldr	r0, [sp, #0x64]
	str	r0, [r1]
.L080159CC:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080159D2:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080159DC
	adds	r0, #7
.L080159DC:
	asrs	r2, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L080159E8
	adds	r1, #7
.L080159E8:
	asrs	r1, r1, #3
	add	r0, sp, #0x68
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015A0E
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015A08
	ldr	r0, [sp, #0x68]
	str	r0, [r1]
.L08015A08:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015A0E:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4b
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L08015A24
	b	.L08015B6A
.L08015A24:
	ldrh	r1, [r3, #4]
	cmp	r5, #0
	bne	.L08015A4C
	cmp	r1, #0x33
	ble	.L08015A4C
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bgt	.L08015A4C
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r6, r0
	bne	.L08015A66
	movs	r1, #1
	b	.L08015A68
	.word	0x00000133
	.word	0x00000233
	.word	0xFFFFFECC
.L08015A4C:
	cmp	r5, #1
	bne	.L08015A66
	ldr	r0, [pc, #0x160]
	cmp	r1, r0
	ble	.L08015A66
	ldr	r0, [pc, #0x160]
	cmp	r1, r0
	bgt	.L08015A66
	ldr	r2, [pc, #0x15c]
	adds	r0, r1, r2
	movs	r1, #1
	cmp	r6, r0
	beq	.L08015A68
.L08015A66:
	movs	r1, #0
.L08015A68:
	cmp	r1, #0
	beq	.L08015B6A
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x6c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015A84
	adds	r0, #7
.L08015A84:
	asrs	r2, r0, #3
	movs	r0, #2
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015A90
	adds	r1, #7
.L08015A90:
	asrs	r1, r1, #3
	add	r0, sp, #0x74
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015AB6
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015AB0
	ldr	r0, [sp, #0x74]
	str	r0, [r1]
.L08015AB0:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015AB6:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015AC0
	adds	r0, #7
.L08015AC0:
	asrs	r2, r0, #3
	movs	r0, #2
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015ACC
	adds	r1, #7
.L08015ACC:
	asrs	r1, r1, #3
	add	r0, sp, #0x78
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015AF2
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015AEC
	ldr	r0, [sp, #0x78]
	str	r0, [r1]
.L08015AEC:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015AF2:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015AFC
	adds	r0, #7
.L08015AFC:
	asrs	r2, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015B08
	adds	r1, #7
.L08015B08:
	asrs	r1, r1, #3
	add	r0, sp, #0x7c
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015B2E
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015B28
	ldr	r0, [sp, #0x7c]
	str	r0, [r1]
.L08015B28:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015B2E:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015B38
	adds	r0, #7
.L08015B38:
	asrs	r2, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	cmp	r1, #0
	bge	.L08015B44
	adds	r1, #7
.L08015B44:
	asrs	r1, r1, #3
	add	r0, sp, #0x80
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015B6A
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015B64
	ldr	r0, [sp, #0x80]
	str	r0, [r1]
.L08015B64:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015B6A:
	ldr	r2, [sp, #8]
	movs	r3, #0
	add	r4, sp, #0xc
	cmp	r2, #0
	beq	.L08015B76
	adds	r3, r4, #0
.L08015B76:
	adds	r0, r7, #0
	adds	r0, #0x8c
	ldr	r1, [r0]
	ldr	r0, [pc, #0x40]
	adds	r1, r1, r0
	str	r3, [sp]
	str	r2, [sp, #4]
	add	r0, sp, #0x84
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_0809C96C
	ldr	r0, [sp, #8]
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	adds	r0, r4, #0
	cmp	r0, r1
	beq	.L08015BA6
.L08015BA0:
	adds	r0, #4
	cmp	r0, r1
	bne	.L08015BA0
.L08015BA6:
	add	sp, #0x88
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000133
	.word	0x00000233
	.word	0xFFFFFECC
	.word	0x00002E58
	.size func_08015744, .-func_08015744

@ ------------------------------------------------------------
@ func_08015BC4  @ ROM 0x015BC4  (2336 bytes, 1033 ins)  [Stan: func_08015E30 @ 08015E30]
@   refs: 0x08016404
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08015BC4
	.type func_08015BC4, %function
func_08015BC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe8
	ldr	r0, [r0, #4]
	str	r0, [sp, #0xd8]
	adds	r4, r0, #0
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	func_080D30C8
	adds	r2, r0, #0
	add	r0, sp, #0x3c
	movs	r3, #0
	strb	r3, [r0]
	strb	r3, [r0, #1]
	adds	r1, r2, #0
	subs	r1, #0x34
	adds	r7, r0, #0
	cmp	r1, #0xff
	bls	.L08015BF8
	b	.L08015FE4
.L08015BF8:
	adds	r0, r2, #1
	mov	r8, r0
	adds	r6, r2, #0
	subs	r6, #0x33
	str	r3, [sp, #8]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L08015C16
	b	.L08015D30
.L08015C16:
	ldrh	r1, [r3, #4]
	movs	r2, #0
	cmp	r1, #0x33
	ble	.L08015C2E
	ldr	r0, [pc, #0x314]
	cmp	r1, r0
	bgt	.L08015C2E
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r6, r0
	bne	.L08015C2E
	movs	r2, #1
.L08015C2E:
	cmp	r2, #0
	beq	.L08015D30
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x40
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015C4A
	adds	r0, #7
.L08015C4A:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015C56
	adds	r1, #7
.L08015C56:
	asrs	r1, r1, #3
	add	r0, sp, #0x48
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015C7C
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015C76
	ldr	r0, [sp, #0x48]
	str	r0, [r1]
.L08015C76:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015C7C:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015C86
	adds	r0, #7
.L08015C86:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015C92
	adds	r1, #7
.L08015C92:
	asrs	r1, r1, #3
	add	r0, sp, #0x4c
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015CB8
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015CB2
	ldr	r0, [sp, #0x4c]
	str	r0, [r1]
.L08015CB2:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015CB8:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015CC2
	adds	r0, #7
.L08015CC2:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015CCE
	adds	r1, #7
.L08015CCE:
	asrs	r1, r1, #3
	add	r0, sp, #0x50
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015CF4
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015CEE
	ldr	r0, [sp, #0x50]
	str	r0, [r1]
.L08015CEE:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015CF4:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015CFE
	adds	r0, #7
.L08015CFE:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015D0A
	adds	r1, #7
.L08015D0A:
	asrs	r1, r1, #3
	add	r0, sp, #0x54
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015D30
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015D2A
	ldr	r0, [sp, #0x54]
	str	r0, [r1]
.L08015D2A:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015D30:
	ldr	r4, [sp, #0xd8]
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2b
	bl	func_080D30CC
	adds	r3, r0, #0
	str	r4, [sp, #0xe0]
	cmp	r3, #0
	bne	.L08015D4A
	b	.L08015E64
.L08015D4A:
	ldrh	r1, [r3, #4]
	movs	r2, #0
	cmp	r1, #0x33
	ble	.L08015D62
	ldr	r0, [pc, #0x1e0]
	cmp	r1, r0
	bgt	.L08015D62
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r6, r0
	bne	.L08015D62
	movs	r2, #1
.L08015D62:
	cmp	r2, #0
	beq	.L08015E64
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x58
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015D7E
	adds	r0, #7
.L08015D7E:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015D8A
	adds	r1, #7
.L08015D8A:
	asrs	r1, r1, #3
	add	r0, sp, #0x60
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015DB0
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015DAA
	ldr	r0, [sp, #0x60]
	str	r0, [r1]
.L08015DAA:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015DB0:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015DBA
	adds	r0, #7
.L08015DBA:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015DC6
	adds	r1, #7
.L08015DC6:
	asrs	r1, r1, #3
	add	r0, sp, #0x64
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015DEC
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015DE6
	ldr	r0, [sp, #0x64]
	str	r0, [r1]
.L08015DE6:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015DEC:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015DF6
	adds	r0, #7
.L08015DF6:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015E02
	adds	r1, #7
.L08015E02:
	asrs	r1, r1, #3
	add	r0, sp, #0x68
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015E28
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015E22
	ldr	r0, [sp, #0x68]
	str	r0, [r1]
.L08015E22:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015E28:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015E32
	adds	r0, #7
.L08015E32:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015E3E
	adds	r1, #7
.L08015E3E:
	asrs	r1, r1, #3
	add	r0, sp, #0x6c
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015E64
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015E5E
	ldr	r0, [sp, #0x6c]
	str	r0, [r1]
.L08015E5E:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015E64:
	ldr	r4, [sp, #0xe0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4b
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L08015E7A
	b	.L08015F9E
.L08015E7A:
	ldrh	r1, [r3, #4]
	movs	r2, #0
	cmp	r1, #0x33
	ble	.L08015E92
	ldr	r0, [pc, #0xb0]
	cmp	r1, r0
	bgt	.L08015E92
	adds	r0, r1, #0
	subs	r0, #0x34
	cmp	r6, r0
	bne	.L08015E92
	movs	r2, #1
.L08015E92:
	cmp	r2, #0
	bne	.L08015E98
	b	.L08015F9E
.L08015E98:
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x70
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015EB0
	adds	r0, #7
.L08015EB0:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015EBC
	adds	r1, #7
.L08015EBC:
	asrs	r1, r1, #3
	add	r0, sp, #0x78
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015EE2
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015EDC
	ldr	r0, [sp, #0x78]
	str	r0, [r1]
.L08015EDC:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015EE2:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015EEC
	adds	r0, #7
.L08015EEC:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015EF8
	adds	r1, #7
.L08015EF8:
	asrs	r1, r1, #3
	add	r0, sp, #0x7c
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015F1E
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015F18
	ldr	r0, [sp, #0x7c]
	str	r0, [r1]
.L08015F18:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015F1E:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015F28
	adds	r0, #7
.L08015F28:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	b	.L08015F38
	.word	0x01330000
	.byte	0x00
	.byte	0x00
.L08015F38:
	bge	.L08015F3C
	adds	r1, #7
.L08015F3C:
	asrs	r1, r1, #3
	add	r0, sp, #0x80
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015F62
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015F5C
	ldr	r0, [sp, #0x80]
	str	r0, [r1]
.L08015F5C:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015F62:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08015F6C
	adds	r0, #7
.L08015F6C:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r1, [r4, r3]
	cmp	r1, #0
	bge	.L08015F78
	adds	r1, #7
.L08015F78:
	asrs	r1, r1, #3
	add	r0, sp, #0x84
	strb	r2, [r0]
	strb	r1, [r0, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08015F9E
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r1, sp
	adds	r1, r1, r0
	adds	r1, #8
	cmp	r1, #0
	beq	.L08015F98
	ldr	r0, [sp, #0x84]
	str	r0, [r1]
.L08015F98:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08015F9E:
	movs	r2, #0
	ldr	r0, [sp, #8]
	add	r5, sp, #0xc
	cmp	r0, #0
	beq	.L08015FAA
	adds	r2, r5, #0
.L08015FAA:
	ldr	r4, [sp, #0xd8]
	adds	r4, #0x8c
	ldr	r1, [r4]
	ldr	r3, [pc, #0x2c]
	adds	r1, r1, r3
	str	r2, [sp]
	str	r0, [sp, #4]
	add	r0, sp, #0x88
	movs	r2, #0
	adds	r3, r6, #0
	bl	func_0809C96C
	ldr	r0, [sp, #8]
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	adds	r1, r5, #0
	add	r0, sp, #0x88
	cmp	r1, r2
	bne	.L08015FD8
	b	.L080163DE
.L08015FD8:
	adds	r1, #4
	cmp	r1, r2
	bne	.L08015FD8
	b	.L080163DE
	.word	0x00002E58
.L08015FE4:
	ldr	r1, [pc, #0x318]
	adds	r0, r2, r1
	cmp	r0, #0xff
	bls	.L08015FEE
	b	.L080164D4
.L08015FEE:
	adds	r0, r2, #1
	mov	r8, r0
	adds	r1, #1
	adds	r6, r2, r1
	str	r3, [sp, #8]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L0801600C
	b	.L08016128
.L0801600C:
	ldrh	r1, [r3, #4]
	ldr	r0, [pc, #0x2f4]
	movs	r2, #0
	cmp	r1, r0
	ble	.L08016026
	ldr	r0, [pc, #0x2f0]
	cmp	r1, r0
	bgt	.L08016026
	ldr	r4, [pc, #0x2e0]
	adds	r0, r1, r4
	cmp	r6, r0
	bne	.L08016026
	movs	r2, #1
.L08016026:
	cmp	r2, #0
	beq	.L08016128
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x8c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08016042
	adds	r0, #7
.L08016042:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L0801604E
	adds	r0, #7
.L0801604E:
	asrs	r0, r0, #3
	add	r1, sp, #0x94
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08016074
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L0801606E
	ldr	r0, [r1]
	str	r0, [r2]
.L0801606E:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08016074:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0801607E
	adds	r0, #7
.L0801607E:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L0801608A
	adds	r0, #7
.L0801608A:
	asrs	r0, r0, #3
	add	r1, sp, #0x98
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080160B0
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L080160AA
	ldr	r0, [r1]
	str	r0, [r2]
.L080160AA:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080160B0:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080160BA
	adds	r0, #7
.L080160BA:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L080160C6
	adds	r0, #7
.L080160C6:
	asrs	r0, r0, #3
	add	r1, sp, #0x9c
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080160EC
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L080160E6
	ldr	r0, [r1]
	str	r0, [r2]
.L080160E6:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080160EC:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080160F6
	adds	r0, #7
.L080160F6:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L08016102
	adds	r0, #7
.L08016102:
	asrs	r0, r0, #3
	add	r1, sp, #0xa0
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08016128
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L08016122
	ldr	r0, [r1]
	str	r0, [r2]
.L08016122:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08016128:
	ldr	r4, [sp, #0xd8]
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2b
	bl	func_080D30CC
	adds	r3, r0, #0
	str	r4, [sp, #0xe0]
	cmp	r3, #0
	bne	.L08016142
	b	.L0801625E
.L08016142:
	ldrh	r1, [r3, #4]
	ldr	r0, [pc, #0x1bc]
	movs	r2, #0
	cmp	r1, r0
	ble	.L0801615C
	ldr	r0, [pc, #0x1b8]
	cmp	r1, r0
	bgt	.L0801615C
	ldr	r4, [pc, #0x1ac]
	adds	r0, r1, r4
	cmp	r6, r0
	bne	.L0801615C
	movs	r2, #1
.L0801615C:
	cmp	r2, #0
	beq	.L0801625E
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0xa4
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08016178
	adds	r0, #7
.L08016178:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L08016184
	adds	r0, #7
.L08016184:
	asrs	r0, r0, #3
	add	r1, sp, #0xac
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080161AA
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L080161A4
	ldr	r0, [r1]
	str	r0, [r2]
.L080161A4:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080161AA:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080161B4
	adds	r0, #7
.L080161B4:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L080161C0
	adds	r0, #7
.L080161C0:
	asrs	r0, r0, #3
	add	r1, sp, #0xb0
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080161E6
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L080161E0
	ldr	r0, [r1]
	str	r0, [r2]
.L080161E0:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080161E6:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080161F0
	adds	r0, #7
.L080161F0:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L080161FC
	adds	r0, #7
.L080161FC:
	asrs	r0, r0, #3
	add	r1, sp, #0xb4
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08016222
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L0801621C
	ldr	r0, [r1]
	str	r0, [r2]
.L0801621C:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08016222:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0801622C
	adds	r0, #7
.L0801622C:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L08016238
	adds	r0, #7
.L08016238:
	asrs	r0, r0, #3
	add	r1, sp, #0xb8
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L0801625E
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L08016258
	ldr	r0, [r1]
	str	r0, [r2]
.L08016258:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L0801625E:
	ldr	r4, [sp, #0xe0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4b
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L08016274
	b	.L080163A0
.L08016274:
	ldrh	r1, [r3, #4]
	ldr	r0, [pc, #0x8c]
	movs	r2, #0
	cmp	r1, r0
	ble	.L0801628E
	ldr	r0, [pc, #0x88]
	cmp	r1, r0
	bgt	.L0801628E
	ldr	r4, [pc, #0x78]
	adds	r0, r1, r4
	cmp	r6, r0
	bne	.L0801628E
	movs	r2, #1
.L0801628E:
	cmp	r2, #0
	bne	.L08016294
	b	.L080163A0
.L08016294:
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0xbc
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080162AC
	adds	r0, #7
.L080162AC:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L080162B8
	adds	r0, #7
.L080162B8:
	asrs	r0, r0, #3
	add	r1, sp, #0xc4
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080162DE
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L080162D8
	ldr	r0, [r1]
	str	r0, [r2]
.L080162D8:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080162DE:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L080162E8
	adds	r0, #7
.L080162E8:
	asrs	r2, r0, #3
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L080162F4
	adds	r0, #7
.L080162F4:
	asrs	r0, r0, #3
	add	r1, sp, #0xc8
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	b	.L0801630C
	.word	0xFFFFFECC
	.word	0x00000133
	.word	0x00000233
.L0801630C:
	cmp	r0, #0xb
	bhi	.L08016328
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L08016322
	ldr	r0, [r1]
	str	r0, [r2]
.L08016322:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08016328:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L08016332
	adds	r0, #7
.L08016332:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L0801633E
	adds	r0, #7
.L0801633E:
	asrs	r0, r0, #3
	add	r1, sp, #0xcc
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L08016364
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L0801635E
	ldr	r0, [r1]
	str	r0, [r2]
.L0801635E:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L08016364:
	movs	r1, #4
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0801636E
	adds	r0, #7
.L0801636E:
	asrs	r2, r0, #3
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	cmp	r0, #0
	bge	.L0801637A
	adds	r0, #7
.L0801637A:
	asrs	r0, r0, #3
	add	r1, sp, #0xd0
	strb	r2, [r1]
	strb	r0, [r1, #1]
	ldr	r0, [sp, #8]
	cmp	r0, #0xb
	bhi	.L080163A0
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	cmp	r2, #0
	beq	.L0801639A
	ldr	r0, [r1]
	str	r0, [r2]
.L0801639A:
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
.L080163A0:
	movs	r2, #0
	ldr	r0, [sp, #8]
	add	r5, sp, #0xc
	cmp	r0, #0
	beq	.L080163AC
	adds	r2, r5, #0
.L080163AC:
	ldr	r4, [sp, #0xd8]
	adds	r4, #0x8c
	ldr	r1, [r4]
	ldr	r3, [pc, #0x48]
	adds	r1, r1, r3
	str	r2, [sp]
	str	r0, [sp, #4]
	add	r0, sp, #0xd4
	movs	r2, #1
	adds	r3, r6, #0
	bl	func_0809C96C
	ldr	r0, [sp, #8]
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r2, r2, r0
	adds	r2, #8
	adds	r1, r5, #0
	add	r0, sp, #0xd4
	cmp	r1, r2
	beq	.L080163DE
.L080163D8:
	adds	r1, #4
	cmp	r1, r2
	bne	.L080163D8
.L080163DE:
	ldr	r0, [r0]
	str	r0, [sp, #0x3c]
	ldr	r0, [r4]
	ldr	r4, [pc, #0x14]
	adds	r0, r0, r4
	bl	func_0809D2D8
	cmp	r0, #4
	bhi	.L080164D4
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00002E58
	.word	0x08016404
	.word	0x08016418
	.word	0x08016418
	.word	0x08016418
	.word	0x08016418
	.word	0x08016418
	.word	0x01007838
	.word	0x46823010
	.word	0x7840A80F
	.word	0x1C070100
	.word	0x20083738
	.word	0x37084482
	.word	0x68089938
	.word	0x32B46802
	.word	0xAE029237
	.word	0x46994B29
	.word	0x46494644
	.word	0x8832400C
	.word	0x1C294D27
	.word	0x43214011
	.word	0x46528031
	.word	0x0C220414
	.word	0x469C233F
	.word	0x0092401A
	.word	0x78719239
	.word	0x23034688
	.word	0x46421C19
	.word	0x9A394011
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x0C11043A
	.word	0x40214664
	.word	0x78F40089
	.word	0x430B4023
	.word	0x0D9270F3
	.word	0x400A4649
	.word	0x400D88B1
	.word	0x80B54315
	.word	0x68139A37
	.word	0x22011C31
	.word	0xFE10F0BC
	.word	0xF0C19836
	.word	0x2400F905
	.word	0x68189B38
	.word	0x69496801
	.word	0xFE02F0BC
	.word	0x97001C02
	.word	0x98369401
	.word	0x46532100
	.word	0xF940F0C1
.L080164D4:
	add	sp, #0xe8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x6840B510
	.word	0x34BC1C04
	.word	0x680030A8
	.word	0x22A46801
	.word	0x18890052
	.word	0xF0BC6809
	.word	0x1C01FDE1
	.word	0x0C090409
	.word	0xF7F21C20
	.word	0xBC10FB3F
	.word	0x4700BC01
	.size func_08015BC4, .-func_08015BC4

@ ------------------------------------------------------------
@ func_08016518  @ ROM 0x016518  (40 bytes, 18 ins)  [Stan: func_08016784 @ 08016784]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016518
	.type func_08016518, %function
func_08016518:
	push	{r4, lr}
	ldr	r0, [r0, #4]
	adds	r4, r0, #0
	adds	r4, #0xbc
	adds	r0, r4, #0
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08016538
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_08008C00
	movs	r0, #1
	b	.L0801653A
.L08016538:
	movs	r0, #0
.L0801653A:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08016518, .-func_08016518

@ ------------------------------------------------------------
@ func_08016540  @ ROM 0x016540  (32 bytes, 14 ins)  [Stan: func_080167AC @ 080167AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016540
	.type func_08016540, %function
func_08016540:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0x90
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r1}
	bx	r1
	.size func_08016540, .-func_08016540

@ ------------------------------------------------------------
@ func_08016560  @ ROM 0x016560  (14 bytes, 6 ins)  [Stan: func_080167CC @ 080167CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016560
	.type func_08016560, %function
func_08016560:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xbc
	bl	func_08008CD8
	pop	{r1}
	bx	r1
	.size func_08016560, .-func_08016560

@ ------------------------------------------------------------
@ func_08016570  @ ROM 0x016570  (84 bytes, 37 ins)  [Stan: func_080167DC @ 080167DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016570
	.type func_08016570, %function
func_08016570:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldr	r1, [r0]
	ldr	r2, [pc, #0x48]
	adds	r0, r1, r2
	adds	r1, #0x11
	bl	func_080A0020
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x38]
	movs	r1, #0x23
	bl	func_080D30CC
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x23
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L080165BE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080165BE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r4, #0
	bl	func_080D30C8
.L080165BE:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00001CD4
	.size func_08016570, .-func_08016570

@ ------------------------------------------------------------
@ func_080165C8  @ ROM 0x0165C8  (160 bytes, 13 ins)  [Stan: func_08016834 @ 08016834]
@   refs: 0x080165E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080165C8
	.type func_080165C8, %function
func_080165C8:
	push	{r4, r5, lr}
	adds	r5, r2, #0
	ldr	r4, [r0, #4]
	cmp	r1, #4
	bhi	.L08016662
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080165E0
	.word	0x080165F4
	.word	0x08016618
	.word	0x08016618
	.word	0x0801663E
	.word	0x08016606
	.word	0x30A81C20
	.word	0x68016800
	.word	0x212C6BCA
	.word	0xFD64F0BC
	.word	0x1C20E02D
	.word	0x680030A8
	.word	0x6BCA6801
	.word	0xF0BC212B
	.word	0xE024FD5B
	.word	0x308C1C20
	.word	0x21BE6800
	.word	0x184000C9
	.word	0xF7F71C29
	.word	0x1C20F8E1
	.word	0x680030A8
	.word	0x1C296802
	.word	0x6BD23136
	.word	0xFD48F0BC
	.word	0x1C20E011
	.word	0x6800308C
	.word	0x00C92182
	.word	0x1C291840
	.word	0xFA86F7F6
	.word	0x30A81C20
	.word	0x68026800
	.word	0x312E1C29
	.word	0xF0BC6BD2
	.byte	0x35
	.byte	0xFD
.L08016662:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080165C8, .-func_080165C8

@ ------------------------------------------------------------
@ func_08016668  @ ROM 0x016668  (552 bytes, 20 ins)  [Stan: func_080168D4 @ 080168D4]
@   refs: 0x08016688
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016668
	.type func_08016668, %function
func_08016668:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	ldr	r6, [r0, #4]
	cmp	r1, #4
	bls	.L08016678
	b	.L08016884
.L08016678:
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08016688
	.word	0x0801669C
	.word	0x08016700
	.word	0x08016700
	.word	0x08016796
	.word	0x08016826
	.word	0x34A81C34
	.word	0x68016820
	.word	0x212C6C0A
	.word	0xFD10F0BC
	.word	0xD0002800
	.word	0x6820E0E8
	.word	0x6B8A6801
	.word	0xF0BC212C
	.word	0x6820FD07
	.word	0x6C0A6801
	.word	0xF0BC212C
	.word	0x1C04FD01
	.word	0xD00C2C00
	.word	0x6A816960
	.word	0xF0BC1C20
	.word	0x0600FCF7
	.word	0xD1042800
	.word	0x6A016960
	.word	0xF0BC1C20
	.word	0x2C00FCEF
	.word	0xE0C9D100
	.word	0x21021C20
	.word	0x009222BC
	.word	0xF0092384
	.word	0xE0C1FA87
	.word	0x348C1C34
	.word	0x21BE6820
	.word	0x184000C9
	.word	0xFC94F7F6
	.word	0x20011C07
	.word	0x46A04240
	.word	0xD1004287
	.word	0x6820E0B2
	.word	0x00C921BE
	.word	0xF7F71840
	.word	0x1C3DF887
	.word	0x341C3536
	.word	0x68016820
	.word	0x1C296B8A
	.word	0xFCC8F0BC
	.word	0x68016820
	.word	0x1C296C0A
	.word	0xFCC2F0BC
	.word	0x2D001C05
	.word	0x6968D00C
	.word	0x1C286A81
	.word	0xFCB8F0BC
	.word	0x28000600
	.word	0x6968D104
	.word	0x1C286A01
	.word	0xFCB0F0BC
	.word	0x68014640
	.word	0x00C020BE
	.word	0x466C1809
	.word	0x1C3A4668
	.word	0xFC6CF7F6
	.word	0xD1002D00
	.word	0x4668E080
	.word	0x5E422100
	.word	0x5E232002
	.word	0x21251C28
	.word	0xFA3CF009
	.word	0x1C34E076
	.word	0x6820348C
	.word	0x00C92182
	.word	0xF7F51840
	.word	0x1C07FF89
	.word	0x42402001
	.word	0x428746A0
	.word	0x6820D068
	.word	0x00C92182
	.word	0xF7F61840
	.word	0x1C3DF9F1
	.word	0x341C352E
	.word	0x68016820
	.word	0x1C296B8A
	.word	0xFC7EF0BC
	.word	0x68016820
	.word	0x1C296C0A
	.word	0xFC78F0BC
	.word	0x2C001C04
	.word	0x6960D00C
	.word	0x1C206A81
	.word	0xFC6EF0BC
	.word	0x28000600
	.word	0x6960D104
	.word	0x1C206A01
	.word	0xFC66F0BC
	.word	0x68014640
	.word	0x00C02082
	.word	0xAD011809
	.word	0x1C3A1C28
	.word	0xFF60F7F5
	.word	0xD0372C00
	.word	0x5E6A2100
	.word	0x5E2B2002
	.word	0x21111C20
	.word	0xF9F4F009
	.word	0x1C34E02E
	.word	0x682034A8
	.word	0x6C0A6801
	.word	0xF0BC212B
	.word	0x2800FC4B
	.word	0x6820D124
	.word	0x6B8A6801
	.word	0xF0BC212B
	.word	0x6820FC43
	.word	0x6C0A6801
	.word	0xF0BC212B
	.word	0x1C04FC3D
	.word	0xD00C2C00
	.word	0x6A816960
	.word	0xF0BC1C20
	.word	0x0600FC33
	.word	0xD1042800
	.word	0x6A016960
	.word	0xF0BC1C20
	.word	0x2C00FC2B
	.word	0x1C20D006
	.word	0x22BF2102
	.word	0x23520052
	.word	0xF9C4F009
.L08016884:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08016668, .-func_08016668

@ ------------------------------------------------------------
@ func_08016890  @ ROM 0x016890  (166 bytes, 16 ins)  [Stan: func_08016AFC @ 08016AFC]
@   refs: 0x080168A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016890
	.type func_08016890, %function
func_08016890:
	push	{lr}
	ldr	r2, [r0, #4]
	cmp	r1, #4
	bhi	.L080168DE
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080168A8
	.word	0x080168BC
	.word	0x0801690C
	.word	0x0801690C
	.word	0x0801691E
	.word	0x080168EC
	.word	0x308C1C10
	.word	0x49086802
	.word	0x78011850
	.word	0x40082002
	.word	0xD1192800
	.word	0x18504905
	.word	0x20047801
	.word	0x28004008
	.byte	0x12
	.byte	0xD1
.L080168DE:
	movs	r1, #1
	rsbs	r1, r1, #0
	b	.L08016930
	.word	0x0000219A
	.word	0x000021A1
	.word	0x308C1C10
	.word	0x49056800
	.word	0x78011840
	.word	0x40082010
	.word	0x42492101
	.word	0xD0152800
	.word	0xE0132100
	.word	0x0000219C
	.word	0x308C1C10
	.word	0x21BE6800
	.word	0x184000C9
	.word	0xFB8EF7F6
	.word	0x1C10E007
	.word	0x6800308C
	.word	0x00C92182
	.word	0xF7F51840
	.word	0x1C01FEC5
.L08016930:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_08016890, .-func_08016890

@ ------------------------------------------------------------
@ func_08016938  @ ROM 0x016938  (26 bytes, 12 ins)  [Stan: func_08016BA4 @ 08016BA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016938
	.type func_08016938, %function
func_08016938:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r3, #0x86
	lsls	r3, r3, #1
	adds	r2, r2, r3
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08016938, .-func_08016938

@ ------------------------------------------------------------
@ func_08016954  @ ROM 0x016954  (26 bytes, 12 ins)  [Stan: func_08016BC0 @ 08016BC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016954
	.type func_08016954, %function
func_08016954:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r3, #0x88
	lsls	r3, r3, #1
	adds	r2, r2, r3
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08016954, .-func_08016954

@ ------------------------------------------------------------
@ func_08016970  @ ROM 0x016970  (22 bytes, 10 ins)  [Stan: func_08016BDC @ 08016BDC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016970
	.type func_08016970, %function
func_08016970:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r1, #0xfc
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08016970, .-func_08016970

@ ------------------------------------------------------------
@ func_08016988  @ ROM 0x016988  (26 bytes, 12 ins)  [Stan: func_08016BF4 @ 08016BF4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016988
	.type func_08016988, %function
func_08016988:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08016988, .-func_08016988

@ ------------------------------------------------------------
@ func_080169A4  @ ROM 0x0169A4  (26 bytes, 12 ins)  [Stan: func_08016C10 @ 08016C10]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080169A4
	.type func_080169A4, %function
func_080169A4:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_080169A4, .-func_080169A4

@ ------------------------------------------------------------
@ func_080169C0  @ ROM 0x0169C0  (26 bytes, 11 ins)  [Stan: func_08016C2C @ 08016C2C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080169C0
	.type func_080169C0, %function
func_080169C0:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x5d
	bl	func_080D30CC
	bl	func_0803854C
	pop	{r0}
	bx	r0
	.size func_080169C0, .-func_080169C0

@ ------------------------------------------------------------
@ func_080169DC  @ ROM 0x0169DC  (36 bytes, 16 ins)  [Stan: func_08016C48 @ 08016C48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080169DC
	.type func_080169DC, %function
func_080169DC:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x5d
	bl	func_080D30CC
	bl	func_0803855C
	adds	r4, #0x9c
	movs	r0, #0x1c
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080169DC, .-func_080169DC

@ ------------------------------------------------------------
@ func_08016A00  @ ROM 0x016A00  (26 bytes, 11 ins)  [Stan: func_08016C6C @ 08016C6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016A00
	.type func_08016A00, %function
func_08016A00:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x5d
	bl	func_080D30CC
	bl	func_08038580
	pop	{r0}
	bx	r0
	.size func_08016A00, .-func_08016A00

@ ------------------------------------------------------------
@ func_08016A1C  @ ROM 0x016A1C  (36 bytes, 16 ins)  [Stan: func_08016C88 @ 08016C88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016A1C
	.type func_08016A1C, %function
func_08016A1C:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x5d
	bl	func_080D30CC
	bl	func_08038590
	adds	r4, #0x9c
	movs	r0, #0x1b
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08016A1C, .-func_08016A1C

@ ------------------------------------------------------------
@ func_08016A40  @ ROM 0x016A40  (32 bytes, 14 ins)  [Stan: func_08016CAC @ 08016CAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016A40
	.type func_08016A40, %function
func_08016A40:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0xa8
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08016A40, .-func_08016A40

@ ------------------------------------------------------------
@ func_08016A60  @ ROM 0x016A60  (32 bytes, 14 ins)  [Stan: func_08016CCC @ 08016CCC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016A60
	.type func_08016A60, %function
func_08016A60:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0xac
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08016A60, .-func_08016A60

@ ------------------------------------------------------------
@ func_08016A80  @ ROM 0x016A80  (70 bytes, 31 ins)  [Stan: func_08016CEC @ 08016CEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016A80
	.type func_08016A80, %function
func_08016A80:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	ldr	r4, [r0, #4]
	adds	r4, #0xa8
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x38]
	adds	r1, r5, #0
	bl	func_080D30CC
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r5, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08016AC0
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08016AC0
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08016AC0:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08016A80, .-func_08016A80

@ ------------------------------------------------------------
@ func_08016AC8  @ ROM 0x016AC8  (20 bytes, 9 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016AC8
	.type func_08016AC8, %function
func_08016AC8:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x3c]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08016AC8, .-func_08016AC8

@ ------------------------------------------------------------
@ func_08016ADC  @ ROM 0x016ADC  (52 bytes, 25 ins)  [Stan: func_08016D48 @ 08016D48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016ADC
	.type func_08016ADC, %function
func_08016ADC:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [pc, #0x1c]
	ldr	r1, [r1]
	movs	r2, #0xdb
	lsls	r2, r2, #2
	adds	r1, r1, r2
	ldrh	r3, [r0, #4]
	adds	r4, #0x8c
	ldr	r2, [r4]
	movs	r0, #1
	strb	r0, [r1]
	str	r3, [r1, #4]
	ldrh	r0, [r2, #0x12]
	strh	r0, [r1, #8]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0300040C
	.size func_08016ADC, .-func_08016ADC

@ ------------------------------------------------------------
@ func_08016B14  @ ROM 0x016B14  (24 bytes, 12 ins)  [Stan: func_08016D80 @ 08016D80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016B14
	.type func_08016B14, %function
func_08016B14:
	ldr	r0, [pc, #0x14]
	ldr	r0, [r0]
	movs	r1, #0xdb
	lsls	r1, r1, #2
	adds	r0, r0, r1
	movs	r1, #0
	strb	r1, [r0]
	movs	r1, #0x8d
	lsls	r1, r1, #2
	str	r1, [r0, #4]
	bx	lr
	movs	r0, r0
	.word	0x0300040C
	.size func_08016B14, .-func_08016B14

@ ------------------------------------------------------------
@ func_08016B30  @ ROM 0x016B30  (16 bytes, 8 ins)  [Stan: func_08016D9C @ 08016D9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016B30
	.type func_08016B30, %function
func_08016B30:
	ldr	r0, [pc, #0xc]
	ldr	r0, [r0]
	movs	r1, #0xdb
	lsls	r1, r1, #2
	adds	r0, r0, r1
	ldr	r0, [r0, #4]
	bx	lr
	movs	r0, r0
	.word	0x0300040C
	.size func_08016B30, .-func_08016B30

@ ------------------------------------------------------------
@ func_08016B44  @ ROM 0x016B44  (202 bytes, 86 ins)  [Stan: func_08016DB0 @ 08016DB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016B44
	.type func_08016B44, %function
func_08016B44:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	ldr	r6, [r0, #4]
	adds	r0, r6, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	adds	r7, r0, #0
	ldr	r0, [r7, #0x14]
	mov	r8, r0
	adds	r5, r6, #0
	adds	r5, #0x8c
	ldr	r0, [r5]
	ldr	r1, [pc, #0x58]
	adds	r0, r0, r1
	bl	func_0809A50C
	adds	r4, r0, #0
	adds	r4, #2
	bl	func_080D099C
	adds	r1, r4, #0
	bl	func_080D0706
	cmp	r0, #0
	beq	.L08016BC8
	cmp	r0, #1
	beq	.L08016BD2
	subs	r2, r0, #2
	ldr	r1, [r5]
	ldr	r0, [pc, #0x34]
	adds	r1, r1, r0
	add	r0, sp, #4
	bl	func_0809A540
	add	r4, sp, #4
	ldrh	r0, [r4]
	cmp	r0, #0
	beq	.L08016BDC
	adds	r1, r0, #0
	subs	r1, #1
	add	r0, sp, #0x18
	bl	func_0800DC88
	ldrh	r1, [r4, #2]
	lsls	r1, r1, #0x18
	asrs	r1, r1, #0x18
	movs	r2, #4
	ldrsb	r2, [r4, r2]
	add	r0, sp, #0x18
	bl	func_0800DDEC
	mov	r0, sp
	add	r1, sp, #0x18
	movs	r2, #3
	bl	func_080D314C
	b	.L08016BE4
	.word	0x00002214
.L08016BC8:
	mov	r0, sp
	movs	r1, #0x3f
	bl	func_0800DC88
	b	.L08016BE4
.L08016BD2:
	mov	r0, sp
	movs	r1, #0x40
	bl	func_0800DC88
	b	.L08016BE4
.L08016BDC:
	mov	r0, sp
	movs	r1, #0x40
	bl	func_0800DC88
.L08016BE4:
	mov	r0, sp
	mov	r1, sp
	movs	r2, #3
	bl	func_080D314C
	mov	r1, r8
	ldr	r2, [r1, #0x58]
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_080D30CC
	adds	r1, r6, #0
	adds	r1, #0x9c
	movs	r0, #0x19
	str	r0, [r1]
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08016B44, .-func_08016B44

@ ------------------------------------------------------------
@ func_08016C10  @ ROM 0x016C10  (30 bytes, 13 ins)  [Stan: func_08016E7C @ 08016E7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016C10
	.type func_08016C10, %function
func_08016C10:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x6c]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.size func_08016C10, .-func_08016C10

@ ------------------------------------------------------------
@ func_08016C30  @ ROM 0x016C30  (40 bytes, 18 ins)  [Stan: func_08016E9C @ 08016E9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016C30
	.type func_08016C30, %function
func_08016C30:
	push	{r4, lr}
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x70]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08016C30, .-func_08016C30

@ ------------------------------------------------------------
@ func_08016C58  @ ROM 0x016C58  (44 bytes, 21 ins)  [Stan: func_08016EC4 @ 08016EC4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016C58
	.type func_08016C58, %function
func_08016C58:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	ldr	r6, [sp, #0x1c]
	ldr	r5, [sp, #0x20]
	lsls	r5, r5, #0x10
	lsrs	r5, r5, #0x10
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r4, [r0]
	movs	r7, #0xb0
	lsls	r7, r7, #1
	adds	r4, r4, r7
	str	r6, [sp]
	str	r5, [sp, #4]
	ldr	r4, [r4]
	bl	func_080D30D4
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08016C58, .-func_08016C58

@ ------------------------------------------------------------
@ func_08016C84  @ ROM 0x016C84  (26 bytes, 12 ins)  [Stan: func_08016EF0 @ 08016EF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016C84
	.type func_08016C84, %function
func_08016C84:
	push	{lr}
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r2, [r0]
	movs	r3, #0xb2
	lsls	r3, r3, #1
	adds	r2, r2, r3
	ldr	r2, [r2]
	bl	func_080D30CC
	pop	{r0}
	bx	r0
	.size func_08016C84, .-func_08016C84

@ ------------------------------------------------------------
@ func_08016CA0  @ ROM 0x016CA0  (40 bytes, 18 ins)  [Stan: func_08016F0C @ 08016F0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016CA0
	.type func_08016CA0, %function
func_08016CA0:
	push	{r4, lr}
	lsls	r4, r1, #0x18
	lsrs	r4, r4, #0x18
	ldr	r0, [r0, #4]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	adds	r1, #0x9c
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	func_080D30CC
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08016CA0, .-func_08016CA0

@ ------------------------------------------------------------
@ func_08016CC8  @ ROM 0x016CC8  (44 bytes, 20 ins)  [Stan: func_08016F34 @ 08016F34]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016CC8
	.type func_08016CC8, %function
func_08016CC8:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	ldr	r4, [r0, #4]
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	ldr	r1, [r0, #0x14]
	ldr	r2, [r1, #0x74]
	adds	r1, r5, #0
	bl	func_080D30CC
	adds	r4, #0x9c
	movs	r0, #0x19
	str	r0, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08016CC8, .-func_08016CC8

@ ------------------------------------------------------------
@ func_08016CF4  @ ROM 0x016CF4  (66 bytes, 30 ins)  [Stan: func_08016F60 @ 08016F60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016CF4
	.type func_08016CF4, %function
func_08016CF4:
	push	{r4, r5, r6, lr}
	ldr	r0, [r0, #4]
	movs	r5, #0x2e
	adds	r6, r0, #0
	adds	r6, #0xa8
.L08016CFE:
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r5, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08016D2A
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x5c]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08016D2A
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x7c]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08016D2A:
	adds	r5, #1
	cmp	r5, #0x45
	bls	.L08016CFE
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08016CF4, .-func_08016CF4

@ ------------------------------------------------------------
@ func_08016D38  @ ROM 0x016D38  (462 bytes, 212 ins)  [Stan: func_08016FA4 @ 08016FA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016D38
	.type func_08016D38, %function
func_08016D38:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	str	r1, [sp, #0x10]
	adds	r4, r3, #0
	ldr	r0, [r0, #4]
	str	r0, [sp, #0x14]
	mov	sl, r2
	cmp	r1, #0x49
	bgt	.L08016DF4
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	ldr	r1, [sp, #0x10]
	bl	func_080D30CC
	adds	r7, r0, #0
	cmp	r7, #0
	bne	.L08016D68
	b	.L08016EA2
.L08016D68:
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
	bl	func_080D314C
	ldr	r0, [sp, #0x3c]
	strb	r0, [r4, #6]
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_08031EB0
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r7, #0
	bl	func_080D30C8
	b	.L08016EA2
	.word	0x000003FF
	.word	0xFFFFFC00
.L08016DF4:
	ldr	r0, [sp, #0x14]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	ldr	r1, [sp, #0x10]
	bl	func_080D30CC
	adds	r7, r0, #0
	cmp	r7, #0
	beq	.L08016EA2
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
	bl	func_0801FC0C
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r7, #0
	bl	func_080D30C8
.L08016EA2:
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	bne	.L08016EF6
	mov	r2, sl
	cmp	r2, #0x19
	bne	.L08016EBC
	ldr	r0, [sp, #0x14]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r4, [pc, #0x1c]
	adds	r0, r0, r4
	bl	func_080A04C8
.L08016EBC:
	movs	r1, #0
	mov	r0, sl
	subs	r0, #0x35
	cmp	r0, #0xfe
	bhi	.L08016ED8
	mov	r1, sl
	subs	r1, #0x34
	b	.L08016EE4
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x00001CD4
.L08016ED8:
	ldr	r0, [pc, #0x2c]
	add	r0, sl
	cmp	r0, #0xfe
	bhi	.L08016EE4
	ldr	r1, [pc, #0x28]
	add	r1, sl
.L08016EE4:
	cmp	r1, #0
	ble	.L08016EF6
	ldr	r0, [sp, #0x14]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r2, [pc, #0x20]
	adds	r0, r0, r2
	bl	func_0800EEAC
.L08016EF6:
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
	.size func_08016D38, .-func_08016D38

@ ------------------------------------------------------------
@ func_08016F14  @ ROM 0x016F14  (120 bytes, 60 ins)  [Stan: func_08017180 @ 08017180]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016F14
	.type func_08016F14, %function
func_08016F14:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r2, #0
	cmp	r5, #0
	beq	.L08016F80
	cmp	r6, #0
	beq	.L08016F80
	ldr	r2, [r4, #0x14]
	cmp	r2, #0
	beq	.L08016F80
	ldr	r0, [r4, #0x10]
	mov	r8, r0
	cmp	r0, #0
	beq	.L08016F80
	ldrb	r7, [r4]
	adds	r0, r3, r7
	cmp	r0, r6
	bhi	.L08016F80
	lsls	r1, r3, #2
	adds	r1, r5, r1
	ldr	r0, [sp, #0x1c]
	muls	r0, r6, r0
	lsls	r0, r0, #2
	adds	r5, r1, r0
	ldrb	r4, [r4, #1]
	mov	ip, r4
	movs	r0, #0
	cmp	r0, ip
	bhs	.L08016F80
	lsls	r6, r6, #2
	mov	sb, r6
.L08016F5A:
	movs	r1, #0
	adds	r6, r0, #1
	cmp	r1, r7
	bhs	.L08016F78
	mov	r3, r8
	adds	r4, r5, #0
.L08016F66:
	ldrb	r0, [r2]
	lsls	r0, r0, #2
	adds	r0, r0, r3
	ldr	r0, [r0]
	stm	r4!, {r0}
	adds	r2, #1
	adds	r1, #1
	cmp	r1, r7
	blo	.L08016F66
.L08016F78:
	add	r5, sb
	adds	r0, r6, #0
	cmp	r0, ip
	blo	.L08016F5A
.L08016F80:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08016F14, .-func_08016F14

@ ------------------------------------------------------------
@ func_08016F8C  @ ROM 0x016F8C  (524 bytes, 216 ins)  [Stan: func_080171F8 @ 080171F8]
@   refs: 0x08106474, 0x0810648C, 0x081064A4, 0x081064BC, 0x081064D4, 0x081064EC, 0x08106504, 0x0810651C ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08016F8C
	.type func_08016F8C, %function
func_08016F8C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0xc]
	rsbs	r0, r2, #0
	orrs	r0, r2
	lsrs	r0, r0, #0x1f
	bl	func_080A40D0
	adds	r3, r0, #0
	ldrh	r0, [r3, #0x20]
	mov	sb, r0
	ldrh	r0, [r3, #0x22]
	movs	r2, #0
	mov	r4, sb
	muls	r4, r0, r4
	cmp	r2, r4
	bhs	.L08016FD6
	ldr	r5, [sp, #4]
.L08016FC0:
	ldr	r0, [r3, #0x1c]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	ldr	r1, [r3, #0x18]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	stm	r5!, {r0}
	adds	r2, #1
	cmp	r2, r4
	blo	.L08016FC0
.L08016FD6:
	movs	r1, #0
	ldr	r0, [pc, #0x90]
	ldr	r2, [sp, #8]
	adds	r0, r2, r0
	str	r0, [sp, #0x10]
	movs	r2, #2
	rsbs	r2, r2, #0
	mov	r8, r2
.L08016FE6:
	lsls	r0, r1, #1
	adds	r0, #0x16
	mov	sl, r0
	movs	r7, #0
	adds	r0, r1, #1
	str	r0, [sp, #0x14]
	movs	r6, #0x22
	movs	r0, #0xac
	muls	r0, r1, r0
	ldr	r1, [sp, #0x10]
	adds	r5, r0, r1
.L08016FFC:
	mov	r2, sb
	mov	r4, sl
	muls	r4, r2, r4
	adds	r4, r6, r4
	adds	r0, r5, #0
	bl	func_0800A084
	lsls	r3, r4, #2
	ldr	r1, [sp, #4]
	adds	r3, r3, r1
	add	r4, sb
	lsls	r4, r4, #2
	adds	r4, r4, r1
	movs	r2, #1
	ands	r2, r0
	ldrb	r1, [r4, #4]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4, #4]
	ldrb	r1, [r4]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	ldrb	r1, [r3, #4]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #4]
	ldrb	r1, [r3]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	adds	r6, #2
	adds	r5, #4
	adds	r7, #1
	cmp	r7, #0x2a
	bls	.L08016FFC
	ldr	r1, [sp, #0x14]
	cmp	r1, #0x18
	bls	.L08016FE6
	ldr	r2, [sp, #8]
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r2, r1
	bl	func_0800BEF4
	cmp	r0, #1
	beq	.L08017094
	cmp	r0, #1
	blo	.L08017070
	cmp	r0, #2
	beq	.L080170B8
	b	.L080170CE
	.word	0x000009C8
.L08017070:
	ldr	r2, [pc, #0x18]
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	beq	.L0801707A
	ldr	r2, [pc, #0x14]
.L0801707A:
	movs	r0, #3
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0x1a
	bl	func_08016F14
	b	.L080170CE
	.word	0x64740000
	.word	0x648C0810
	.byte	0x10
	.byte	0x08
.L08017094:
	ldr	r2, [pc, #0x18]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0801709E
	ldr	r2, [pc, #0x14]
.L0801709E:
	movs	r0, #3
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0x12
	bl	func_08016F14
	b	.L080170CE
	.word	0x64A40000
	.word	0x64BC0810
	.byte	0x10
	.byte	0x08
.L080170B8:
	ldr	r2, [pc, #0x28]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080170C2
	ldr	r2, [pc, #0x24]
.L080170C2:
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0xa
	bl	func_08016F14
.L080170CE:
	ldr	r2, [sp, #8]
	ldr	r1, [pc, #0x18]
	adds	r0, r2, r1
	bl	func_0800CE44
	cmp	r0, #0
	beq	.L080170F0
	cmp	r0, #1
	beq	.L08017114
	b	.L0801712C
	.word	0x64D40000
	.word	0x64EC0810
	.word	0x05DC0810
	.byte	0x00
	.byte	0x00
.L080170F0:
	ldr	r2, [pc, #0x18]
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	beq	.L080170FA
	ldr	r2, [pc, #0x14]
.L080170FA:
	movs	r0, #2
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0x3a
	bl	func_08016F14
	b	.L0801712C
	.word	0x65040000
	.word	0x651C0810
	.byte	0x10
	.byte	0x08
.L08017114:
	ldr	r2, [pc, #0x2c]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0801711E
	ldr	r2, [pc, #0x28]
.L0801711E:
	movs	r0, #2
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0x3a
	bl	func_08016F14
.L0801712C:
	ldr	r2, [sp, #8]
	movs	r1, #0xff
	lsls	r1, r1, #2
	adds	r0, r2, r1
	bl	func_0800C540
	cmp	r0, #0
	beq	.L0801714C
	cmp	r0, #1
	beq	.L08017170
	b	.L08017188
	.word	0x65340000
	.word	0x654C0810
	.byte	0x10
	.byte	0x08
.L0801714C:
	ldr	r2, [pc, #0x18]
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	beq	.L08017156
	ldr	r2, [pc, #0x14]
.L08017156:
	movs	r0, #0x34
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0xe
	bl	func_08016F14
	b	.L08017188
	.word	0x65640000
	.word	0x657C0810
	.byte	0x10
	.byte	0x08
.L08017170:
	ldr	r2, [pc, #0x24]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L0801717A
	ldr	r2, [pc, #0x20]
.L0801717A:
	movs	r0, #0x34
	str	r0, [sp]
	ldr	r0, [sp, #4]
	mov	r1, sb
	movs	r3, #0xe
	bl	func_08016F14
.L08017188:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08106594
	.word	0x081065AC
	.size func_08016F8C, .-func_08016F8C

@ ------------------------------------------------------------
@ func_080171A0  @ ROM 0x0171A0  (94 bytes, 16 ins)  [Stan: func_0801740C @ 0801740C]
@   refs: 0x080171BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080171A0
	.type func_080171A0, %function
func_080171A0:
	push	{lr}
	ldr	r0, [r0]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x1a
	subs	r0, #0x1b
	cmp	r0, #0xb
	bhi	.L080171EC
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080171BC
	.word	0x080171EC
	.word	0x080171F0
	.word	0x080171F4
	.word	0x080171F8
	.word	0x080171EC
	.word	0x080171F0
	.word	0x080171F4
	.word	0x080171F8
	.word	0x080171EC
	.word	0x080171F0
	.word	0x080171F4
	.word	0x080171F8
.L080171EC:
	movs	r0, #0
	b	.L080171FA
	.word	0xE0022001
	.word	0xE0002002
	.byte	0x03
	.byte	0x20
.L080171FA:
	pop	{r1}
	bx	r1
	.size func_080171A0, .-func_080171A0

@ ------------------------------------------------------------
@ func_08017200  @ ROM 0x017200  (90 bytes, 16 ins)
@   refs: 0x0801721C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08017200
	.type func_08017200, %function
func_08017200:
	push	{lr}
	ldr	r0, [r0]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x1a
	subs	r0, #0x1b
	cmp	r0, #0xb
	bhi	.L0801724C
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0801721C
	.word	0x0801724C
	.word	0x0801724C
	.word	0x0801724C
	.word	0x0801724C
	.word	0x08017250
	.word	0x08017250
	.word	0x08017250
	.word	0x08017250
	.word	0x08017254
	.word	0x08017254
	.word	0x08017254
	.word	0x08017254
.L0801724C:
	movs	r0, #0
	b	.L08017256
	.word	0xE0002001
	.byte	0x02
	.byte	0x20
.L08017256:
	pop	{r1}
	bx	r1
	.size func_08017200, .-func_08017200

@ ------------------------------------------------------------
@ func_0801725C  @ ROM 0x01725C  (234 bytes, 111 ins)  [Stan: func_080174C8 @ 080174C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801725C
	.type func_0801725C, %function
func_0801725C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	mov	sb, r0
	adds	r6, r1, #0
	adds	r7, r2, #0
	mov	sl, r3
	add	r0, sp, #0x34
	ldr	r1, [sp, #0x38]
	mov	r8, r1
	ldrb	r4, [r0]
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_080A16F4
	mov	r5, sp
	movs	r2, #0
	cmp	r4, #0
	beq	.L0801729C
	ldr	r0, [sp]
	cmp	r0, #0x13
	beq	.L08017294
	cmp	r0, #0x14
	beq	.L08017298
	b	.L08017334
.L08017294:
	movs	r2, #2
	b	.L080172A8
.L08017298:
	movs	r2, #7
	b	.L080172A8
.L0801729C:
	ldr	r0, [sp]
	cmp	r0, #0x12
	beq	.L080172A8
	cmp	r0, #0x15
	bne	.L08017334
	movs	r2, #1
.L080172A8:
	movs	r0, #0
	mov	r1, r8
	strb	r0, [r1, #0x10]
	ldr	r0, [sp, #0x30]
	subs	r2, r0, r2
	cmp	r2, #0
	ble	.L08017334
	ldr	r0, [r5]
	cmp	r0, #0x12
	beq	.L080172D6
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080A19FC
	ldr	r0, [r5]
	cmp	r0, #0x12
	beq	.L080172D6
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080A192C
	cmp	r0, #0
	bne	.L08017334
.L080172D6:
	adds	r0, r6, #0
	adds	r1, r7, #0
	mov	r2, sl
	bl	func_080A16CC
	movs	r0, #1
	mov	r1, r8
	strb	r0, [r1]
	movs	r1, #8
	ldrsh	r0, [r5, r1]
	mov	r1, r8
	str	r0, [r1, #8]
	movs	r1, #0xa
	ldrsh	r0, [r5, r1]
	mov	r1, r8
	str	r0, [r1, #0xc]
	ldr	r0, [r5]
	cmp	r0, #0x13
	beq	.L08017326
	cmp	r0, #0x13
	bgt	.L08017306
	cmp	r0, #0x12
	beq	.L0801731A
	b	.L08017330
.L08017306:
	cmp	r0, #0x14
	beq	.L0801732A
	cmp	r0, #0x15
	bne	.L08017330
	mov	r0, sb
	movs	r1, #6
	bl	func_08009B70
	movs	r0, #7
	b	.L0801732C
.L0801731A:
	mov	r0, sb
	movs	r1, #1
	bl	func_08009B70
	movs	r0, #4
	b	.L0801732C
.L08017326:
	movs	r0, #6
	b	.L0801732C
.L0801732A:
	movs	r0, #9
.L0801732C:
	mov	r1, r8
	str	r0, [r1, #4]
.L08017330:
	movs	r0, #1
	b	.L08017336
.L08017334:
	movs	r0, #0
.L08017336:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801725C, .-func_0801725C

@ ------------------------------------------------------------
@ func_08017348  @ ROM 0x017348  (1022 bytes, 435 ins)  [Stan: func_080175B4 @ 080175B4]
@   refs: 0x080E5304, 0x080E546C, 0x080E5478
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08017348
	.type func_08017348, %function
func_08017348:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	adds	r7, r0, #0
	str	r1, [sp, #0x18]
	mov	sl, r2
	str	r3, [sp, #0x1c]
	add	r0, sp, #0x50
	ldrb	r0, [r0]
	str	r0, [sp, #0x20]
	ldr	r0, [pc, #0x264]
	str	r0, [r7]
	ldr	r1, [pc, #0x264]
	adds	r0, r7, #0
	stm	r0!, {r1}
	ldr	r2, [sp, #0x1c]
	ldr	r1, [r2]
	movs	r3, #0
	str	r3, [r2]
	str	r1, [sp, #4]
	add	r1, sp, #4
	bl	func_080AC0AC
	ldr	r0, [pc, #0x250]
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r1, [sp, #0x18]
	str	r1, [r0]
	ldr	r2, [pc, #0x24c]
	adds	r0, r7, r2
	movs	r3, #0
	strb	r3, [r0]
	movs	r0, #0x82
	lsls	r0, r0, #5
	adds	r4, r7, r0
	mov	r2, r8
	ldr	r1, [r2]
	adds	r0, r1, #0
	adds	r0, #0x10
	str	r0, [r4]
	strb	r3, [r4, #4]
	ldr	r3, [pc, #0x234]
	adds	r3, r3, r7
	mov	sb, r3
	ldr	r1, [r1, #0x10]
	lsls	r1, r1, #0xb
	lsrs	r1, r1, #0x1b
	adds	r0, r7, #0
	bl	func_0801A654
	mov	r1, sb
	str	r0, [r1]
	ldr	r0, [r4]
	ldr	r4, [r0]
	lsls	r5, r4, #0xb
	lsrs	r5, r5, #0x1b
	lsls	r4, r4, #5
	lsrs	r4, r4, #0x1a
	mov	r2, r8
	ldr	r0, [r2]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r2, r0, #0
	mov	r0, sb
	ldr	r3, [r0]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080A4088
	ldr	r2, [pc, #0x200]
	adds	r1, r7, r2
	strb	r0, [r1]
	ldr	r3, [pc, #0x1fc]
	adds	r4, r7, r3
	movs	r0, #0xb0
	lsls	r0, r0, #8
	bl	func_080005E4
	str	r0, [r4]
	ldr	r1, [pc, #0x1f4]
	adds	r0, r7, r1
	mov	r2, sl
	str	r2, [r0]
	ldr	r3, [pc, #0x1f0]
	adds	r0, r7, r3
	movs	r1, #0
	str	r1, [r0]
	ldr	r2, [pc, #0x1ec]
	adds	r0, r7, r2
	str	r1, [r0]
	adds	r3, #0xc
	adds	r0, r7, r3
	str	r1, [r0]
	ldr	r1, [pc, #0x1e4]
	adds	r0, r7, r1
	movs	r2, #0
	str	r2, [r0]
	adds	r3, #8
	adds	r1, r7, r3
	movs	r0, #1
	add	r2, sp, #8
	mov	r8, r2
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L08017422:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L08017422
	ldr	r3, [pc, #0x1c8]
	adds	r1, r7, r3
	movs	r0, #1
	ldr	r2, [pc, #0x1c4]
	adds	r2, r2, r7
	mov	sb, r2
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L0801743C:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L0801743C
	ldr	r3, [pc, #0x1b0]
	adds	r1, r7, r3
	movs	r0, #0
	str	r0, [r1]
	movs	r0, #0x84
	lsls	r0, r0, #5
	adds	r2, r7, r0
	movs	r3, #3
	movs	r6, #4
	rsbs	r6, r6, #0
	movs	r5, #0
	movs	r4, #1
	rsbs	r4, r4, #0
.L0801745E:
	ldrb	r1, [r2, #1]
	adds	r0, r6, #0
	ands	r0, r1
	strb	r0, [r2, #1]
	str	r5, [r2, #8]
	adds	r2, #0xc
	subs	r3, #1
	cmp	r3, r4
	bne	.L0801745E
	ldr	r2, [pc, #0x188]
	adds	r1, r7, r2
	movs	r0, #5
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L0801747C:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L0801747C
	ldr	r3, [pc, #0x178]
	adds	r1, r7, r3
	movs	r0, #0
	strb	r0, [r1]
	ldr	r4, [r7, #4]
	ldr	r0, [pc, #0x140]
	adds	r6, r7, r0
	ldr	r1, [r6]
	ldr	r2, [pc, #0x16c]
	adds	r1, r1, r2
	mov	r0, r8
	bl	func_0800E904
	ldr	r3, [pc, #0x138]
	adds	r0, r7, r3
	ldr	r2, [r0]
	ldr	r1, [pc, #0x134]
	adds	r0, r7, r1
	ldrb	r3, [r0]
	movs	r0, #0x1e
	subs	r0, r0, r3
	str	r0, [sp]
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080A5114
	ldr	r0, [r7, #4]
	ldr	r0, [r0]
	cmp	r0, #2
	beq	.L080174E2
	ldr	r2, [pc, #0x11c]
	adds	r0, r7, r2
	ldr	r5, [r0]
	ldr	r0, [r6]
	adds	r4, r0, #0
	adds	r4, #0x14
	adds	r0, #0x10
	bl	func_0800E304
	movs	r2, #0
	cmp	r0, #3
	bne	.L080174DA
	movs	r2, #1
.L080174DA:
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_08016F8C
.L080174E2:
	ldr	r3, [sp, #0x20]
	cmp	r3, #0
	beq	.L08017512
	ldr	r1, [pc, #0xe4]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r2, [pc, #0x118]
	adds	r0, r0, r2
	bl	func_0809C02C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801750C
	ldr	r3, [pc, #0xe4]
	adds	r0, r7, r3
	ldr	r0, [r0]
	bl	func_08016560
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08017512
.L0801750C:
	adds	r0, r7, #0
	bl	func_0801D8EC
.L08017512:
	movs	r0, #0xa0
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_0803A8C4
	ldr	r1, [pc, #0xec]
	adds	r5, r7, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L08017534
	cmp	r0, #0
	beq	.L08017534
	movs	r1, #3
	bl	func_0803AA0C
.L08017534:
	str	r4, [r5]
	ldr	r2, [pc, #0xd8]
	adds	r4, r7, r2
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L0801754C
	cmp	r0, #0
	beq	.L0801754C
	movs	r1, #3
	bl	func_080AAD1C
.L0801754C:
	str	r5, [r4]
	movs	r0, #4
	bl	func_080005D4
	ldr	r1, [r7, #4]
	ldr	r2, [r1, #4]
	adds	r1, r7, #0
	bl	func_080AAA00
	ldr	r3, [pc, #0xb0]
	adds	r5, r7, r3
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L08017574
	cmp	r0, #0
	beq	.L08017574
	movs	r1, #3
	bl	func_080AAD1C
.L08017574:
	str	r4, [r5]
	movs	r4, #0
.L08017578:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0801A674
	adds	r4, #1
	cmp	r4, #0x63
	bls	.L08017578
	mov	r4, sb
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L0801759A
	cmp	r0, #0
	beq	.L0801759A
	movs	r1, #3
	bl	func_0803AE3C
.L0801759A:
	str	r5, [r4]
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08017642
	ldr	r0, [r7, #4]
	ldr	r1, [r0]
	ldr	r2, [pc, #0x1c]
	adds	r0, r7, r2
	ldr	r0, [r0]
	adds	r0, #8
	cmp	r1, #0x2e
	beq	.L0801761C
	cmp	r1, #0x2e
	ble	.L08017614
	cmp	r1, #0x2f
	beq	.L08017620
	b	.L08017624
	.word	0x54780000
	.word	0x5304080E
	.word	0x1038080E
	.word	0x103C0000
	.word	0x10480000
	.word	0x104C0000
	.word	0x10500000
	.word	0x10540000
	.word	0x10580000
	.word	0x105C0000
	.word	0x10680000
	.word	0x10740000
	.word	0x107C0000
	.word	0x10B00000
	.word	0x10C80000
	.word	0x1BD80000
	.word	0x214C0000
	.word	0x10240000
	.word	0x10280000
	.byte	0x00
	.byte	0x00
.L08017614:
	cmp	r1, #0x2c
	blt	.L08017624
	movs	r0, #0
	b	.L08017626
.L0801761C:
	movs	r0, #1
	b	.L08017626
.L08017620:
	movs	r0, #2
	b	.L08017626
.L08017624:
	ldr	r0, [r0]
.L08017626:
	cmp	r0, #1
	beq	.L08017630
	cmp	r0, #2
	beq	.L0801763A
	b	.L08017642
.L08017630:
	adds	r0, r7, #0
	movs	r1, #1
	bl	func_0801F85C
	b	.L08017642
.L0801763A:
	adds	r0, r7, #0
	movs	r1, #0
	bl	func_0801F85C
.L08017642:
	adds	r0, r7, #0
	bl	func_0801EEE0
	adds	r0, r7, #0
	bl	func_0801F178
	adds	r0, r7, #0
	bl	func_0801F070
	adds	r0, r7, #0
	bl	func_0801F3A8
	adds	r0, r7, #0
	bl	func_0801F510
	ldr	r0, [pc, #0xe4]
	ldr	r0, [r0]
	movs	r3, #0
	str	r3, [sp, #0x24]
	ldr	r1, [pc, #0xe0]
	adds	r1, r7, r1
	str	r1, [sp, #0x28]
	ldr	r2, [pc, #0xe0]
	adds	r6, r0, r2
.L08017672:
	ldrb	r0, [r6]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	mov	sl, r0
	cmp	r0, #1
	bne	.L080176F8
	ldrh	r0, [r6, #2]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r1, [r7, #4]
	ldr	r1, [r1]
	cmp	r0, r1
	bne	.L080176F8
	ldr	r3, [pc, #0xc4]
	adds	r3, r3, r7
	mov	r8, r3
	ldr	r1, [sp, #0x24]
	lsls	r0, r1, #2
	add	r8, r0
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r4, r0, #0
	ldrh	r2, [r6, #8]
	mov	sb, r2
	adds	r1, r7, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080A4178
	ldr	r0, [pc, #0xa8]
	str	r0, [r4, #0x24]
	adds	r3, r4, #0
	adds	r3, #0x28
	str	r3, [sp, #0x2c]
	ldr	r0, [sp, #0x28]
	ldr	r5, [r0]
	add	r0, sp, #0x10
	ldr	r3, [r5, #0xc]
	ldr	r1, [sp, #0x28]
	mov	r2, sb
	bl	func_080D30D0
	ldr	r0, [sp, #0x10]
	ldrh	r2, [r0]
	ldr	r0, [sp, #0x2c]
	ldr	r3, [r5, #0x10]
	ldr	r1, [sp, #0x28]
	bl	func_080D30D0
	adds	r0, r4, #0
	adds	r0, #0x48
	mov	r1, sl
	strb	r1, [r0]
	mov	r5, r8
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080176F6
	cmp	r1, #0
	beq	.L080176F6
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080176F6:
	str	r4, [r5]
.L080176F8:
	adds	r6, #0xc
	ldr	r2, [sp, #0x24]
	adds	r2, #1
	str	r2, [sp, #0x24]
	cmp	r2, #6
	blo	.L08017672
	ldr	r3, [sp, #0x18]
	ldr	r1, [pc, #0x54]
	adds	r0, r3, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0801771C
	adds	r0, r7, #0
	bl	func_0801D660
	adds	r0, r7, #0
	bl	func_0801D6DC
.L0801771C:
	ldr	r2, [sp, #0x1c]
	ldr	r1, [r2]
	cmp	r1, #0
	beq	.L08017734
	adds	r0, r1, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08017734:
	adds	r0, r7, #0
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0300040C
	.word	0x00000DE4
	.word	0x000004DC
	.word	0x000010B0
	.word	0x080E546C
	.word	0x000034C4
	.size func_08017348, .-func_08017348

@ ------------------------------------------------------------
@ func_08017760  @ ROM 0x017760  (530 bytes, 221 ins)  [Stan: func_080179CC @ 080179CC]
@   refs: 0x080E5304, 0x080E55E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08017760
	.type func_08017760, %function
func_08017760:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	ldr	r0, [pc, #0x74]
	str	r0, [r6]
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0801781A
	ldr	r0, [pc, #0x70]
	adds	r4, r6, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x6c]
	adds	r0, r0, r1
	bl	func_0800ED0C
	ldr	r0, [r4]
	ldr	r1, [pc, #0x68]
	adds	r7, r0, r1
	ldr	r1, [pc, #0x68]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0801781A
	adds	r0, r6, #0
	bl	func_0801D8D8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L080177B8
.L080177A6:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08017804
	adds	r4, #4
	cmp	r4, r5
	bne	.L080177A6
.L080177B8:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080177BC:
	movs	r1, #0x6d
	bl	func_08008B74
	adds	r0, r7, #0
	bl	func_080A3FE0
	cmp	r0, #2
	beq	.L08017808
	ldr	r1, [pc, #0x1c]
	adds	r0, r6, r1
	ldr	r2, [r0]
	ldr	r1, [pc, #0x28]
	adds	r0, r2, r1
	ldr	r1, [pc, #0x28]
	adds	r2, r2, r1
	adds	r1, r7, #0
	bl	func_080A0EBC
	b	.L0801781A
	.word	0x53040000
	.word	0x10C8080E
	.word	0x10380000
	.word	0x1BD80000
	.word	0x1CCC0000
	.word	0x10C90000
	.word	0x1CD40000
	.word	0x214C0000
	.byte	0x00
	.byte	0x00
.L08017804:
	ldr	r0, [r4]
	b	.L080177BC
.L08017808:
	ldr	r0, [pc, #0x44]
	movs	r1, #0
	str	r0, [sp]
	str	r1, [sp, #4]
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #0
	bl	func_0801D73C
.L0801781A:
	ldr	r1, [pc, #0x38]
	adds	r0, r6, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08017828
	bl	func_08000614
.L08017828:
	ldr	r0, [pc, #0x2c]
	adds	r5, r6, r0
	adds	r7, r6, #4
	cmp	r5, #0
	beq	.L08017860
	ldr	r1, [pc, #0x28]
	adds	r4, r6, r1
.L08017836:
	cmp	r5, r4
	beq	.L08017860
	subs	r4, #4
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L08017836
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	b	.L08017836
	.word	0x0000023B
	.word	0x00001050
	.word	0x000010B0
	.word	0x000010C8
.L08017860:
	movs	r1, #0x84
	lsls	r1, r1, #5
	adds	r0, r6, r1
	cmp	r0, #0
	beq	.L08017890
	adds	r1, #0x30
	adds	r4, r6, r1
	cmp	r0, r4
	beq	.L08017890
	movs	r0, #0x84
	lsls	r0, r0, #5
	adds	r5, r6, r0
.L08017878:
	subs	r4, #0xc
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0801788C
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801788C:
	cmp	r5, r4
	bne	.L08017878
.L08017890:
	ldr	r1, [pc, #0xe0]
	adds	r4, r6, r1
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080178A0
	movs	r1, #3
	bl	func_0803AE3C
.L080178A0:
	ldr	r1, [pc, #0xd4]
	adds	r0, r6, r1
	cmp	r0, #0
	beq	.L080178C6
	cmp	r0, r4
	beq	.L080178C6
	adds	r5, r0, #0
.L080178AE:
	subs	r4, #4
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080178C2
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080178C2:
	cmp	r5, r4
	bne	.L080178AE
.L080178C6:
	ldr	r1, [pc, #0xb4]
	adds	r0, r6, r1
	cmp	r0, #0
	beq	.L080178F2
	adds	r1, #8
	adds	r4, r6, r1
	cmp	r0, r4
	beq	.L080178F2
	ldr	r0, [pc, #0xa4]
	adds	r5, r6, r0
.L080178DA:
	subs	r4, #4
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080178EE
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080178EE:
	cmp	r5, r4
	bne	.L080178DA
.L080178F2:
	ldr	r1, [pc, #0x8c]
	adds	r0, r6, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08017908
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08017908:
	ldr	r1, [pc, #0x78]
	adds	r0, r6, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0801791E
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801791E:
	ldr	r1, [pc, #0x68]
	adds	r0, r6, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08017934
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08017934:
	ldr	r1, [pc, #0x54]
	adds	r0, r6, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0801794A
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801794A:
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_080AC294
	ldr	r0, [pc, #0x3c]
	str	r0, [r6]
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L08017966
	adds	r0, r6, #0
	bl	func_08000608
.L08017966:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000107C
	.word	0x00001074
	.word	0x0000106C
	.word	0x00001068
	.word	0x00001064
	.word	0x0000105C
	.word	0x00001058
	.word	0x080E55E0
	.size func_08017760, .-func_08017760

@ ------------------------------------------------------------
@ func_08017994  @ ROM 0x017994  (46 bytes, 19 ins)  [Stan: func_08017C00 @ 08017C00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08017994
	.type func_08017994, %function
func_08017994:
	push	{lr}
	adds	r1, r0, #0
	ldr	r2, [pc, #0x1c]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080179BC
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080179BC
	movs	r0, #0
	b	.L080179BE
	.word	0x103C0000
	.byte	0x00
	.byte	0x00
.L080179BC:
	movs	r0, #1
.L080179BE:
	pop	{r1}
	bx	r1
	.size func_08017994, .-func_08017994

@ ------------------------------------------------------------
@ func_080179C4  @ ROM 0x0179C4  (1666 bytes, 738 ins)  [Stan: func_08017C30 @ 08017C30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080179C4
	.type func_080179C4, %function
func_080179C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	mov	r8, r0
	str	r1, [sp, #0x28]
	ldr	r4, [pc, #0x130]
	add	r4, r8
	ldr	r0, [r4]
	ldr	r1, [pc, #0x130]
	adds	r0, r0, r1
	bl	func_0800E4DC
	str	r0, [sp, #0x2c]
	ldr	r1, [pc, #0x128]
	add	r1, r8
	ldrb	r0, [r1]
	add	r2, sp, #0x20
	mov	sb, r2
	cmp	r0, #0
	bne	.L080179F4
	b	.L08017B52
.L080179F4:
	movs	r0, #0
	strb	r0, [r1]
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r2, [r0, #0x3c]
	mov	r0, r8
	movs	r1, #0x4b
	bl	func_080D30CC
	ldr	r0, [r4]
	ldr	r1, [pc, #0x100]
	adds	r0, r0, r1
	bl	func_0800ED0C
	ldr	r0, [r4]
	ldr	r2, [pc, #0x100]
	adds	r6, r0, r2
	ldr	r0, [pc, #0x100]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08017A22
	b	.L08017B52
.L08017A22:
	mov	r3, r8
	ldr	r0, [r3]
	movs	r1, #0xa6
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [r0]
	mov	r0, r8
	bl	func_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08017A4E
.L08017A3C:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08017B30
	adds	r4, #4
	cmp	r4, r5
	bne	.L08017A3C
.L08017A4E:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08017A52:
	movs	r1, #0x6d
	bl	func_08008B74
	adds	r0, r6, #0
	bl	func_080A3FE0
	cmp	r0, #2
	beq	.L08017B34
	ldr	r0, [pc, #0xa4]
	add	r0, r8
	ldr	r2, [r0]
	ldr	r3, [pc, #0xb0]
	adds	r0, r2, r3
	ldr	r1, [pc, #0xb0]
	adds	r2, r2, r1
	adds	r1, r6, #0
	bl	func_080A0EBC
	ldrb	r0, [r6, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r6, #2]
	ldr	r3, [pc, #0xa4]
	ands	r2, r3
	lsls	r2, r2, #6
	orrs	r2, r0
	ldrb	r1, [r6, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r6, #4]
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	add	r3, sp, #0xc
	adds	r1, r3, #0
	strh	r2, [r1]
	strh	r0, [r3, #2]
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0, #0x64]
	mov	r0, r8
	bl	func_080D30C8
	ldr	r5, [pc, #0x7c]
	add	r5, r8
	adds	r6, r0, #0
	ldr	r0, [sp, #0xc]
	str	r0, [r5, #4]
	movs	r4, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08017ACA
	cmp	r1, #0
	beq	.L08017ACA
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08017ACA:
	str	r4, [r5]
	movs	r4, #0
	strb	r4, [r5, #8]
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	add	r1, sp, #8
	strb	r4, [r1]
	adds	r1, r6, #0
	ldr	r2, [pc, #0x44]
	mov	r3, r8
	bl	func_080A4438
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08017B04
	cmp	r1, #0
	beq	.L08017B04
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08017B04:
	str	r4, [r5]
	b	.L08017B52
	.word	0x00001038
	.word	0x00001BD8
	.word	0x000010C8
	.word	0x00001CCC
	.word	0x000010C9
	.word	0x00001CD4
	.word	0x0000214C
	.word	0x000003FF
	.word	0x0000102C
	.word	0x000001A9
.L08017B30:
	ldr	r0, [r4]
	b	.L08017A52
.L08017B34:
	mov	r3, r8
	ldr	r0, [r3]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	add	r1, sp, #0x10
	ldr	r2, [pc, #0x98]
	movs	r3, #0
	str	r2, [sp, #0x10]
	str	r3, [r1, #4]
	ldr	r3, [r0]
	mov	r0, r8
	movs	r2, #0
	bl	func_080D30D0
.L08017B52:
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r2, [r0, #0x40]
	mov	r0, r8
	movs	r1, #0
	bl	func_080D30CC
	adds	r6, r0, #0
	mov	r3, r8
	ldr	r0, [r3, #4]
	adds	r1, r0, #0
	adds	r1, #0x90
	ldr	r1, [r1]
	ldr	r1, [r1, #0xc]
	bl	func_080D30C8
	mov	r1, r8
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	mov	sl, r0
	mov	r2, r8
	ldr	r0, [r2, #4]
	ldr	r0, [r0]
	str	r0, [sp, #0x30]
	movs	r3, #0
	str	r3, [sp, #0x34]
	ldr	r0, [pc, #0x50]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08017B9A
	b	.L08017D96
.L08017B9A:
	ldr	r0, [pc, #0x48]
	add	r0, r8
	ldr	r0, [r0]
	ldr	r1, [pc, #0x44]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08017BAC
	b	.L08017D96
.L08017BAC:
	mov	r2, sl
	cmp	r2, #0
	beq	.L08017BB4
	b	.L08017D96
.L08017BB4:
	ldr	r0, [r6, #0x14]
	adds	r0, #0x98
	ldr	r1, [r0]
	adds	r0, r6, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08017BC8
	b	.L08017D96
.L08017BC8:
	movs	r5, #0x82
	lsls	r5, r5, #5
	add	r5, r8
	ldrb	r0, [r5, #4]
	adds	r0, #1
	cmp	r0, #0x19
	bhs	.L08017BEC
	strb	r0, [r5, #4]
	movs	r0, #0
	b	.L08017CC2
	.word	0x0000023B
	.word	0x0000103C
	.word	0x00001038
	.word	0x000034C4
.L08017BEC:
	mov	r3, sl
	strb	r3, [r5, #4]
	ldr	r4, [r5]
	ldr	r1, [r4]
	lsls	r1, r1, #5
	lsrs	r1, r1, #0x1a
	adds	r1, #1
	movs	r2, #0x3f
	ands	r2, r1
	lsls	r2, r2, #5
	ldrh	r3, [r4, #2]
	ldr	r7, [pc, #0x110]
	adds	r0, r7, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r4, #2]
	movs	r0, #0x3f
	ands	r1, r0
	cmp	r1, #0x3b
	bls	.L08017CC0
	ldr	r2, [r5]
	ldrh	r1, [r2, #2]
	adds	r0, r7, #0
	ands	r0, r1
	strh	r0, [r2, #2]
	ldr	r2, [r5]
	ldr	r1, [r2]
	lsls	r1, r1, #0xb
	lsrs	r1, r1, #0x1b
	adds	r1, #1
	movs	r7, #0x1f
	ands	r1, r7
	ldrb	r3, [r2, #2]
	movs	r4, #0x20
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r2, #2]
	cmp	r1, #0x17
	bls	.L08017CC0
	ldr	r2, [r5]
	ldrb	r1, [r2, #2]
	adds	r0, r4, #0
	ands	r0, r1
	strb	r0, [r2, #2]
	ldr	r4, [r5]
	ldrb	r3, [r4, #1]
	lsls	r0, r3, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	cmp	r0, #0x1e
	bne	.L08017C6C
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #4
	rsbs	r1, r1, #0
	adds	r0, #1
	movs	r2, #3
	ands	r0, r2
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r4, #1]
	movs	r0, #0
.L08017C6C:
	ands	r0, r7
	lsls	r2, r0, #2
	ldrb	r1, [r4, #1]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4, #1]
	ldr	r2, [r5]
	movs	r3, #0
	ldrb	r1, [r2, #1]
	movs	r0, #0x7f
	ands	r0, r1
	cmp	r0, #0
	bne	.L08017C8C
	movs	r3, #1
.L08017C8C:
	cmp	r3, #0
	beq	.L08017CC0
	ldrb	r5, [r2]
	lsls	r0, r5, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r3, r0, #1
	cmp	r3, #6
	bls	.L08017CB0
	movs	r3, #0
	lsrs	r1, r5, #3
	cmp	r1, #0x1c
	bhi	.L08017CB0
	adds	r1, #1
	lsls	r1, r1, #3
	movs	r0, #7
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r2]
.L08017CB0:
	movs	r0, #7
	ands	r3, r0
	ldrb	r1, [r2]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2]
.L08017CC0:
	movs	r0, #1
.L08017CC2:
	cmp	r0, #0
	beq	.L08017D96
	movs	r0, #0x82
	lsls	r0, r0, #5
	add	r0, r8
	ldr	r0, [r0]
	ldr	r0, [r0]
	lsls	r1, r0, #0xb
	lsrs	r5, r1, #0x1b
	lsls	r0, r0, #5
	lsrs	r4, r0, #0x1a
	cmp	r5, #6
	bne	.L08017D1C
	cmp	r4, #0
	bne	.L08017D1C
	ldr	r0, [r6, #0x14]
	ldr	r3, [r0, #0x64]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0xa
	bl	func_080D30D0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08017D92
	mov	r0, r8
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x18
	ldr	r0, [pc, #0x14]
	str	r0, [sp, #0x18]
	str	r4, [r1, #4]
	ldr	r3, [r2]
	mov	r0, r8
	movs	r2, #2
	bl	func_080D30D0
	b	.L08017D92
	.word	0xF81F0000
	.word	0x03D5FFFF
	.byte	0x00
	.byte	0x00
.L08017D1C:
	mov	r0, r8
	adds	r1, r5, #0
	adds	r2, r4, #0
	movs	r3, #0
	bl	func_08019ED0
	cmp	r5, #0x14
	bne	.L08017D4C
	cmp	r4, #0
	bne	.L08017D4C
	ldr	r0, [pc, #0x14]
	add	r0, r8
	ldr	r0, [r0]
	movs	r1, #0
	movs	r2, #0x9e
	bl	func_08012334
	mov	r0, r8
	bl	func_0801D8EC
	b	.L08017D92
	.word	0x10540000
	.byte	0x00
	.byte	0x00
.L08017D4C:
	cmp	r5, #0
	bne	.L08017D64
	cmp	r4, #0
	bne	.L08017D64
	ldr	r0, [r6, #0x14]
	ldr	r3, [r0, #0x64]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #3
	bl	func_080D30D0
	b	.L08017D92
.L08017D64:
	cmp	r5, #2
	bne	.L08017D7C
	cmp	r4, #0
	bne	.L08017D7C
	ldr	r0, [r6, #0x14]
	ldr	r3, [r0, #0x64]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #4
	bl	func_080D30D0
	b	.L08017D92
.L08017D7C:
	cmp	r5, #4
	bne	.L08017D92
	cmp	r4, #0
	bne	.L08017D92
	ldr	r0, [r6, #0x14]
	ldr	r3, [r0, #0x64]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #5
	bl	func_080D30D0
.L08017D92:
	movs	r2, #1
	str	r2, [sp, #0x34]
.L08017D96:
	mov	r5, r8
	adds	r5, #8
	movs	r7, #0xcc
	lsls	r7, r7, #1
	add	r7, r8
	ldr	r3, [sp, #0x28]
	ldr	r0, [r3]
	str	r0, [sp, #0x20]
	add	r0, sp, #0x34
	ldrb	r1, [r0]
	mov	r0, sb
	strb	r1, [r0, #4]
	cmp	r5, r7
	beq	.L08017DF8
.L08017DB2:
	ldr	r4, [r5]
	adds	r6, r4, #0
	cmp	r4, #0
	beq	.L08017DF2
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08017DD8
	ldr	r0, [r4, #0x14]
	ldr	r2, [r0, #0x2c]
	adds	r0, r4, #0
	mov	r1, sb
	bl	func_080D30CC
	b	.L08017DF2
.L08017DD8:
	mov	r1, sl
	cmp	r1, #0
	beq	.L08017DE6
	ldr	r2, [sp, #0x30]
	ldrh	r4, [r4, #4]
	cmp	r2, r4
	bne	.L08017DF2
.L08017DE6:
	ldr	r0, [r6, #0x14]
	ldr	r2, [r0, #0x18]
	adds	r0, r6, #0
	mov	r1, sb
	bl	func_080D30CC
.L08017DF2:
	adds	r5, #4
	cmp	r5, r7
	bne	.L08017DB2
.L08017DF8:
	ldr	r0, [pc, #0x44]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08017E06
	bl	func_0803B03C
.L08017E06:
	ldr	r0, [pc, #0x3c]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08017E14
	bl	func_080AADB8
.L08017E14:
	movs	r6, #0
	ldr	r5, [pc, #0x30]
	add	r5, r8
.L08017E1A:
	ldr	r4, [r5]
	cmp	r4, #0
	beq	.L08017E50
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08017E4C
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08017E50
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	b	.L08017E4E
	.word	0x0000107C
	.word	0x00001028
	.word	0x0000106C
.L08017E4C:
	movs	r0, #0
.L08017E4E:
	strb	r0, [r1]
.L08017E50:
	adds	r5, #4
	adds	r6, #1
	cmp	r6, #1
	bls	.L08017E1A
	movs	r6, #0
	ldr	r5, [pc, #0x28]
	add	r5, r8
.L08017E5E:
	ldr	r4, [r5]
	cmp	r4, #0
	beq	.L08017E8C
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08017E88
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08017E8C
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	b	.L08017E8A
	.word	0x00001074
.L08017E88:
	movs	r0, #0
.L08017E8A:
	strb	r0, [r1]
.L08017E8C:
	adds	r5, #4
	adds	r6, #1
	cmp	r6, #1
	bls	.L08017E5E
	movs	r3, #0
	mov	sl, r3
	ldr	r0, [pc, #0x28]
	add	r0, r8
	mov	sb, r0
	movs	r6, #0x84
	lsls	r6, r6, #5
	add	r6, r8
.L08017EA4:
	ldrb	r1, [r6, #1]
	lsls	r0, r1, #0x1e
	lsrs	r7, r0, #0x1e
	cmp	r7, #1
	beq	.L08017EB0
	b	.L08017FCE
.L08017EB0:
	lsls	r0, r1, #0x1c
	lsrs	r5, r0, #0x1e
	cmp	r5, #1
	beq	.L08017F38
	cmp	r5, #1
	bgt	.L08017EC8
	cmp	r5, #0
	beq	.L08017ECE
	b	.L08017FCE
	.word	0x10880000
	.byte	0x00
	.byte	0x00
.L08017EC8:
	cmp	r5, #2
	beq	.L08017F74
	b	.L08017FCE
.L08017ECE:
	ldr	r4, [r6, #8]
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08017EF4
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	adds	r1, r0, #0
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	bge	.L08017EF0
	adds	r0, r4, #0
	adds	r0, #0x3c
	strb	r7, [r0]
.L08017EF0:
	adds	r0, r1, #0
	b	.L08017EF8
.L08017EF4:
	strb	r5, [r1]
	movs	r0, #2
.L08017EF8:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08017FCE
	ldrb	r1, [r6, #1]
	movs	r2, #0xd
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	ands	r1, r0
	movs	r0, #4
	orrs	r1, r0
	strb	r1, [r6, #1]
	ldr	r4, [r6, #8]
	adds	r0, r4, #0
	adds	r0, #0x28
	ldr	r1, [pc, #0x1c]
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x3c
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	movs	r0, #0x78
	strb	r0, [r6]
	b	.L08017FCE
	.word	0x086B0000
	.byte	0x00
	.byte	0x00
.L08017F38:
	ldrb	r0, [r6]
	subs	r0, #1
	strb	r0, [r6]
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	cmp	r7, #0
	bne	.L08017FCE
	movs	r3, #0xd
	rsbs	r3, r3, #0
	adds	r0, r3, #0
	ands	r0, r1
	movs	r1, #8
	orrs	r0, r1
	strb	r0, [r6, #1]
	ldr	r4, [r6, #8]
	adds	r0, r4, #0
	adds	r0, #0x28
	ldr	r1, [pc, #0x14]
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x3c
	strb	r5, [r0]
	adds	r0, #2
	strb	r7, [r0]
	adds	r0, #1
	strb	r5, [r0]
	b	.L08017FCE
	.word	0x00000873
.L08017F74:
	ldr	r4, [r6, #8]
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08017F9A
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	adds	r1, r0, #0
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	bge	.L08017F96
	adds	r0, r4, #0
	adds	r0, #0x3c
	strb	r7, [r0]
.L08017F96:
	adds	r0, r1, #0
	b	.L08017FA0
.L08017F9A:
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #2
.L08017FA0:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08017FCE
	ldrb	r0, [r6, #1]
	movs	r2, #4
	rsbs	r2, r2, #0
	adds	r1, r2, #0
	ands	r0, r1
	strb	r0, [r6, #1]
	mov	r4, sb
	movs	r5, #0
	ldr	r1, [r6, #8]
	cmp	r5, r1
	beq	.L08017FCC
	cmp	r1, #0
	beq	.L08017FCC
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08017FCC:
	str	r5, [r4]
.L08017FCE:
	movs	r3, #0xc
	add	sb, r3
	adds	r6, #0xc
	movs	r0, #1
	add	sl, r0
	mov	r1, sl
	cmp	r1, #3
	bhi	.L08017FE0
	b	.L08017EA4
.L08017FE0:
	ldr	r0, [pc, #0x64]
	add	r0, r8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08017FFC
	mov	r3, r8
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #4]
	movs	r3, #0xa
	ldrsh	r1, [r2, r3]
	movs	r3, #0xe
	ldrsh	r2, [r2, r3]
	bl	func_080A5398
.L08017FFC:
	ldr	r4, [pc, #0x4c]
	add	r4, r8
	ldr	r0, [r4]
	ldr	r1, [pc, #0x4c]
	adds	r0, r0, r1
	bl	func_0800E4DC
	ldr	r2, [sp, #0x2c]
	cmp	r0, r2
	beq	.L08018036
	ldr	r0, [pc, #0x40]
	add	r0, r8
	ldr	r0, [r0]
	bl	func_08016560
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08018036
	ldr	r0, [r4]
	ldr	r3, [pc, #0x34]
	adds	r0, r0, r3
	bl	func_0809C02C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08018036
	mov	r0, r8
	bl	func_0801D8EC
.L08018036:
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000103C
	.word	0x00001038
	.word	0x00001BD8
	.word	0x00001054
	.word	0x0000214C
	.size func_080179C4, .-func_080179C4

@ ------------------------------------------------------------
@ func_0801805C  @ ROM 0x01805C  (6306 bytes, 2425 ins)  [Stan: func_080182C8 @ 080182C8]
@   refs: 0x08018334, 0x080EFF5D
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801805C
	.type func_0801805C, %function
func_0801805C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x210]
	add	sp, r4
	mov	sb, r0
	ldr	r0, [pc, #0x20c]
	add	r0, sp, r0
	str	r1, [r0]
	movs	r0, #0
	ldr	r1, [pc, #0x208]
	add	r1, sp, r1
	str	r0, [r1]
	movs	r1, #0xce
	lsls	r1, r1, #1
	add	r1, sb
	movs	r2, #0x20
	ldr	r0, [pc, #0x1fc]
	add	r0, sp, r0
	ldr	r0, [r0]
.L08018088:
	strb	r0, [r1]
	subs	r2, #1
	adds	r1, #1
	cmp	r2, #0
	bgt	.L08018088
	ldr	r0, [pc, #0x1f0]
	add	r0, sb
	ldr	r2, [r0]
	ldr	r3, [pc, #0x1e0]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r1, [r3]
	adds	r4, r2, #0
	adds	r4, #0x9c
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080180B4
	adds	r0, r2, #0
	bl	func_0803AA6C
	movs	r0, #0
	strb	r0, [r4]
.L080180B4:
	ldr	r0, [pc, #0x1d0]
	add	r0, sb
	ldr	r2, [r0]
	cmp	r2, #0
	beq	.L080180DA
	ldr	r4, [pc, #0x1bc]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r1, [r4]
	adds	r4, r2, #0
	adds	r4, #0xe5
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080180DA
	adds	r0, r2, #0
	bl	func_0803AEBC
	movs	r0, #0
	strb	r0, [r4]
.L080180DA:
	mov	r5, sb
	ldr	r0, [r5, #4]
	adds	r1, r0, #0
	adds	r1, #0x90
	ldr	r4, [r1]
	ldr	r6, [pc, #0x194]
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r1, [r6]
	ldr	r2, [r6, #4]
	ldr	r3, [r6, #0xc]
	ldr	r4, [r4, #0x10]
	bl	func_080D30D4
	movs	r4, #0xce
	lsls	r4, r4, #1
	add	r4, sb
	movs	r2, #0xdb
	lsls	r2, r2, #4
	add	r2, sb
	ldrb	r0, [r2]
	ldr	r1, [pc, #0x184]
	add	r1, sb
	strb	r0, [r1]
	movs	r3, #0
	ldr	r6, [pc, #0x180]
	add	r6, sp, r6
	str	r2, [r6]
	movs	r0, #0xcc
	lsls	r0, r0, #4
	add	r0, sp, r0
	str	r1, [r0]
	ldrb	r1, [r1]
	cmp	r3, r1
	bhs	.L08018152
	movs	r5, #0xde
	lsls	r5, r5, #1
	add	r5, sb
	ldr	r2, [pc, #0x16c]
	add	r2, sb
.L0801812A:
	ldrb	r0, [r2]
	lsrs	r0, r0, #7
	cmp	r0, #0
	bne	.L08018144
	movs	r0, #0
	ldrsb	r0, [r2, r0]
	lsls	r1, r0, #5
	adds	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, r5, r1
	adds	r1, #0x80
	movs	r0, #0xff
	strb	r0, [r1]
.L08018144:
	adds	r2, #0xc
	adds	r3, #1
	ldr	r6, [pc, #0x14c]
	adds	r0, r4, r6
	ldrb	r0, [r0]
	cmp	r3, r0
	blo	.L0801812A
.L08018152:
	ldr	r1, [pc, #0x148]
	adds	r0, r4, r1
	movs	r2, #0
	strb	r2, [r0]
	ldr	r3, [pc, #0x120]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3, #8]
	ldrb	r1, [r0]
	movs	r0, #0x7c
	subs	r0, r0, r1
	movs	r4, #0xc7
	lsls	r4, r4, #4
	add	r4, sp, r4
	str	r0, [r4]
	cmp	r0, #0x80
	bls	.L08018178
	bl	.L08019604
.L08018178:
	add	r0, sp, #0x14
	strb	r2, [r0]
	add	r0, sp, #0x18
	movs	r1, #3
	mov	r5, sb
	ldr	r4, [r5]
	mov	r6, sb
	adds	r6, #8
	ldr	r2, [pc, #0x114]
	add	r2, sp, r2
	movs	r3, #0xcb
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r2, [r3]
	movs	r5, #0xcc
	lsls	r5, r5, #1
	add	r5, sb
	ldr	r2, [pc, #0x108]
	add	r2, sp, r2
	str	r5, [r2]
	ldr	r3, [pc, #0x104]
	add	r3, sp, r3
	ldr	r5, [pc, #0x104]
	add	r5, sp, r5
	str	r3, [r5]
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L080181B0:
	str	r3, [r0]
	movs	r5, #0x81
	lsls	r5, r5, #2
	adds	r0, r0, r5
	subs	r1, #1
	cmp	r1, r2
	bne	.L080181B0
	ldr	r1, [r4, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	adds	r4, r0, #0
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	ldr	r5, [pc, #0xd8]
	add	r5, sp, r5
	ldr	r2, [pc, #0xa0]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r1, [r2]
	ldr	r2, [r2, #4]
	str	r1, [r5]
	str	r2, [r5, #4]
	add	r1, sp, #0x14
	str	r1, [r5, #8]
	strh	r4, [r5, #0xc]
	strh	r0, [r5, #0xe]
	ldr	r2, [pc, #0xc4]
	add	r2, sp, r2
	str	r6, [r2]
	ldr	r3, [pc, #0xc0]
	add	r3, sp, r3
	str	r6, [r3]
	ldr	r4, [r2]
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L0801820E
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x1c]
	adds	r0, r1, #0
	adds	r1, r5, #0
	bl	func_080D30CC
.L0801820E:
	ldr	r0, [pc, #0x78]
	add	r0, sb
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L0801821E
	add	r1, sp, #0x14
	bl	func_0803B0FC
.L0801821E:
	ldr	r0, [pc, #0x9c]
	add	r0, sb
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08018230
	ldr	r2, [r5]
	add	r1, sp, #0x14
	bl	func_080AAE48
.L08018230:
	ldr	r1, [r5]
	ldr	r2, [r5, #8]
	ldr	r0, [pc, #0x68]
	add	r0, sp, r0
	str	r1, [r0]
	movs	r5, #0xcb
	lsls	r5, r5, #4
	add	r5, sp, r5
	ldr	r5, [r5]
	str	r2, [r5, #4]
	ldr	r0, [pc, #0x78]
	add	r0, sb
	ldr	r4, [r0]
	cmp	r4, #0
	bne	.L08018250
	b	.L08018612
.L08018250:
	movs	r5, #0
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080182C4
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	adds	r2, r0, #0
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L08018274
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	strb	r0, [r1]
.L08018274:
	adds	r0, r2, #0
	b	.L080182CA
	.word	0xFFFFF320
	.word	0x00000C6C
	.word	0x00000C58
	.word	0x00001024
	.word	0x0000107C
	.word	0x00000DB1
	.word	0x00000CBC
	.word	0x00000D1D
	.word	0x00000C15
	.word	0x00000C14
	.word	0x00000C5C
	.word	0x00000CC4
	.word	0x00000828
	.word	0x00000CC8
	.word	0x00000C28
	.word	0x00000C98
	.word	0x00000C74
	.word	0x00001028
	.word	0x0000105C
.L080182C4:
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #2
.L080182CA:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L080182DE
	movs	r0, #0x83
	lsls	r0, r0, #5
	add	r0, sb
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080182DE
	movs	r5, #1
.L080182DE:
	cmp	r5, #0
	beq	.L0801830C
	movs	r0, #0x83
	lsls	r0, r0, #5
	add	r0, sb
	movs	r4, #0
	strb	r4, [r0]
	ldr	r0, [pc, #0x3c]
	add	r0, sb
	ldr	r5, [r0]
	adds	r0, r5, #0
	adds	r0, #0x28
	movs	r1, #1
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x3c
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r4, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L0801830C:
	mov	r6, sb
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_080D30C8
	subs	r0, #0xa
	cmp	r0, #0x1d
	bls	.L08018320
	b	.L08018612
.L08018320:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000105C
	.word	0x08018334
	.word	0x08018504
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018476
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018520
	.word	0x08018612
	.word	0x080183AC
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x08018612
	.word	0x080184E8
	.word	0x44484821
	.word	0x46496805
	.word	0x69816808
	.word	0xF0BA4648
	.word	0x2430FE85
	.word	0x46801A20
	.word	0x6810464A
	.word	0x464869C1
	.word	0xFE7CF0BA
	.word	0x23CB1A27
	.word	0x446B011B
	.word	0x469A681B
	.word	0x446C4C16
	.word	0x680B6AA9
	.word	0x00928EAA
	.word	0x18806AE8
	.word	0x1C208802
	.word	0xF0BA691B
	.word	0x1C26FE6D
	.word	0x010020CB
	.word	0x68004468
	.word	0x1C286844
	.word	0x6841C808
	.word	0x43084248
	.word	0xDA192800
	.word	0x1C2A89A9
	.word	0x48093210
	.word	0x96019000
	.word	0x91039302
	.word	0x1C209204
	.word	0x1C3A4641
	.word	0x4C0523FF
	.word	0xFE52F0BA
	.word	0x0000E009
	.word	0x0000105C
	.word	0x00000C38
	.word	0x01FFFFFF
	.word	0x030004DC
	.word	0x28002000
	.word	0xE0E2D100
	.word	0x303C1C28
	.word	0x1C077801
	.word	0xD1002900
	.word	0x4652E0DB
	.word	0x1C326811
	.word	0x1C283208
	.word	0xFEEEF08B
	.word	0x303D1C28
	.word	0x28007800
	.word	0xE0B8D000
	.word	0x481AE0BE
	.word	0x68044448
	.word	0x6818464B
	.word	0x46486981
	.word	0xFE20F0BA
	.word	0x1A092168
	.word	0x464D4688
	.word	0x69C16828
	.word	0xF0BA4648
	.word	0x2130FE17
	.word	0x1C251A0F
	.word	0x013626CB
	.word	0x6836446E
	.word	0x4C0E46B2
	.word	0x6AA9446C
	.word	0x8EAA680B
	.word	0x6AE80092
	.word	0x88021880
	.word	0x691B1C20
	.word	0xFE06F0BA
	.word	0x20CB1C26
	.word	0x44680100
	.word	0x68446800
	.word	0xC8081C28
	.word	0x42486841
	.word	0x28004308
	.word	0xE7B1DB98
	.word	0x0000105C
	.word	0x00000C38
	.word	0x44484805
	.word	0x464B6804
	.word	0x69816818
	.word	0xF0BA4648
	.word	0x2118FDE7
	.word	0x0000E7C5
	.word	0x0000105C
	.word	0x44484805
	.word	0x464B6804
	.word	0x69816818
	.word	0xF0BA4648
	.word	0x2138FDD9
	.word	0x0000E7B7
	.word	0x0000105C
	.word	0x44484822
	.word	0x464B6804
	.word	0x69816818
	.word	0xF0BA4648
	.word	0x2168FDCB
	.word	0x46881A09
	.word	0x6828464D
	.word	0x464869C1
	.word	0xFDC2F0BA
	.word	0x1A0F2130
	.word	0x26CB1C25
	.word	0x446E0136
	.word	0x46B26836
	.word	0x446C4C16
	.word	0x680B6AA9
	.word	0x00928EAA
	.word	0x18806AE8
	.word	0x1C208802
	.word	0xF0BA691B
	.word	0x1C26FDB1
	.word	0x010020CB
	.word	0x68004468
	.word	0x1C286844
	.word	0x6841C808
	.word	0x43084248
	.word	0xDA192800
	.word	0x1C2A89A9
	.word	0x48093210
	.word	0x96019000
	.word	0x91039302
	.word	0x1C209204
	.word	0x1C3A4641
	.word	0x4C0523FF
	.word	0xFD96F0BA
	.word	0x0000E009
	.word	0x0000105C
	.word	0x00000C38
	.word	0x01FFFFFF
	.word	0x030004DC
	.word	0x28002000
	.word	0x1C28D027
	.word	0x7801303C
	.word	0x29001C07
	.word	0x4652D021
	.word	0x1C326811
	.word	0x1C283208
	.word	0xFE34F08B
	.word	0x303D1C28
	.word	0x28007800
	.word	0x1C31D006
	.word	0x1C283110
	.word	0xF08B2201
	.word	0xE00CFEC5
	.word	0x343E1C2C
	.word	0x28007820
	.word	0x1C31D107
	.word	0x1C283110
	.word	0xF08B2201
	.word	0x2001FEB9
	.word	0x20007020
	.byte	0x38
	.byte	0x70
.L08018612:
	ldr	r0, [pc, #0x2c]
	add	r0, sb
	ldr	r4, [r0]
	cmp	r4, #0
	bne	.L0801861E
	b	.L0801873A
.L0801861E:
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08018644
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08018648
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	b	.L08018646
	.word	0x10640000
	.byte	0x00
	.byte	0x00
.L08018644:
	movs	r0, #0
.L08018646:
	strb	r0, [r1]
.L08018648:
	ldr	r0, [pc, #0x88]
	add	r0, sb
	ldr	r4, [r0]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x58
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x10
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	mov	sl, r6
	ldr	r4, [pc, #0x58]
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
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080186E4
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #0x14]
	bl	func_080D30D4
	b	.L080186E6
	.word	0x10640000
	.word	0x0C380000
	.word	0xFFFF0000
	.word	0x04DC01FF
	.byte	0x00
	.byte	0x03
.L080186E4:
	movs	r0, #0
.L080186E6:
	cmp	r0, #0
	beq	.L0801873A
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L0801873A
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0801871C
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08018736
.L0801871C:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08018736
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08018736:
	movs	r0, #0
	strb	r0, [r7]
.L0801873A:
	movs	r3, #0
	ldr	r4, [pc, #0xb0]
	add	r4, sp, r4
	str	r3, [r4]
	movs	r5, #0xde
	lsls	r5, r5, #2
	movs	r6, #0xcd
	lsls	r6, r6, #4
	add	r6, sp, r6
	str	r5, [r6]
	ldr	r0, [pc, #0xa4]
	add	r0, sb
	ldr	r1, [pc, #0xa4]
	add	r1, sp, r1
	str	r0, [r1]
.L08018758:
	ldr	r2, [pc, #0x9c]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r4, [r2]
	cmp	r4, #0
	beq	.L0801885E
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r5, #0xcd
	lsls	r5, r5, #4
	add	r5, sp, r5
	ldr	r5, [r5]
	subs	r0, r5, r0
	mov	r8, r0
	mov	r6, sb
	ldr	r0, [r6]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0xf0
	lsls	r1, r1, #1
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	mov	sl, r0
	ldr	r4, [pc, #0x60]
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
	movs	r1, #0xcb
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r3, [r1, #4]
	adds	r0, r5, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08018808
	ldrh	r0, [r5, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x10
	ldr	r4, [pc, #0x28]
	str	r4, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0x55
	ldr	r4, [pc, #0x18]
	bl	func_080D30D4
	b	.L0801880A
	.word	0x00000C78
	.word	0x0000106C
	.word	0x00000CD4
	.word	0x00000C38
	.word	0x01FFFFFF
	.word	0x030004DC
.L08018808:
	movs	r0, #0
.L0801880A:
	cmp	r0, #0
	beq	.L0801885E
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L0801885E
	mov	r0, sl
	ldr	r1, [r0]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08018840
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0801885A
.L08018840:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0801885A
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0801885A:
	movs	r0, #0
	strb	r0, [r7]
.L0801885E:
	movs	r2, #0xcd
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r1, [r2]
	adds	r1, #0x28
	str	r1, [r2]
	ldr	r4, [pc, #0x44]
	add	r4, sp, r4
	ldr	r3, [r4]
	adds	r3, #4
	str	r3, [r4]
	ldr	r6, [pc, #0x3c]
	add	r6, sp, r6
	ldr	r5, [r6]
	adds	r5, #1
	str	r5, [r6]
	cmp	r5, #1
	bhi	.L08018884
	b	.L08018758
.L08018884:
	ldr	r4, [pc, #0x30]
	add	r4, sb
	ldr	r0, [r4]
	cmp	r0, #0
	bne	.L08018890
	b	.L08018B0A
.L08018890:
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_080D30C8
	cmp	r0, #2
	bne	.L080188A2
	b	.L08018A22
.L080188A2:
	cmp	r0, #2
	bgt	.L080188BC
	cmp	r0, #0
	bne	.L080188AC
	b	.L080189FC
.L080188AC:
	b	.L08018B0A
	.word	0x0CD40000
	.word	0x0C780000
	.word	0x10740000
	.byte	0x00
	.byte	0x00
.L080188BC:
	cmp	r0, #3
	beq	.L0801898E
	cmp	r0, #7
	beq	.L080188C6
	b	.L08018B0A
.L080188C6:
	ldr	r4, [r4]
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x8b
	lsls	r1, r1, #2
	subs	r1, r1, r0
	mov	r8, r1
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x86
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r4, #0xcb
	lsls	r4, r4, #4
	add	r4, sp, r4
	ldr	r4, [r4]
	mov	sl, r4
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
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0801895C
.L0801892C:
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x20]
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0x55
	ldr	r4, [pc, #0x10]
	bl	func_080D30D4
	b	.L0801895E
	.word	0x0C380000
	.word	0xFFFF0000
	.word	0x04DC01FF
	.byte	0x00
	.byte	0x03
.L0801895C:
	movs	r0, #0
.L0801895E:
	cmp	r0, #0
	bne	.L08018964
	b	.L08018B0A
.L08018964:
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	bne	.L08018972
	b	.L08018B0A
.L08018972:
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0801898C
	b	.L08018ADE
.L0801898C:
	b	.L08018AEC
.L0801898E:
	ldr	r4, [r4]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x9b
	lsls	r1, r1, #2
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x76
.L080189B2:
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	mov	sl, r6
	ldr	r4, [pc, #0x34]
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
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0801892C
	b	.L0801895C
	.word	0x0C380000
	.byte	0x00
	.byte	0x00
.L080189FC:
	ldr	r4, [r4]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0xb0
	lsls	r1, r1, #1
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x23
	b	.L080189B2
.L08018A22:
	ldr	r4, [r4]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x88
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x23
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	mov	sl, r6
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
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08018AB4
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x1c]
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0x55
	ldr	r4, [pc, #0xc]
	bl	func_080D30D4
	b	.L08018AB6
	.word	0x00000C38
	.word	0x01FFFFFF
	.word	0x030004DC
.L08018AB4:
	movs	r0, #0
.L08018AB6:
	cmp	r0, #0
	beq	.L08018B0A
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L08018B0A
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08018AEC
.L08018ADE:
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08018B06
.L08018AEC:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08018B06
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08018B06:
	movs	r0, #0
	strb	r0, [r7]
.L08018B0A:
	ldr	r0, [pc, #0x8c]
	add	r0, sb
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L08018C02
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	ldr	r1, [pc, #0x78]
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x13
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	mov	sl, r6
	ldr	r4, [pc, #0x5c]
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
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08018BAC
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0x55
	ldr	r4, [pc, #0x14]
	bl	func_080D30D4
	b	.L08018BAE
	.word	0x00001078
	.word	0x00000235
	.word	0x00000C38
	.word	0x01FFFFFF
	.word	0x030004DC
.L08018BAC:
	movs	r0, #0
.L08018BAE:
	cmp	r0, #0
	beq	.L08018C02
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L08018C02
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08018BE4
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08018BFE
.L08018BE4:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08018BFE
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08018BFE:
	movs	r0, #0
	strb	r0, [r7]
.L08018C02:
	ldr	r0, [pc, #0x2c]
	add	r0, sb
	ldr	r4, [r0]
	cmp	r4, #0
	bne	.L08018C0E
	b	.L08018E56
.L08018C0E:
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08018C34
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08018C38
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	b	.L08018C36
	.word	0x10580000
	.byte	0x00
	.byte	0x00
.L08018C34:
	movs	r0, #0
.L08018C36:
	strb	r0, [r1]
.L08018C38:
	ldr	r0, [pc, #0x28]
	add	r0, sb
	ldr	r0, [r0]
	movs	r3, #0xfa
	lsls	r3, r3, #1
	adds	r0, r0, r3
	bl	func_0800BEF4
	adds	r5, r0, #0
	mov	r4, sb
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_080D30C8
	cmp	r0, #0x1d
	beq	.L08018C68
	cmp	r0, #0x27
	bne	.L08018C60
	b	.L08018D5E
.L08018C60:
	b	.L08018E56
	.word	0x10380000
	.byte	0x00
	.byte	0x00
.L08018C68:
	ldr	r0, [pc, #0x94]
	add	r0, sb
	ldr	r6, [r0]
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	ldr	r4, [pc, #0x88]
	lsls	r5, r5, #1
	adds	r1, r5, r4
	ldrb	r1, [r1]
	lsls	r1, r1, #3
	subs	r1, r1, r0
	mov	r8, r1
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	adds	r4, #1
	adds	r5, r5, r4
	ldrb	r1, [r5]
	lsls	r1, r1, #3
	subs	r7, r1, r0
	movs	r3, #0xcb
	lsls	r3, r3, #4
	add	r3, sp, r3
	ldr	r3, [r3]
	mov	sl, r3
	ldr	r4, [pc, #0x5c]
	add	r4, sp, r4
	ldr	r1, [r6, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r5, r4, #0
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r6, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08018D14
	ldrh	r1, [r6, #0xc]
	adds	r2, r6, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x28]
	str	r0, [sp]
	str	r5, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #0x18]
	bl	func_080D30D4
	b	.L08018D16
	.word	0x10580000
	.word	0xFF5D0000
	.word	0x0C38080E
	.word	0xFFFF0000
	.word	0x04DC01FF
	.byte	0x00
	.byte	0x03
.L08018D14:
	movs	r0, #0
.L08018D16:
	cmp	r0, #0
	bne	.L08018D1C
	b	.L08018E56
.L08018D1C:
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	bne	.L08018D2A
	b	.L08018E56
.L08018D2A:
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r5, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08018D4A
	adds	r1, r5, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	b	.L08018E30
.L08018D4A:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08018D56
	b	.L08018E52
.L08018D56:
	adds	r1, r5, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	b	.L08018E48
.L08018D5E:
	ldr	r0, [pc, #0x8c]
	add	r0, sb
	ldr	r5, [r0]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	ldr	r4, [pc, #0x7c]
	ldrb	r1, [r4]
	lsls	r1, r1, #3
	subs	r1, r1, r0
	mov	r8, r1
	mov	r6, sb
	ldr	r0, [r6]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	ldrb	r1, [r4, #1]
	lsls	r1, r1, #3
	subs	r7, r1, r0
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	mov	sl, r0
	ldr	r4, [pc, #0x5c]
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
	movs	r1, #0xcb
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r4, [r1, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08018E00
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #0x14]
	bl	func_080D30D4
	b	.L08018E02
	.word	0x00001058
	.word	0x080EFF5D
	.word	0x00000C38
	.word	0x01FFFFFF
	.word	0x030004DC
.L08018E00:
	movs	r0, #0
.L08018E02:
	cmp	r0, #0
	beq	.L08018E56
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L08018E56
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08018E38
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
.L08018E30:
	movs	r2, #1
	bl	func_080A437C
	b	.L08018E52
.L08018E38:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08018E52
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
.L08018E48:
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08018E52:
	movs	r0, #0
	strb	r0, [r7]
.L08018E56:
	ldr	r4, [pc, #0x3c]
	add	r4, sb
	ldr	r0, [r4]
	cmp	r0, #0
	bne	.L08018E62
	b	.L08018FC6
.L08018E62:
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_080D30C8
	cmp	r0, #0x1d
	beq	.L08018E74
	b	.L08018FC6
.L08018E74:
	ldr	r0, [pc, #0x20]
	add	r0, sb
	ldr	r0, [r0]
	movs	r5, #0xfa
	lsls	r5, r5, #1
	adds	r0, r0, r5
	bl	func_0800BEF4
	cmp	r0, #1
	beq	.L08018EE0
	cmp	r0, #1
	blo	.L08018E9C
	cmp	r0, #2
	beq	.L08018F20
	b	.L08018FC6
	.word	0x10680000
	.word	0x10380000
	.byte	0x00
	.byte	0x00
.L08018E9C:
	ldr	r4, [r4]
	mov	r6, sb
	ldr	r0, [r6]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0xa0
	subs	r1, r1, r0
	mov	r8, r1
	ldr	r0, [r6]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x30
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	mov	sl, r0
	adds	r6, r5, #0
	adds	r6, #0x28
.L08018ECE:
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08018F6E
	b	.L08018F98
.L08018EE0:
	ldr	r4, [r4]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x8c
	lsls	r1, r1, #1
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x30
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	mov	sl, r6
	adds	r6, r5, #0
	adds	r6, #0x28
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	b	.L08018ECE
.L08018F20:
	ldr	r4, [r4]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0xac
	lsls	r1, r1, #1
	subs	r1, r1, r0
	mov	r8, r1
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	movs	r1, #0x30
	subs	r7, r1, r0
	adds	r5, r4, #0
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	mov	sl, r6
	adds	r6, r5, #0
	adds	r6, #0x28
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r4, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08018F98
.L08018F6E:
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	ldr	r0, [pc, #0x18]
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r7, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L08018F9A
	.word	0x01FFFFFF
	.word	0x030004DC
.L08018F98:
	movs	r0, #0
.L08018F9A:
	cmp	r0, #0
	beq	.L08018FC6
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08018FC6
	mov	r2, sl
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L08018FC6:
	ldr	r1, [pc, #0x40]
	add	r1, sb
	ldr	r4, [r1]
	rsbs	r0, r4, #0
	orrs	r0, r4
	cmp	r0, #0
	blt	.L08018FD6
	b	.L08019296
.L08018FD6:
	adds	r5, r1, #0
	ldrb	r2, [r5, #8]
	cmp	r2, #0
	beq	.L0801903E
	ldrb	r0, [r5, #9]
	subs	r0, #1
	movs	r2, #0
	strb	r0, [r5, #9]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801900C
	ldr	r1, [r5]
	cmp	r2, r1
	beq	.L08019002
	cmp	r1, #0
	beq	.L08019002
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08019002:
	movs	r0, #0
	str	r0, [r5]
	b	.L08019032
	.word	0x0000102C
.L0801900C:
	ldr	r4, [r5]
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08019030
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08019032
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	strb	r0, [r1]
	b	.L08019032
.L08019030:
	strb	r2, [r1]
.L08019032:
	ldrb	r0, [r5, #0xa]
	adds	r0, #1
	movs	r1, #7
	ands	r0, r1
	strb	r0, [r5, #0xa]
	b	.L08019088
.L0801903E:
	adds	r1, r4, #0
	adds	r1, #0x3f
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08019064
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E634
	adds	r2, r0, #0
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L08019060
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #1
	strb	r0, [r1]
.L08019060:
	adds	r0, r2, #0
	b	.L08019068
.L08019064:
	strb	r2, [r1]
	movs	r0, #2
.L08019068:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08019088
	movs	r4, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L08019086
	cmp	r1, #0
	beq	.L08019086
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08019086:
	str	r4, [r5]
.L08019088:
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	adds	r4, r0, #0
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	adds	r2, r0, #0
	ldr	r1, [pc, #0xa8]
	add	r1, sb
	movs	r6, #0xcb
	lsls	r6, r6, #4
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r0, [pc, #0xa0]
	add	r0, sp, r0
	str	r6, [r0]
	ldr	r5, [r1]
	rsbs	r0, r5, #0
	orrs	r0, r5
	cmp	r0, #0
	blt	.L080190C2
	b	.L08019296
.L080190C2:
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	bne	.L080190CA
	b	.L080191C4
.L080190CA:
	ldrb	r0, [r1, #0xa]
	cmp	r0, #2
	bhi	.L080190D2
	b	.L08019296
.L080190D2:
	movs	r3, #4
	ldrsh	r0, [r1, r3]
	subs	r0, r0, r4
	movs	r6, #0xc8
	lsls	r6, r6, #4
	add	r6, sp, r6
	str	r0, [r6]
	movs	r0, #6
	ldrsh	r1, [r1, r0]
	subs	r2, r1, r2
	mov	sl, r2
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r1
	mov	r8, r0
	adds	r6, r5, #0
	ldr	r4, [pc, #0x64]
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
	movs	r1, #0xcb
	lsls	r1, r1, #4
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r3, [r1, #4]
	adds	r0, r5, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08019160
	ldrh	r0, [r5, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r4, r8
	str	r4, [sp]
	str	r7, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	movs	r5, #0xc8
	lsls	r5, r5, #4
	add	r5, sp, r5
	ldr	r1, [r5]
	mov	r2, sl
	movs	r3, #0xaa
	ldr	r4, [pc, #0x14]
	bl	func_080D30D4
	b	.L08019162
	.word	0x102C0000
	.word	0x0C7C0000
	.word	0x0C380000
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08019160:
	movs	r0, #0
.L08019162:
	cmp	r0, #0
	bne	.L08019168
	b	.L08019296
.L08019168:
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	bne	.L08019176
	b	.L08019296
.L08019176:
	ldr	r0, [pc, #0x28]
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080191A4
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L080191BE
	.word	0x00000C7C
.L080191A4:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080191BE
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L080191BE:
	movs	r0, #0
	strb	r0, [r5]
	b	.L08019296
.L080191C4:
	movs	r3, #4
	ldrsh	r0, [r1, r3]
	subs	r0, r0, r4
	mov	sl, r0
	movs	r4, #6
	ldrsh	r1, [r1, r4]
	subs	r2, r1, r2
	mov	r8, r2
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
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r3, [r0, #4]
	adds	r0, r5, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08019238
	ldrh	r0, [r5, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x10
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sl
	mov	r2, r8
	movs	r3, #0xaa
	ldr	r4, [pc, #0xc]
	bl	func_080D30D4
	b	.L0801923A
	.word	0x0C380000
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08019238:
	movs	r0, #0
.L0801923A:
	cmp	r0, #0
	beq	.L08019296
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L08019296
	ldr	r2, [pc, #0x28]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r1, [r2]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08019278
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08019292
	.word	0x00000C7C
.L08019278:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08019292
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08019292:
	movs	r0, #0
	strb	r0, [r7]
.L08019296:
	movs	r3, #0
	ldr	r4, [pc, #0xc4]
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r7, [pc, #0xc4]
	add	r7, sb
	ldr	r5, [pc, #0xc4]
	add	r5, sb
	ldr	r6, [pc, #0xc4]
	add	r6, sp, r6
	str	r5, [r6]
.L080192AC:
	ldr	r1, [pc, #0xbc]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L080192BE
	b	.L080193E0
.L080192BE:
	ldrh	r4, [r7]
	lsls	r4, r4, #3
	adds	r4, #8
	ldrh	r5, [r7, #2]
	lsls	r5, r5, #3
	adds	r5, #8
	ldr	r6, [r7, #4]
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	subs	r4, r4, r0
	ldr	r3, [pc, #0x94]
	add	r3, sp, r3
	str	r4, [r3]
	mov	r4, sb
	ldr	r0, [r4]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	subs	r0, r5, r0
	mov	sl, r0
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r5
	mov	r8, r0
	movs	r5, #0xcb
	lsls	r5, r5, #4
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r0, [pc, #0x70]
	add	r0, sp, r0
	str	r5, [r0]
	ldr	r4, [pc, #0x70]
	add	r4, sp, r4
	ldr	r1, [r6, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r5, r4, #0
	movs	r0, #0xcb
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r3, [r0, #4]
	adds	r0, r6, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08019380
	ldrh	r0, [r6, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x10
	mov	r4, r8
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r2, [pc, #0x20]
	add	r2, sp, r2
	ldr	r1, [r2]
	mov	r2, sl
	movs	r3, #0xaa
	ldr	r4, [pc, #0x20]
	bl	func_080D30D4
	b	.L08019382
	.word	0x00000C84
	.word	0x00001084
	.word	0x00001081
	.word	0x00000CCC
	.word	0x00000C88
	.word	0x00000C8C
	.word	0x00000C38
	.word	0x030004DC
.L08019380:
	movs	r0, #0
.L08019382:
	cmp	r0, #0
	beq	.L080193E0
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	r8, r0
	cmp	r1, #0
	beq	.L080193E0
	ldr	r3, [pc, #0x28]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r1, [r3]
	adds	r2, r5, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080193C0
	adds	r1, r5, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L080193DA
	.word	0x00000C8C
.L080193C0:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080193DA
	adds	r1, r5, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L080193DA:
	movs	r0, #0
	mov	r4, r8
	strb	r0, [r4]
.L080193E0:
	adds	r7, #0xc
	ldr	r6, [pc, #0x108]
	add	r6, sp, r6
	ldr	r5, [r6]
	adds	r5, #0xc
	str	r5, [r6]
	ldr	r1, [pc, #0x100]
	add	r1, sp, r1
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
	cmp	r0, #3
	bhi	.L080193FC
	b	.L080192AC
.L080193FC:
	ldr	r0, [pc, #0xf4]
	ldr	r0, [r0]
	movs	r2, #0
	movs	r3, #0xc9
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r2, [r3]
	ldr	r4, [pc, #0xec]
	adds	r7, r0, r4
.L0801940E:
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L0801941A
	b	.L0801953E
.L0801941A:
	ldrh	r4, [r7, #2]
	lsls	r4, r4, #0x16
	lsrs	r4, r4, #0x16
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_080D30C8
	cmp	r4, r0
	beq	.L08019432
	b	.L0801953E
.L08019432:
	ldrb	r1, [r7, #3]
	lsrs	r1, r1, #2
	ldrh	r4, [r7, #4]
	ldr	r0, [pc, #0xc0]
	ands	r4, r0
	lsls	r4, r4, #6
	orrs	r4, r1
	lsls	r4, r4, #0x10
	asrs	r4, r4, #0x10
	ldr	r6, [r7, #4]
	lsls	r6, r6, #6
	asrs	r6, r6, #0x10
	ldrb	r5, [r7]
	lsls	r5, r5, #0x1c
	lsrs	r5, r5, #0x1e
	ldr	r0, [pc, #0xac]
	add	r0, sb
	movs	r2, #0xc9
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r2, [r2]
	lsls	r1, r2, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	r8, r0
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	subs	r4, r4, r0
	ldr	r1, [pc, #0x90]
	add	r1, sp, r1
	str	r4, [r1]
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	subs	r0, r6, r0
	mov	ip, r0
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r6
	mov	sl, r0
	mov	r6, r8
	movs	r3, #0xcb
	lsls	r3, r3, #4
	add	r3, sp, r3
	ldr	r3, [r3]
	mov	r8, r3
	lsls	r3, r5, #2
	orrs	r3, r5
	lsls	r0, r5, #4
	orrs	r3, r0
	lsls	r5, r5, #6
	orrs	r3, r5
	adds	r5, r6, #0
	adds	r5, #0x28
	mov	r4, r8
	ldr	r4, [r4, #4]
	ldr	r0, [pc, #0x54]
	add	r0, sp, r0
	str	r4, [r0]
	adds	r0, r6, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08019510
	ldrh	r0, [r6, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x10
	mov	r4, sl
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	ldr	r1, [pc, #0x30]
	add	r1, sp, r1
	ldr	r0, [r1]
	ldr	r2, [pc, #0x24]
	add	r2, sp, r2
	ldr	r1, [r2]
	mov	r2, ip
	ldr	r4, [pc, #0x24]
	bl	func_080D30D4
	b	.L08019512
	.word	0x00000CCC
	.word	0x00000C84
	.word	0x0300040C
	.word	0x000004DC
	.word	0x000003FF
	.word	0x000010B0
	.word	0x00000C94
	.word	0x00000CD8
	.word	0x030004DC
.L08019510:
	movs	r0, #0
.L08019512:
	cmp	r0, #0
	beq	.L0801953E
	adds	r4, r6, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L0801953E
	mov	r3, r8
	ldr	r1, [r3]
	adds	r2, r5, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r1, r5, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L0801953E:
	adds	r7, #0xc
	movs	r5, #0xc9
	lsls	r5, r5, #4
	add	r5, sp, r5
	ldr	r4, [r5]
	adds	r4, #1
	str	r4, [r5]
	cmp	r4, #6
	bhs	.L08019552
	b	.L0801940E
.L08019552:
	movs	r0, #0xcc
	lsls	r0, r0, #1
	add	r0, sb
	ldr	r5, [r0]
	cmp	r5, #0x64
	blo	.L08019560
	movs	r5, #0
.L08019560:
	lsls	r0, r5, #2
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	ldr	r1, [r1]
	adds	r6, r1, r0
	ldr	r2, [pc, #0x20]
	add	r2, sp, r2
	ldr	r7, [r2]
	adds	r4, r6, #0
	add	r0, sp, #0x14
	ldrb	r0, [r0]
	movs	r3, #0xc7
	lsls	r3, r3, #4
	add	r3, sp, r3
	ldr	r3, [r3]
	cmp	r0, r3
	blo	.L08019590
	subs	r0, r4, r1
	b	.L080195D6
	.word	0x0C980000
	.word	0x0CC40000
	.byte	0x00
	.byte	0x00
.L08019590:
	ldr	r0, [pc, #0x170]
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r4, r0
	beq	.L080195AE
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L080195AE
	ldr	r0, [r3, #0x14]
	ldr	r1, [pc, #0x164]
	add	r1, sp, r1
	ldr	r2, [r0, #0x1c]
	adds	r0, r3, #0
	bl	func_080D30CC
.L080195AE:
	adds	r4, #4
	cmp	r4, r7
	bne	.L080195BA
	ldr	r1, [pc, #0x154]
	add	r1, sp, r1
	ldr	r4, [r1]
.L080195BA:
	cmp	r4, r6
	beq	.L080195D8
	add	r0, sp, #0x14
	ldrb	r0, [r0]
	movs	r2, #0xc7
	lsls	r2, r2, #4
	add	r2, sp, r2
	ldr	r2, [r2]
	cmp	r0, r2
	blo	.L08019590
	ldr	r3, [pc, #0x13c]
	add	r3, sp, r3
	ldr	r3, [r3]
	subs	r0, r4, r3
.L080195D6:
	asrs	r5, r0, #2
.L080195D8:
	movs	r0, #0xcc
	lsls	r0, r0, #1
	add	r0, sb
	str	r5, [r0]
	ldr	r4, [pc, #0x12c]
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r1, [r4, #8]
	add	r0, sp, #0x14
	bl	func_08094510
	ldr	r5, [pc, #0x124]
	add	r5, sp, r5
	ldr	r0, [r5]
	add	r6, sp, #0x18
	cmp	r6, r0
	beq	.L08019604
	adds	r1, r6, #0
.L080195FC:
	ldr	r2, [pc, #0x118]
	adds	r0, r0, r2
	cmp	r1, r0
	bne	.L080195FC
.L08019604:
	mov	r3, sb
	ldr	r0, [r3, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r1, [r0]
	movs	r0, #1
	movs	r4, #0xce
	lsls	r4, r4, #1
	add	r4, sb
	ldr	r5, [pc, #0x100]
	add	r5, sp, r5
	str	r4, [r5]
	ldr	r6, [pc, #0xec]
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r7, [r6]
	adds	r2, r1, #0
	eors	r2, r0
	movs	r3, #0xca
	lsls	r3, r3, #4
	add	r3, sp, r3
	str	r2, [r3]
	movs	r4, #0
	ldr	r5, [pc, #0xe8]
	add	r5, sp, r5
	str	r4, [r5]
	ldr	r6, [pc, #0xe4]
	add	r6, sp, r6
	ldr	r6, [r6]
	ldrb	r6, [r6]
	ldr	r0, [pc, #0xe0]
	add	r0, sp, r0
	str	r6, [r0]
	cmp	r4, r6
	blo	.L08019650
	b	.L080198A4
.L08019650:
	ldr	r1, [pc, #0xc8]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r2, [pc, #0xd4]
	adds	r0, r1, r2
	ldr	r2, [pc, #0xc4]
	add	r2, sp, r2
	ldr	r2, [r2]
	lsls	r1, r2, #1
	adds	r1, r1, r2
	lsls	r1, r1, #2
	adds	r0, r0, r1
	mov	sl, r0
	ldrb	r0, [r0, #9]
	lsrs	r0, r0, #7
	adds	r2, #1
	ldr	r4, [pc, #0xbc]
	add	r4, sp, r4
	str	r2, [r4]
	cmp	r0, #0
	beq	.L0801967C
	b	.L0801988C
.L0801967C:
	mov	r5, sl
	movs	r1, #9
	ldrsb	r1, [r5, r1]
	ldr	r6, [pc, #0x98]
	add	r6, sp, r6
	ldr	r2, [r6]
	adds	r2, #0x20
	lsls	r0, r1, #5
	adds	r0, r0, r1
	lsls	r0, r0, #2
	adds	r2, r2, r0
	mov	r8, r2
	mov	r4, r8
	adds	r4, #0x82
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L080196A6
	ldrb	r0, [r5, #0xa]
	cmp	r0, #0
	beq	.L080196A6
	b	.L0801988C
.L080196A6:
	mov	r1, r8
	adds	r1, #0x60
	movs	r0, #0xca
	lsls	r0, r0, #4
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080196B8
	mov	r1, r8
.L080196B8:
	mov	r3, sl
	ldrb	r2, [r3, #8]
	lsls	r2, r2, #5
	ldr	r5, [pc, #0x74]
	adds	r2, r2, r5
	add	r0, sp, #0x14
	movs	r3, #0x20
	bl	func_08008F14
	mov	r6, sp
	adds	r6, #0x14
	ldr	r0, [pc, #0x68]
	add	r0, sp, r0
	str	r6, [r0]
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L0801973C
	cmp	r1, #0
	beq	.L080196EC
	adds	r0, r1, #0
	add	r1, sp, #0x14
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080196EC:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	mov	r8, r4
	ldr	r0, [pc, #0x28]
	add	r0, sp, r0
	ldr	r6, [r0]
	adds	r6, #1
	ldr	r0, [pc, #0x30]
	add	r0, sp, r0
	str	r6, [r0]
	b	.L08019872
	.word	0x00000C74
	.word	0x00000C28
	.word	0x00000C98
	.word	0x00000C6C
	.word	0x00000CC8
	.word	0xFFFFFDFC
	.word	0x00000C9C
	.word	0x00000CA4
	.word	0x00000CBC
	.word	0x00000CA8
	.word	0x00000B78
	.word	0x00000CB4
	.word	0x05000200
	.word	0x00000CAC
.L0801973C:
	ldr	r2, [pc, #0x40]
	add	r2, sp, r2
	str	r1, [r2]
	movs	r0, #1
	ldr	r2, [pc, #0x3c]
	add	r2, sp, r2
	str	r0, [r2]
	ldr	r0, [r7]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	ldr	r1, [r2]
	cmp	r4, r1
	bhs	.L0801975E
	adds	r0, r2, #0
.L0801975E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08019790
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	ldr	r5, [pc, #0x1c]
	add	r5, sp, r5
	str	r4, [r5]
	cmp	r0, #0
	bne	.L08019798
	adds	r0, r4, #0
	bl	func_080D3378
	b	.L08019798
	.word	0x00000CDC
	.word	0x00000C68
	.word	0x00000C64
	.word	0x00000CB8
.L08019790:
	movs	r0, #0
	ldr	r6, [pc, #0x70]
	add	r6, sp, r6
	str	r0, [r6]
.L08019798:
	adds	r5, r0, #0
	ldr	r0, [pc, #0x6c]
	add	r0, sp, r0
	str	r5, [r0]
	ldr	r2, [r7]
	adds	r3, r5, #0
	movs	r1, #0x82
	add	r8, r1
	ldr	r5, [pc, #0x60]
	add	r5, sp, r5
	ldr	r4, [r5]
	adds	r4, #1
	ldr	r5, [pc, #0x5c]
	add	r5, sp, r5
	str	r4, [r5]
	ldr	r6, [pc, #0x5c]
	add	r6, sp, r6
	ldr	r6, [r6]
	cmp	r2, r6
	beq	.L080197DE
.L080197C0:
	cmp	r3, #0
	beq	.L080197D0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080197D0:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [pc, #0x3c]
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r2, r0
	bne	.L080197C0
.L080197DE:
	adds	r5, r3, #0
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L08019820
	cmp	r5, #0
	beq	.L080197FE
	adds	r0, r5, #0
	ldr	r2, [pc, #0x28]
	add	r2, sp, r2
	ldr	r1, [r2]
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080197FE:
	adds	r5, #0x10
	b	.L08019846
	.word	0x0CB80000
	.word	0x0CD80000
	.word	0x0CA40000
	.word	0x0CB40000
	.word	0x0CDC0000
	.word	0x0C680000
	.word	0x0CAC0000
	.byte	0x00
	.byte	0x00
.L08019820:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08019844
.L08019828:
	cmp	r2, #0
	beq	.L0801983C
	adds	r0, r2, #0
	ldr	r4, [pc, #0xd0]
	add	r4, sp, r4
	ldr	r1, [r4]
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0801983C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08019828
.L08019844:
	adds	r5, r2, #0
.L08019846:
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08019856
.L08019850:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08019850
.L08019856:
	cmp	r0, #0
	beq	.L0801985E
	bl	func_080CFAE4
.L0801985E:
	ldr	r6, [pc, #0xa4]
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r1, [pc, #0xa0]
	add	r1, sp, r1
	ldr	r1, [r1]
	adds	r0, r6, r1
	str	r1, [r7]
	str	r5, [r7, #4]
	str	r0, [r7, #0xc]
.L08019872:
	movs	r0, #0
	mov	r3, r8
	strb	r0, [r3]
	mov	r4, sl
	ldrb	r0, [r4, #0xa]
	cmp	r0, #0
	bne	.L0801988C
	ldrb	r0, [r4, #9]
	lsrs	r0, r0, #7
	cmp	r0, #0
	bne	.L0801988C
	movs	r0, #1
	strb	r0, [r4, #0xa]
.L0801988C:
	ldr	r5, [pc, #0x7c]
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r6, [pc, #0x7c]
	add	r6, sp, r6
	str	r5, [r6]
	ldr	r0, [pc, #0x78]
	add	r0, sp, r0
	ldr	r6, [r0]
	cmp	r5, r6
	bhs	.L080198A4
	b	.L08019650
.L080198A4:
	movs	r1, #0xce
	lsls	r1, r1, #1
	add	r1, sb
	ldr	r3, [pc, #0x6c]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldrb	r2, [r3]
	movs	r4, #0xcc
	lsls	r4, r4, #4
	add	r4, sp, r4
	ldr	r4, [r4]
	ldrb	r4, [r4]
	cmp	r2, r4
	bhs	.L080198EA
	movs	r5, #0xff
	lsls	r0, r2, #1
	adds	r0, r0, r2
	lsls	r0, r0, #2
	ldr	r6, [pc, #0x50]
	adds	r0, r0, r6
	adds	r3, r0, r1
	ldr	r1, [pc, #0x50]
	add	r1, sb
.L080198D2:
	ldrb	r4, [r3]
	lsrs	r0, r4, #7
	cmp	r0, #0
	bne	.L080198E0
	adds	r0, r4, #0
	orrs	r0, r5
	strb	r0, [r3]
.L080198E0:
	adds	r3, #0xc
	adds	r2, #1
	ldrb	r0, [r1]
	cmp	r2, r0
	blo	.L080198D2
.L080198EA:
	movs	r3, #0xce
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
	.word	0x00000CB8
	.word	0x00000CD8
	.word	0x00000CB4
	.word	0x00000CA4
	.word	0x00000CA8
	.word	0x00000CBC
	.word	0x00000B81
	.word	0x00000DB1
	.size func_0801805C, .-func_0801805C

@ ------------------------------------------------------------
@ func_08019924  @ ROM 0x019924  (82 bytes, 38 ins)  [Stan: func_08019B90 @ 08019B90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019924
	.type func_08019924, %function
func_08019924:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [r5, #4]
	adds	r1, r0, #0
	adds	r1, #0x90
	ldr	r4, [r1]
	ldr	r2, [pc, #0x44]
	adds	r1, r5, r2
	ldr	r1, [r1]
	ldr	r3, [pc, #0x44]
	adds	r2, r5, r3
	ldrb	r2, [r2]
	movs	r3, #0x1e
	subs	r3, r3, r2
	ldr	r4, [r4, #0x14]
	bl	func_080D30D4
	ldr	r0, [r5, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08019970
	movs	r1, #0x82
	lsls	r1, r1, #5
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r2, [r0]
	lsls	r1, r2, #0xb
	lsrs	r1, r1, #0x1b
	lsls	r2, r2, #5
	lsrs	r2, r2, #0x1a
	adds	r0, r5, #0
	movs	r3, #1
	bl	func_08019ED0
.L08019970:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001048
	.word	0x0000104C
	.size func_08019924, .-func_08019924

@ ------------------------------------------------------------
@ func_08019980  @ ROM 0x019980  (826 bytes, 355 ins)  [Stan: func_08019BEC @ 08019BEC]
@   refs: 0x080E546C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019980
	.type func_08019980, %function
func_08019980:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r7, r0, #0
	mov	r8, r1
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0xc]
	adds	r4, r7, #0
	adds	r4, #8
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r5, r7, r0
	cmp	r4, r5
	beq	.L080199BA
.L080199A4:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L080199B4
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x14]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080199B4:
	adds	r4, #4
	cmp	r4, r5
	bne	.L080199A4
.L080199BA:
	ldr	r0, [pc, #0x1d0]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x1d0]
	adds	r1, r1, r0
	mov	sl, r1
	movs	r5, #0
	adds	r2, r7, #0
	adds	r2, #8
	str	r2, [sp, #0x18]
	movs	r3, #0xcc
	lsls	r3, r3, #1
	adds	r3, r7, r3
	str	r3, [sp, #0x1c]
	ldr	r0, [pc, #0x1bc]
	adds	r0, r0, r7
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [pc, #0x1b8]
	adds	r4, r7, r1
.L080199E0:
	ldr	r1, [r4]
	cmp	r6, r1
	beq	.L080199F6
	cmp	r1, #0
	beq	.L080199F6
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080199F6:
	stm	r4!, {r6}
	adds	r5, #1
	cmp	r5, #6
	blo	.L080199E0
	mov	r2, r8
	ldrh	r0, [r2]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r0, #2
	beq	.L08019A26
	ldr	r2, [r7, #4]
	ldr	r0, [r2]
	cmp	r0, #2
	bne	.L08019A26
	ldr	r3, [pc, #0x188]
	adds	r0, r7, r3
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08019A26
	ldr	r0, [r2, #0x2c]
	movs	r2, #0xb0
	lsls	r2, r2, #8
	bl	func_08008E6C
.L08019A26:
	ldr	r0, [r7, #4]
	ldr	r2, [pc, #0x174]
	adds	r1, r7, r2
	ldr	r2, [r1]
	ldr	r3, [pc, #0x174]
	adds	r1, r7, r3
	ldrb	r3, [r1]
	movs	r1, #0x1e
	subs	r1, r1, r3
	str	r1, [sp]
	mov	r1, r8
	bl	func_080A5114
	ldr	r0, [pc, #0x164]
	adds	r4, r7, r0
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L08019A56
	cmp	r0, #0
	beq	.L08019A56
	movs	r1, #3
	bl	func_0803AA0C
.L08019A56:
	str	r5, [r4]
	mov	r4, sb
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L08019A6C
	cmp	r0, #0
	beq	.L08019A6C
	movs	r1, #3
	bl	func_0803AE3C
.L08019A6C:
	str	r5, [r4]
	ldr	r1, [pc, #0x13c]
	adds	r4, r7, r1
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L08019A84
	cmp	r0, #0
	beq	.L08019A84
	movs	r1, #3
	bl	func_080AAD1C
.L08019A84:
	str	r5, [r4]
	movs	r2, #0
	str	r2, [sp, #0x10]
	mov	r3, sl
	str	r3, [sp, #0x20]
.L08019A8E:
	ldr	r1, [sp, #0x20]
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	str	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L08019B2C
	ldrh	r4, [r1, #2]
	lsls	r4, r4, #0x16
	lsrs	r4, r4, #0x16
	ldr	r0, [r7]
	ldr	r1, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_080D30C8
	cmp	r4, r0
	bne	.L08019B2C
	ldr	r2, [pc, #0xe4]
	adds	r2, r2, r7
	mov	sb, r2
	ldr	r3, [sp, #0x10]
	lsls	r0, r3, #2
	add	sb, r0
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r6, r0, #0
	ldr	r0, [r7]
	ldr	r1, [r0, #0x64]
	adds	r0, r7, #0
	bl	func_080D30C8
	adds	r5, r0, #0
	ldr	r0, [sp, #0x20]
	ldrh	r0, [r0, #8]
	mov	sl, r0
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080A4178
	ldr	r0, [pc, #0xcc]
	str	r0, [r6, #0x24]
	movs	r1, #0x28
	adds	r1, r1, r6
	mov	r8, r1
	ldr	r4, [r5]
	add	r0, sp, #4
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	mov	r2, sl
	bl	func_080D30D0
	ldr	r0, [sp, #4]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	adds	r0, r6, #0
	adds	r0, #0x48
	mov	r2, sp
	ldrb	r2, [r2, #0x14]
	strb	r2, [r0]
	mov	r4, sb
	ldr	r1, [r4]
	cmp	r6, r1
	beq	.L08019B2A
	cmp	r1, #0
	beq	.L08019B2A
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08019B2A:
	str	r6, [r4]
.L08019B2C:
	ldr	r3, [sp, #0x20]
	adds	r3, #0xc
	str	r3, [sp, #0x20]
	ldr	r0, [sp, #0x10]
	adds	r0, #1
	str	r0, [sp, #0x10]
	cmp	r0, #6
	blo	.L08019A8E
	movs	r0, #0xa0
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_0803A8C4
	ldr	r1, [pc, #0x5c]
	adds	r5, r7, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L08019B5E
	cmp	r0, #0
	beq	.L08019B5E
	movs	r1, #3
	bl	func_0803AA0C
.L08019B5E:
	str	r4, [r5]
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08019BE6
	ldr	r0, [r7, #4]
	ldr	r1, [r0]
	ldr	r2, [pc, #0x3c]
	adds	r0, r7, r2
	ldr	r0, [r0]
	adds	r0, #8
	cmp	r1, #0x2e
	beq	.L08019BC0
	cmp	r1, #0x2e
	ble	.L08019BB8
	cmp	r1, #0x2f
	beq	.L08019BC4
	b	.L08019BC8
	.word	0x040C0000
	.word	0x04DC0300
	.word	0x107C0000
	.word	0x10B00000
	.word	0x10500000
	.word	0x10480000
	.word	0x104C0000
	.word	0x10240000
	.word	0x10280000
	.word	0x546C0000
	.word	0x1038080E
	.byte	0x00
	.byte	0x00
.L08019BB8:
	cmp	r1, #0x2c
	blt	.L08019BC8
	movs	r0, #0
	b	.L08019BCA
.L08019BC0:
	movs	r0, #1
	b	.L08019BCA
.L08019BC4:
	movs	r0, #2
	b	.L08019BCA
.L08019BC8:
	ldr	r0, [r0]
.L08019BCA:
	cmp	r0, #1
	beq	.L08019BD4
	cmp	r0, #2
	beq	.L08019BDE
	b	.L08019BE6
.L08019BD4:
	adds	r0, r7, #0
	movs	r1, #1
	bl	func_0801F85C
	b	.L08019BE6
.L08019BDE:
	adds	r0, r7, #0
	movs	r1, #0
	bl	func_0801F85C
.L08019BE6:
	movs	r0, #4
	bl	func_080005D4
	ldr	r1, [r7, #4]
	ldr	r2, [r1, #4]
	adds	r1, r7, #0
	bl	func_080AAA00
	ldr	r3, [pc, #0xc4]
	adds	r5, r7, r3
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L08019C0C
	cmp	r0, #0
	beq	.L08019C0C
	movs	r1, #3
	bl	func_080AAD1C
.L08019C0C:
	str	r4, [r5]
	adds	r0, r7, #0
	bl	func_0801EEE0
	adds	r0, r7, #0
	bl	func_0801F178
	adds	r0, r7, #0
	bl	func_0801F070
	adds	r0, r7, #0
	bl	func_0801F3A8
	adds	r0, r7, #0
	bl	func_0801F510
	adds	r0, r7, #0
	bl	func_0801E410
	ldr	r4, [sp, #0x18]
	ldr	r5, [sp, #0x1c]
	cmp	r4, r5
	beq	.L08019C50
.L08019C3A:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L08019C4A
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x10]
	adds	r0, r2, #0
	bl	func_080D30C8
.L08019C4A:
	adds	r4, #4
	cmp	r4, r5
	bne	.L08019C3A
.L08019C50:
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	beq	.L08019C80
	ldr	r1, [pc, #0x68]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r2, [pc, #0x64]
	adds	r0, r0, r2
	bl	func_0809C02C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08019C7A
	ldr	r3, [pc, #0x5c]
	adds	r0, r7, r3
	ldr	r0, [r0]
	bl	func_08016560
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08019C80
.L08019C7A:
	adds	r0, r7, #0
	bl	func_0801D8EC
.L08019C80:
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08019CAA
	movs	r1, #0x82
	lsls	r1, r1, #5
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r2, [r0]
	lsls	r1, r2, #0xb
	lsrs	r1, r1, #0x1b
	lsls	r2, r2, #5
	lsrs	r2, r2, #0x1a
	adds	r0, r7, #0
	movs	r3, #1
	bl	func_08019ED0
.L08019CAA:
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001028
	.word	0x00001038
	.word	0x0000214C
	.word	0x00001054
	.size func_08019980, .-func_08019980

@ ------------------------------------------------------------
@ func_08019CCC  @ ROM 0x019CCC  (68 bytes, 29 ins)  [Stan: func_08019F38 @ 08019F38]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019CCC
	.type func_08019CCC, %function
func_08019CCC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08019D00
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	cmp	r0, #3
	beq	.L08019D08
	ldr	r0, [r4, #4]
	adds	r1, r5, #0
	bl	func_080A58F0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08019D08
.L08019D00:
	movs	r0, #0
	b	.L08019D0A
	.word	0x00001038
.L08019D08:
	movs	r0, #1
.L08019D0A:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08019CCC, .-func_08019CCC

@ ------------------------------------------------------------
@ func_08019D10  @ ROM 0x019D10  (104 bytes, 46 ins)  [Stan: func_08019F7C @ 08019F7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019D10
	.type func_08019D10, %function
func_08019D10:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r4, r0, #0
	mov	sb, r1
	ldr	r0, [pc, #0x58]
	adds	r4, r4, r0
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BEF4
	adds	r6, r0, #0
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
	str	r0, [sp]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_0803A638
	bl	func_080A40D0
	ldrh	r0, [r0, #0x20]
	lsls	r0, r0, #3
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00001038
	.size func_08019D10, .-func_08019D10

@ ------------------------------------------------------------
@ func_08019D7C  @ ROM 0x019D7C  (104 bytes, 46 ins)  [Stan: func_08019FE8 @ 08019FE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019D7C
	.type func_08019D7C, %function
func_08019D7C:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r4, r0, #0
	mov	sb, r1
	ldr	r0, [pc, #0x58]
	adds	r4, r4, r0
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BEF4
	adds	r6, r0, #0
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
	str	r0, [sp]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_0803A638
	bl	func_080A40D0
	ldrh	r0, [r0, #0x22]
	lsls	r0, r0, #3
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00001038
	.size func_08019D7C, .-func_08019D7C

@ ------------------------------------------------------------
@ func_08019DE8  @ ROM 0x019DE8  (230 bytes, 101 ins)  [Stan: func_0801A054 @ 0801A054]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019DE8
	.type func_08019DE8, %function
func_08019DE8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	mov	sl, r1
	mov	sb, r2
	ldr	r0, [pc, #0x10]
	cmp	sb, r0
	bls	.L08019E10
	movs	r0, #0
	str	r0, [r7]
	str	r0, [r7, #4]
	strh	r0, [r7, #8]
	strh	r0, [r7, #0xa]
	b	.L08019EBC
	.word	0x00000233
.L08019E10:
	mov	r1, sl
	ldr	r0, [r1, #4]
	ldr	r1, [r0]
	str	r1, [sp, #4]
	mov	r1, sb
	cmp	r1, #2
	bne	.L08019E40
	ldr	r1, [sp, #4]
	cmp	r1, #2
	beq	.L08019E40
	ldr	r0, [pc, #0x14]
	add	r0, sl
	ldr	r0, [r0]
	movs	r1, #0x80
	movs	r2, #0x58
	str	r0, [r7]
	movs	r0, #0
	str	r0, [r7, #4]
	strh	r1, [r7, #8]
	strh	r2, [r7, #0xa]
	b	.L08019EBC
	.word	0x10500000
	.byte	0x00
	.byte	0x00
.L08019E40:
	ldr	r1, [sp, #4]
	cmp	r1, sb
	bne	.L08019E4A
	ldr	r0, [r0, #4]
	b	.L08019E8E
.L08019E4A:
	ldr	r4, [pc, #0x60]
	add	r4, sl
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldr	r0, [r4]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BEF4
	adds	r6, r0, #0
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
	str	r0, [sp]
	mov	r0, sb
	mov	r1, r8
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_0803A638
.L08019E8E:
	bl	func_080A40D0
	ldrh	r5, [r0, #0x20]
	ldrh	r6, [r0, #0x22]
	ldr	r1, [sp, #4]
	cmp	r1, sb
	bne	.L08019EB0
	mov	r0, sl
	ldr	r4, [r0, #4]
	ldr	r0, [r4, #4]
	bl	func_080A40D0
	movs	r1, #0
	ldr	r0, [r4, #0x2c]
	b	.L08019EB4
	.word	0x00001038
.L08019EB0:
	ldr	r1, [r0, #0x1c]
	ldr	r0, [r0, #0x18]
.L08019EB4:
	str	r0, [r7]
	str	r1, [r7, #4]
	strh	r5, [r7, #8]
	strh	r6, [r7, #0xa]
.L08019EBC:
	adds	r0, r7, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08019DE8, .-func_08019DE8

@ ------------------------------------------------------------
@ func_08019ED0  @ ROM 0x019ED0  (1882 bytes, 241 ins)  [Stan: func_0801A13C @ 0801A13C]
@   refs: 0x08019FD8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08019ED0
	.type func_08019ED0, %function
func_08019ED0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc4
	str	r0, [sp, #0x90]
	adds	r4, r1, #0
	adds	r7, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r6, r3, #0x18
	bl	func_0801A654
	adds	r1, r0, #0
	ldr	r0, [sp, #0x90]
	ldr	r3, [pc, #0x3c]
	adds	r2, r0, r3
	ldr	r0, [r2]
	cmp	r0, r1
	bne	.L08019F06
	lsls	r0, r4, #0x18
	str	r0, [sp, #0xa8]
	lsls	r3, r7, #0x18
	str	r3, [sp, #0xac]
	cmp	r6, #0
	bne	.L08019F06
	b	.L0801A544
.L08019F06:
	str	r1, [r2]
	ldr	r6, [sp, #0x90]
	ldr	r0, [r6, #4]
	bl	func_080A574C
	ldr	r0, [r6, #4]
	ldr	r1, [r0]
	ldr	r2, [pc, #0x18]
	adds	r0, r6, r2
	ldr	r0, [r0]
	adds	r0, #8
	cmp	r1, #0x2e
	beq	.L08019F3C
	cmp	r1, #0x2e
	ble	.L08019F34
	cmp	r1, #0x2f
	beq	.L08019F40
	b	.L08019F44
	.word	0x10480000
	.word	0x10380000
	.byte	0x00
	.byte	0x00
.L08019F34:
	cmp	r1, #0x2c
	blt	.L08019F44
	movs	r1, #0
	b	.L08019F46
.L08019F3C:
	movs	r1, #1
	b	.L08019F46
.L08019F40:
	movs	r1, #2
	b	.L08019F46
.L08019F44:
	ldr	r1, [r0]
.L08019F46:
	movs	r6, #0xce
	lsls	r6, r6, #1
	ldr	r3, [sp, #0x90]
	adds	r6, r3, r6
	str	r6, [sp, #0x94]
	ldr	r2, [pc, #0x5c]
	adds	r0, r3, r2
	ldr	r0, [r0]
	str	r0, [sp, #0x98]
	str	r1, [sp, #0x9c]
	movs	r3, #0
	mov	r8, r3
	lsls	r4, r4, #0x18
	str	r4, [sp, #0xa8]
	lsls	r4, r7, #0x18
	str	r4, [sp, #0xac]
.L08019F66:
	ldr	r0, [sp, #0x94]
	adds	r0, #0x20
	mov	r6, r8
	lsls	r1, r6, #5
	add	r1, r8
	lsls	r1, r1, #2
	adds	r5, r0, r1
	adds	r0, r5, #0
	adds	r0, #0x83
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08019FB4
	adds	r1, r5, #0
	adds	r1, #0x20
	adds	r0, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r4, r6}
	stm	r1!, {r4, r6}
	adds	r1, r5, #0
	adds	r1, #0x40
	adds	r0, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r4, r6}
	stm	r1!, {r4, r6}
	adds	r1, r5, #0
	adds	r1, #0x82
	movs	r0, #1
	strb	r0, [r1]
	add	r0, r8
	mov	sb, r0
	b	.L0801A538
	.word	0x00001048
.L08019FB4:
	adds	r1, r5, #0
	adds	r1, #0x82
	str	r1, [sp, #0xc0]
	movs	r2, #1
	add	r2, r8
	mov	sb, r2
	ldr	r3, [sp, #0x9c]
	cmp	r3, #4
	bls	.L08019FC8
	b	.L0801A532
.L08019FC8:
	lsls	r0, r3, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08019FD8
	.word	0x08019FEC
	.word	0x0801A250
	.word	0x0801A250
	.word	0x08019FEC
	.word	0x08019FEC
	.word	0x2C019C26
	.word	0xE09FD100
	.word	0xDC072C01
	.word	0xD0632C00
	.word	0x95303582
	.word	0x44462601
	.word	0xE29446B1
	.word	0x28029826
	.word	0xE0C3D100
	.word	0x31821C29
	.word	0x22019130
	.word	0x46914442
	.word	0xD0002803
	.word	0xAA08E287
	.word	0x7811230A
	.word	0x42402020
	.word	0x43184008
	.word	0x23A07010
	.word	0x8811009B
	.word	0x4008481E
	.word	0x80104318
	.word	0x30201C28
	.word	0x93094B1C
	.word	0x1C164669
	.word	0xAC0A1C07
	.word	0xAC0B46A0
	.word	0x1C1446A2
	.word	0xD00445A5
	.word	0x800C1C1C
	.word	0x42B13102
	.word	0x6813D1FB
	.word	0x1C2A4669
	.word	0xF0B94C13
	.word	0x2309F831
	.word	0x7811AA0A
	.word	0x42402020
	.word	0x43184008
	.word	0x23A87010
	.word	0x8811009B
	.word	0x4008480A
	.word	0x80104318
	.word	0x34201C3C
	.word	0x480A4643
	.word	0x4668900B
	.word	0x4595AA08
	.word	0xE1E3D100
	.word	0x68314656
	.word	0x30028001
	.word	0xD1FB4290
	.word	0x0000E1DC
	.word	0xFFFFFC1F
	.word	0x00002529
	.word	0x03000C2C
	.word	0x00001BAA
	.word	0x2309AA0C
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A8
	.word	0x48138811
	.word	0x43184008
	.word	0x1C2E8010
	.word	0x48113620
	.word	0x4669900D
	.word	0x1C37AC08
	.word	0x469C4B0F
	.word	0x33821C2B
	.word	0x23019330
	.word	0x46994443
	.word	0xD00345A5
	.word	0x31028008
	.word	0xD1FB42A1
	.word	0x1C306813
	.word	0x1C2A4669
	.word	0xFFEEF0B8
	.word	0x30201C38
	.word	0x22201C29
	.word	0xF814F0B9
	.word	0x0000E205
	.word	0xFFFFFC1F
	.word	0x00001BAA
	.word	0x03000C2C
	.word	0x34201C2C
	.word	0x1C291C20
	.word	0xF0B92220
	.word	0xAA0EF805
	.word	0x78112303
	.word	0x42402020
	.word	0x43184008
	.word	0x23D87010
	.word	0x8811009B
	.word	0x4008480E
	.word	0x80104318
	.word	0x1C133420
	.word	0x014A2108
	.word	0x43022020
	.word	0x430A0289
	.word	0x4668920F
	.word	0x1C2EA908
	.word	0x96303682
	.word	0x44462601
	.word	0x458D46B1
	.word	0xE171D100
	.word	0x30028002
	.word	0xD1FB4288
	.word	0x0000E16C
	.word	0xFFFFFC1F
	.word	0x2303AA10
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23D8
	.word	0x48258811
	.word	0x43184008
	.word	0x1C2E8010
	.word	0x1C133620
	.word	0x014A2108
	.word	0x43022020
	.word	0x430A0289
	.word	0x466C9211
	.word	0x1C37A808
	.word	0x468AA912
	.word	0x314C4669
	.word	0x1C29912C
	.word	0x91303182
	.word	0x44412101
	.word	0x45854689
	.word	0x1C11D004
	.word	0x34028021
	.word	0xD1FB4284
	.word	0x1C30681B
	.word	0x1C2A4669
	.word	0xF0B84C12
	.word	0x230AFF69
	.word	0x7811AA12
	.word	0x42402020
	.word	0x43184008
	.word	0x23A07010
	.word	0x8811009B
	.word	0x4008480A
	.word	0x80104318
	.word	0x34201C3C
	.word	0x48094653
	.word	0x46689013
	.word	0x4595AA08
	.word	0xE11BD100
	.word	0x68319E2C
	.word	0x30028001
	.word	0xD1FB4290
	.word	0x0000E114
	.word	0xFFFFFC1F
	.word	0x03000C2C
	.word	0x00002529
	.word	0x28019826
	.word	0xE0BBD100
	.word	0xDC072801
	.word	0xD0612800
	.word	0x95303582
	.word	0x44412101
	.word	0xE1624689
	.word	0x2A029A26
	.word	0xE109D100
	.word	0x33821C2B
	.word	0x24019330
	.word	0x46A14444
	.word	0xD0002A03
	.word	0xAA14E155
	.word	0x7811230A
	.word	0x42402020
	.word	0x43184008
	.word	0x23A07010
	.word	0x8811009B
	.word	0x4008481D
	.word	0x80104318
	.word	0x36201C2E
	.word	0x9015481B
	.word	0xAC084669
	.word	0xAB161C37
	.word	0xAB174698
	.word	0x45A5469A
	.word	0x8008D003
	.word	0x42A13102
	.word	0x6813D1FB
	.word	0x46691C30
	.word	0x4C131C2A
	.word	0xFF00F0B8
	.word	0xAA16230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x480A8811
	.word	0x43184008
	.word	0x1C3C8010
	.word	0x46433420
	.word	0x90174809
	.word	0xAA084668
	.word	0xD1004595
	.word	0x4656E0B2
	.word	0x80016831
	.word	0x42903002
	.word	0xE0ABD1FB
	.word	0xFFFFFC1F
	.word	0x00002529
	.word	0x03000C2C
	.word	0x00006A32
	.word	0x230AAA18
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48228811
	.word	0x43184008
	.word	0x20208010
	.word	0x46841940
	.word	0x96194E1F
	.word	0xAC084669
	.word	0xAB1A4667
	.word	0x4668469A
	.word	0x902D306C
	.word	0x33821C2B
	.word	0x20019330
	.word	0x46814440
	.word	0xD00445A5
	.word	0x80081C30
	.word	0x42A13102
	.word	0x6813D1FB
	.word	0x46694660
	.word	0x4C131C2A
	.word	0xFEA8F0B8
	.word	0xAA1A230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x480A8811
	.word	0x43184008
	.word	0x1C3C8010
	.word	0x46533420
	.word	0x901B4807
	.word	0xAA084668
	.word	0xD05B4595
	.word	0x68319E2D
	.word	0x30028001
	.word	0xD1FB4290
	.word	0x0000E054
	.word	0xFFFFFC1F
	.word	0x00006A32
	.word	0x03000C2C
	.word	0x230AAA1C
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48258811
	.word	0x43184008
	.word	0x20208010
	.word	0x46841940
	.word	0x961D4E22
	.word	0xAC084669
	.word	0xAB1E4667
	.word	0x4668469A
	.word	0x902E307C
	.word	0x33821C2B
	.word	0x20019330
	.word	0x46814440
	.word	0xD00445A5
	.word	0x80081C30
	.word	0x42A13102
	.word	0x6813D1FB
	.word	0x46694660
	.word	0x4C161C2A
	.word	0xFE52F0B8
	.word	0xAA1E230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x480D8811
	.word	0x43184008
	.word	0x1C3C8010
	.word	0x46533420
	.word	0x901F480A
	.word	0xAA084668
	.word	0xD0054595
	.word	0x68319E2E
	.word	0x30028001
	.word	0xD1FB4290
	.word	0x1C20681B
	.word	0x1C2A4669
	.word	0xF0B84C03
	.word	0xE05AFE2D
	.word	0xFFFFFC1F
	.word	0x00006A32
	.word	0x03000C2C
	.word	0x230AAA20
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48638811
	.word	0x43184008
	.word	0x1C2E8010
	.word	0x4C613620
	.word	0x6004A821
	.word	0xA9084668
	.word	0xAB221C37
	.word	0x466B469A
	.word	0x932F338C
	.word	0x33821C2B
	.word	0x23019330
	.word	0x46994443
	.word	0xD003458D
	.word	0x30028004
	.word	0xD1FB4288
	.word	0x1C306813
	.word	0x1C2A4669
	.word	0xF0B84C54
	.word	0x230AFDF7
	.word	0x7811AA22
	.word	0x42402020
	.word	0x43184008
	.word	0x23A07010
	.word	0x8811009B
	.word	0x4008484B
	.word	0x80104318
	.word	0x34201C3C
	.word	0x484B4653
	.word	0x60309E2F
	.word	0xAA084668
	.word	0x4595A923
	.word	0x6809D004
	.word	0x30028001
	.word	0xD1FB4290
	.word	0x1C20681B
	.word	0x1C2A4669
	.word	0xF0B84C41
	.byte	0xD1
	.byte	0xFD
.L0801A532:
	movs	r0, #1
	ldr	r1, [sp, #0xc0]
	strb	r0, [r1]
.L0801A538:
	mov	r8, sb
	mov	r2, r8
	cmp	r2, #0x16
	bhs	.L0801A542
	b	.L08019F66
.L0801A542:
	movs	r6, #1
.L0801A544:
	ldr	r3, [sp, #0xa8]
	lsrs	r4, r3, #0x18
	ldr	r0, [sp, #0xac]
	lsrs	r5, r0, #0x18
	ldr	r1, [sp, #0x90]
	ldr	r2, [pc, #0xec]
	adds	r0, r1, r2
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r2, r0, #0
	ldr	r3, [sp, #0x90]
	ldr	r1, [pc, #0xe0]
	adds	r0, r3, r1
	ldr	r3, [r0]
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080A4088
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
	ldr	r2, [sp, #0x90]
	ldr	r3, [pc, #0xd0]
	adds	r5, r2, r3
	ldrb	r0, [r5]
	cmp	r0, r1
	bne	.L0801A580
	cmp	r6, #0
	beq	.L0801A61A
.L0801A580:
	strb	r1, [r5]
	ldr	r4, [sp, #0x90]
	ldr	r0, [r4, #4]
	ldrb	r1, [r5]
	movs	r4, #0x1e
	subs	r2, r4, r1
	bl	func_080A5834
	ldrb	r1, [r5]
	subs	r4, r4, r1
	movs	r6, #0
	mov	sb, r6
	movs	r0, #0x1f
	ands	r1, r0
	str	r1, [sp, #0xa4]
	ldr	r0, [sp, #0x90]
	ldr	r1, [pc, #0xa4]
	adds	r0, r0, r1
	mov	r8, r0
	ldr	r2, [sp, #0x90]
	movs	r3, #0xfe
	lsls	r3, r3, #1
	adds	r7, r2, r3
	movs	r0, #0xee
	lsls	r0, r0, #1
	adds	r6, r2, r0
	subs	r1, #0x22
	adds	r5, r2, r1
	movs	r0, #0x1f
	ands	r4, r0
	lsls	r4, r4, #5
	mov	sl, r4
.L0801A5C0:
	movs	r2, #0x20
	rsbs	r2, r2, #0
	adds	r1, r2, #0
	ldr	r0, [sp, #0xa0]
	ands	r0, r1
	ldr	r3, [sp, #0xa4]
	orrs	r0, r3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x78]
	ldr	r4, [sp, #0xa0]
	ands	r4, r1
	orrs	r4, r0
	str	r4, [sp, #0xa0]
	ldr	r0, [pc, #0x4c]
	adds	r1, r0, #0
	adds	r0, r4, #0
	ands	r0, r1
	mov	r1, sl
	orrs	r0, r1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r1, [pc, #0x60]
	ands	r4, r1
	orrs	r4, r0
	str	r4, [sp, #0xa0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r7, #0
	adds	r3, r4, #0
	ldr	r4, [pc, #0x34]
	bl	func_080D30D4
	movs	r0, #1
	mov	r2, r8
	strb	r0, [r2]
	movs	r3, #0x84
	add	r8, r3
	adds	r7, #0x84
	adds	r6, #0x84
	adds	r5, #0x84
	add	sb, r0
	mov	r4, sb
	cmp	r4, #0x16
	blo	.L0801A5C0
.L0801A61A:
	add	sp, #0xc4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC1F
	.word	0x00006A32
	.word	0x03000C2C
	.word	0x00002529
	.word	0x00001038
	.word	0x00001048
	.word	0x0000104C
	.word	0x0000023E
	.word	0xFFFFFF00
	.word	0xFFFF0000
	.size func_08019ED0, .-func_08019ED0

@ ------------------------------------------------------------
@ func_0801A654  @ ROM 0x01A654  (32 bytes, 16 ins)  [Stan: func_0801A8C0 @ 0801A8C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801A654
	.type func_0801A654, %function
func_0801A654:
	push	{lr}
	cmp	r1, #5
	bhi	.L0801A65E
	movs	r0, #3
	b	.L0801A670
.L0801A65E:
	cmp	r1, #0xb
	bhi	.L0801A666
	movs	r0, #0
	b	.L0801A670
.L0801A666:
	cmp	r1, #0x11
	bhi	.L0801A66E
	movs	r0, #1
	b	.L0801A670
.L0801A66E:
	movs	r0, #2
.L0801A670:
	pop	{r1}
	bx	r1
	.size func_0801A654, .-func_0801A654

@ ------------------------------------------------------------
@ func_0801A674  @ ROM 0x01A674  (64 bytes, 30 ins)  [Stan: func_0801A8E0 @ 0801A8E0]
@   refs: 0x0801A6B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801A674
	.type func_0801A674, %function
func_0801A674:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	sl, r1
	adds	r0, #8
	lsls	r7, r1, #2
	adds	r4, r0, r7
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L0801A6A0
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #0
	str	r0, [r4]
.L0801A6A0:
	movs	r5, #0
	mov	r0, sl
	cmp	r0, #0x5d
	bls	.L0801A6AC
	bl	func_0801B1F8
.L0801A6AC:
	ldr	r0, [pc, #4]
	adds	r0, r7, r0
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0801A6B8
	.word	0x0801A830
	.word	0x0801AC78
	.word	0x0801AC98
	.word	0x0801ACB8
	.word	0x0801ACD8
	.word	0x0801ACF8
	.word	0x0801AD18
	.word	0x0801AD38
	.word	0x0801AD58
	.word	0x0801AD78
	.word	0x0801AD98
	.word	0x0801ADB8
	.word	0x0801ADD8
	.word	0x0801ADF8
	.word	0x0801AE18
	.word	0x0801AE38
	.word	0x0801AE58
	.word	0x0801AE78
	.word	0x0801AE98
	.word	0x0801AEB8
	.word	0x0801AED8
	.word	0x0801AEF8
	.word	0x0801AF18
	.word	0x0801AF38
	.word	0x0801AF58
	.word	0x0801AF78
	.word	0x0801AF98
	.word	0x0801AFB8
	.word	0x0801AFD8
	.word	0x0801AFF8
	.word	0x0801B018
	.word	0x0801B038
	.word	0x0801B058
	.word	0x0801B078
	.word	0x0801B098
	.word	0x0801B0B8
	.word	0x0801AB60
	.word	0x0801AB88
	.word	0x0801ABB0
	.word	0x0801ABD8
	.word	0x0801AC00
	.word	0x0801AC28
	.word	0x0801AC50
	.word	0x0801A844
	.word	0x0801A8A4
	.word	0x0801B104
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A900
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801A990
	.word	0x0801B124
	.word	0x0801B124
	.word	0x0801B124
	.word	0x0801B124
	.word	0x0801AB08
	.word	0x0801AA5C
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801AA12
	.word	0x0801B0E8
	.word	0x0801B150
	.word	0x0801B150
	.word	0x0801B150
	.word	0x0801B178
	.word	0x0801B178
	.word	0x0801B178
	.word	0x0801B1A0
	.word	0x0801B1C0
	.word	0x0801B1E0
	.word	0x18704903
	.word	0x1C306801
	.word	0xFF22F010
	.word	0xFCDBF000
	.word	0x00001038
	.word	0x18B74A13
	.word	0x4913683A
	.word	0x78011850
	.word	0x40082010
	.word	0xD0012800
	.word	0xFCCEF000
	.word	0x1814480F
	.word	0xF7F41C20
	.word	0x0600FC85
	.word	0xD1062800
	.word	0xF7F41C20
	.word	0x2802FCB9
	.word	0xF000D101
	.word	0x2044FCBF
	.word	0xFEAAF7E5
	.word	0x4907683B
	.word	0x315C185A
	.word	0x1C31185B
	.word	0xFC0AF005
	.word	0xFCB1F000
	.word	0x00001038
	.word	0x0000219C
	.word	0x00001C2C
	.word	0x00001C70
	.word	0x18B04A13
	.word	0x49136802
	.word	0x78011850
	.word	0x40082002
	.word	0xD0012800
	.word	0xFC9EF000
	.word	0x1850490F
	.word	0x20047801
	.word	0x28004008
	.word	0xF000D001
	.word	0x1C10FC95
	.word	0xF7EF3014
	.word	0x1C04F9B7
	.word	0xD1012C00
	.word	0xFC8CF000
	.word	0xF7E52040
	.word	0x1C31FE77
	.word	0xF0061C22
	.word	0xF000FDB1
	.word	0x0000FC82
	.word	0x00001038
	.word	0x0000219A
	.word	0x000021A1
	.word	0x3F2E4657
	.word	0x18B04A20
	.word	0x49206800
	.word	0x1C201844
	.word	0xFC2EF7F4
	.word	0x28000600
	.word	0x1C20D10B
	.word	0xFC62F7F4
	.word	0xD1062803
	.word	0xF7F41C20
	.word	0x42B8FCFD
	.word	0xF000D101
	.word	0x4A15FC63
	.word	0x682018B4
	.word	0x00C92182
	.word	0x44404688
	.word	0xFEBAF7F1
	.word	0xD1014287
	.word	0xFC56F000
	.word	0x22826820
	.word	0x188000D2
	.word	0xFDFCF7F1
	.word	0xD3014287
	.word	0xFC4CF000
	.word	0x44406820
	.word	0xF7F11C39
	.word	0x1C04FF85
	.word	0xD1012C00
	.word	0xFC42F000
	.word	0xF7E5203C
	.word	0x1C31FE2D
	.word	0xF0071C22
	.word	0xF000FBDD
	.word	0x0000FC38
	.word	0x00001038
	.word	0x00001C2C
	.word	0x3C364654
	.word	0x481446A1
	.word	0x68381837
	.word	0x00C921BE
	.word	0x44404688
	.word	0xFB48F7F2
	.word	0xD1014284
	.word	0xFC24F000
	.word	0x22BE6838
	.word	0x188000D2
	.word	0xFA4CF7F2
	.word	0xD3014284
	.word	0xFC1AF000
	.word	0x44406838
	.word	0xF7F21C21
	.word	0x1C04FCF1
	.word	0xD00B2C00
	.word	0xF7E5203C
	.word	0x1C31FDFD
	.word	0xF0071C22
	.word	0xF000FFE5
	.word	0x0000FC08
	.word	0x00001038
	.word	0x44406838
	.word	0xF7F24649
	.word	0x1C04FCF1
	.word	0xD1012C00
	.word	0xFBFCF000
	.word	0xF7E5203C
	.word	0x1C31FDE7
	.word	0xF0081C22
	.word	0xF000FE17
	.word	0x4657FBF2
	.word	0x48103F4C
	.word	0x68201834
	.word	0x00C92182
	.word	0xF7F11840
	.word	0x4287FD95
	.word	0xF000D301
	.word	0x6820FBE5
	.word	0x00D22282
	.word	0x1C391880
	.word	0xFE22F7F1
	.word	0x2C001C04
	.word	0xF000D101
	.word	0x2018FBD9
	.word	0xFDC4F7E5
	.word	0x1C221C31
	.word	0xF802F01D
	.word	0xFBCFF000
	.word	0x00001038
	.word	0x18344825
	.word	0x49256820
	.word	0xF7F31840
	.word	0x0600FF5B
	.word	0xD1012800
	.word	0xFBC2F000
	.word	0x4A216820
	.word	0x1C201884
	.word	0xFB78F7F4
	.word	0x28000600
	.word	0x1C20D110
	.word	0xFBACF7F4
	.word	0xD10B2801
	.word	0xF7F41C20
	.word	0xA901FBD1
	.word	0x1C087008
	.word	0xFA4AF7F3
	.word	0xD1012835
	.word	0xFBA8F000
	.word	0x18344812
	.word	0x49146820
	.word	0x21351840
	.word	0xFE1EF7F4
	.word	0x20011C07
	.word	0x42874240
	.word	0xE399D000
	.word	0x22FA6820
	.word	0x18800052
	.word	0xFAB8F7F1
	.word	0xD0052800
	.word	0xF7F02135
	.word	0x42B8FFA5
	.word	0xE38BD000
	.word	0xF7E5202C
	.word	0x6822FD77
	.word	0x18524906
	.word	0xF01D1C31
	.word	0xE380F965
	.word	0x00001038
	.word	0x00001BD8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x00001CCC
	.word	0x18B74A12
	.word	0x49126838
	.word	0xF7F31840
	.word	0x0600FEFF
	.word	0xD1002800
	.word	0x6838E36C
	.word	0x18844A0E
	.word	0xF7F41C20
	.word	0x0600FB23
	.word	0xD1052800
	.word	0xF7F41C20
	.word	0x2804FB57
	.word	0xE35DD100
	.word	0xF7E5201C
	.word	0x683AFD49
	.word	0x014921E5
	.word	0x1C311852
	.word	0xF82EF01D
	.word	0x0000E351
	.word	0x00001038
	.word	0x00001BD8
	.word	0x00001C2C
	.word	0xF7E52044
	.word	0x4A06FD37
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22001C31
	.word	0xFDA0F018
	.word	0x0000E33B
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52044
	.word	0x4A06FD23
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22011C31
	.word	0xFD8CF018
	.word	0x0000E327
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52044
	.word	0x4A06FD0F
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22021C31
	.word	0xFD78F018
	.word	0x0000E313
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52044
	.word	0x4A06FCFB
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22031C31
	.word	0xFD64F018
	.word	0x0000E2FF
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52044
	.word	0x4A06FCE7
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22041C31
	.word	0xFD50F018
	.word	0x0000E2EB
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52044
	.word	0x4A06FCD3
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22051C31
	.word	0xFD3CF018
	.word	0x0000E2D7
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52044
	.word	0x4A06FCBF
	.word	0x680918B1
	.word	0x188B4A05
	.word	0x91003114
	.word	0x22061C31
	.word	0xFD28F018
	.word	0x0000E2C3
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E52048
	.word	0x4A04FCAB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE2B2FE01
	.word	0x00001038
	.word	0x00001D44
	.word	0xF7E52048
	.word	0x4A04FC9B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE2A2FE25
	.word	0x00001038
	.word	0x00001D58
	.word	0xF7E52048
	.word	0x4A04FC8B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE292FE47
	.word	0x00001038
	.word	0x00001D6C
	.word	0xF7E52048
	.word	0x4A04FC7B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE282FED5
	.word	0x00001038
	.word	0x00001D84
	.word	0xF7E52048
	.word	0x4A04FC6B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE272FEFB
	.word	0x00001038
	.word	0x00001D98
	.word	0xF7E52048
	.word	0x4A04FC5B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE262FF1F
	.word	0x00001038
	.word	0x00001DAC
	.word	0xF7E52048
	.word	0x4A04FC4B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE252FF43
	.word	0x00001038
	.word	0x00001DC4
	.word	0xF7E52048
	.word	0x4A04FC3B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE242FF69
	.word	0x00001038
	.word	0x00001DD8
	.word	0xF7E52048
	.word	0x4A04FC2B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE232FF8B
	.word	0x00001038
	.word	0x00001DEC
	.word	0xF7E52048
	.word	0x4A05FC1B
	.word	0x680B18B1
	.word	0x014921F0
	.word	0x1C31185A
	.word	0xFFACF01A
	.word	0x0000E221
	.word	0x00001038
	.word	0xF7E52048
	.word	0x4A04FC0B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE212FFD3
	.word	0x00001038
	.word	0x00001E14
	.word	0xF7E52048
	.word	0x4A04FBFB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01A1C31
	.word	0xE202FFF7
	.word	0x00001038
	.word	0x00001E28
	.word	0xF7E52048
	.word	0x4A05FBEB
	.word	0x680B18B1
	.word	0x014921F2
	.word	0x1C31185A
	.word	0xF884F01B
	.word	0x0000E1F1
	.word	0x00001038
	.word	0xF7E52048
	.word	0x4A04FBDB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE1E2F8A9
	.word	0x00001038
	.word	0x00001E54
	.word	0xF7E52048
	.word	0x4A04FBCB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE1D2F8CF
	.word	0x00001038
	.word	0x00001E68
	.word	0xF7E52048
	.word	0x4A04FBBB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE1C2F8F3
	.word	0x00001038
	.word	0x00001E7C
	.word	0xF7E52048
	.word	0x4A04FBAB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE1B2F917
	.word	0x00001038
	.word	0x00001E90
	.word	0xF7E52048
	.word	0x4A04FB9B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE1A2F93B
	.word	0x00001038
	.word	0x00001EA4
	.word	0xF7E52048
	.word	0x4A04FB8B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE192F95F
	.word	0x00001038
	.word	0x00001EB8
	.word	0xF7E52048
	.word	0x4A04FB7B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE182F9EB
	.word	0x00001038
	.word	0x00001ED0
	.word	0xF7E52048
	.word	0x4A04FB6B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE172FA0B
	.word	0x00001038
	.word	0x00001EE4
	.word	0xF7E52048
	.word	0x4A04FB5B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE162FA99
	.word	0x00001038
	.word	0x00001EFC
	.word	0xF7E52048
	.word	0x4A04FB4B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE152FABB
	.word	0x00001038
	.word	0x00001F10
	.word	0xF7E52048
	.word	0x4A04FB3B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE142FB0F
	.word	0x00001038
	.word	0x00001F24
	.word	0xF7E52048
	.word	0x4A04FB2B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE132FB65
	.word	0x00001038
	.word	0x00001F38
	.word	0xF7E52048
	.word	0x4A04FB1B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE122FBFB
	.word	0x00001038
	.word	0x00001F50
	.word	0xF7E52048
	.word	0x4A04FB0B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE112FC1F
	.word	0x00001038
	.word	0x00001F64
	.word	0xF7E52048
	.word	0x4A04FAFB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE102FC79
	.word	0x00001038
	.word	0x00001F7C
	.word	0xF7E52048
	.word	0x4A04FAEB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE0F2FCE7
	.word	0x00001038
	.word	0x00001F90
	.word	0xF7E52048
	.word	0x4A04FADB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE0E2FD09
	.word	0x00001038
	.word	0x00001FA4
	.word	0xF7E52048
	.word	0x4A04FACB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE0D2FD29
	.word	0x00001038
	.word	0x00001FB8
	.word	0xF7E52048
	.word	0x4A04FABB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE0C2FD47
	.word	0x00001038
	.word	0x00001FD0
	.word	0xF7E52048
	.word	0x4A04FAAB
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE0B2FD65
	.word	0x00001038
	.word	0x00001FE4
	.word	0xF7E52048
	.word	0x4A04FA9B
	.word	0x680B18B1
	.word	0x185A4903
	.word	0xF01B1C31
	.word	0xE0A2FAA3
	.word	0x00001038
	.word	0x00001FFC
	.word	0x18B74A09
	.word	0x49096838
	.word	0xF0851840
	.word	0x1C04F9BB
	.word	0xD1002C00
	.word	0x204CE094
	.word	0xFA80F7E5
	.word	0x1C31683B
	.word	0xF01B1C22
	.word	0xE08AFD71
	.word	0x00001038
	.word	0x00001CD4
	.word	0x18B04A04
	.word	0x48046801
	.word	0x1C301809
	.word	0xFA1AF01F
	.word	0x0000E07D
	.word	0x00001038
	.word	0x00003494
	.word	0xF7E52054
	.word	0x4A04FA65
	.word	0x680A18B1
	.word	0x18524903
	.word	0xF01E1C31
	.word	0xE06CFA8F
	.word	0x00001038
	.word	0x000034DC
	.word	0x3D464655
	.word	0x68044807
	.word	0x18A44A07
	.word	0xF7E52034
	.word	0x0069FA4F
	.word	0x00891949
	.word	0x1C311864
	.word	0xF0171C22
	.word	0xE056FAC1
	.word	0x0300040C
	.word	0x00000524
	.word	0x3C554654
	.word	0x18704906
	.word	0x4A066800
	.word	0x1C211880
	.word	0xF9D6F085
	.word	0x1C301C01
	.word	0xF01C1C22
	.word	0xE042FB41
	.word	0x00001038
	.word	0x00001CD4
	.word	0x3C584654
	.word	0x18704906
	.word	0x4A066800
	.word	0x1C211880
	.word	0xF9D0F085
	.word	0x1C301C01
	.word	0xF01C1C22
	.word	0xE02EFB67
	.word	0x00001038
	.word	0x00001CD4
	.word	0x18704905
	.word	0x4A056800
	.word	0xF0851880
	.word	0x1C01F9CD
	.word	0xF01C1C30
	.word	0xE01EFB93
	.word	0x00001038
	.word	0x00001CD4
	.word	0x18704905
	.word	0x4A056800
	.word	0xF0851880
	.word	0x1C01F9BF
	.word	0xF01C1C30
	.word	0xE00EFB9F
	.word	0x00001038
	.word	0x00001CD4
	.word	0xF7E5201C
	.word	0x4A0FF9F7
	.word	0x680A18B1
	.word	0x1852490E
	.word	0xF01D1C31
	.word	0x1C05F96F
	.size func_0801A674, .-func_0801A674

@ ------------------------------------------------------------
@ func_0801B1F8  @ ROM 0x01B1F8  (42 bytes, 20 ins)  [Stan: sub_0801B464 @ 0801B464]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801B1F8
	.type func_0801B1F8, %function
func_0801B1F8:
	cmp	r5, #0
	beq	.L0801B212
	adds	r0, r6, #0
	adds	r0, #8
	mov	r2, sl
	lsls	r1, r2, #2
	adds	r0, r0, r1
	str	r5, [r0]
	ldr	r0, [r5, #0x14]
	ldr	r1, [r0, #0x10]
	adds	r0, r5, #0
	bl	func_080D30C8
.L0801B212:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x0000214C
	.size func_0801B1F8, .-func_0801B1F8

@ ------------------------------------------------------------
@ func_0801B22C  @ ROM 0x01B22C  (292 bytes, 145 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801B22C
	.type func_0801B22C, %function
func_0801B22C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r1, #0
	mov	sb, r2
	movs	r1, #0x64
	str	r1, [sp, #8]
	movs	r2, #1
	str	r2, [sp, #0xc]
	adds	r3, r0, #0
	adds	r3, #8
	str	r3, [sp, #0x10]
	mov	r8, sp
	adds	r0, #0xc
	mov	sl, r0
.L0801B250:
	mov	r4, sl
	ldr	r5, [r4]
	cmp	r5, #0
	beq	.L0801B330
	ldrh	r0, [r7]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r1, [r5, #4]
	cmp	r0, r1
	bne	.L0801B330
	ldr	r1, [r5, #0x14]
	mov	r0, sp
	ldr	r2, [r1, #0xc]
	adds	r1, r5, #0
	bl	func_080D30CC
	mov	r3, sb
	movs	r4, #0
	ldrsh	r2, [r3, r4]
	mov	r1, r8
	movs	r3, #4
	ldrsh	r0, [r1, r3]
	subs	r2, r2, r0
	movs	r4, #0
	ldrsh	r0, [r1, r4]
	mov	r3, sb
	movs	r4, #4
	ldrsh	r1, [r3, r4]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	mov	r3, r8
	movs	r4, #6
	ldrsh	r1, [r3, r4]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	mov	r3, sb
	movs	r4, #6
	ldrsh	r1, [r3, r4]
	subs	r0, r0, r1
	ands	r2, r0
	cmp	r2, #0
	bge	.L0801B330
	ldr	r0, [sp, #8]
	cmp	r0, #0x64
	beq	.L0801B32C
	lsls	r0, r0, #2
	ldr	r1, [sp, #0x10]
	adds	r0, r1, r0
	ldr	r4, [r0]
	movs	r3, #0xa
	ldrsh	r2, [r4, r3]
	ldrb	r1, [r7, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r7, #2]
	ldr	r3, [pc, #0x88]
	mov	ip, r3
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r6, r0, #0x10
	subs	r3, r2, r6
	cmp	r3, #0
	bge	.L0801B2DA
	rsbs	r3, r3, #0
.L0801B2DA:
	movs	r0, #0xe
	ldrsh	r2, [r4, r0]
	ldrb	r1, [r7, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r7, #4]
	mov	r4, ip
	ands	r0, r4
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r4, r0, #0x10
	subs	r1, r2, r4
	cmp	r1, #0
	bge	.L0801B2F8
	rsbs	r1, r1, #0
.L0801B2F8:
	adds	r0, r3, #0
	muls	r0, r3, r0
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r2, r0, r1
	movs	r3, #0xa
	ldrsh	r0, [r5, r3]
	subs	r3, r0, r6
	cmp	r3, #0
	bge	.L0801B310
	rsbs	r3, r3, #0
.L0801B310:
	movs	r1, #0xe
	ldrsh	r0, [r5, r1]
	subs	r1, r0, r4
	cmp	r1, #0
	bge	.L0801B31C
	rsbs	r1, r1, #0
.L0801B31C:
	adds	r0, r3, #0
	muls	r0, r3, r0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r0, r0, r1
	cmp	r2, r0
	blt	.L0801B330
.L0801B32C:
	ldr	r4, [sp, #0xc]
	str	r4, [sp, #8]
.L0801B330:
	movs	r0, #4
	add	sl, r0
	ldr	r1, [sp, #0xc]
	adds	r1, #1
	str	r1, [sp, #0xc]
	cmp	r1, #0x63
	bls	.L0801B250
	ldr	r0, [sp, #8]
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.size func_0801B22C, .-func_0801B22C

@ ------------------------------------------------------------
@ func_0801B354  @ ROM 0x01B354  (184 bytes, 23 ins)
@   refs: 0x0801B36C, 0x0801B410
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801B354
	.type func_0801B354, %function
func_0801B354:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0x1a
	bhi	.L0801B3F0
	lsls	r0, r4, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0801B36C
	.word	0x0801B3D8
	.word	0x0801B3DC
	.word	0x0801B3DC
	.word	0x0801B3E0
	.word	0x0801B3DC
	.word	0x0801B3E0
	.word	0x0801B3EC
	.word	0x0801B3EC
	.word	0x0801B3EC
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3E4
	.word	0x0801B3E8
	.word	0x0801B3E8
	.word	0x0801B3E8
	.word	0x0801B3E8
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3F0
	.word	0x0801B3EC
	.word	0xE1CC2000
	.word	0xE1CA2001
	.word	0xE1C82002
	.word	0xE1C62003
	.word	0xE1C42004
	.word	0xE1C22005
.L0801B3F0:
	movs	r5, #6
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080D30C8
	cmp	r0, #0x2f
	bls	.L0801B402
	b	func_0801B750
.L0801B402:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0801B410
	.word	0x0801B6E4
	.word	0x0801B750
	.word	0x0801B4D0
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B740
	.word	0x0801B64A
	.word	0x0801B660
	.word	0x0801B630
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B690
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B5CC
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B534
	.word	0x0801B63E
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B6EA
	.word	0x0801B568
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x0801B750
	.word	0x38091C20
	.word	0xD82B2810
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0801B4E8
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B5C4
	.word	0x0801B52C
	.word	0x0801B530
	.word	0x0801B530
	.word	0x0801B530
	.word	0x0801B530
	.word	0x0801B530
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B67E
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B628
	.word	0x0801B738
	.word	0xE122200B
	.word	0xE10D250C
	.word	0x38131C20
	.word	0xD9002806
	.word	0x0080E0FE
	.word	0x18404901
	.word	0x46876800
	.word	0x0801B54C
	.word	0x0801B65C
	.word	0x0801B67E
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B67E
	.word	0x38091C20
	.word	0xD82B2810
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.size func_0801B354, .-func_0801B354

@ ------------------------------------------------------------
@ func_0801B57C  @ ROM 0x01B57C  (4 bytes, 2 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801B57C
	.type func_0801B57C, %function
func_0801B57C:
	push	{r7, lr}
	lsrs	r1, r0, #0x20
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B5C4
	.word	0x0801B5C8
	.word	0x0801B5C8
	.word	0x0801B5C8
	.word	0x0801B5C8
	.word	0x0801B5C8
	.word	0x0801B5C8
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B67E
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B628
	.word	0x0801B738
	.word	0xE0D6200A
	.word	0xE0C1250B
	.word	0x38091C20
	.word	0xD82B2810
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.size func_0801B57C, .-func_0801B57C

@ ------------------------------------------------------------
@ func_0801B5E0  @ ROM 0x01B5E0  (4 bytes, 2 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801B5E0
	.type func_0801B5E0, %function
func_0801B5E0:
	push	{r2, r5, r6, r7, lr}
	lsrs	r1, r0, #0x20
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B62C
	.word	0x0801B62C
	.word	0x0801B62C
	.word	0x0801B62C
	.word	0x0801B62C
	.word	0x0801B62C
	.word	0x0801B62C
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B67E
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B628
	.word	0x0801B738
	.word	0xE0A42009
	.word	0xE08F250A
	.word	0xDB2B2C09
	.word	0xDD112C0B
	.word	0xD0202C0D
	.word	0x2C0BE026
	.word	0xE084DD00
	.word	0xDA092C09
	.word	0x2C0CE081
	.word	0x2C0CD017
	.word	0x2C1FDD02
	.word	0xE071D070
	.word	0xDB6F2C09
	.word	0xE08A2006
	.word	0xD0FB2C1D
	.word	0x49072507
	.word	0x68001870
	.word	0x18404906
	.word	0x06C07800
	.word	0x28010F80
	.word	0x2C1CD16A
	.word	0x2007D106
	.word	0x0000E079
	.word	0x00001038
	.word	0x0000218E
	.word	0xE05F2508
	.word	0x18704909
	.word	0x49096800
	.word	0x49091840
	.word	0xFD16F080
	.word	0x28000600
	.word	0x1C20D054
	.word	0x28063813
	.word	0x0080D846
	.word	0x18404904
	.word	0x46876800
	.word	0x00001038
	.word	0x0000214C
	.word	0x00000173
	.word	0x0801B6C8
	.word	0x0801B65C
	.word	0x0801B67E
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B67E
	.word	0xD0B92C1E
	.word	0x4909E031
	.word	0x68001870
	.word	0x18404908
	.word	0x05C08EC0
	.word	0x28010F80
	.word	0x1C20D128
	.word	0x28063813
	.word	0x0080D81A
	.word	0x18404903
	.word	0x46876800
	.word	0x00001038
	.word	0x0000214C
	.word	0x0801B71C
	.word	0x0801B65C
	.word	0x0801B67E
	.word	0x0801B65C
	.word	0x0801B65C
	.word	0x0801B67E
	.word	0x0801B738
	.word	0x0801B67E
	.word	0xE01C2008
	.word	0xE0072509
	.word	0xD1042C20
	.word	0x2001E78A
	.word	0x1C107008
	.word	0x2507E013
	.word	0x004020CE
	.word	0x1C2A1831
	.word	0xD20B2A16
	.word	0x18800150
	.word	0x30A10080
	.word	0x78081841
	.word	0xD0EC2800
	.word	0x32013184
	.word	0xD3F82A16
	.word	0xBC702015
	.word	0x4708BC02
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB0B0B4E0
	.word	0x46881C07
	.word	0x061B9224
	.word	0x469A0E1B
	.word	0x68406878
	.word	0xFC9AF088
	.word	0x78003024
	.word	0xD0142800
	.word	0x004020DE
	.word	0x9924183C
	.word	0x18400148
	.word	0x18240080
	.word	0x46411C20
	.word	0xF0B72220
	.word	0x1C21FCC7
	.word	0x20013182
	.word	0x34837008
	.word	0x70224652
	.word	0x6878E33D
	.word	0x4B056801
	.word	0x680018F8
	.word	0x292E3008
	.word	0x292ED00A
	.word	0x292FDD04
	.word	0xE009D008
	.word	0x00001038
	.word	0xDB05292C
	.word	0xE0042300
	.word	0xE0022301
	.word	0xE0002302
	.word	0x4C226803
	.word	0x78011938
	.word	0x25CE221E
	.word	0x19ED006D
	.word	0x4E1F46A9
	.word	0x680619B8
	.word	0x1A529125
	.word	0x20DE9226
	.word	0x183C0040
	.word	0x014D9924
	.word	0x00801868
	.word	0x1C201824
	.word	0x22204641
	.word	0xF0B7932F
	.word	0x1C22FC8B
	.word	0x20013282
	.word	0x46614684
	.word	0x1C207011
	.word	0x46513083
	.word	0x46A07001
	.word	0x9B2F9528
	.word	0x2C004654
	.word	0x4641D11C
	.word	0x46403120
	.word	0xC168C868
	.word	0xC170C870
	.word	0xC118C818
	.word	0x31404641
	.word	0xC8684640
	.word	0xC870C168
	.word	0xC818C170
	.word	0x4665C118
	.word	0x26DE7015
	.word	0x19F60076
	.word	0xE2B246B2
	.word	0x0000104C
	.word	0x00001048
	.word	0x20DE922E
	.word	0x19C00040
	.word	0x2B044682
	.word	0xE2A3D900
	.word	0x49020098
	.word	0x68001840
	.word	0x00004687
	.word	0x0801B8B0
	.word	0x0801B8C4
	.word	0x0801BB1C
	.word	0x0801BB1C
	.word	0x0801B8C4
	.word	0x0801B8C4
	.word	0xD1002E01
	.word	0x2E01E09C
	.word	0x2E00DC08
	.word	0x4641D062
	.word	0x912E3182
	.word	0x444A2220
	.word	0xE2834692
	.word	0xD1002E02
	.word	0x4643E0BE
	.word	0x932E3382
	.word	0x444C2420
	.word	0x2E0346A2
	.word	0xE277D000
	.word	0x230AAA08
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x481E8811
	.word	0x43184008
	.word	0x46408010
	.word	0x4B1C3020
	.word	0x46699309
	.word	0x1C051C16
	.word	0xAC0BAF0A
	.word	0x1C1446A1
	.word	0xD00445A5
	.word	0x800C1C1C
	.word	0x42B13102
	.word	0x6813D1FB
	.word	0x46424669
	.word	0xF0B74C13
	.word	0x2309FBC7
	.word	0x7811AA0A
	.word	0x42402020
	.word	0x43184008
	.word	0x23A87010
	.word	0x8811009B
	.word	0x4008480A
	.word	0x80104318
	.word	0x34201C2C
	.word	0x480A1C3B
	.word	0x4668900B
	.word	0x458DA908
	.word	0xE1D5D100
	.word	0x682A464D
	.word	0x30028002
	.word	0xD1FB4288
	.word	0x0000E1CE
	.word	0xFFFFFC1F
	.word	0x00002529
	.word	0x03000C2C
	.word	0x00001BAA
	.word	0x2309AA0C
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A8
	.word	0x48128811
	.word	0x43184008
	.word	0x46408010
	.word	0x4E103020
	.word	0x4669960D
	.word	0x1C05AC08
	.word	0x33824643
	.word	0x2320932E
	.word	0x469A444B
	.word	0xD00345A5
	.word	0x3102800E
	.word	0xD1FB42A1
	.word	0x46696813
	.word	0x4C074642
	.word	0xFB76F0B7
	.word	0x30201C28
	.word	0x22204641
	.word	0xFBACF0B7
	.word	0x0000E1F8
	.word	0xFFFFFC1F
	.word	0x00001BAA
	.word	0x03000C2C
	.word	0x34204644
	.word	0x46411C20
	.word	0xF0B72220
	.word	0xAA0EFB9D
	.word	0x78112303
	.word	0x42402020
	.word	0x43184008
	.word	0x23D87010
	.word	0x8811009B
	.word	0x4008480D
	.word	0x80104318
	.word	0x20083420
	.word	0x21200146
	.word	0x0280430E
	.word	0x960F4306
	.word	0xA9084668
	.word	0x35824645
	.word	0x2320952E
	.word	0x469A444B
	.word	0xD003458D
	.word	0x30028006
	.word	0xD1FB4288
	.word	0xE1626813
	.word	0xFFFFFC1F
	.word	0x2303AA10
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23D8
	.word	0x48258811
	.word	0x43184008
	.word	0x46478010
	.word	0x1C133720
	.word	0x01422008
	.word	0x430A2120
	.word	0x43020280
	.word	0x466C9211
	.word	0x1C3DAE08
	.word	0x30484668
	.word	0x46699029
	.word	0x912A314C
	.word	0x30824640
	.word	0x2120902E
	.word	0x468A4449
	.word	0xD00445B5
	.word	0x80201C10
	.word	0x42B43402
	.word	0x681BD1FB
	.word	0x46691C38
	.word	0x4C124642
	.word	0xFB02F0B7
	.word	0xAA12230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x480A8811
	.word	0x43184008
	.word	0x1C2C8010
	.word	0x9B293420
	.word	0x90134808
	.word	0xA9084668
	.word	0xD100458D
	.word	0x9D2AE110
	.word	0x8002682A
	.word	0x42883002
	.word	0xE109D1FB
	.word	0xFFFFFC1F
	.word	0x03000C2C
	.word	0x00002529
	.word	0xD1002E01
	.word	0x2E01E0B6
	.word	0x2E00DC08
	.word	0x4646D060
	.word	0x962E3682
	.word	0x44482020
	.word	0xE1574682
	.word	0xD1002E02
	.word	0x4641E100
	.word	0x912E3182
	.word	0x444A2220
	.word	0x2E034692
	.word	0xE14BD000
	.word	0x230AAA14
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x481D8811
	.word	0x43184008
	.word	0x46408010
	.word	0x4E1B3020
	.word	0x46699615
	.word	0x1C05AC08
	.word	0xAB17AF16
	.word	0x45A54699
	.word	0x800ED003
	.word	0x42A13102
	.word	0x6813D1FB
	.word	0x46424669
	.word	0xF0B74C13
	.word	0x230AFA9D
	.word	0x7811AA16
	.word	0x42402020
	.word	0x43184008
	.word	0x23A07010
	.word	0x8811009B
	.word	0x4008480A
	.word	0x80104318
	.word	0x34201C2C
	.word	0x480A1C3B
	.word	0x46689017
	.word	0x458DA908
	.word	0xE0ABD100
	.word	0x682A464D
	.word	0x30028002
	.word	0xD1FB4288
	.word	0x0000E0A4
	.word	0xFFFFFC1F
	.word	0x00002529
	.word	0x03000C2C
	.word	0x00006A32
	.word	0x230AAA18
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48208811
	.word	0x43184008
	.word	0x46408010
	.word	0x4E1E3020
	.word	0x46699619
	.word	0x1C05AC08
	.word	0x466BAF1A
	.word	0x932B336C
	.word	0x33824643
	.word	0x2320932E
	.word	0x469A444B
	.word	0xD00345A5
	.word	0x3102800E
	.word	0xD1FB42A1
	.word	0x46696813
	.word	0x4C134642
	.word	0xFA48F0B7
	.word	0xAA1A230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x480A8811
	.word	0x43184008
	.word	0x1C2C8010
	.word	0x1C3B3420
	.word	0x901B4807
	.word	0xA9084668
	.word	0xD057458D
	.word	0x682A9D2B
	.word	0x30028002
	.word	0xD1FB4288
	.word	0x0000E050
	.word	0xFFFFFC1F
	.word	0x00006A32
	.word	0x03000C2C
	.word	0x230AAA1C
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48238811
	.word	0x43184008
	.word	0x46408010
	.word	0x4E213020
	.word	0x4669961D
	.word	0x1C05AC08
	.word	0x466BAF1E
	.word	0x932C337C
	.word	0x33824643
	.word	0x2320932E
	.word	0x469A444B
	.word	0xD00345A5
	.word	0x3102800E
	.word	0xD1FB42A1
	.word	0x46696813
	.word	0x4C164642
	.word	0xF9F6F0B7
	.word	0xAA1E230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x480D8811
	.word	0x43184008
	.word	0x1C2C8010
	.word	0x1C3B3420
	.word	0x901F480A
	.word	0xA9084668
	.word	0xD005458D
	.word	0x682A9D2C
	.word	0x30028002
	.word	0xD1FB4288
	.word	0x1C20681B
	.word	0x46424669
	.word	0xF0B74C03
	.word	0xE059F9D1
	.word	0xFFFFFC1F
	.word	0x00006A32
	.word	0x03000C2C
	.word	0x230AAA20
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x48418811
	.word	0x43184008
	.word	0x46468010
	.word	0x4C3F3620
	.word	0x6004A821
	.word	0xA9084668
	.word	0xAF221C35
	.word	0x338C466B
	.word	0x4643932D
	.word	0x932E3382
	.word	0x444B2320
	.word	0x458D469A
	.word	0x8004D003
	.word	0x42883002
	.word	0x6813D1FB
	.word	0x46691C30
	.word	0x4C334642
	.word	0xF99CF0B7
	.word	0xAA22230A
	.word	0x20207811
	.word	0x40084240
	.word	0x70104318
	.word	0x009B23A0
	.word	0x482A8811
	.word	0x43184008
	.word	0x1C2C8010
	.word	0x1C3B3420
	.word	0x9D2D4829
	.word	0x46686028
	.word	0xAA23A908
	.word	0xD004458D
	.word	0x80026812
	.word	0x42883002
	.word	0x681BD1FB
	.word	0x46691C20
	.word	0x4C204642
	.word	0xF976F0B7
	.word	0x9E2E2001
	.word	0x99287030
	.word	0x18889A24
	.word	0x46530080
	.word	0x1C28181D
	.word	0x1C293060
	.word	0x1C2A3120
	.word	0x231F3240
	.word	0x401C9C25
	.word	0x425B2320
	.word	0x40339E27
	.word	0x061B4323
	.word	0x4C140E1B
	.word	0x431E4026
	.word	0x9C26231F
	.word	0x0164401C
	.word	0x40334B0C
	.word	0x041B4323
	.word	0x4C0F0C1B
	.word	0x431E4026
	.word	0x1C339627
	.word	0xF0B74C09
	.word	0x1C29F949
	.word	0x20013182
	.word	0xB0307008
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0xFFFFFC1F
	.word	0x00006A32
	.word	0x03000C2C
	.word	0x00002529
	.word	0xFFFFFF00
	.word	0xFFFF0000
	.word	0x18834A03
	.word	0x701A2201
	.word	0x18804A02
	.word	0x47707001
	.word	0x000010C8
	.word	0x000010C9
	.size func_0801B5E0, .-func_0801B5E0

@ ------------------------------------------------------------
@ func_0801BE8C  @ ROM 0x01BE8C  (146 bytes, 73 ins)  [Stan: func_0801C0F8 @ 0801C0F8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801BE8C
	.type func_0801BE8C, %function
func_0801BE8C:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r3, r1, #0
	adds	r4, r2, #0
	movs	r7, #0
	ldrh	r0, [r3]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r0, #2
	bne	.L0801BF16
	ldrb	r1, [r3, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #2]
	ldr	r5, [pc, #0x78]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0801BEB8
	adds	r0, #7
.L0801BEB8:
	asrs	r2, r0, #3
	ldrb	r1, [r3, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #4]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0801BED0
	adds	r0, #7
.L0801BED0:
	asrs	r0, r0, #3
	cmp	r2, #0x22
	blo	.L0801BF16
	cmp	r0, #0x16
	blo	.L0801BF16
	cmp	r2, #0x77
	bhi	.L0801BF16
	cmp	r0, #0x47
	bhi	.L0801BF16
	adds	r3, r2, #0
	subs	r3, #0x22
	lsrs	r3, r3, #1
	adds	r2, r0, #0
	subs	r2, #0x16
	lsrs	r2, r2, #1
	ldr	r1, [pc, #0x34]
	adds	r0, r6, r1
	ldr	r1, [r0]
	ldr	r0, [pc, #0x30]
	adds	r1, r1, r0
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r1, r1, r0
	str	r1, [r4]
	lsls	r0, r3, #1
	adds	r0, #0x22
	strh	r0, [r4, #4]
	lsls	r0, r2, #1
	adds	r0, #0x16
	strh	r0, [r4, #6]
	strh	r3, [r4, #8]
	strh	r2, [r4, #0xa]
	movs	r7, #1
.L0801BF16:
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.word	0x00001038
	.word	0x000009DC
	.size func_0801BE8C, .-func_0801BE8C

@ ------------------------------------------------------------
@ func_0801BF2C  @ ROM 0x01BF2C  (260 bytes, 101 ins)  [Stan: func_0801C198 @ 0801C198]
@   refs: 0x0801BFB4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801BF2C
	.type func_0801BF2C, %function
func_0801BF2C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r3, r1, #0
	adds	r7, r2, #0
	movs	r0, #0
	mov	sb, r0
	ldrh	r0, [r3]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	subs	r0, #0x34
	ldr	r1, [pc, #0x54]
	cmp	r0, r1
	bhi	.L0801C020
	ldr	r1, [pc, #0x54]
	adds	r0, r4, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x50]
	adds	r6, r0, r1
	ldrb	r1, [r3, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #2]
	ldr	r2, [pc, #0x4c]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0801BF70
	adds	r0, #7
.L0801BF70:
	asrs	r5, r0, #3
	ldrb	r1, [r3, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #4]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0801BF88
	adds	r0, #7
.L0801BF88:
	asrs	r4, r0, #3
	adds	r0, r6, #0
	bl	func_0809D2D8
	cmp	r0, #4
	bhi	.L0801BFD4
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x000001FF
	.word	0x00001038
	.word	0x00002E58
	.word	0x000003FF
	.word	0x0801BFB4
	.word	0x0801BFD4
	.word	0x0801BFC8
	.word	0x0801BFD4
	.word	0x0801BFCE
	.word	0x0801BFD4
	.word	0x46882102
	.word	0x2102E004
	.word	0xE0014688
.L0801BFD4:
	movs	r0, #2
	mov	r8, r0
	movs	r3, #7
	cmp	r5, #2
	blo	.L0801C020
	cmp	r4, r3
	blo	.L0801C020
	adds	r0, r6, #0
	str	r3, [sp]
	bl	func_0809D2DC
	lsls	r0, r0, #1
	add	r0, r8
	cmp	r0, r5
	bls	.L0801C020
	adds	r0, r6, #0
	bl	func_0809D2F0
	lsls	r0, r0, #1
	ldr	r3, [sp]
	adds	r0, r3, r0
	cmp	r0, r4
	bls	.L0801C020
	mov	r1, r8
	subs	r2, r5, r1
	lsrs	r2, r2, #1
	subs	r1, r4, r3
	lsrs	r1, r1, #1
	lsls	r0, r2, #1
	add	r0, r8
	strh	r0, [r7]
	lsls	r0, r1, #1
	adds	r0, r3, r0
	strh	r0, [r7, #2]
	strh	r2, [r7, #4]
	strh	r1, [r7, #6]
	movs	r0, #1
	mov	sb, r0
.L0801C020:
	mov	r0, sb
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801BF2C, .-func_0801BF2C

@ ------------------------------------------------------------
@ func_0801C030  @ ROM 0x01C030  (314 bytes, 144 ins)  [Stan: func_0801C29C @ 0801C29C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C030
	.type func_0801C030, %function
func_0801C030:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r7, r1, #0
	movs	r6, #0
	add	r0, sp, #4
	str	r6, [sp, #4]
	strh	r6, [r0, #4]
	strh	r6, [r0, #6]
	strh	r6, [r0, #8]
	strh	r6, [r0, #0xa]
	adds	r0, r5, #0
	add	r2, sp, #4
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801C05A
	b	.L0801C15C
.L0801C05A:
	ldr	r2, [sp, #4]
	movs	r1, #0
	ldr	r0, [pc, #0x6c]
	adds	r4, r5, r0
	ldr	r0, [r4]
	ldr	r0, [r0, #8]
	cmp	r0, #0
	bne	.L0801C06C
	movs	r1, #1
.L0801C06C:
	adds	r0, r2, #0
	bl	func_0800A198
	adds	r6, r0, #0
	ldr	r0, [r5]
	ldr	r1, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_080D30C8
	ldrh	r1, [r7]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	cmp	r0, r1
	bne	.L0801C13E
	ldr	r2, [r5, #4]
	mov	r8, r2
	add	r1, sp, #4
	adds	r2, r1, #0
	ldr	r0, [r4]
	ldr	r3, [pc, #0x3c]
	adds	r4, r0, r3
	ldrh	r3, [r1, #8]
	ldrh	r2, [r2, #0xa]
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r7, r4, r0
	adds	r1, r2, #1
	movs	r0, #0
	cmp	r3, #0
	blt	.L0801C0BA
	cmp	r1, #0
	blt	.L0801C0BA
	cmp	r3, #0x2a
	bgt	.L0801C0BA
	cmp	r1, #0x18
	bgt	.L0801C0BA
	movs	r0, #1
.L0801C0BA:
	cmp	r0, #0
	beq	.L0801C0D4
	movs	r0, #0x2b
	muls	r0, r1, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r1, r4, r0
	b	.L0801C0D6
	.word	0x10380000
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L0801C0D4:
	movs	r1, #0
.L0801C0D6:
	subs	r2, #1
	movs	r0, #0
	cmp	r3, #0
	blt	.L0801C0EC
	cmp	r2, #0
	blt	.L0801C0EC
	cmp	r3, #0x2a
	bgt	.L0801C0EC
	cmp	r2, #0x18
	bgt	.L0801C0EC
	movs	r0, #1
.L0801C0EC:
	cmp	r0, #0
	beq	.L0801C124
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r2, r4, r0
	b	.L0801C126
.L0801C0FC:
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r2]
	add	r0, sp, #4
	ldrh	r1, [r0, #4]
	ldr	r2, [pc, #0x10]
	adds	r0, r3, r2
	strh	r1, [r0]
	add	r0, sp, #4
	ldrh	r1, [r0, #6]
	adds	r2, #2
	adds	r0, r3, r2
	strh	r1, [r0]
	b	.L0801C15C
	.word	0x10840000
	.byte	0x00
	.byte	0x00
.L0801C124:
	movs	r2, #0
.L0801C126:
	adds	r0, r7, #0
	bl	func_0800AF3C
	add	r1, sp, #4
	ldrh	r1, [r1, #4]
	add	r2, sp, #4
	ldrh	r2, [r2, #6]
	ldr	r3, [sp, #4]
	str	r0, [sp]
	mov	r0, r8
	bl	func_080AA108
.L0801C13E:
	cmp	r6, #3
	bne	.L0801C15C
	movs	r4, #0
	ldr	r3, [pc, #0x24]
	adds	r2, r5, r3
	adds	r3, r5, #0
.L0801C14A:
	ldrb	r1, [r2]
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	beq	.L0801C0FC
	adds	r2, #0xc
	adds	r3, #0xc
	adds	r4, #1
	cmp	r4, #3
	bls	.L0801C14A
.L0801C15C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001081
	.word	0x00004770
	.size func_0801C030, .-func_0801C030

@ ------------------------------------------------------------
@ func_0801C174  @ ROM 0x01C174  (174 bytes, 82 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C174
	.type func_0801C174, %function
func_0801C174:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	movs	r2, #0
	mov	sb, r2
	ldr	r0, [pc, #0x9c]
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r0, [pc, #0x9c]
	adds	r6, r7, r0
.L0801C18E:
	ldrb	r1, [r6]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0801C1F6
	movs	r2, #4
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	ands	r1, r0
	movs	r0, #1
	orrs	r1, r0
	subs	r2, #9
	adds	r0, r2, #0
	ands	r1, r0
	strb	r1, [r6]
	movs	r0, #0x40
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [r7]
	ldr	r1, [r0, #0x68]
	adds	r0, r7, #0
	bl	func_080D30C8
	adds	r1, r0, #0
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #0x1a
	str	r0, [sp, #4]
	add	r2, sp, #8
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r4, #0
	ldr	r2, [pc, #0x58]
	adds	r3, r7, #0
	bl	func_080A4438
	mov	r5, r8
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801C1F2
	cmp	r1, #0
	beq	.L0801C1F2
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801C1F2:
	str	r4, [r5]
	movs	r2, #1
.L0801C1F6:
	movs	r0, #0xc
	add	r8, r0
	adds	r6, #0xc
	movs	r0, #1
	add	sb, r0
	mov	r0, sb
	cmp	r0, #3
	bls	.L0801C18E
	cmp	r2, #0
	beq	.L0801C214
	ldr	r0, [r7, #8]
	movs	r1, #2
	movs	r2, #0
	bl	func_08032118
.L0801C214:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001088
	.word	0x00001081
	.word	0x0000086F
	.size func_0801C174, .-func_0801C174

@ ------------------------------------------------------------
@ func_0801C230  @ ROM 0x01C230  (178 bytes, 78 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C230
	.type func_0801C230, %function
func_0801C230:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r4, r0, #0
	mov	sb, r1
	mov	r8, r2
	movs	r0, #0
	str	r0, [r2]
	add	r6, sp, #4
	adds	r0, r4, #0
	adds	r2, r6, #0
	bl	func_0801BF2C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801C2D0
	ldr	r0, [pc, #0x70]
	adds	r5, r4, r0
	ldr	r0, [r5]
	ldr	r1, [pc, #0x6c]
	adds	r0, r0, r1
	adds	r7, r0, #0
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	bl	func_0809D30C
	movs	r2, #0
	mov	sl, r2
	cmp	r0, #0
	bne	.L0801C276
	movs	r0, #1
	mov	sl, r0
.L0801C276:
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	ldr	r3, [r5]
	adds	r0, r7, #0
	bl	func_0809D320
	mov	r1, r8
	str	r0, [r1]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	mov	r2, sb
	ldrh	r1, [r2]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	cmp	r0, r1
	bne	.L0801C2C4
	ldr	r5, [r4, #4]
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	adds	r0, r7, #0
	bl	func_0809D30C
	adds	r4, r0, #0
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	adds	r0, r7, #0
	bl	func_0809DAE4
	add	r1, sp, #4
	ldrh	r1, [r1]
	ldrh	r2, [r6, #2]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r3, r4, #0
	bl	func_080A9F78
.L0801C2C4:
	mov	r0, sl
	b	.L0801C2D2
	.word	0x00001038
	.word	0x00002E58
.L0801C2D0:
	movs	r0, #0
.L0801C2D2:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801C230, .-func_0801C230

@ ------------------------------------------------------------
@ func_0801C2E4  @ ROM 0x01C2E4  (304 bytes, 145 ins)
@   refs: 0x080E546C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C2E4
	.type func_0801C2E4, %function
func_0801C2E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	sb, r0
	mov	sl, r1
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r7, [sp, #0x2c]
	ldr	r0, [sp, #0x30]
	lsls	r2, r0, #0x10
	lsrs	r2, r2, #0x10
	str	r2, [sp, #8]
	ldr	r0, [pc, #0x110]
	ldr	r4, [r0]
	ldr	r0, [pc, #0x110]
	adds	r4, r4, r0
	lsls	r0, r1, #1
	add	r0, sl
	lsls	r0, r0, #2
	adds	r4, r4, r0
	ldrb	r1, [r4]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r4]
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #0x14]
	mov	r0, sb
	bl	func_080D30C8
	ldr	r1, [pc, #0xec]
	mov	r8, r1
	mov	r1, r8
	ands	r0, r1
	ldrh	r3, [r4, #2]
	ldr	r2, [pc, #0xe8]
	adds	r1, r2, #0
	ands	r1, r3
	orrs	r1, r0
	strh	r1, [r4, #2]
	lsls	r5, r5, #0x10
	lsrs	r1, r5, #0x10
	movs	r0, #0x3f
	ands	r1, r0
	lsls	r1, r1, #2
	ldrb	r3, [r4, #3]
	movs	r0, #3
	mov	ip, r0
	movs	r0, #3
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r4, #3]
	lsrs	r5, r5, #0x16
	mov	r1, r8
	ands	r5, r1
	ldrh	r0, [r4, #4]
	ands	r2, r0
	orrs	r2, r5
	strh	r2, [r4, #4]
	lsls	r6, r6, #0x10
	lsrs	r6, r6, #6
	ldr	r0, [r4, #4]
	ldr	r1, [pc, #0xb4]
	ands	r0, r1
	orrs	r0, r6
	str	r0, [r4, #4]
	mov	r0, ip
	ands	r7, r0
	lsls	r2, r7, #2
	ldrb	r1, [r4]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r1, sp
	ldrh	r1, [r1, #8]
	strh	r1, [r4, #8]
	ldr	r0, [pc, #0x98]
	add	r0, sb
	mov	r8, r0
	mov	r1, sl
	lsls	r1, r1, #2
	mov	sl, r1
	add	r8, sl
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r5, r0, #0
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #0x64]
	mov	r0, sb
	bl	func_080D30C8
	adds	r4, r0, #0
	adds	r0, r5, #0
	mov	r1, sb
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080A4178
	ldr	r0, [pc, #0x6c]
	str	r0, [r5, #0x24]
	movs	r0, #0x28
	adds	r0, r0, r5
	mov	sb, r0
	ldr	r6, [r4]
	mov	r0, sp
	ldr	r3, [r6, #0xc]
	adds	r1, r4, #0
	ldr	r2, [sp, #8]
	bl	func_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	mov	r0, sb
	ldr	r3, [r6, #0x10]
	adds	r1, r4, #0
	bl	func_080D30D0
	adds	r1, r5, #0
	adds	r1, #0x48
	movs	r0, #1
	strb	r0, [r1]
	mov	r4, r8
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801C402
	cmp	r1, #0
	beq	.L0801C402
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801C402:
	str	r5, [r4]
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0300040C
	.word	0x000004DC
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0xFC0003FF
	.word	0x000010B0
	.word	0x080E546C
	.word	0x4A10B530
	.word	0x4A106813
	.word	0x004A189B
	.word	0x00921852
	.word	0x781C189B
	.word	0x42522204
	.word	0x701A4022
	.word	0x18804A0B
	.word	0x18440089
	.word	0x68212500
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826A48
	.word	0x21031C08
	.word	0xFE30F0B6
	.word	0xBC306025
	.word	0x4700BC01
	.word	0x0300040C
	.word	0x000004DC
	.word	0x000010B0
	.size func_0801C2E4, .-func_0801C2E4

@ ------------------------------------------------------------
@ func_0801C480  @ ROM 0x01C480  (392 bytes, 172 ins)  [Stan: func_0801C6EC @ 0801C6EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C480
	.type func_0801C480, %function
func_0801C480:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	mov	r8, r1
	mov	sb, r2
	str	r3, [sp, #4]
	movs	r0, #0
	str	r0, [sp, #8]
	ldr	r0, [r7]
	ldr	r1, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_080D30C8
	cmp	r0, #2
	beq	.L0801C4A8
	b	.L0801C5F6
.L0801C4A8:
	mov	r1, r8
	lsls	r0, r1, #1
	adds	r0, #0x22
	str	r0, [sp, #0xc]
	mov	r2, sb
	lsls	r0, r2, #1
	adds	r0, #0x16
	mov	sl, r0
	movs	r2, #0
	ldr	r3, [pc, #0x74]
	adds	r5, r7, r3
	ldr	r0, [pc, #0x74]
	adds	r4, r7, r0
.L0801C4C2:
	ldrb	r1, [r5]
	lsls	r0, r1, #0x1e
	lsrs	r6, r0, #0x1e
	cmp	r6, #1
	bne	.L0801C548
	ldr	r3, [sp, #0xc]
	ldrh	r0, [r4]
	cmp	r3, r0
	bne	.L0801C548
	ldrh	r3, [r4, #2]
	cmp	sl, r3
	bne	.L0801C548
	lsls	r0, r1, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0801C4E4
	b	.L0801C5F6
.L0801C4E4:
	ldr	r1, [pc, #0x50]
	adds	r0, r7, r1
	ldr	r0, [r0]
	movs	r1, #0
	movs	r2, #0xc0
	bl	func_08012334
	ldrb	r1, [r5]
	movs	r2, #0xd
	rsbs	r2, r2, #0
	adds	r0, r2, #0
	ands	r1, r0
	movs	r0, #8
	orrs	r1, r0
	strb	r1, [r5]
	ldr	r4, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #0x28
	ldr	r1, [pc, #0x30]
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x3c
	movs	r1, #0
	strb	r6, [r0]
	adds	r0, #2
	strb	r1, [r0]
	adds	r0, #1
	strb	r6, [r0]
	ldr	r3, [pc, #0x20]
	adds	r0, r7, r3
	ldr	r0, [r0]
	ldr	r5, [pc, #0x1c]
	adds	r0, r0, r5
	bl	func_0800EED8
	b	.L0801C5F6
	.word	0x10810000
	.word	0x10840000
	.word	0x10540000
	.word	0x08730000
	.word	0x10380000
	.word	0x1BD80000
	.byte	0x00
	.byte	0x00
.L0801C548:
	adds	r5, #0xc
	adds	r4, #0xc
	adds	r2, #1
	cmp	r2, #3
	bls	.L0801C4C2
	movs	r0, #0
	cmp	r0, #0
	bne	.L0801C5F6
	ldr	r0, [pc, #0x50]
	adds	r6, r7, r0
	ldr	r1, [r6]
	ldr	r5, [pc, #0x50]
	adds	r1, r1, r5
	movs	r0, #0x2b
	mov	r4, sb
	muls	r4, r0, r4
	add	r4, r8
	lsls	r4, r4, #2
	adds	r1, r1, r4
	str	r1, [sp, #0x10]
	adds	r0, r1, #0
	ldr	r1, [sp, #4]
	bl	func_0800A240
	str	r0, [sp, #8]
	ldr	r7, [r7, #4]
	ldr	r0, [r6]
	adds	r3, r0, r5
	adds	r4, r3, r4
	mov	r1, sb
	adds	r1, #1
	movs	r0, #0
	mov	r2, r8
	cmp	r2, #0
	blt	.L0801C59C
	cmp	r1, #0
	blt	.L0801C59C
	cmp	r2, #0x2a
	bgt	.L0801C59C
	cmp	r1, #0x18
	bgt	.L0801C59C
	movs	r0, #1
.L0801C59C:
	cmp	r0, #0
	beq	.L0801C5B4
	movs	r0, #0x2b
	muls	r0, r1, r0
	add	r0, r8
	lsls	r0, r0, #2
	adds	r1, r3, r0
	b	.L0801C5B6
	.word	0x00001038
	.word	0x000009DC
.L0801C5B4:
	movs	r1, #0
.L0801C5B6:
	mov	r2, sb
	subs	r2, #1
	movs	r0, #0
	mov	r5, r8
	cmp	r5, #0
	blt	.L0801C5D0
	cmp	r2, #0
	blt	.L0801C5D0
	cmp	r5, #0x2a
	bgt	.L0801C5D0
	cmp	r2, #0x18
	bgt	.L0801C5D0
	movs	r0, #1
.L0801C5D0:
	cmp	r0, #0
	beq	.L0801C5E0
	movs	r0, #0x2b
	muls	r0, r2, r0
	add	r0, r8
	lsls	r0, r0, #2
	adds	r2, r3, r0
	b	.L0801C5E2
.L0801C5E0:
	movs	r2, #0
.L0801C5E2:
	adds	r0, r4, #0
	bl	func_0800AF3C
	str	r0, [sp]
	adds	r0, r7, #0
	ldr	r1, [sp, #0xc]
	mov	r2, sl
	ldr	r3, [sp, #0x10]
	bl	func_080AA108
.L0801C5F6:
	ldr	r0, [sp, #8]
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801C480, .-func_0801C480

@ ------------------------------------------------------------
@ func_0801C608  @ ROM 0x01C608  (418 bytes, 99 ins)  [Stan: func_0801C874 @ 0801C874]
@   refs: 0x0801C6DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C608
	.type func_0801C608, %function
func_0801C608:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	mov	sl, r3
	ldr	r3, [pc, #0x3c]
	adds	r0, r7, r3
	ldr	r3, [r0]
	ldr	r0, [pc, #0x38]
	adds	r3, r3, r0
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r1, r0
	lsls	r0, r0, #2
	adds	r4, r3, r0
	adds	r6, r1, #0
	mov	r8, r2
	adds	r0, r4, #0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801C6AA
	adds	r0, r4, #0
	bl	func_080171A0
	cmp	r0, #1
	beq	.L0801C65C
	cmp	r0, #1
	ble	.L0801C670
	cmp	r0, #2
	beq	.L0801C660
	cmp	r0, #3
	beq	.L0801C668
	b	.L0801C670
	.word	0x10380000
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L0801C65C:
	subs	r6, #1
	b	.L0801C670
.L0801C660:
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r8, r1
	b	.L0801C670
.L0801C668:
	subs	r6, #1
	movs	r2, #1
	rsbs	r2, r2, #0
	add	r8, r2
.L0801C670:
	adds	r0, r7, #0
	adds	r1, r6, #0
	mov	r2, r8
	mov	r3, sl
	bl	func_0801C480
	mov	sb, r0
	adds	r5, r6, #1
	adds	r0, r7, #0
	adds	r1, r5, #0
	mov	r2, r8
	mov	r3, sl
	bl	func_0801C480
	mov	r4, r8
	adds	r4, #1
	adds	r0, r7, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	mov	r3, sl
	bl	func_0801C480
	adds	r0, r7, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	mov	r3, sl
	bl	func_0801C480
	b	.L0801C6B8
.L0801C6AA:
	adds	r0, r7, #0
	adds	r1, r6, #0
	mov	r2, r8
	mov	r3, sl
	bl	func_0801C480
	mov	sb, r0
.L0801C6B8:
	ldr	r0, [r7]
	ldr	r1, [r0, #0x14]
	adds	r0, r7, #0
	bl	func_080D30C8
	cmp	r0, #2
	bne	.L0801C79A
	mov	r3, sb
	cmp	r3, #8
	bhi	.L0801C79A
	lsls	r0, r3, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0801C6DC
	.word	0x0801C79A
	.word	0x0801C79A
	.word	0x0801C79A
	.word	0x0801C700
	.word	0x0801C720
	.word	0x0801C740
	.word	0x0801C79A
	.word	0x0801C760
	.word	0x0801C780
	.word	0x18784906
	.word	0x01316800
	.word	0x0052228C
	.word	0x46431889
	.word	0x32C0011A
	.word	0xF08E2303
	.word	0xE03EFCD5
	.word	0x00001028
	.word	0x18784906
	.word	0x01316800
	.word	0x0052228C
	.word	0x46431889
	.word	0x32C0011A
	.word	0xF08E2301
	.word	0xE02EFCC5
	.word	0x00001028
	.word	0x18784906
	.word	0x01316800
	.word	0x0052228C
	.word	0x46431889
	.word	0x32C0011A
	.word	0xF08E2302
	.word	0xE01EFCB5
	.word	0x00001028
	.word	0x18784906
	.word	0x01316800
	.word	0x00522290
	.word	0x46431889
	.word	0x32D0011A
	.word	0xF08E2308
	.word	0xE00EFCA5
	.word	0x00001028
	.word	0x1878490A
	.word	0x01316800
	.word	0x00522290
	.word	0x46431889
	.word	0x32D0011A
	.word	0xF08E2306
	.byte	0x95
	.byte	0xFC
.L0801C79A:
	movs	r0, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001028
	.size func_0801C608, .-func_0801C608

@ ------------------------------------------------------------
@ func_0801C7B0  @ ROM 0x01C7B0  (182 bytes, 79 ins)
@   refs: 0x080F0060
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C7B0
	.type func_0801C7B0, %function
func_0801C7B0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x24
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r7, r2, #0
	add	r1, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	strh	r0, [r1, #0xa]
	adds	r0, r5, #0
	adds	r1, r6, #0
	add	r2, sp, #4
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801C7F4
	add	r0, sp, #4
	ldrh	r1, [r0, #8]
	ldrh	r2, [r0, #0xa]
	ldr	r0, [pc, #0x10]
	adds	r0, r7, r0
	ldrb	r3, [r0]
	adds	r0, r5, #0
	bl	func_0801C608
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	b	.L0801C85E
	.word	0x080F0060
.L0801C7F4:
	add	r4, sp, #0x10
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #0x10]
	ldr	r0, [pc, #0x24]
	adds	r0, r7, r0
	ldrb	r2, [r0]
	str	r4, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r3, #1
	bl	func_0801CE98
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L0801C858
	ldr	r0, [r4, #4]
	cmp	r0, #6
	beq	.L0801C828
	cmp	r0, #9
	beq	.L0801C844
	movs	r0, #0
	b	.L0801C85E
	.word	0x080F0060
.L0801C828:
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [r4, #8]
	adds	r1, #0x10
	ldr	r2, [r4, #0xc]
	adds	r2, #0x20
	movs	r3, #6
	bl	func_080AB0C4
	b	.L0801C858
	.word	0x10280000
	.byte	0x00
	.byte	0x00
.L0801C844:
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [r4, #8]
	adds	r1, #0x18
	ldr	r2, [r4, #0xc]
	adds	r2, #0x20
	movs	r3, #9
	bl	func_080AB0C4
.L0801C858:
	ldrb	r0, [r4, #0x10]
	movs	r1, #1
	eors	r0, r1
.L0801C85E:
	add	sp, #0x24
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001028
	.size func_0801C7B0, .-func_0801C7B0

@ ------------------------------------------------------------
@ func_0801C86C  @ ROM 0x01C86C  (214 bytes, 93 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C86C
	.type func_0801C86C, %function
func_0801C86C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	r8, r0
	mov	sb, r1
	adds	r5, r2, #0
	movs	r0, #0
	str	r0, [r5]
	add	r6, sp, #4
	mov	r0, r8
	adds	r2, r6, #0
	bl	func_0801BF2C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801C930
	ldr	r4, [pc, #0x90]
	add	r4, r8
	ldr	r0, [r4]
	ldr	r1, [pc, #0x8c]
	adds	r0, r0, r1
	adds	r7, r0, #0
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	bl	func_0809D30C
	movs	r1, #0
	cmp	r0, #4
	bne	.L0801C8AE
	movs	r1, #1
.L0801C8AE:
	mov	sl, r1
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	ldr	r3, [r4]
	adds	r0, r7, #0
	bl	func_0809D3EC
	str	r0, [r5]
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0, #0x14]
	mov	r0, r8
	bl	func_080D30C8
	mov	r2, sb
	ldrh	r1, [r2]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	cmp	r0, r1
	bne	.L0801C920
	mov	r0, r8
	ldr	r5, [r0, #4]
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	adds	r0, r7, #0
	bl	func_0809D30C
	adds	r4, r0, #0
	ldrh	r1, [r6, #4]
	ldrh	r2, [r6, #6]
	adds	r0, r7, #0
	bl	func_0809DAE4
	add	r1, sp, #4
	ldrh	r1, [r1]
	ldrh	r2, [r6, #2]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r3, r4, #0
	bl	func_080A9F78
	mov	r1, sl
	cmp	r1, #0
	beq	.L0801C920
	ldr	r0, [pc, #0x24]
	add	r0, r8
	ldr	r0, [r0]
	add	r1, sp, #4
	ldrh	r1, [r1]
	lsls	r1, r1, #3
	adds	r1, #8
	ldrh	r2, [r6, #2]
	lsls	r2, r2, #3
	adds	r2, #0x10
	movs	r3, #5
	bl	func_080AB0C4
.L0801C920:
	mov	r0, sl
	b	.L0801C932
	.word	0x00001038
	.word	0x00002E58
	.word	0x00001028
.L0801C930:
	movs	r0, #0
.L0801C932:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801C86C, .-func_0801C86C

@ ------------------------------------------------------------
@ func_0801C944  @ ROM 0x01C944  (290 bytes, 132 ins)
@   refs: 0x080F0060
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801C944
	.type func_0801C944, %function
func_0801C944:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	mov	sb, r0
	str	r1, [sp, #0x38]
	mov	sl, r2
	movs	r6, #0
	cmp	r1, #2
	bne	.L0801C9B4
	movs	r1, #0
	ldr	r0, [pc, #0x48]
	add	r0, sl
	mov	r8, r0
.L0801C964:
	movs	r5, #0
	adds	r7, r1, #1
	movs	r0, #0xac
	adds	r4, r1, #0
	muls	r4, r0, r4
.L0801C96E:
	ldr	r0, [pc, #0x3c]
	add	r0, sb
	ldr	r0, [r0]
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	adds	r0, r0, r4
	mov	r2, r8
	ldrb	r1, [r2]
	bl	func_0800A240
	movs	r2, #0
	adds	r1, r6, #0
	cmp	r0, #0
	beq	.L0801C98E
	movs	r1, #1
	orrs	r1, r6
.L0801C98E:
	cmp	r1, #0
	beq	.L0801C994
	movs	r2, #1
.L0801C994:
	adds	r6, r2, #0
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #0x2a
	bls	.L0801C96E
	adds	r1, r7, #0
	cmp	r1, #0x18
	bls	.L0801C964
	b	.L0801CA32
	.word	0x00600000
	.word	0x1038080F
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L0801C9B4:
	ldr	r4, [pc, #0xb0]
	add	r4, sb
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldr	r0, [r4]
	ldr	r3, [pc, #0xa4]
	adds	r7, r0, r3
	movs	r5, #0x60
	add	r4, sp, #0x1c
	ldr	r0, [pc, #0xa0]
	add	sl, r0
.L0801C9D0:
	adds	r0, r7, #0
	adds	r1, r5, #0
	mov	r2, r8
	bl	func_080A190C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801CA2C
	add	r0, sp, #0xc
	adds	r1, r7, #0
	adds	r2, r5, #0
	bl	func_080A16F4
	ldr	r0, [sp, #0x10]
	ldr	r1, [sp, #0x38]
	cmp	r0, r1
	bne	.L0801CA2C
	movs	r0, #0
	strb	r0, [r4]
	movs	r2, #1
	strb	r2, [r4, #0x10]
	ldr	r0, [pc, #0x6c]
	add	r0, sb
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0x14
	ldr	r3, [pc, #0x64]
	adds	r1, r1, r3
	mov	r3, sl
	ldrb	r2, [r3]
	str	r2, [sp]
	add	r2, sp, #4
	movs	r3, #1
	strb	r3, [r2]
	str	r4, [sp, #8]
	adds	r2, r5, #0
	mov	r3, r8
	bl	func_0801725C
	rsbs	r0, r6, #0
	orrs	r0, r6
	lsrs	r6, r0, #0x1f
	ldrb	r0, [r4, #0x10]
	movs	r1, #1
	eors	r0, r1
	orrs	r6, r0
.L0801CA2C:
	adds	r5, #1
	cmp	r5, #0x73
	bls	.L0801C9D0
.L0801CA32:
	cmp	r6, #0
	beq	.L0801CA54
	mov	r2, sb
	ldr	r0, [r2]
	movs	r3, #0xa0
	lsls	r3, r3, #1
	adds	r0, r0, r3
	add	r1, sp, #0x30
	ldr	r2, [pc, #0x30]
	movs	r3, #0
	str	r2, [sp, #0x30]
	str	r3, [r1, #4]
	ldr	r3, [r0]
	mov	r0, sb
	movs	r2, #0
	bl	func_080D30D0
.L0801CA54:
	adds	r0, r6, #0
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001038
	.word	0x000034C8
	.word	0x080F0060
	.word	0x000003DD
	.size func_0801C944, .-func_0801C944

@ ------------------------------------------------------------
@ func_0801CA78  @ ROM 0x01CA78  (216 bytes, 100 ins)  [Stan: func_0801CCE4 @ 0801CCE4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801CA78
	.type func_0801CA78, %function
func_0801CA78:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	mov	r8, r2
	adds	r1, r3, #0
	ldr	r0, [pc, #0x60]
	adds	r7, r4, r0
	ldr	r2, [r7]
	ldr	r3, [pc, #0x60]
	adds	r2, r2, r3
	movs	r0, #0x2b
	mov	r3, r8
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r0, r5, r0
	lsls	r6, r0, #2
	adds	r2, r2, r6
	mov	sb, r2
	mov	r0, sb
	bl	func_0800A344
	str	r0, [sp, #4]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	cmp	r0, #2
	bne	.L0801CB3E
	ldr	r4, [r4, #4]
	mov	sl, r4
	ldr	r0, [r7]
	ldr	r1, [pc, #0x30]
	adds	r2, r0, r1
	adds	r4, r2, r6
	mov	r1, r8
	adds	r1, #1
	movs	r0, #0
	cmp	r5, #0
	blt	.L0801CAE0
	cmp	r1, #0
	blt	.L0801CAE0
	cmp	r5, #0x2a
	bgt	.L0801CAE0
	cmp	r1, #0x18
	bgt	.L0801CAE0
	movs	r0, #1
.L0801CAE0:
	cmp	r0, #0
	beq	.L0801CAF8
	movs	r0, #0x2b
	muls	r0, r1, r0
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r1, r2, r0
	b	.L0801CAFA
	.word	0x00001038
	.word	0x000009DC
.L0801CAF8:
	movs	r1, #0
.L0801CAFA:
	mov	r3, r8
	subs	r3, #1
	movs	r0, #0
	cmp	r5, #0
	blt	.L0801CB12
	cmp	r3, #0
	blt	.L0801CB12
	cmp	r5, #0x2a
	bgt	.L0801CB12
	cmp	r3, #0x18
	bgt	.L0801CB12
	movs	r0, #1
.L0801CB12:
	cmp	r0, #0
	beq	.L0801CB22
	movs	r0, #0x2b
	muls	r0, r3, r0
	adds	r0, r5, r0
	lsls	r0, r0, #2
	adds	r2, r2, r0
	b	.L0801CB24
.L0801CB22:
	movs	r2, #0
.L0801CB24:
	adds	r0, r4, #0
	bl	func_0800AF3C
	lsls	r1, r5, #1
	adds	r1, #0x22
	mov	r3, r8
	lsls	r2, r3, #1
	adds	r2, #0x16
	str	r0, [sp]
	mov	r0, sl
	mov	r3, sb
	bl	func_080AA108
.L0801CB3E:
	ldr	r0, [sp, #4]
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801CA78, .-func_0801CA78

@ ------------------------------------------------------------
@ func_0801CB50  @ ROM 0x01CB50  (312 bytes, 135 ins)  [Stan: func_0801CDBC @ 0801CDBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801CB50
	.type func_0801CB50, %function
func_0801CB50:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r6, r0, #0
	mov	sl, r3
	ldr	r3, [pc, #0x3c]
	adds	r0, r6, r3
	ldr	r3, [r0]
	ldr	r0, [pc, #0x38]
	adds	r3, r3, r0
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r1, r0
	lsls	r0, r0, #2
	adds	r4, r3, r0
	adds	r7, r1, #0
	mov	r8, r2
	adds	r0, r4, #0
	bl	func_0800A794
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801CBF2
	adds	r0, r4, #0
	bl	func_080171A0
	cmp	r0, #1
	beq	.L0801CBA4
	cmp	r0, #1
	ble	.L0801CBB8
	cmp	r0, #2
	beq	.L0801CBA8
	cmp	r0, #3
	beq	.L0801CBB0
	b	.L0801CBB8
	.word	0x10380000
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L0801CBA4:
	subs	r7, #1
	b	.L0801CBB8
.L0801CBA8:
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r8, r1
	b	.L0801CBB8
.L0801CBB0:
	subs	r7, #1
	movs	r2, #1
	rsbs	r2, r2, #0
	add	r8, r2
.L0801CBB8:
	adds	r0, r6, #0
	adds	r1, r7, #0
	mov	r2, r8
	mov	r3, sl
	bl	func_0801CA78
	mov	sb, r0
	adds	r5, r7, #1
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r2, r8
	mov	r3, sl
	bl	func_0801CA78
	mov	r4, r8
	adds	r4, #1
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	mov	r3, sl
	bl	func_0801CA78
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	mov	r3, sl
	bl	func_0801CA78
	b	.L0801CC00
.L0801CBF2:
	adds	r0, r6, #0
	adds	r1, r7, #0
	mov	r2, r8
	mov	r3, sl
	bl	func_0801CA78
	mov	sb, r0
.L0801CC00:
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080D30C8
	cmp	r0, #2
	bne	.L0801CC78
	mov	r3, sb
	cmp	r3, #1
	beq	.L0801CC1E
	cmp	r3, #1
	ble	.L0801CC78
	cmp	r3, #2
	beq	.L0801CC50
	b	.L0801CC78
.L0801CC1E:
	ldr	r1, [pc, #0x28]
	adds	r0, r6, r1
	ldr	r0, [r0]
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08009B70
	ldr	r2, [pc, #0x1c]
	adds	r0, r6, r2
	ldr	r0, [r0]
	lsls	r1, r7, #4
	movs	r3, #0x8c
	lsls	r3, r3, #1
	adds	r1, r1, r3
	mov	r3, r8
	lsls	r2, r3, #4
	adds	r2, #0xbb
	movs	r3, #4
	bl	func_080AB0C4
	b	.L0801CC78
	.word	0x00001038
	.word	0x00001028
.L0801CC50:
	ldr	r1, [pc, #0x34]
	adds	r0, r6, r1
	ldr	r0, [r0]
	adds	r0, #0x14
	movs	r1, #6
	bl	func_08009B70
	ldr	r2, [pc, #0x2c]
	adds	r0, r6, r2
	ldr	r0, [r0]
	lsls	r1, r7, #4
	movs	r3, #0x90
	lsls	r3, r3, #1
	adds	r1, r1, r3
	mov	r3, r8
	lsls	r2, r3, #4
	adds	r2, #0xd0
	movs	r3, #7
	bl	func_080AB0C4
.L0801CC78:
	movs	r0, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001038
	.word	0x00001028
	.size func_0801CB50, .-func_0801CB50

@ ------------------------------------------------------------
@ func_0801CC90  @ ROM 0x01CC90  (182 bytes, 79 ins)
@   refs: 0x080F0067
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801CC90
	.type func_0801CC90, %function
func_0801CC90:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x24
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r7, r2, #0
	add	r1, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	strh	r0, [r1, #0xa]
	adds	r0, r5, #0
	adds	r1, r6, #0
	add	r2, sp, #4
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801CCD4
	add	r0, sp, #4
	ldrh	r1, [r0, #8]
	ldrh	r2, [r0, #0xa]
	ldr	r0, [pc, #0x10]
	adds	r0, r7, r0
	ldrb	r3, [r0]
	adds	r0, r5, #0
	bl	func_0801CB50
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	b	.L0801CD3E
	.word	0x080F0067
.L0801CCD4:
	add	r4, sp, #0x10
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #0x10]
	ldr	r0, [pc, #0x24]
	adds	r0, r7, r0
	ldrb	r2, [r0]
	str	r4, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r3, #0
	bl	func_0801CE98
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L0801CD38
	ldr	r0, [r4, #4]
	cmp	r0, #4
	beq	.L0801CD24
	cmp	r0, #7
	beq	.L0801CD08
	movs	r0, #0
	b	.L0801CD3E
	.word	0x080F0067
.L0801CD08:
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [r4, #8]
	adds	r1, #0x10
	ldr	r2, [r4, #0xc]
	adds	r2, #0x20
	movs	r3, #7
	bl	func_080AB0C4
	b	.L0801CD38
	.word	0x10280000
	.byte	0x00
	.byte	0x00
.L0801CD24:
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r1, [r4, #8]
	adds	r1, #8
	ldr	r2, [r4, #0xc]
	adds	r2, #0xb
	movs	r3, #4
	bl	func_080AB0C4
.L0801CD38:
	ldrb	r0, [r4, #0x10]
	movs	r1, #1
	eors	r0, r1
.L0801CD3E:
	add	sp, #0x24
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001028
	.size func_0801CC90, .-func_0801CC90

@ ------------------------------------------------------------
@ func_0801CD4C  @ ROM 0x01CD4C  (316 bytes, 144 ins)
@   refs: 0x080F0067
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801CD4C
	.type func_0801CD4C, %function
func_0801CD4C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	str	r0, [sp, #0x38]
	mov	sb, r1
	mov	sl, r2
	movs	r6, #0
	cmp	r1, #2
	bne	.L0801CDD4
	movs	r1, #0
	ldr	r2, [pc, #0x60]
	adds	r7, r0, r2
	ldr	r0, [pc, #0x60]
	add	sl, r0
.L0801CD6E:
	movs	r5, #0
	adds	r3, r1, #1
	mov	sb, r3
	movs	r2, #0x2b
	adds	r0, r1, #0
	muls	r0, r2, r0
	mov	r8, r0
.L0801CD7C:
	ldr	r0, [r7]
	ldr	r3, [pc, #0x50]
	adds	r0, r0, r3
	mov	r2, r8
	adds	r1, r5, r2
	lsls	r1, r1, #2
	adds	r0, r0, r1
	mov	r3, sl
	ldrb	r1, [r3]
	bl	func_0800A344
	adds	r4, r0, #0
	subs	r0, r4, #1
	cmp	r0, #1
	bhi	.L0801CDA4
	ldr	r0, [r7]
	adds	r0, #0x14
	movs	r1, #1
	bl	func_08009B70
.L0801CDA4:
	movs	r1, #0
	adds	r0, r6, #0
	cmp	r4, #0
	beq	.L0801CDB0
	movs	r0, #1
	orrs	r0, r6
.L0801CDB0:
	cmp	r0, #0
	beq	.L0801CDB6
	movs	r1, #1
.L0801CDB6:
	adds	r6, r1, #0
	adds	r5, #1
	cmp	r5, #0x2a
	bls	.L0801CD7C
	mov	r1, sb
	cmp	r1, #0x18
	bls	.L0801CD6E
	b	.L0801CE54
	.word	0x10380000
	.word	0x00670000
	.word	0x09DC080F
	.byte	0x00
	.byte	0x00
.L0801CDD4:
	ldr	r0, [sp, #0x38]
	ldr	r1, [pc, #0xb0]
	adds	r4, r0, r1
	ldr	r0, [r4]
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldr	r0, [r4]
	ldr	r2, [pc, #0xa4]
	adds	r7, r0, r2
	movs	r5, #0x60
	add	r4, sp, #0x1c
	ldr	r0, [pc, #0xa0]
	add	sl, r0
.L0801CDF2:
	adds	r0, r7, #0
	adds	r1, r5, #0
	mov	r2, r8
	bl	func_080A190C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801CE4E
	add	r0, sp, #0xc
	adds	r1, r7, #0
	adds	r2, r5, #0
	bl	func_080A16F4
	ldr	r0, [sp, #0x10]
	cmp	r0, sb
	bne	.L0801CE4E
	movs	r3, #0
	strb	r3, [r4]
	movs	r0, #1
	strb	r0, [r4, #0x10]
	ldr	r1, [sp, #0x38]
	ldr	r2, [pc, #0x68]
	adds	r0, r1, r2
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0x14
	ldr	r3, [pc, #0x64]
	adds	r1, r1, r3
	mov	r3, sl
	ldrb	r2, [r3]
	str	r2, [sp]
	add	r2, sp, #4
	movs	r3, #0
	strb	r3, [r2]
	str	r4, [sp, #8]
	adds	r2, r5, #0
	mov	r3, r8
	bl	func_0801725C
	rsbs	r0, r6, #0
	orrs	r0, r6
	lsrs	r6, r0, #0x1f
	ldrb	r0, [r4, #0x10]
	movs	r1, #1
	eors	r0, r1
	orrs	r6, r0
.L0801CE4E:
	adds	r5, #1
	cmp	r5, #0x73
	bls	.L0801CDF2
.L0801CE54:
	cmp	r6, #0
	beq	.L0801CE76
	ldr	r2, [sp, #0x38]
	ldr	r0, [r2]
	movs	r3, #0xa0
	lsls	r3, r3, #1
	adds	r0, r0, r3
	add	r1, sp, #0x30
	ldr	r2, [pc, #0x2c]
	movs	r3, #0
	str	r2, [sp, #0x30]
	str	r3, [r1, #4]
	ldr	r3, [r0]
	ldr	r0, [sp, #0x38]
	movs	r2, #0
	bl	func_080D30D0
.L0801CE76:
	adds	r0, r6, #0
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001038
	.word	0x000034C8
	.word	0x080F0067
	.word	0x000003CF
	.size func_0801CD4C, .-func_0801CD4C

@ ------------------------------------------------------------
@ func_0801CE98  @ ROM 0x01CE98  (310 bytes, 143 ins)  [Stan: func_0801D104 @ 0801D104]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801CE98
	.type func_0801CE98, %function
func_0801CE98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	mov	sl, r0
	adds	r5, r1, #0
	str	r2, [sp, #0x28]
	ldr	r0, [sp, #0x50]
	mov	sb, r0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	str	r3, [sp, #0x2c]
	ldr	r7, [pc, #0xb0]
	add	r7, sl
	ldr	r0, [r7]
	ldr	r1, [pc, #0xb0]
	adds	r6, r0, r1
	adds	r0, #0x10
	bl	func_0800E304
	mov	r8, r0
	ldrb	r0, [r5, #1]
	lsrs	r0, r0, #2
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #0xa0]
	ands	r1, r3
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	ldrb	r2, [r5, #3]
	lsrs	r2, r2, #2
	ldrh	r0, [r5, #4]
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r2
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	add	r2, sp, #0x1c
	strh	r1, [r2]
	strh	r0, [r2, #2]
	adds	r1, #1
	strh	r1, [r2, #4]
	adds	r0, #1
	strh	r0, [r2, #6]
	ldrh	r1, [r5]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	adds	r0, r6, #0
	mov	r3, r8
	bl	func_080A1758
	adds	r4, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r4, r0
	beq	.L0801CFBC
	add	r0, sp, #0xc
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080A16F4
	add	r6, sp, #0xc
	ldr	r1, [r7]
	adds	r0, r1, #0
	adds	r0, #0x14
	ldr	r2, [pc, #0x48]
	adds	r1, r1, r2
	ldr	r3, [sp, #0x28]
	str	r3, [sp]
	add	r2, sp, #4
	add	r7, sp, #0x2c
	ldrb	r7, [r7]
	strb	r7, [r2]
	mov	r2, sb
	str	r2, [sp, #8]
	adds	r2, r4, #0
	mov	r3, r8
	bl	func_0801725C
	mov	r3, sb
	ldrb	r0, [r3]
	cmp	r0, #0
	beq	.L0801CFB8
	ldrh	r0, [r5]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	mov	r7, sl
	ldr	r1, [r7, #4]
	ldr	r2, [r1]
	adds	r5, r1, #0
	cmp	r0, r2
	bne	.L0801CFB8
	ldr	r0, [r3, #4]
	cmp	r0, #6
	beq	.L0801CF88
	cmp	r0, #6
	bgt	.L0801CF74
	cmp	r0, #4
	beq	.L0801CF7E
	b	.L0801CFBC
	.word	0x10380000
	.word	0x34C80000
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L0801CF74:
	cmp	r0, #7
	beq	.L0801CF84
	cmp	r0, #9
	beq	.L0801CF8C
	b	.L0801CFBC
.L0801CF7E:
	movs	r3, #2
	movs	r4, #2
	b	.L0801CF90
.L0801CF84:
	movs	r3, #4
	b	.L0801CF8E
.L0801CF88:
	movs	r3, #4
	b	.L0801CF8E
.L0801CF8C:
	movs	r3, #6
.L0801CF8E:
	movs	r4, #4
.L0801CF90:
	movs	r1, #8
	ldrsh	r0, [r6, r1]
	cmp	r0, #0
	bge	.L0801CF9A
	adds	r0, #7
.L0801CF9A:
	asrs	r1, r0, #3
	movs	r2, #0xa
	ldrsh	r0, [r6, r2]
	cmp	r0, #0
	bge	.L0801CFA6
	adds	r0, #7
.L0801CFA6:
	asrs	r0, r0, #3
	add	r2, sp, #0x24
	strh	r1, [r2]
	strh	r0, [r2, #2]
	str	r4, [sp]
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_080A59B0
.L0801CFB8:
	movs	r0, #1
	b	.L0801CFBE
.L0801CFBC:
	movs	r0, #0
.L0801CFBE:
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0801CE98, .-func_0801CE98

@ ------------------------------------------------------------
@ func_0801CFD0  @ ROM 0x01CFD0  (448 bytes, 207 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801CFD0
	.type func_0801CFD0, %function
func_0801CFD0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	r8, r0
	adds	r4, r1, #0
	add	r1, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	strh	r0, [r1, #0xa]
	mov	r0, r8
	adds	r1, r4, #0
	add	r2, sp, #4
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801D000
	b	.L0801D17E
.L0801D000:
	ldr	r0, [sp, #4]
	bl	func_0800A3D0
	str	r0, [sp, #0x10]
	cmp	r0, #1
	beq	.L0801D01E
	rsbs	r0, r0, #0
	str	r0, [sp, #0x24]
	ldr	r1, [sp, #0x10]
	cmp	r1, #1
	bgt	.L0801D018
	b	.L0801D174
.L0801D018:
	cmp	r1, #2
	beq	.L0801D030
	b	.L0801D174
.L0801D01E:
	ldr	r0, [pc, #0xb0]
	add	r0, r8
	ldr	r0, [r0]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r0, r2
	movs	r1, #1
	bl	func_0800D21C
.L0801D030:
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r1, [r0, #0x14]
	mov	r0, r8
	bl	func_080D30C8
	cmp	r0, #2
	bne	.L0801D05C
	ldr	r0, [pc, #0x90]
	add	r0, r8
	ldr	r0, [r0]
	add	r1, sp, #4
	ldrh	r1, [r1, #4]
	lsls	r1, r1, #3
	adds	r1, #8
	add	r2, sp, #4
	ldrh	r2, [r2, #6]
	lsls	r2, r2, #3
	adds	r2, #0x10
	movs	r3, #0
	bl	func_080AB0C4
.L0801D05C:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0, #0x14]
	mov	r0, r8
	bl	func_080D30C8
	ldrh	r1, [r4]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldr	r2, [sp, #0x10]
	rsbs	r2, r2, #0
	str	r2, [sp, #0x24]
	cmp	r0, r1
	beq	.L0801D07A
	b	.L0801D174
.L0801D07A:
	ldr	r0, [pc, #0x54]
	add	r0, r8
	ldr	r1, [r0]
	adds	r3, r1, #0
	adds	r3, #0x14
	str	r3, [sp, #0x14]
	add	r0, sp, #4
	ldrh	r4, [r0, #8]
	ldrh	r2, [r0, #0xa]
	ldrh	r0, [r0, #4]
	str	r0, [sp, #0x18]
	add	r0, sp, #4
	ldrh	r0, [r0, #6]
	ldr	r3, [pc, #0x40]
	adds	r3, r1, r3
	str	r3, [sp, #0x20]
	subs	r0, #2
	mov	sb, r0
	movs	r1, #0x2b
	adds	r0, r2, #0
	muls	r0, r1, r0
	adds	r0, r0, r4
	adds	r6, r0, #0
	subs	r6, #0x2b
	subs	r5, r2, #1
	movs	r2, #2
	str	r2, [sp, #0x1c]
.L0801D0B0:
	movs	r0, #0
	cmp	r4, #0
	blt	.L0801D0C4
	cmp	r5, #0
	blt	.L0801D0C4
	cmp	r4, #0x2a
	bgt	.L0801D0C4
	cmp	r5, #0x18
	bgt	.L0801D0C4
	movs	r0, #1
.L0801D0C4:
	cmp	r0, #0
	beq	.L0801D0DC
	lsls	r0, r6, #2
	ldr	r1, [sp, #0x20]
	adds	r3, r1, r0
	b	.L0801D0DE
	.word	0x00001038
	.word	0x00001028
	.word	0x000009DC
.L0801D0DC:
	movs	r3, #0
.L0801D0DE:
	adds	r7, r3, #0
	cmp	r7, #0
	beq	.L0801D162
	mov	r2, r8
	ldr	r2, [r2, #4]
	mov	sl, r2
	ldr	r3, [sp, #0x14]
	ldr	r0, [pc, #0x30]
	adds	r2, r3, r0
	adds	r3, r5, #0
	lsls	r0, r6, #2
	adds	r0, r0, r2
	mov	ip, r0
	adds	r0, r5, #1
	movs	r1, #0
	cmp	r4, #0
	blt	.L0801D10E
	cmp	r0, #0
	blt	.L0801D10E
	cmp	r4, #0x2a
	bgt	.L0801D10E
	cmp	r0, #0x18
	bgt	.L0801D10E
	movs	r1, #1
.L0801D10E:
	cmp	r1, #0
	beq	.L0801D124
	movs	r1, #0x2b
	muls	r0, r1, r0
	adds	r0, r4, r0
	lsls	r0, r0, #2
	adds	r1, r2, r0
	b	.L0801D126
	.word	0x09C80000
	.byte	0x00
	.byte	0x00
.L0801D124:
	movs	r1, #0
.L0801D126:
	subs	r0, r3, #1
	movs	r3, #0
	cmp	r4, #0
	blt	.L0801D13C
	cmp	r0, #0
	blt	.L0801D13C
	cmp	r4, #0x2a
	bgt	.L0801D13C
	cmp	r0, #0x18
	bgt	.L0801D13C
	movs	r3, #1
.L0801D13C:
	cmp	r3, #0
	beq	.L0801D14C
	movs	r3, #0x2b
	muls	r0, r3, r0
	adds	r0, r4, r0
	lsls	r0, r0, #2
	adds	r2, r2, r0
	b	.L0801D14E
.L0801D14C:
	movs	r2, #0
.L0801D14E:
	mov	r0, ip
	bl	func_0800AF3C
	str	r0, [sp]
	mov	r0, sl
	ldr	r1, [sp, #0x18]
	mov	r2, sb
	adds	r3, r7, #0
	bl	func_080AA108
.L0801D162:
	movs	r0, #2
	add	sb, r0
	adds	r6, #0x2b
	adds	r5, #1
	ldr	r1, [sp, #0x1c]
	subs	r1, #1
	str	r1, [sp, #0x1c]
	cmp	r1, #0
	bge	.L0801D0B0
.L0801D174:
	ldr	r2, [sp, #0x24]
	ldr	r3, [sp, #0x10]
	orrs	r2, r3
	lsrs	r0, r2, #0x1f
	b	.L0801D180
.L0801D17E:
	movs	r0, #0
.L0801D180:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xB084B5F0
	.word	0x1C0D1C04
	.word	0x2000A901
	.word	0x80889001
	.word	0x810880C8
	.word	0x1C208148
	.word	0xAA011C29
	.word	0xFE6EF7FE
	.word	0x28000600
	.word	0x9801D059
	.word	0xF942F7ED
	.word	0x68201C07
	.word	0x1C206941
	.word	0xFF80F0B5
	.word	0x05898829
	.word	0x42880D89
	.word	0x6866D147
	.word	0x1C0AA901
	.word	0x18E04B0F
	.word	0x4B0F6800
	.word	0x890B18C4
	.word	0x202B8952
	.word	0x18184350
	.word	0x18250080
	.word	0x20001C51
	.word	0xDB062B00
	.word	0xDB042900
	.word	0xDC022B2A
	.word	0xDC002918
	.word	0x28002001
	.word	0x202BD00A
	.word	0x18184348
	.word	0x18210080
	.word	0x0000E005
	.word	0x00001038
	.word	0x000009DC
	.word	0x3A012100
	.word	0x2B002000
	.word	0x2A00DB06
	.word	0x2B2ADB04
	.word	0x2A18DC02
	.word	0x2001DC00
	.word	0xD0052800
	.word	0x4350202B
	.word	0x00801818
	.word	0xE0001822
	.word	0x1C282200
	.word	0xFE76F7ED
	.word	0x8889A901
	.word	0x88D2AA01
	.word	0x90009B01
	.word	0xF08C1C30
	.word	0x2F01FF53
	.word	0x2001D101
	.word	0x2000E000
	.word	0xBCF0B004
	.word	0x4708BC02
	.word	0xB084B570
	.word	0x1C0D1C04
	.word	0xA9011C16
	.word	0x90012000
	.word	0x80C88088
	.word	0x81488108
	.word	0x1C291C20
	.word	0xF7FEAA01
	.word	0x0600FDFB
	.word	0xD0542800
	.word	0x1C319801
	.word	0xF8E2F7ED
	.word	0x69416820
	.word	0xF0B51C20
	.word	0x8829FF0D
	.word	0x0D890589
	.word	0xD1464288
	.word	0xA9016866
	.word	0x4B0F1C0A
	.word	0x680018E0
	.word	0x18C44B0E
	.word	0x8952890B
	.word	0x4350202B
	.word	0x00801818
	.word	0x1C511825
	.word	0x2B002000
	.word	0x2900DB06
	.word	0x2B2ADB04
	.word	0x2918DC02
	.word	0x2001DC00
	.word	0xD0092800
	.word	0x4348202B
	.word	0x00801818
	.word	0xE0041821
	.word	0x00001038
	.word	0x000009DC
	.word	0x3A012100
	.word	0x2B002000
	.word	0x2A00DB06
	.word	0x2B2ADB04
	.word	0x2A18DC02
	.word	0x2001DC00
	.word	0xD0052800
	.word	0x4350202B
	.word	0x00801818
	.word	0xE0001822
	.word	0x1C282200
	.word	0xFE04F7ED
	.word	0x8889A901
	.word	0x88D2AA01
	.word	0x90009B01
	.word	0xF08C1C30
	.word	0xB004FEE1
	.word	0xBC01BC70
	.word	0x00004700
	.size func_0801CFD0, .-func_0801CFD0

@ ------------------------------------------------------------
@ func_0801D350  @ ROM 0x01D350  (238 bytes, 109 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D350
	.type func_0801D350, %function
func_0801D350:
	push	{r4, r5, r6, lr}
	sub	sp, #0x14
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	add	r1, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	strh	r0, [r1, #0xa]
	adds	r0, r4, #0
	adds	r1, r5, #0
	add	r2, sp, #4
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801D428
	ldr	r1, [sp, #4]
	add	r0, sp, #0x10
	bl	func_0800A4AC
	ldr	r0, [sp, #0x10]
	str	r0, [r6]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldrh	r1, [r5]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	cmp	r0, r1
	bne	.L0801D436
	ldr	r6, [r4, #4]
	add	r1, sp, #4
	adds	r2, r1, #0
	ldr	r3, [pc, #0x3c]
	adds	r0, r4, r3
	ldr	r0, [r0]
	ldr	r3, [pc, #0x38]
	adds	r4, r0, r3
	ldrh	r3, [r1, #8]
	ldrh	r2, [r2, #0xa]
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r5, r4, r0
	adds	r1, r2, #1
	movs	r0, #0
	cmp	r3, #0
	blt	.L0801D3CC
	cmp	r1, #0
	blt	.L0801D3CC
	cmp	r3, #0x2a
	bgt	.L0801D3CC
	cmp	r1, #0x18
	bgt	.L0801D3CC
	movs	r0, #1
.L0801D3CC:
	cmp	r0, #0
	beq	.L0801D3E4
	movs	r0, #0x2b
	muls	r0, r1, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r1, r4, r0
	b	.L0801D3E6
	.word	0x00001038
	.word	0x000009DC
.L0801D3E4:
	movs	r1, #0
.L0801D3E6:
	subs	r2, #1
	movs	r0, #0
	cmp	r3, #0
	blt	.L0801D3FC
	cmp	r2, #0
	blt	.L0801D3FC
	cmp	r3, #0x2a
	bgt	.L0801D3FC
	cmp	r2, #0x18
	bgt	.L0801D3FC
	movs	r0, #1
.L0801D3FC:
	cmp	r0, #0
	beq	.L0801D40C
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r2, r4, r0
	b	.L0801D40E
.L0801D40C:
	movs	r2, #0
.L0801D40E:
	adds	r0, r5, #0
	bl	func_0800AF3C
	add	r1, sp, #4
	ldrh	r1, [r1, #4]
	add	r2, sp, #4
	ldrh	r2, [r2, #6]
	ldr	r3, [sp, #4]
	str	r0, [sp]
	adds	r0, r6, #0
	bl	func_080AA108
	b	.L0801D436
.L0801D428:
	add	r0, sp, #0x10
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_0801D440
	ldr	r0, [sp, #0x10]
	str	r0, [r6]
.L0801D436:
	add	sp, #0x14
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0801D350, .-func_0801D350

@ ------------------------------------------------------------
@ func_0801D440  @ ROM 0x01D440  (248 bytes, 117 ins)  [Stan: func_0801D6AC @ 0801D6AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D440
	.type func_0801D440, %function
func_0801D440:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sl, r0
	adds	r7, r1, #0
	adds	r5, r2, #0
	ldr	r1, [pc, #0xe4]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r2, [pc, #0xe0]
	adds	r6, r0, r2
	adds	r0, #0x10
	bl	func_0800E304
	mov	sb, r0
	ldrb	r0, [r5, #1]
	lsrs	r0, r0, #2
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #0xd4]
	ands	r1, r3
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	ldrb	r2, [r5, #3]
	lsrs	r2, r2, #2
	ldrh	r0, [r5, #4]
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r2
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	add	r4, sp, #0x1c
	strh	r1, [r4]
	strh	r0, [r4, #2]
	adds	r1, #1
	strh	r1, [r4, #4]
	adds	r0, #1
	strh	r0, [r4, #6]
	ldrh	r1, [r5]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	adds	r0, r6, #0
	adds	r2, r4, #0
	mov	r3, sb
	bl	func_080A1758
	mov	r8, r0
	add	r0, sp, #4
	bl	func_0800EFCC
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r8, r0
	beq	.L0801D520
	ldrh	r2, [r5]
	lsls	r2, r2, #0x16
	lsrs	r2, r2, #0x16
	mov	r0, sb
	str	r0, [sp]
	add	r0, sp, #8
	adds	r1, r6, #0
	adds	r3, r4, #0
	bl	func_080A1570
	ldr	r0, [sp, #8]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801D520
	ldrh	r0, [r5]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r1, [r7, #4]
	ldr	r1, [r1]
	cmp	r0, r1
	bne	.L0801D520
	add	r4, sp, #0xc
	adds	r0, r4, #0
	adds	r1, r6, #0
	mov	r2, r8
	bl	func_080A16F4
	ldr	r1, [r7, #4]
	movs	r2, #8
	ldrsh	r0, [r4, r2]
	cmp	r0, #0
	bge	.L0801D4FE
	adds	r0, #7
.L0801D4FE:
	asrs	r3, r0, #3
	movs	r2, #0xa
	ldrsh	r0, [r4, r2]
	cmp	r0, #0
	bge	.L0801D50A
	adds	r0, #7
.L0801D50A:
	asrs	r0, r0, #3
	add	r2, sp, #0x24
	strh	r3, [r2]
	strh	r0, [r2, #2]
	movs	r0, #2
	str	r0, [sp]
	adds	r0, r1, #0
	movs	r1, #1
	movs	r3, #2
	bl	func_080A59B0
.L0801D520:
	ldr	r0, [sp, #4]
	mov	r1, sl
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
	.word	0x00001038
	.word	0x000034C8
	.word	0x000003FF
	.size func_0801D440, .-func_0801D440

@ ------------------------------------------------------------
@ func_0801D544  @ ROM 0x01D544  (218 bytes, 100 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D544
	.type func_0801D544, %function
func_0801D544:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	add	r1, sp, #4
	movs	r0, #0
	str	r0, [sp, #4]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	strh	r0, [r1, #0xa]
	adds	r0, r4, #0
	adds	r1, r5, #0
	add	r2, sp, #4
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801D616
	ldr	r0, [sp, #4]
	adds	r1, r6, #0
	bl	func_0800A6FC
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldrh	r1, [r5]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	cmp	r0, r1
	bne	.L0801D616
	ldr	r6, [r4, #4]
	add	r1, sp, #4
	adds	r2, r1, #0
	ldr	r3, [pc, #0x3c]
	adds	r0, r4, r3
	ldr	r0, [r0]
	ldr	r3, [pc, #0x38]
	adds	r4, r0, r3
	ldrh	r3, [r1, #8]
	ldrh	r2, [r2, #0xa]
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r5, r4, r0
	adds	r1, r2, #1
	movs	r0, #0
	cmp	r3, #0
	blt	.L0801D5BC
	cmp	r1, #0
	blt	.L0801D5BC
	cmp	r3, #0x2a
	bgt	.L0801D5BC
	cmp	r1, #0x18
	bgt	.L0801D5BC
	movs	r0, #1
.L0801D5BC:
	cmp	r0, #0
	beq	.L0801D5D4
	movs	r0, #0x2b
	muls	r0, r1, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r1, r4, r0
	b	.L0801D5D6
	.word	0x00001038
	.word	0x000009DC
.L0801D5D4:
	movs	r1, #0
.L0801D5D6:
	subs	r2, #1
	movs	r0, #0
	cmp	r3, #0
	blt	.L0801D5EC
	cmp	r2, #0
	blt	.L0801D5EC
	cmp	r3, #0x2a
	bgt	.L0801D5EC
	cmp	r2, #0x18
	bgt	.L0801D5EC
	movs	r0, #1
.L0801D5EC:
	cmp	r0, #0
	beq	.L0801D5FC
	movs	r0, #0x2b
	muls	r0, r2, r0
	adds	r0, r3, r0
	lsls	r0, r0, #2
	adds	r2, r4, r0
	b	.L0801D5FE
.L0801D5FC:
	movs	r2, #0
.L0801D5FE:
	adds	r0, r5, #0
	bl	func_0800AF3C
	add	r1, sp, #4
	ldrh	r1, [r1, #4]
	add	r2, sp, #4
	ldrh	r2, [r2, #6]
	ldr	r3, [sp, #4]
	str	r0, [sp]
	adds	r0, r6, #0
	bl	func_080AA108
.L0801D616:
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0801D544, .-func_0801D544

@ ------------------------------------------------------------
@ func_0801D620  @ ROM 0x01D620  (64 bytes, 30 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D620
	.type func_0801D620, %function
func_0801D620:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r2, #0
	mov	r3, sp
	movs	r2, #0
	str	r2, [sp]
	strh	r2, [r3, #4]
	strh	r2, [r3, #6]
	strh	r2, [r3, #8]
	strh	r2, [r3, #0xa]
	mov	r2, sp
	bl	func_0801BE8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801D656
	ldr	r0, [sp]
	adds	r1, r4, #0
	bl	func_0800A6D0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801D652
	movs	r0, #0
	b	.L0801D658
.L0801D652:
	movs	r0, #1
	b	.L0801D658
.L0801D656:
	movs	r0, #2
.L0801D658:
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0801D620, .-func_0801D620

@ ------------------------------------------------------------
@ func_0801D660  @ ROM 0x01D660  (122 bytes, 52 ins)  [Stan: func_0801D8CC @ 0801D8CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D660
	.type func_0801D660, %function
func_0801D660:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x3c]
	adds	r1, r2, r0
	movs	r0, #1
	strb	r0, [r1]
	ldr	r1, [pc, #0x38]
	adds	r0, r2, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0801D6B0
	adds	r4, r2, #0
	adds	r4, #8
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r5, r2, r0
	cmp	r4, r5
	beq	.L0801D6D4
.L0801D68A:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L0801D69A
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801D69A:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0801D68A
	b	.L0801D6D4
	.word	0x103C0000
	.word	0x10380000
	.word	0x34C40000
	.byte	0x00
	.byte	0x00
.L0801D6B0:
	adds	r4, r2, #0
	adds	r4, #8
	movs	r1, #0xcc
	lsls	r1, r1, #1
	adds	r5, r2, r1
	cmp	r4, r5
	beq	.L0801D6D4
.L0801D6BE:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L0801D6CE
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801D6CE:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0801D6BE
.L0801D6D4:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0801D660, .-func_0801D660

@ ------------------------------------------------------------
@ func_0801D6DC  @ ROM 0x01D6DC  (94 bytes, 39 ins)  [Stan: func_0801D948 @ 0801D948]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D6DC
	.type func_0801D6DC, %function
func_0801D6DC:
	push	{r4, r5, lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x20]
	adds	r1, r2, r0
	movs	r0, #0
	strb	r0, [r1]
	ldr	r1, [pc, #0x1c]
	adds	r0, r2, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0801D710
	ldr	r0, [r2, #8]
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1, #0x24]
	bl	func_080D30C8
	b	.L0801D734
	.word	0x0000103C
	.word	0x00001038
	.word	0x000034C4
.L0801D710:
	adds	r4, r2, #0
	adds	r4, #8
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r5, r2, r0
	cmp	r4, r5
	beq	.L0801D734
.L0801D71E:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L0801D72E
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x24]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801D72E:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0801D71E
.L0801D734:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0801D6DC, .-func_0801D6DC

@ ------------------------------------------------------------
@ func_0801D73C  @ ROM 0x01D73C  (16 bytes, 7 ins)  [Stan: func_0801D9A8 @ 0801D9A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D73C
	.type func_0801D73C, %function
func_0801D73C:
	push	{lr}
	ldr	r3, [pc, #0xc]
	adds	r0, r0, r3
	ldr	r0, [r0]
	bl	func_080129F4
	pop	{r0}
	bx	r0
	.word	0x00001054
	.size func_0801D73C, .-func_0801D73C

@ ------------------------------------------------------------
@ func_0801D750  @ ROM 0x01D750  (392 bytes, 57 ins)
@   refs: 0x0801D7B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D750
	.type func_0801D750, %function
func_0801D750:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r4, r1
	ldr	r1, [r0]
	adds	r6, r1, #0
	adds	r6, #8
	ldr	r0, [r1, #8]
	cmp	r0, #1
	bne	.L0801D76C
	movs	r0, #0xa
	b	.L0801D8D2
	.word	0x00001038
.L0801D76C:
	subs	r0, #3
	cmp	r0, #1
	bhi	.L0801D776
	movs	r0, #0xb
	b	.L0801D8D2
.L0801D776:
	movs	r2, #0xfa
	lsls	r2, r2, #1
	adds	r0, r1, r2
	bl	func_0800C05C
	adds	r5, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	adds	r2, r0, #0
	adds	r1, r2, #0
	subs	r1, #0x34
	ldr	r0, [pc, #0x18]
	cmp	r1, r0
	bhi	.L0801D79A
	movs	r2, #2
.L0801D79A:
	cmp	r2, #0x2b
	bls	.L0801D7A0
	b	.L0801D8BA
.L0801D7A0:
	lsls	r0, r2, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x000001FF
	.word	0x0801D7B4
	.word	0x0801D864
	.word	0x0801D8B6
	.word	0x0801D864
	.word	0x0801D864
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D864
	.word	0x0801D864
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8B6
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D864
	.word	0x0801D864
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D864
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8B6
	.word	0x0801D8B6
	.word	0x0801D864
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D8BA
	.word	0x0801D864
	.word	0x06C07AB0
	.word	0x21FA08C0
	.word	0x18400609
	.word	0x280D0E00
	.word	0x2D00D82C
	.word	0x1C28D009
	.word	0xF96AF7EE
	.word	0x28000600
	.word	0x1C28D003
	.word	0xF968F7EE
	.word	0x1C30E021
	.word	0xF7F03008
	.word	0x2801FD37
	.word	0x2801D007
	.word	0x2802DD03
	.word	0x2803D005
	.word	0x2001D005
	.word	0x2002E013
	.word	0x2003E011
	.word	0x2004E00F
	.word	0x200CE00D
	.byte	0x0B
	.byte	0xE0
.L0801D8BA:
	ldrb	r0, [r6, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #3
	movs	r2, #0xfa
	lsls	r2, r2, #0x18
	adds	r0, r0, r2
	lsrs	r0, r0, #0x18
	cmp	r0, #0xd
	bhi	.L0801D8D0
	movs	r0, #0xd
	b	.L0801D8D2
.L0801D8D0:
	movs	r0, #0xe
.L0801D8D2:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0801D750, .-func_0801D750

@ ------------------------------------------------------------
@ func_0801D8D8  @ ROM 0x01D8D8  (16 bytes, 7 ins)  [Stan: func_0801DB44 @ 0801DB44]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D8D8
	.type func_0801D8D8, %function
func_0801D8D8:
	push	{lr}
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	bl	func_08014560
	pop	{r1}
	bx	r1
	.word	0x00001054
	.size func_0801D8D8, .-func_0801D8D8

@ ------------------------------------------------------------
@ func_0801D8EC  @ ROM 0x01D8EC  (188 bytes, 83 ins)  [Stan: func_0801DB58 @ 0801DB58]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D8EC
	.type func_0801D8EC, %function
func_0801D8EC:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	mov	r0, sp
	movs	r2, #0
	movs	r3, #0
	movs	r1, #0x80
	lsls	r1, r1, #1
	strh	r1, [r0]
	strh	r1, [r0, #2]
	strh	r3, [r0, #4]
	strb	r2, [r0, #6]
	strb	r2, [r0, #7]
	strb	r2, [r0, #8]
	ldr	r0, [r5]
	ldr	r1, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r2, r1, #0
	subs	r2, #0x34
	ldr	r0, [pc, #0x18]
	cmp	r2, r0
	bls	.L0801D922
	cmp	r1, #0x2b
	bne	.L0801D962
.L0801D922:
	cmp	r1, #0x2b
	beq	.L0801D944
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	ble	.L0801D940
	ldr	r0, [pc, #0xc]
	adds	r1, r1, r0
	b	.L0801D946
	.word	0x01FF0000
	.word	0x01330000
	.word	0xFECC0000
	.byte	0xFF
	.byte	0xFF
.L0801D940:
	adds	r1, r2, #0
	b	.L0801D946
.L0801D944:
	movs	r1, #9
.L0801D946:
	mov	r0, sp
	movs	r3, #4
	ldrsh	r2, [r0, r3]
	mov	r3, sp
	ldr	r0, [pc, #0x58]
	subs	r0, r0, r2
	adds	r1, #1
	muls	r0, r1, r0
	cmp	r0, #0
	bge	.L0801D95C
	adds	r0, #0xff
.L0801D95C:
	asrs	r0, r0, #8
	adds	r0, r2, r0
	strh	r0, [r3, #4]
.L0801D962:
	ldr	r1, [pc, #0x48]
	adds	r0, r5, r1
	ldr	r0, [r0]
	ldr	r3, [pc, #0x44]
	adds	r0, r0, r3
	bl	func_0800E4DC
	cmp	r0, #0x4f
	ble	.L0801D97E
	mov	r1, sp
	subs	r0, #0x4f
	strb	r0, [r1, #7]
	movs	r0, #3
	strb	r0, [r1, #8]
.L0801D97E:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldr	r4, [r0]
	ldr	r0, [r5]
	movs	r3, #0xa4
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r1, [r0]
	adds	r0, r5, #0
	bl	func_080D30C8
	adds	r2, r0, #0
	adds	r0, r4, #0
	movs	r1, #1
	mov	r3, sp
	bl	func_0801229C
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFFF600
	.word	0x00001038
	.word	0x00001BD8
	.word	0x00001054
	.size func_0801D8EC, .-func_0801D8EC

@ ------------------------------------------------------------
@ func_0801D9B8  @ ROM 0x01D9B8  (132 bytes, 58 ins)  [Stan: func_0801DC24 @ 0801DC24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801D9B8
	.type func_0801D9B8, %function
func_0801D9B8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x24]
	adds	r6, r5, r0
	ldr	r4, [r6]
	cmp	r4, #0
	beq	.L0801D9EC
	adds	r0, r4, #0
	adds	r0, #0x28
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x3c
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	b	.L0801DA34
	.word	0x10580000
	.byte	0x00
	.byte	0x00
.L0801D9EC:
	movs	r0, #0x40
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [r5]
	ldr	r1, [r0, #0x5c]
	adds	r0, r5, #0
	bl	func_080D30C8
	adds	r1, r0, #0
	movs	r0, #3
	str	r0, [sp]
	movs	r0, #0x1b
	str	r0, [sp, #4]
	add	r2, sp, #8
	movs	r0, #1
	strb	r0, [r2]
	adds	r0, r4, #0
	adds	r2, r7, #0
	adds	r3, r5, #0
	bl	func_080A4438
	adds	r5, r6, #0
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801DA32
	cmp	r1, #0
	beq	.L0801DA32
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801DA32:
	str	r4, [r5]
.L0801DA34:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0801D9B8, .-func_0801D9B8

@ ------------------------------------------------------------
@ func_0801DA3C  @ ROM 0x01DA3C  (38 bytes, 18 ins)  [Stan: func_0801DCA8 @ 0801DCA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DA3C
	.type func_0801DA3C, %function
func_0801DA3C:
	push	{r4, r5, lr}
	ldr	r1, [pc, #0x24]
	adds	r4, r0, r1
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801DA5A
	cmp	r1, #0
	beq	.L0801DA5A
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801DA5A:
	str	r5, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001058
	.size func_0801DA3C, .-func_0801DA3C

@ ------------------------------------------------------------
@ func_0801DA68  @ ROM 0x01DA68  (60 bytes, 27 ins)  [Stan: func_0801DCD4 @ 0801DCD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DA68
	.type func_0801DA68, %function
func_0801DA68:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	ldr	r0, [pc, #0x34]
	adds	r5, r4, r0
	ldr	r0, [r5]
	adds	r0, #0x54
	bl	func_0800B100
	adds	r6, r0, #0
	ldr	r0, [r5]
	bl	func_080113EC
	ldr	r1, [r4]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r1, r1, r0
	ldr	r0, [pc, #0x1c]
	str	r0, [sp]
	str	r6, [sp, #4]
	ldr	r3, [r1]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #1
	bl	func_080D30D0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x000003DB
	.size func_0801DA68, .-func_0801DA68

@ ------------------------------------------------------------
@ func_0801DAAC  @ ROM 0x01DAAC  (12 bytes, 5 ins)  [Stan: func_0801DD18 @ 0801DD18]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DAAC
	.type func_0801DAAC, %function
func_0801DAAC:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5B70
	pop	{r0}
	bx	r0
	.size func_0801DAAC, .-func_0801DAAC

@ ------------------------------------------------------------
@ func_0801DAB8  @ ROM 0x01DAB8  (12 bytes, 5 ins)  [Stan: func_0801DD24 @ 0801DD24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DAB8
	.type func_0801DAB8, %function
func_0801DAB8:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5BCC
	pop	{r0}
	bx	r0
	.size func_0801DAB8, .-func_0801DAB8

@ ------------------------------------------------------------
@ func_0801DAC4  @ ROM 0x01DAC4  (12 bytes, 5 ins)  [Stan: func_0801DD30 @ 0801DD30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DAC4
	.type func_0801DAC4, %function
func_0801DAC4:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5C28
	pop	{r0}
	bx	r0
	.word	0x6840B500
	.word	0xF8CAF088
	.word	0x4700BC01
	.word	0x6840B500
	.word	0xF8E6F088
	.word	0x4700BC01
	.word	0x6840B500
	.word	0xF902F088
	.word	0x4700BC01
	.word	0x6840B500
	.word	0xFFDCF087
	.word	0x4700BC01
	.word	0x6840B500
	.word	0xFFAAF087
	.word	0x4700BC01
	.size func_0801DAC4, .-func_0801DAC4

@ ------------------------------------------------------------
@ func_0801DB0C  @ ROM 0x01DB0C  (12 bytes, 5 ins)  [Stan: func_0801DD78 @ 0801DD78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DB0C
	.type func_0801DB0C, %function
func_0801DB0C:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5A54
	pop	{r0}
	bx	r0
	.word	0xB082B530
	.word	0x490F1C04
	.word	0x68001860
	.word	0x004921FA
	.word	0xF7EE1840
	.word	0x1C05FA97
	.word	0xF0886860
	.word	0x4668F901
	.word	0xF7EE1C29
	.word	0x1C20F823
	.word	0xFED4F7FF
	.word	0xF7F04668
	.word	0x1C01FA77
	.word	0x7001A801
	.word	0xF9F0F7F0
	.word	0xBC30B002
	.word	0x4708BC02
	.word	0x00001038
	.size func_0801DB0C, .-func_0801DB0C

@ ------------------------------------------------------------
@ func_0801DB60  @ ROM 0x01DB60  (36 bytes, 16 ins)  [Stan: func_0801DDCC @ 0801DDCC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DB60
	.type func_0801DB60, %function
func_0801DB60:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0809BFEC
	ldr	r0, [r4, #4]
	adds	r1, r5, #0
	bl	func_080AA288
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x000034D8
	.size func_0801DB60, .-func_0801DB60

@ ------------------------------------------------------------
@ func_0801DB8C  @ ROM 0x01DB8C  (36 bytes, 16 ins)  [Stan: func_0801DDF8 @ 0801DDF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DB8C
	.type func_0801DB8C, %function
func_0801DB8C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0809C008
	ldr	r0, [r4, #4]
	adds	r1, r5, #0
	bl	func_080AA288
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x000034D8
	.size func_0801DB8C, .-func_0801DB8C

@ ------------------------------------------------------------
@ func_0801DBB8  @ ROM 0x01DBB8  (12 bytes, 5 ins)  [Stan: func_0801DE24 @ 0801DE24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DBB8
	.type func_0801DBB8, %function
func_0801DBB8:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5DF0
	pop	{r0}
	bx	r0
	.word	0x6840B500
	.word	0xFB84F08C
	.word	0x4700BC01
	.size func_0801DBB8, .-func_0801DBB8

@ ------------------------------------------------------------
@ func_0801DBD0  @ ROM 0x01DBD0  (12 bytes, 5 ins)  [Stan: func_0801DE3C @ 0801DE3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DBD0
	.type func_0801DBD0, %function
func_0801DBD0:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080AA2F4
	pop	{r0}
	bx	r0
	.size func_0801DBD0, .-func_0801DBD0

@ ------------------------------------------------------------
@ func_0801DBDC  @ ROM 0x01DBDC  (12 bytes, 5 ins)  [Stan: func_0801DE48 @ 0801DE48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DBDC
	.type func_0801DBDC, %function
func_0801DBDC:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080AA314
	pop	{r0}
	bx	r0
	.word	0x4646B570
	.word	0xB082B440
	.word	0x46881C05
	.word	0x18684913
	.word	0x21FA6800
	.word	0x18400049
	.word	0xFA2CF7EE
	.word	0x68681C06
	.word	0xF8C4F088
	.word	0x1C20AC01
	.word	0xF7F04641
	.word	0x4668F98D
	.word	0x1C221C31
	.word	0xFFD8F7ED
	.word	0xF7FF1C28
	.word	0x4668FE63
	.word	0xFA06F7F0
	.word	0x46681C01
	.word	0x70013005
	.word	0xF97EF7F0
	.word	0xBC08B002
	.word	0xBC704698
	.word	0x4708BC02
	.word	0x00001038
	.size func_0801DBDC, .-func_0801DBDC

@ ------------------------------------------------------------
@ func_0801DC48  @ ROM 0x01DC48  (464 bytes, 219 ins)  [Stan: func_0801DEB4 @ 0801DEB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801DC48
	.type func_0801DC48, %function
func_0801DC48:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	mov	sl, r0
	adds	r7, r1, #0
	movs	r0, #0
	str	r0, [sp, #4]
	mov	r8, r0
	movs	r1, #0
	str	r1, [sp, #8]
	mov	ip, r1
	movs	r4, #0
	ldr	r0, [pc, #0xf4]
	add	r0, sl
	ldr	r0, [r0]
	ldr	r2, [pc, #0xf0]
	adds	r2, r0, r2
	str	r2, [sp, #0x18]
.L0801DC72:
	movs	r3, #0
	adds	r6, r4, #1
	mov	sb, r6
	movs	r5, #0x8c
	lsls	r5, r5, #1
	movs	r0, #0xac
	muls	r0, r4, r0
	ldr	r1, [sp, #0x18]
	adds	r2, r0, r1
	lsls	r0, r4, #4
	adds	r0, #0xb8
	str	r0, [sp, #0x1c]
.L0801DC8A:
	ldr	r1, [r2]
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x14
	bne	.L0801DCD0
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #5
	bne	.L0801DCD0
	movs	r6, #0
	ldrsh	r1, [r7, r6]
	subs	r1, r5, r1
	movs	r6, #2
	ldrsh	r0, [r7, r6]
	ldr	r6, [sp, #0x1c]
	subs	r0, r6, r0
	adds	r6, r1, #0
	muls	r6, r1, r6
	adds	r1, r6, #0
	adds	r6, r0, #0
	muls	r6, r0, r6
	adds	r0, r6, #0
	adds	r1, r1, r0
	adds	r0, r1, #0
	mov	r6, ip
	cmp	r6, #0
	beq	.L0801DCC6
	ldr	r6, [sp, #4]
	cmp	r1, r6
	bge	.L0801DCD0
.L0801DCC6:
	movs	r1, #1
	mov	ip, r1
	mov	r8, r3
	str	r4, [sp, #8]
	str	r0, [sp, #4]
.L0801DCD0:
	adds	r5, #0x10
	adds	r2, #4
	adds	r3, #1
	cmp	r3, #0x2a
	bls	.L0801DC8A
	movs	r1, #0x2b
	mov	r4, sb
	cmp	r4, #0x18
	bls	.L0801DC72
	mov	r2, ip
	cmp	r2, #0
	bne	.L0801DCEA
	b	.L0801DE06
.L0801DCEA:
	ldr	r0, [pc, #0x70]
	add	r0, sl
	ldr	r0, [r0]
	ldr	r3, [pc, #0x6c]
	adds	r0, r0, r3
	ldr	r6, [sp, #8]
	muls	r1, r6, r1
	mov	r7, r8
	adds	r4, r7, r1
	lsls	r1, r4, #2
	adds	r0, r0, r1
	bl	func_0800A3D0
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0, #0x14]
	mov	r0, sl
	bl	func_080D30C8
	cmp	r0, #2
	bne	.L0801DE02
	lsls	r0, r7, #1
	adds	r0, #0x22
	str	r0, [sp, #0xc]
	lsls	r0, r6, #1
	mov	r2, sl
	ldr	r2, [r2, #4]
	str	r2, [sp, #0x10]
	adds	r0, #0x14
	mov	sb, r0
	adds	r5, r4, #0
	subs	r5, #0x2b
	adds	r4, r6, #0
	subs	r4, #1
	movs	r3, #2
	str	r3, [sp, #0x14]
.L0801DD32:
	ldr	r0, [pc, #0x28]
	add	r0, sl
	ldr	r0, [r0]
	ldr	r6, [pc, #0x24]
	adds	r1, r0, r6
	movs	r0, #0
	mov	r7, r8
	cmp	r7, #0
	blt	.L0801DD52
	cmp	r4, #0
	blt	.L0801DD52
	cmp	r7, #0x2a
	bgt	.L0801DD52
	cmp	r4, #0x18
	bgt	.L0801DD52
	movs	r0, #1
.L0801DD52:
	cmp	r0, #0
	beq	.L0801DD64
	lsls	r0, r5, #2
	adds	r3, r1, r0
	b	.L0801DD66
	.word	0x00001038
	.word	0x000009DC
.L0801DD64:
	movs	r3, #0
.L0801DD66:
	adds	r6, r3, #0
	cmp	r6, #0
	beq	.L0801DDF0
	ldr	r0, [pc, #0x38]
	add	r0, sl
	ldr	r0, [r0]
	ldr	r1, [pc, #0x38]
	adds	r2, r0, r1
	adds	r3, r4, #0
	lsls	r0, r5, #2
	adds	r0, r0, r2
	mov	ip, r0
	adds	r0, r4, #1
	movs	r1, #0
	mov	r7, r8
	cmp	r7, #0
	blt	.L0801DD96
	cmp	r0, #0
	blt	.L0801DD96
	cmp	r7, #0x2a
	bgt	.L0801DD96
	cmp	r0, #0x18
	bgt	.L0801DD96
	movs	r1, #1
.L0801DD96:
	cmp	r1, #0
	beq	.L0801DDB0
	movs	r1, #0x2b
	muls	r0, r1, r0
	add	r0, r8
	lsls	r0, r0, #2
	adds	r1, r2, r0
	b	.L0801DDB2
	.word	0x10380000
	.word	0x09DC0000
	.byte	0x00
	.byte	0x00
.L0801DDB0:
	movs	r1, #0
.L0801DDB2:
	subs	r0, r3, #1
	movs	r3, #0
	mov	r7, r8
	cmp	r7, #0
	blt	.L0801DDCA
	cmp	r0, #0
	blt	.L0801DDCA
	cmp	r7, #0x2a
	bgt	.L0801DDCA
	cmp	r0, #0x18
	bgt	.L0801DDCA
	movs	r3, #1
.L0801DDCA:
	cmp	r3, #0
	beq	.L0801DDDA
	movs	r3, #0x2b
	muls	r0, r3, r0
	add	r0, r8
	lsls	r0, r0, #2
	adds	r2, r2, r0
	b	.L0801DDDC
.L0801DDDA:
	movs	r2, #0
.L0801DDDC:
	mov	r0, ip
	bl	func_0800AF3C
	str	r0, [sp]
	ldr	r0, [sp, #0x10]
	ldr	r1, [sp, #0xc]
	mov	r2, sb
	adds	r3, r6, #0
	bl	func_080AA108
.L0801DDF0:
	movs	r6, #2
	add	sb, r6
	adds	r5, #0x2b
	adds	r4, #1
	ldr	r7, [sp, #0x14]
	subs	r7, #1
	str	r7, [sp, #0x14]
	cmp	r7, #0
	bge	.L0801DD32
.L0801DE02:
	movs	r0, #1
	b	.L0801DE08
.L0801DE06:
	movs	r0, #0
.L0801DE08:
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB093B4E0
	.word	0xF0009010
	.word	0x2000FC3B
	.word	0x21009011
	.word	0x9A129112
	.word	0x9B104691
	.word	0x6C026818
	.word	0x99121C18
	.word	0xF944F0B5
	.word	0x2F001C07
	.word	0xE2BBD100
	.word	0x46822000
	.word	0x382B9812
	.word	0xD9002828
	.word	0x0080E0EA
	.word	0x18404901
	.word	0x46876800
	.word	0x0801DE68
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801E030
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801E030
	.word	0x0801E030
	.word	0x0801E030
	.word	0x0801E030
	.word	0x0801DF1E
	.word	0x0801DF0C
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x0801DF1E
	.word	0x4A139910
	.word	0x68001888
	.word	0x38036880
	.word	0xD8002801
	.word	0x88BAE08C
	.word	0x0080208D
	.word	0xD1004282
	.word	0x9B10E086
	.word	0x6828685D
	.word	0xD1154282
	.word	0xF0866868
	.word	0x8C05F8CB
	.word	0x98108C46
	.word	0x68606844
	.word	0xF8C4F086
	.word	0x6AE02200
	.word	0x9001A901
	.word	0x810D9202
	.word	0x6979814E
	.word	0xE011AC06
	.word	0x00001038
	.word	0xD11D2A02
	.word	0x9910AB01
	.word	0x18884A0C
	.word	0x21806800
	.word	0x90012258
	.word	0x90022000
	.word	0x815A8119
	.word	0xAC086979
	.word	0x68CA1C20
	.word	0xF0B51C39
	.word	0xA801F8A1
	.word	0xF08D1C21
	.word	0x0600FD8B
	.word	0xD04B2800
	.word	0x0000E04E
	.word	0x00001050
	.word	0x2000AB01
	.word	0x49294680
	.word	0x40021C08
	.word	0x4C288819
	.word	0x40081C20
	.word	0x80184310
	.word	0x22037859
	.word	0x40081C10
	.word	0x88597058
	.word	0x40081C20
	.word	0x78D88058
	.word	0x70DA4002
	.word	0x40048898
	.word	0x201E809C
	.word	0x1C289000
	.word	0x22031C19
	.word	0xF0872300
	.word	0x2201F897
	.word	0x9B109211
	.word	0x68406858
	.word	0xF86EF086
	.word	0x8C468C05
	.word	0x68449810
	.word	0xF0866860
	.word	0x6AE0F867
	.word	0x9001A901
	.word	0x92024642
	.word	0x814E810D
	.word	0xAC0A6979
	.word	0x68CA1C20
	.word	0xF0B51C39
	.word	0xA801F857
	.word	0xF08D1C21
	.word	0x0600FD41
	.word	0xD0012800
	.word	0x469A2301
	.word	0x28004650
	.word	0xE1C5D100
	.word	0x382B4648
	.word	0xD9002828
	.word	0x0080E1C0
	.word	0x18404903
	.word	0x46876800
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x0801E058
	.word	0x0801E0FC
	.word	0x0801E144
	.word	0x0801E3C4
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E170
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E280
	.word	0x0801E3C4
	.word	0x0801E3C4
	.word	0x0801E3C4
	.word	0x0801E3C4
	.word	0x0801E398
	.word	0x0801E3A6
	.word	0x0801E250
	.word	0x0801E250
	.word	0x0801E250
	.word	0x0801E250
	.word	0x0801E250
	.word	0x0801E250
	.word	0x0801E250
	.word	0x0801E250
	.word	0xD1002F00
	.word	0xA904E160
	.word	0x880A2302
	.word	0x1C204C0D
	.word	0x43184010
	.word	0x25F88008
	.word	0x2203784B
	.word	0x40181C10
	.word	0x70484328
	.word	0x884B2505
	.word	0x40181C20
	.word	0x80484328
	.word	0x400278C8
	.word	0x43022048
	.word	0x220170CA
	.word	0x40048888
	.word	0xE11C4314
	.word	0xFFFFFC00
	.word	0xD1002F00
	.word	0xA903E13C
	.word	0x880A2602
	.word	0x1C204C06
	.word	0x43304010
	.word	0x25C08008
	.word	0x2203784B
	.word	0x40181C10
	.word	0x70484328
	.word	0xE0F9250B
	.word	0xFFFFFC00
	.word	0xD1002F00
	.word	0x88B9E126
	.word	0xD0032911
	.word	0x0080208D
	.word	0xD1454281
	.word	0x3A2E464A
	.word	0x4B1F9910
	.word	0x680118C8
	.word	0x00C02082
	.word	0xA80C1809
	.word	0xFA9AF7EE
	.word	0x900D980C
	.word	0x2100A80D
	.word	0x23025E46
	.word	0x46905EC2
	.word	0x2311A903
	.word	0x4D16880A
	.word	0x40101C28
	.word	0x80084318
	.word	0x0C320436
	.word	0x4681203F
	.word	0x00924002
	.word	0x2303784C
	.word	0x40201C18
	.word	0x70484310
	.word	0x884A0DB6
	.word	0x40101C28
	.word	0x80484330
	.word	0x04124642
	.word	0x0C104690
	.word	0x4010464A
	.word	0x78CA0080
	.word	0x43034013
	.word	0x464370CB
	.word	0x88880D9B
	.word	0x431D4005
	.word	0xAD01808D
	.word	0xE0BB2401
	.word	0x00001038
	.word	0xFFFFFC00
	.word	0x2502A903
	.word	0x4C0D880A
	.word	0x40101C20
	.word	0x80084328
	.word	0x2303784A
	.word	0x40101C18
	.word	0x4310223C
	.word	0x884A7048
	.word	0x40101C20
	.word	0x80484328
	.word	0x400378C8
	.word	0x43032030
	.word	0x220870CB
	.word	0x40048888
	.word	0xE0964314
	.word	0xFFFFFC00
	.word	0xD1002F00
	.word	0x9910E0B6
	.word	0x6BC26808
	.word	0x46491C08
	.word	0xFF34F0B4
	.word	0x4B059A10
	.word	0x680018D0
	.word	0x00C92182
	.word	0x46491840
	.word	0xF7EE394C
	.word	0xE0A3FB8F
	.word	0x00001038
	.word	0xD1002F00
	.word	0x88B9E09E
	.word	0xD0032925
	.word	0x0080208D
	.word	0xD1554281
	.word	0x42522236
	.word	0x4692444A
	.word	0x49269B10
	.word	0x68011858
	.word	0x00D222BE
	.word	0xA80E1889
	.word	0xF7EE4652
	.word	0x980EFED1
	.word	0xA80F900F
	.word	0x5EC62300
	.word	0x5E812202
	.word	0xA9034688
	.word	0x880A2325
	.word	0x1C284D1C
	.word	0x43184010
	.word	0x04368008
	.word	0x233F0C32
	.word	0x401A4699
	.word	0x784C0092
	.word	0x1C182303
	.word	0x43104020
	.word	0x0DB67048
	.word	0x1C28884A
	.word	0x43304010
	.word	0x46408048
	.word	0x46800400
	.word	0x464A0C00
	.word	0x00804010
	.word	0x401378CA
	.word	0x70CB4303
	.word	0x0D9B4643
	.word	0x40058888
	.word	0x808D431D
	.word	0x08804650
	.word	0x20014682
	.word	0x40024652
	.word	0xAC014692
	.word	0x22061C20
	.word	0xFF0EF0B4
	.word	0x71A34653
	.word	0x0000E029
	.word	0x00001038
	.word	0xFFFFFC00
	.word	0x2602A903
	.word	0x4C13880A
	.word	0x40101C20
	.word	0x80084330
	.word	0x784B25E0
	.word	0x1C102203
	.word	0x43284018
	.word	0x25077048
	.word	0x1C20884B
	.word	0x43284018
	.word	0x78C88048
	.word	0x20104002
	.word	0x70CA4302
	.word	0x40048888
	.word	0x808C4334
	.word	0x2400AD01
	.word	0x22061C28
	.word	0xFEE2F0B4
	.word	0x1C3871AC
	.word	0xF013A901
	.word	0xE017FD8F
	.word	0xFFFFFC00
	.word	0x21021C38
	.word	0x23A822E0
	.word	0xFC34F001
	.word	0x9910E00E
	.word	0x6BC26808
	.word	0x46491C08
	.word	0xFE8CF0B4
	.word	0x4B149A10
	.word	0x680018D0
	.word	0x18404913
	.word	0xFCA4F7F0
	.word	0x32019A12
	.word	0x2A639212
	.word	0xE530DC00
	.word	0x2B009B11
	.word	0x9810D010
	.word	0x34B46804
	.word	0x1840490A
	.word	0x4A0A6801
	.word	0xA8011889
	.word	0xFA8CF7F0
	.word	0x98106823
	.word	0x2200A901
	.word	0xFE6CF0B4
	.word	0xBC38B013
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x00001038
	.word	0x00001BD8
	.size func_0801DC48, .-func_0801DC48

@ ------------------------------------------------------------
@ func_0801E410  @ ROM 0x01E410  (650 bytes, 108 ins)  [Stan: func_0801E67C @ 0801E67C]
@   refs: 0x0801E4A8, 0x0801E590, 0x080EFF64, 0x080EFF78, 0x080EFF90
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801E410
	.type func_0801E410, %function
func_0801E410:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #4]
	cmp	r0, #0x2a
	beq	.L0801E444
	cmp	r0, #0x2a
	bgt	.L0801E430
	cmp	r0, #0x29
	beq	.L0801E436
	b	.L0801E68A
.L0801E430:
	cmp	r0, #0x2b
	beq	.L0801E44C
	b	.L0801E68A
.L0801E436:
	ldr	r1, [pc, #8]
	str	r1, [sp, #0x14]
	movs	r1, #5
	b	.L0801E452
	.word	0xFF640000
	.byte	0x0E
	.byte	0x08
.L0801E444:
	ldr	r1, [pc, #0]
	b	.L0801E44E
	.word	0x080EFF78
.L0801E44C:
	ldr	r1, [pc, #0x50]
.L0801E44E:
	str	r1, [sp, #0x14]
	movs	r1, #6
.L0801E452:
	mov	sl, r1
	bl	func_080A40D0
	ldrh	r5, [r0, #0x20]
	ldrh	r6, [r0, #0x22]
	ldr	r4, [r7, #4]
	ldr	r0, [r4, #4]
	bl	func_080A40D0
	movs	r2, #0
	ldr	r0, [r4, #0x2c]
	mov	r1, sp
	str	r0, [sp]
	str	r2, [sp, #4]
	strh	r5, [r1, #8]
	strh	r6, [r1, #0xa]
	mov	r8, r2
.L0801E474:
	mov	r6, r8
	ldr	r0, [r7]
	ldr	r2, [r0, #0x40]
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_080D30CC
	adds	r5, r0, #0
	cmp	r5, #0
	bne	.L0801E48A
	b	.L0801E67E
.L0801E48A:
	movs	r0, #0
	mov	sb, r0
	mov	r0, r8
	subs	r0, #0x2b
	cmp	r0, #0x28
	bhi	.L0801E572
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	vmlal.u16	q0, d0, d14
	.word	0x0801E4A8
	.word	0x0801E54C
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E572
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x0801E54C
	.word	0x281D88A8
	.word	0x6969D10F
	.word	0x1C20AC03
	.word	0x1C2968CA
	.word	0xFDB6F0B4
	.word	0x1C214668
	.word	0xFAA0F08D
	.word	0x28000600
	.word	0x2101D001
	.byte	0x89
	.byte	0x46
.L0801E572:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0801E57A
	b	.L0801E67E
.L0801E57A:
	adds	r0, r6, #0
	subs	r0, #0x2b
	cmp	r0, #0x28
	bhi	.L0801E634
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0801E590
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E634
	.word	0x0801E65A
	.word	0x0801E65A
	.word	0x0801E65A
	.word	0x0801E65A
	.word	0x0801E65A
	.word	0x0801E65A
	.word	0x0801E65A
	.word	0x0801E65A
.L0801E634:
	cmp	r5, #0
	beq	.L0801E67E
	bl	func_080D099C
	mov	r1, sl
	bl	func_080D0706
	lsls	r0, r0, #2
	ldr	r1, [sp, #0x14]
	adds	r0, r1, r0
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	movs	r1, #2
	ldrsh	r3, [r0, r1]
	adds	r0, r5, #0
	movs	r1, #0x1d
	bl	func_0801FC0C
	b	.L0801E67E
	.word	0xD00F2D00
	.word	0x6BC26838
	.word	0x1C311C38
	.word	0xFD31F0B4
	.word	0x1878490C
	.word	0x21826800
	.word	0x184000C9
	.word	0x394C1C31
	.word	0xF98DF7EE
.L0801E67E:
	movs	r0, #1
	add	r8, r0
	mov	r1, r8
	cmp	r1, #0x63
	bgt	.L0801E68A
	b	.L0801E474
.L0801E68A:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.size func_0801E410, .-func_0801E410

@ ------------------------------------------------------------
@ func_0801E6A0  @ ROM 0x01E6A0  (394 bytes, 183 ins)  [Stan: func_0801E90C @ 0801E90C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801E6A0
	.type func_0801E6A0, %function
func_0801E6A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x40
	mov	r8, r0
	movs	r0, #0
	str	r0, [sp, #0x34]
	movs	r4, #0
.L0801E6B4:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r2, [r0, #0x40]
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r3, r0, #0
	adds	r4, #1
	mov	sl, r4
	cmp	r3, #0
	beq	.L0801E7AC
	ldrh	r0, [r3, #4]
	cmp	r0, #2
	bne	.L0801E7AC
	ldr	r1, [r3, #0x14]
	add	r0, sp, #4
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	add	r4, sp, #0xc
	adds	r6, r4, #0
	movs	r5, #0
	str	r5, [sp, #0x14]
	ldrh	r0, [r4]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x13
	subs	r0, #0x22
	asrs	r0, r0, #1
	str	r0, [sp, #0x18]
	add	r1, sp, #0x18
	add	r2, sp, #0x14
	cmp	r5, r0
	bge	.L0801E704
	adds	r2, r1, #0
.L0801E704:
	ldr	r2, [r2]
	mov	sb, r2
	movs	r1, #0x2a
	str	r1, [sp, #0x1c]
	movs	r2, #4
	ldrsh	r0, [r4, r2]
	subs	r0, #1
	asrs	r0, r0, #3
	subs	r0, #0x22
	asrs	r0, r0, #1
	str	r0, [sp, #0x20]
	add	r2, sp, #0x20
	add	r3, sp, #0x1c
	cmp	r1, r0
	ble	.L0801E724
	adds	r3, r2, #0
.L0801E724:
	ldr	r7, [r3]
	str	r5, [sp, #0x24]
	ldrh	r0, [r4, #2]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x13
	subs	r0, #0x16
	asrs	r0, r0, #1
	str	r0, [sp, #0x28]
	add	r1, sp, #0x28
	add	r2, sp, #0x24
	cmp	r5, r0
	bge	.L0801E73E
	adds	r2, r1, #0
.L0801E73E:
	ldr	r4, [r2]
	movs	r1, #0x18
	str	r1, [sp, #0x2c]
	movs	r2, #6
	ldrsh	r0, [r6, r2]
	subs	r0, #1
	asrs	r0, r0, #3
	subs	r0, #0x16
	asrs	r0, r0, #1
	str	r0, [sp, #0x30]
	add	r2, sp, #0x30
	add	r3, sp, #0x2c
	cmp	r1, r0
	ble	.L0801E75C
	adds	r3, r2, #0
.L0801E75C:
	ldr	r2, [r3]
	adds	r1, r4, #0
	cmp	r1, r2
	bgt	.L0801E7AC
	mov	r0, sb
	lsls	r3, r0, #2
.L0801E768:
	mov	r4, sb
	adds	r6, r1, #1
	cmp	r4, r7
	bgt	.L0801E7A6
	movs	r0, #0xac
	muls	r0, r1, r0
	adds	r5, r3, r0
.L0801E776:
	ldr	r0, [pc, #0x6c]
	add	r0, r8
	ldr	r0, [r0]
	ldr	r1, [pc, #0x68]
	adds	r0, r0, r1
	adds	r1, r0, r5
	ldr	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x1a
	cmp	r0, #0x15
	bne	.L0801E79E
	mov	r0, sp
	str	r2, [sp, #0x38]
	str	r3, [sp, #0x3c]
	bl	func_0800A4AC
	movs	r0, #1
	str	r0, [sp, #0x34]
	ldr	r3, [sp, #0x3c]
	ldr	r2, [sp, #0x38]
.L0801E79E:
	adds	r5, #4
	adds	r4, #1
	cmp	r4, r7
	ble	.L0801E776
.L0801E7A6:
	adds	r1, r6, #0
	cmp	r1, r2
	ble	.L0801E768
.L0801E7AC:
	mov	r4, sl
	cmp	r4, #0x63
	bgt	.L0801E7B4
	b	.L0801E6B4
.L0801E7B4:
	ldr	r1, [sp, #0x34]
	cmp	r1, #0
	beq	.L0801E81A
	mov	r2, r8
	ldr	r5, [r2, #4]
	ldr	r0, [r5]
	cmp	r0, #2
	bne	.L0801E7F4
	adds	r0, r5, #0
	adds	r0, #0x90
	ldr	r4, [r0]
	ldr	r0, [pc, #0x20]
	add	r0, r8
	ldr	r1, [r0]
	ldr	r0, [pc, #0x1c]
	add	r0, r8
	ldrb	r2, [r0]
	movs	r3, #0x1e
	subs	r3, r3, r2
	ldr	r4, [r4, #0x14]
	adds	r0, r5, #0
	bl	func_080D30D4
	b	.L0801E81A
	.word	0x00001038
	.word	0x000009DC
	.word	0x00001048
	.word	0x0000104C
.L0801E7F4:
	ldr	r0, [pc, #0x34]
	add	r0, r8
	ldr	r5, [r0]
	ldr	r0, [pc, #0x34]
	add	r0, r8
	ldr	r0, [r0]
	adds	r4, r0, #0
	adds	r4, #0x14
	adds	r0, #0x10
	bl	func_0800E304
	movs	r2, #0
	cmp	r0, #3
	bne	.L0801E812
	movs	r2, #1
.L0801E812:
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_08016F8C
.L0801E81A:
	add	sp, #0x40
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001050
	.word	0x00001038
	.size func_0801E6A0, .-func_0801E6A0

@ ------------------------------------------------------------
@ func_0801E834  @ ROM 0x01E834  (844 bytes, 400 ins)  [Stan: func_0801EAA0 @ 0801EAA0]
@   refs: 0x080EFFA8, 0x080EFFD0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801E834
	.type func_0801E834, %function
func_0801E834:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x104]
	add	sp, r4
	adds	r7, r0, #0
	str	r1, [sp, #0x330]
	ldr	r1, [pc, #0x100]
	adds	r0, r7, r1
	ldr	r0, [r0]
	adds	r0, #0x12
	str	r0, [sp, #0x334]
	ldr	r3, [pc, #0xf8]
	adds	r0, r7, r3
	ldrb	r0, [r0]
	str	r0, [sp, #0x338]
	cmp	r0, #0
	beq	.L0801E86C
	ldr	r0, [r7]
	movs	r4, #0x94
	lsls	r4, r4, #1
	adds	r0, r0, r4
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_080D30C8
.L0801E86C:
	adds	r5, r7, #0
	adds	r5, #8
	str	r5, [sp, #0x33c]
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r0, r7, r0
	str	r0, [sp, #0x340]
	adds	r4, r5, #0
	adds	r6, r4, #0
	movs	r3, #0xca
	lsls	r3, r3, #2
	add	r3, sp, r3
	mov	r8, r3
	cmp	r6, r0
	beq	.L0801E8A2
.L0801E88A:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L0801E89A
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x14]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801E89A:
	adds	r4, #4
	ldr	r0, [sp, #0x340]
	cmp	r4, r0
	bne	.L0801E88A
.L0801E8A2:
	movs	r0, #0
	str	r0, [sp]
	movs	r3, #0
	adds	r4, r6, #0
	ldr	r2, [pc, #0xa4]
.L0801E8AC:
	ldr	r0, [r2]
	lsls	r0, r0, #2
	adds	r0, r4, r0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0801E8D0
	ldr	r0, [sp]
	cmp	r0, #0x63
	bhi	.L0801E8D0
	lsls	r0, r0, #2
	adds	r0, #4
	add	r0, sp, r0
	cmp	r0, #0
	beq	.L0801E8CA
	str	r1, [r0]
.L0801E8CA:
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
.L0801E8D0:
	adds	r2, #4
	adds	r3, #1
	cmp	r3, #9
	bls	.L0801E8AC
	ldr	r0, [sp]
	lsls	r0, r0, #2
	adds	r0, #4
	add	r0, sp, r0
	mov	sb, r0
	movs	r2, #0xca
	lsls	r2, r2, #1
	mov	r3, sp
	adds	r1, r3, r2
	movs	r0, #0
	str	r0, [r1]
	movs	r5, #0
	ldr	r4, [pc, #0x60]
.L0801E8F2:
	ldr	r0, [r4]
	lsls	r0, r0, #2
	adds	r0, r6, r0
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L0801E91A
	mov	r0, sp
	adds	r1, r0, r2
	ldr	r0, [r1]
	cmp	r0, #0x63
	bhi	.L0801E91A
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0801E914
	str	r3, [r0]
.L0801E914:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0801E91A:
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #0x23
	bls	.L0801E8F2
	add	r1, sp, #0x194
	ldr	r0, [r1]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r1, r1, r0
	str	r1, [sp, #0x344]
	movs	r1, #0
	add	r0, sp, #0x328
	str	r1, [r0]
	mov	r3, r8
	strb	r1, [r3, #4]
	movs	r4, #0x82
	lsls	r4, r4, #5
	adds	r6, r7, r4
	movs	r5, #3
	mov	sl, r5
	b	.L0801E976
	.word	0xFFFFFCB0
	.word	0x00001038
	.word	0x0000103C
	.word	0x080EFFA8
	.word	0x080EFFD0
.L0801E958:
	movs	r0, #0
	mov	r1, r8
	strb	r0, [r1, #4]
	b	.L0801E976
.L0801E960:
	add	r4, sp, #4
	cmp	r4, sb
	beq	.L0801E976
.L0801E966:
	ldm	r4!, {r0}
	ldr	r1, [r0, #0x14]
	ldr	r2, [r1, #0x18]
	mov	r1, r8
	bl	func_080D30CC
	cmp	r4, sb
	bne	.L0801E966
.L0801E976:
	ldrb	r0, [r6, #4]
	adds	r0, #1
	cmp	r0, #0x19
	bhs	.L0801E984
	strb	r0, [r6, #4]
	movs	r0, #0
	b	.L0801EA9A
.L0801E984:
	movs	r0, #0
	strb	r0, [r6, #4]
	ldr	r4, [r6]
	ldr	r1, [r4]
	lsls	r1, r1, #5
	lsrs	r1, r1, #0x1a
	adds	r1, #1
	movs	r2, #0x3f
	ands	r2, r1
	lsls	r2, r2, #5
	ldrh	r3, [r4, #2]
	ldr	r5, [pc, #0x1e4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r4, #2]
	movs	r0, #0x3f
	ands	r1, r0
	cmp	r1, #0x3b
	bls	.L0801EA98
	ldr	r1, [r6]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldr	r3, [r6]
	ldr	r1, [r3]
	lsls	r1, r1, #0xb
	lsrs	r1, r1, #0x1b
	adds	r1, #1
	movs	r4, #0x1f
	mov	ip, r4
	mov	r5, ip
	ands	r1, r5
	ldrb	r2, [r3, #2]
	movs	r4, #0x20
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3, #2]
	cmp	r1, #0x17
	bls	.L0801EA98
	ldr	r1, [r6]
	ldrb	r2, [r1, #2]
	adds	r0, r4, #0
	ands	r0, r2
	strb	r0, [r1, #2]
	ldr	r3, [r6]
	ldrb	r2, [r3, #1]
	lsls	r0, r2, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	cmp	r0, #0x1e
	bne	.L0801EA2A
	lsls	r0, r2, #0x1e
	lsrs	r0, r0, #0x1e
	mov	r1, sl
	ands	r0, r1
	movs	r1, #4
	rsbs	r1, r1, #0
	add	r4, sp, #0x348
	ldrb	r4, [r4]
	ands	r1, r4
	orrs	r1, r0
	adds	r0, #1
	mov	r5, sl
	ands	r0, r5
	movs	r4, #4
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	add	r5, sp, #0x348
	strb	r1, [r5]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	mov	r0, sl
	ands	r1, r0
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3, #1]
	movs	r0, #0
.L0801EA2A:
	mov	r1, ip
	ands	r0, r1
	lsls	r2, r0, #2
	ldrb	r1, [r3, #1]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #1]
	add	r3, sp, #0x34c
	ldrb	r0, [r3]
	movs	r3, #4
	rsbs	r3, r3, #0
	ands	r0, r3
	movs	r4, #0x7d
	rsbs	r4, r4, #0
	ands	r0, r4
	add	r5, sp, #0x34c
	strb	r0, [r5]
	ldr	r2, [r6]
	movs	r3, #0
	ldrb	r1, [r2, #1]
	movs	r0, #0x7f
	ands	r0, r1
	cmp	r0, #0
	bne	.L0801EA60
	movs	r3, #1
.L0801EA60:
	cmp	r3, #0
	beq	.L0801EA98
	adds	r4, r2, #0
	ldrb	r3, [r4]
	lsls	r0, r3, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r2, r0, #1
	cmp	r2, #6
	bls	.L0801EA86
	movs	r2, #0
	lsrs	r1, r3, #3
	cmp	r1, #0x1c
	bhi	.L0801EA86
	adds	r1, #1
	lsls	r1, r1, #3
	movs	r0, #7
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r4]
.L0801EA86:
	movs	r0, #7
	ands	r2, r0
	ldrb	r0, [r4]
	movs	r3, #8
	rsbs	r3, r3, #0
	adds	r1, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
.L0801EA98:
	movs	r0, #1
.L0801EA9A:
	cmp	r0, #0
	bne	.L0801EAA0
	b	.L0801E960
.L0801EAA0:
	movs	r0, #1
	mov	r4, r8
	strb	r0, [r4, #4]
	add	r4, sp, #0x198
	ldr	r5, [sp, #0x344]
	cmp	r4, r5
	beq	.L0801EAC0
.L0801EAAE:
	ldm	r4!, {r0}
	ldr	r1, [r0, #0x14]
	ldr	r2, [r1, #0x18]
	mov	r1, r8
	bl	func_080D30CC
	ldr	r0, [sp, #0x344]
	cmp	r4, r0
	bne	.L0801EAAE
.L0801EAC0:
	ldr	r1, [sp, #0x330]
	ldrh	r2, [r1]
	ldr	r0, [pc, #0xbc]
	ldr	r4, [sp, #0x334]
	ldrh	r3, [r4]
	adds	r1, r0, #0
	ands	r1, r2
	ands	r0, r3
	cmp	r1, r0
	beq	.L0801EAD6
	b	.L0801E958
.L0801EAD6:
	ldr	r4, [sp, #0x33c]
	ldr	r5, [sp, #0x340]
	cmp	r4, r5
	beq	.L0801EAF6
.L0801EADE:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L0801EAEE
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x10]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801EAEE:
	adds	r4, #4
	ldr	r0, [sp, #0x340]
	cmp	r4, r0
	bne	.L0801EADE
.L0801EAF6:
	ldr	r1, [sp, #0x338]
	cmp	r1, #0
	beq	.L0801EB0C
	ldr	r0, [r7]
	movs	r3, #0x92
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_080D30C8
.L0801EB0C:
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #4]
	bl	func_080A40D0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0801EB36
	movs	r4, #0x82
	lsls	r4, r4, #5
	adds	r0, r7, r4
	ldr	r0, [r0]
	ldr	r2, [r0]
	lsls	r1, r2, #0xb
	lsrs	r1, r1, #0x1b
	lsls	r2, r2, #5
	lsrs	r2, r2, #0x1a
	adds	r0, r7, #0
	movs	r3, #0
	bl	func_08019ED0
.L0801EB36:
	ldr	r0, [r7, #8]
	ldr	r1, [r0, #0x14]
	adds	r1, #0xa4
	ldr	r1, [r1]
	bl	func_080D30C8
	ldr	r5, [pc, #0x44]
	adds	r0, r7, r5
	ldr	r0, [r0]
	bl	func_08016560
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801EB6C
	ldr	r1, [pc, #0x38]
	adds	r0, r7, r1
	ldr	r0, [r0]
	ldr	r3, [pc, #0x34]
	adds	r0, r0, r3
	bl	func_0809C02C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801EB6C
	adds	r0, r7, #0
	bl	func_0801D8EC
.L0801EB6C:
	movs	r3, #0xd4
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFF81F
	.word	0x000007FF
	.word	0x00001054
	.word	0x00001038
	.word	0x0000214C
	.size func_0801E834, .-func_0801E834

@ ------------------------------------------------------------
@ func_0801EB94  @ ROM 0x01EB94  (840 bytes, 363 ins)  [Stan: func_0801EE00 @ 0801EE00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801EB94
	.type func_0801EB94, %function
func_0801EB94:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	mov	sl, r0
	mov	sb, r1
	adds	r7, r2, #0
	ldr	r1, [r0]
	mov	r0, sb
	ldrh	r2, [r0]
	lsls	r2, r2, #0x16
	lsrs	r2, r2, #0x16
	add	r0, sp, #0xc
	ldr	r3, [r1, #0x34]
	mov	r1, sl
	bl	func_080D30D0
	mov	r1, sb
	ldrb	r0, [r1, #1]
	lsrs	r0, r0, #2
	ldrh	r1, [r1, #2]
	ldr	r3, [pc, #0x90]
	ands	r1, r3
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	mov	r2, sb
	ldrb	r0, [r2, #3]
	lsrs	r0, r0, #2
	ldrh	r2, [r2, #4]
	ands	r2, r3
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
	str	r0, [sp, #0x2c]
	movs	r3, #0
	str	r3, [sp, #0x30]
	movs	r6, #1
	mov	r4, sp
	adds	r4, #0x28
	str	r4, [sp, #0x38]
	mov	r0, sp
	adds	r0, #8
	str	r0, [sp, #0x34]
	ldr	r1, [sp, #0x2c]
	cmp	r1, #0
	beq	.L0801EC0A
	b	.L0801ED3C
.L0801EC0A:
	mov	r2, sl
	ldr	r0, [r2]
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r1, [r0]
	mov	r0, sl
	bl	func_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0801EC36
.L0801EC24:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801EC58
	adds	r4, #4
	cmp	r4, r5
	bne	.L0801EC24
.L0801EC36:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0801EC3A:
	movs	r1, #0x6d
	bl	func_08008B74
	mov	r0, sb
	bl	func_080A3FE0
	cmp	r0, #2
	beq	.L0801ED0C
	cmp	r0, #2
	bgt	.L0801EC5C
	cmp	r0, #0
	beq	.L0801ED18
	b	.L0801ED3C
	.word	0x000003FF
.L0801EC58:
	ldr	r0, [r4]
	b	.L0801EC3A
.L0801EC5C:
	cmp	r0, #4
	beq	.L0801EC66
	cmp	r0, #6
	beq	.L0801EC94
	b	.L0801ED3C
.L0801EC66:
	adds	r0, r7, #0
	bl	func_0800F07C
	cmp	r0, #0
	bne	.L0801ED3C
	add	r0, sp, #0xc
	adds	r1, r7, #0
	bl	func_0800F084
	add	r0, sp, #0xc
	bl	func_0800DC94
	cmp	r0, #0xa0
	bne	.L0801ED3C
	ldr	r0, [pc, #0xc]
	add	r0, sl
	ldr	r0, [r0]
	bl	func_08011438
	b	.L0801ED3C
	.word	0x10380000
	.byte	0x00
	.byte	0x00
.L0801EC94:
	movs	r5, #0
	adds	r0, r7, #0
	bl	func_0800F07C
	cmp	r0, #0
	bne	.L0801ECC8
	add	r0, sp, #0xc
	adds	r1, r7, #0
	bl	func_0800F084
	add	r0, sp, #0xc
	bl	func_0800DC94
	cmp	r0, #0xe
	ble	.L0801ECC8
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DC94
	cmp	r0, #0x14
	bgt	.L0801ECC8
	movs	r5, #1
.L0801ECC8:
	cmp	r5, #0
	beq	.L0801ED3C
	mov	r4, sl
	ldr	r6, [r4, #8]
	ldr	r0, [r6, #0x14]
	mov	r8, r0
	add	r5, sp, #0x14
	add	r4, sp, #0x18
	adds	r0, r4, #0
	movs	r1, #0x15
	bl	func_0800DC88
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x19
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x1a
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	bl	func_0800EFE4
	mov	r1, r8
	ldr	r3, [r1, #0x5c]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_080D30D0
	b	.L0801ED3A
.L0801ED0C:
	ldr	r2, [pc, #4]
	str	r2, [sp, #0x30]
	b	.L0801ED3A
	.word	0x023B0000
	.byte	0x00
	.byte	0x00
.L0801ED18:
	adds	r0, r7, #0
	bl	func_0800F07C
	cmp	r0, #0
	bne	.L0801ED3C
	add	r0, sp, #0xc
	adds	r1, r7, #0
	bl	func_0800F084
	add	r0, sp, #0xc
	bl	func_0800DC94
	cmp	r0, #2
	bne	.L0801ED3C
	movs	r3, #0x8f
	lsls	r3, r3, #2
	str	r3, [sp, #0x30]
.L0801ED3A:
	movs	r6, #0
.L0801ED3C:
	ldr	r4, [sp, #0x30]
	cmp	r4, #0
	beq	.L0801ED5C
	mov	r1, sl
	ldr	r0, [r1]
	movs	r2, #0xa0
	lsls	r2, r2, #1
	adds	r0, r0, r2
	add	r1, sp, #0x1c
	movs	r2, #0
	str	r4, [sp, #0x1c]
	str	r2, [r1, #4]
	ldr	r3, [r0]
	mov	r0, sl
	bl	func_080D30D0
.L0801ED5C:
	cmp	r6, #0
	beq	.L0801ED74
	ldr	r0, [pc, #0x3c]
	add	r0, sl
	ldr	r2, [r0]
	ldr	r3, [pc, #0x3c]
	adds	r0, r2, r3
	ldr	r4, [pc, #0x3c]
	adds	r2, r2, r4
	mov	r1, sb
	bl	func_080A0EBC
.L0801ED74:
	adds	r0, r7, #0
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801EDDE
	adds	r0, r7, #0
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L0801ED8E
	cmp	r0, #1
	beq	.L0801EDAC
.L0801ED8E:
	add	r0, sp, #0xc
	adds	r1, r7, #0
	bl	func_0800F084
	add	r0, sp, #0xc
	bl	func_0800DCC0
	b	.L0801EDC6
	.word	0x10380000
	.word	0x1CD40000
	.word	0x214C0000
	.byte	0x00
	.byte	0x00
.L0801EDAC:
	adds	r0, r7, #0
	bl	func_0800F0C8
	add	r4, sp, #0x24
	strb	r0, [r4]
	adds	r0, r4, #0
	bl	func_0800DF34
	cmp	r0, #0x1b
	beq	.L0801EDCC
	adds	r0, r4, #0
	bl	func_0800DF64
.L0801EDC6:
	lsls	r0, r0, #0x10
	lsrs	r5, r0, #0x10
	b	.L0801EDE2
.L0801EDCC:
	mov	r1, sb
	ldrh	r0, [r1]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	movs	r5, #3
	cmp	r0, #8
	bgt	.L0801EDE2
	movs	r5, #4
	b	.L0801EDE2
.L0801EDDE:
	movs	r5, #0xb0
	lsls	r5, r5, #1
.L0801EDE2:
	mov	r2, sb
	ldrb	r0, [r2, #1]
	lsrs	r0, r0, #2
	ldrh	r2, [r2, #2]
	ldr	r3, [pc, #0xa0]
	ands	r2, r3
	lsls	r2, r2, #6
	orrs	r2, r0
	mov	r4, sb
	ldrb	r1, [r4, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r4, #4]
	ands	r0, r3
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	add	r1, sp, #0x28
	strh	r2, [r1]
	ldr	r1, [sp, #0x38]
	strh	r0, [r1, #2]
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [r0, #0x64]
	mov	r0, sl
	bl	func_080D30C8
	ldr	r4, [pc, #0x74]
	add	r4, sl
	adds	r6, r0, #0
	adds	r7, r5, #0
	ldr	r0, [sp, #0x28]
	str	r0, [r4, #4]
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801EE3C
	cmp	r1, #0
	beq	.L0801EE3C
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801EE3C:
	str	r5, [r4]
	add	r3, sp, #0x2c
	ldrb	r3, [r3]
	strb	r3, [r4, #8]
	ldr	r5, [sp, #0x2c]
	cmp	r5, #0
	beq	.L0801EE94
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	movs	r1, #0
	ldr	r2, [sp, #0x34]
	strb	r1, [r2]
	adds	r1, r6, #0
	adds	r2, r7, #0
	mov	r3, sl
	bl	func_080A4438
	adds	r5, r0, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801EE80
	cmp	r1, #0
	beq	.L0801EE80
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801EE80:
	str	r5, [r4]
	movs	r1, #0
	movs	r0, #0x10
	strb	r0, [r4, #9]
	strb	r1, [r4, #0xa]
	b	.L0801EECC
	.word	0x000003FF
	.word	0x0000102C
.L0801EE94:
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	ldr	r3, [sp, #0x34]
	strb	r5, [r3]
	adds	r1, r6, #0
	ldr	r2, [pc, #0x30]
	mov	r3, sl
	bl	func_080A4438
	adds	r5, r0, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801EEC8
	cmp	r1, #0
	beq	.L0801EEC8
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801EEC8:
	str	r5, [r4]
	movs	r0, #0
.L0801EECC:
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000001A9
	.size func_0801EB94, .-func_0801EB94

@ ------------------------------------------------------------
@ func_0801EEE0  @ ROM 0x01EEE0  (390 bytes, 40 ins)  [Stan: func_0801F14C @ 0801F14C]
@   refs: 0x0801EF34
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801EEE0
	.type func_0801EEE0, %function
func_0801EEE0:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	movs	r0, #0x83
	lsls	r0, r0, #5
	adds	r1, r6, r0
	movs	r0, #0
	strb	r0, [r1]
	ldr	r1, [pc, #0x38]
	adds	r4, r6, r1
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801EF0C
	cmp	r1, #0
	beq	.L0801EF0C
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801EF0C:
	str	r5, [r4]
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080D30C8
	subs	r0, #0xa
	cmp	r0, #0x1d
	bls	.L0801EF20
	b	.L0801F05E
.L0801EF20:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000105C
	.word	0x0801EF34
	.word	0x0801F000
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801EFDC
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F000
	.word	0x0801F05E
	.word	0x0801EFAC
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801F05E
	.word	0x0801EFEC
	.word	0x1834480A
	.word	0x21FA6820
	.word	0x18400049
	.word	0xFF9CF7EC
	.word	0xD14E2802
	.word	0x21FA6820
	.word	0x18400049
	.word	0xFFECF7EC
	.word	0x0E000600
	.word	0x43014241
	.word	0xE01D0FCD
	.word	0x00001038
	.word	0x18704902
	.word	0x78C06800
	.word	0xE01509C5
	.word	0x00001038
	.word	0x18704903
	.word	0x79006800
	.word	0x0FC507C0
	.word	0x0000E00C
	.word	0x00001038
	.word	0x18704919
	.word	0x30106800
	.word	0xF97CF7EF
	.word	0x28032500
	.word	0x2501D100
	.word	0xF7E12040
	.word	0x1C04FADD
	.word	0x6E016830
	.word	0xF0B41C30
	.word	0x1C01F851
	.word	0x90002002
	.word	0x9001201B
	.word	0x2000AA02
	.word	0x1C207010
	.word	0x1C331C2A
	.word	0xF9FCF085
	.word	0x1875490A
	.word	0x68291C04
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826A48
	.word	0x21031C08
	.word	0xF838F0B4
	.byte	0x2C
	.byte	0x60
.L0801F05E:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x0000105C
	.size func_0801EEE0, .-func_0801EEE0

@ ------------------------------------------------------------
@ func_0801F070  @ ROM 0x01F070  (258 bytes, 109 ins)  [Stan: func_0801F2DC @ 0801F2DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F070
	.type func_0801F070, %function
func_0801F070:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	cmp	r0, #0x23
	bne	.L0801F14C
	ldr	r1, [pc, #0x2c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	ldrb	r0, [r0, #0x12]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #3
	bls	.L0801F104
	cmp	r0, #8
	bhi	.L0801F0BC
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x18]
	adds	r1, r4, r2
	movs	r2, #5
	str	r2, [sp]
	movs	r2, #0x1b
	str	r2, [sp, #4]
	add	r3, sp, #8
	movs	r2, #0
	strb	r2, [r3]
	movs	r2, #0
	b	.L0801F11E
	.word	0x00001038
	.word	0x00000FF4
.L0801F0BC:
	cmp	r0, #0xf
	bhi	.L0801F0E0
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x14]
	adds	r1, r4, r2
	movs	r2, #5
	str	r2, [sp]
	movs	r2, #0x1b
	str	r2, [sp, #4]
	add	r3, sp, #8
	movs	r2, #0
	strb	r2, [r3]
	movs	r2, #1
	b	.L0801F11E
	.word	0x00000FF4
.L0801F0E0:
	cmp	r0, #0x12
	bhi	.L0801F104
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x14]
	adds	r1, r4, r2
	movs	r2, #5
	str	r2, [sp]
	movs	r2, #0x1b
	str	r2, [sp, #4]
	add	r3, sp, #8
	movs	r2, #0
	strb	r2, [r3]
	movs	r2, #2
	b	.L0801F11E
	.word	0x00000FF4
.L0801F104:
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x38]
	adds	r1, r4, r2
	movs	r2, #5
	str	r2, [sp]
	movs	r2, #0x1b
	str	r2, [sp, #4]
	add	r3, sp, #8
	movs	r2, #0
	strb	r2, [r3]
	movs	r2, #3
.L0801F11E:
	adds	r3, r4, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x20]
	adds	r5, r4, r1
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801F140
	cmp	r1, #0
	beq	.L0801F140
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F140:
	str	r4, [r5]
	b	.L0801F16A
	.word	0x00000FF4
	.word	0x00001064
.L0801F14C:
	ldr	r2, [pc, #0x24]
	adds	r4, r4, r2
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801F168
	cmp	r1, #0
	beq	.L0801F168
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F168:
	str	r5, [r4]
.L0801F16A:
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001064
	.size func_0801F070, .-func_0801F070

@ ------------------------------------------------------------
@ func_0801F178  @ ROM 0x01F178  (304 bytes, 131 ins)  [Stan: func_0801F3E4 @ 0801F3E4]
@   refs: 0x080E546C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F178
	.type func_0801F178, %function
func_0801F178:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x40
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080D30C8
	cmp	r0, #0x1d
	bne	.L0801F27C
	ldr	r1, [pc, #0x88]
	adds	r0, r6, r1
	ldr	r0, [r0]
	movs	r2, #0xfa
	lsls	r2, r2, #1
	adds	r0, r0, r2
	bl	func_0800BF84
	adds	r1, r0, #0
	cmp	r1, #0x5f
	beq	.L0801F29A
	add	r4, sp, #0x34
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
	lsls	r0, r0, #0x10
	lsrs	r7, r0, #0x10
	ldr	r3, [pc, #0x64]
	adds	r3, r3, r6
	mov	sb, r3
	ldr	r4, [r3]
	cmp	r4, #0
	beq	.L0801F224
	ldr	r0, [r6]
	ldr	r1, [r0, #0x64]
	adds	r0, r6, #0
	bl	func_080D30C8
	adds	r1, r0, #0
	add	r0, sp, #0x20
	adds	r2, r7, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x20
	ldr	r1, [sp, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r4, #0
	adds	r1, #0x28
	mov	r0, sp
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r5}
	stm	r1!, {r2, r5}
	adds	r1, r4, #0
	adds	r1, #0x48
	movs	r0, #1
	strb	r0, [r1]
	b	.L0801F29A
	.word	0x00001038
	.word	0x00001068
.L0801F224:
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r5, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0, #0x64]
	adds	r0, r6, #0
	bl	func_080D30C8
	adds	r4, r0, #0
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_080A4178
	ldr	r0, [pc, #0x30]
	str	r0, [r5, #0x24]
	movs	r3, #0x28
	adds	r3, r3, r5
	mov	r8, r3
	ldr	r6, [r4]
	add	r0, sp, #0x38
	ldr	r3, [r6, #0xc]
	adds	r1, r4, #0
	adds	r2, r7, #0
	bl	func_080D30D0
	ldr	r0, [sp, #0x38]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r6, #0x10]
	adds	r1, r4, #0
	bl	func_080D30D0
	adds	r1, r5, #0
	adds	r1, #0x48
	movs	r0, #1
	strb	r0, [r1]
	mov	r4, sb
	b	.L0801F282
	.word	0x546C0000
	.byte	0x0E
	.byte	0x08
.L0801F27C:
	ldr	r5, [pc, #0x28]
	adds	r4, r6, r5
	movs	r5, #0
.L0801F282:
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801F298
	cmp	r1, #0
	beq	.L0801F298
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F298:
	str	r5, [r4]
.L0801F29A:
	add	sp, #0x40
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001068
	.size func_0801F178, .-func_0801F178

@ ------------------------------------------------------------
@ func_0801F2AC  @ ROM 0x01F2AC  (208 bytes, 93 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F2AC
	.type func_0801F2AC, %function
func_0801F2AC:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0x1d
	beq	.L0801F2C8
	cmp	r4, #0x1d
	bgt	.L0801F2C2
	cmp	r4, #0x12
	beq	.L0801F2F0
	b	.L0801F374
.L0801F2C2:
	cmp	r4, #0x27
	beq	.L0801F304
	b	.L0801F374
.L0801F2C8:
	ldr	r0, [pc, #0x20]
	adds	r5, r6, r0
	ldr	r0, [r5]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BFA4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801F312
	ldr	r0, [r5]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C23C
	b	.L0801F312
	.word	0x00001038
.L0801F2F0:
	ldr	r1, [pc, #0xc]
	adds	r0, r6, r1
	ldr	r2, [r0]
	ldrb	r0, [r2, #3]
	movs	r1, #0x80
	orrs	r0, r1
	strb	r0, [r2, #3]
	b	.L0801F312
	.word	0x00001038
.L0801F304:
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	ldr	r2, [r0]
	ldrb	r0, [r2, #4]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r2, #4]
.L0801F312:
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080D30C8
	cmp	r0, r4
	bne	.L0801F374
	movs	r0, #0x83
	lsls	r0, r0, #5
	adds	r1, r6, r0
	movs	r5, #0
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #0x40
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0, #0x60]
	adds	r0, r6, #0
	bl	func_080D30C8
	adds	r1, r0, #0
	movs	r0, #2
	str	r0, [sp]
	movs	r0, #0x1b
	str	r0, [sp, #4]
	add	r0, sp, #8
	strb	r5, [r0]
	adds	r0, r4, #0
	movs	r2, #2
	adds	r3, r6, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x28]
	adds	r5, r6, r1
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801F372
	cmp	r1, #0
	beq	.L0801F372
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F372:
	str	r4, [r5]
.L0801F374:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x0000105C
	.size func_0801F2AC, .-func_0801F2AC

@ ------------------------------------------------------------
@ func_0801F384  @ ROM 0x01F384  (32 bytes, 14 ins)  [Stan: func_0801F5F0 @ 0801F5F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F384
	.type func_0801F384, %function
func_0801F384:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r2, [pc, #0x18]
	adds	r0, r4, r2
	ldr	r0, [r0]
	movs	r2, #0xfa
	lsls	r2, r2, #1
	adds	r0, r0, r2
	bl	func_0800C180
	adds	r0, r4, #0
	bl	func_0801F178
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.size func_0801F384, .-func_0801F384

@ ------------------------------------------------------------
@ func_0801F3A8  @ ROM 0x01F3A8  (346 bytes, 150 ins)  [Stan: func_0801F614 @ 0801F614]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F3A8
	.type func_0801F3A8, %function
func_0801F3A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	ldr	r0, [pc, #0xb8]
	adds	r4, r6, r0
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801F3CE
	cmp	r1, #0
	beq	.L0801F3CE
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F3CE:
	str	r5, [r4]
	ldr	r1, [pc, #0x9c]
	adds	r4, r6, r1
	movs	r5, #0
	ldr	r1, [r4]
	cmp	r5, r1
	beq	.L0801F3EC
	cmp	r1, #0
	beq	.L0801F3EC
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F3EC:
	str	r5, [r4]
	ldr	r0, [r6]
	ldr	r1, [r0, #0x14]
	adds	r0, r6, #0
	bl	func_080D30C8
	adds	r7, r0, #0
	cmp	r7, #0
	bne	.L0801F4F6
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	adds	r4, r0, #0
	cmp	r4, #3
	beq	.L0801F47C
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r1, [pc, #0x60]
	adds	r5, r6, r1
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x1e
	str	r1, [sp, #4]
	add	r4, sp, #8
	strb	r7, [r4]
	adds	r1, r5, #0
	movs	r2, #0
	adds	r3, r6, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x38]
	adds	r1, r1, r6
	mov	r8, r1
	adds	r7, r0, #0
	ldr	r1, [r1]
	cmp	r7, r1
	beq	.L0801F44E
	cmp	r1, #0
	beq	.L0801F44E
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F44E:
	mov	r0, r8
	str	r7, [r0]
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x1e
	str	r1, [sp, #4]
	movs	r1, #0
	strb	r1, [r4]
	adds	r1, r5, #0
	movs	r2, #0
	b	.L0801F4D2
	.word	0x106C0000
	.word	0x10700000
	.word	0x10380000
	.word	0x0F040000
	.byte	0x00
	.byte	0x00
.L0801F47C:
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r1, [pc, #0x80]
	adds	r5, r6, r1
	str	r4, [sp]
	movs	r1, #0x1e
	str	r1, [sp, #4]
	add	r4, sp, #8
	strb	r7, [r4]
	adds	r1, r5, #0
	movs	r2, #1
	adds	r3, r6, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x6c]
	adds	r1, r1, r6
	mov	r8, r1
	adds	r7, r0, #0
	ldr	r1, [r1]
	cmp	r7, r1
	beq	.L0801F4B8
	cmp	r1, #0
	beq	.L0801F4B8
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F4B8:
	mov	r0, r8
	str	r7, [r0]
	movs	r0, #0x40
	bl	func_080005D4
	movs	r1, #3
	str	r1, [sp]
	movs	r1, #0x1e
	str	r1, [sp, #4]
	movs	r1, #0
	strb	r1, [r4]
	adds	r1, r5, #0
	movs	r2, #1
.L0801F4D2:
	adds	r3, r6, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x30]
	adds	r5, r6, r1
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801F4F4
	cmp	r1, #0
	beq	.L0801F4F4
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F4F4:
	str	r4, [r5]
.L0801F4F6:
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000F04
	.word	0x0000106C
	.word	0x00001070
	.size func_0801F3A8, .-func_0801F3A8

@ ------------------------------------------------------------
@ func_0801F510  @ ROM 0x01F510  (410 bytes, 170 ins)  [Stan: func_0801F77C @ 0801F77C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F510
	.type func_0801F510, %function
func_0801F510:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	ldr	r0, [pc, #0x54]
	adds	r4, r5, r0
	movs	r6, #0
	ldr	r1, [r4]
	cmp	r6, r1
	beq	.L0801F532
	cmp	r1, #0
	beq	.L0801F532
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F532:
	str	r6, [r4]
	ldr	r1, [pc, #0x38]
	adds	r4, r5, r1
	movs	r6, #0
	ldr	r1, [r4]
	cmp	r6, r1
	beq	.L0801F550
	cmp	r1, #0
	beq	.L0801F550
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F550:
	str	r6, [r4]
	ldr	r0, [r5]
	ldr	r1, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_080D30C8
	adds	r4, r0, #0
	cmp	r4, #2
	beq	.L0801F650
	cmp	r4, #2
	bgt	.L0801F574
	cmp	r4, #0
	beq	.L0801F620
	b	.L0801F6A2
	.word	0x00001074
	.word	0x00001078
.L0801F574:
	cmp	r4, #3
	beq	.L0801F5F8
	cmp	r4, #7
	beq	.L0801F57E
	b	.L0801F6A2
.L0801F57E:
	ldr	r2, [pc, #0x6c]
	adds	r0, r5, r2
	ldr	r0, [r0]
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L0801F5CA
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x5c]
	adds	r1, r5, r2
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0x1f
	str	r2, [sp, #4]
	add	r3, sp, #8
	movs	r2, #0
	strb	r2, [r3]
	movs	r2, #2
	adds	r3, r5, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x44]
	adds	r6, r5, r1
	adds	r4, r0, #0
	ldr	r1, [r6]
	cmp	r4, r1
	beq	.L0801F5C8
	cmp	r1, #0
	beq	.L0801F5C8
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F5C8:
	str	r4, [r6]
.L0801F5CA:
	ldr	r2, [pc, #0x20]
	adds	r0, r5, r2
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	cmp	r0, #3
	bne	.L0801F6A2
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0xc]
	adds	r1, r5, r2
	movs	r2, #2
	str	r2, [sp]
	b	.L0801F672
	.word	0x10380000
	.word	0x0F040000
	.word	0x10780000
	.byte	0x00
	.byte	0x00
.L0801F5F8:
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldr	r0, [r0]
	adds	r0, #0x10
	bl	func_0800E304
	cmp	r0, #3
	bne	.L0801F6A2
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0xc]
	adds	r1, r5, r2
	movs	r2, #2
	str	r2, [sp]
	b	.L0801F672
	.word	0x00001038
	.word	0x00000F04
.L0801F620:
	ldr	r2, [pc, #0x24]
	adds	r0, r5, r2
	ldr	r0, [r0]
	ldrb	r0, [r0, #3]
	lsrs	r0, r0, #7
	cmp	r0, #0
	beq	.L0801F6A2
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x14]
	adds	r1, r5, r2
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0x1f
	str	r2, [sp, #4]
	add	r2, sp, #8
	strb	r4, [r2]
	b	.L0801F67C
	.word	0x10380000
	.word	0x0F040000
	.byte	0x00
	.byte	0x00
.L0801F650:
	ldr	r2, [pc, #0x58]
	adds	r0, r5, r2
	ldr	r0, [r0]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800BFA4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801F6A2
	movs	r0, #0x40
	bl	func_080005D4
	ldr	r2, [pc, #0x40]
	adds	r1, r5, r2
	str	r4, [sp]
.L0801F672:
	movs	r2, #0x1f
	str	r2, [sp, #4]
	add	r3, sp, #8
	movs	r2, #0
	strb	r2, [r3]
.L0801F67C:
	movs	r2, #2
	adds	r3, r5, #0
	bl	func_080A4438
	ldr	r1, [pc, #0x2c]
	adds	r5, r5, r1
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0801F6A0
	cmp	r1, #0
	beq	.L0801F6A0
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F6A0:
	str	r4, [r5]
.L0801F6A2:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00001038
	.word	0x00000F04
	.word	0x00001074
	.size func_0801F510, .-func_0801F510

@ ------------------------------------------------------------
@ func_0801F6B8  @ ROM 0x01F6B8  (370 bytes, 155 ins)  [Stan: func_0801F924 @ 0801F924]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F6B8
	.type func_0801F6B8, %function
func_0801F6B8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x38
	adds	r4, r0, #0
	adds	r7, r1, #0
	ldr	r1, [pc, #0x28]
	adds	r0, r4, r1
	ldr	r0, [r0]
	adds	r0, #0x54
	mov	r8, r0
	adds	r0, r7, #0
	bl	func_0800E174
	adds	r5, r0, #0
	mov	r0, r8
	adds	r1, r5, #0
	bl	func_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801F6F4
	mov	r0, r8
	adds	r1, r5, #0
	bl	func_0800B120
	adds	r6, r0, #0
	b	.L0801F6F6
	.word	0x00001038
.L0801F6F4:
	movs	r6, #0
.L0801F6F6:
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0800B1EC
	mov	r0, r8
	adds	r1, r5, #0
	bl	func_0800B120
	adds	r1, r0, #0
	cmp	r6, r1
	bhs	.L0801F7E4
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	beq	.L0801F784
	cmp	r1, r0
	bhi	.L0801F730
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	beq	.L0801F758
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	beq	.L0801F770
	b	.L0801F7E4
	.word	0x000F4240
	.word	0x00002710
	.word	0x000186A0
.L0801F730:
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	beq	.L0801F7AC
	cmp	r1, r0
	bhi	.L0801F74C
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	beq	.L0801F798
	b	.L0801F7E4
	.word	0xE1000000
	.word	0x968005F5
	.byte	0x98
	.byte	0x00
.L0801F74C:
	ldr	r0, [pc, #4]
	cmp	r1, r0
	beq	.L0801F7CA
	b	.L0801F7E4
	.word	0x3B9ACA00
.L0801F758:
	ldr	r0, [r4]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	movs	r1, #0xcf
	lsls	r1, r1, #2
	str	r1, [sp]
	str	r5, [sp, #4]
	ldr	r3, [r0]
	adds	r0, r4, #0
	mov	r1, sp
	b	.L0801F7C2
.L0801F770:
	ldr	r2, [r4]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r2, r2, r0
	add	r1, sp, #8
	ldr	r0, [pc, #4]
	str	r0, [sp, #8]
	b	.L0801F7BC
	.word	0x0000033D
.L0801F784:
	ldr	r2, [r4]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x10
	ldr	r0, [pc, #4]
	str	r0, [sp, #0x10]
	b	.L0801F7BC
	.word	0x0000033E
.L0801F798:
	ldr	r2, [r4]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r2, r2, r0
	add	r1, sp, #0x18
	ldr	r0, [pc, #4]
	str	r0, [sp, #0x18]
	b	.L0801F7BC
	.word	0x0000033F
.L0801F7AC:
	ldr	r2, [r4]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x20
	movs	r0, #0xd0
	lsls	r0, r0, #2
	str	r0, [sp, #0x20]
.L0801F7BC:
	str	r5, [r1, #4]
	ldr	r3, [r2]
	adds	r0, r4, #0
.L0801F7C2:
	movs	r2, #1
	bl	func_080D30D0
	b	.L0801F7E4
.L0801F7CA:
	ldr	r2, [r4]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r2, r2, r0
	add	r1, sp, #0x28
	ldr	r0, [pc, #0x54]
	str	r0, [sp, #0x28]
	str	r5, [r1, #4]
	ldr	r3, [r2]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_080D30D0
.L0801F7E4:
	ldr	r1, [pc, #0x48]
	adds	r0, r4, r1
	ldr	r0, [r0]
	ldr	r1, [pc, #0x48]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	movs	r5, #3
	ands	r5, r0
	cmp	r5, #0
	bne	.L0801F81E
	mov	r0, r8
	bl	func_0800B13C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801F81E
	ldr	r2, [r4]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r2, r2, r0
	add	r1, sp, #0x30
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #0x30]
	str	r5, [r1, #4]
	ldr	r3, [r2]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_080D30D0
.L0801F81E:
	add	sp, #0x38
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000341
	.word	0x00001038
	.word	0x00002192
	.word	0x00000342
	.size func_0801F6B8, .-func_0801F6B8

@ ------------------------------------------------------------
@ func_0801F83C  @ ROM 0x01F83C  (14 bytes, 6 ins)  [Stan: func_0801FAA8 @ 0801FAA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F83C
	.type func_0801F83C, %function
func_0801F83C:
	push	{lr}
	ldr	r2, [r0]
	ldr	r2, [r2, #0x40]
	bl	func_080D30CC
	pop	{r1}
	bx	r1
	.size func_0801F83C, .-func_0801F83C

@ ------------------------------------------------------------
@ func_0801F84C  @ ROM 0x01F84C  (14 bytes, 6 ins)  [Stan: func_0801FAB8 @ 0801FAB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F84C
	.type func_0801F84C, %function
func_0801F84C:
	push	{lr}
	ldr	r2, [r0]
	ldr	r2, [r2, #0x44]
	bl	func_080D30CC
	pop	{r1}
	bx	r1
	.size func_0801F84C, .-func_0801F84C

@ ------------------------------------------------------------
@ func_0801F85C  @ ROM 0x01F85C  (172 bytes, 79 ins)  [Stan: func_0801FAC8 @ 0801FAC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F85C
	.type func_0801F85C, %function
func_0801F85C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r6, r1, #0
	movs	r0, #0
	mov	r8, r0
	cmp	r6, #0
	beq	.L0801F880
	cmp	r6, #1
	bne	.L0801F886
	ldr	r1, [pc, #4]
	adds	r1, r1, r4
	mov	r8, r1
	b	.L0801F886
	.word	0x00000ED4
.L0801F880:
	ldr	r0, [pc, #0x48]
	adds	r0, r0, r4
	mov	r8, r0
.L0801F886:
	mov	r1, r8
	cmp	r1, #0
	beq	.L0801F8FC
	movs	r7, #0x20
	ldr	r0, [r4, #4]
	ldr	r5, [r0]
	cmp	r5, #2
	bne	.L0801F8D2
	movs	r3, #0
	adds	r1, r4, #0
	adds	r1, #8
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r2, r4, r0
	cmp	r1, r2
	beq	.L0801F8BA
.L0801F8A6:
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L0801F8B4
	ldrh	r0, [r0, #4]
	cmp	r0, r5
	bne	.L0801F8B4
	adds	r3, #1
.L0801F8B4:
	adds	r1, #4
	cmp	r1, r2
	bne	.L0801F8A6
.L0801F8BA:
	adds	r0, r3, #0
	adds	r0, #0xa
	cmp	r0, #0xa
	bls	.L0801F8D2
	cmp	r3, #0x15
	bhi	.L0801F8D0
	movs	r0, #0x20
	subs	r7, r0, r3
	b	.L0801F8D2
	.word	0x00000EA4
.L0801F8D0:
	movs	r7, #0xa
.L0801F8D2:
	ldr	r0, [pc, #0x34]
	bl	func_080005D4
	str	r7, [sp]
	adds	r1, r4, #0
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_0803AC34
	ldr	r1, [pc, #0x24]
	adds	r5, r4, r1
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L0801F8FA
	cmp	r0, #0
	beq	.L0801F8FA
	movs	r1, #3
	bl	func_0803AE3C
.L0801F8FA:
	str	r4, [r5]
.L0801F8FC:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000046C
	.word	0x0000107C
	.size func_0801F85C, .-func_0801F85C

@ ------------------------------------------------------------
@ func_0801F910  @ ROM 0x01F910  (92 bytes, 41 ins)  [Stan: func_0801FB7C @ 0801FB7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801F910
	.type func_0801F910, %function
func_0801F910:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	movs	r0, #0xbc
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_080A5EAC
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x3c]
	bl	func_080005D4
	add	r3, sp, #8
	mov	r1, sp
	strb	r4, [r1]
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_08017348
	str	r0, [sp, #4]
	add	r1, sp, #4
	str	r1, [sp, #0xc]
	str	r0, [sp, #0x10]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r7]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0801F962
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801F962:
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000010CC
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
	.size func_0801F910, .-func_0801F910

@ ------------------------------------------------------------
@ func_0801FA0C  @ ROM 0x01FA0C  (32 bytes, 15 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FA0C
	.type func_0801FA0C, %function
func_0801FA0C:
	push	{r4, r5, lr}
	ldr	r1, [pc, #0x1c]
	adds	r4, r0, r1
	movs	r5, #0
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L0801FA24
	cmp	r0, #0
	beq	.L0801FA24
	movs	r1, #3
	bl	func_0803AE3C
.L0801FA24:
	str	r5, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000107C
	.word	0x47706840
	.word	0x47706840
	.word	0x18404902
	.word	0x30086800
	.word	0x00004770
	.word	0x00001038
	.size func_0801FA0C, .-func_0801FA0C

@ ------------------------------------------------------------
@ func_0801FA48  @ ROM 0x01FA48  (40 bytes, 19 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FA48
	.type func_0801FA48, %function
func_0801FA48:
	push	{r4, lr}
	movs	r2, #0xce
	lsls	r2, r2, #1
	adds	r3, r0, r2
	adds	r4, r3, r1
	ldrb	r0, [r4]
	adds	r2, r0, #0
	subs	r2, #0x10
	cmp	r2, #0
	bge	.L0801FA68
	adds	r0, r3, #0
	bl	func_080AC3A4
	adds	r2, r0, #0
	adds	r0, #0x10
	strb	r0, [r4]
.L0801FA68:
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
	.size func_0801FA48, .-func_0801FA48

@ ------------------------------------------------------------
@ func_0801FAA0  @ ROM 0x01FAA0  (36 bytes, 17 ins)  [Stan: func_0801FD0C @ 0801FD0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FAA0
	.type func_0801FAA0, %function
func_0801FAA0:
	push	{r4, lr}
	adds	r0, #8
	lsls	r1, r1, #2
	adds	r4, r0, r1
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L0801FABE
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #0
	str	r0, [r4]
.L0801FABE:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x18404901
	.word	0x47706800
	.word	0x00001024
	.size func_0801FAA0, .-func_0801FAA0

@ ------------------------------------------------------------
@ func_0801FAD0  @ ROM 0x01FAD0  (12 bytes, 5 ins)  [Stan: func_0801FD3C @ 0801FD3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FAD0
	.type func_0801FAD0, %function
func_0801FAD0:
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
	.size func_0801FAD0, .-func_0801FAD0

@ ------------------------------------------------------------
@ func_0801FAF4  @ ROM 0x01FAF4  (12 bytes, 5 ins)  [Stan: func_0801FD60 @ 0801FD60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FAF4
	.type func_0801FAF4, %function
func_0801FAF4:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A53F4
	pop	{r0}
	bx	r0
	.size func_0801FAF4, .-func_0801FAF4

@ ------------------------------------------------------------
@ func_0801FB00  @ ROM 0x01FB00  (12 bytes, 5 ins)  [Stan: func_0801FD6C @ 0801FD6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FB00
	.type func_0801FB00, %function
func_0801FB00:
	push	{lr}
	ldr	r0, [r0, #4]
	bl	func_080A5398
	pop	{r0}
	bx	r0
	.word	0x4B0FB530
	.word	0x60016143
	.word	0x05898811
	.word	0x23000D89
	.word	0x80812500
	.word	0x78537183
	.word	0x8851089B
	.word	0x40214C09
	.word	0x43190189
	.word	0x60810409
	.word	0x089B78D3
	.word	0x40218891
	.word	0x43190189
	.word	0x60C10409
	.word	0xBC306105
	.word	0x4708BC02
	.word	0x080E5690
	.word	0x000003FF
	.size func_0801FB00, .-func_0801FB00

@ ------------------------------------------------------------
@ func_0801FB54  @ ROM 0x01FB54  (96 bytes, 44 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FB54
	.type func_0801FB54, %function
func_0801FB54:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r4, #0
	adds	r5, #0x10
	movs	r6, #0
	ldr	r1, [r4, #0x10]
	cmp	r6, r1
	beq	.L0801FB74
	cmp	r1, #0
	beq	.L0801FB74
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801FB74:
	str	r6, [r5]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	func_080D30C8
	ldrh	r1, [r4, #4]
	cmp	r0, r1
	bne	.L0801FBAE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x30]
	adds	r0, r4, #0
	bl	func_080D30C8
	adds	r6, r4, #0
	adds	r6, #0x10
	adds	r5, r0, #0
	ldr	r1, [r4, #0x10]
	cmp	r5, r1
	beq	.L0801FBAC
	cmp	r1, #0
	beq	.L0801FBAC
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801FBAC:
	str	r5, [r6]
.L0801FBAE:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x1C04B530
	.word	0x25003410
	.word	0x428D6901
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF0B32103
	.word	0x6025FA7D
	.word	0xBC01BC30
	.word	0x00004700
	.size func_0801FB54, .-func_0801FB54

@ ------------------------------------------------------------
@ func_0801FBDC  @ ROM 0x01FBDC  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FBDC
	.type func_0801FBDC, %function
func_0801FBDC:
	push	{lr}
	ldr	r3, [r0, #0x10]
	cmp	r3, #0
	beq	.L0801FBEE
	ldr	r0, [r3, #4]
	ldr	r2, [r0, #0x10]
	adds	r0, r3, #0
	bl	func_080D30CC
.L0801FBEE:
	pop	{r0}
	bx	r0
	.size func_0801FBDC, .-func_0801FBDC

@ ------------------------------------------------------------
@ func_0801FBF4  @ ROM 0x01FBF4  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FBF4
	.type func_0801FBF4, %function
func_0801FBF4:
	push	{lr}
	ldr	r2, [r0, #0x10]
	cmp	r2, #0
	beq	.L0801FC06
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801FC06:
	pop	{r0}
	bx	r0
	.size func_0801FBF4, .-func_0801FBF4

@ ------------------------------------------------------------
@ func_0801FC0C  @ ROM 0x01FC0C  (26 bytes, 12 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FC0C
	.type func_0801FC0C, %function
func_0801FC0C:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r2, #0
	adds	r5, r3, #0
	bl	func_0801FCCC
	lsls	r4, r4, #0x10
	str	r4, [r6, #8]
	lsls	r5, r5, #0x10
	str	r5, [r6, #0xc]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0801FC0C, .-func_0801FC0C

@ ------------------------------------------------------------
@ func_0801FC28  @ ROM 0x01FC28  (134 bytes, 67 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FC28
	.type func_0801FC28, %function
func_0801FC28:
	push	{r4, r5, r6, lr}
	mov	r6, sl
	mov	r5, sb
	mov	r4, r8
	push	{r4, r5, r6}
	ldrh	r2, [r1, #4]
	movs	r3, #0xa
	ldrsh	r4, [r1, r3]
	movs	r3, #0xe
	ldrsh	r5, [r1, r3]
	mov	r8, r5
	ldr	r5, [pc, #0x70]
	mov	sb, r5
	mov	r1, sb
	ands	r2, r1
	ldrh	r3, [r0]
	ldr	r5, [pc, #0x68]
	adds	r1, r5, #0
	ands	r1, r3
	orrs	r1, r2
	strh	r1, [r0]
	lsls	r4, r4, #0x10
	lsrs	r2, r4, #0x10
	movs	r3, #0x3f
	mov	sl, r3
	ands	r2, r3
	lsls	r2, r2, #2
	ldrb	r6, [r0, #1]
	movs	r3, #3
	adds	r1, r3, #0
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r0, #1]
	lsrs	r4, r4, #0x16
	mov	r1, sb
	ands	r4, r1
	ldrh	r2, [r0, #2]
	adds	r1, r5, #0
	ands	r1, r2
	orrs	r1, r4
	strh	r1, [r0, #2]
	mov	r2, r8
	lsls	r2, r2, #0x10
	mov	r8, r2
	lsrs	r1, r2, #0x10
	mov	r2, sl
	ands	r1, r2
	lsls	r1, r1, #2
	ldrb	r2, [r0, #3]
	ands	r3, r2
	orrs	r3, r1
	strb	r3, [r0, #3]
	mov	r3, r8
	lsrs	r3, r3, #0x16
	mov	r1, sb
	ands	r3, r1
	ldrh	r1, [r0, #4]
	ands	r5, r1
	orrs	r5, r3
	strh	r5, [r0, #4]
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x5ECA230A
	.word	0x5EC9230E
	.word	0x80418002
	.word	0x80C18082
	.word	0x00004770
	.size func_0801FC28, .-func_0801FC28

@ ------------------------------------------------------------
@ func_0801FCCC  @ ROM 0x01FCCC  (26 bytes, 12 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FCCC
	.type func_0801FCCC, %function
func_0801FCCC:
	push	{lr}
	adds	r2, r0, #0
	ldrh	r0, [r2, #4]
	cmp	r0, r1
	beq	.L0801FCE2
	strh	r1, [r2, #4]
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x10]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801FCE2:
	pop	{r0}
	bx	r0
	.size func_0801FCCC, .-func_0801FCCC

@ ------------------------------------------------------------
@ func_0801FCE8  @ ROM 0x01FCE8  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FCE8
	.type func_0801FCE8, %function
func_0801FCE8:
	push	{lr}
	ldr	r2, [r0, #0x10]
	cmp	r2, #0
	beq	.L0801FCFA
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L0801FCFA:
	pop	{r0}
	bx	r0
	.word	0x47707980
	.word	0x71812100
	.word	0x00004770
	.word	0x71812101
	.word	0x00004770
	.word	0x47706800
	.size func_0801FCE8, .-func_0801FCE8

@ ------------------------------------------------------------
@ func_0801FD18  @ ROM 0x01FD18  (14 bytes, 6 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FD18
	.type func_0801FD18, %function
func_0801FD18:
	push	{lr}
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	func_0801FCCC
	pop	{r0}
	bx	r0
	.word	0x47708880
	.size func_0801FD18, .-func_0801FD18

@ ------------------------------------------------------------
@ func_0801FD2C  @ ROM 0x01FD2C  (54 bytes, 26 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FD2C
	.type func_0801FD2C, %function
func_0801FD2C:
	push	{r4, r5, r6, lr}
	ldrh	r5, [r1]
	lsls	r5, r5, #0x16
	lsrs	r5, r5, #0x16
	ldrb	r3, [r1, #1]
	lsrs	r3, r3, #2
	ldrh	r2, [r1, #2]
	ldr	r6, [pc, #0x28]
	ands	r2, r6
	lsls	r2, r2, #6
	orrs	r2, r3
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	ldrb	r4, [r1, #3]
	lsrs	r4, r4, #2
	ldrh	r3, [r1, #4]
	ands	r3, r6
	lsls	r3, r3, #6
	orrs	r3, r4
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	adds	r1, r5, #0
	bl	func_0801FC0C
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0x477060C1
	.word	0x477068C0
	.word	0x47706081
	.word	0x47706880
	.size func_0801FD2C, .-func_0801FD2C

@ ------------------------------------------------------------
@ func_0801FD78  @ ROM 0x01FD78  (48 bytes, 22 ins)
@   refs: 0x080E5690
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FD78
	.type func_0801FD78, %function
func_0801FD78:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L0801FD94
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0801FD94:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L0801FDA2
	adds	r0, r4, #0
	bl	func_08000608
.L0801FDA2:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.word	0x1C01B500
	.word	0x00C84341
	.word	0x00801A40
	.word	0x01001A40
	.word	0xF0B04902
	.word	0x3030FC68
	.word	0x4708BC02
	.word	0x0000F424
	.size func_0801FD78, .-func_0801FD78

@ ------------------------------------------------------------
@ func_0801FDCC  @ ROM 0x01FDCC  (36 bytes, 17 ins)
@   refs: 0x080E5994
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FDCC
	.type func_0801FDCC, %function
func_0801FDCC:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	str	r3, [sp]
	movs	r3, #2
	bl	func_08031E70
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r1, r4, #0
	adds	r1, #0x30
	movs	r0, #0
	strb	r0, [r1]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E5994
	.size func_0801FDCC, .-func_0801FDCC

@ ------------------------------------------------------------
@ func_0801FDF4  @ ROM 0x01FDF4  (32 bytes, 15 ins)  [Stan: func_08020060 @ 08020060]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FDF4
	.type func_0801FDF4, %function
func_0801FDF4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	func_080D30C8
	movs	r1, #0
	ldrh	r4, [r4, #4]
	cmp	r0, r4
	bne	.L0801FE0C
	movs	r1, #1
.L0801FE0C:
	adds	r0, r1, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0801FDF4, .-func_0801FDF4

@ ------------------------------------------------------------
@ func_0801FE14  @ ROM 0x01FE14  (66 bytes, 33 ins)  [Stan: func_08020080 @ 08020080]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FE14
	.type func_0801FE14, %function
func_0801FE14:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	movs	r4, #0
	movs	r5, #0
	cmp	r1, #0
	beq	.L0801FE4C
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r0, #0
	cmp	r0, #1
	beq	.L0801FE42
	cmp	r0, #1
	bgt	.L0801FE34
	cmp	r0, #0
	beq	.L0801FE3E
	b	.L0801FE4C
.L0801FE34:
	cmp	r2, #2
	beq	.L0801FE46
	cmp	r2, #3
	beq	.L0801FE4A
	b	.L0801FE4C
.L0801FE3E:
	adds	r5, r1, #0
	b	.L0801FE4C
.L0801FE42:
	rsbs	r5, r1, #0
	b	.L0801FE4C
.L0801FE46:
	rsbs	r4, r1, #0
	b	.L0801FE4C
.L0801FE4A:
	adds	r4, r1, #0
.L0801FE4C:
	str	r4, [r3, #0x18]
	str	r5, [r3, #0x1c]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0801FE14, .-func_0801FE14

@ ------------------------------------------------------------
@ func_0801FE58  @ ROM 0x01FE58  (108 bytes, 50 ins)  [Stan: func_080200C4 @ 080200C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FE58
	.type func_0801FE58, %function
func_0801FE58:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	mov	r8, r1
	adds	r6, r4, #0
	adds	r6, #0x30
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L0801FEBA
	adds	r0, r4, #0
	bl	func_0801FDF4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801FEBA
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	adds	r7, r6, #0
	mov	r0, r8
	lsls	r6, r0, #0x10
	cmp	r4, r5
	beq	.L0801FEAC
.L0801FE96:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801FEA6
	ldr	r0, [r4]
	b	.L0801FEB0
.L0801FEA6:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0801FE96
.L0801FEAC:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0801FEB0:
	lsrs	r1, r6, #0x10
	bl	func_08008B74
	movs	r0, #1
	strb	r0, [r7]
.L0801FEBA:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0801FE58, .-func_0801FE58

@ ------------------------------------------------------------
@ func_0801FEC4  @ ROM 0x01FEC4  (62 bytes, 30 ins)  [Stan: func_08020130 @ 08020130]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FEC4
	.type func_0801FEC4, %function
func_0801FEC4:
	push	{r4, lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L0801FEFA
	movs	r4, #0
	adds	r2, r0, #0
	adds	r2, #0x30
	movs	r1, #0
	ldrh	r0, [r2, #0xe]
	cmp	r0, #0
	beq	.L0801FEE4
	movs	r0, #0x10
	ldrsh	r1, [r2, r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r1, r0, #0x1f
.L0801FEE4:
	cmp	r1, #0
	beq	.L0801FEF4
	adds	r0, r2, #0
	bl	func_0805E5D8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801FEF6
.L0801FEF4:
	movs	r4, #1
.L0801FEF6:
	adds	r0, r4, #0
	b	.L0801FEFC
.L0801FEFA:
	movs	r0, #1
.L0801FEFC:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0801FEC4, .-func_0801FEC4

@ ------------------------------------------------------------
@ func_0801FF04  @ ROM 0x01FF04  (302 bytes, 143 ins)  [Stan: func_08020170 @ 08020170]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0801FF04
	.type func_0801FF04, %function
func_0801FF04:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	ldr	r2, [r7, #8]
	ldr	r3, [r7, #0xc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r2
	mov	sl, r0
	ldr	r0, [r7, #0x1c]
	adds	r0, r0, r3
	mov	sb, r0
	cmp	r1, #0
	beq	.L0802001A
	adds	r4, r1, #0
	asrs	r2, r2, #0x10
	str	r2, [sp]
	asrs	r6, r3, #0x10
	asrs	r0, r0, #0x10
	subs	r5, r0, r6
	mov	r1, sl
	asrs	r0, r1, #0x10
	subs	r2, r0, r2
	mov	r8, r2
	cmp	r5, #0
	ble	.L0801FF70
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L0801FF50
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L0801FF52
.L0801FF50:
	adds	r0, r1, #0
.L0801FF52:
	cmp	r5, r0
	ble	.L0801FF70
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L0801FF68
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L0801FF6A
.L0801FF68:
	adds	r0, r1, #0
.L0801FF6A:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L0801FF70:
	cmp	r5, #0
	bge	.L0801FFA6
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FF86
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L0801FF88
.L0801FF86:
	adds	r0, r1, #0
.L0801FF88:
	cmp	r5, r0
	bge	.L0801FFA6
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FF9E
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L0801FFA0
.L0801FF9E:
	adds	r0, r1, #0
.L0801FFA0:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L0801FFA6:
	mov	r0, r8
	cmp	r0, #0
	bge	.L0801FFE0
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FFBE
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L0801FFC0
.L0801FFBE:
	adds	r0, r1, #0
.L0801FFC0:
	cmp	r8, r0
	bge	.L0801FFE0
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FFD6
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L0801FFD8
.L0801FFD6:
	adds	r0, r1, #0
.L0801FFD8:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sl, r0
.L0801FFE0:
	mov	r0, r8
	cmp	r0, #0
	ble	.L0802001A
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L0801FFF8
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L0801FFFA
.L0801FFF8:
	adds	r0, r1, #0
.L0801FFFA:
	cmp	r8, r0
	ble	.L0802001A
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08020010
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L08020012
.L08020010:
	adds	r0, r1, #0
.L08020012:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sl, r0
.L0802001A:
	mov	r0, sl
	str	r0, [r7, #8]
	mov	r1, sb
	str	r1, [r7, #0xc]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0801FF04, .-func_0801FF04
