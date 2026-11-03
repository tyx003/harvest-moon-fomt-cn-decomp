@ reconstruction of code_libc_string.s
@ functions: 7   rom range: 0x0D3100 - 0x0D3376
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ memcmp   stan 0x080D3948   ours 0x080D3100 (rom 0x0D3100)
@ ============================================================
	.thumb
	.thumb_func
	.global memcmp
	.type memcmp, %function
memcmp:
	push	{r4, lr}
	adds	r4, r2, #0
	adds	r3, r0, #0
	adds	r2, r1, #0
	cmp	r4, #3
	bls	.L080D313C
	orrs	r0, r2
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080D313C
	b	.L080D3122
.L080D3118:
	adds	r3, #4
	adds	r2, #4
	subs	r4, #4
	cmp	r4, #3
	bls	.L080D313C
.L080D3122:
	ldr	r1, [r3]
	ldr	r0, [r2]
	cmp	r1, r0
	beq	.L080D3118
	b	.L080D313C
.L080D312C:
	ldrb	r0, [r3]
	ldrb	r1, [r2]
	cmp	r0, r1
	beq	.L080D3138
	subs	r0, r0, r1
	b	.L080D3146
.L080D3138:
	adds	r3, #1
	adds	r2, #1
.L080D313C:
	adds	r0, r4, #0
	subs	r4, #1
	cmp	r0, #0
	bne	.L080D312C
	movs	r0, #0
.L080D3146:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size memcmp, .-memcmp

@ ============================================================
@ memcpy   stan 0x080D3994   ours 0x080D314C (rom 0x0D314C)
@ ============================================================
	.thumb
	.thumb_func
	.global memcpy
	.type memcpy, %function
memcpy:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r5, #0
	adds	r3, r1, #0
	cmp	r2, #0xf
	bls	.L080D318C
	adds	r0, r3, #0
	orrs	r0, r5
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080D318C
	adds	r1, r5, #0
.L080D3166:
	ldm	r3!, {r0}
	stm	r1!, {r0}
	ldm	r3!, {r0}
	stm	r1!, {r0}
	ldm	r3!, {r0}
	stm	r1!, {r0}
	ldm	r3!, {r0}
	stm	r1!, {r0}
	subs	r2, #0x10
	cmp	r2, #0xf
	bhi	.L080D3166
	cmp	r2, #3
	bls	.L080D318A
.L080D3180:
	ldm	r3!, {r0}
	stm	r1!, {r0}
	subs	r2, #4
	cmp	r2, #3
	bhi	.L080D3180
.L080D318A:
	adds	r4, r1, #0
.L080D318C:
	subs	r2, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r2, r0
	beq	.L080D31A6
	adds	r1, r0, #0
.L080D3198:
	ldrb	r0, [r3]
	strb	r0, [r4]
	adds	r3, #1
	adds	r4, #1
	subs	r2, #1
	cmp	r2, r1
	bne	.L080D3198
.L080D31A6:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size memcpy, .-memcpy

@ ============================================================
@ memmove   stan 0x080D39F8   ours 0x080D31B0 (rom 0x0D31B0)
@ ============================================================
	.thumb
	.thumb_func
	.global memmove
	.type memmove, %function
memmove:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r5, #0
	adds	r3, r1, #0
	cmp	r3, r5
	bhs	.L080D31E2
	adds	r0, r3, r2
	cmp	r5, r0
	bhs	.L080D31E2
	adds	r3, r0, #0
	adds	r4, r5, r2
	subs	r2, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r2, r0
	beq	.L080D3234
	adds	r1, r0, #0
.L080D31D2:
	subs	r4, #1
	subs	r3, #1
	ldrb	r0, [r3]
	strb	r0, [r4]
	subs	r2, #1
	cmp	r2, r1
	bne	.L080D31D2
	b	.L080D3234
.L080D31E2:
	cmp	r2, #0xf
	bls	.L080D321A
	adds	r0, r3, #0
	orrs	r0, r4
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080D321A
	adds	r1, r3, #0
.L080D31F4:
	ldm	r1!, {r0}
	stm	r4!, {r0}
	ldm	r1!, {r0}
	stm	r4!, {r0}
	ldm	r1!, {r0}
	stm	r4!, {r0}
	ldm	r1!, {r0}
	stm	r4!, {r0}
	subs	r2, #0x10
	cmp	r2, #0xf
	bhi	.L080D31F4
	cmp	r2, #3
	bls	.L080D3218
.L080D320E:
	ldm	r1!, {r0}
	stm	r4!, {r0}
	subs	r2, #4
	cmp	r2, #3
	bhi	.L080D320E
.L080D3218:
	adds	r3, r1, #0
.L080D321A:
	subs	r2, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r2, r0
	beq	.L080D3234
	adds	r1, r0, #0
.L080D3226:
	ldrb	r0, [r3]
	strb	r0, [r4]
	adds	r3, #1
	adds	r4, #1
	subs	r2, #1
	cmp	r2, r1
	bne	.L080D3226
