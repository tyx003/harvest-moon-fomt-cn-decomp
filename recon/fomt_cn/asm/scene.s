@ reconstruction of scene.s
@ functions: 1   rom range: 0x00082C - 0x000912
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_0800082C   stan 0x0800082C   ours 0x0800082C (rom 0x00082C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800082C
	.type func_0800082C, %function
func_0800082C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	adds	r5, r0, #0
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L080008F8
	add	r7, sp, #4
	add	r6, sp, #8
.L0800083C:
	ldr	r1, [r5]
	ldr	r2, [r1]
	adds	r0, r7, #0
	ldr	r2, [r2, #0xc]
	bl	sub_080D30CC
	ldr	r1, [sp, #4]
	str	r7, [sp, #0xc]
	str	r1, [sp, #0x10]
	movs	r0, #0
	str	r0, [r7]
	str	r1, [sp]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L08000866
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08000866:
	movs	r4, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L0800087E
	cmp	r1, #0
	beq	.L0800087E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L0800087E:
	str	r4, [r5]
	ldr	r3, [sp]
	cmp	r3, #0
	beq	.L080008F8
	ldr	r1, [r3]
	adds	r0, r6, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #8]
	str	r6, [sp, #0x14]
	str	r0, [sp, #0x18]
	movs	r4, #0
	str	r4, [r6]
	str	r0, [sp, #4]
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L080008B0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080008B0:
	ldr	r0, [sp, #4]
	str	r4, [sp, #4]
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080008CC
	cmp	r1, #0
	beq	.L080008CC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080008CC:
	str	r4, [r5]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080008E0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080008E0:
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080008F2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L080008F2:
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L0800083C
.L080008F8:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.L0800090A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L0800090A:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0800082C, .-func_0800082C
