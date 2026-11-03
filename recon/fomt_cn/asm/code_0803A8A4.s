@ reconstruction of code_0803A8A4.s
@ functions: 101   rom range: 0x03A638 - 0x03F550
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_0803A8A4   stan 0x0803A8A4   ours 0x0803A638 (rom 0x03A638)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803A8A4
	.type func_0803A8A4, %function
func_0803A8A4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r6, [sp, #0x10]
	adds	r1, r5, #0
	subs	r1, #0x34
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bhi	.L0803A69C
	subs	r0, #0xcc
	cmp	r5, r0
	ble	.L0803A660
	ldr	r0, [pc, #8]
	adds	r4, r5, r0
	movs	r0, #1
	b	.L0803A664
	.word	0x000001FF
	.word	0xFFFFFECC
.L0803A660:
	adds	r4, r1, #0
	movs	r0, #0
.L0803A664:
	cmp	r4, #0
	bne	.L0803A66C
	movs	r0, #0x38
	b	.L0803A8BC
.L0803A66C:
	cmp	r4, #9
	bne	.L0803A678
	cmp	r0, #1
	bne	.L0803A678
	movs	r0, #0x3d
	b	.L0803A8BC
.L0803A678:
	adds	r0, r4, #0
	movs	r1, #5
	bl	__umodsi3
	cmp	r0, #0
	bne	.L0803A688
	movs	r0, #0x39
	b	.L0803A8BC
.L0803A688:
	adds	r0, r4, #0
	movs	r1, #3
	bl	__umodsi3
	cmp	r0, #0
	bne	.L0803A698
	movs	r0, #0x3a
	b	.L0803A8BC
.L0803A698:
	movs	r0, #0x3b
	b	.L0803A8BC
.L0803A69C:
	cmp	r5, #0x33
	bls	.L0803A6A2
	b	.L0803A8BA
.L0803A6A2:
	lsls	r0, r5, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803A6B0
	.word	0x0803A7D0
	.word	0x0803A7B0
	.word	0x0803A780
	.word	0x0803A7BC
	.word	0x0803A7C6
	.word	0x0803A798
	.word	0x0803A78C
	.word	0x0803A7A4
	.word	0x0803A7DA
	.word	0x0803A86A
	.word	0x0803A86E
	.word	0x0803A872
	.word	0x0803A856
	.word	0x0803A84A
	.word	0x0803A88A
	.word	0x0803A83E
	.word	0x0803A842
	.word	0x0803A7E4
	.word	0x0803A892
	.word	0x0803A84E
	.word	0x0803A852
	.word	0x0803A832
	.word	0x0803A836
	.word	0x0803A83A
	.word	0x0803A85A
	.word	0x0803A85E
	.word	0x0803A862
	.word	0x0803A866
	.word	0x0803A88E
	.word	0x0803A808
	.word	0x0803A886
	.word	0x0803A822
	.word	0x0803A826
	.word	0x0803A82A
	.word	0x0803A82E
	.word	0x0803A896
	.word	0x0803A846
	.word	0x0803A7F6
	.word	0x0803A87E
	.word	0x0803A89A
	.word	0x0803A882
	.word	0x0803A876
	.word	0x0803A87A
	.word	0x0803A89E
	.word	0x0803A8B2
	.word	0x0803A8B2
	.word	0x0803A8B2
	.word	0x0803A8B6
	.word	0x0803A8A2
	.word	0x0803A8A6
	.word	0x0803A8AA
	.word	0x0803A8AE
	.word	0x2C032000
	.word	0xE099D000
	.word	0xE0972001
	.word	0x2C032003
	.word	0xE093D100
	.word	0xE0912002
	.word	0x2C032005
	.word	0xE08DD100
	.word	0xE08B2004
	.word	0x2C032007
	.word	0xE087D100
	.word	0xE0852006
	.word	0x2C032009
	.word	0xE081D100
	.word	0xE07F2008
	.word	0x2C03200D
	.word	0x200CD07C
	.word	0x200BE07A
	.word	0xD0772C03
	.word	0xE075200A
	.word	0x2C03200F
	.word	0x200ED072
	.word	0x2011E070
	.word	0xD06D2C03
	.word	0xE06B2010
	.word	0xD0022B00
	.word	0xD0022B01
	.word	0x2024E065
	.word	0x2025E064
	.word	0x2E00E062
	.word	0x2E01D002
	.word	0xE05CD002
	.word	0xE05B2026
	.word	0xE0592027
	.word	0xD0062A01
	.word	0xD3022A01
	.word	0xD0042A02
	.word	0x2029E051
	.word	0x202AE050
	.word	0x202BE04E
	.word	0x2012E04C
	.word	0x2013E04A
	.word	0x2014E048
	.word	0x2015E046
	.word	0x2016E044
	.word	0x2017E042
	.word	0x2018E040
	.word	0x2019E03E
	.word	0x201AE03C
	.word	0x201BE03A
	.word	0x201CE038
	.word	0x201DE036
	.word	0x201EE034
	.word	0x201FE032
	.word	0x2020E030
	.word	0x2021E02E
	.word	0x2022E02C
	.word	0x2023E02A
	.word	0x2028E028
	.word	0x202CE026
	.word	0x202DE024
	.word	0x202EE022
	.word	0x202FE020
	.word	0x2030E01E
	.word	0x2031E01C
	.word	0x2032E01A
	.word	0x2033E018
	.word	0x2034E016
	.word	0x2035E014
	.word	0x2036E012
	.word	0x2037E010
	.word	0x203CE00E
	.word	0x203EE00C
	.word	0x203FE00A
	.word	0x2040E008
	.word	0x2041E006
	.word	0x2010E004
	.word	0x2011E002
	.byte	0x00
	.byte	0xE0
.L0803A8BA:
	movs	r0, #0
.L0803A8BC:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803A8A4, .-func_0803A8A4

@ ============================================================
@ func_0803AB30   stan 0x0803AB30   ours 0x0803A8C4 (rom 0x03A8C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803AB30
	.type func_0803AB30, %function
func_0803AB30:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	mov	sb, r0
	mov	sl, r1
	mov	r6, sb
	stm	r6!, {r1}
	movs	r7, #2
	add	r0, sp, #0x20
	mov	r8, r0
	mov	r1, sp
	adds	r1, #0x24
	str	r1, [sp, #0x2c]
	movs	r5, #0
	adds	r4, r6, #0
.L0803A8E8:
	str	r5, [r4]
	strh	r5, [r4, #4]
	str	r5, [r4, #8]
	strh	r5, [r4, #0xc]
	str	r5, [r4, #0x10]
	strh	r5, [r4, #0x14]
	str	r5, [r4, #0x18]
	strh	r5, [r4, #0x1c]
	adds	r0, r6, #0
	adds	r0, #0x20
	bl	func_08007874
	str	r5, [r4, #0x24]
	adds	r4, #0x2c
	adds	r6, #0x2c
	subs	r7, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r7, r0
	bne	.L0803A8E8
	mov	r6, sb
	adds	r6, #0x88
	movs	r0, #0
	str	r0, [r6]
	mov	r0, sb
	adds	r0, #0x9c
	movs	r4, #1
	strb	r4, [r0]
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r2, [r0, #0x48]
	mov	r0, sl
	movs	r1, #0xf
	bl	sub_080D30CC
	mov	r3, r8
	strb	r0, [r3]
	adds	r5, r6, #0
	ldr	r2, [r5]
	cmp	r4, r2
	bls	.L0803A95E
	mov	r0, sb
	adds	r0, #0x8c
	adds	r2, #4
	adds	r2, r5, r2
	ldrb	r1, [r3]
	subs	r2, r2, r0
	bl	memset
	ldr	r2, [r5]
	adds	r0, r2, #4
	adds	r0, r5, r0
	add	r1, sp, #0x20
	ldrb	r1, [r1]
	subs	r2, r4, r2
	bl	memset
	str	r4, [r5]
	b	.L0803A97E
.L0803A95E:
	mov	r0, sb
	adds	r0, #0x8c
	mov	r4, sb
	adds	r4, #0x8d
	mov	r2, r8
	ldrb	r1, [r2]
	subs	r2, r4, r0
	bl	memset
	ldr	r0, [r5]
	adds	r0, #4
	adds	r0, r5, r0
	subs	r0, r0, r4
	ldr	r1, [r6]
	subs	r1, r1, r0
	str	r1, [r6]
.L0803A97E:
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [r0, #0x68]
	mov	r0, sl
	bl	sub_080D30C8
	mov	r8, r0
	movs	r7, #0
.L0803A98E:
	movs	r0, #0x2c
	adds	r6, r7, #0
	muls	r6, r0, r6
	add	r6, sb
	adds	r4, r6, #4
	ldr	r0, [pc, #0x6c]
	adds	r2, r7, r0
	mov	r1, r8
	ldr	r5, [r1]
	ldr	r0, [sp, #0x2c]
	ldr	r3, [r5, #0xc]
	bl	sub_080D30D0
	ldr	r0, [sp, #0x24]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r5, #0x10]
	mov	r1, r8
	bl	sub_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	mov	r0, sp
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	adds	r4, r6, #0
	adds	r4, #0x24
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C28
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B54
	adds	r1, r0, #0
	str	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D4C
	strh	r0, [r6, #0x2c]
	adds	r7, #1
	cmp	r7, #2
	bls	.L0803A98E
	mov	r0, sb
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000091A
	.size func_0803AB30, .-func_0803AB30

@ ============================================================
@ func_0803AC78   stan 0x0803AC78   ours 0x0803AA0C (rom 0x03AA0C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803AC78
	.type func_0803AC78, %function
func_0803AC78:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	mov	r8, r1
	ldr	r0, [r6]
	ldr	r2, [r0]
	adds	r4, r6, #0
	adds	r4, #0x88
	adds	r1, r6, #0
	adds	r1, #0x8c
	ldrb	r1, [r1]
	ldr	r2, [r2, #0x4c]
	bl	sub_080D30CC
	adds	r0, r6, #4
	cmp	r0, #0
	beq	.L0803AA52
	adds	r5, r4, #0
	cmp	r0, r5
	beq	.L0803AA52
	adds	r7, r0, #0
.L0803AA38:
	subs	r5, #0x2c
	adds	r4, r5, #0
	adds	r4, #0x20
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C28
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079E8
	cmp	r7, r5
	bne	.L0803AA38
.L0803AA52:
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803AA62
	adds	r0, r6, #0
	bl	sub_08000608
.L0803AA62:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803AC78, .-func_0803AC78

@ ============================================================
@ func_0803ACD8   stan 0x0803ACD8   ours 0x0803AA6C (rom 0x03AA6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803ACD8
	.type func_0803ACD8, %function
func_0803ACD8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sb, r0
	adds	r5, r1, #0
	movs	r0, #0
	mov	sl, r0
.L0803AA80:
	movs	r0, #0x2c
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	adds	r4, r0, #4
	add	r4, sb
	adds	r6, r4, #0
	adds	r6, #8
	ldr	r7, [r4, #8]
	add	r0, sb
	adds	r0, #0x24
	ldr	r1, [r0, #4]
	bl	func_08007D4C
	adds	r2, r0, #0
	ldr	r0, [r4, #8]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803AAA8
	ldrh	r3, [r6, #4]
.L0803AAA8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F0C
	mov	r6, sp
	str	r6, [sp, #0x18]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0803AAE8
	cmp	r1, #0
	beq	.L0803AAD2
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AAD2:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	movs	r4, #1
	add	sl, r4
	mov	r6, sb
	adds	r6, #0x8c
	str	r6, [sp, #0x1c]
	b	.L0803ABBC
	.word	0x06010000
.L0803AAE8:
	str	r1, [sp, #0x20]
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r1, [r5]
	ldr	r7, [sp, #0x20]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L0803AB02
	adds	r0, r2, #0
.L0803AB02:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0803AB22
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	r8, r4
	cmp	r0, #0
	bne	.L0803AB1E
	mov	r0, r8
	bl	func_080D3BC0
.L0803AB1E:
	ldr	r1, [r5]
	b	.L0803AB26
.L0803AB22:
	movs	r0, #0
	mov	r8, r0
.L0803AB26:
	adds	r4, r0, #0
	str	r4, [sp, #0x24]
	adds	r2, r1, #0
	adds	r3, r4, #0
	movs	r0, #1
	add	sl, r0
	mov	r1, sb
	adds	r1, #0x8c
	str	r1, [sp, #0x1c]
	ldr	r4, [sp, #0x20]
	cmp	r2, r4
	beq	.L0803AB58
.L0803AB3E:
	cmp	r3, #0
	beq	.L0803AB4E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AB4E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x20]
	cmp	r2, r6
	bne	.L0803AB3E
.L0803AB58:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L0803AB74
	cmp	r4, #0
	beq	.L0803AB70
	adds	r0, r4, #0
	ldr	r1, [sp, #0x18]
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AB70:
	adds	r4, #0x10
	b	.L0803AB96
.L0803AB74:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0803AB94
.L0803AB7C:
	cmp	r2, #0
	beq	.L0803AB8C
	adds	r0, r2, #0
	ldr	r1, [sp, #0x18]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AB8C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0803AB7C
.L0803AB94:
	adds	r4, r2, #0
.L0803AB96:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0803ABA6
.L0803ABA0:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0803ABA0
.L0803ABA6:
	cmp	r1, #0
	beq	.L0803ABB0
	adds	r0, r1, #0
	bl	free
.L0803ABB0:
	ldr	r0, [sp, #0x24]
	add	r0, r8
	ldr	r1, [sp, #0x24]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0803ABBC:
	mov	r2, sl
	cmp	r2, #2
	bhi	.L0803ABC4
	b	.L0803AA80
.L0803ABC4:
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r3, [r0]
	mov	r4, sb
	ldr	r1, [r4, #0x14]
	ldr	r6, [sp, #0x1c]
	ldrb	r2, [r6]
	ldr	r4, [r3, #0x54]
	movs	r3, #1
	bl	sub_080D30D4
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803ACD8, .-func_0803ACD8

@ ============================================================
@ func_0803AE58   stan 0x0803AE58   ours 0x0803ABEC (rom 0x03ABEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803AE58
	.type func_0803AE58, %function
func_0803AE58:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x14
	ldr	r5, [sp, #0x28]
	movs	r4, #0x2c
	muls	r4, r5, r4
	adds	r4, #4
	adds	r4, r0, r4
	ldrh	r5, [r4, #0x28]
	mov	r8, r5
	movs	r5, #0x80
	lsls	r5, r5, #8
	ldr	r6, [r0]
	adds	r0, #0x88
	str	r5, [sp]
	str	r4, [sp, #4]
	str	r6, [sp, #8]
	mov	r4, r8
	str	r4, [sp, #0xc]
	str	r0, [sp, #0x10]
	adds	r0, r1, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #0x10]
	bl	sub_080D30D4
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x030004DC
	.size func_0803AE58, .-func_0803AE58

@ ============================================================
@ func_0803AEA0   stan 0x0803AEA0   ours 0x0803AC34 (rom 0x03AC34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803AEA0
	.type func_0803AEA0, %function
func_0803AEA0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	adds	r6, r0, #0
	mov	sb, r1
	mov	sl, r2
	str	r3, [sp, #0x50]
	str	r1, [r6]
	movs	r1, #0
	str	r1, [r6, #4]
	adds	r5, r6, #0
	adds	r5, #0xd0
	str	r1, [r5]
	adds	r0, #0xe4
	add	r2, sp, #0x50
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r2, r6, #0
	adds	r2, #0xe5
	movs	r0, #1
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r0, #0xe6
	strb	r1, [r0]
	adds	r0, #2
	str	r1, [r0]
	mov	r3, sl
	ldr	r1, [r3]
	add	r4, sp, #0x48
	adds	r0, r4, #0
	ldr	r3, [r1, #0xc]
	mov	r1, sl
	movs	r2, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x48]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0803AC8A
	ldrh	r1, [r4, #4]
.L0803AC8A:
	str	r1, [sp, #0x54]
	movs	r4, #0
	str	r4, [sp, #0x64]
	str	r5, [sp, #0x60]
	cmp	r4, r1
	bhs	.L0803AD32
	add	r7, sp, #0x28
	mov	r8, r7
	add	r5, sp, #0x20
	adds	r0, r6, #4
	str	r0, [sp, #0x58]
.L0803ACA0:
	mov	r1, sl
	ldr	r3, [r1]
	ldr	r2, [sp, #0x64]
	lsls	r1, r2, #2
	ldr	r0, [sp, #0x48]
	adds	r0, r0, r1
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r3, #0x10]
	mov	r1, sl
	bl	sub_080D30D0
	mov	r1, sp
	mov	r0, r8
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	adds	r0, r5, #0
	bl	func_08007874
	adds	r0, r5, #0
	movs	r1, #0
	bl	func_08007B54
	str	r0, [r5, #4]
	ldr	r1, [r6, #4]
	cmp	r1, #4
	bhi	.L0803AD16
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	ldr	r3, [sp, #0x58]
	adds	r4, r3, r0
	cmp	r4, #0
	beq	.L0803AD10
	adds	r1, r4, #0
	mov	r0, sp
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	adds	r4, #0x20
	adds	r0, r4, #0
	bl	func_08007874
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007CD8
	str	r0, [r4, #4]
.L0803AD10:
	ldr	r0, [r6, #4]
	adds	r0, #1
	str	r0, [r6, #4]
.L0803AD16:
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C28
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079E8
	ldr	r3, [sp, #0x64]
	adds	r3, #1
	str	r3, [sp, #0x64]
	ldr	r4, [sp, #0x54]
	cmp	r3, r4
	blo	.L0803ACA0
.L0803AD32:
	ldr	r7, [sp, #0x50]
	cmp	r7, #0
	beq	.L0803AD3C
	cmp	r7, #1
	beq	.L0803AD40
.L0803AD3C:
	movs	r1, #0x10
	b	.L0803AD42
.L0803AD40:
	movs	r1, #0x11
.L0803AD42:
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r2, [r0, #0x48]
	mov	r0, sb
	bl	sub_080D30CC
	adds	r2, r0, #0
	ldr	r1, [sp, #0x60]
	ldr	r0, [r1]
	cmp	r0, #0xf
	bhi	.L0803AD6A
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0803AD62
	strb	r2, [r0]
.L0803AD62:
	ldr	r3, [sp, #0x60]
	ldr	r0, [r3]
	adds	r0, #1
	str	r0, [r3]
.L0803AD6A:
	movs	r4, #0
	mov	r8, r4
	movs	r2, #0
	mov	r7, sb
	ldr	r3, [r7]
	ldr	r0, [sp, #0x54]
	cmp	r8, r0
	bhs	.L0803AD8A
	ldr	r1, [sp, #0x48]
.L0803AD7C:
	ldrh	r0, [r1, #2]
	add	r8, r0
	adds	r1, #4
	adds	r2, #1
	ldr	r4, [sp, #0x54]
	cmp	r2, r4
	blo	.L0803AD7C
.L0803AD8A:
	ldr	r1, [r3, #0x18]
	mov	r0, sb
	bl	sub_080D30C8
	str	r0, [sp, #0x5c]
	mov	r7, sb
	ldr	r0, [r7]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	sub_080D30C8
	mov	sb, r0
	movs	r0, #0
	str	r0, [sp, #0x64]
	ldr	r1, [sp, #0x88]
	cmp	r0, r1
	bhs	.L0803AE2A
	mov	r5, sp
.L0803ADAE:
	mov	r0, sp
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E824
	mov	r2, r8
	cmp	r2, #0
	beq	.L0803ADCE
	bl	sub_080D099C
	mov	r1, r8
	bl	__umodsi3
	b	.L0803ADD0
.L0803ADCE:
	movs	r0, #0
.L0803ADD0:
	cmp	r0, #0
	beq	.L0803ADE4
	movs	r3, #0x10
	ldrsh	r4, [r5, r3]
	lsls	r0, r0, #8
	strh	r0, [r5, #0x10]
	mov	r0, sp
	bl	func_0805E8F0
	strh	r4, [r5, #0x10]
.L0803ADE4:
	add	r4, sp, #0x14
	adds	r0, r4, #0
	mov	r1, sp
	ldr	r2, [sp, #0x5c]
	mov	r3, sb
	bl	func_0803B454
	adds	r2, r6, #0
	adds	r2, #0xe8
	ldr	r1, [r2]
	cmp	r1, #0x1f
	bhi	.L0803AE1E
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L0803AE18
	adds	r1, r4, #0
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [sp, #0x2c]
	str	r1, [r0]
.L0803AE18:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0803AE1E:
	ldr	r4, [sp, #0x64]
	adds	r4, #1
	str	r4, [sp, #0x64]
	ldr	r7, [sp, #0x88]
	cmp	r4, r7
	blo	.L0803ADAE
.L0803AE2A:
	adds	r0, r6, #0
	add	sp, #0x68
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803AEA0, .-func_0803AEA0

@ ============================================================
@ func_0803B0A8   stan 0x0803B0A8   ours 0x0803AE3C (rom 0x03AE3C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B0A8
	.type func_0803B0A8, %function
func_0803B0A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	ldr	r0, [r7]
	ldr	r2, [r0]
	adds	r1, r7, #0
	adds	r1, #0xd4
	ldrb	r1, [r1]
	ldr	r2, [r2, #0x4c]
	bl	sub_080D30CC
	adds	r2, r7, #0
	adds	r2, #0xe8
	ldr	r1, [r2]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r2, r0
	adds	r0, r7, #0
	adds	r0, #0xec
	cmp	r0, r2
	beq	.L0803AE74
.L0803AE6E:
	adds	r0, #0x1c
	cmp	r0, r2
	bne	.L0803AE6E
.L0803AE74:
	adds	r2, r7, #4
	ldr	r1, [r7, #4]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r6, r2, r0
	adds	r5, r2, #4
	cmp	r5, r6
	beq	.L0803AEA2
.L0803AE88:
	adds	r4, r5, #0
	adds	r4, #0x20
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C28
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079E8
	adds	r5, #0x28
	cmp	r5, r6
	bne	.L0803AE88
.L0803AEA2:
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803AEB2
	adds	r0, r7, #0
	bl	sub_08000608
.L0803AEB2:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803B0A8, .-func_0803B0A8

@ ============================================================
@ func_0803B128   stan 0x0803B128   ours 0x0803AEBC (rom 0x03AEBC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B128
	.type func_0803B128, %function
func_0803B128:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	str	r0, [sp, #0x18]
	adds	r7, r1, #0
	adds	r2, r0, #0
	adds	r2, #4
	adds	r5, r2, #4
	ldr	r1, [r0, #4]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r2, r2, r0
	str	r2, [sp, #0x1c]
	cmp	r5, r2
	bne	.L0803AEE6
	b	.L0803B014
.L0803AEE6:
	adds	r0, r5, #0
	adds	r0, #8
	ldr	r4, [r5, #8]
	movs	r6, #0
	cmp	r4, #0
	beq	.L0803AEF4
	ldrh	r6, [r0, #4]
.L0803AEF4:
	adds	r0, r5, #0
	adds	r0, #0x28
	str	r0, [sp, #0x20]
	cmp	r6, #0
	bne	.L0803AF00
	b	.L0803B00A
.L0803AF00:
	subs	r0, #8
	ldr	r1, [r0, #4]
	bl	func_08007D4C
	adds	r2, r0, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x2c]
	adds	r2, r2, r1
	mov	r0, sp
	adds	r1, r4, #0
	adds	r3, r6, #0
	bl	func_08008F0C
	mov	sl, sp
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L0803AF40
	cmp	r1, #0
	beq	.L0803AF34
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AF34:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L0803B00A
	.word	0x06010000
.L0803AF40:
	str	r1, [sp, #0x24]
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r1, [r7]
	ldr	r6, [sp, #0x24]
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L0803AF5A
	adds	r0, r2, #0
.L0803AF5A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0803AF7A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	malloc
	mov	sb, r4
	cmp	r0, #0
	bne	.L0803AF76
	mov	r0, sb
	bl	func_080D3BC0
.L0803AF76:
	ldr	r1, [r7]
	b	.L0803AF7E
.L0803AF7A:
	movs	r0, #0
	mov	sb, r0
.L0803AF7E:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	r3, r8
	adds	r5, #0x28
	str	r5, [sp, #0x20]
	b	.L0803AFA0
.L0803AF8C:
	cmp	r3, #0
	beq	.L0803AF9C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AF9C:
	adds	r2, #0x10
	adds	r3, #0x10
.L0803AFA0:
	ldr	r0, [sp, #0x24]
	cmp	r2, r0
	bne	.L0803AF8C
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L0803AFC2
	cmp	r4, #0
	beq	.L0803AFBE
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AFBE:
	adds	r4, #0x10
	b	.L0803AFE4
.L0803AFC2:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0803AFE2
.L0803AFCA:
	cmp	r2, #0
	beq	.L0803AFDA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AFDA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0803AFCA
.L0803AFE2:
	adds	r4, r2, #0
.L0803AFE4:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0803AFF4
.L0803AFEE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0803AFEE
.L0803AFF4:
	cmp	r1, #0
	beq	.L0803AFFE
	adds	r0, r1, #0
	bl	free
.L0803AFFE:
	mov	r0, sb
	add	r0, r8
	mov	r6, r8
	str	r6, [r7]
	str	r4, [r7, #4]
	str	r0, [r7, #0xc]
.L0803B00A:
	ldr	r5, [sp, #0x20]
	ldr	r0, [sp, #0x1c]
	cmp	r5, r0
	beq	.L0803B014
	b	.L0803AEE6
.L0803B014:
	ldr	r1, [sp, #0x18]
	ldm	r1!, {r0}
	ldr	r3, [r0]
	ldr	r1, [r1, #0x14]
	ldr	r2, [sp, #0x18]
	adds	r2, #0xd4
	ldrb	r2, [r2]
	ldr	r4, [r3, #0x54]
	movs	r3, #1
	bl	sub_080D30D4
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803B128, .-func_0803B128

@ ============================================================
@ func_0803B2A8   stan 0x0803B2A8   ours 0x0803B03C (rom 0x03B03C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B2A8
	.type func_0803B2A8, %function
func_0803B2A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r0, #0xe4
	ldrb	r2, [r0]
	lsls	r1, r2, #4
	ldr	r0, [pc, #0x18]
	adds	r1, r1, r0
	mov	sl, r1
	movs	r7, #0
	movs	r0, #0
	mov	r8, r0
	cmp	r2, #0
	beq	.L0803B064
	cmp	r2, #1
	beq	.L0803B070
.L0803B064:
	movs	r1, #2
	str	r1, [sp]
	b	.L0803B074
	.word	0x11A80000
	.byte	0x0F
	.byte	0x08
.L0803B070:
	movs	r0, #3
	str	r0, [sp]
.L0803B074:
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x18]
	bl	sub_080D30C8
	str	r0, [sp, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x1c]
	bl	sub_080D30C8
	str	r0, [sp, #8]
	adds	r0, r4, #0
	adds	r0, #0xe8
	ldr	r0, [r0]
	mov	sb, r0
	movs	r6, #0
	cmp	r6, sb
	bhs	.L0803B0EA
	adds	r4, #0xec
	lsls	r0, r7, #3
	mov	r1, sl
	adds	r5, r0, r1
.L0803B0A2:
	adds	r0, r4, #0
	bl	func_0805E8F0
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803B0B8
	adds	r0, r4, #0
	ldr	r1, [sp, #4]
	ldr	r2, [sp, #8]
	bl	func_0803B474
.L0803B0B8:
	movs	r0, #1
	add	r8, r0
	ldr	r1, [sp]
	cmp	r8, r1
	blo	.L0803B0D2
	adds	r5, #8
	adds	r7, #1
	cmp	r7, #1
	bls	.L0803B0CE
	mov	r5, sl
	movs	r7, #0
.L0803B0CE:
	movs	r0, #0
	mov	r8, r0
.L0803B0D2:
	ldr	r0, [r4, #0x14]
	ldr	r1, [r5]
	adds	r0, r0, r1
	str	r0, [r4, #0x14]
	ldr	r0, [r4, #0x18]
	ldr	r1, [r5, #4]
	adds	r0, r0, r1
	str	r0, [r4, #0x18]
	adds	r4, #0x1c
	adds	r6, #1
	cmp	r6, sb
	blo	.L0803B0A2
.L0803B0EA:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803B2A8, .-func_0803B2A8

@ ============================================================
@ func_0803B368   stan 0x0803B368   ours 0x0803B0FC (rom 0x03B0FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B368
	.type func_0803B368, %function
func_0803B368:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sb, r0
	str	r1, [sp, #0x14]
	adds	r0, #0xe8
	ldr	r0, [r0]
	lsrs	r3, r0, #1
	mov	r2, sb
	adds	r2, #0xe6
	ldrb	r1, [r2]
	cmp	r1, #0
	beq	.L0803B120
	cmp	r1, #1
	beq	.L0803B128
.L0803B120:
	movs	r4, #0
	mov	sl, r3
	movs	r0, #1
	b	.L0803B12E
.L0803B128:
	adds	r4, r3, #0
	mov	sl, r0
	movs	r0, #0
.L0803B12E:
	strb	r0, [r2]
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x18]
	bl	sub_080D30C8
	str	r0, [sp, #0x18]
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x1c]
	bl	sub_080D30C8
	str	r0, [sp, #0x1c]
	mov	r8, r4
	cmp	r8, sl
	bhs	.L0803B1D2
	mov	r0, sb
	adds	r0, #4
	str	r0, [sp, #0x20]
	lsls	r0, r4, #3
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0xf0
	mov	r1, sb
	adds	r7, r0, r1
	adds	r1, #0xd0
	str	r1, [sp, #0x24]
.L0803B168:
	ldrh	r1, [r7, #8]
	lsls	r1, r1, #2
	ldr	r0, [r7]
	adds	r0, r0, r1
	ldrh	r0, [r0]
	movs	r2, #0x12
	ldrsh	r6, [r7, r2]
	ldr	r1, [sp, #0x18]
	subs	r6, r6, r1
	adds	r6, #8
	movs	r2, #0xff
	ands	r6, r2
	subs	r6, #8
	movs	r1, #0x16
	ldrsh	r5, [r7, r1]
	ldr	r2, [sp, #0x1c]
	subs	r5, r5, r2
	adds	r5, #8
	movs	r1, #0xff
	ands	r5, r1
	subs	r5, #8
	lsls	r4, r0, #2
	adds	r4, r4, r0
	lsls	r4, r4, #3
	adds	r4, #4
	ldr	r2, [sp, #0x20]
	adds	r4, r2, r4
	adds	r0, r4, #0
	adds	r0, #0x20
	ldr	r1, [r0, #4]
	bl	func_08007D4C
	mov	r2, sb
	ldr	r1, [r2]
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r0, [sp, #0x24]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x14]
	adds	r1, r6, #0
	adds	r2, r5, #0
	movs	r3, #0x55
	ldr	r4, [pc, #0x20]
	bl	sub_080D30D4
	adds	r7, #0x1c
	movs	r1, #1
	add	r8, r1
	cmp	r8, sl
	blo	.L0803B168
.L0803B1D2:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x030004DC
	.size func_0803B368, .-func_0803B368

@ ============================================================
@ func_0803B454   stan 0x0803B454   ours 0x0803B1E8 (rom 0x03B1E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B454
	.type func_0803B454, %function
func_0803B454:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	ldm	r1!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldm	r1!, {r5, r6}
	stm	r0!, {r5, r6}
	adds	r0, r4, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	bl	func_0803B474
	adds	r0, r4, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803B454, .-func_0803B454

@ ============================================================
@ func_0803B474   stan 0x0803B474   ours 0x0803B208 (rom 0x03B208)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B474
	.type func_0803B474, %function
func_0803B474:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	bl	sub_080D099C
	movs	r1, #0xf0
	bl	sub_080D0688
	adds	r4, r4, r0
	lsls	r4, r4, #0x10
	str	r4, [r6, #0x14]
	bl	sub_080D099C
	movs	r1, #0xa0
	bl	sub_080D0688
	adds	r5, r5, r0
	lsls	r5, r5, #0x10
	str	r5, [r6, #0x18]
	bl	sub_080D099C
	movs	r1, #0x90
	ands	r1, r0
	adds	r1, #0x60
	strh	r1, [r6, #0x10]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803B474, .-func_0803B474

@ ============================================================
@ func_0803B4B0   stan 0x0803B4B0   ours 0x0803B244 (rom 0x03B244)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B4B0
	.type func_0803B4B0, %function
func_0803B4B0:
	push	{r4, lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r2]
	str	r1, [r2, #4]
	adds	r0, r2, #0
	adds	r0, #8
	movs	r1, #3
	movs	r4, #0
	movs	r3, #1
	rsbs	r3, r3, #0
.L0803B25A:
	strb	r4, [r0]
	adds	r0, #0x18
	subs	r1, #1
	cmp	r1, r3
	bne	.L0803B25A
	adds	r0, r2, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6B28
	.word	0xB088B5F0
	.word	0x1C0D1C06
	.word	0x18504904
	.word	0xD900280C
	.word	0x0080E0D7
	.word	0x18404902
	.word	0x46876800
	.word	0xFFFF00DF
	.word	0x0803B294
	.word	0x0803B2C8
	.word	0x0803B304
	.word	0x0803B33C
	.word	0x0803B3BC
	.word	0x0803B3C8
	.word	0x0803B3C8
	.word	0x0803B3C8
	.word	0x0803B3C8
	.word	0x0803B350
	.word	0x0803B364
	.word	0x0803B3E4
	.word	0x0803B3F0
	.word	0x0803B3FC
	.word	0x30146868
	.word	0xFC2CF7CE
	.word	0x28000600
	.word	0x6868D00C
	.word	0x18404903
	.word	0x07407800
	.word	0xDA052800
	.word	0xE08D4D01
	.word	0x000021C8
	.word	0x080F11D4
	.word	0x49036868
	.word	0xF7D31840
	.word	0x1C05F8E3
	.word	0x0000E083
	.word	0x00001BD8
	.word	0x30146868
	.word	0xFBFEF7CE
	.word	0x2800466F
	.word	0xF05FD003
	.word	0x1C05FC8B
	.word	0x4D07E000
	.word	0xF0981C28
	.word	0x1C04F807
	.word	0xD9002C1F
	.word	0x1C38241F
	.word	0x1C221C29
	.word	0xFF0CF097
	.word	0xE0731939
	.word	0x080F11E0
	.word	0x49036868
	.word	0xF05F1840
	.word	0x1C05FC73
	.word	0x0000E05D
	.word	0x00001C70
	.word	0x49036868
	.word	0xF7D31840
	.word	0x1C05F8B5
	.word	0x0000E053
	.word	0x00001BD8
	.word	0x49086868
	.word	0xF0641840
	.word	0x1C07FD27
	.word	0xD00B2F00
	.word	0x49046868
	.word	0xF0641840
	.word	0xF063FD1F
	.word	0x1C05F8C1
	.word	0x0000E03F
	.word	0x00001CD4
	.word	0x1C284D0A
	.word	0xFFCEF097
	.word	0x2C1F1C04
	.word	0x241FD900
	.word	0x1C294668
	.word	0xF0971C22
	.word	0x4669FED3
	.word	0x70071908
	.word	0x70302001
	.word	0xF0971D30
	.word	0xE043FF95
	.word	0x080F11E4
	.word	0x30146868
	.word	0xFB9CF7CE
	.word	0xE01E1C05
	.word	0x00512401
	.word	0x00C91889
	.word	0x48031949
	.word	0x46681809
	.word	0xFF82F097
	.word	0xE0237034
	.word	0xFFE81490
	.word	0x49016868
	.word	0x0000E00B
	.word	0x000021E0
	.word	0x49016868
	.word	0x0000E005
	.word	0x000021F0
	.word	0x21886868
	.word	0x18450189
	.word	0xF0971C28
	.word	0x1C04FF93
	.word	0xD9002C1F
	.word	0x4668241F
	.word	0x1C221C29
	.word	0xFE98F097
	.word	0x19014668
	.word	0x70082000
	.word	0x70302001
	.word	0x46691D30
	.word	0xFF58F097
	.word	0x4669E006
	.word	0x70082000
	.word	0x1D307030
	.word	0xFF50F097
	.word	0xB0081C30
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_0803B4B0, .-func_0803B4B0

@ ============================================================
@ func_0803B6B8   stan 0x0803B6B8   ours 0x0803B44C (rom 0x03B44C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B6B8
	.type func_0803B6B8, %function
func_0803B6B8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	adds	r0, r5, #0
	bl	strlen
	adds	r4, r0, #0
	cmp	r4, #0x14
	bls	.L0803B464
	movs	r4, #0x14
.L0803B464:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	memcpy
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #3
	adds	r0, r0, r7
	adds	r0, #8
	mov	r1, sp
	bl	strcpy
	add	sp, #0x18
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803B6B8, .-func_0803B6B8

@ ============================================================
@ func_0803B6FC   stan 0x0803B6FC   ours 0x0803B490 (rom 0x03B490)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B6FC
	.type func_0803B6FC, %function
func_0803B6FC:
	push	{r4, lr}
	ldr	r3, [pc, #0x14]
	str	r3, [r0]
	ldr	r4, [r1]
	movs	r3, #0
	str	r3, [r1]
	str	r4, [r0, #4]
	str	r2, [r0, #8]
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6B88
	.size func_0803B6FC, .-func_0803B6FC

@ ============================================================
@ func_0803B718   stan 0x0803B718   ours 0x0803B4AC (rom 0x03B4AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B718
	.type func_0803B718, %function
func_0803B718:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xe9
	lsls	r0, r0, #2
	bl	sub_080005D4
	adds	r5, r0, #0
	ldr	r0, [r4, #4]
	movs	r6, #0
	str	r6, [r4, #4]
	str	r0, [sp, #4]
	ldr	r4, [r4, #8]
	ldr	r0, [pc, #0xf0]
	str	r0, [r5]
	ldr	r0, [pc, #0xf0]
	adds	r1, r5, #0
	stm	r1!, {r0}
	adds	r0, r1, #0
	bl	func_08008444
	adds	r0, r5, #0
	adds	r0, #0xc
	bl	sub_0803EB08
	ldr	r0, [pc, #0xe0]
	str	r0, [r5, #8]
	movs	r0, #0xd6
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [pc, #0xdc]
	str	r0, [r1]
	ldr	r0, [pc, #0xdc]
	str	r0, [r5]
	movs	r0, #0xd7
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [sp, #4]
	str	r6, [sp, #4]
	str	r0, [r1]
	movs	r1, #0xd8
	lsls	r1, r1, #2
	adds	r0, r5, r1
	str	r4, [r0]
	adds	r1, #8
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	movs	r1, #0
	bl	func_08008B54
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #1
	bl	func_08008B54
	movs	r1, #0xdf
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_08008B54
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #3
	bl	func_08008B54
	movs	r1, #0xe1
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #4
	bl	func_08008B54
	movs	r1, #0xe2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	str	r6, [r0]
	str	r6, [r0, #4]
	adds	r1, #8
	adds	r0, r5, r1
	str	r6, [r0, #4]
	adds	r1, #8
	adds	r0, r5, r1
	movs	r2, #0
	strh	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	movs	r0, #0xe8
	lsls	r0, r0, #2
	adds	r1, r5, r0
	movs	r0, #1
	strb	r0, [r1]
	ldr	r1, [pc, #0x54]
	adds	r0, r5, r1
	strb	r2, [r0]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0803B592
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L0803B592:
	str	r5, [sp]
	mov	r0, sp
	str	r0, [sp, #0xc]
	str	r5, [sp, #0x10]
	str	r6, [r0]
	str	r5, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0803B5B0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L0803B5B0:
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E0C
	.word	0x080E6B78
	.word	0x080E6B48
	.word	0x080E6B54
	.word	0x080E6B68
	.word	0x000003A1
	.size func_0803B718, .-func_0803B718

@ ============================================================
@ func_0803B840   stan 0x0803B840   ours 0x0803B5D4 (rom 0x03B5D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B840
	.type func_0803B840, %function
func_0803B840:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldrh	r2, [r4, #0x1c]
	lsls	r2, r2, #0x11
	lsrs	r2, r2, #0x16
	adds	r2, #3
	ldr	r1, [pc, #0x70]
	adds	r0, r1, #0
	ands	r2, r0
	ldr	r0, [r4, #0x1c]
	lsls	r0, r0, #0xd
	lsrs	r0, r0, #0x1c
	lsls	r0, r0, #0xc
	orrs	r2, r0
	lsls	r0, r2, #0x10
	orrs	r2, r0
	ldrb	r1, [r4, #0x1c]
	lsls	r1, r1, #0x1b
	lsrs	r1, r1, #0x10
	movs	r5, #0xc0
	lsls	r5, r5, #0x13
	adds	r1, r1, r5
	str	r2, [sp, #0xc]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x50]
	bl	sub_080D2F04
	ldrb	r0, [r4, #0x1c]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x10
	adds	r0, r0, r5
	ldr	r1, [r4, #0xc]
	ldr	r3, [r4, #0x14]
	ldr	r2, [r4, #0x18]
	str	r2, [sp]
	ldrh	r2, [r4, #0x1c]
	lsls	r2, r2, #0x11
	lsrs	r2, r2, #0x16
	str	r2, [sp, #4]
	ldr	r2, [r4, #0x1c]
	lsls	r2, r2, #0xd
	lsrs	r2, r2, #0x1c
	str	r2, [sp, #8]
	movs	r2, #0
	bl	func_08051320
	ldr	r1, [r4, #0x1c]
	lsls	r1, r1, #0xd
	lsrs	r1, r1, #0x1c
	ldr	r0, [pc, #0x20]
	ldr	r0, [r0]
	lsls	r1, r1, #5
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	adds	r1, r1, r2
	movs	r2, #8
	bl	sub_080D2F04
	movs	r0, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.word	0x010000A0
	.word	0x080F97D4
	.size func_0803B840, .-func_0803B840

@ ============================================================
@ func_0803B8CC   stan 0x0803B8CC   ours 0x0803B660 (rom 0x03B660)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803B8CC
	.type func_0803B8CC, %function
func_0803B8CC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	ip, r0
	ldr	r0, [sp, #0x2c]
	ldr	r5, [sp, #0x30]
	ldr	r4, [sp, #0x34]
	ldr	r6, [sp, #0x38]
	movs	r7, #0
	mov	sb, r7
	mov	r7, ip
	strh	r1, [r7]
	strh	r2, [r7, #2]
	strh	r3, [r7, #4]
	strh	r0, [r7, #6]
	movs	r0, #3
	ands	r5, r0
	ldrb	r0, [r7, #8]
	movs	r1, #4
	rsbs	r1, r1, #0
	mov	r8, r1
	mov	r2, r8
	ands	r2, r0
	orrs	r2, r5
	adds	r0, r4, #0
	movs	r7, #0x1f
	ands	r0, r7
	lsls	r0, r0, #2
	subs	r1, #0x79
	ands	r2, r1
	orrs	r2, r0
	mov	r8, r2
	mov	r0, ip
	strb	r2, [r0, #8]
	lsrs	r1, r4, #3
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #7
	mov	r2, ip
	ldrh	r0, [r2, #8]
	ldr	r3, [pc, #0x158]
	ands	r3, r0
	orrs	r3, r1
	strh	r3, [r2, #8]
	movs	r0, #7
	ands	r4, r0
	lsls	r4, r4, #6
	adds	r4, #0x14
	ldr	r7, [pc, #0x14c]
	str	r7, [sp]
	lsls	r4, r4, #9
	ldr	r5, [r2, #8]
	ldr	r0, [pc, #0x148]
	ands	r5, r0
	orrs	r5, r4
	str	r5, [r2, #8]
	movs	r0, #0xf
	ands	r6, r0
	lsls	r6, r6, #3
	ldrb	r0, [r2, #0xa]
	movs	r1, #0x79
	rsbs	r1, r1, #0
	mov	sl, r1
	mov	r2, sl
	ands	r2, r0
	orrs	r2, r6
	mov	sl, r2
	mov	r6, ip
	strb	r2, [r6, #0xa]
	movs	r0, #0xff
	ldr	r1, [sp, #0x3c]
	ands	r1, r0
	lsls	r1, r1, #7
	ldrh	r2, [r6, #0xa]
	ldr	r0, [pc, #0x120]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r6, #0xa]
	ldrb	r1, [r6, #0xb]
	movs	r0, #0x7f
	ands	r0, r1
	strb	r0, [r6, #0xb]
	ldrb	r1, [r6, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r6, #0xc]
	movs	r7, #0
	strb	r7, [r6, #0xd]
	mov	r2, ip
	adds	r2, #0x10
	mov	r0, sb
	str	r0, [r6, #0x10]
	str	r0, [r2, #4]
	ldr	r0, [pc, #0xfc]
	str	r0, [r2, #8]
	adds	r1, r2, #0
	adds	r1, #0x10
	str	r1, [r2, #0xc]
	mov	r6, sb
	str	r6, [r1, #4]
	ldr	r0, [pc, #0xf0]
	str	r0, [r1, #8]
	mov	r0, ip
	adds	r0, #0x1c
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	lsls	r3, r3, #0x17
	lsrs	r3, r3, #0x1e
	lsls	r5, r5, #0xd
	lsrs	r7, r5, #0x16
	lsls	r3, r3, #9
	adds	r2, r3, r7
	ldr	r0, [pc, #0xdc]
	ldr	r0, [r0]
	lsrs	r5, r0, #5
	movs	r4, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L0803B758
	movs	r4, #1
.L0803B758:
	mov	r1, ip
	adds	r1, #0x2c
	ldr	r0, [pc, #0xcc]
	ldr	r3, [r0]
	lsls	r2, r2, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	mov	r6, sb
	mov	r0, ip
	str	r6, [r0, #0x2c]
	str	r6, [r1, #4]
	ldr	r0, [pc, #0xbc]
	str	r0, [r1, #8]
	str	r3, [r1, #0xc]
	str	r2, [r1, #0x10]
	strb	r5, [r1, #0x14]
	strb	r4, [r1, #0x15]
	movs	r2, #0
	strb	r2, [r1, #0x16]
	mov	r6, ip
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	cmp	r0, #0
	bge	.L0803B78C
	adds	r0, #7
.L0803B78C:
	asrs	r0, r0, #3
	str	r0, [sp, #4]
	mov	r2, ip
	movs	r0, #2
	ldrsh	r6, [r2, r0]
	cmp	r6, #0
	bge	.L0803B79C
	adds	r6, #7
.L0803B79C:
	asrs	r6, r6, #3
	str	r6, [sp, #8]
	mov	r1, ip
	ldrh	r4, [r1, #4]
	lsrs	r4, r4, #3
	ldrh	r1, [r1, #6]
	lsrs	r1, r1, #3
	mov	r2, r8
	lsls	r3, r2, #0x19
	lsrs	r3, r3, #0x1b
	mov	r6, sl
	lsls	r5, r6, #0x19
	mov	r2, ip
	adds	r2, #0x44
	mov	r0, sb
	mov	r6, ip
	str	r0, [r6, #0x44]
	str	r0, [r2, #4]
	ldr	r0, [pc, #0x70]
	str	r0, [r2, #8]
	ldr	r0, [sp, #4]
	str	r0, [r2, #0xc]
	ldr	r6, [sp, #8]
	str	r6, [r2, #0x10]
	str	r4, [r2, #0x14]
	str	r1, [r2, #0x18]
	movs	r0, #0x1f
	ands	r3, r0
	ldrb	r1, [r2, #0x1c]
	subs	r0, #0x3f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2, #0x1c]
	ldr	r1, [sp]
	ands	r7, r1
	lsls	r3, r7, #5
	ldrh	r1, [r2, #0x1c]
	ldr	r0, [pc, #0x50]
	ands	r0, r1
	orrs	r0, r3
	strh	r0, [r2, #0x1c]
	lsrs	r5, r5, #0x1c
	lsls	r5, r5, #0xf
	ldr	r0, [r2, #0x1c]
	ldr	r1, [pc, #0x44]
	ands	r0, r1
	orrs	r0, r5
	str	r0, [r2, #0x1c]
	mov	r0, ip
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE7F
	.word	0x000003FF
	.word	0xFFF801FF
	.word	0xFFFF807F
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x080F97D0
	.word	0x080F97CC
	.word	0x080E6BA8
	.word	0x080E6B98
	.word	0xFFFF801F
	.word	0xFFF87FFF
	.size func_0803B8CC, .-func_0803B8CC

@ ============================================================
@ func_0803BAAC   stan 0x0803BAAC   ours 0x0803B840 (rom 0x03B840)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BAAC
	.type func_0803BAAC, %function
func_0803BAAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	mov	sb, r1
	adds	r4, r2, #0
	mov	sl, r3
	ldrb	r2, [r7, #0xb]
	lsrs	r1, r2, #7
	ldrb	r0, [r7, #0xc]
	movs	r3, #0x7f
	ands	r0, r3
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #1
	beq	.L0803B870
	cmp	r0, #1
	ble	.L0803B8AC
	cmp	r0, #2
	beq	.L0803B890
	b	.L0803B8AC
.L0803B870:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #8
	bls	.L0803B88C
	movs	r0, #0x80
	orrs	r0, r2
	strb	r0, [r7, #0xb]
	ldrb	r1, [r7, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r7, #0xc]
	b	.L0803B8AC
.L0803B88C:
	adds	r0, #1
	b	.L0803B8AA
.L0803B890:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #0
	bne	.L0803B8A8
	adds	r0, r3, #0
	ands	r0, r2
	strb	r0, [r7, #0xb]
	ldrb	r1, [r7, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7, #0xc]
	b	.L0803B8AC
.L0803B8A8:
	subs	r0, #1
.L0803B8AA:
	strb	r0, [r7, #0xd]
.L0803B8AC:
	adds	r3, r7, #0
	adds	r3, #0x10
	movs	r2, #0
	adds	r1, r3, #0
	adds	r1, #0x10
	ldr	r0, [r3, #0xc]
	cmp	r0, r1
	bne	.L0803B8BE
	movs	r2, #1
.L0803B8BE:
	cmp	r2, #0
	bne	.L0803B8CE
	ldr	r0, [r4, #8]
	ldr	r2, [r0, #0x1c]
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	sub_080D30CC
.L0803B8CE:
	ldrb	r0, [r7, #0xb]
	lsrs	r0, r0, #7
	ldrb	r1, [r7, #0xc]
	movs	r2, #0x7f
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r0
	cmp	r1, #0
	bne	.L0803B8E2
	b	.L0803BA3C
.L0803B8E2:
	movs	r0, #0
	mov	r8, r0
	ldrb	r4, [r7, #8]
	lsls	r2, r4, #0x1e
	lsrs	r2, r2, #0x1e
	movs	r0, #0x80
	lsls	r0, r0, #1
	lsls	r0, r2
	movs	r3, #0x80
	lsls	r3, r3, #6
	adds	r1, r3, #0
	orrs	r0, r1
	mov	r5, sb
	ldrh	r1, [r5]
	orrs	r0, r1
	strh	r0, [r5]
	lsls	r3, r2, #1
	lsls	r2, r2, #2
	mov	r5, sp
	ldrh	r1, [r7, #8]
	lsls	r1, r1, #0x17
	lsrs	r1, r1, #0x1e
	lsls	r1, r1, #2
	lsls	r0, r4, #0x19
	lsrs	r0, r0, #0x1b
	lsls	r0, r0, #8
	orrs	r1, r0
	movs	r0, #0x40
	orrs	r1, r0
	strh	r1, [r5]
	adds	r3, #8
	add	r3, sb
	strh	r1, [r3]
	mov	r0, sp
	mov	r1, r8
	strh	r1, [r0]
	adds	r0, r2, #0
	adds	r0, #0x10
	add	r0, sb
	strh	r1, [r0]
	mov	r1, sp
	ldrh	r5, [r7, #2]
	rsbs	r0, r5, #0
	strh	r0, [r1]
	adds	r2, #0x12
	add	r2, sb
	strh	r0, [r2]
	ldrb	r6, [r7, #0xd]
	strb	r4, [r1, #4]
	cmp	r6, #8
	bls	.L0803B970
	mov	r3, sp
	ldrh	r0, [r7]
	lsls	r2, r0, #8
	ldrh	r1, [r7, #4]
	adds	r0, r0, r1
	orrs	r2, r0
	strh	r2, [r3]
	mov	r0, sb
	adds	r0, #0x40
	strh	r2, [r0]
	mov	r2, sp
	lsls	r1, r5, #8
	ldrh	r0, [r7, #6]
	adds	r0, r5, r0
	orrs	r1, r0
	strh	r1, [r2]
	mov	r0, sb
	adds	r0, #0x44
	strh	r1, [r0]
	b	.L0803B9D8
.L0803B970:
	ldrh	r4, [r7, #6]
	adds	r0, r4, #0
	muls	r0, r6, r0
	movs	r1, #9
	bl	__udivsi3
	mov	r8, r0
	movs	r2, #2
	ldrsh	r5, [r7, r2]
	adds	r4, r5, r4
	adds	r5, r5, r4
	lsrs	r0, r5, #0x1f
	adds	r5, r5, r0
	asrs	r5, r5, #1
	mov	r3, r8
	lsrs	r0, r3, #0x1f
	add	r0, r8
	asrs	r0, r0, #1
	subs	r5, r5, r0
	ldrh	r4, [r7, #4]
	adds	r0, r4, #0
	muls	r0, r6, r0
	movs	r1, #9
	bl	__udivsi3
	movs	r1, #0
	ldrsh	r2, [r7, r1]
	adds	r4, r2, r4
	adds	r2, r2, r4
	lsrs	r1, r2, #0x1f
	adds	r2, r2, r1
	asrs	r2, r2, #1
	lsrs	r1, r0, #0x1f
	adds	r1, r0, r1
	asrs	r1, r1, #1
	subs	r2, r2, r1
	mov	r3, sp
	lsls	r1, r2, #8
	adds	r2, r2, r0
	orrs	r1, r2
	strh	r1, [r3]
	mov	r0, sb
	adds	r0, #0x40
	strh	r1, [r0]
	mov	r1, sp
	lsls	r0, r5, #8
	add	r5, r8
	orrs	r0, r5
	strh	r0, [r1]
	mov	r1, sb
	adds	r1, #0x44
	strh	r0, [r1]
.L0803B9D8:
	mov	r0, sp
	movs	r1, #0x3f
	strh	r1, [r0]
	mov	r3, sb
	adds	r3, #0x48
	strh	r1, [r3]
	mov	r2, sp
	ldrb	r4, [r2, #4]
	lsls	r0, r4, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r4, #1
	lsls	r4, r0
	bics	r1, r4
	strh	r1, [r2]
	mov	r0, sb
	adds	r0, #0x4a
	strh	r1, [r0]
	ldrh	r0, [r7, #0xa]
	lsls	r0, r0, #0x11
	lsrs	r2, r0, #0x18
	cmp	r2, #2
	bne	.L0803BA14
	ldrh	r0, [r3]
	movs	r1, #0x20
	orrs	r0, r1
	strh	r0, [r3]
	ldr	r0, [pc, #0x28]
	orrs	r4, r0
	mov	r5, sb
	str	r4, [r5, #0x50]
.L0803BA14:
	cmp	r2, #1
	bne	.L0803BA6C
	adds	r3, r7, #0
	adds	r3, #0x2c
	ldr	r1, [r7, #0x2c]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803BA6C
	mov	r1, sl
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	mov	r0, sl
	adds	r1, r3, #0
	bl	sub_080D30CC
	b	.L0803BA6C
	.word	0x3F400000
	.byte	0x08
	.byte	0x08
.L0803BA3C:
	ldrb	r0, [r7, #8]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #0x80
	lsls	r1, r1, #1
	lsls	r1, r0
	mov	r2, sb
	ldrh	r0, [r2]
	bics	r0, r1
	strh	r0, [r2]
	adds	r3, r7, #0
	adds	r3, #0x2c
	ldr	r1, [r7, #0x2c]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803BA6C
	mov	r4, sl
	ldr	r0, [r4, #8]
	ldr	r2, [r0, #0x14]
	mov	r0, sl
	adds	r1, r3, #0
	bl	sub_080D30CC
.L0803BA6C:
	ldrb	r1, [r7, #0xb]
	lsrs	r1, r1, #7
	ldrb	r0, [r7, #0xc]
	movs	r2, #0x7f
	ands	r0, r2
	lsls	r0, r0, #1
	orrs	r0, r1
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803BAAC, .-func_0803BAAC

@ ============================================================
@ func_0803BCF8   stan 0x0803BCF8   ours 0x0803BA8C (rom 0x03BA8C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BCF8
	.type func_0803BCF8, %function
func_0803BCF8:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	ldrb	r0, [r4, #0xb]
	lsrs	r0, r0, #7
	ldrb	r1, [r4, #0xc]
	movs	r2, #0x7f
	ands	r1, r2
	lsls	r5, r1, #1
	orrs	r5, r0
	cmp	r5, #0
	bne	.L0803BAC6
	ldrh	r0, [r4, #0xa]
	lsls	r0, r0, #0x11
	lsrs	r0, r0, #0x18
	adds	r6, r4, #0
	adds	r6, #0x10
	cmp	r0, #1
	beq	.L0803BABA
	adds	r1, r4, #0
	adds	r1, #0x2c
	adds	r0, r6, #0
	bl	func_08009940
.L0803BABA:
	adds	r1, r4, #0
	adds	r1, #0x44
	adds	r0, r6, #0
	bl	func_08009940
	strb	r5, [r4, #0xd]
.L0803BAC6:
	ldrb	r3, [r4, #0xb]
	lsrs	r0, r3, #7
	ldrb	r1, [r4, #0xc]
	movs	r2, #0x7f
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r0
	cmp	r1, #0
	blt	.L0803BAEC
	cmp	r1, #2
	bgt	.L0803BAEC
	movs	r0, #0x80
	orrs	r0, r3
	strb	r0, [r4, #0xb]
	ldrb	r1, [r4, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #0xc]
.L0803BAEC:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803BCF8, .-func_0803BCF8

@ ============================================================
@ func_0803BD60   stan 0x0803BD60   ours 0x0803BAF4 (rom 0x03BAF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BD60
	.type func_0803BD60, %function
func_0803BD60:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0803BCF8
	ldrb	r0, [r4, #0xb]
	movs	r1, #0x80
	orrs	r0, r1
	strb	r0, [r4, #0xb]
	ldrb	r1, [r4, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r4, #0xc]
	movs	r0, #9
	strb	r0, [r4, #0xd]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803BD60, .-func_0803BD60

@ ============================================================
@ func_0803BD88   stan 0x0803BD88   ours 0x0803BB1C (rom 0x03BB1C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BD88
	.type func_0803BD88, %function
func_0803BD88:
	push	{r4, lr}
	adds	r2, r0, #0
	ldrb	r3, [r2, #0xb]
	lsrs	r1, r3, #7
	ldrb	r0, [r2, #0xc]
	movs	r4, #0x7f
	ands	r0, r4
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #0
	beq	.L0803BB46
	adds	r0, r4, #0
	ands	r0, r3
	strb	r0, [r2, #0xb]
	ldrb	r1, [r2, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r2, #0xc]
.L0803BB46:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803BD88, .-func_0803BD88

@ ============================================================
@ func_0803BDB8   stan 0x0803BDB8   ours 0x0803BB4C (rom 0x03BB4C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BDB8
	.type func_0803BDB8, %function
func_0803BDB8:
	push	{r4, lr}
	adds	r2, r0, #0
	ldrb	r3, [r2, #0xb]
	lsrs	r1, r3, #7
	ldrb	r0, [r2, #0xc]
	movs	r4, #0x7f
	ands	r0, r4
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #0
	beq	.L0803BB72
	adds	r0, r4, #0
	ands	r0, r3
	strb	r0, [r2, #0xb]
	ldrb	r1, [r2, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2, #0xc]
.L0803BB72:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x80428001
	.word	0x00004770
	.size func_0803BDB8, .-func_0803BDB8

@ ============================================================
@ func_0803BDEC   stan 0x0803BDEC   ours 0x0803BB80 (rom 0x03BB80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BDEC
	.type func_0803BDEC, %function
func_0803BDEC:
	ldrh	r3, [r0]
	adds	r3, r3, r1
	strh	r3, [r0]
	ldrh	r1, [r0, #2]
	adds	r1, r1, r2
	strh	r1, [r0, #2]
	bx	lr
	movs	r0, r0
	.size func_0803BDEC, .-func_0803BDEC

@ ============================================================
@ func_0803BDFC   stan 0x0803BDFC   ours 0x0803BB90 (rom 0x03BB90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BDFC
	.type func_0803BDFC, %function
func_0803BDFC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r4, r0, #0
	mov	r8, r1
	mov	sb, r2
	mov	sl, r3
	ldr	r5, [sp, #0x34]
	ldr	r6, [sp, #0x38]
	ldr	r7, [sp, #0x3c]
	ldr	r0, [pc, #0x34]
	str	r0, [r4, #4]
	movs	r0, #0x64
	bl	sub_080005D4
	str	r5, [sp]
	str	r6, [sp, #4]
	str	r7, [sp, #8]
	ldr	r1, [sp, #0x40]
	str	r1, [sp, #0xc]
	ldr	r1, [sp, #0x44]
	str	r1, [sp, #0x10]
	mov	r1, r8
	mov	r2, sb
	mov	r3, sl
	bl	func_0803B8CC
	str	r0, [r4]
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6BB8
	.size func_0803BDFC, .-func_0803BDFC

@ ============================================================
@ func_0803BE50   stan 0x0803BE50   ours 0x0803BBE4 (rom 0x03BBE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BE50
	.type func_0803BE50, %function
func_0803BE50:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #4]
	ldr	r4, [r5]
	cmp	r4, #0
	beq	.L0803BC18
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #2
	bl	func_080098AC
	adds	r0, r4, #0
	adds	r0, #0x2c
	movs	r1, #2
	bl	func_080098AC
	adds	r0, r4, #0
	adds	r0, #0x10
	movs	r1, #2
	bl	func_080098DC
	adds	r0, r4, #0
	bl	sub_08000608
.L0803BC18:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L0803BC26
	adds	r0, r5, #0
	bl	sub_08000608
.L0803BC26:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E6BB8
	.size func_0803BE50, .-func_0803BE50

@ ============================================================
@ func_0803BE9C   stan 0x0803BE9C   ours 0x0803BC30 (rom 0x03BC30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BE9C
	.type func_0803BE9C, %function
func_0803BE9C:
	ldr	r0, [r0]
	ldrb	r2, [r0, #0xb]
	lsrs	r2, r2, #7
	ldrb	r0, [r0, #0xc]
	movs	r1, #0x7f
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	bx	lr
	movs	r0, r0
	.size func_0803BE9C, .-func_0803BE9C

@ ============================================================
@ func_0803BEB0   stan 0x0803BEB0   ours 0x0803BC44 (rom 0x03BC44)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEB0
	.type func_0803BEB0, %function
func_0803BEB0:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BAAC
	pop	{r1}
	bx	r1
	.size func_0803BEB0, .-func_0803BEB0

@ ============================================================
@ func_0803BEBC   stan 0x0803BEBC   ours 0x0803BC50 (rom 0x03BC50)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEBC
	.type func_0803BEBC, %function
func_0803BEBC:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BCF8
	pop	{r0}
	bx	r0
	.size func_0803BEBC, .-func_0803BEBC

@ ============================================================
@ func_0803BEC8   stan 0x0803BEC8   ours 0x0803BC5C (rom 0x03BC5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEC8
	.type func_0803BEC8, %function
func_0803BEC8:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BD60
	pop	{r0}
	bx	r0
	.size func_0803BEC8, .-func_0803BEC8

@ ============================================================
@ func_0803BED4   stan 0x0803BED4   ours 0x0803BC68 (rom 0x03BC68)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BED4
	.type func_0803BED4, %function
func_0803BED4:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BD88
	pop	{r0}
	bx	r0
	.size func_0803BED4, .-func_0803BED4

@ ============================================================
@ func_0803BEE0   stan 0x0803BEE0   ours 0x0803BC74 (rom 0x03BC74)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEE0
	.type func_0803BEE0, %function
func_0803BEE0:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BDB8
	pop	{r0}
	bx	r0
	.size func_0803BEE0, .-func_0803BEE0

@ ============================================================
@ func_0803BEEC   stan 0x0803BEEC   ours 0x0803BC80 (rom 0x03BC80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEEC
	.type func_0803BEEC, %function
func_0803BEEC:
	ldr	r0, [r0]
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	bx	lr
	.size func_0803BEEC, .-func_0803BEEC

@ ============================================================
@ func_0803BEF4   stan 0x0803BEF4   ours 0x0803BC88 (rom 0x03BC88)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEF4
	.type func_0803BEF4, %function
func_0803BEF4:
	ldr	r0, [r0]
	movs	r1, #2
	ldrsh	r0, [r0, r1]
	bx	lr
	.size func_0803BEF4, .-func_0803BEF4

@ ============================================================
@ func_0803BEFC   stan 0x0803BEFC   ours 0x0803BC90 (rom 0x03BC90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BEFC
	.type func_0803BEFC, %function
func_0803BEFC:
	push	{lr}
	ldr	r0, [r0]
	bl	sub_0803BB78
	pop	{r0}
	bx	r0
	.size func_0803BEFC, .-func_0803BEFC

@ ============================================================
@ func_0803BF08   stan 0x0803BF08   ours 0x0803BC9C (rom 0x03BC9C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BF08
	.type func_0803BF08, %function
func_0803BF08:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BDEC
	pop	{r0}
	bx	r0
	.word	0x9C05B5F0
	.word	0x9E066184
	.word	0x9F089D07
	.word	0x60042400
	.word	0x4C106044
	.word	0x60C16084
	.word	0x61436102
	.word	0x400E211F
	.word	0x21207F02
	.word	0x40114249
	.word	0x77014331
	.word	0x1C114A0A
	.word	0x016D400D
	.word	0x49098B82
	.word	0x43294011
	.word	0x210F8381
	.word	0x03FB400F
	.word	0x4A0669C1
	.word	0x43194011
	.word	0xBCF061C1
	.word	0x4708BC02
	.word	0x080E6B98
	.word	0x000003FF
	.word	0xFFFF801F
	.word	0xFFF87FFF
	.size func_0803BF08, .-func_0803BF08

@ ============================================================
@ func_0803BF78   stan 0x0803BF78   ours 0x0803BD0C (rom 0x03BD0C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BF78
	.type func_0803BF78, %function
func_0803BF78:
	push	{r4, r5, r6, lr}
	sub	sp, #0x14
	adds	r4, r0, #0
	ldr	r5, [sp, #0x24]
	ldr	r6, [sp, #0x28]
	movs	r0, #0x18
	str	r0, [sp]
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #0xc]
	str	r5, [sp, #0x10]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0x88
	movs	r3, #0xf0
	bl	func_0803BDFC
	ldr	r0, [pc, #0x24]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	bl	sub_080005D4
	bl	func_080E0A94
	str	r0, [r4, #8]
	movs	r0, #0
	strb	r6, [r4, #0xc]
	strb	r0, [r4, #0xd]
	movs	r0, #1
	strb	r0, [r4, #0xe]
	strb	r0, [r4, #0xf]
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6BE4
	.word	0x0000041C
	.size func_0803BF78, .-func_0803BF78

@ ============================================================
@ func_0803BFC8   stan 0x0803BFC8   ours 0x0803BD5C (rom 0x03BD5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803BFC8
	.type func_0803BFC8, %function
func_0803BFC8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #4]
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L0803BD72
	movs	r1, #3
	bl	func_080E0C38
.L0803BD72:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0803BE50
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6BE4
	.word	0xB083B530
	.word	0x9D079C06
	.word	0x95019400
	.word	0x94022400
	.word	0xF812F000
	.word	0xBC30B003
	.word	0x4708BC02
	.size func_0803BFC8, .-func_0803BFC8

@ ============================================================
@ func_0803C00C   stan 0x0803C00C   ours 0x0803BDA0 (rom 0x03BDA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C00C
	.type func_0803C00C, %function
func_0803C00C:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	ldr	r4, [sp, #0x1c]
	ldr	r5, [sp, #0x20]
	ldr	r6, [sp, #0x24]
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	bl	func_0803C028
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803C00C, .-func_0803C00C

@ ============================================================
@ func_0803C028   stan 0x0803C028   ours 0x0803BDBC (rom 0x03BDBC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C028
	.type func_0803C028, %function
func_0803C028:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x74
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r2, [sp, #0x44]
	adds	r1, r3, #0
	ldr	r3, [sp, #0x98]
	ldr	r5, [sp, #0x9c]
	ldr	r2, [sp, #0x94]
	bl	func_0803BEB0
	str	r0, [sp, #0x48]
	cmp	r0, #0
	bge	.L0803BDE2
	b	.L0803C29A
.L0803BDE2:
	cmp	r0, #2
	bgt	.L0803BDE8
	b	.L0803C29A
.L0803BDE8:
	cmp	r0, #3
	beq	.L0803BDEE
	b	.L0803C29A
.L0803BDEE:
	movs	r0, #0
	str	r0, [sp, #0x4c]
	ldrb	r0, [r7, #0xf]
	cmp	r0, #0
	beq	.L0803BE70
	ldrh	r3, [r4, #8]
	adds	r2, r3, #0
	lsls	r1, r2, #0x1a
	lsrs	r1, r1, #0x1f
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	beq	.L0803BE5C
	movs	r0, #0x20
	ands	r0, r2
	cmp	r0, #0
	beq	.L0803BE20
	ldrb	r0, [r7, #0xc]
	cmp	r0, #0
	bne	.L0803BE1C
	movs	r0, #6
	b	.L0803BE38
.L0803BE1C:
	subs	r0, #1
	b	.L0803BE38
.L0803BE20:
	movs	r0, #0x10
	ands	r2, r0
	cmp	r2, #0
	beq	.L0803BE3A
	ldrb	r0, [r7, #0xc]
	cmp	r0, #6
	bne	.L0803BE36
	add	r1, sp, #0x4c
	ldrb	r1, [r1]
	strb	r1, [r7, #0xc]
	b	.L0803BE3A
.L0803BE36:
	adds	r0, #1
.L0803BE38:
	strb	r0, [r7, #0xc]
.L0803BE3A:
	cmp	r5, #0
	beq	.L0803BE46
	adds	r0, r5, #0
	movs	r1, #0xcb
	bl	func_08008B6C
.L0803BE46:
	ldr	r0, [pc, #0x10]
	ldrb	r1, [r7, #0xc]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r1, [r1]
	str	r1, [sp, #0x4c]
	movs	r0, #0x14
	strb	r0, [r7, #0xe]
	b	.L0803BE70
	.word	0x080F1290
.L0803BE5C:
	movs	r0, #1
	ands	r3, r0
	cmp	r3, #0
	beq	.L0803BE70
	cmp	r5, #0
	beq	.L0803BE70
	adds	r0, r5, #0
	movs	r1, #0xc5
	bl	func_08008B6C
.L0803BE70:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #0
	beq	.L0803BED6
	ldr	r4, [r7, #8]
	ldr	r0, [r4, #0x50]
	ldr	r1, [r0, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0x2c]
	lsls	r2, r2, #2
	ldr	r0, [r0, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	ldr	r5, [sp, #0x14]
	adds	r0, r4, #0
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C0
	adds	r2, r0, #0
	add	r1, sp, #0x14
	ldr	r0, [sp, #0x14]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803BEAA
	ldrh	r3, [r1, #4]
.L0803BEAA:
	adds	r1, r4, #0
	adds	r1, #0x38
	lsls	r0, r2, #5
	ldr	r2, [pc, #0x3b0]
	adds	r0, r0, r2
	str	r5, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r3, [r1, #0x14]
	ldr	r3, [sp, #0x94]
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r3, #0
	bl	sub_080D30CC
	ldr	r1, [pc, #0x3a0]
	ldrb	r0, [r7, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #0x4c]
	movs	r0, #0
	strb	r0, [r7, #0xd]
.L0803BED6:
	ldrb	r0, [r7, #0xe]
	subs	r0, #1
	strb	r0, [r7, #0xe]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803BEE6
	movs	r0, #0x28
	strb	r0, [r7, #0xe]
.L0803BEE6:
	ldrb	r0, [r7, #0xe]
	cmp	r0, #0x13
	bhi	.L0803BFE2
	ldr	r0, [r7, #8]
	ldrb	r1, [r7, #0xc]
	lsls	r1, r1, #4
	adds	r1, #0x10
	mov	r8, r1
	ldr	r4, [r0, #0x50]
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C0
	adds	r6, r4, #0
	mov	sb, r0
	adds	r5, r6, #0
	adds	r5, #0x20
	adds	r0, r5, #0
	bl	func_0805E8F0
	adds	r4, r0, #0
	lsls	r4, r4, #0x1e
	lsrs	r4, r4, #0x1f
	ldr	r1, [r6, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	cmp	r4, #0
	beq	.L0803BF62
	ldr	r4, [sp, #0xc]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D4C
	adds	r2, r0, #0
	add	r1, sp, #0xc
	ldr	r0, [sp, #0xc]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803BF46
	ldrh	r3, [r1, #4]
.L0803BF46:
	adds	r1, r6, #0
	adds	r1, #8
	lsls	r0, r2, #5
	ldr	r5, [pc, #0x31c]
	adds	r0, r0, r5
	str	r4, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r3, [r1, #0x14]
	ldr	r2, [sp, #0x94]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x94]
	bl	sub_080D30CC
.L0803BF62:
	ldr	r0, [sp, #4]
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [sp, #0x24]
	str	r1, [sp, #0x28]
	ldr	r3, [sp, #0x24]
	lsls	r0, r3, #7
	lsrs	r0, r0, #0x17
	add	r0, r8
	ldr	r1, [pc, #0x2f8]
	ands	r0, r1
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0x2f8]
	ands	r2, r3
	orrs	r2, r0
	str	r2, [sp, #0x24]
	add	r4, sp, #0x24
	ldrb	r0, [r4]
	adds	r0, #0x96
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x2e8]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x24]
	mov	r3, sb
	lsls	r1, r3, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #0xf
	ands	r1, r0
	lsls	r1, r1, #0xc
	ldr	r2, [pc, #0x2d8]
	ldr	r0, [r4, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r4, #4]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D4C
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x2c8]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	movs	r0, #0x80
	lsls	r0, r0, #5
	ldr	r1, [sp, #0x24]
	orrs	r1, r0
	str	r1, [sp, #0x24]
	ldr	r5, [sp, #0x44]
	ldrb	r2, [r5]
	cmp	r2, #0x7f
	bhi	.L0803BFE2
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r5, r0
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r5]
.L0803BFE2:
	ldr	r0, [r7, #8]
	mov	sl, r0
	movs	r1, #0
	mov	sb, r1
	mov	r2, sp
	adds	r2, #0x2c
	str	r2, [sp, #0x60]
	ldr	r3, [sp, #0x4c]
	rsbs	r3, r3, #0
	str	r3, [sp, #0x68]
	mov	r4, sp
	adds	r4, #0x3c
	str	r4, [sp, #0x64]
	movs	r5, #0x10
	str	r5, [sp, #0x6c]
.L0803C000:
	mov	r1, sb
	lsls	r0, r1, #2
	add	r0, sl
	ldr	r4, [r0, #0x54]
	mov	r0, sl
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C0
	adds	r6, r4, #0
	mov	r8, r0
	adds	r5, r6, #0
	adds	r5, #0x20
	adds	r0, r5, #0
	bl	func_0805E8F0
	adds	r4, r0, #0
	lsls	r4, r4, #0x1e
	lsrs	r4, r4, #0x1f
	ldr	r1, [r6, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	cmp	r4, #0
	beq	.L0803C074
	ldr	r4, [sp, #0xc]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D4C
	adds	r2, r0, #0
	add	r1, sp, #0xc
	ldr	r0, [sp, #0xc]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803C058
	ldrh	r3, [r1, #4]
.L0803C058:
	adds	r1, r6, #0
	adds	r1, #8
	lsls	r0, r2, #5
	ldr	r2, [pc, #0x20c]
	adds	r0, r0, r2
	str	r4, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r3, [r1, #0x14]
	ldr	r3, [sp, #0x94]
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r3, #0
	bl	sub_080D30CC
.L0803C074:
	ldr	r0, [sp, #4]
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [sp, #0x2c]
	str	r1, [sp, #0x30]
	ldr	r3, [sp, #0x2c]
	lsls	r0, r3, #7
	lsrs	r0, r0, #0x17
	ldr	r4, [sp, #0x6c]
	adds	r0, r0, r4
	ldr	r1, [pc, #0x1e4]
	ands	r0, r1
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0x1e4]
	ands	r2, r3
	orrs	r2, r0
	str	r2, [sp, #0x2c]
	ldr	r5, [sp, #0x60]
	ldrb	r1, [r5]
	adds	r1, #0x96
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r0, [pc, #0x1d4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x2c]
	mov	r0, r8
	lsls	r1, r0, #0x10
	lsrs	r1, r1, #0x10
	movs	r2, #0xf
	ands	r1, r2
	lsls	r1, r1, #0xc
	add	r4, sp, #0x2c
	ldr	r0, [r4, #4]
	ldr	r3, [pc, #0x1c0]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r4, #4]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D4C
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x1b0]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	ldr	r1, [sp, #0x2c]
	movs	r5, #0x80
	lsls	r5, r5, #5
	orrs	r1, r5
	str	r1, [sp, #0x2c]
	ldr	r0, [sp, #0x44]
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C0FA
	lsls	r0, r2, #3
	adds	r0, #4
	ldr	r3, [sp, #0x44]
	adds	r0, r3, r0
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0803C0FA:
	ldr	r4, [sp, #0x6c]
	adds	r4, #0x10
	str	r4, [sp, #0x6c]
	movs	r5, #1
	add	sb, r5
	mov	r0, sb
	cmp	r0, #6
	bhi	.L0803C10C
	b	.L0803C000
.L0803C10C:
	ldr	r7, [r7, #8]
	mov	r8, r7
	ldr	r1, [sp, #0x4c]
	cmp	r1, #0
	beq	.L0803C144
	add	r0, sp, #0x34
	movs	r4, #0xc
	movs	r5, #2
	strh	r4, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x34]
	mov	r6, r8
	adds	r6, #0x74
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_0804E7A0
	add	r0, sp, #0x38
	strh	r4, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x38]
	ldr	r2, [sp, #0x4c]
	str	r2, [sp]
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E8F0
.L0803C144:
	mov	r0, r8
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C0
	ldr	r3, [sp, #0x68]
	ldr	r4, [sp, #0x4c]
	orrs	r3, r4
	mov	r5, r8
	adds	r5, #0x70
	str	r5, [sp, #0x50]
	lsrs	r1, r3, #0x1f
	str	r1, [sp, #0x54]
	movs	r1, #0
	movs	r2, #0
	str	r1, [sp, #0x3c]
	str	r2, [sp, #0x40]
	ldr	r2, [pc, #0x11c]
	ldr	r1, [sp, #0x3c]
	ands	r1, r2
	movs	r2, #0x80
	lsls	r2, r2, #0x18
	orrs	r1, r2
	ldr	r2, [pc, #0x114]
	ands	r1, r2
	movs	r2, #0x80
	lsls	r2, r2, #7
	orrs	r1, r2
	str	r1, [sp, #0x3c]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r3, [sp, #0x64]
	ldr	r1, [r3, #4]
	ldr	r4, [pc, #0xec]
	ands	r1, r4
	orrs	r1, r0
	str	r1, [r3, #4]
	ldr	r0, [sp, #0x3c]
	ldr	r5, [pc, #0xe0]
	ands	r0, r5
	movs	r1, #0x8e
	orrs	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	str	r0, [sp, #0x3c]
	movs	r4, #0
	mov	r2, r8
	adds	r2, #0x74
	str	r2, [sp, #0x58]
.L0803C1AE:
	lsls	r0, r4, #3
	ldr	r3, [sp, #0x50]
	adds	r0, r0, r3
	movs	r5, #0xc1
	lsls	r5, r5, #2
	adds	r0, r0, r5
	ldr	r1, [r0, #4]
	bl	func_08007D4C
	mov	r8, r0
	lsls	r0, r4, #5
	mov	sl, r0
	adds	r1, r4, #1
	str	r1, [sp, #0x5c]
	ldr	r2, [sp, #0x54]
	cmp	r2, #0
	beq	.L0803C22C
	movs	r3, #0
	lsls	r2, r4, #1
	lsls	r1, r4, #2
	movs	r4, #0x80
	mov	sb, r4
	adds	r1, r1, r2
	lsls	r1, r1, #3
	ldr	r5, [sp, #0x50]
	movs	r4, #0xca
	lsls	r4, r4, #2
	adds	r0, r5, r4
	adds	r4, r1, r0
	mov	r5, r8
	lsls	r0, r5, #5
	ldr	r5, [pc, #0x7c]
	adds	r7, r0, r5
	lsls	r2, r2, #6
	ldr	r0, [sp, #0x58]
	adds	r6, r2, r0
	ldr	r2, [sp, #0x50]
	movs	r5, #0xc7
	lsls	r5, r5, #2
	adds	r0, r2, r5
	adds	r5, r1, r0
.L0803C200:
	str	r6, [r4]
	str	r7, [r4, #4]
	mov	r0, sb
	str	r0, [r4, #8]
	ldr	r1, [sp, #0x94]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r5, #0
	str	r3, [sp, #0x70]
	bl	sub_080D30CC
	adds	r4, #0x18
	adds	r7, #0x80
	movs	r2, #0xc0
	lsls	r2, r2, #1
	adds	r6, r6, r2
	adds	r5, #0x18
	ldr	r3, [sp, #0x70]
	adds	r3, #1
	cmp	r3, #1
	bls	.L0803C200
.L0803C22C:
	mov	r3, r8
	lsls	r1, r3, #0x16
	lsrs	r1, r1, #0x16
	ldr	r2, [pc, #0x4c]
	ldr	r4, [sp, #0x64]
	ldr	r0, [r4, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r4, #4]
	mov	r1, sl
	adds	r1, #0x88
	ldr	r0, [pc, #0x2c]
	ands	r1, r0
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #0x28]
	ldr	r2, [sp, #0x3c]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp, #0x3c]
	ldr	r5, [sp, #0x44]
	ldrb	r3, [r5]
	cmp	r3, #0x7f
	bhi	.L0803C294
	lsls	r0, r3, #3
	adds	r0, #4
	adds	r0, r5, r0
	str	r2, [r0]
	b	.L0803C28C
	.word	0x05000200
	.word	0x080F1290
	.word	0x06010000
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFF0FFF
	.word	0xFFFFFC00
	.word	0x3FFFFFFF
	.word	0xFFFF3FFF
.L0803C28C:
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r3, #1
	strb	r0, [r5]
.L0803C294:
	ldr	r4, [sp, #0x5c]
	cmp	r4, #2
	bls	.L0803C1AE
.L0803C29A:
	ldr	r0, [sp, #0x48]
	add	sp, #0x74
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803C028, .-func_0803C028

@ ============================================================
@ func_0803C518   stan 0x0803C518   ours 0x0803C2AC (rom 0x03C2AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C518
	.type func_0803C518, %function
func_0803C518:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0803BEBC
	movs	r0, #1
	strb	r0, [r4, #0xd]
	strb	r0, [r4, #0xf]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803C518, .-func_0803C518

@ ============================================================
@ func_0803C52C   stan 0x0803C52C   ours 0x0803C2C0 (rom 0x03C2C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C52C
	.type func_0803C52C, %function
func_0803C52C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0803BEC8
	movs	r0, #1
	strb	r0, [r4, #0xd]
	strb	r0, [r4, #0xf]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x47707B00
	.word	0x73C12100
	.word	0x00004770
	.size func_0803C52C, .-func_0803C52C

@ ============================================================
@ func_0803C54C   stan 0x0803C54C   ours 0x0803C2E0 (rom 0x03C2E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C54C
	.type func_0803C54C, %function
func_0803C54C:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r4, r0, #0
	ldr	r5, [sp, #0x20]
	movs	r0, #0x18
	str	r0, [sp]
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #0xc]
	str	r5, [sp, #0x10]
	adds	r0, r4, #0
	movs	r1, #0x80
	movs	r2, #0x88
	movs	r3, #0x70
	bl	func_0803BDFC
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	bl	func_0803C5B0
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E6C20
	.size func_0803C54C, .-func_0803C54C

@ ============================================================
@ func_0803C588   stan 0x0803C588   ours 0x0803C31C (rom 0x03C31C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C588
	.type func_0803C588, %function
func_0803C588:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_0803C7A0
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0803BE50
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6C20
	.size func_0803C588, .-func_0803C588

@ ============================================================
@ func_0803C5B0   stan 0x0803C5B0   ours 0x0803C344 (rom 0x03C344)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C5B0
	.type func_0803C5B0, %function
func_0803C5B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	str	r0, [sp, #0x20]
	movs	r0, #0xd7
	lsls	r0, r0, #2
	bl	sub_080005D4
	adds	r7, r0, #0
	ldr	r1, [pc, #0x1f0]
	bl	func_0805E6CC
	adds	r0, r7, #0
	adds	r0, #0x30
	ldr	r1, [pc, #0x1ec]
	bl	func_0805E6CC
	adds	r4, r7, #0
	adds	r4, #0x60
	adds	r0, r4, #0
	bl	sub_08007130
	adds	r0, r4, #0
	bl	func_0800736C
	str	r0, [r4, #4]
	adds	r0, r7, #0
	adds	r0, #0x68
	movs	r4, #0
	str	r4, [r7, #0x68]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0x1cc]
	mov	r8, r1
	str	r1, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r0, #0x18
	movs	r6, #1
	strb	r6, [r0]
	movs	r2, #0xc2
	lsls	r2, r2, #1
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_08007874
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_08007B54
	str	r0, [r5, #4]
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	sl, r0
	strb	r6, [r0]
	movs	r1, #0xc8
	lsls	r1, r1, #1
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	movs	r0, #0xd4
	lsls	r0, r0, #1
	adds	r0, r7, r0
	str	r0, [sp, #0x24]
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r5, r7, r1
	adds	r0, r5, #0
	bl	func_08007874
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_08007B54
	str	r0, [r5, #4]
	movs	r2, #0xac
	lsls	r2, r2, #2
	adds	r2, r2, r7
	mov	sb, r2
	strb	r6, [r2]
	movs	r1, #0xad
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r4, [r0]
	movs	r2, #0xb4
	lsls	r2, r2, #2
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_08007874
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B54
	str	r0, [r5, #4]
	movs	r1, #0xb6
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r6, [r0]
	ldr	r2, [pc, #0x118]
	adds	r0, r7, r2
	strb	r4, [r0]
	movs	r0, #0xbd
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	sub_08007130
	adds	r0, r5, #0
	bl	func_0800736C
	str	r0, [r5, #4]
	movs	r1, #0xbf
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	movs	r0, #0xc5
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_08007874
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B54
	str	r0, [r5, #4]
	movs	r1, #0xc7
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r6, [r0]
	movs	r2, #0xce
	lsls	r2, r2, #2
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_08007874
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B54
	str	r0, [r5, #4]
	movs	r1, #0xd0
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r6, [r0]
	ldr	r4, [pc, #0x90]
	movs	r2, #0xe8
	lsls	r2, r2, #2
	adds	r1, r4, r2
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	mov	r0, sl
	strb	r6, [r0]
	movs	r2, #0xa8
	lsls	r2, r2, #2
	adds	r1, r4, r2
	ldr	r0, [sp, #0x24]
	movs	r2, #0x20
	bl	memcpy
	mov	r0, sb
	strb	r6, [r0]
	movs	r2, #0x98
	lsls	r2, r2, #2
	adds	r1, r4, r2
	subs	r2, #0x98
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	mov	r0, sb
	strb	r6, [r0]
	movs	r2, #0xa0
	lsls	r2, r2, #2
	adds	r1, r4, r2
	subs	r2, #0x78
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	mov	r0, sb
	strb	r6, [r0]
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	memset
	movs	r1, #0xa2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	mov	r2, sb
	strb	r6, [r2]
	ldr	r0, [sp, #0x20]
	str	r7, [r0]
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084E07CC
	.word	0x083ED9FC
	.word	0x080E6C10
	.word	0x000002F1
	.word	0x084E03EC
	.size func_0803C5B0, .-func_0803C5B0

@ ============================================================
@ func_0803C7A0   stan 0x0803C7A0   ours 0x0803C564 (rom 0x03C564)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C7A0
	.type func_0803C7A0, %function
func_0803C7A0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0803C576
	movs	r1, #3
	bl	func_080E0D70
.L0803C576:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L0803C584
	adds	r0, r4, #0
	bl	sub_08000608
.L0803C584:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0803C7A0, .-func_0803C7A0

@ ============================================================
@ func_0803C7C8   stan 0x0803C7C8   ours 0x0803C58C (rom 0x03C58C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803C7C8
	.type func_0803C7C8, %function
func_0803C7C8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	sb, r1
	mov	sl, r2
	mov	r8, r3
	ldr	r6, [r0]
	adds	r2, r6, #0
	adds	r2, #0x60
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C5B0
	b	.L0803CAEC
.L0803C5B0:
	adds	r0, r2, #0
	bl	func_080074C0
	str	r0, [sp, #0x58]
	adds	r7, r6, #0
	adds	r7, #0x80
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L0803C5FE
	adds	r4, r6, #0
	adds	r4, #0x68
	ldr	r1, [r6, #0x68]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r5, r0, #0x1f
	cmp	r5, #0
	bne	.L0803C5FE
	mov	r0, sp
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_0805E790
	ldr	r2, [sp, #0x10]
	ldr	r1, [sp, #0x58]
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x3a8]
	adds	r0, r0, r1
	movs	r1, #0x20
	str	r2, [r4, #0xc]
	str	r0, [r4, #0x10]
	str	r1, [r4, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r4, #0
	bl	sub_080D30CC
	strb	r5, [r7]
.L0803C5FE:
	mov	r0, sb
	adds	r0, #4
	str	r0, [sp, #0x5c]
	mov	r1, sl
	adds	r1, #4
	str	r1, [sp, #0x60]
	adds	r7, r6, #0
	adds	r7, #0x84
	movs	r0, #0xc2
	lsls	r0, r0, #1
	adds	r2, r6, r0
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803C6E6
	adds	r0, r2, #0
	bl	func_08007D4C
	mov	sb, r0
	movs	r1, #0xc6
	lsls	r1, r1, #1
	adds	r5, r6, r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.L0803C666
	movs	r2, #0xc8
	lsls	r2, r2, #1
	adds	r3, r6, r2
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r4, r0, #0x1f
	cmp	r4, #0
	bne	.L0803C666
	mov	r1, sb
	lsls	r0, r1, #5
	ldr	r2, [pc, #0x344]
	adds	r0, r0, r2
	movs	r1, #0x80
	lsls	r1, r1, #1
	str	r7, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r1, [sp, #0x8c]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r3, #0
	bl	sub_080D30CC
	strb	r4, [r5]
.L0803C666:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x20]
	str	r1, [sp, #0x24]
	movs	r1, #0x80
	lsls	r1, r1, #5
	ldr	r0, [sp, #0x20]
	orrs	r0, r1
	ldr	r1, [pc, #0x31c]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #7
	orrs	r0, r1
	ldr	r1, [pc, #0x314]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #0x18
	orrs	r0, r1
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x308]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [pc, #0x308]
	ldr	r2, [sp, #0x5c]
	ands	r1, r2
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x304]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x20]
	mov	r1, sb
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x2f8]
	add	r3, sp, #0x20
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x58]
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x2e8]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C6E6
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x20]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803C6E6:
	movs	r2, #0xd4
	lsls	r2, r2, #1
	adds	r2, r2, r6
	mov	sb, r2
	ldr	r5, [sp, #0x5c]
	adds	r5, #0x20
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r2, r6, r0
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803C7CA
	adds	r0, r2, #0
	bl	func_08007D4C
	mov	sl, r0
	movs	r1, #0xac
	lsls	r1, r1, #2
	adds	r7, r6, r1
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L0803C74C
	movs	r2, #0xad
	lsls	r2, r2, #2
	adds	r3, r6, r2
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r4, r0, #0x1f
	cmp	r4, #0
	bne	.L0803C74C
	mov	r1, sl
	lsls	r0, r1, #5
	ldr	r2, [pc, #0x260]
	adds	r0, r0, r2
	movs	r1, #0x80
	lsls	r1, r1, #1
	mov	r2, sb
	str	r2, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r1, [sp, #0x8c]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r3, #0
	bl	sub_080D30CC
	strb	r4, [r7]
.L0803C74C:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	movs	r1, #0x80
	lsls	r1, r1, #5
	ldr	r0, [sp, #0x28]
	orrs	r0, r1
	ldr	r1, [pc, #0x234]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #7
	orrs	r0, r1
	ldr	r1, [pc, #0x230]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #0x18
	orrs	r0, r1
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x224]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [pc, #0x220]
	ands	r5, r1
	lsls	r2, r5, #0x10
	ldr	r1, [pc, #0x220]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [sp, #0x28]
	mov	r1, sl
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x214]
	add	r3, sp, #0x28
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x58]
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x204]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C7CA
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x28]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803C7CA:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x64]
	str	r1, [sp, #0x68]
	movs	r1, #0x80
	lsls	r1, r1, #5
	str	r1, [sp, #0x64]
	movs	r0, #0x80
	lsls	r0, r0, #0x17
	orrs	r1, r0
	str	r1, [sp, #0x64]
	movs	r1, #0xb4
	lsls	r1, r1, #2
	adds	r2, r6, r1
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803C8C6
	adds	r0, r2, #0
	bl	func_08007D4C
	mov	sl, r0
	movs	r2, #0xbc
	lsls	r2, r2, #2
	adds	r2, r2, r6
	mov	sb, r2
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L0803C85E
	movs	r0, #0xb6
	lsls	r0, r0, #2
	adds	r5, r6, r0
	ldr	r1, [r5]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r7, r0, #0x1f
	cmp	r7, #0
	bne	.L0803C85E
	movs	r1, #0xb3
	lsls	r1, r1, #2
	adds	r0, r6, r1
	ldrb	r2, [r0]
	ldr	r4, [r6]
	add	r0, sp, #0x30
	ldr	r3, [r4, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x30]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r4, #0x10]
	adds	r1, r6, #0
	bl	sub_080D30D0
	ldr	r2, [sp, #8]
	mov	r1, sl
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x14c]
	adds	r0, r0, r1
	movs	r1, #0x80
	str	r2, [r5, #0xc]
	str	r0, [r5, #0x10]
	str	r1, [r5, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r5, #0
	bl	sub_080D30CC
	mov	r0, sb
	strb	r7, [r0]
.L0803C85E:
	ldr	r1, [sp, #0x64]
	ldr	r2, [sp, #0x68]
	str	r1, [sp, #0x38]
	str	r2, [sp, #0x3c]
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x12c]
	ldr	r0, [sp, #0x38]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [sp, #0x5c]
	adds	r1, #0x40
	ldr	r2, [pc, #0x124]
	ands	r1, r2
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x124]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x38]
	mov	r1, sl
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x118]
	add	r3, sp, #0x38
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x58]
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x108]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C8C6
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x38]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803C8C6:
	movs	r2, #0xc5
	lsls	r2, r2, #2
	adds	r3, r6, r2
	ldr	r1, [r3, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C8D8
	b	.L0803CAEC
.L0803C8D8:
	movs	r0, #0xbd
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C8EA
	b	.L0803CAEC
.L0803C8EA:
	ldr	r1, [sp, #0x64]
	ldr	r2, [sp, #0x68]
	str	r1, [sp, #0x48]
	str	r2, [sp, #0x4c]
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0xa0]
	ldr	r0, [sp, #0x48]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [sp, #0x5c]
	adds	r1, #0x58
	ldr	r2, [pc, #0x98]
	ands	r1, r2
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x98]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x48]
	ldr	r1, [pc, #0x9c]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0803C91E
	b	.L0803CA36
.L0803C91E:
	ldr	r1, [r3, #4]
	adds	r0, r3, #0
	bl	func_08007D4C
	mov	sb, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C0
	mov	sl, r0
	movs	r2, #0xcd
	lsls	r2, r2, #2
	adds	r7, r6, r2
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L0803C9F6
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	ldrh	r2, [r0]
	adds	r5, r6, #0
	adds	r5, #0x30
	ldr	r4, [r6, #0x30]
	add	r0, sp, #0x40
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x40]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	sub_080D30D0
	movs	r2, #0xc7
	lsls	r2, r2, #2
	adds	r3, r6, r2
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C9C2
	ldr	r2, [sp, #8]
	mov	r1, sb
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	movs	r1, #0x80
	str	r2, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	b	.L0803C9B8
	.word	0x02000000
	.word	0x00000500
	.word	0x3FFF0601
	.word	0xFFFFFFFF
	.word	0xFF003FFF
	.word	0x01FFFFFF
	.word	0xFFFF0000
	.word	0xFC00FE00
	.word	0x0FFFFFFF
	.word	0x02F1FFFF
	.word	0x02F20000
	.byte	0x00
	.byte	0x00
.L0803C9B8:
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r3, #0
	bl	sub_080D30CC
.L0803C9C2:
	movs	r0, #0xbf
	lsls	r0, r0, #2
	adds	r3, r6, r0
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C9F2
	ldr	r2, [sp, #0x10]
	mov	r1, sl
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x120]
	adds	r0, r0, r1
	movs	r1, #0x20
	str	r2, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r3, #0
	bl	sub_080D30CC
.L0803C9F2:
	movs	r0, #0
	strb	r0, [r7]
.L0803C9F6:
	mov	r1, sb
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x100]
	add	r3, sp, #0x48
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	mov	r2, sl
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0xf0]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803CA36
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x48]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803CA36:
	movs	r0, #0xce
	lsls	r0, r0, #2
	adds	r2, r6, r0
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803CAEC
	adds	r0, r2, #0
	bl	func_08007D4C
	adds	r7, r0, #0
	movs	r1, #0xd6
	lsls	r1, r1, #2
	adds	r1, r1, r6
	mov	sl, r1
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0803CAB0
	movs	r2, #0xd0
	lsls	r2, r2, #2
	adds	r5, r6, r2
	ldr	r1, [r5]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	mov	sb, r0
	cmp	r0, #0
	bne	.L0803CAB0
	ldr	r4, [r6]
	add	r0, sp, #0x50
	ldr	r3, [r4, #0xc]
	adds	r1, r6, #0
	movs	r2, #5
	bl	sub_080D30D0
	ldr	r0, [sp, #0x50]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r4, #0x10]
	adds	r1, r6, #0
	bl	sub_080D30D0
	ldr	r2, [sp, #8]
	lsls	r0, r7, #5
	ldr	r1, [pc, #0x74]
	adds	r0, r0, r1
	movs	r1, #0x80
	str	r2, [r5, #0xc]
	str	r0, [r5, #0x10]
	str	r1, [r5, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r5, #0
	bl	sub_080D30CC
	mov	r1, sb
	mov	r0, sl
	strb	r1, [r0]
.L0803CAB0:
	add	r3, sp, #0x48
	ldr	r2, [pc, #0x58]
	adds	r0, r2, #0
	ands	r7, r0
	ldrh	r1, [r3, #4]
	ldr	r0, [pc, #0x44]
	ands	r0, r1
	orrs	r0, r7
	strh	r0, [r3, #4]
	ldr	r0, [sp, #0x58]
	lsls	r2, r0, #4
	ldrb	r1, [r3, #5]
	movs	r0, #0xf
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #5]
	mov	r1, r8
	ldrb	r2, [r1]
	cmp	r2, #0x7f
	bhi	.L0803CAEC
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x48]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r2, r8
	strb	r0, [r2]
.L0803CAEC:
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x05000200
	.word	0xFFFFFC00
	.word	0xFFFF0FFF
	.word	0x06010000
	.word	0x000003FF
	.size func_0803C7C8, .-func_0803C7C8

@ ============================================================
@ func_0803CD4C   stan 0x0803CD4C   ours 0x0803CB10 (rom 0x03CB10)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803CD4C
	.type func_0803CD4C, %function
func_0803CD4C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	str	r1, [sp, #0x20]
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x24]
	ldr	r7, [r0]
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L0803CB42
	cmp	r0, #1
	ble	.L0803CB3C
	cmp	r0, #2
	beq	.L0803CB48
	cmp	r0, #3
	beq	.L0803CB4E
.L0803CB3C:
	movs	r5, #0xb
	movs	r6, #0xc
	b	.L0803CB52
.L0803CB42:
	movs	r5, #0xd
	movs	r6, #0xe
	b	.L0803CB52
.L0803CB48:
	movs	r5, #0xf
	movs	r6, #0x10
	b	.L0803CB52
.L0803CB4E:
	movs	r5, #0x11
	movs	r6, #0x12
.L0803CB52:
	adds	r0, r7, #0
	adds	r0, #0x84
	lsls	r1, r5, #5
	ldr	r2, [pc, #0x94]
	mov	sb, r2
	add	r1, sb
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r4, r7, r0
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r4]
	lsls	r1, r6, #5
	add	r1, sb
	adds	r0, r7, #0
	adds	r0, #0xa4
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	strb	r0, [r4]
	ldr	r1, [sp, #0x20]
	ldrb	r3, [r1, #1]
	lsls	r0, r3, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	adds	r6, r0, #0
	ldrb	r2, [r1]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	lsls	r3, r3, #0x1e
	lsrs	r3, r3, #0x1e
	adds	r2, #6
	lsls	r1, r3, #4
	subs	r1, r1, r3
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r1, r6
	subs	r1, #1
	cmp	r1, #6
	bls	.L0803CBBC
	adds	r0, r1, #0
	movs	r1, #7
	bl	__umodsi3
	adds	r1, r0, #0
.L0803CBBC:
	movs	r0, #7
	ands	r1, r0
	mov	sl, r1
	adds	r0, r6, #0
	movs	r1, #0xa
	bl	__udivsi3
	adds	r5, r0, #0
	adds	r0, r6, #0
	movs	r1, #0xa
	bl	__umodsi3
	adds	r6, r0, #0
	cmp	r5, #0
	ble	.L0803CBF4
	lsls	r1, r5, #5
	add	r1, sb
	adds	r0, r7, #0
	adds	r0, #0xc4
	movs	r2, #0x20
	bl	memcpy
	mov	r2, r8
	strb	r2, [r4]
	b	.L0803CC0E
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CBF4:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	memset
	adds	r0, r7, #0
	adds	r0, #0xc4
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	strb	r0, [r4]
.L0803CC0E:
	lsls	r1, r6, #5
	ldr	r2, [pc, #0x90]
	mov	sb, r2
	add	r1, sb
	adds	r0, r7, #0
	adds	r0, #0xe4
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #1
	mov	r8, r0
	mov	r1, r8
	strb	r1, [r4]
	mov	r1, sl
	adds	r1, #0x15
	lsls	r1, r1, #5
	add	r1, sb
	movs	r2, #0xf4
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r1, r7, r0
	mov	r2, r8
	strb	r2, [r1]
	ldr	r2, [sp, #0x20]
	ldr	r0, [r2]
	lsls	r0, r0, #0xb
	lsrs	r0, r0, #0x1b
	adds	r5, r0, #0
	movs	r0, #0x1e
	mov	sl, r1
	cmp	r5, #0xb
	bhi	.L0803CC5A
	movs	r0, #0x1c
.L0803CC5A:
	lsls	r1, r0, #5
	add	r1, sb
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	strb	r0, [r4]
	cmp	r5, #0xb
	bls	.L0803CC74
	subs	r5, #0xc
.L0803CC74:
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	__udivsi3
	adds	r6, r0, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	__umodsi3
	adds	r5, r0, #0
	cmp	r6, #0
	ble	.L0803CCA8
	lsls	r1, r6, #5
	add	r1, sb
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	strb	r0, [r4]
	b	.L0803CCC4
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CCA8:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	memset
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r0, r7, r1
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	mov	r2, r8
	strb	r2, [r4]
.L0803CCC4:
	lsls	r1, r5, #5
	ldr	r0, [pc, #0x98]
	mov	sb, r0
	add	r1, sb
	movs	r2, #0xb2
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #1
	mov	r8, r0
	mov	r1, r8
	strb	r1, [r4]
	ldr	r2, [sp, #0x20]
	ldr	r0, [r2]
	lsls	r0, r0, #5
	lsrs	r0, r0, #0x1a
	movs	r1, #0xa
	bl	__udivsi3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	lsls	r4, r0, #2
	adds	r4, r4, r0
	lsls	r4, r4, #1
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	__udivsi3
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	__umodsi3
	adds	r4, r0, #0
	lsls	r5, r5, #5
	add	r5, sb
	movs	r0, #0x8a
	lsls	r0, r0, #2
	adds	r6, r7, r0
	movs	r1, #0x92
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	mov	r2, sl
	strb	r0, [r2]
	lsls	r4, r4, #5
	add	r4, sb
	movs	r1, #0x9a
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	mov	r2, sl
	strb	r0, [r2]
	ldr	r1, [sp, #0x24]
	cmp	r1, #0
	beq	.L0803CD64
	movs	r1, #0xa0
	lsls	r1, r1, #1
	add	r1, sb
	adds	r0, r6, #0
	movs	r2, #0x20
	bl	memcpy
	mov	r0, r8
	mov	r2, sl
	strb	r0, [r2]
	b	.L0803CD7E
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CD64:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	memset
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	mov	r2, r8
	mov	r1, sl
	strb	r2, [r1]
.L0803CD7E:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803CD4C, .-func_0803CD4C

@ ============================================================
@ func_0803D080   stan 0x0803D080   ours 0x0803CD90 (rom 0x03CD90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D080
	.type func_0803D080, %function
func_0803D080:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	ldr	r7, [r0]
	cmp	r1, #1
	beq	.L0803CDAE
	cmp	r1, #1
	ble	.L0803CDA6
	cmp	r1, #2
	beq	.L0803CDB6
	cmp	r1, #3
	beq	.L0803CDBE
.L0803CDA6:
	movs	r0, #0xb
	str	r0, [sp]
	movs	r2, #0xc
	b	.L0803CDC4
.L0803CDAE:
	movs	r0, #0xd
	str	r0, [sp]
	movs	r2, #0xe
	b	.L0803CDC4
.L0803CDB6:
	movs	r0, #0xf
	str	r0, [sp]
	movs	r2, #0x10
	b	.L0803CDC4
.L0803CDBE:
	movs	r0, #0x11
	str	r0, [sp]
	movs	r2, #0x12
.L0803CDC4:
	str	r2, [sp, #4]
	adds	r0, r7, #0
	adds	r0, #0x84
	ldr	r2, [sp]
	lsls	r1, r2, #5
	ldr	r5, [pc, #0x2c]
	adds	r1, r1, r5
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r6, r7, r0
	movs	r4, #1
	strb	r4, [r6]
	ldr	r2, [sp, #4]
	lsls	r1, r2, #5
	adds	r1, r1, r5
	adds	r0, r7, #0
	adds	r0, #0xa4
	movs	r2, #0x20
	bl	memcpy
	strb	r4, [r6]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084E03EC
	.size func_0803D080, .-func_0803D080

@ ============================================================
@ func_0803D0F0   stan 0x0803D0F0   ours 0x0803CE00 (rom 0x03CE00)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D0F0
	.type func_0803D0F0, %function
func_0803D0F0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x20
	adds	r4, r1, #0
	adds	r7, r2, #0
	ldr	r6, [r0]
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	__udivsi3
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	__umodsi3
	adds	r4, r0, #0
	cmp	r5, #0
	ble	.L0803CE40
	lsls	r1, r5, #5
	ldr	r0, [pc, #0x14]
	adds	r1, r1, r0
	adds	r0, r6, #0
	adds	r0, #0xc4
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r1, r6, r0
	b	.L0803CE5C
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CE40:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	memset
	adds	r0, r6, #0
	adds	r0, #0xc4
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	movs	r2, #0xc6
	lsls	r2, r2, #1
	adds	r1, r6, r2
.L0803CE5C:
	movs	r0, #1
	strb	r0, [r1]
	lsls	r1, r4, #5
	ldr	r5, [pc, #0x3c]
	adds	r1, r1, r5
	adds	r0, r6, #0
	adds	r0, #0xe4
	movs	r2, #0x20
	bl	memcpy
	movs	r1, #0xc6
	lsls	r1, r1, #1
	adds	r0, r6, r1
	movs	r4, #1
	strb	r4, [r0]
	adds	r1, r7, #0
	adds	r1, #0x15
	lsls	r1, r1, #5
	adds	r1, r1, r5
	movs	r2, #0xf4
	lsls	r2, r2, #1
	adds	r0, r6, r2
	movs	r2, #0x20
	bl	memcpy
	movs	r1, #0xac
	lsls	r1, r1, #2
	adds	r0, r6, r1
	strb	r4, [r0]
	add	sp, #0x20
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084E03EC
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x1C0CB088
	.word	0x211E6806
	.word	0xD8002C0B
	.word	0x0149211C
	.word	0x46814815
	.word	0x22824449
	.word	0x18B00052
	.word	0xF0962220
	.word	0x21C6F93F
	.word	0x18700049
	.word	0x46902201
	.word	0x70014641
	.word	0x2C0B1C07
	.word	0x3C0CD900
	.word	0x210A1C20
	.word	0xFBD3F093
	.word	0x1C201C05
	.word	0xF093210A
	.word	0x1C04FC08
	.word	0xDD0D2D00
	.word	0x44490169
	.word	0x005222A2
	.word	0x222018B0
	.word	0xF920F096
	.word	0x70384640
	.word	0x0000E010
	.word	0x084E03EC
	.word	0x21004668
	.word	0xF0962220
	.word	0x21A2F98D
	.word	0x18700049
	.word	0x22204669
	.word	0xF90EF096
	.word	0x703A4642
	.word	0x48080161
	.word	0x22B21809
	.word	0x18B00052
	.word	0xF0962220
	.word	0x2001F903
	.word	0xB0087038
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4700BC01
	.word	0x084E03EC
	.size func_0803D0F0, .-func_0803D0F0

@ ============================================================
@ func_0803D2E8   stan 0x0803D2E8   ours 0x0803CF5C (rom 0x03CF5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D2E8
	.type func_0803D2E8, %function
func_0803D2E8:
	push	{r4, lr}
	sub	sp, #0x20
	lsls	r1, r1, #0x18
	ldr	r4, [r0]
	cmp	r1, #0
	beq	.L0803CF88
	ldr	r1, [pc, #0x18]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r1, r1, r0
	movs	r2, #0x8a
	lsls	r2, r2, #2
	adds	r0, r4, r2
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r1, r4, r0
	b	.L0803CFA6
	.word	0x084E03EC
.L0803CF88:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	memset
	movs	r1, #0x8a
	lsls	r1, r1, #2
	adds	r0, r4, r1
	mov	r1, sp
	movs	r2, #0x20
	bl	memcpy
	movs	r2, #0xac
	lsls	r2, r2, #2
	adds	r1, r4, r2
.L0803CFA6:
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #0x20
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803D2E8, .-func_0803D2E8

@ ============================================================
@ func_0803D340   stan 0x0803D340   ours 0x0803CFB4 (rom 0x03CFB4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D340
	.type func_0803D340, %function
func_0803D340:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r1, #0
	ldr	r7, [r0]
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	__udivsi3
	adds	r4, r0, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	__umodsi3
	adds	r5, r0, #0
	lsls	r4, r4, #5
	ldr	r0, [pc, #0x38]
	mov	r8, r0
	add	r4, r8
	movs	r1, #0x92
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	memcpy
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r6, r7, r0
	movs	r4, #1
	strb	r4, [r6]
	lsls	r5, r5, #5
	add	r5, r8
	movs	r1, #0x9a
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	memcpy
	strb	r4, [r6]
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084E03EC
	.size func_0803D340, .-func_0803D340

@ ============================================================
@ func_0803D3A0   stan 0x0803D3A0   ours 0x0803D014 (rom 0x03D014)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D3A0
	.type func_0803D3A0, %function
func_0803D3A0:
	push	{lr}
	ldr	r2, [r0]
	movs	r3, #0xb3
	lsls	r3, r3, #2
	adds	r0, r2, r3
	ldrb	r0, [r0]
	cmp	r1, #4
	bhi	.L0803D05A
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0803D034
	.word	0x0803D048
	.word	0x0803D04C
	.word	0x0803D050
	.word	0x0803D054
	.word	0x0803D058
	.word	0xE0062000
	.word	0xE0042001
	.word	0xE0022002
	.word	0xE0002003
	.byte	0x04
	.byte	0x20
.L0803D05A:
	movs	r3, #0xb3
	lsls	r3, r3, #2
	adds	r1, r2, r3
	ldrb	r3, [r1]
	cmp	r0, r3
	beq	.L0803D072
	strb	r0, [r1]
	movs	r0, #0xbc
	lsls	r0, r0, #2
	adds	r1, r2, r0
	movs	r0, #1
	strb	r0, [r1]
.L0803D072:
	pop	{r0}
	bx	r0
	.size func_0803D3A0, .-func_0803D3A0

@ ============================================================
@ func_0803D404   stan 0x0803D404   ours 0x0803D078 (rom 0x03D078)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D404
	.type func_0803D404, %function
func_0803D404:
	push	{r4, lr}
	adds	r3, r1, #0
	ldr	r2, [r0]
	ldr	r0, [pc, #0x2c]
	adds	r1, r2, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0803D092
	ldr	r4, [pc, #0x24]
	adds	r0, r2, r4
	ldrh	r0, [r0]
	cmp	r3, r0
	beq	.L0803D0A4
.L0803D092:
	movs	r0, #1
	strb	r0, [r1]
	ldr	r4, [pc, #0x18]
	adds	r1, r2, r4
	strh	r3, [r1]
	movs	r3, #0xcd
	lsls	r3, r3, #2
	adds	r1, r2, r3
	strb	r0, [r1]
.L0803D0A4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000002F1
	.word	0x000002F2
	.size func_0803D404, .-func_0803D404

@ ============================================================
@ func_0803D440   stan 0x0803D440   ours 0x0803D0B4 (rom 0x03D0B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D440
	.type func_0803D440, %function
func_0803D440:
	push	{lr}
	ldr	r1, [r0]
	ldr	r0, [pc, #0x18]
	adds	r2, r1, r0
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L0803D0D0
	movs	r0, #0
	strb	r0, [r2]
	movs	r0, #0xcd
	lsls	r0, r0, #2
	adds	r1, r1, r0
	movs	r0, #1
	strb	r0, [r1]
.L0803D0D0:
	pop	{r0}
	bx	r0
	.word	0x000002F1
	.size func_0803D440, .-func_0803D440

@ ============================================================
@ sub_0803D0D8   no stan match   ours 0x0803D0D8 (rom 0x03D0D8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803D0D8
	.type sub_0803D0D8, %function
sub_0803D0D8:
	push	{lr}
	adds	r0, #8
	bl	func_0803D440
	pop	{r0}
	bx	r0
	.word	0x3008B500
	.word	0xFFC6F7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFF8EF7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFF58F7FF
	.word	0x4700BC01
	.word	0x0609B500
	.word	0x30080E09
	.word	0xFF24F7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFEC2F7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFE6AF7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFE2CF7FF
	.word	0x4700BC01
	.word	0x0612B500
	.word	0x30080E12
	.word	0xFCE4F7FF
	.word	0x4700BC01
	.size sub_0803D0D8, .-sub_0803D0D8

@ ============================================================
@ func_0803D4D8   stan 0x0803D4D8   ours 0x0803D14C (rom 0x03D14C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D4D8
	.type func_0803D4D8, %function
func_0803D4D8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r8, r1
	adds	r1, r2, #0
	adds	r7, r3, #0
	ldr	r3, [sp, #0x1c]
	adds	r2, r7, #0
	bl	func_0803BEB0
	adds	r6, r0, #0
	cmp	r6, #3
	bne	.L0803D190
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #0x1c]
	adds	r0, r5, #0
	bl	sub_080D30C8
	adds	r4, r0, #0
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #0x20]
	adds	r0, r5, #0
	bl	sub_080D30C8
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r0, #8
	str	r7, [sp]
	adds	r1, r4, #0
	mov	r3, r8
	bl	func_0803C7C8
.L0803D190:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803D4D8, .-func_0803D4D8

@ ============================================================
@ func_0803D52C   stan 0x0803D52C   ours 0x0803D1A0 (rom 0x03D1A0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D52C
	.type func_0803D52C, %function
func_0803D52C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldrb	r3, [r5, #1]
	add	r4, sp, #8
	strb	r3, [r4]
	ldrb	r2, [r5]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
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
	mov	r8, r4
	cmp	r3, #6
	bls	.L0803D1E6
	adds	r0, r3, #0
	movs	r1, #7
	bl	__umodsi3
	adds	r3, r0, #0
.L0803D1E6:
	movs	r1, #8
	rsbs	r1, r1, #0
	movs	r0, #7
	ands	r0, r3
	ands	r1, r6
	adds	r6, r1, #0
	orrs	r6, r0
	movs	r3, #0xc8
	str	r3, [sp]
	ldrb	r0, [r5]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #4]
	add	r0, sp, #4
	mov	r2, sp
	cmp	r3, r1
	bls	.L0803D212
	adds	r2, r0, #0
.L0803D212:
	ldr	r4, [r2]
	ldr	r0, [r5]
	lsls	r0, r0, #0xb
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bhi	.L0803D286
	mov	r5, r8
	ldrb	r3, [r5]
	lsls	r0, r3, #0x19
	lsrs	r2, r0, #0x1b
	cmp	r2, #0
	bne	.L0803D242
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #4
	rsbs	r1, r1, #0
	subs	r0, #1
	movs	r2, #3
	ands	r0, r2
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r5]
	movs	r2, #0x1d
	b	.L0803D244
.L0803D242:
	subs	r2, #1
.L0803D244:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r5]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, r8
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #3
	bne	.L0803D26C
	lsls	r0, r1, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1d
	bne	.L0803D26C
	subs	r4, #1
.L0803D26C:
	lsls	r0, r6, #0x1d
	lsrs	r0, r0, #0x1d
	movs	r1, #6
	cmp	r0, #1
	ble	.L0803D278
	subs	r1, r0, #1
.L0803D278:
	movs	r0, #7
	ands	r1, r0
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r6
	adds	r6, r0, #0
	orrs	r6, r1
.L0803D286:
	strb	r4, [r7]
	mov	r1, r8
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	strb	r0, [r7, #1]
	add	r0, sp, #8
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	strb	r0, [r7, #2]
	lsls	r0, r6, #0x1d
	lsrs	r0, r0, #0x1d
	strb	r0, [r7, #3]
	adds	r0, r7, #0
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803D52C, .-func_0803D52C

@ ============================================================
@ func_0803D644   stan 0x0803D644   ours 0x0803D2B8 (rom 0x03D2B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D644
	.type func_0803D644, %function
func_0803D644:
	push	{r4, lr}
	sub	sp, #8
	lsls	r2, r0, #4
	subs	r2, r2, r0
	lsls	r2, r2, #1
	subs	r2, #1
	adds	r2, r2, r1
	str	r2, [sp, #4]
	ldr	r0, [pc, #0x2c]
	adds	r4, r0, #0
	adds	r4, #0xe
	movs	r1, #0
	str	r1, [sp]
	adds	r1, r4, #0
	add	r2, sp, #4
	movs	r3, #0
	bl	func_080E0E80
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, r4
	beq	.L0803D2EE
	ldr	r0, [sp, #4]
	ldrb	r1, [r1]
	cmp	r0, r1
	blo	.L0803D2EE
	movs	r2, #1
.L0803D2EE:
	adds	r0, r2, #0
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F12C2
	.size func_0803D644, .-func_0803D644

@ ============================================================
@ func_0803D688   stan 0x0803D688   ours 0x0803D2FC (rom 0x03D2FC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D688
	.type func_0803D688, %function
func_0803D688:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r0, r2, #0
	ldr	r1, [r4]
	bl	sub_080D30C8
	mov	sl, r0
	movs	r0, #0
	mov	ip, r0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0803D33C
	mov	r2, sl
	lsls	r0, r2, #2
	adds	r0, r0, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0803D33C
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0803D33C
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0803D33C
	ldr	r0, [r0, #4]
	mov	ip, r0
.L0803D33C:
	mov	r0, ip
	cmp	r0, #0
	beq	.L0803D3C4
	ldrh	r2, [r0, #0xa]
	lsls	r2, r2, #0x16
	movs	r1, #6
	ldrsh	r6, [r0, r1]
	movs	r1, #8
	ldrsh	r0, [r0, r1]
	mov	r8, r0
	add	r1, sp, #8
	lsrs	r2, r2, #0x16
	ldrh	r3, [r1]
	ldr	r4, [pc, #0x68]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r1]
	lsls	r6, r6, #0x10
	lsrs	r2, r6, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r5, [r1, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r5
	orrs	r0, r2
	strb	r0, [r1, #1]
	lsrs	r6, r6, #0x16
	ldrh	r2, [r1, #2]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r6
	strh	r0, [r1, #2]
	mov	r2, r8
	lsls	r2, r2, #0x10
	mov	r8, r2
	lsrs	r0, r2, #0x10
	mov	r2, sb
	ands	r0, r2
	lsls	r0, r0, #2
	ldrb	r2, [r1, #3]
	ands	r3, r2
	orrs	r3, r0
	strb	r3, [r1, #3]
	mov	r0, r8
	lsrs	r0, r0, #0x16
	mov	r8, r0
	ldrh	r0, [r1, #4]
	ands	r4, r0
	mov	r2, r8
	orrs	r4, r2
	strh	r4, [r1, #4]
	mov	r0, ip
	ldrb	r4, [r0, #0xb]
	lsls	r4, r4, #0x1c
	lsrs	r4, r4, #0x1e
	mov	r5, sp
	mov	r0, sp
	movs	r2, #6
	bl	memcpy
	strb	r4, [r5, #6]
	b	.L0803D402
	.word	0xFFFFFC00
.L0803D3C4:
	add	r1, sp, #0x10
	movs	r4, #0x8d
	lsls	r4, r4, #2
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x7c]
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
	mov	r4, sp
	mov	r0, sp
	movs	r2, #6
	bl	memcpy
	strb	r5, [r4, #6]
.L0803D402:
	adds	r0, r7, #0
	mov	r1, sp
	bl	sub_0809DDA0
	movs	r0, #0x1f
	mov	r1, sl
	ands	r1, r0
	mov	sl, r1
	ldrb	r1, [r7, #0xc]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	mov	r2, sl
	orrs	r0, r2
	strb	r0, [r7, #0xc]
	ldrh	r1, [r7, #0xc]
	ldr	r0, [pc, #0x2c]
	ands	r0, r1
	strh	r0, [r7, #0xc]
	ldrb	r1, [r7, #0xd]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7, #0xd]
	ldr	r0, [r7, #0xc]
	ldr	r1, [pc, #0x1c]
	ands	r0, r1
	str	r0, [r7, #0xc]
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC00
	.word	0xFFFFFC1F
	.word	0xFE007FFF
	.size func_0803D688, .-func_0803D688

@ ============================================================
@ func_0803D7E4   stan 0x0803D7E4   ours 0x0803D458 (rom 0x03D458)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803D7E4
	.type func_0803D7E4, %function
func_0803D7E4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, #0x70
	ldr	r1, [pc, #0x1b4]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	adds	r0, #0x84
	ldr	r1, [pc, #0x1ac]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	adds	r0, #0x98
	ldr	r1, [pc, #0x1a4]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r1, [pc, #0x19c]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	adds	r0, #0xc4
	ldr	r1, [pc, #0x194]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	adds	r0, #0xd8
	ldr	r1, [pc, #0x18c]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	adds	r0, #0xf0
	ldr	r1, [pc, #0x184]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x17c]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x170]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x96
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x168]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x15c]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x154]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xb6
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x148]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xc0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x140]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xca
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x134]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xd4
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x12c]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xde
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x120]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xe8
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x118]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x10c]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xfe
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x104]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xf8]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x8a
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xf0]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x8f
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xe4]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x94
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xdc]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xd0]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0x9f
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xc8]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xa4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xbc]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xb4]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xaf
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xa8]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xa0]
	adds	r2, r5, #0
	bl	func_0803D688
	movs	r1, #0xca
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0x94]
	adds	r2, r5, #0
	bl	func_0803D688
	adds	r0, r4, #0
	bl	func_080A0A04
	cmp	r0, #0
	beq	.L0803D612
	ldr	r1, [pc, #0x88]
	adds	r2, r5, #0
	bl	func_0803D688
.L0803D612:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080F2068
	.word	0x080F12DC
	.word	0x080F181C
	.word	0x080F7ED4
	.word	0x080F7A18
	.word	0x080F7058
	.word	0x080F6AF0
	.word	0x080F5BCC
	.word	0x080F5F20
	.word	0x080F421C
	.word	0x080F4D9C
	.word	0x080F45D0
	.word	0x080F5228
	.word	0x080F63A8
	.word	0x080F2C14
	.word	0x080F5A58
	.word	0x080F2C64
	.word	0x080F3834
	.word	0x080F2E40
	.word	0x080F286C
	.word	0x080F55F0
	.word	0x080F6644
	.word	0x080F2354
	.word	0x080F3B4C
	.word	0x080F3C38
	.word	0x080F6854
	.word	0x080F739C
	.word	0x080F261C
	.word	0x080F51D8
	.word	0x080F636C
	.word	0x080F41D0
	.word	0x080F221C
	.size func_0803D7E4, .-func_0803D7E4

@ ============================================================
@ func_0803DA24   stan 0x0803DA24   ours 0x0803D698 (rom 0x03D698)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DA24
	.type func_0803DA24, %function
func_0803DA24:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r0, #0xc
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803D6B4
	movs	r0, #0
	b	.L0803D6E8
	.word	0x000021CA
.L0803D6B4:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D6D4
	movs	r0, #4
	b	.L0803D6E8
.L0803D6D4:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803D6E6
	cmp	r4, #2
	bne	.L0803D6E2
	movs	r0, #3
	b	.L0803D6E8
.L0803D6E2:
	movs	r0, #1
	b	.L0803D6E8
.L0803D6E6:
	movs	r0, #2
.L0803D6E8:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803DA24, .-func_0803DA24

@ ============================================================
@ func_0803DA7C   stan 0x0803DA7C   ours 0x0803D6F0 (rom 0x03D6F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DA7C
	.type func_0803DA7C, %function
func_0803DA7C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x3c]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803D70A
	b	.L0803D896
.L0803D70A:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r7, [r4, #1]
	ldrb	r0, [r4, #2]
	mov	r8, r0
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_080A0490
	adds	r4, r0, #0
	cmp	r4, #3
	bne	.L0803D7DE
	cmp	r7, #2
	bne	.L0803D744
	mov	r0, r8
	cmp	r0, #0xd
	bne	.L0803D744
	movs	r0, #0x16
	b	.L0803D8C8
	.word	0x000021CA
	.word	0x00001CD4
.L0803D744:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803D75C
	movs	r0, #0x17
	b	.L0803D8C8
	.word	0x216B0000
	.byte	0x00
	.byte	0x00
.L0803D75C:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r6, [r0]
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	bl	func_080A0384
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803D788
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803D788
	cmp	r0, #4
	bne	.L0803D7AC
.L0803D788:
	cmp	r4, #0
	beq	.L0803D7A0
	cmp	r6, #0
	beq	.L0803D79C
	movs	r0, #0xd
	b	.L0803D8C8
	.word	0x00002148
	.word	0x00001CD4
.L0803D79C:
	movs	r0, #0xc
	b	.L0803D8C8
.L0803D7A0:
	cmp	r6, #0
	beq	.L0803D7A8
	movs	r0, #0xf
	b	.L0803D8C8
.L0803D7A8:
	movs	r0, #0xe
	b	.L0803D8C8
.L0803D7AC:
	cmp	r6, #0
	beq	.L0803D7C2
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803D7C2
	cmp	r4, #0
	beq	.L0803D7BE
	movs	r0, #8
	b	.L0803D8C8
.L0803D7BE:
	movs	r0, #0xb
	b	.L0803D8C8
.L0803D7C2:
	cmp	r4, #0
	beq	.L0803D7D2
	cmp	r6, #0
	beq	.L0803D7CE
	movs	r0, #7
	b	.L0803D8C8
.L0803D7CE:
	movs	r0, #6
	b	.L0803D8C8
.L0803D7D2:
	cmp	r6, #0
	beq	.L0803D7DA
	movs	r0, #0xa
	b	.L0803D8C8
.L0803D7DA:
	movs	r0, #9
	b	.L0803D8C8
.L0803D7DE:
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	bl	sub_0809DEE4
	cmp	r0, #4
	bls	.L0803D812
	cmp	r7, #1
	bne	.L0803D896
	movs	r0, #1
	mov	r1, r8
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D804
	movs	r0, #0x13
	b	.L0803D8C8
	.word	0x00001D6C
.L0803D804:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803D80E
	movs	r0, #0x14
	b	.L0803D8C8
.L0803D80E:
	movs	r0, #0x15
	b	.L0803D8C8
.L0803D812:
	cmp	r7, #2
	bne	.L0803D834
	mov	r0, r8
	cmp	r0, #0x1e
	bne	.L0803D834
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803D834
	movs	r0, #0x11
	b	.L0803D8C8
	.word	0x21A30000
	.byte	0x00
	.byte	0x00
.L0803D834:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	movs	r1, #3
	bl	func_080A01F8
	cmp	r7, #3
	bne	.L0803D878
	mov	r1, r8
	cmp	r1, #0xe
	bne	.L0803D878
	cmp	r4, #0
	bne	.L0803D878
	cmp	r0, #0
	beq	.L0803D878
	bl	sub_0809DED0
	ldr	r1, [pc, #0x18]
	cmp	r0, r1
	bls	.L0803D878
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803D878
	movs	r0, #0x12
	b	.L0803D8C8
	.word	0x00001CD4
	.word	0x0000270F
	.word	0x000021A3
.L0803D878:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D88A
	movs	r0, #0x10
	b	.L0803D8C8
.L0803D88A:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803D8A0
.L0803D896:
	movs	r0, #0
	b	.L0803D8C8
	.word	0x215A0000
	.byte	0x00
	.byte	0x00
.L0803D8A0:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803D8BC
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803D8B8
	cmp	r7, #1
	bne	.L0803D8B4
	movs	r0, #5
	b	.L0803D8C8
.L0803D8B4:
	movs	r0, #3
	b	.L0803D8C8
.L0803D8B8:
	movs	r0, #4
	b	.L0803D8C8
.L0803D8BC:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803D8C6
	movs	r0, #2
	b	.L0803D8C8
.L0803D8C6:
	movs	r0, #1
.L0803D8C8:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803DA7C, .-func_0803DA7C

@ ============================================================
@ func_0803DC64   stan 0x0803DC64   ours 0x0803D8D8 (rom 0x03D8D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DC64
	.type func_0803DC64, %function
func_0803DC64:
	push	{r4, lr}
	sub	sp, #4
	adds	r2, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r2, r1
	ldrb	r1, [r0]
	movs	r0, #0xc
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803D8F4
	movs	r0, #0
	b	.L0803D91E
	.word	0x000021CA
.L0803D8F4:
	mov	r4, sp
	adds	r1, r2, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D914
	movs	r0, #3
	b	.L0803D91E
.L0803D914:
	cmp	r4, #0
	beq	.L0803D91C
	movs	r0, #1
	b	.L0803D91E
.L0803D91C:
	movs	r0, #2
.L0803D91E:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DC64, .-func_0803DC64

@ ============================================================
@ sub_0803D928   no stan match   ours 0x0803D928 (rom 0x03D928)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803D928
	.type sub_0803D928, %function
sub_0803D928:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r0, [pc, #0x28]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_080A0384
	cmp	r0, #0
	bne	.L0803D93E
	b	.L0803DA52
.L0803D93E:
	bl	sub_0809E510
	cmp	r0, #0x3b
	bls	.L0803D948
	b	.L0803DA4E
.L0803D948:
	adds	r0, r4, #0
	bl	func_080A0490
	adds	r6, r0, #0
	cmp	r6, #0x1f
	bne	.L0803D95C
	movs	r0, #3
	b	.L0803DA54
	.word	0x00001CD4
.L0803D95C:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r0, #2
	bne	.L0803D97A
	cmp	r1, #0xd
	bne	.L0803D97A
	movs	r0, #5
	b	.L0803DA54
.L0803D97A:
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DA24
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803DA24
	cmp	r0, #4
	beq	.L0803DA24
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r2, [r0]
	subs	r0, r6, #3
	cmp	r0, #0x1c
	bhi	.L0803DA4A
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00002148
	.word	0x0803D9AC
	.word	0x0803DA28
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA20
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA32
	.word	0x0803DA4A
	.word	0x0803DA40
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA46
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0xD1122C01
.L0803DA24:
	movs	r0, #2
	b	.L0803DA54
	.word	0xD0FB2A00
	.word	0xD10C2C00
	.word	0x2A00E7F8
	.word	0x2C02D0F6
	.word	0x2C00D0F4
	.word	0xE7F1D105
	.word	0xD1022C03
	.word	0x2A00E7EE
	.byte	0xEC
	.byte	0xD0
.L0803DA4A:
	movs	r0, #1
	b	.L0803DA54
.L0803DA4E:
	movs	r0, #4
	b	.L0803DA54
.L0803DA52:
	movs	r0, #0
.L0803DA54:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0803D928, .-sub_0803D928

@ ============================================================
@ func_0803DDE8   stan 0x0803DDE8   ours 0x0803DA5C (rom 0x03DA5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DDE8
	.type func_0803DDE8, %function
func_0803DDE8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x54]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	blt	.L0803DAB6
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	mov	r0, sp
	ldrb	r6, [r0]
	ldrb	r7, [r4, #1]
	ldrb	r0, [r4, #2]
	mov	r8, r0
	ldrb	r4, [r4, #3]
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803DAB6
	subs	r1, #0xc
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	blt	.L0803DAC4
	cmp	r6, #1
	bhi	.L0803DAB6
	cmp	r6, #1
	bne	.L0803DAC4
	cmp	r7, #3
	bne	.L0803DAC4
	mov	r0, r8
	cmp	r0, #0x1c
	bls	.L0803DAC4
.L0803DAB6:
	movs	r0, #0
	b	.L0803DB32
	.word	0x21CA0000
	.word	0x21810000
	.byte	0x00
	.byte	0x00
.L0803DAC4:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803DADC
	movs	r0, #5
	b	.L0803DB32
	.word	0x21810000
	.byte	0x00
	.byte	0x00
.L0803DADC:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DAEE
	movs	r0, #4
	b	.L0803DB32
.L0803DAEE:
	cmp	r6, #1
	bne	.L0803DB10
	cmp	r7, #2
	bne	.L0803DB10
	mov	r0, r8
	cmp	r0, #0xf
	bne	.L0803DB10
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803DB10
.L0803DB08:
	movs	r0, #2
	b	.L0803DB32
	.word	0x00002175
.L0803DB10:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0xc2
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x82
	lsls	r1, r1, #0xb
	cmp	r0, r1
	bne	.L0803DB30
	cmp	r4, #6
	bne	.L0803DB08
	movs	r0, #3
	b	.L0803DB32
	.word	0x00002174
.L0803DB30:
	movs	r0, #1
.L0803DB32:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803DDE8, .-func_0803DDE8

@ ============================================================
@ func_0803DECC   stan 0x0803DECC   ours 0x0803DB40 (rom 0x03DB40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DECC
	.type func_0803DECC, %function
func_0803DECC:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DB62
	movs	r0, #1
	b	.L0803DB64
.L0803DB62:
	movs	r0, #2
.L0803DB64:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DECC, .-func_0803DECC

@ ============================================================
@ func_0803DEF8   stan 0x0803DEF8   ours 0x0803DB6C (rom 0x03DB6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DEF8
	.type func_0803DEF8, %function
func_0803DEF8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803DB88
	movs	r0, #0
	b	.L0803DBBC
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DB88:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DBA8
	movs	r0, #4
	b	.L0803DBBC
.L0803DBA8:
	cmp	r4, #3
	bne	.L0803DBBA
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803DBB6
	movs	r0, #2
	b	.L0803DBBC
.L0803DBB6:
	movs	r0, #3
	b	.L0803DBBC
.L0803DBBA:
	movs	r0, #1
.L0803DBBC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803DEF8, .-func_0803DEF8

@ ============================================================
@ func_0803DF50   stan 0x0803DF50   ours 0x0803DBC4 (rom 0x03DBC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DF50
	.type func_0803DF50, %function
func_0803DF50:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldr	r2, [pc, #0x10]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803DBE0
	movs	r0, #0
	b	.L0803DBFE
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DBE0:
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DBFC
	movs	r0, #1
	b	.L0803DBFE
.L0803DBFC:
	movs	r0, #2
.L0803DBFE:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DF50, .-func_0803DF50

@ ============================================================
@ func_0803DF94   stan 0x0803DF94   ours 0x0803DC08 (rom 0x03DC08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DF94
	.type func_0803DF94, %function
func_0803DF94:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldr	r2, [pc, #0x10]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803DC24
	movs	r0, #0
	b	.L0803DC54
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DC24:
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DC42
	movs	r0, #4
	b	.L0803DC54
.L0803DC42:
	cmp	r4, #2
	bne	.L0803DC4A
	movs	r0, #2
	b	.L0803DC54
.L0803DC4A:
	cmp	r4, #0
	beq	.L0803DC52
	movs	r0, #1
	b	.L0803DC54
.L0803DC52:
	movs	r0, #3
.L0803DC54:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DF94, .-func_0803DF94

@ ============================================================
@ func_0803DFE8   stan 0x0803DFE8   ours 0x0803DC5C (rom 0x03DC5C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803DFE8
	.type func_0803DFE8, %function
func_0803DFE8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r0, #0xc
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803DC80
	movs	r0, #0
	b	.L0803DE08
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DC80:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	mov	r8, r0
	ldrb	r7, [r4, #2]
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r1, [pc, #0x1c]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_080A0490
	adds	r6, r0, #0
	cmp	r6, #0x13
	bne	.L0803DD5E
	mov	r0, r8
	cmp	r0, #2
	bne	.L0803DCC0
	cmp	r7, #9
	bne	.L0803DCB8
	movs	r0, #0x15
	b	.L0803DE08
	.word	0x00001CD4
.L0803DCB8:
	cmp	r7, #0xd
	bne	.L0803DCC0
	movs	r0, #0x16
	b	.L0803DE08
.L0803DCC0:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803DCD8
	movs	r0, #0x17
	b	.L0803DE08
	.word	0x216C0000
	.byte	0x00
	.byte	0x00
.L0803DCD8:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r6, [r0]
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	bl	func_080A0384
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DD04
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803DD04
	cmp	r0, #4
	bne	.L0803DD28
.L0803DD04:
	cmp	r4, #0
	beq	.L0803DD1C
	cmp	r6, #0
	beq	.L0803DD18
	movs	r0, #0x12
	b	.L0803DE08
	.word	0x00002148
	.word	0x00001CD4
.L0803DD18:
	movs	r0, #0x11
	b	.L0803DE08
.L0803DD1C:
	cmp	r6, #0
	beq	.L0803DD24
	movs	r0, #0x14
	b	.L0803DE08
.L0803DD24:
	movs	r0, #0x13
	b	.L0803DE08
.L0803DD28:
	cmp	r6, #0
	beq	.L0803DD42
	mov	r0, sb
	cmp	r0, #0
	beq	.L0803DD36
	cmp	r0, #2
	bne	.L0803DD42
.L0803DD36:
	cmp	r4, #0
	beq	.L0803DD3E
	movs	r0, #0xd
	b	.L0803DE08
.L0803DD3E:
	movs	r0, #0x10
	b	.L0803DE08
.L0803DD42:
	cmp	r4, #0
	beq	.L0803DD52
	cmp	r6, #0
	beq	.L0803DD4E
	movs	r0, #0xc
	b	.L0803DE08
.L0803DD4E:
	movs	r0, #0xb
	b	.L0803DE08
.L0803DD52:
	cmp	r6, #0
	beq	.L0803DD5A
	movs	r0, #0xf
	b	.L0803DE08
.L0803DD5A:
	movs	r0, #0xe
	b	.L0803DE08
.L0803DD5E:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	sub_0809DEE4
	cmp	r0, #4
	bls	.L0803DD8E
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DD80
	movs	r0, #0xa
	b	.L0803DE08
	.word	0x00001EB8
.L0803DD80:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803DD8A
	movs	r0, #7
	b	.L0803DE08
.L0803DD8A:
	movs	r0, #6
	b	.L0803DE08
.L0803DD8E:
	adds	r0, r4, #0
	movs	r1, #0x13
	bl	func_080A01F8
	mov	r1, r8
	cmp	r1, #3
	bne	.L0803DDCC
	cmp	r7, #0xe
	bne	.L0803DDCC
	cmp	r6, #0
	bne	.L0803DDCC
	cmp	r0, #0
	beq	.L0803DDCC
	bl	sub_0809DED0
	ldr	r1, [pc, #0x14]
	cmp	r0, r1
	bls	.L0803DDCC
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803DDCC
	movs	r0, #9
	b	.L0803DE08
	.word	0x0000270F
	.word	0x000021A4
.L0803DDCC:
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DDDE
	movs	r0, #8
	b	.L0803DE08
.L0803DDDE:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803DDE8
	movs	r0, #3
	b	.L0803DE08
.L0803DDE8:
	mov	r1, sb
	cmp	r1, #2
	bne	.L0803DDFC
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803DDF8
	movs	r0, #4
	b	.L0803DE08
.L0803DDF8:
	movs	r0, #5
	b	.L0803DE08
.L0803DDFC:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803DE06
	movs	r0, #2
	b	.L0803DE08
.L0803DE06:
	movs	r0, #1
.L0803DE08:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803DFE8, .-func_0803DFE8

@ ============================================================
@ func_0803E1A4   stan 0x0803E1A4   ours 0x0803DE18 (rom 0x03DE18)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E1A4
	.type func_0803E1A4, %function
func_0803E1A4:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803DE34
	movs	r0, #0
	b	.L0803DE68
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DE34:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DE54
	movs	r0, #4
	b	.L0803DE68
.L0803DE54:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803DE66
	cmp	r4, #2
	bne	.L0803DE62
	movs	r0, #3
	b	.L0803DE68
.L0803DE62:
	movs	r0, #1
	b	.L0803DE68
.L0803DE66:
	movs	r0, #2
.L0803DE68:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E1A4, .-func_0803E1A4

@ ============================================================
@ func_0803E1FC   stan 0x0803E1FC   ours 0x0803DE70 (rom 0x03DE70)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E1FC
	.type func_0803E1FC, %function
func_0803E1FC:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803DE8C
	movs	r0, #0
	b	.L0803DECE
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DE8C:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r6, [r4, #1]
	ldrb	r4, [r4, #2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DEAE
	movs	r0, #2
	b	.L0803DECE
.L0803DEAE:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	bl	func_080A0490
	cmp	r6, #2
	bne	.L0803DECC
	cmp	r4, #5
	bne	.L0803DECC
	cmp	r0, #0x19
	beq	.L0803DECC
	movs	r0, #3
	b	.L0803DECE
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803DECC:
	movs	r0, #1
.L0803DECE:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803E1FC, .-func_0803E1FC

@ ============================================================
@ func_0803E264   stan 0x0803E264   ours 0x0803DED8 (rom 0x03DED8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E264
	.type func_0803E264, %function
func_0803E264:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803DEF8
	movs	r0, #0
	b	.L0803E072
	.word	0x000021CA
.L0803DEF8:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	mov	r8, r0
	ldrb	r6, [r4, #2]
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_080A0490
	adds	r4, r0, #0
	mov	r0, r8
	cmp	r0, #2
	bne	.L0803DF2C
	cmp	r6, #5
	bne	.L0803DF2C
	cmp	r4, #0x19
	beq	.L0803DF30
	movs	r0, #5
	b	.L0803E072
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803DF2C:
	cmp	r4, #0x19
	bne	.L0803DFD8
.L0803DF30:
	mov	r1, r8
	cmp	r1, #2
	bne	.L0803DF46
	cmp	r6, #9
	bne	.L0803DF3E
	movs	r0, #0x10
	b	.L0803E072
.L0803DF3E:
	cmp	r6, #0xd
	bne	.L0803DF46
	movs	r0, #0x11
	b	.L0803E072
.L0803DF46:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	ldrb	r2, [r0]
	lsrs	r2, r2, #7
	adds	r1, #1
	adds	r0, r5, r1
	ldrb	r0, [r0]
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	cmp	r0, #1
	bne	.L0803DF68
	movs	r0, #0x12
	b	.L0803E072
	.word	0x0000216B
.L0803DF68:
	ldr	r1, [pc, #0x38]
	adds	r0, r5, r1
	ldrb	r4, [r0]
	ldr	r1, [pc, #0x38]
	adds	r0, r5, r1
	bl	func_080A0384
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r7, r1, #0x1f
	mov	sb, r7
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DF96
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803DF96
	cmp	r0, #4
	bne	.L0803DFBC
.L0803DF96:
	mov	r0, sb
	cmp	r0, #0
	beq	.L0803DFB0
	cmp	r4, #0
	beq	.L0803DFAC
	movs	r0, #0xd
	b	.L0803E072
	.word	0x00002148
	.word	0x00001CD4
.L0803DFAC:
	movs	r0, #0xc
	b	.L0803E072
.L0803DFB0:
	cmp	r4, #0
	beq	.L0803DFB8
	movs	r0, #0xf
	b	.L0803E072
.L0803DFB8:
	movs	r0, #0xe
	b	.L0803E072
.L0803DFBC:
	cmp	r7, #0
	beq	.L0803DFCC
	cmp	r4, #0
	beq	.L0803DFC8
	movs	r0, #9
	b	.L0803E072
.L0803DFC8:
	movs	r0, #8
	b	.L0803E072
.L0803DFCC:
	cmp	r4, #0
	beq	.L0803DFD4
	movs	r0, #0xb
	b	.L0803E072
.L0803DFD4:
	movs	r0, #0xa
	b	.L0803E072
.L0803DFD8:
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	bl	sub_0809DEE4
	cmp	r0, #4
	bls	.L0803E004
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E062
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E000
	movs	r0, #3
	b	.L0803E072
	.word	0x00001F38
.L0803E000:
	movs	r0, #4
	b	.L0803E072
.L0803E004:
	ldr	r1, [pc, #0x40]
	adds	r0, r5, r1
	movs	r1, #0x19
	bl	func_080A01F8
	mov	r1, r8
	cmp	r1, #3
	bne	.L0803E054
	cmp	r6, #0xe
	bne	.L0803E054
	cmp	r4, #0
	bne	.L0803E054
	cmp	r0, #0
	beq	.L0803E054
	bl	sub_0809DED0
	ldr	r1, [pc, #0x24]
	cmp	r0, r1
	bls	.L0803E054
	ldr	r1, [pc, #0x24]
	adds	r0, r5, r1
	ldrb	r2, [r0]
	lsrs	r2, r2, #7
	adds	r1, #1
	adds	r0, r5, r1
	ldrb	r0, [r0]
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	cmp	r0, #2
	beq	.L0803E054
	movs	r0, #7
	b	.L0803E072
	.word	0x00001CD4
	.word	0x0000270F
	.word	0x000021A3
.L0803E054:
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E066
.L0803E062:
	movs	r0, #6
	b	.L0803E072
.L0803E066:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E070
	movs	r0, #2
	b	.L0803E072
.L0803E070:
	movs	r0, #1
.L0803E072:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E264, .-func_0803E264

@ ============================================================
@ func_0803E40C   stan 0x0803E40C   ours 0x0803E080 (rom 0x03E080)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E40C
	.type func_0803E40C, %function
func_0803E40C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	mov	r5, sp
	adds	r1, r4, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r1, [r5, #3]
	ldr	r0, [pc, #0x14]
	adds	r4, r4, r0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0803E0B0
	cmp	r1, #0
	bne	.L0803E0B0
	movs	r0, #1
	b	.L0803E0B2
	.word	0x21870000
	.byte	0x00
	.byte	0x00
.L0803E0B0:
	movs	r0, #0
.L0803E0B2:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E40C, .-func_0803E40C

@ ============================================================
@ func_0803E448   stan 0x0803E448   ours 0x0803E0BC (rom 0x03E0BC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E448
	.type func_0803E448, %function
func_0803E448:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E0D8
	movs	r0, #0
	b	.L0803E10C
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E0D8:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E0F8
	movs	r0, #4
	b	.L0803E10C
.L0803E0F8:
	cmp	r4, #1
	bne	.L0803E10A
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E106
	movs	r0, #2
	b	.L0803E10C
.L0803E106:
	movs	r0, #3
	b	.L0803E10C
.L0803E10A:
	movs	r0, #1
.L0803E10C:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E448, .-func_0803E448

@ ============================================================
@ func_0803E4A0   stan 0x0803E4A0   ours 0x0803E114 (rom 0x03E114)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E4A0
	.type func_0803E4A0, %function
func_0803E4A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E134
	movs	r0, #0
	b	.L0803E284
	.word	0x000021CA
.L0803E134:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r7, [r4, #1]
	ldrb	r6, [r4, #2]
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r0, [pc, #0x18]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_080A0490
	mov	r8, r0
	cmp	r0, #0xc
	bne	.L0803E1E2
	cmp	r7, #2
	bne	.L0803E170
	cmp	r6, #9
	bne	.L0803E168
	movs	r0, #0x10
	b	.L0803E284
	.word	0x00001CD4
.L0803E168:
	cmp	r6, #0xd
	bne	.L0803E170
	movs	r0, #0x11
	b	.L0803E284
.L0803E170:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803E188
	movs	r0, #0x12
	b	.L0803E284
	.word	0x216C0000
	.byte	0x00
	.byte	0x00
.L0803E188:
	ldr	r1, [pc, #0x30]
	adds	r0, r5, r1
	bl	func_080A0384
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	mov	r8, r4
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E1B0
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803E1B0
	cmp	r0, #4
	bne	.L0803E1C4
.L0803E1B0:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0803E1C0
	movs	r0, #0xe
	b	.L0803E284
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803E1C0:
	movs	r0, #0xf
	b	.L0803E284
.L0803E1C4:
	mov	r1, sb
	cmp	r1, #1
	bne	.L0803E1D6
	cmp	r4, #0
	beq	.L0803E1D2
	movs	r0, #0xb
	b	.L0803E284
.L0803E1D2:
	movs	r0, #0xd
	b	.L0803E284
.L0803E1D6:
	cmp	r4, #0
	beq	.L0803E1DE
	movs	r0, #0xa
	b	.L0803E284
.L0803E1DE:
	movs	r0, #0xc
	b	.L0803E284
.L0803E1E2:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	sub_0809DEE4
	cmp	r0, #4
	bls	.L0803E21C
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E204
	movs	r0, #9
	b	.L0803E284
	.word	0x00001E28
.L0803E204:
	mov	r0, sb
	cmp	r0, #4
	bne	.L0803E218
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E214
	movs	r0, #5
	b	.L0803E284
.L0803E214:
	movs	r0, #6
	b	.L0803E284
.L0803E218:
	movs	r0, #4
	b	.L0803E284
.L0803E21C:
	adds	r0, r4, #0
	movs	r1, #0xc
	bl	func_080A01F8
	cmp	r7, #3
	bne	.L0803E25C
	cmp	r6, #0xe
	bne	.L0803E25C
	mov	r1, r8
	cmp	r1, #0
	bne	.L0803E25C
	cmp	r0, #0
	beq	.L0803E25C
	bl	sub_0809DED0
	ldr	r1, [pc, #0x18]
	cmp	r0, r1
	bls	.L0803E25C
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803E25C
	movs	r0, #7
	b	.L0803E284
	.word	0x270F0000
	.word	0x21A50000
	.byte	0x00
	.byte	0x00
.L0803E25C:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E26E
	movs	r0, #8
	b	.L0803E284
.L0803E26E:
	mov	r0, sb
	cmp	r0, #1
	bne	.L0803E282
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E27E
	movs	r0, #2
	b	.L0803E284
.L0803E27E:
	movs	r0, #3
	b	.L0803E284
.L0803E282:
	movs	r0, #1
.L0803E284:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E4A0, .-func_0803E4A0

@ ============================================================
@ func_0803E620   stan 0x0803E620   ours 0x0803E294 (rom 0x03E294)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E620
	.type func_0803E620, %function
func_0803E620:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E2B0
	movs	r0, #0
	b	.L0803E2EE
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E2B0:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E2D0
	movs	r0, #5
	b	.L0803E2EE
.L0803E2D0:
	cmp	r4, #1
	bne	.L0803E2E2
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E2DE
	movs	r0, #3
	b	.L0803E2EE
.L0803E2DE:
	movs	r0, #4
	b	.L0803E2EE
.L0803E2E2:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E2EC
	movs	r0, #2
	b	.L0803E2EE
.L0803E2EC:
	movs	r0, #1
.L0803E2EE:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E620, .-func_0803E620

@ ============================================================
@ func_0803E684   stan 0x0803E684   ours 0x0803E2F8 (rom 0x03E2F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E684
	.type func_0803E684, %function
func_0803E684:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	adds	r6, r0, #0
	ldrb	r0, [r4, #2]
	adds	r4, r0, #0
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E324
	movs	r0, #2
	b	.L0803E356
.L0803E324:
	movs	r3, #0xc8
	str	r3, [sp, #4]
	ldrb	r0, [r5, #0x10]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #8]
	add	r2, sp, #8
	add	r0, sp, #4
	cmp	r3, r1
	bls	.L0803E342
	adds	r0, r2, #0
.L0803E342:
	ldr	r0, [r0]
	cmp	r0, #1
	bhi	.L0803E354
	cmp	r6, #0
	bne	.L0803E354
	cmp	r4, #2
	bhi	.L0803E354
	movs	r0, #0
	b	.L0803E356
.L0803E354:
	movs	r0, #1
.L0803E356:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803E684, .-func_0803E684

@ ============================================================
@ func_0803E6EC   stan 0x0803E6EC   ours 0x0803E360 (rom 0x03E360)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E6EC
	.type func_0803E6EC, %function
func_0803E6EC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r2, [r4, #1]
	ldrb	r3, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r2, #3
	bne	.L0803E3B4
	cmp	r3, #2
	bne	.L0803E3B4
	ldr	r1, [pc, #0x24]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0x86
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #6
	cmp	r0, r1
	bne	.L0803E3B4
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803E3B0
	movs	r0, #7
	b	.L0803E3EC
	.word	0x21780000
	.word	0x217A0000
	.byte	0x00
	.byte	0x00
.L0803E3B0:
	movs	r0, #0
	b	.L0803E3EC
.L0803E3B4:
	adds	r0, r2, #0
	adds	r1, r3, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E3C6
	movs	r0, #6
	b	.L0803E3EC
.L0803E3C6:
	cmp	r4, #6
	bne	.L0803E3D8
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E3D4
	movs	r0, #2
	b	.L0803E3EC
.L0803E3D4:
	movs	r0, #3
	b	.L0803E3EC
.L0803E3D8:
	cmp	r4, #0
	bne	.L0803E3EA
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E3E6
	movs	r0, #4
	b	.L0803E3EC
.L0803E3E6:
	movs	r0, #5
	b	.L0803E3EC
.L0803E3EA:
	movs	r0, #1
.L0803E3EC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E6EC, .-func_0803E6EC

@ ============================================================
@ func_0803E780   stan 0x0803E780   ours 0x0803E3F4 (rom 0x03E3F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E780
	.type func_0803E780, %function
func_0803E780:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803E414
	movs	r0, #0
	b	.L0803E54E
	.word	0x000021CA
.L0803E414:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r7, [r4, #1]
	ldrb	r6, [r4, #2]
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r0, [pc, #0x18]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_080A0490
	mov	r8, r0
	cmp	r0, #0x15
	bne	.L0803E4C2
	cmp	r7, #2
	bne	.L0803E450
	cmp	r6, #9
	bne	.L0803E448
	movs	r0, #0xe
	b	.L0803E54E
	.word	0x00001CD4
.L0803E448:
	cmp	r6, #0xd
	bne	.L0803E450
	movs	r0, #0xf
	b	.L0803E54E
.L0803E450:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803E468
	movs	r0, #0x10
	b	.L0803E54E
	.word	0x216C0000
	.byte	0x00
	.byte	0x00
.L0803E468:
	ldr	r1, [pc, #0x30]
	adds	r0, r5, r1
	bl	func_080A0384
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	mov	r8, r4
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E490
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803E490
	cmp	r0, #4
	bne	.L0803E4A4
.L0803E490:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0803E4A0
	movs	r0, #0xc
	b	.L0803E54E
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803E4A0:
	movs	r0, #0xd
	b	.L0803E54E
.L0803E4A4:
	mov	r1, sb
	cmp	r1, #3
	bne	.L0803E4B6
	cmp	r4, #0
	beq	.L0803E4B2
	movs	r0, #9
	b	.L0803E54E
.L0803E4B2:
	movs	r0, #0xb
	b	.L0803E54E
.L0803E4B6:
	cmp	r4, #0
	beq	.L0803E4BE
	movs	r0, #8
	b	.L0803E54E
.L0803E4BE:
	movs	r0, #0xa
	b	.L0803E54E
.L0803E4C2:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	sub_0809DEE4
	cmp	r0, #4
	bls	.L0803E4F2
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E4E4
	movs	r0, #7
	b	.L0803E54E
	.word	0x00001EE4
.L0803E4E4:
	mov	r0, sb
	cmp	r0, #3
	bne	.L0803E4EE
	movs	r0, #4
	b	.L0803E54E
.L0803E4EE:
	movs	r0, #3
	b	.L0803E54E
.L0803E4F2:
	adds	r0, r4, #0
	movs	r1, #0x15
	bl	func_080A01F8
	cmp	r7, #3
	bne	.L0803E530
	cmp	r6, #0xe
	bne	.L0803E530
	mov	r1, r8
	cmp	r1, #0
	bne	.L0803E530
	cmp	r0, #0
	beq	.L0803E530
	bl	sub_0809DED0
	ldr	r1, [pc, #0x14]
	cmp	r0, r1
	bls	.L0803E530
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803E530
	movs	r0, #6
	b	.L0803E54E
	.word	0x0000270F
	.word	0x000021A4
.L0803E530:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E542
	movs	r0, #5
	b	.L0803E54E
.L0803E542:
	mov	r0, sb
	cmp	r0, #3
	beq	.L0803E54C
	movs	r0, #1
	b	.L0803E54E
.L0803E54C:
	movs	r0, #2
.L0803E54E:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E780, .-func_0803E780

@ ============================================================
@ func_0803E8E8   stan 0x0803E8E8   ours 0x0803E55C (rom 0x03E55C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E8E8
	.type func_0803E8E8, %function
func_0803E8E8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	blt	.L0803E5BC
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r2, #2
	bne	.L0803E5A0
	cmp	r1, #0x1e
	bne	.L0803E5A0
	ldr	r3, [pc, #0x10]
	adds	r0, r5, r3
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	cmp	r0, #2
	beq	.L0803E5A0
	movs	r0, #5
	b	.L0803E5DC
	.word	0x000021CA
	.word	0x000021A2
.L0803E5A0:
	adds	r0, r2, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E5B0
	movs	r0, #4
	b	.L0803E5DC
.L0803E5B0:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803E5C4
.L0803E5BC:
	movs	r0, #0
	b	.L0803E5DC
	.word	0x0000215A
.L0803E5C4:
	cmp	r4, #1
	beq	.L0803E5CC
	cmp	r4, #3
	bne	.L0803E5D0
.L0803E5CC:
	movs	r0, #3
	b	.L0803E5DC
.L0803E5D0:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E5DA
	movs	r0, #2
	b	.L0803E5DC
.L0803E5DA:
	movs	r0, #1
.L0803E5DC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E8E8, .-func_0803E8E8

@ ============================================================
@ func_0803E970   stan 0x0803E970   ours 0x0803E5E4 (rom 0x03E5E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E970
	.type func_0803E970, %function
func_0803E970:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	adds	r6, r4, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E60C
	movs	r0, #5
	b	.L0803E64E
.L0803E60C:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803E620
	movs	r0, #0
	b	.L0803E64E
	.word	0x000021CA
.L0803E620:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0xc2
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x82
	lsls	r1, r1, #0xb
	cmp	r0, r1
	bne	.L0803E644
	cmp	r4, #6
	bne	.L0803E640
	movs	r0, #4
	b	.L0803E64E
	.word	0x00002174
.L0803E640:
	movs	r0, #3
	b	.L0803E64E
.L0803E644:
	cmp	r6, #6
	beq	.L0803E64C
	movs	r0, #1
	b	.L0803E64E
.L0803E64C:
	movs	r0, #2
.L0803E64E:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803E970, .-func_0803E970

@ ============================================================
@ func_0803E9E4   stan 0x0803E9E4   ours 0x0803E658 (rom 0x03E658)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803E9E4
	.type func_0803E9E4, %function
func_0803E9E4:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r2, [r4, #3]
	adds	r4, r2, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E680
	movs	r0, #5
	b	.L0803E6C6
.L0803E680:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803E694
	movs	r0, #0
	b	.L0803E6C6
	.word	0x000021CA
.L0803E694:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E6C4
	cmp	r4, #6
	bne	.L0803E6C0
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0xc2
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x82
	lsls	r1, r1, #0xb
	cmp	r0, r1
	bne	.L0803E6BC
	movs	r0, #4
	b	.L0803E6C6
	.word	0x21740000
	.byte	0x00
	.byte	0x00
.L0803E6BC:
	movs	r0, #3
	b	.L0803E6C6
.L0803E6C0:
	movs	r0, #1
	b	.L0803E6C6
.L0803E6C4:
	movs	r0, #2
.L0803E6C6:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E9E4, .-func_0803E9E4

@ ============================================================
@ func_0803EA5C   stan 0x0803EA5C   ours 0x0803E6D0 (rom 0x03E6D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EA5C
	.type func_0803EA5C, %function
func_0803EA5C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	mov	r5, sp
	adds	r1, r4, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r1, [r5, #3]
	ldr	r0, [pc, #0x14]
	adds	r4, r4, r0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0803E700
	cmp	r1, #3
	bne	.L0803E700
	movs	r0, #1
	b	.L0803E702
	.word	0x21860000
	.byte	0x00
	.byte	0x00
.L0803E700:
	movs	r0, #0
.L0803E702:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803EA5C, .-func_0803EA5C

@ ============================================================
@ func_0803EA98   stan 0x0803EA98   ours 0x0803E70C (rom 0x03E70C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EA98
	.type func_0803EA98, %function
func_0803EA98:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldr	r2, [pc, #0x10]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803E728
	movs	r0, #0
	b	.L0803E746
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E728:
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E744
	movs	r0, #1
	b	.L0803E746
.L0803E744:
	movs	r0, #2
.L0803E746:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803EA98, .-func_0803EA98

@ ============================================================
@ func_0803EADC   stan 0x0803EADC   ours 0x0803E750 (rom 0x03E750)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EADC
	.type func_0803EADC, %function
func_0803EADC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r0, #0x7c
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803E76C
	movs	r0, #0
	b	.L0803E7AC
	.word	0x000021CA
.L0803E76C:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r0, #2
	bne	.L0803E78A
	cmp	r1, #3
	bne	.L0803E78A
	movs	r0, #9
	b	.L0803E7AC
.L0803E78A:
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E798
	movs	r0, #8
	b	.L0803E7AC
.L0803E798:
	cmp	r4, #1
	beq	.L0803E7A6
	cmp	r4, #3
	beq	.L0803E7A6
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E7AA
.L0803E7A6:
	movs	r0, #1
	b	.L0803E7AC
.L0803E7AA:
	movs	r0, #2
.L0803E7AC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803EADC, .-func_0803EADC

@ ============================================================
@ func_0803EB40   stan 0x0803EB40   ours 0x0803E7B4 (rom 0x03E7B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EB40
	.type func_0803EB40, %function
func_0803EB40:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x30]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	blt	.L0803E806
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r0, #1
	bne	.L0803E806
	movs	r0, #1
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E7F0
	movs	r0, #4
	b	.L0803E808
	.word	0x000021CA
.L0803E7F0:
	cmp	r4, #0
	bne	.L0803E802
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E7FE
	movs	r0, #2
	b	.L0803E808
.L0803E7FE:
	movs	r0, #3
	b	.L0803E808
.L0803E802:
	movs	r0, #1
	b	.L0803E808
.L0803E806:
	movs	r0, #0
.L0803E808:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803EB40, .-func_0803EB40

@ ============================================================
@ func_0803EB9C   stan 0x0803EB9C   ours 0x0803E810 (rom 0x03E810)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EB9C
	.type func_0803EB9C, %function
func_0803EB9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E830
	movs	r0, #0
	b	.L0803E8AA
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E830:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r6, [r4, #1]
	ldrb	r0, [r4, #2]
	mov	r8, r0
	ldrb	r4, [r4, #3]
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	sub_0809DEE4
	adds	r7, r0, #0
	cmp	r7, #4
	bls	.L0803E87E
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E868
	movs	r0, #9
	b	.L0803E8AA
	.word	0x00001E28
.L0803E868:
	cmp	r4, #4
	bne	.L0803E87A
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E876
	movs	r0, #6
	b	.L0803E8AA
.L0803E876:
	movs	r0, #7
	b	.L0803E8AA
.L0803E87A:
	movs	r0, #5
	b	.L0803E8AA
.L0803E87E:
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E890
	movs	r0, #8
	b	.L0803E8AA
.L0803E890:
	cmp	r7, #0
	beq	.L0803E8A8
	cmp	r4, #1
	bne	.L0803E89C
	movs	r0, #3
	b	.L0803E8AA
.L0803E89C:
	cmp	r4, #4
	bne	.L0803E8A4
	movs	r0, #4
	b	.L0803E8AA
.L0803E8A4:
	movs	r0, #2
	b	.L0803E8AA
.L0803E8A8:
	movs	r0, #1
.L0803E8AA:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803EB9C, .-func_0803EB9C

@ ============================================================
@ func_0803EC44   stan 0x0803EC44   ours 0x0803E8B8 (rom 0x03E8B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EC44
	.type func_0803EC44, %function
func_0803EC44:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E8D4
	movs	r0, #0
	b	.L0803E92C
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E8D4:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r6, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E8F4
	movs	r0, #4
	b	.L0803E92C
.L0803E8F4:
	ldr	r0, [pc, #0x1c]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809ECD8
	cmp	r0, #0
	beq	.L0803E918
	adds	r0, r4, #0
	bl	func_0809ECE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E918
	movs	r0, #5
	b	.L0803E92C
	.word	0x1DAC0000
	.byte	0x00
	.byte	0x00
.L0803E918:
	cmp	r6, #4
	bne	.L0803E92A
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E926
	movs	r0, #2
	b	.L0803E92C
.L0803E926:
	movs	r0, #3
	b	.L0803E92C
.L0803E92A:
	movs	r0, #1
.L0803E92C:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803EC44, .-func_0803EC44

@ ============================================================
@ func_0803ECC0   stan 0x0803ECC0   ours 0x0803E934 (rom 0x03E934)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803ECC0
	.type func_0803ECC0, %function
func_0803ECC0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r6, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E95A
	movs	r0, #5
	b	.L0803EA38
.L0803E95A:
	ldr	r7, [r5, #8]
	ldr	r0, [pc, #0x3c]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809EB68
	cmp	r0, #0
	beq	.L0803EA18
	adds	r0, r4, #0
	bl	func_0809EB70
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803EA18
	adds	r0, r4, #0
	bl	func_0809EB8C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803EA18
	subs	r0, r7, #3
	cmp	r0, #1
	bls	.L0803EA18
	adds	r0, r4, #0
	bl	func_0809EB68
	cmp	r0, #0xd
	bhi	.L0803EA18
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00001F64
	.word	0x0803E9A4
	.word	0x0803EA18
	.word	0x0803E9DC
	.word	0x0803EA00
	.word	0x0803EA04
	.word	0x0803EA08
	.word	0x0803EA0C
	.word	0x0803EA0C
	.word	0x0803EA0C
	.word	0x0803EA10
	.word	0x0803EA10
	.word	0x0803EA10
	.word	0x0803EA14
	.word	0x0803EA14
	.word	0x0803EA14
	.word	0x004921FA
	.word	0xF7CD1868
	.word	0x2801FA87
	.word	0x2801D006
	.word	0x2802D302
	.word	0xE011D004
	.word	0xE01F2006
	.word	0xE01D2007
	.word	0xE01B200D
	.word	0xE0192008
	.word	0xE0172009
	.word	0xE015200E
	.word	0xE013200A
	.word	0xE011200B
	.word	0xE00F200C
.L0803EA18:
	cmp	r6, #5
	bgt	.L0803EA26
	cmp	r6, #4
	bge	.L0803EA2E
	cmp	r6, #0
	beq	.L0803EA36
	b	.L0803EA2A
.L0803EA26:
	cmp	r6, #6
	beq	.L0803EA32
.L0803EA2A:
	movs	r0, #1
	b	.L0803EA38
.L0803EA2E:
	movs	r0, #2
	b	.L0803EA38
.L0803EA32:
	movs	r0, #3
	b	.L0803EA38
.L0803EA36:
	movs	r0, #4
.L0803EA38:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803ECC0, .-func_0803ECC0

@ ============================================================
@ func_0803EDCC   stan 0x0803EDCC   ours 0x0803EA40 (rom 0x03EA40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EDCC
	.type func_0803EDCC, %function
func_0803EDCC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r6, [r4, #1]
	ldrb	r0, [r4, #2]
	adds	r7, r0, #0
	ldrb	r4, [r4, #3]
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803EA6C
	movs	r0, #5
	b	.L0803EABC
.L0803EA6C:
	cmp	r6, #2
	bne	.L0803EA8C
	cmp	r7, #0x1e
	bne	.L0803EA8C
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803EA8C
	movs	r0, #6
	b	.L0803EABC
	.word	0x21A20000
	.byte	0x00
	.byte	0x00
.L0803EA8C:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803EAA0
	movs	r0, #0
	b	.L0803EABC
	.word	0x0000215A
.L0803EAA0:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803EABA
	cmp	r4, #1
	bne	.L0803EAAE
	movs	r0, #1
	b	.L0803EABC
.L0803EAAE:
	cmp	r4, #3
	bne	.L0803EAB6
	movs	r0, #2
	b	.L0803EABC
.L0803EAB6:
	movs	r0, #3
	b	.L0803EABC
.L0803EABA:
	movs	r0, #4
.L0803EABC:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803EDCC, .-func_0803EDCC

@ ============================================================
@ func_0803EE50   stan 0x0803EE50   ours 0x0803EAC4 (rom 0x03EAC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0803EE50
	.type func_0803EE50, %function
func_0803EE50:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D52C
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D644
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803EAEA
	movs	r0, #4
	b	.L0803EAFE
.L0803EAEA:
	cmp	r4, #1
	bne	.L0803EAFC
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803EAF8
	movs	r0, #2
	b	.L0803EAFE
.L0803EAF8:
	movs	r0, #3
	b	.L0803EAFE
.L0803EAFC:
	movs	r0, #1
.L0803EAFE:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803EE50, .-func_0803EE50

@ ============================================================
@ sub_0803EB08   no stan match   ours 0x0803EB08 (rom 0x03EB08)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803EB08
	.type sub_0803EB08, %function
sub_0803EB08:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xd3
	lsls	r0, r0, #2
	adds	r1, r4, r0
	ldr	r0, [pc, #0x24]
	str	r0, [r1]
	movs	r2, #0
	str	r2, [r4]
	adds	r0, r4, #0
	adds	r0, #0x24
	movs	r3, #0xda
	lsls	r3, r3, #1
	adds	r1, r4, r3
	str	r2, [r1]
	movs	r1, #0
	movs	r2, #0xc8
	lsls	r2, r2, #1
	bl	memset
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6C50
	.word	0x1C03B500
	.word	0x008020D3
	.word	0x4805181A
	.word	0x20016010
	.word	0x28004008
	.word	0x1C18D002
	.word	0xFD58F7C1
	.word	0x4700BC01
	.word	0x080E6C50
	.word	0x4647B5F0
	.word	0xB085B480
	.word	0x29001C05
	.word	0x1C0ED066
	.word	0x220C4668
	.word	0xFAEAF094
	.word	0x9900240C
	.word	0x4281480F
	.word	0x9902D15C
	.word	0x4281480E
	.word	0x9F01D158
	.word	0x60682000
	.word	0xD83542BC
	.word	0x4680A803
	.word	0xA8031931
	.word	0xF0942208
	.word	0x3408FAD5
	.word	0x48079903
	.word	0xD10D4281
	.word	0x60A82000
	.word	0xC9011931
	.word	0x606960E8
	.word	0x0000E01D
	.word	0x46464952
	.word	0x20524353
	.word	0x45444F43
	.word	0x42814806
	.word	0x1930D10C
	.word	0x61296801
	.word	0x18301D20
	.word	0x00896168
	.word	0x61A81840
	.word	0x0000E009
	.word	0x20525453
	.word	0x42814813
	.word	0x1931D103
	.word	0x61E8C901
	.word	0x46416229
	.word	0x18246848
	.word	0xD9CB42BC
	.word	0x28006868
	.word	0x1C28D01A
	.word	0x22DA3024
	.word	0x18A90052
	.word	0x600C2400
	.word	0x3A242100
	.word	0xFB10F094
	.word	0x008921D2
	.word	0x60041868
	.word	0x005222DC
	.word	0x3A2818A8
	.word	0xF0942100
	.word	0x2001FB05
	.word	0xE0026028
	.word	0x504D554A
	.word	0xB0052000
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.size sub_0803EB08, .-sub_0803EB08

@ ============================================================
@ sub_0803EC4C   no stan match   ours 0x0803EC4C (rom 0x03EC4C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803EC4C
	.type sub_0803EC4C, %function
sub_0803EC4C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0803EC98
	cmp	r0, #1
	bne	.L0803EC98
.L0803EC5A:
	adds	r0, r4, #0
	bl	sub_0803ED54
	adds	r2, r0, #0
	adds	r0, r2, #3
	cmp	r0, #5
	bhi	.L0803EC94
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0803EC78
	.word	0x0803EC90
	.word	0x0803EC90
	.word	0x0803EC90
	.word	0x0803EC94
	.word	0x0803EC94
	.word	0x0803EC90
	.word	0x60202000
.L0803EC94:
	cmp	r2, #0
	beq	.L0803EC5A
.L0803EC98:
	ldr	r0, [r4]
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x47706800
	.word	0x18406840
	.word	0x207F7801
	.word	0x47704008
	.word	0x18406840
	.word	0x09C07800
	.word	0x00004770
	.size sub_0803EC4C, .-sub_0803EC4C

@ ============================================================
@ sub_0803ECBC   no stan match   ours 0x0803ECBC (rom 0x03ECBC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803ECBC
	.type sub_0803ECBC, %function
sub_0803ECBC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0803ECB0
	lsls	r0, r0, #0x18
	ldr	r1, [r5, #4]
	adds	r4, r4, r1
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4, #2]
	lsls	r1, r1, #8
	adds	r2, r2, r1
	ldrb	r1, [r4, #3]
	lsls	r1, r1, #0x10
	adds	r2, r2, r1
	ldrb	r1, [r4, #4]
	lsls	r1, r1, #0x18
	adds	r2, r2, r1
	cmp	r0, #0
	beq	.L0803ECEE
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r2, r2, r0
.L0803ECEE:
	adds	r0, r2, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0803ECBC, .-sub_0803ECBC

@ ============================================================
@ sub_0803ECF8   no stan match   ours 0x0803ECF8 (rom 0x03ECF8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803ECF8
	.type sub_0803ECF8, %function
sub_0803ECF8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0803ECB0
	lsls	r0, r0, #0x18
	ldr	r1, [r5, #4]
	adds	r4, r4, r1
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4, #2]
	lsls	r1, r1, #8
	adds	r2, r2, r1
	cmp	r0, #0
	beq	.L0803ED1E
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r2, r2, r0
.L0803ED1E:
	adds	r0, r2, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0803ECF8, .-sub_0803ECF8

@ ============================================================
@ sub_0803ED28   no stan match   ours 0x0803ED28 (rom 0x03ED28)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803ED28
	.type sub_0803ED28, %function
sub_0803ED28:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	sub_0803ECB0
	lsls	r0, r0, #0x18
	ldr	r1, [r5, #4]
	adds	r4, r4, r1
	ldrb	r1, [r4, #1]
	cmp	r0, #0
	beq	.L0803ED48
	movs	r2, #0xd2
	lsls	r2, r2, #2
	adds	r0, r5, r2
	ldr	r0, [r0]
	adds	r1, r1, r0
.L0803ED48:
	adds	r0, r1, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size sub_0803ED28, .-sub_0803ED28

@ ============================================================
@ sub_0803ED54   no stan match   ours 0x0803ED54 (rom 0x03ED54)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803ED54
	.type sub_0803ED54, %function
sub_0803ED54:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	ldr	r1, [r5, #8]
	bl	sub_0803ECA4
	cmp	r0, #0x24
	bls	.L0803ED66
	b	.L0803F442
.L0803ED66:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803ED74
	.word	0x0803F296
	.word	0x0803EE08
	.word	0x0803EE3E
	.word	0x0803EE78
	.word	0x0803EEAE
	.word	0x0803EEE8
	.word	0x0803EF2A
	.word	0x0803EF66
	.word	0x0803EF92
	.word	0x0803EFBE
	.word	0x0803EFEA
	.word	0x0803F01C
	.word	0x0803F054
	.word	0x0803F08A
	.word	0x0803F0BC
	.word	0x0803F0D2
	.word	0x0803F0E8
	.word	0x0803F0FE
	.word	0x0803F230
	.word	0x0803F11A
	.word	0x0803F14C
	.word	0x0803F17A
	.word	0x0803F19E
	.word	0x0803F1B0
	.word	0x0803F29E
	.word	0x0803F2AA
	.word	0x0803F2D0
	.word	0x0803F2F6
	.word	0x0803F31C
	.word	0x0803F342
	.word	0x0803F368
	.word	0x0803F38E
	.word	0x0803F3AA
	.word	0x0803F3B4
	.word	0x0803F1D8
	.word	0x0803F204
	.word	0x0803F3D6
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6811182A
	.word	0x38040088
	.word	0x68041818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00806810
	.word	0x18183804
	.word	0x00896801
	.word	0x005B23DC
	.word	0x185218EA
	.word	0x60146004
	.word	0x1C2BE22B
	.word	0x24DA3324
	.word	0x19290064
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x68096008
	.word	0x39040089
	.word	0x68081859
	.word	0x23DC0080
	.word	0x18EA005B
	.word	0x68101812
	.word	0x60081900
	.word	0xE20E6010
	.word	0x33241C2B
	.word	0x006424DA
	.word	0x680A1929
	.word	0x38040090
	.word	0x68041818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x00896809
	.word	0x18593904
	.word	0x00806808
	.word	0x005B23DC
	.word	0x181218EA
	.word	0x1B006810
	.word	0x1C2BE7E1
	.word	0x24DA3324
	.word	0x192A0064
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x23DC0089
	.word	0x18EA005B
	.word	0x68111852
	.word	0x60014361
	.word	0xE1D66011
	.word	0x34241C2C
	.word	0x004020DA
	.word	0x681A182B
	.word	0x38040090
	.word	0x68011820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00806818
	.word	0x18263804
	.word	0x29006830
	.word	0xE093D100
	.word	0x22DC0080
	.word	0x18AC0052
	.word	0x68201824
	.word	0xFBAEF091
	.word	0x60206030
	.word	0x1C2CE1B5
	.word	0x20DA3424
	.word	0x182B0040
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x68186018
	.word	0x38040080
	.word	0x68301826
	.word	0xD0732900
	.word	0x22DC0080
	.word	0x18AC0052
	.word	0x68201824
	.word	0xFB92F091
	.word	0x1C2BE7DE
	.word	0x24DA3324
	.word	0x192A0064
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x60011909
	.word	0x1C2BE181
	.word	0x20DA3324
	.word	0x182A0040
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x60011B09
	.word	0x1C2BE16B
	.word	0x21DA3324
	.word	0x186A0049
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x60014361
	.word	0x1C2BE155
	.word	0x22DA3324
	.word	0x18AC0052
	.word	0x00906822
	.word	0x18183804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x29006020
	.word	0x6824D018
	.word	0x3C0400A4
	.word	0x6820191C
	.word	0xFB34F091
	.word	0xE13C6020
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011818
	.word	0xD0012A00
	.word	0x60201E50
	.word	0xD1022900
	.word	0x42402002
	.word	0x6824E203
	.word	0x3C0400A4
	.word	0x6820191C
	.word	0xFB1CF091
	.word	0xE1206020
	.word	0x34241C2C
	.word	0x004921DA
	.word	0x6811186A
	.word	0x38040088
	.word	0x68031820
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00806810
	.word	0x18213804
	.word	0x68082200
	.word	0xD0022800
	.word	0x43184258
	.word	0x600A0FC2
	.word	0x1C2BE105
	.word	0x24DA3324
	.word	0x192A0064
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x22001819
	.word	0x28006808
	.word	0x2C00D12F
	.word	0xE02CD0E5
	.word	0x004921DA
	.word	0x68001868
	.word	0x19400080
	.word	0x68013020
	.word	0x60013101
	.word	0x22DAE0E1
	.word	0x18A80052
	.word	0x00806800
	.word	0x30201940
	.word	0x39016801
	.word	0xE0D66001
	.word	0x005B23DA
	.word	0x680018E8
	.word	0x19400080
	.word	0x68013020
	.word	0x60014249
	.word	0x24DAE0CB
	.word	0x19280064
	.word	0x00806800
	.word	0x1C011940
	.word	0x22003120
	.word	0x28006808
	.word	0x2201D1B7
	.word	0x68A9E7B5
	.word	0xF7FF1C28
	.word	0x1C2CFDCD
	.word	0x00803424
	.word	0x20DC1941
	.word	0x18090040
	.word	0x005222DA
	.word	0x681A18AB
	.word	0xD9002A63
	.word	0x0090E17D
	.word	0x68091820
	.word	0x1C506001
	.word	0xE1766018
	.word	0x1C2868A9
	.word	0xFDB4F7FF
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19520092
	.word	0x34040080
	.word	0x18091929
	.word	0x60086A10
	.word	0x28006818
	.word	0xE162D100
	.word	0x60183801
	.word	0x1C2CE15F
	.word	0x20DA3424
	.word	0x182E0040
	.word	0x008A6831
	.word	0x18201F10
	.word	0x29636803
	.word	0xE080D900
	.word	0x600318A0
	.word	0x60301C48
	.word	0x22DAE07B
	.word	0x18A90052
	.word	0x28006808
	.word	0x3801D075
	.word	0xE0726008
	.word	0x1C2868A9
	.word	0xFD82F7FF
	.word	0x1C2B1C04
	.word	0x20DA3324
	.word	0x182A0040
	.word	0x29636811
	.word	0xE136D900
	.word	0x18180088
	.word	0x1C486004
	.word	0xE1306010
	.word	0x1C2868A9
	.word	0xFD8CF7FF
	.word	0x1C2B1C04
	.word	0x21DA3324
	.word	0x186A0049
	.word	0x29636811
	.word	0x0088D804
	.word	0x60041818
	.word	0x60101C48
	.word	0x300368A8
	.word	0xE12160A8
	.word	0x1C2868A9
	.word	0xFD8EF7FF
	.word	0x1C2B1C04
	.word	0x20DA3324
	.word	0x182A0040
	.word	0x29636811
	.word	0x0088D804
	.word	0x60041818
	.word	0x60101C48
	.word	0x300268A8
	.word	0xE10B60A8
	.word	0x34241C2C
	.word	0x004921DA
	.word	0x6819186B
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x00886819
	.word	0x18203804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x42B26018
	.word	0x681ADD06
	.word	0xD8162A63
	.word	0x18200090
	.word	0xE00F2101
	.word	0xDA0742B2
	.word	0x2A63681A
	.word	0x0090D80D
	.word	0x21011820
	.word	0xE0054249
	.word	0x2A63681A
	.word	0x0090D805
	.word	0x21001820
	.word	0x1C506001
	.word	0x68A86018
	.word	0x60A83001
	.word	0x68A9E0D4
	.word	0xF7FF1C28
	.word	0x60A8FD0B
	.word	0x68A9E0CE
	.word	0xF7FF1C28
	.word	0x1C02FD05
	.word	0x300568A8
	.word	0x23DA60A8
	.word	0x18E9005B
	.word	0x00806808
	.word	0x6A001940
	.word	0xDA682800
	.word	0xE06660AA
	.word	0x1C2868A9
	.word	0xFCF2F7FF
	.word	0x68A81C02
	.word	0x60A83005
	.word	0x006424DA
	.word	0x68081929
	.word	0x19400080
	.word	0x28006A00
	.word	0x60AADC55
	.word	0x68A9E053
	.word	0xF7FF1C28
	.word	0x1C02FCDF
	.word	0x300568A8
	.word	0x20DA60A8
	.word	0x18290040
	.word	0x00806808
	.word	0x6A001940
	.word	0xD1422800
	.word	0xE04060AA
	.word	0x1C2868A9
	.word	0xFCCCF7FF
	.word	0x68A81C02
	.word	0x60A83005
	.word	0x005B23DA
	.word	0x680818E9
	.word	0x19400080
	.word	0x28006A00
	.word	0x60AAD02F
	.word	0x68A9E02D
	.word	0xF7FF1C28
	.word	0x1C02FCB9
	.word	0x300568A8
	.word	0x24DA60A8
	.word	0x19290064
	.word	0x00806808
	.word	0x6A001940
	.word	0xDB1C2800
	.word	0xE01A60AA
	.word	0x1C2868A9
	.word	0xFCA6F7FF
	.word	0x68A81C02
	.word	0x60A83005
	.word	0x004020DA
	.word	0x68081829
	.word	0x19400080
	.word	0x28006A00
	.word	0x60AADD09
	.word	0x22DAE007
	.word	0x18A90052
	.word	0x00806808
	.word	0x6A001940
	.word	0x680860A8
	.word	0xD0512800
	.word	0x60083801
	.word	0x68A8E04E
	.word	0x60A83001
	.word	0xE04A2002
	.word	0x1C2868A9
	.word	0xFC80F7FF
	.word	0x68A81C01
	.word	0x60A83005
	.word	0x009B23D3
	.word	0x680018E8
	.word	0x1C286902
	.word	0xFE7CF093
	.word	0x68A9E039
	.word	0xF7FF1C28
	.word	0x6A29FC6F
	.word	0x18400080
	.word	0x180C6800
	.word	0x33081C23
	.word	0x00C06820
	.word	0x18263008
	.word	0x004020DA
	.word	0x6811182A
	.word	0x19400088
	.word	0x90016A00
	.word	0xD0012900
	.word	0x60101E48
	.word	0x90002000
	.word	0x1C311C18
	.word	0x2300AA01
	.word	0xF91CF0A1
	.word	0x42B21C02
	.word	0x6811D006
	.word	0x42819801
	.word	0x6850D102
	.word	0xE00B60A8
	.word	0x28006860
	.word	0x60A8DD01
	.word	0x68A8E006
	.word	0x60A83005
	.byte	0x02
	.byte	0xE0
.L0803F442:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L0803F44A
	.byte	0x00
	.byte	0x20
.L0803F44A:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size sub_0803ED54, .-sub_0803ED54

@ ============================================================
@ sub_0803F454   no stan match   ours 0x0803F454 (rom 0x03F454)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803F454
	.type sub_0803F454, %function
sub_0803F454:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2, #0x10]
	cmp	r1, r0
	bls	.L0803F468
	ldr	r0, [pc, #4]
	b	.L0803F474
	.word	0x97000000
	.byte	0x0F
	.byte	0x08
.L0803F468:
	ldr	r0, [r2, #0x14]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [r2, #0x18]
	ldr	r1, [r1]
	adds	r0, r0, r1
.L0803F474:
	pop	{r1}
	bx	r1
	.word	0x1C05B530
	.word	0xF7FF1C0C
	.word	0x20D3FB43
	.word	0x18290080
	.word	0x60084808
	.word	0x008921D4
	.word	0x60041868
	.word	0x009222D5
	.word	0x210018A8
	.word	0x32046001
	.word	0x600118A8
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x080E6C64
	.word	0x1C06B570
	.word	0x1C151C0C
	.word	0xFB26F7FF
	.word	0x008020D3
	.word	0x48091831
	.word	0x21D46008
	.word	0x18700089
	.word	0x31046004
	.word	0x60051870
	.word	0x008020D6
	.word	0x20001831
	.word	0x1C306008
	.word	0xBC02BC70
	.word	0x00004708
	.word	0x080E6C64
	.word	0x1C04B530
	.word	0x48071C15
	.word	0x18090089
	.word	0x1C206809
	.word	0xFB30F7FF
	.word	0x008020D6
	.word	0x60251824
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x080F8230
	.word	0x009222D5
	.word	0x60011880
	.word	0x00004770
	.word	0x008921D5
	.word	0x21001840
	.word	0x47706001
	.size sub_0803F454, .-sub_0803F454

@ ============================================================
@ sub_0803F52C   no stan match   ours 0x0803F52C (rom 0x03F52C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803F52C
	.type sub_0803F52C, %function
sub_0803F52C:
	push	{r4, lr}
	adds	r4, r1, #0
	adds	r1, r0, #0
	adds	r1, #0x24
	movs	r2, #0xda
	lsls	r2, r2, #1
	adds	r3, r0, r2
	ldr	r2, [r3]
	cmp	r2, #0x63
	bhi	.L0803F54A
	lsls	r0, r2, #2
	adds	r0, r1, r0
	str	r4, [r0]
	adds	r0, r2, #1
	str	r0, [r3]
.L0803F54A:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_0803F52C, .-sub_0803F52C