.L080D3234:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size memmove, .-memmove

@ ============================================================
@ memset   stan 0x080D3A84   ours 0x080D323C (rom 0x0D323C)
@ ============================================================
	.thumb
	.thumb_func
	.global memset
	.type memset, %function
memset:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r3, r5, #0
	cmp	r2, #3
	bls	.L080D3282
	movs	r0, #3
	ands	r0, r5
	cmp	r0, #0
	bne	.L080D3282
	adds	r1, r5, #0
	movs	r0, #0xff
	ands	r4, r0
	lsls	r3, r4, #8
	orrs	r3, r4
	lsls	r0, r3, #0x10
	orrs	r3, r0
	cmp	r2, #0xf
	bls	.L080D3276
.L080D3262:
	stm	r1!, {r3}
	stm	r1!, {r3}
	stm	r1!, {r3}
	stm	r1!, {r3}
	subs	r2, #0x10
	cmp	r2, #0xf
	bhi	.L080D3262
	b	.L080D3276
.L080D3272:
	stm	r1!, {r3}
	subs	r2, #4
.L080D3276:
	cmp	r2, #3
	bhi	.L080D3272
	adds	r3, r1, #0
	b	.L080D3282
.L080D327E:
	strb	r4, [r3]
	adds	r3, #1
.L080D3282:
	adds	r0, r2, #0
	subs	r2, #1
	cmp	r0, #0
	bne	.L080D327E
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size memset, .-memset

@ ============================================================
@ strcat   stan 0x080D3ADC   ours 0x080D3294 (rom 0x0D3294)
@ ============================================================
	.thumb
	.thumb_func
	.global strcat
	.type strcat, %function
strcat:
	push	{r4, r5, r6, lr}
	adds	r2, r0, #0
	adds	r6, r1, #0
	adds	r4, r2, #0
	movs	r0, #3
	ands	r0, r4
	cmp	r0, #0
	bne	.L080D32CA
	ldr	r1, [r4]
	ldr	r5, [pc, #8]
	adds	r0, r1, r5
	bics	r0, r1
	ldr	r3, [pc, #4]
	b	.L080D32C0
	.word	0xFEFEFEFF
	.word	0x80808080
.L080D32B8:
	adds	r2, #4
	ldr	r1, [r2]
	adds	r0, r1, r5
	bics	r0, r1
.L080D32C0:
	ands	r0, r3
	cmp	r0, #0
	beq	.L080D32B8
	b	.L080D32CA
.L080D32C8:
	adds	r2, #1
.L080D32CA:
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080D32C8
	adds	r0, r2, #0
	adds	r1, r6, #0
	bl	strcpy
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size strcat, .-strcat

@ ============================================================
@ strcpy   stan 0x080D3B28   ours 0x080D32E0 (rom 0x0D32E0)
@ ============================================================
	.thumb
	.thumb_func
	.global strcpy
	.type strcpy, %function
strcpy:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r3, r6, #0
	adds	r2, r1, #0
	adds	r0, r2, #0
	orrs	r0, r6
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080D3318
	ldr	r1, [r2]
	ldr	r5, [pc, #8]
	adds	r0, r1, r5
	bics	r0, r1
	ldr	r4, [pc, #4]
	b	.L080D3312
	.word	0xFEFEFEFF
	.word	0x80808080
.L080D3308:
	ldm	r2!, {r0}
	stm	r3!, {r0}
	ldr	r1, [r2]
	adds	r0, r1, r5
	bics	r0, r1
.L080D3312:
	ands	r0, r4
	cmp	r0, #0
	beq	.L080D3308
.L080D3318:
	ldrb	r0, [r2]
	strb	r0, [r3]
	lsls	r0, r0, #0x18
	adds	r2, #1
	adds	r3, #1
	cmp	r0, #0
	bne	.L080D3318
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size strcpy, .-strcpy

@ ============================================================
@ strlen   stan 0x080D3B78   ours 0x080D3330 (rom 0x0D3330)
@ ============================================================
	.thumb
	.thumb_func
	.global strlen
	.type strlen, %function
strlen:
	push	{r4, r5, lr}
	adds	r1, r0, #0
	adds	r5, r1, #0
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080D3368
	adds	r2, r1, #0
	ldr	r1, [r2]
	ldr	r4, [pc, #8]
	adds	r0, r1, r4
	bics	r0, r1
	ldr	r3, [pc, #4]
	b	.L080D335C
	.word	0xFEFEFEFF
	.word	0x80808080
.L080D3354:
	adds	r2, #4
	ldr	r1, [r2]
	adds	r0, r1, r4
	bics	r0, r1
.L080D335C:
	ands	r0, r3
	cmp	r0, #0
	beq	.L080D3354
	adds	r1, r2, #0
	b	.L080D3368
.L080D3366:
	adds	r1, #1
.L080D3368:
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080D3366
	subs	r0, r1, r5
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size strlen, .-strlen
