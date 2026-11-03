@ reconstruction of more_items.s
@ functions: 6   rom range: 0x00FF6C - 0x01002C
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_0800FF8C   stan 0x0800FF8C   ours 0x0800FF6C (rom 0x00FF6C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800FF8C
	.type func_0800FF8C, %function
func_0800FF8C:
	push	{r4, r5, lr}
	movs	r1, #0
	str	r1, [r0]
	adds	r4, r0, #0
	adds	r4, #0x24
	movs	r5, #0x8d
	lsls	r5, r5, #2
	ldrh	r2, [r0, #0x24]
	ldr	r3, [pc, #0x2c]
	adds	r1, r3, #0
	ands	r1, r2
	orrs	r1, r5
	strh	r1, [r0, #0x24]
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
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x47706800
	.word	0x47703004
	.size func_0800FF8C, .-func_0800FF8C

@ ============================================================
@ func_0800FFD8   stan 0x0800FFD8   ours 0x0800FFB8 (rom 0x00FFB8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800FFD8
	.type func_0800FFD8, %function
func_0800FFD8:
	ldr	r1, [r0]
	adds	r1, #4
	adds	r0, r0, r1
	bx	lr
	.size func_0800FFD8, .-func_0800FFD8

@ ============================================================
@ func_0800FFE0   stan 0x0800FFE0   ours 0x0800FFC0 (rom 0x00FFC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800FFE0
	.type func_0800FFE0, %function
func_0800FFE0:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, #0x24
	movs	r2, #6
	bl	memcpy
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0800FFE0, .-func_0800FFE0

@ ============================================================
@ func_0800FFF4   stan 0x0800FFF4   ours 0x0800FFD4 (rom 0x00FFD4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800FFF4
	.type func_0800FFF4, %function
func_0800FFF4:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2]
	cmp	r0, #0x1d
	bhi	.L0800FFEE
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L0800FFE8
	strb	r1, [r0]
.L0800FFE8:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0800FFEE:
	pop	{r0}
	bx	r0
	.size func_0800FFF4, .-func_0800FFF4

@ ============================================================
@ func_08010014   stan 0x08010014   ours 0x0800FFF4 (rom 0x00FFF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08010014
	.type func_08010014, %function
func_08010014:
	push	{lr}
	adds	r0, #0x24
	movs	r2, #6
	bl	memcpy
	pop	{r0}
	bx	r0
	.size func_08010014, .-func_08010014

@ ============================================================
@ func_08010024   stan 0x08010024   ours 0x08010004 (rom 0x010004)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08010024
	.type func_08010024, %function
func_08010024:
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
	.size func_08010024, .-func_08010024
