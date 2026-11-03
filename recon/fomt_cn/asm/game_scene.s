@ reconstruction of game_scene.s
@ functions: 2   rom range: 0x01002C - 0x010178
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_0801004C   stan 0x0801004C   ours 0x0801002C (rom 0x01002C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0801004C
	.type func_0801004C, %function
func_0801004C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	adds	r7, r0, #0
	adds	r5, r1, #0
	mov	r0, sp
	bl	func_08008980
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
	bl	sub_080005D4
	ldr	r1, [r5, #4]
	adds	r2, r4, #0
	bl	func_08011DC4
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
	bl	sub_080D30CC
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
	bl	sub_080D30CC
.L080100AC:
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080100BE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080100BE:
	mov	r0, sp
	movs	r1, #2
	bl	func_08008A68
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
	.size func_0801004C, .-func_0801004C

@ ============================================================
@ func_08010158   stan 0x08010158   ours 0x08010138 (rom 0x010138)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08010158
	.type func_08010158, %function
func_08010158:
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
	bl	func_080D7E64
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	sub_0803EB3C
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L0801016A
	movs	r1, #3
	bl	func_080D4480
.L0801016A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_080007EC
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
	.size func_08010158, .-func_08010158
