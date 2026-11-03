@ reconstruction of sram_proxy_2.s
@ functions: 4   rom range: 0x000640 - 0x0007E6
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_08000640   stan 0x08000640   ours 0x08000640 (rom 0x000640)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000640
	.type func_08000640, %function
func_08000640:
	push	{lr}
	adds	r3, r0, #0
	ldr	r2, [pc, #0x14]
	ldrb	r1, [r2]
	cmp	r1, #0
	bne	.L08000654
	movs	r0, #1
	strb	r0, [r2]
	ldr	r0, [pc, #0xc]
	strh	r1, [r0]
.L08000654:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x03000402
	.word	0x03000400
	.word	0xB082B570
	.word	0x22001C06
	.word	0x466923FF
	.word	0x78011888
	.word	0x70014319
	.word	0x06001C50
	.word	0x2A070E02
	.word	0x2400D9F5
	.word	0x022D2580
	.word	0x1C211C30
	.word	0x2308466A
	.word	0xF808F000
	.word	0x42AC3408
	.word	0x2001D3F6
	.word	0xBC70B002
	.word	0x4708BC02
	.size func_08000640, .-func_08000640

@ ============================================================
@ func_080006A4   stan 0x080006A4   ours 0x080006A4 (rom 0x0006A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080006A4
	.type func_080006A4, %function
func_080006A4:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	adds	r2, r3, #0
	ldr	r1, [pc, #0x30]
	movs	r0, #0
	strh	r0, [r1]
	cmp	r2, #0
	beq	.L080006D8
	movs	r6, #1
	movs	r1, #0xe0
	lsls	r1, r1, #0x14
	orrs	r1, r4
	adds	r0, r5, #0
	bl	func_080D38D4
	cmp	r0, #0
	beq	.L080006D6
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, #0
	bl	func_08000728
	movs	r6, #0
.L080006D6:
	adds	r0, r6, #0
.L080006D8:
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x03000400
	.size func_080006A4, .-func_080006A4

@ ============================================================
@ func_080006E4   stan 0x080006E4   ours 0x080006E4 (rom 0x0006E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080006E4
	.type func_080006E4, %function
func_080006E4:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r2, #0
	adds	r2, r3, #0
	ldr	r1, [pc, #0x18]
	movs	r0, #0
	strh	r0, [r1]
	cmp	r2, #0
	beq	.L0800070C
	movs	r0, #0xe0
	lsls	r0, r0, #0x14
	orrs	r0, r4
	adds	r1, r5, #0
	bl	func_080D379C
	movs	r0, #1
	b	.L0800070E
	.word	0x04000000
	.byte	0x00
	.byte	0x03
.L0800070C:
	movs	r0, #0
.L0800070E:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x7900B500
	.word	0x40102203
	.word	0xF0D03003
	.word	0xBC02F851
	.word	0x00004708
	.size func_080006E4, .-func_080006E4

@ ============================================================
@ func_08000728   stan 0x08000728   ours 0x08000728 (rom 0x000728)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000728
	.type func_08000728, %function
func_08000728:
	push	{lr}
	lsls	r1, r1, #0x10
	lsrs	r3, r1, #0x10
	cmp	r3, #0x10
	beq	.L080007C0
	cmp	r3, #0x10
	bgt	.L0800074E
	cmp	r3, #2
	beq	.L08000780
	cmp	r3, #2
	bgt	.L08000744
	cmp	r3, #1
	beq	.L08000772
	b	.L080007E2
.L08000744:
	cmp	r3, #4
	beq	.L0800079C
	cmp	r3, #8
	beq	.L080007B4
	b	.L080007E2
.L0800074E:
	cmp	r3, #0x80
	beq	.L080007D8
	cmp	r3, #0x80
	bgt	.L08000760
	cmp	r3, #0x20
	beq	.L080007A8
	cmp	r3, #0x40
	beq	.L080007CC
	b	.L080007E2
.L08000760:
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r3, r0
	beq	.L0800078C
	movs	r0, #0x80
	lsls	r0, r0, #2
	cmp	r3, r0
	beq	.L0800078C
	b	.L080007E2
.L08000772:
	ldr	r0, [pc, #8]
	ldrh	r1, [r0]
	movs	r2, #1
	b	.L080007DE
	.word	0x04000000
	.byte	0x00
	.byte	0x03
.L08000780:
	ldr	r0, [pc, #4]
	ldrh	r1, [r0]
	movs	r2, #2
	b	.L080007DE
	.word	0x03000400
.L0800078C:
	ldr	r2, [pc, #8]
	ldrh	r1, [r2]
	adds	r0, r3, #0
	orrs	r0, r1
	strh	r0, [r2]
	b	.L080007E2
	.word	0x03000400
.L0800079C:
	ldr	r0, [pc, #4]
	ldrh	r1, [r0]
	movs	r2, #4
	b	.L080007DE
	.word	0x03000400
.L080007A8:
	ldr	r0, [pc, #4]
	ldrh	r1, [r0]
	movs	r2, #0x20
	b	.L080007DE
	.word	0x03000400
.L080007B4:
	ldr	r0, [pc, #4]
	ldrh	r1, [r0]
	movs	r2, #8
	b	.L080007DE
	.word	0x03000400
.L080007C0:
	ldr	r0, [pc, #4]
	ldrh	r1, [r0]
	movs	r2, #0x10
	b	.L080007DE
	.word	0x03000400
.L080007CC:
	ldr	r0, [pc, #4]
	ldrh	r1, [r0]
	movs	r2, #0x40
	b	.L080007DE
	.word	0x03000400
.L080007D8:
	ldr	r0, [pc, #0xc]
	ldrh	r1, [r0]
	movs	r2, #0x80
.L080007DE:
	orrs	r1, r2
	strh	r1, [r0]
.L080007E2:
	pop	{r0}
	bx	r0
	.word	0x03000400
	.word	0x1C02B500
	.word	0x60104805
	.word	0x40082001
	.word	0xD0022800
	.word	0xF7FF1C10
	.word	0xBC01FF03
	.word	0x00004700
	.word	0x080E4E0C
	.word	0x1C02B500
	.word	0x60104805
	.word	0x40082001
	.word	0xD0022800
	.word	0xF7FF1C10
	.word	0xBC01FEF3
	.word	0x00004700
	.word	0x080E4E1C
	.size func_08000728, .-func_08000728
