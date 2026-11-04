@ reconstruction of code_actor_0809BFE8.s
@ functions: 73   rom range: 0x09BAD8 - 0x09E1FE
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_0809BAD8   stan 0x0809C0A0   ours 0x0809BAD8 (rom 0x09BAD8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BAD8
	.type func_0809BAD8, %function
func_0809BAD8:
	ldr	r1, [r1]
	str	r1, [r0, #0x10]
	movs	r1, #1
	str	r1, [r0, #0xc]
	bx	lr
	movs	r0, r0
	.size func_0809BAD8, .-func_0809BAD8

@ ============================================================
@ func_0809BAE4   stan 0x0809C0AC   ours 0x0809BAE4 (rom 0x09BAE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BAE4
	.type func_0809BAE4, %function
func_0809BAE4:
	ldr	r2, [r1, #4]
	ldr	r1, [r1]
	str	r1, [r0, #0x10]
	str	r2, [r0, #0x14]
	movs	r1, #2
	str	r1, [r0, #0xc]
	bx	lr
	movs	r0, r0
	.size func_0809BAE4, .-func_0809BAE4

@ ============================================================
@ func_0809BAF4   stan 0x0809C0BC   ours 0x0809BAF4 (rom 0x09BAF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BAF4
	.type func_0809BAF4, %function
func_0809BAF4:
	ldr	r1, [r1]
	str	r1, [r0, #0x10]
	movs	r1, #3
	str	r1, [r0, #0xc]
	bx	lr
	movs	r0, r0
	.size func_0809BAF4, .-func_0809BAF4

@ ============================================================
@ func_0809BB00   stan 0x0809C0C8   ours 0x0809BB00 (rom 0x09BB00)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BB00
	.type func_0809BB00, %function
func_0809BB00:
	ldr	r1, [r1]
	str	r1, [r0, #0x10]
	movs	r1, #4
	str	r1, [r0, #0xc]
	bx	lr
	movs	r0, r0
	.size func_0809BB00, .-func_0809BB00

@ ============================================================
@ func_0809BB0C   stan 0x0809C0D4   ours 0x0809BB0C (rom 0x09BB0C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BB0C
	.type func_0809BB0C, %function
func_0809BB0C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	add	r1, sp, #8
	movs	r4, #0x8d
	lsls	r4, r4, #2
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x5c]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r4
	strh	r0, [r1]
	movs	r6, #0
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
	strb	r6, [r4, #6]
	adds	r0, r5, #0
	mov	r1, sp
	bl	sub_0809AB5C
	add	r1, sp, #0x10
	adds	r0, r5, #0
	bl	sub_0809BAD0
	ldrb	r1, [r5, #8]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x64
	orrs	r0, r1
	strb	r0, [r5, #8]
	add	sp, #0x14
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC00
	.size func_0809BB0C, .-func_0809BB0C

@ ============================================================
@ func_0809BB7C   stan 0x0809C144   ours 0x0809BB7C (rom 0x09BB7C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BB7C
	.type func_0809BB7C, %function
func_0809BB7C:
	push	{lr}
	movs	r3, #0
	movs	r2, #0
	adds	r1, r0, #0
.L0809BB84:
	strb	r2, [r1]
	strb	r2, [r1, #0xc]
	strb	r2, [r1, #6]
	adds	r1, #1
	adds	r3, #1
	cmp	r3, #5
	bls	.L0809BB84
	pop	{r1}
	bx	r1
	.size func_0809BB7C, .-func_0809BB7C

@ ============================================================
@ sub_0809BB98   no stan match   ours 0x0809BB98 (rom 0x09BB98)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809BB98
	.type sub_0809BB98, %function
sub_0809BB98:
	push	{lr}
	adds	r0, r1, #0
	bl	sub_0800DB10
	subs	r0, #5
	cmp	r0, #0x28
	bhi	.L0809BC5C
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809BBB4
	.word	0x0809BC58
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC58
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC58
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC58
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC58
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC5C
	.word	0x0809BC58
	.word	0xE0002001
.L0809BC5C:
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size sub_0809BB98, .-sub_0809BB98

@ ============================================================
@ func_0809BC64   stan 0x0809C22C   ours 0x0809BC64 (rom 0x09BC64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BC64
	.type func_0809BC64, %function
func_0809BC64:
	push	{lr}
	movs	r2, #1
	subs	r0, r1, #5
	cmp	r0, #0x28
	bhi	.L0809BD36
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809BC7C
	.word	0x0809BD20
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD24
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD28
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD2C
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD30
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD36
	.word	0x0809BD34
	.word	0xE0082200
	.word	0xE0062201
	.word	0xE0042202
	.word	0xE0022203
	.word	0xE0002204
	.byte	0x05
	.byte	0x22
.L0809BD36:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0809BC64, .-func_0809BC64

@ ============================================================
@ func_0809BD3C   stan 0x0809C304   ours 0x0809BD3C (rom 0x09BD3C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BD3C
	.type func_0809BD3C, %function
func_0809BD3C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809BC64
	adds	r4, r4, r0
	ldrb	r0, [r4]
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809BD3C, .-func_0809BD3C

@ ============================================================
@ sub_0809BD50   no stan match   ours 0x0809BD50 (rom 0x09BD50)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809BD50
	.type sub_0809BD50, %function
sub_0809BD50:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809BC64
	adds	r4, #6
	adds	r4, r4, r0
	ldrb	r0, [r4]
	pop	{r4}
	pop	{r1}
	bx	r1
	.size sub_0809BD50, .-sub_0809BD50

@ ============================================================
@ func_0809BD64   stan 0x0809C32C   ours 0x0809BD64 (rom 0x09BD64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BD64
	.type func_0809BD64, %function
func_0809BD64:
	push	{lr}
	adds	r2, r0, #0
	movs	r3, #0
	ldrb	r1, [r2, #7]
	rsbs	r1, r1, #0
	ldrb	r0, [r2, #1]
	rsbs	r0, r0, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0809BDBC
	ldrb	r1, [r2, #6]
	rsbs	r1, r1, #0
	ldrb	r0, [r2]
	rsbs	r0, r0, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0809BDBC
	ldrb	r1, [r2, #8]
	rsbs	r1, r1, #0
	ldrb	r0, [r2, #2]
	rsbs	r0, r0, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0809BDBC
	ldrb	r1, [r2, #9]
	rsbs	r1, r1, #0
	ldrb	r0, [r2, #3]
	rsbs	r0, r0, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0809BDBC
	ldrb	r1, [r2, #0xa]
	rsbs	r1, r1, #0
	ldrb	r0, [r2, #4]
	rsbs	r0, r0, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0809BDBC
	ldrb	r1, [r2, #0xb]
	rsbs	r1, r1, #0
	ldrb	r0, [r2, #5]
	rsbs	r0, r0, #0
	orrs	r0, r1
	lsrs	r3, r0, #0x1f
.L0809BDBC:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.size func_0809BD64, .-func_0809BD64

@ ============================================================
@ func_0809BDC4   stan 0x0809C38C   ours 0x0809BDC4 (rom 0x09BDC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BDC4
	.type func_0809BDC4, %function
func_0809BDC4:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldrb	r0, [r1, #7]
	cmp	r0, #0
	beq	.L0809BDEE
	ldrb	r0, [r1, #6]
	cmp	r0, #0
	beq	.L0809BDEE
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	beq	.L0809BDEE
	ldrb	r0, [r1, #9]
	cmp	r0, #0
	beq	.L0809BDEE
	ldrb	r0, [r1, #0xa]
	cmp	r0, #0
	beq	.L0809BDEE
	ldrb	r0, [r1, #0xb]
	rsbs	r0, r0, #0
	lsrs	r2, r0, #0x1f
.L0809BDEE:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0809BDC4, .-func_0809BDC4

@ ============================================================
@ func_0809BDF4   stan 0x0809C3BC   ours 0x0809BDF4 (rom 0x09BDF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BDF4
	.type func_0809BDF4, %function
func_0809BDF4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809BC64
	adds	r3, r0, #0
	adds	r1, r4, r3
	ldrb	r2, [r1]
	cmp	r2, #0
	bne	.L0809BE12
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0xc
	adds	r0, r0, r3
	strb	r2, [r0]
.L0809BE12:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809BDF4, .-func_0809BDF4

@ ============================================================
@ func_0809BE18   stan 0x0809C3E0   ours 0x0809BE18 (rom 0x09BE18)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BE18
	.type func_0809BE18, %function
func_0809BE18:
	push	{r4, r5, r6, lr}
	adds	r2, r0, #0
	movs	r5, #0
	adds	r6, r2, r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.L0809BE50
	adds	r0, r2, #0
	adds	r0, #0xc
	adds	r4, r0, r1
	ldr	r0, [pc, #0x10]
	adds	r0, r1, r0
	ldrb	r3, [r4]
	ldrb	r0, [r0]
	cmp	r3, r0
	bhs	.L0809BE44
	adds	r0, r3, #1
	strb	r0, [r4]
	b	.L0809BE50
	.word	0x31FC0000
	.byte	0x10
	.byte	0x08
.L0809BE44:
	strb	r5, [r6]
	adds	r0, r2, #6
	adds	r0, r0, r1
	movs	r1, #1
	strb	r1, [r0]
	movs	r5, #1
.L0809BE50:
	adds	r0, r5, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0809BE18, .-func_0809BE18

@ ============================================================
@ func_0809BE58   stan 0x0809C420   ours 0x0809BE58 (rom 0x09BE58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BE58
	.type func_0809BE58, %function
func_0809BE58:
	push	{lr}
	adds	r2, r0, #0
	adds	r0, r2, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0809BE76
	cmp	r1, #0
	beq	.L0809BE6C
	cmp	r1, #3
	bne	.L0809BE76
.L0809BE6C:
	adds	r0, r2, #0
	adds	r0, #0xc
	adds	r0, r0, r1
	movs	r1, #0
	strb	r1, [r0]
.L0809BE76:
	pop	{r0}
	bx	r0
	.size func_0809BE58, .-func_0809BE58

@ ============================================================
@ func_0809BE7C   stan 0x0809C444   ours 0x0809BE7C (rom 0x09BE7C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BE7C
	.type func_0809BE7C, %function
func_0809BE7C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #0
	bl	func_0809BC64
	adds	r1, r0, #0
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0809BEA2
	cmp	r1, #0
	beq	.L0809BE98
	cmp	r1, #3
	bne	.L0809BEA2
.L0809BE98:
	adds	r0, r4, #0
	bl	func_0809BE18
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
.L0809BEA2:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0809BE7C, .-func_0809BE7C

@ ============================================================
@ func_0809BEAC   stan 0x0809C474   ours 0x0809BEAC (rom 0x09BEAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BEAC
	.type func_0809BEAC, %function
func_0809BEAC:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	bl	func_0809BC64
	adds	r4, r0, #0
	movs	r6, #0
	adds	r0, r5, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0809BEE4
	cmp	r4, #1
	beq	.L0809BEC8
	cmp	r4, #4
	bne	.L0809BED4
.L0809BEC8:
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0809BE18
	lsls	r0, r0, #0x18
	lsrs	r6, r0, #0x18
.L0809BED4:
	cmp	r4, #0
	beq	.L0809BEDC
	cmp	r4, #3
	bne	.L0809BEE4
.L0809BEDC:
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0809BE58
.L0809BEE4:
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0809BEAC, .-func_0809BEAC

@ ============================================================
@ func_0809BEEC   stan 0x0809C4B4   ours 0x0809BEEC (rom 0x09BEEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BEEC
	.type func_0809BEEC, %function
func_0809BEEC:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809BC64
	adds	r1, r0, #0
	movs	r2, #0
	adds	r0, r4, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0809BF12
	cmp	r1, #5
	beq	.L0809BF08
	cmp	r1, #2
	bne	.L0809BF12
.L0809BF08:
	adds	r0, r4, #0
	bl	func_0809BE18
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
.L0809BF12:
	adds	r0, r2, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x60012100
	.word	0x00004770
	.size func_0809BEEC, .-func_0809BEEC

@ ============================================================
@ sub_0809BF24   no stan match   ours 0x0809BF24 (rom 0x09BF24)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809BF24
	.type sub_0809BF24, %function
sub_0809BF24:
	push	{lr}
	adds	r3, r0, #0
	movs	r2, #0
	cmp	r1, #0xd
	bhi	.L0809BF40
	movs	r0, #0x1f
	ands	r0, r1
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r3]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r2, r0, #0x1f
.L0809BF40:
	movs	r0, #1
	eors	r0, r2
	pop	{r1}
	bx	r1
	.size sub_0809BF24, .-sub_0809BF24

@ ============================================================
@ func_0809BF48   stan 0x0809C510   ours 0x0809BF48 (rom 0x09BF48)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BF48
	.type func_0809BF48, %function
func_0809BF48:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	adds	r6, r3, #0
	movs	r0, #0
	cmp	r4, #0xd
	bhi	.L0809BF6C
	movs	r0, #0x1f
	ands	r0, r4
	movs	r2, #1
	lsls	r2, r0
	ldr	r1, [r1]
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L0809BF6C:
	cmp	r0, #0
	beq	.L0809BFAC
	cmp	r4, #0xd
	bne	.L0809BF8C
	cmp	r3, #0
	beq	.L0809BF8C
	ldr	r0, [pc, #8]
	adds	r0, #0x9c
	ldrb	r1, [r0, #8]
	ldrb	r2, [r0, #9]
	ldr	r0, [pc, #4]
	b	.L0809BFD8
	.word	0x08103210
	.word	0x08106BF4
.L0809BF8C:
	ldr	r2, [pc, #0x18]
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r1, r2, #4
	adds	r1, r0, r1
	adds	r0, r0, r2
	ldrb	r2, [r0, #8]
	ldrb	r3, [r0, #9]
	ldr	r0, [r1]
	str	r0, [r5]
	str	r2, [r5, #4]
	str	r3, [r5, #8]
	b	.L0809BFDE
	.word	0x08103210
.L0809BFAC:
	cmp	r4, #0xd
	bne	.L0809BFC8
	cmp	r6, #0
	beq	.L0809BFC8
	ldr	r0, [pc, #8]
	adds	r0, #0x9c
	ldrb	r1, [r0, #8]
	ldrb	r2, [r0, #9]
	ldr	r0, [pc, #4]
	b	.L0809BFD8
	.word	0x08103210
	.word	0x08106BDC
.L0809BFC8:
	ldr	r1, [pc, #0x1c]
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldrb	r1, [r0, #8]
	ldrb	r2, [r0, #9]
	ldr	r0, [r0]
.L0809BFD8:
	str	r0, [r5]
	str	r1, [r5, #4]
	str	r2, [r5, #8]
.L0809BFDE:
	adds	r0, r5, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x08103210
	.size func_0809BF48, .-func_0809BF48

@ ============================================================
@ func_0809BFEC   stan 0x0809C5B4   ours 0x0809BFEC (rom 0x09BFEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809BFEC
	.type func_0809BFEC, %function
func_0809BFEC:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0xd
	bhi	.L0809C002
	movs	r0, #0x1f
	ands	r0, r1
	movs	r1, #1
	lsls	r1, r0
	ldr	r0, [r2]
	orrs	r0, r1
	str	r0, [r2]
.L0809C002:
	pop	{r0}
	bx	r0
	.size func_0809BFEC, .-func_0809BFEC

@ ============================================================
@ func_0809C008   stan 0x0809C5D0   ours 0x0809C008 (rom 0x09C008)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C008
	.type func_0809C008, %function
func_0809C008:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0xd
	bhi	.L0809C01E
	movs	r0, #0x1f
	ands	r0, r1
	movs	r1, #1
	lsls	r1, r0
	ldr	r0, [r2]
	bics	r0, r1
	str	r0, [r2]
.L0809C01E:
	pop	{r0}
	bx	r0
	.word	0x60012100
	.word	0x00004770
	.size func_0809C008, .-func_0809C008

@ ============================================================
@ func_0809C02C   stan 0x0809C5F4   ours 0x0809C02C (rom 0x09C02C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C02C
	.type func_0809C02C, %function
func_0809C02C:
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	bx	lr
	movs	r0, r0
	.size func_0809C02C, .-func_0809C02C

@ ============================================================
@ func_0809C038   stan 0x0809C600   ours 0x0809C038 (rom 0x09C038)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C038
	.type func_0809C038, %function
func_0809C038:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r0, sp
	strh	r1, [r0]
	adds	r0, r5, #4
	ldr	r4, [r5]
	lsls	r4, r4, #1
	adds	r4, #4
	adds	r4, r5, r4
	adds	r1, r4, #0
	mov	r2, sp
	bl	func_080E354C_alt2
	cmp	r0, r4
	bne	.L0809C074
	mov	r2, sp
	ldr	r0, [r5]
	adds	r3, r0, #0
	cmp	r0, #2
	bhi	.L0809C074
	lsls	r0, r0, #1
	adds	r0, #4
	adds	r1, r5, r0
	cmp	r1, #0
	beq	.L0809C070
	ldrh	r0, [r2]
	strh	r0, [r1]
.L0809C070:
	adds	r0, r3, #1
	str	r0, [r5]
.L0809C074:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0809C038, .-func_0809C038

@ ============================================================
@ func_0809C07C   stan 0x0809C644   ours 0x0809C07C (rom 0x09C07C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C07C
	.type func_0809C07C, %function
func_0809C07C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r0, sp
	strh	r1, [r0]
	adds	r0, r5, #4
	ldr	r4, [r5]
	lsls	r4, r4, #1
	adds	r4, #4
	adds	r4, r5, r4
	adds	r1, r4, #0
	mov	r2, sp
	bl	func_080E35C0
	adds	r3, r0, #0
	cmp	r3, r4
	beq	.L0809C0C2
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L0809C0C2
	lsls	r0, r0, #1
	adds	r0, #4
	adds	r0, r5, r0
	adds	r1, r3, #2
	cmp	r1, r0
	beq	.L0809C0BC
	cmp	r0, r1
	beq	.L0809C0BC
	subs	r2, r0, r1
	adds	r0, r3, #0
	bl	memmove
.L0809C0BC:
	ldr	r0, [r5]
	subs	r0, #1
	str	r0, [r5]
.L0809C0C2:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0809C07C, .-func_0809C07C

@ ============================================================
@ func_0809C0CC   stan 0x0809C694   ours 0x0809C0CC (rom 0x09C0CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C0CC
	.type func_0809C0CC, %function
func_0809C0CC:
	push	{lr}
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r2, #0
	ldrh	r0, [r0, #0xc]
	cmp	r0, r1
	bne	.L0809C0DC
	movs	r2, #1
.L0809C0DC:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x47708181
	.word	0x81814901
	.word	0x00004770
	.word	0x0000FFFF
	.size func_0809C0CC, .-func_0809C0CC

@ ============================================================
@ func_0809C0F4   stan 0x0809C6BC   ours 0x0809C0F4 (rom 0x09C0F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C0F4
	.type func_0809C0F4, %function
func_0809C0F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [r7]
	ldr	r0, [pc, #0x3e8]
	strh	r0, [r7, #0xc]
	movs	r5, #7
	rsbs	r5, r5, #0
	movs	r0, #0
	strb	r0, [r7, #0xe]
	subs	r0, #3
	mov	sb, r0
	movs	r4, #0x19
	rsbs	r4, r4, #0
	movs	r0, #0
	strb	r0, [r7, #0xf]
	strb	r0, [r7, #0x10]
	ldrb	r1, [r7, #0x11]
	subs	r0, #2
	ands	r0, r1
	mov	r1, sb
	ands	r0, r1
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r2, #0xc
	ands	r0, r2
	movs	r3, #0x61
	rsbs	r3, r3, #0
	ands	r0, r3
	strb	r0, [r7, #0x11]
	ldr	r0, [r7, #0x10]
	ldr	r1, [pc, #0x3ac]
	mov	r8, r1
	ands	r0, r1
	str	r0, [r7, #0x10]
	ldrb	r1, [r7, #0x12]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x12]
	ldrh	r1, [r7, #0x12]
	ldr	r6, [pc, #0x39c]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x12]
	ldrb	r1, [r7, #0x13]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r2, #0x7f
	ands	r0, r2
	strb	r0, [r7, #0x13]
	ldrb	r1, [r7, #0x14]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x14]
	ldrh	r1, [r7, #0x14]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x14]
	ldrb	r1, [r7, #0x15]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x15]
	ldr	r0, [r7, #0x14]
	mov	r1, r8
	ands	r0, r1
	str	r0, [r7, #0x14]
	ldrb	r1, [r7, #0x16]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x16]
	ldrh	r1, [r7, #0x16]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x16]
	ldrb	r1, [r7, #0x17]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	ands	r0, r2
	strb	r0, [r7, #0x17]
	ldrb	r1, [r7, #0x18]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x18]
	ldrh	r1, [r7, #0x18]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x18]
	ldrb	r1, [r7, #0x19]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x19]
	ldr	r0, [r7, #0x18]
	mov	r2, r8
	ands	r0, r2
	str	r0, [r7, #0x18]
	ldrb	r1, [r7, #0x1a]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x1a]
	ldrh	r1, [r7, #0x1a]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x1a]
	ldrb	r1, [r7, #0x1b]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r7, #0x1b]
	ldrb	r1, [r7, #0x1c]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x1c]
	ldrh	r1, [r7, #0x1c]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x1c]
	ldrb	r1, [r7, #0x1d]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x1d]
	ldr	r0, [r7, #0x1c]
	ands	r0, r2
	str	r0, [r7, #0x1c]
	ldrb	r1, [r7, #0x1e]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r7, #0x1e]
	ldrh	r1, [r7, #0x1e]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x1e]
	ldrb	r1, [r7, #0x1f]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r2, #0x7f
	ands	r0, r2
	strb	r0, [r7, #0x1f]
	adds	r2, r7, #0
	adds	r2, #0x20
	ldrb	r1, [r2]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r7, #0x20]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x20]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldr	r0, [r7, #0x20]
	mov	r1, r8
	ands	r0, r1
	str	r0, [r7, #0x20]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	movs	r1, #0x21
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x20
	ands	r0, r1
	strb	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	movs	r0, #0xf
	ands	r0, r1
	strb	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r7, #0x24]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x24]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x26
	movs	r2, #4
	rsbs	r2, r2, #0
	mov	sl, r2
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, r7, #0
	adds	r2, #0x2a
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r7, #0x2a]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x2a]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x28
	ands	r0, r1
	movs	r1, #0x3f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x2c
	movs	r0, #0
	strb	r0, [r1]
	adds	r2, #2
	ldrb	r1, [r2]
	mov	r0, sl
	ands	r0, r1
	movs	r1, #0xd
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x24
	ands	r0, r1
	strb	r0, [r2]
	ldr	r0, [r7, #0x2c]
	ldr	r2, [pc, #0x1b8]
	mov	ip, r2
	ands	r0, r2
	str	r0, [r7, #0x2c]
	adds	r2, r7, #0
	adds	r2, #0x2e
	ldrb	r1, [r2]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x2f
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, #8
	ldrb	r1, [r2]
	mov	r0, sl
	ands	r0, r1
	movs	r1, #5
	rsbs	r1, r1, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r7, #0x36]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x36]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x38
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, #3
	ldrb	r1, [r2]
	mov	r0, sl
	ands	r0, r1
	movs	r1, #0x1d
	rsbs	r1, r1, #0
	ands	r0, r1
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r7, #0x3a]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r7, #0x3a]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r7, #0x3c]
	ldr	r0, [pc, #0x104]
	ands	r0, r1
	strh	r0, [r7, #0x3c]
	adds	r2, #1
	ldrb	r1, [r2]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x31
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r2]
	ldr	r0, [r7, #0x3c]
	mov	r2, ip
	ands	r0, r2
	str	r0, [r7, #0x3c]
	adds	r2, r7, #0
	adds	r2, #0x3e
	ldrb	r1, [r2]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x31
	rsbs	r1, r1, #0
	ands	r0, r1
	movs	r1, #0x3f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x3f
	movs	r0, #0
	strb	r0, [r1]
	adds	r2, #2
	ldrb	r1, [r2]
	subs	r0, #2
	ands	r0, r1
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r2]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	strb	r0, [r2]
	ldr	r0, [r7, #0x40]
	ldr	r1, [pc, #0xa0]
	ands	r0, r1
	str	r0, [r7, #0x40]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	movs	r1, #0x21
	rsbs	r1, r1, #0
	ands	r0, r1
	movs	r1, #0x3f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x43
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, #0xb
	ldrb	r1, [r2]
	mov	r0, sl
	ands	r0, r1
	movs	r1, #5
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #4
	ands	r0, r1
	subs	r1, #8
	ands	r0, r1
	subs	r1, #0x10
	ands	r0, r1
	subs	r1, #0x20
	ands	r0, r1
	strb	r0, [r2]
	ldr	r0, [r7, #0x4c]
	mov	r2, r8
	ands	r0, r2
	str	r0, [r7, #0x4c]
	adds	r2, r7, #0
	adds	r2, #0x4e
	ldrb	r1, [r2]
	mov	r0, sb
	ands	r0, r1
	movs	r1, #0xd
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #4
	ands	r0, r1
	ands	r0, r3
	strb	r0, [r2]
	ldrh	r1, [r2]
	adds	r0, r6, #0
	ands	r0, r1
	b	.L0809C508
	.word	0x0000FFFF
	.word	0xFFFE7FFF
	.word	0xFFFFFE7F
	.word	0xFFFC3FFF
	.word	0xFFFFFC7F
	.word	0xFFFE1FFF
.L0809C508:
	strh	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	movs	r0, #0xf
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x31
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x10
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x50
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, #3
	ldrb	r1, [r2]
	subs	r0, #2
	ands	r0, r1
	ands	r0, r5
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x28
	ands	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x248]
	ands	r0, r1
	strh	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x28
	ands	r0, r1
	movs	r1, #0x3f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x54
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	movs	r2, #0x3f
	mov	r8, r2
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, r7, #0
	adds	r2, #0x59
	ldrb	r1, [r2]
	mov	r0, sl
	ands	r0, r1
	movs	r1, #5
	rsbs	r1, r1, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	strb	r0, [r2]
	ldr	r0, [r7, #0x58]
	ldr	r1, [pc, #0x1fc]
	ands	r0, r1
	str	r0, [r7, #0x58]
	adds	r1, r7, #0
	adds	r1, #0x5a
	ldrh	r0, [r1]
	ands	r6, r0
	strh	r6, [r1]
	adds	r2, #2
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	ands	r0, r4
	ands	r0, r3
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x5c
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r1, #1
	ldrb	r0, [r1]
	mov	r2, sl
	ands	r2, r0
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r2, r0
	subs	r0, #0x24
	ands	r2, r0
	strb	r2, [r1]
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x194]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1]
	ldr	r0, [r7, #0x68]
	ldr	r6, [pc, #0x18c]
	ands	r0, r6
	str	r0, [r7, #0x68]
	adds	r2, r7, #0
	adds	r2, #0x6a
	ldrh	r1, [r2]
	adds	r0, r3, #0
	ands	r0, r1
	strh	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	mov	r0, r8
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x6c
	ldrb	r2, [r1]
	subs	r4, #0x27
	adds	r0, r4, #0
	ands	r0, r2
	strb	r0, [r1]
	ldrh	r2, [r1]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1]
	ldr	r0, [r7, #0x6c]
	ands	r0, r6
	str	r0, [r7, #0x6c]
	adds	r2, r7, #0
	adds	r2, #0x6e
	ldrh	r1, [r2]
	adds	r0, r3, #0
	ands	r0, r1
	strh	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	mov	r0, r8
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x70
	ldrb	r2, [r1]
	adds	r0, r4, #0
	ands	r0, r2
	strb	r0, [r1]
	ldrh	r2, [r1]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1]
	ldr	r0, [r7, #0x70]
	ands	r0, r6
	str	r0, [r7, #0x70]
	adds	r1, #2
	ldrh	r0, [r1]
	ands	r3, r0
	strh	r3, [r1]
	adds	r1, #1
	ldrb	r0, [r1]
	mov	r2, r8
	ands	r2, r0
	strb	r2, [r1]
	adds	r1, #1
	ldrb	r0, [r1]
	ands	r4, r0
	strb	r4, [r1]
	ldrh	r2, [r1]
	ldr	r0, [pc, #0xfc]
	ands	r0, r2
	strh	r0, [r1]
	adds	r1, #1
	ldrb	r0, [r1]
	ands	r5, r0
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r5, r0
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r5, r2
	subs	r0, #0x18
	ands	r5, r0
	subs	r2, #0x30
	ands	r5, r2
	movs	r0, #0x7f
	ands	r5, r0
	strb	r5, [r1]
	adds	r2, r7, #0
	adds	r2, #0x76
	ldrb	r1, [r2]
	subs	r0, #0x81
	ands	r0, r1
	mov	r1, sb
	ands	r0, r1
	movs	r1, #5
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #4
	ands	r0, r1
	subs	r1, #8
	ands	r0, r1
	subs	r1, #0x10
	ands	r0, r1
	subs	r1, #0x20
	ands	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0xc0]
	ands	r0, r1
	strh	r0, [r2]
	adds	r2, #1
	ldrb	r1, [r2]
	movs	r0, #0x79
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x78
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	adds	r2, #3
	ldrb	r0, [r2]
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r0
	strb	r1, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x94]
	ands	r0, r1
	strh	r0, [r2]
	adds	r1, r7, #0
	adds	r1, #0x7b
	ldrb	r0, [r1]
	mov	r2, sb
	ands	r2, r0
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r2, r0
	movs	r6, #9
	rsbs	r6, r6, #0
	ands	r2, r6
	movs	r5, #0x11
	rsbs	r5, r5, #0
	ands	r2, r5
	movs	r4, #0x21
	rsbs	r4, r4, #0
	ands	r2, r4
	movs	r3, #0x41
	rsbs	r3, r3, #0
	ands	r2, r3
	movs	r0, #0x7f
	ands	r2, r0
	strb	r2, [r1]
	adds	r1, #1
	movs	r2, #5
	rsbs	r2, r2, #0
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	movs	r1, #0x7e
	adds	r1, r1, r7
	mov	r8, r1
	ldrb	r1, [r1]
	subs	r0, #4
	ands	r0, r1
	ands	r0, r2
	ands	r0, r6
	ands	r0, r5
	ands	r0, r4
	ands	r0, r3
	mov	r2, r8
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x38]
	ands	r0, r1
	strh	r0, [r2]
	adds	r2, r7, #0
	adds	r2, #0x7f
	ldrb	r1, [r2]
	movs	r0, #3
	ands	r0, r1
	strb	r0, [r2]
	adds	r0, r7, #0
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE3F
	.word	0xFFFC7FFF
	.word	0xFFFFC03F
	.word	0xFFC03FFF
	.word	0xFFFFF87F
	.word	0xFFFFFE01
	.word	0xFFFFFC7F
	.size func_0809C0F4, .-func_0809C0F4

@ ============================================================
@ func_0809C7B0   stan 0x0809CD78   ours 0x0809C7B0 (rom 0x09C7B0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C7B0
	.type func_0809C7B0, %function
func_0809C7B0:
	push	{r4, lr}
	adds	r1, r0, #0
	movs	r2, #0x3a
	movs	r3, #0
	movs	r4, #1
	rsbs	r4, r4, #0
.L0809C7BC:
	str	r3, [r1]
	str	r3, [r1, #4]
	adds	r1, #8
	subs	r2, #1
	cmp	r2, r4
	bne	.L0809C7BC
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809C7B0, .-func_0809C7B0

@ ============================================================
@ func_0809C7D0   stan 0x0809CD98   ours 0x0809C7D0 (rom 0x09C7D0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C7D0
	.type func_0809C7D0, %function
func_0809C7D0:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r2, #0
	movs	r6, #0
	lsls	r2, r1, #3
	adds	r1, r4, r2
	ldr	r3, [r1]
	ldr	r0, [pc, #0x20]
	cmp	r3, r0
	bhi	.L0809C7E8
	adds	r0, r3, #1
	str	r0, [r1]
.L0809C7E8:
	adds	r0, r4, #4
	adds	r1, r0, r2
	ldr	r0, [r1]
	cmp	r5, r0
	bls	.L0809C7F6
	str	r5, [r1]
	movs	r6, #1
.L0809C7F6:
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x3B9AC9FF
	.size func_0809C7D0, .-func_0809C7D0

@ ============================================================
@ func_0809C804   stan 0x0809CDCC   ours 0x0809C804 (rom 0x09C804)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C804
	.type func_0809C804, %function
func_0809C804:
	push	{lr}
	movs	r3, #1
	movs	r2, #8
	adds	r1, r0, #0
	adds	r1, #0x40
.L0809C80E:
	ldr	r0, [r1]
	cmp	r0, #0
	bne	.L0809C816
	movs	r3, #0
.L0809C816:
	adds	r1, #8
	adds	r2, #1
	cmp	r2, #0x3a
	bls	.L0809C80E
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.size func_0809C804, .-func_0809C804

@ ============================================================
@ func_0809C824   stan 0x0809CDEC   ours 0x0809C824 (rom 0x09C824)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C824
	.type func_0809C824, %function
func_0809C824:
	push	{r4, lr}
	movs	r2, #0
	movs	r3, #8
	ldr	r4, [pc, #0x20]
	adds	r1, r0, #0
	adds	r1, #0x40
.L0809C830:
	ldr	r0, [r1]
	adds	r2, r2, r0
	cmp	r2, r4
	bls	.L0809C83A
	ldr	r2, [pc, #0x14]
.L0809C83A:
	adds	r1, #8
	adds	r3, #1
	cmp	r3, #0x3a
	bls	.L0809C830
	adds	r0, r2, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x3B9AC9FF
	.word	0x3B9ACA00
	.size func_0809C824, .-func_0809C824

@ ============================================================
@ func_0809C854   stan 0x0809CE1C   ours 0x0809C854 (rom 0x09C854)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C854
	.type func_0809C854, %function
func_0809C854:
	lsls	r1, r1, #3
	adds	r0, r0, r1
	ldr	r0, [r0]
	bx	lr
	.size func_0809C854, .-func_0809C854

@ ============================================================
@ func_0809C85C   stan 0x0809CE24   ours 0x0809C85C (rom 0x09C85C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C85C
	.type func_0809C85C, %function
func_0809C85C:
	lsls	r1, r1, #3
	adds	r0, #4
	adds	r0, r0, r1
	ldr	r0, [r0]
	bx	lr
	movs	r0, r0
	.size func_0809C85C, .-func_0809C85C

@ ============================================================
@ func_0809C868   stan 0x0809CE30   ours 0x0809C868 (rom 0x09C868)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C868
	.type func_0809C868, %function
func_0809C868:
	push	{lr}
	adds	r0, r1, #0
	subs	r0, #0x35
	cmp	r0, #5
	bhi	.L0809C898
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809C880
	.word	0x0809C898
	.word	0x0809C89C
	.word	0x0809C8A0
	.word	0x0809C8A4
	.word	0x0809C8A8
	.word	0x0809C8AC
.L0809C898:
	movs	r0, #0xfc
	b	.L0809C8AE
	.word	0xE00620F9
	.word	0xE00420FE
	.word	0xE00220FD
	.word	0xE00020FA
	.byte	0xFB
	.byte	0x20
.L0809C8AE:
	pop	{r1}
	bx	r1
	.size func_0809C868, .-func_0809C868

@ ============================================================
@ func_0809C8B4   stan 0x0809CE7C   ours 0x0809C8B4 (rom 0x09C8B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C8B4
	.type func_0809C8B4, %function
func_0809C8B4:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x0810350C
	.size func_0809C8B4, .-func_0809C8B4

@ ============================================================
@ func_0809C8C4   stan 0x0809CE8C   ours 0x0809C8C4 (rom 0x09C8C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C8C4
	.type func_0809C8C4, %function
func_0809C8C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [r7]
	ldr	r0, [pc, #0x88]
	adds	r2, r7, r0
	movs	r0, #2
	rsbs	r0, r0, #0
	movs	r3, #3
	rsbs	r3, r3, #0
	movs	r4, #5
	rsbs	r4, r4, #0
	movs	r5, #9
	rsbs	r5, r5, #0
	movs	r6, #0x11
	rsbs	r6, r6, #0
	movs	r1, #0x21
	rsbs	r1, r1, #0
	mov	r8, r1
	movs	r1, #0
	strb	r1, [r2]
	ldr	r1, [pc, #0x6c]
	adds	r2, r7, r1
	movs	r1, #0
	strb	r1, [r2]
	ldr	r1, [pc, #0x68]
	adds	r2, r7, r1
	ldrb	r1, [r2]
	ands	r0, r1
	ands	r0, r3
	ands	r0, r4
	ands	r0, r5
	ands	r0, r6
	mov	r1, r8
	ands	r0, r1
	strb	r0, [r2]
	movs	r0, #0
	movs	r1, #0x10
	rsbs	r1, r1, #0
	mov	r8, r1
	ldr	r6, [pc, #0x4c]
	movs	r5, #3
.L0809C91C:
	movs	r3, #0
	lsls	r1, r0, #3
	adds	r4, r0, #1
	subs	r1, r1, r0
	lsls	r1, r1, #3
	adds	r0, r7, #4
	adds	r2, r1, r0
.L0809C92A:
	ldrb	r1, [r2]
	mov	r0, r8
	ands	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	adds	r0, r6, #0
	ands	r0, r1
	strh	r0, [r2]
	ldrb	r1, [r2, #1]
	adds	r0, r5, #0
	ands	r0, r1
	strb	r0, [r2, #1]
	adds	r2, #2
	adds	r3, #1
	cmp	r3, #0x1b
	bls	.L0809C92A
	adds	r0, r4, #0
	cmp	r0, #0x1b
	bls	.L0809C91C
	adds	r0, r7, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000624
	.word	0x00000625
	.word	0x00000626
	.word	0xFFFFFC0F
	.size func_0809C8C4, .-func_0809C8C4

@ ============================================================
@ func_0809C96C   stan 0x0809CF34   ours 0x0809C96C (rom 0x09C96C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809C96C
	.type func_0809C96C, %function
func_0809C96C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	str	r0, [sp, #0x34]
	adds	r6, r1, #0
	str	r2, [sp, #0x38]
	mov	r8, r3
	ldr	r0, [sp, #0x60]
	mov	sb, r0
	add	r1, sp, #0x30
	movs	r0, #0
	strb	r0, [r1]
	strb	r0, [r1, #1]
	mov	r0, sp
	movs	r2, #0xb
	movs	r1, #0
	movs	r3, #1
	rsbs	r3, r3, #0
.L0809C996:
	strb	r1, [r0]
	strb	r1, [r0, #1]
	adds	r0, #4
	subs	r2, #1
	cmp	r2, r3
	bne	.L0809C996
	movs	r0, #0
	movs	r1, #0x10
	rsbs	r1, r1, #0
	mov	ip, r1
	ldr	r7, [pc, #0x68]
	movs	r5, #3
.L0809C9AE:
	movs	r3, #0
	lsls	r1, r0, #3
	adds	r4, r0, #1
	subs	r1, r1, r0
	lsls	r1, r1, #3
	adds	r0, r6, #4
	adds	r2, r1, r0
.L0809C9BC:
	ldrb	r1, [r2]
	mov	r0, ip
	ands	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	adds	r0, r7, #0
	ands	r0, r1
	strh	r0, [r2]
	ldrb	r1, [r2, #1]
	adds	r0, r5, #0
	ands	r0, r1
	strb	r0, [r2, #1]
	adds	r2, #2
	adds	r3, #1
	cmp	r3, #0x1b
	bls	.L0809C9BC
	adds	r0, r4, #0
	cmp	r0, #0x1b
	bls	.L0809C9AE
	ldr	r0, [sp, #0x5c]
	cmp	r0, #0
	beq	.L0809C9FC
	movs	r1, #0
	cmp	r1, sb
	bhs	.L0809C9FC
	adds	r3, r0, #0
	mov	r2, sp
.L0809C9F2:
	ldm	r3!, {r0}
	stm	r2!, {r0}
	adds	r1, #1
	cmp	r1, sb
	blo	.L0809C9F2
.L0809C9FC:
	movs	r3, #0xff
	mov	r1, sp
.L0809CA00:
	ldrb	r2, [r1]
	subs	r0, r2, #2
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x37
	bls	.L0809CA18
	adds	r0, r2, #0
	orrs	r0, r3
	b	.L0809CA1E
	.word	0xFC0F0000
	.byte	0xFF
	.byte	0xFF
.L0809CA18:
	ldrb	r0, [r1]
	subs	r0, #2
	asrs	r0, r0, #1
.L0809CA1E:
	strb	r0, [r1]
	ldrb	r2, [r1, #1]
	subs	r0, r2, #7
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x37
	bls	.L0809CA32
	adds	r0, r2, #0
	orrs	r0, r3
	b	.L0809CA38
.L0809CA32:
	ldrb	r0, [r1, #1]
	subs	r0, #7
	asrs	r0, r0, #1
.L0809CA38:
	strb	r0, [r1, #1]
	adds	r1, #4
	add	r0, sp, #0x2c
	cmp	r1, r0
	ble	.L0809CA00
	mov	r1, r8
	cmp	r1, #0
	bne	.L0809CA4E
	str	r1, [r6]
	movs	r0, #0x14
	b	.L0809CA96
.L0809CA4E:
	mov	r1, r8
	cmp	r1, #9
	bne	.L0809CA64
	ldr	r0, [sp, #0x38]
	cmp	r0, #1
	bne	.L0809CA64
	movs	r0, #4
	str	r0, [r6]
	movs	r1, #0x28
	mov	sl, r1
	b	.L0809CA98
.L0809CA64:
	mov	r0, r8
	movs	r1, #5
	bl	__umodsi3
	cmp	r0, #0
	bne	.L0809CA7A
	movs	r0, #1
	str	r0, [r6]
	movs	r0, #0x96
	lsls	r0, r0, #1
	b	.L0809CA96
.L0809CA7A:
	mov	r0, r8
	movs	r1, #3
	bl	__umodsi3
	cmp	r0, #0
	bne	.L0809CA90
	movs	r0, #2
	str	r0, [r6]
	movs	r1, #0x64
	mov	sl, r1
	b	.L0809CA98
.L0809CA90:
	movs	r0, #3
	str	r0, [r6]
	movs	r0, #0x1e
.L0809CA96:
	mov	sl, r0
.L0809CA98:
	mov	r1, r8
	cmp	r1, #0
	beq	.L0809CB46
	bl	sub_080D099C
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0809D2DC
	adds	r1, r0, #0
	asrs	r4, r4, #8
	subs	r1, #2
	adds	r0, r4, #0
	bl	__umodsi3
	mov	sb, r0
	mov	r5, sb
	adds	r5, #1
	bl	sub_080D099C
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0809D2F0
	adds	r1, r0, #0
	asrs	r4, r4, #8
	subs	r1, #2
	adds	r0, r4, #0
	bl	__umodsi3
	adds	r7, r0, #0
	adds	r4, r7, #1
	lsls	r2, r5, #1
	lsls	r0, r4, #3
	subs	r0, r0, r4
	lsls	r0, r0, #3
	adds	r2, r2, r0
	adds	r2, r6, r2
	ldrb	r1, [r2, #4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #3
	orrs	r0, r1
	strb	r0, [r2, #4]
	bl	sub_080D099C
	asrs	r1, r0, #8
	movs	r0, #3
	ands	r1, r0
	movs	r0, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809CB14
	movs	r0, #1
	ands	r1, r0
	cmp	r1, #0
	beq	.L0809CB10
	mov	r5, sb
	b	.L0809CB22
.L0809CB10:
	adds	r5, #1
	b	.L0809CB22
.L0809CB14:
	movs	r0, #1
	ands	r1, r0
	cmp	r1, #0
	beq	.L0809CB20
	adds	r4, r7, #0
	b	.L0809CB22
.L0809CB20:
	adds	r4, #1
.L0809CB22:
	add	r0, sp, #0x30
	strb	r5, [r0]
	strb	r4, [r0, #1]
	ldrb	r1, [r0]
	lsls	r1, r1, #1
	ldrb	r2, [r0, #1]
	lsls	r0, r2, #3
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r6, r1
	ldrb	r2, [r1, #4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	movs	r2, #1
	orrs	r0, r2
	strb	r0, [r1, #4]
.L0809CB46:
	ldr	r1, [sp, #0x38]
	cmp	r1, #0
	bne	.L0809CB5A
	adds	r0, r6, #0
	mov	r1, r8
	mov	r2, sl
	mov	r3, sp
	bl	func_0809CBA0
	b	.L0809CB66
.L0809CB5A:
	adds	r0, r6, #0
	mov	r1, r8
	mov	r2, sl
	mov	r3, sp
	bl	func_0809CF38
.L0809CB66:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0809CB88
	add	r0, sp, #0x30
	ldrb	r1, [r0]
	lsls	r1, r1, #1
	ldrb	r2, [r0, #1]
	lsls	r0, r2, #3
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r6, r1
	ldrb	r2, [r1, #4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r1, #4]
.L0809CB88:
	ldr	r0, [sp, #0x30]
	ldr	r1, [sp, #0x34]
	str	r0, [r1]
	ldr	r0, [sp, #0x34]
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0809C96C, .-func_0809C96C

@ ============================================================
@ func_0809CBA0   stan 0x0809D168   ours 0x0809CBA0 (rom 0x09CBA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809CBA0
	.type func_0809CBA0, %function
func_0809CBA0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sl, r0
	str	r1, [sp]
	str	r2, [sp, #4]
	str	r3, [sp, #8]
	bl	func_0809D2DC
	str	r0, [sp, #0xc]
	mov	r0, sl
	bl	func_0809D2F0
	str	r0, [sp, #0x10]
	mov	r0, sl
	ldr	r1, [sp]
	bl	func_0809CE50
	str	r0, [sp, #0x14]
	bl	sub_080D099C
	asrs	r0, r0, #4
	ldr	r1, [sp, #0x10]
	ldr	r2, [sp, #0xc]
	adds	r4, r1, #0
	muls	r4, r2, r4
	adds	r1, r4, #0
	bl	__umodsi3
	str	r0, [sp, #0x18]
	movs	r5, #0
	cmp	r5, r4
	blo	.L0809CBEA
	b	.L0809CD12
.L0809CBEA:
	str	r4, [sp, #0x1c]
.L0809CBEC:
	ldr	r3, [sp, #0x18]
	adds	r4, r3, r5
	ldr	r0, [sp, #0x1c]
	cmp	r4, r0
	blo	.L0809CBF8
	subs	r4, r4, r0
.L0809CBF8:
	adds	r0, r4, #0
	ldr	r1, [sp, #0xc]
	bl	__umodsi3
	mov	r8, r0
	adds	r0, r4, #0
	ldr	r1, [sp, #0xc]
	bl	__udivsi3
	adds	r7, r0, #0
	mov	r1, r8
	lsls	r0, r1, #1
	lsls	r1, r7, #3
	subs	r1, r1, r7
	lsls	r1, r1, #3
	adds	r0, r0, r1
	add	r0, sl
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	adds	r5, #1
	str	r5, [sp, #0x24]
	cmp	r0, #1
	bgt	.L0809CD08
	bl	sub_080D099C
	asrs	r2, r0, #4
	movs	r0, #0xff
	ands	r2, r0
	movs	r3, #0
	ldr	r4, [sp, #0x14]
	lsls	r6, r4, #2
	ldr	r4, [pc, #0x64]
.L0809CC3A:
	ldr	r1, [sp, #0x14]
	adds	r0, r6, r1
	adds	r0, r3, r0
	adds	r1, r0, r4
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0809CD02
	cmp	r2, r0
	bge	.L0809CCFC
	ldr	r1, [pc, #0x54]
	lsls	r0, r3, #2
	adds	r0, r0, r1
	ldr	r3, [r0]
	mov	r2, r8
	lsls	r2, r2, #1
	mov	sb, r2
	lsls	r4, r7, #3
	mov	ip, r4
	cmp	r3, #1
	bne	.L0809CCE4
	cmp	r7, #0
	beq	.L0809CCD8
	ldr	r0, [sp, #0x10]
	subs	r0, #1
	cmp	r7, r0
	bhs	.L0809CCD8
	mov	r0, r8
	cmp	r0, #0
	beq	.L0809CCD8
	ldr	r0, [sp, #0xc]
	subs	r0, #1
	cmp	r8, r0
	bhs	.L0809CCD8
	subs	r4, r7, #1
	adds	r6, r7, #2
	cmp	r4, r6
	bge	.L0809CCE4
	lsls	r0, r4, #3
	subs	r0, r0, r4
	lsls	r5, r0, #3
.L0809CC8A:
	cmp	r4, #0
	blt	.L0809CCCE
	ldr	r1, [sp, #0x10]
	cmp	r4, r1
	bge	.L0809CCCE
	mov	r2, r8
	subs	r2, #1
	mov	r1, r8
	adds	r1, #2
	b	.L0809CCAA
	.word	0x3A8C0000
	.word	0x3A780810
	.byte	0x10
	.byte	0x08
.L0809CCA8:
	adds	r2, #1
.L0809CCAA:
	cmp	r2, r1
	bge	.L0809CCCA
	cmp	r2, #0
	bge	.L0809CCB8
	ldr	r0, [sp, #0xc]
	cmp	r2, r0
	bge	.L0809CCA8
.L0809CCB8:
	lsls	r0, r2, #1
	adds	r0, r0, r5
	add	r0, sl
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #3
	bne	.L0809CCA8
	movs	r3, #0
.L0809CCCA:
	cmp	r3, #0
	beq	.L0809CCE4
.L0809CCCE:
	adds	r5, #0x38
	adds	r4, #1
	cmp	r4, r6
	blt	.L0809CC8A
	b	.L0809CCE4
.L0809CCD8:
	movs	r3, #0
	mov	r1, r8
	lsls	r1, r1, #1
	mov	sb, r1
	lsls	r2, r7, #3
	mov	ip, r2
.L0809CCE4:
	mov	r4, ip
	subs	r1, r4, r7
	lsls	r1, r1, #3
	add	r1, sb
	add	r1, sl
	lsls	r3, r3, #2
	ldrb	r2, [r1, #5]
	movs	r0, #3
	ands	r0, r2
	orrs	r0, r3
	strb	r0, [r1, #5]
	b	.L0809CD08
.L0809CCFC:
	subs	r2, r2, r0
	cmp	r2, #0
	blt	.L0809CD08
.L0809CD02:
	adds	r3, #1
	cmp	r3, #4
	ble	.L0809CC3A
.L0809CD08:
	ldr	r5, [sp, #0x24]
	ldr	r0, [sp, #0x1c]
	cmp	r5, r0
	bhs	.L0809CD12
	b	.L0809CBEC
.L0809CD12:
	mov	r0, sl
	ldr	r1, [sp]
	bl	func_0809CEA8
	str	r0, [sp, #0x14]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	bgt	.L0809CD24
	b	.L0809CE3A
.L0809CD24:
	movs	r2, #0
	mov	r8, r2
	movs	r3, #1
	mov	sb, r3
	ldr	r4, [sp, #4]
	subs	r4, #1
	str	r4, [sp, #0x20]
.L0809CD32:
	bl	sub_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0xc]
	bl	__umodsi3
	adds	r4, r0, #0
	bl	sub_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0x10]
	bl	__umodsi3
	adds	r7, r0, #0
	lsls	r1, r4, #1
	lsls	r0, r7, #3
	subs	r0, r0, r7
	lsls	r0, r0, #3
	adds	r1, r1, r0
	add	r1, sl
	ldrb	r0, [r1, #4]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0809CE1E
	movs	r0, #1
	mov	r8, r0
	movs	r2, #0
	ldr	r1, [sp, #8]
	ldrb	r0, [r1]
	cmp	r0, r4
	bne	.L0809CDA8
	ldrb	r0, [r1, #1]
	cmp	r0, r7
	bne	.L0809CDA8
	mov	r8, r2
	b	.L0809CDC4
.L0809CD7A:
	subs	r3, r5, r7
	lsls	r3, r3, #3
	adds	r3, r4, r3
	add	r3, sl
	ldr	r1, [pc, #0x1c]
	mov	r2, ip
	lsls	r0, r2, #2
	adds	r0, r0, r1
	ldr	r2, [r0]
	movs	r0, #0x3f
	ands	r2, r0
	lsls	r2, r2, #4
	ldrh	r0, [r3, #4]
	ldr	r4, [pc, #0xc]
	adds	r1, r4, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r3, #4]
	b	.L0809CE1E
	.word	0x08103AD8
	.word	0xFFFFFC0F
.L0809CDA8:
	adds	r2, #1
	cmp	r2, #0xb
	bgt	.L0809CDC4
	lsls	r0, r2, #2
	ldr	r3, [sp, #8]
	adds	r1, r0, r3
	ldrb	r0, [r1]
	cmp	r0, r4
	bne	.L0809CDA8
	ldrb	r0, [r1, #1]
	cmp	r0, r7
	bne	.L0809CDA8
	movs	r0, #0
	mov	r8, r0
.L0809CDC4:
	mov	r1, r8
	cmp	r1, #1
	bne	.L0809CE1E
	lsls	r4, r4, #1
	lsls	r5, r7, #3
	subs	r1, r5, r7
	lsls	r1, r1, #3
	adds	r1, r4, r1
	add	r1, sl
	ldrb	r0, [r1, #4]
	movs	r3, #0x10
	rsbs	r3, r3, #0
	adds	r2, r3, #0
	ands	r0, r2
	movs	r2, #4
	orrs	r0, r2
	strb	r0, [r1, #4]
	bl	sub_080D099C
	asrs	r2, r0, #8
	movs	r0, #0xff
	ands	r2, r0
	movs	r0, #0
	mov	ip, r0
	ldr	r1, [sp, #0x14]
	lsls	r6, r1, #2
	ldr	r1, [pc, #0x50]
	ldr	r3, [sp, #0x14]
	adds	r0, r6, r3
	lsls	r0, r0, #1
	adds	r1, r0, r1
.L0809CE02:
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0809CE12
	cmp	r2, r0
	blt	.L0809CD7A
	subs	r2, r2, r0
	cmp	r2, #0
	blt	.L0809CE1E
.L0809CE12:
	adds	r1, #1
	movs	r0, #1
	add	ip, r0
	mov	r3, ip
	cmp	r3, #9
	ble	.L0809CE02
.L0809CE1E:
	mov	r4, r8
	cmp	r4, #0
	bne	.L0809CE30
	movs	r0, #1
	add	sb, r0
	mov	r1, sb
	cmp	r1, #9
	bgt	.L0809CE30
	b	.L0809CD32
.L0809CE30:
	ldr	r2, [sp, #0x20]
	str	r2, [sp, #4]
	cmp	r2, #0
	ble	.L0809CE3A
	b	.L0809CD24
.L0809CE3A:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08103B00
	.size func_0809CBA0, .-func_0809CBA0

@ ============================================================
@ func_0809CE50   stan 0x0809D418   ours 0x0809CE50 (rom 0x09CE50)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809CE50
	.type func_0809CE50, %function
func_0809CE50:
	push	{lr}
	movs	r0, #0
	cmp	r1, #0
	beq	.L0809CEA4
	cmp	r1, #9
	bhi	.L0809CE60
	movs	r0, #1
	b	.L0809CEA4
.L0809CE60:
	cmp	r1, #0x63
	bhi	.L0809CE7A
	movs	r0, #2
	movs	r2, #0x14
	cmp	r1, #0x14
	blo	.L0809CEA4
.L0809CE6C:
	adds	r0, #1
	adds	r2, #0x14
	cmp	r2, #0x63
	bhi	.L0809CEA4
	cmp	r1, r2
	bhs	.L0809CE6C
	b	.L0809CEA4
.L0809CE7A:
	cmp	r1, #0x64
	bne	.L0809CE82
	movs	r0, #7
	b	.L0809CEA4
.L0809CE82:
	cmp	r1, #0xf9
	bhi	.L0809CE9C
	movs	r0, #8
	movs	r2, #0x82
	cmp	r1, #0x82
	blo	.L0809CEA4
.L0809CE8E:
	adds	r0, #1
	adds	r2, #0x1e
	cmp	r2, #0xf9
	bhi	.L0809CEA4
	cmp	r1, r2
	bhs	.L0809CE8E
	b	.L0809CEA4
.L0809CE9C:
	movs	r0, #0xe
	cmp	r1, #0xfe
	bhi	.L0809CEA4
	movs	r0, #0xd
.L0809CEA4:
	pop	{r1}
	bx	r1
	.size func_0809CE50, .-func_0809CE50

@ ============================================================
@ func_0809CEA8   stan 0x0809D470   ours 0x0809CEA8 (rom 0x09CEA8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809CEA8
	.type func_0809CEA8, %function
func_0809CEA8:
	push	{lr}
	cmp	r1, #0x98
	beq	.L0809CF0A
	cmp	r1, #0x98
	bhi	.L0809CED8
	cmp	r1, #0x28
	beq	.L0809CF06
	cmp	r1, #0x28
	bhi	.L0809CEC4
	cmp	r1, #0x14
	beq	.L0809CEFE
	cmp	r1, #0x1e
	beq	.L0809CF02
	b	.L0809CF12
.L0809CEC4:
	cmp	r1, #0x66
	beq	.L0809CF0A
	cmp	r1, #0x66
	bhi	.L0809CED2
	cmp	r1, #0x3c
	beq	.L0809CF0A
	b	.L0809CF12
.L0809CED2:
	cmp	r1, #0x7b
	beq	.L0809CF0A
	b	.L0809CF12
.L0809CED8:
	cmp	r1, #0xbe
	beq	.L0809CF0A
	cmp	r1, #0xbe
	bhi	.L0809CEEA
	cmp	r1, #0x9b
	beq	.L0809CF0A
	cmp	r1, #0xab
	beq	.L0809CF0A
	b	.L0809CF12
.L0809CEEA:
	cmp	r1, #0xde
	beq	.L0809CF0A
	cmp	r1, #0xde
	bhi	.L0809CEF8
	cmp	r1, #0xca
	beq	.L0809CF0A
	b	.L0809CF12
.L0809CEF8:
	cmp	r1, #0xff
	beq	.L0809CF0E
	b	.L0809CF12
.L0809CEFE:
	movs	r0, #0xc
	b	.L0809CF32
.L0809CF02:
	movs	r0, #0xe
	b	.L0809CF32
.L0809CF06:
	movs	r0, #0x10
	b	.L0809CF32
.L0809CF0A:
	movs	r0, #0x12
	b	.L0809CF32
.L0809CF0E:
	movs	r0, #0x14
	b	.L0809CF32
.L0809CF12:
	adds	r0, r1, #0
	cmp	r0, #0xa
	bls	.L0809CF32
	movs	r0, #0xb
	cmp	r1, #0x13
	bls	.L0809CF32
	movs	r0, #0xd
	cmp	r1, #0x1d
	bls	.L0809CF32
	movs	r0, #0xf
	cmp	r1, #0x27
	bls	.L0809CF32
	movs	r0, #0x13
	cmp	r1, #0xe6
	bhi	.L0809CF32
	movs	r0, #0x11
.L0809CF32:
	pop	{r1}
	bx	r1
	.size func_0809CEA8, .-func_0809CEA8

@ ============================================================
@ func_0809CF38   stan 0x0809D500   ours 0x0809CF38 (rom 0x09CF38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809CF38
	.type func_0809CF38, %function
func_0809CF38:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sl, r0
	str	r1, [sp]
	str	r2, [sp, #4]
	str	r3, [sp, #8]
	bl	func_0809D2DC
	str	r0, [sp, #0xc]
	mov	r0, sl
	bl	func_0809D2F0
	str	r0, [sp, #0x10]
	mov	r0, sl
	ldr	r1, [sp]
	bl	func_0809D1D4
	str	r0, [sp, #0x14]
	bl	sub_080D099C
	asrs	r0, r0, #4
	ldr	r1, [sp, #0x10]
	ldr	r2, [sp, #0xc]
	adds	r4, r1, #0
	muls	r4, r2, r4
	adds	r1, r4, #0
	bl	__umodsi3
	str	r0, [sp, #0x18]
	movs	r5, #0
	cmp	r5, r4
	blo	.L0809CF82
	b	.L0809D0A2
.L0809CF82:
	str	r4, [sp, #0x1c]
.L0809CF84:
	ldr	r3, [sp, #0x18]
	adds	r4, r3, r5
	ldr	r0, [sp, #0x1c]
	cmp	r4, r0
	blo	.L0809CF90
	subs	r4, r4, r0
.L0809CF90:
	adds	r0, r4, #0
	ldr	r1, [sp, #0xc]
	bl	__umodsi3
	adds	r7, r0, #0
	adds	r0, r4, #0
	ldr	r1, [sp, #0xc]
	bl	__udivsi3
	adds	r6, r0, #0
	lsls	r0, r7, #1
	lsls	r1, r6, #3
	subs	r1, r1, r6
	lsls	r1, r1, #3
	adds	r0, r0, r1
	add	r0, sl
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	adds	r5, #1
	str	r5, [sp, #0x24]
	cmp	r0, #1
	bgt	.L0809D098
	bl	sub_080D099C
	asrs	r2, r0, #4
	movs	r0, #0xff
	ands	r2, r0
	movs	r3, #0
	ldr	r1, [sp, #0x14]
	lsls	r0, r1, #2
	ldr	r1, [pc, #0x60]
	ldr	r4, [sp, #0x14]
	adds	r0, r0, r4
	lsls	r0, r0, #1
	adds	r1, r0, r1
.L0809CFD8:
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0809D090
	cmp	r2, r0
	bge	.L0809D08A
	ldr	r1, [pc, #0x50]
	lsls	r0, r3, #2
	adds	r0, r0, r1
	ldr	r3, [r0]
	lsls	r0, r7, #1
	mov	sb, r0
	lsls	r1, r6, #3
	mov	r8, r1
	cmp	r3, #1
	bne	.L0809D072
	cmp	r6, #0
	beq	.L0809D068
	ldr	r0, [sp, #0x10]
	subs	r0, #1
	cmp	r6, r0
	bhs	.L0809D068
	cmp	r7, #0
	beq	.L0809D068
	ldr	r0, [sp, #0xc]
	subs	r0, #1
	cmp	r7, r0
	bhs	.L0809D068
	subs	r4, r6, #1
	adds	r2, r6, #2
	mov	ip, r2
	cmp	r4, ip
	bge	.L0809D072
	lsls	r0, r4, #3
	subs	r0, r0, r4
	lsls	r5, r0, #3
.L0809D01E:
	cmp	r4, #0
	blt	.L0809D05E
	ldr	r0, [sp, #0x10]
	cmp	r4, r0
	bge	.L0809D05E
	subs	r2, r7, #1
	adds	r1, r7, #2
	b	.L0809D03A
	.word	0x362C0000
	.word	0x36040810
	.byte	0x10
	.byte	0x08
.L0809D038:
	adds	r2, #1
.L0809D03A:
	cmp	r2, r1
	bge	.L0809D05A
	cmp	r2, #0
	bge	.L0809D048
	ldr	r0, [sp, #0xc]
	cmp	r2, r0
	bge	.L0809D038
.L0809D048:
	lsls	r0, r2, #1
	adds	r0, r0, r5
	add	r0, sl
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #3
	bne	.L0809D038
	movs	r3, #0
.L0809D05A:
	cmp	r3, #0
	beq	.L0809D072
.L0809D05E:
	adds	r5, #0x38
	adds	r4, #1
	cmp	r4, ip
	blt	.L0809D01E
	b	.L0809D072
.L0809D068:
	movs	r3, #0
	lsls	r7, r7, #1
	mov	sb, r7
	lsls	r1, r6, #3
	mov	r8, r1
.L0809D072:
	mov	r2, r8
	subs	r1, r2, r6
	lsls	r1, r1, #3
	add	r1, sb
	add	r1, sl
	lsls	r3, r3, #2
	ldrb	r2, [r1, #5]
	movs	r0, #3
	ands	r0, r2
	orrs	r0, r3
	strb	r0, [r1, #5]
	b	.L0809D098
.L0809D08A:
	subs	r2, r2, r0
	cmp	r2, #0
	blt	.L0809D098
.L0809D090:
	adds	r1, #1
	adds	r3, #1
	cmp	r3, #9
	ble	.L0809CFD8
.L0809D098:
	ldr	r5, [sp, #0x24]
	ldr	r3, [sp, #0x1c]
	cmp	r5, r3
	bhs	.L0809D0A2
	b	.L0809CF84
.L0809D0A2:
	mov	r0, sl
	ldr	r1, [sp]
	bl	func_0809D210
	str	r0, [sp, #0x14]
	ldr	r4, [sp, #4]
	cmp	r4, #0
	bgt	.L0809D0B4
	b	.L0809D1C0
.L0809D0B4:
	movs	r0, #0
	mov	r8, r0
	movs	r1, #1
	mov	sb, r1
	ldr	r2, [sp, #4]
	subs	r2, #1
	str	r2, [sp, #0x20]
.L0809D0C2:
	bl	sub_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0xc]
	bl	__umodsi3
	adds	r4, r0, #0
	bl	sub_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0x10]
	bl	__umodsi3
	adds	r6, r0, #0
	lsls	r1, r4, #1
	lsls	r0, r6, #3
	subs	r0, r0, r6
	lsls	r0, r0, #3
	adds	r1, r1, r0
	add	r1, sl
	ldrb	r0, [r1, #4]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0809D1A6
	movs	r3, #1
	mov	r8, r3
	movs	r2, #0
	ldr	r1, [sp, #8]
	ldrb	r0, [r1]
	cmp	r0, r4
	bne	.L0809D138
	ldrb	r0, [r1, #1]
	cmp	r0, r6
	bne	.L0809D138
	mov	r8, r2
	b	.L0809D154
.L0809D10A:
	subs	r3, r5, r6
	lsls	r3, r3, #3
	adds	r3, r4, r3
	add	r3, sl
	ldr	r1, [pc, #0x1c]
	lsls	r0, r7, #2
	adds	r0, r0, r1
	ldr	r2, [r0]
	movs	r0, #0x3f
	ands	r2, r0
	lsls	r2, r2, #4
	ldrh	r0, [r3, #4]
	ldr	r4, [pc, #0x10]
	adds	r1, r4, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r3, #4]
	b	.L0809D1A6
	.word	0x37300000
	.word	0xFC0F0810
	.byte	0xFF
	.byte	0xFF
.L0809D138:
	adds	r2, #1
	cmp	r2, #0xb
	bgt	.L0809D154
	lsls	r0, r2, #2
	ldr	r3, [sp, #8]
	adds	r1, r0, r3
	ldrb	r0, [r1]
	cmp	r0, r4
	bne	.L0809D138
	ldrb	r0, [r1, #1]
	cmp	r0, r6
	bne	.L0809D138
	movs	r0, #0
	mov	r8, r0
.L0809D154:
	mov	r1, r8
	cmp	r1, #1
	bne	.L0809D1A6
	lsls	r4, r4, #1
	lsls	r5, r6, #3
	subs	r1, r5, r6
	lsls	r1, r1, #3
	adds	r1, r4, r1
	add	r1, sl
	ldrb	r0, [r1, #4]
	movs	r3, #0x10
	rsbs	r3, r3, #0
	adds	r2, r3, #0
	ands	r0, r2
	movs	r2, #4
	orrs	r0, r2
	strb	r0, [r1, #4]
	bl	sub_080D099C
	asrs	r2, r0, #8
	movs	r0, #0xff
	ands	r2, r0
	movs	r7, #0
	ldr	r1, [pc, #0x4c]
	ldr	r3, [sp, #0x14]
	lsls	r0, r3, #3
	subs	r0, r0, r3
	lsls	r0, r0, #1
	adds	r1, r0, r1
.L0809D18E:
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0809D19E
	cmp	r2, r0
	blt	.L0809D10A
	subs	r2, r2, r0
	cmp	r2, #0
	blt	.L0809D1A6
.L0809D19E:
	adds	r1, #1
	adds	r7, #1
	cmp	r7, #0xd
	ble	.L0809D18E
.L0809D1A6:
	mov	r4, r8
	cmp	r4, #0
	bne	.L0809D1B6
	movs	r0, #1
	add	sb, r0
	mov	r1, sb
	cmp	r1, #9
	ble	.L0809D0C2
.L0809D1B6:
	ldr	r2, [sp, #0x20]
	str	r2, [sp, #4]
	cmp	r2, #0
	ble	.L0809D1C0
	b	.L0809D0B4
.L0809D1C0:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08103768
	.size func_0809CF38, .-func_0809CF38

@ ============================================================
@ func_0809D1D4   stan 0x0809D79C   ours 0x0809D1D4 (rom 0x09D1D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D1D4
	.type func_0809D1D4, %function
func_0809D1D4:
	push	{lr}
	adds	r0, r1, #0
	cmp	r0, #9
	bls	.L0809D20A
	movs	r0, #0x19
	cmp	r1, #0xff
	beq	.L0809D20A
	movs	r0, #0x18
	cmp	r1, #0x4f
	bhi	.L0809D20A
	movs	r0, #0xa
	movs	r2, #0x13
	cmp	r1, #0x13
	blo	.L0809D20A
	cmp	r1, #0x13
	bne	.L0809D1F8
	movs	r0, #0xb
	b	.L0809D20A
.L0809D1F8:
	adds	r0, #2
	adds	r2, #0xa
	cmp	r2, #0x4f
	bhi	.L0809D20A
	cmp	r1, r2
	blo	.L0809D20A
	cmp	r1, r2
	bne	.L0809D1F8
	adds	r0, #1
.L0809D20A:
	pop	{r1}
	bx	r1
	.size func_0809D1D4, .-func_0809D1D4

@ ============================================================
@ func_0809D210   stan 0x0809D7D8   ours 0x0809D210 (rom 0x09D210)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D210
	.type func_0809D210, %function
func_0809D210:
	push	{lr}
	adds	r0, r1, #0
	cmp	r0, #0x78
	beq	.L0809D29E
	cmp	r0, #0x78
	bhi	.L0809D254
	cmp	r0, #0x46
	beq	.L0809D28E
	cmp	r0, #0x46
	bhi	.L0809D23C
	cmp	r0, #0x28
	beq	.L0809D292
	cmp	r0, #0x28
	bhi	.L0809D232
	cmp	r0, #0x1e
	beq	.L0809D28E
	b	.L0809D2A2
.L0809D232:
	cmp	r0, #0x32
	beq	.L0809D296
	cmp	r0, #0x3c
	beq	.L0809D292
	b	.L0809D2A2
.L0809D23C:
	cmp	r0, #0x5a
	beq	.L0809D28E
	cmp	r0, #0x5a
	bhi	.L0809D24A
	cmp	r0, #0x50
	beq	.L0809D292
	b	.L0809D2A2
.L0809D24A:
	cmp	r0, #0x64
	beq	.L0809D296
	cmp	r0, #0x6e
	beq	.L0809D29A
	b	.L0809D2A2
.L0809D254:
	cmp	r0, #0xaa
	beq	.L0809D29A
	cmp	r0, #0xaa
	bhi	.L0809D274
	cmp	r0, #0x8c
	beq	.L0809D29E
	cmp	r0, #0x8c
	bhi	.L0809D26A
	cmp	r0, #0x82
	beq	.L0809D29A
	b	.L0809D2A2
.L0809D26A:
	cmp	r0, #0x96
	beq	.L0809D296
	cmp	r0, #0xa0
	beq	.L0809D29E
	b	.L0809D2A2
.L0809D274:
	cmp	r0, #0xbe
	beq	.L0809D29A
	cmp	r0, #0xbe
	bhi	.L0809D282
	cmp	r0, #0xb4
	beq	.L0809D29E
	b	.L0809D2A2
.L0809D282:
	cmp	r0, #0xc8
	beq	.L0809D296
	cmp	r0, #0xff
	bne	.L0809D2A2
	movs	r0, #0x37
	b	.L0809D2D2
.L0809D28E:
	movs	r0, #0x1e
	b	.L0809D2D2
.L0809D292:
	movs	r0, #0x1f
	b	.L0809D2D2
.L0809D296:
	movs	r0, #0x20
	b	.L0809D2D2
.L0809D29A:
	movs	r0, #0x2a
	b	.L0809D2D2
.L0809D29E:
	movs	r0, #0x2b
	b	.L0809D2D2
.L0809D2A2:
	cmp	r0, #0x14
	bls	.L0809D2D2
	cmp	r0, #0xfa
	bls	.L0809D2AE
	movs	r0, #0x36
	b	.L0809D2D2
.L0809D2AE:
	cmp	r0, #0x63
	bhi	.L0809D2BC
	movs	r1, #0xa
	bl	__umodsi3
	adds	r0, #0x14
	b	.L0809D2D2
.L0809D2BC:
	cmp	r0, #0xc7
	bhi	.L0809D2CA
	movs	r1, #0xa
	bl	__umodsi3
	adds	r0, #0x20
	b	.L0809D2D2
.L0809D2CA:
	movs	r1, #0xa
	bl	__umodsi3
	adds	r0, #0x2b
.L0809D2D2:
	pop	{r1}
	bx	r1
	.word	0x47706800
	.size func_0809D210, .-func_0809D210

@ ============================================================
@ func_0809D2DC   stan 0x0809D8A4   ours 0x0809D2DC (rom 0x09D2DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D2DC
	.type func_0809D2DC, %function
func_0809D2DC:
	push	{lr}
	movs	r1, #0xd
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0809D2E8
	movs	r1, #0x1c
.L0809D2E8:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_0809D2DC, .-func_0809D2DC

@ ============================================================
@ func_0809D2F0   stan 0x0809D8B8   ours 0x0809D2F0 (rom 0x09D2F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D2F0
	.type func_0809D2F0, %function
func_0809D2F0:
	push	{lr}
	movs	r1, #6
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L0809D2FE
	movs	r1, #0x1c
	b	.L0809D304
.L0809D2FE:
	cmp	r0, #2
	bne	.L0809D304
	movs	r1, #0xe
.L0809D304:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_0809D2F0, .-func_0809D2F0

@ ============================================================
@ func_0809D30C   stan 0x0809D8D4   ours 0x0809D30C (rom 0x09D30C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D30C
	.type func_0809D30C, %function
func_0809D30C:
	lsls	r1, r1, #1
	lsls	r3, r2, #3
	subs	r3, r3, r2
	lsls	r3, r3, #3
	adds	r1, r1, r3
	adds	r0, r0, r1
	ldrb	r0, [r0, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	bx	lr
	.size func_0809D30C, .-func_0809D30C

@ ============================================================
@ func_0809D320   stan 0x0809D8E8   ours 0x0809D320 (rom 0x09D320)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D320
	.type func_0809D320, %function
func_0809D320:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	sl, r2
	adds	r2, r3, #0
	movs	r0, #0
	str	r0, [sp]
	lsls	r7, r1, #1
	mov	r1, sl
	lsls	r3, r1, #3
	subs	r0, r3, r1
	lsls	r0, r0, #3
	adds	r0, r7, r0
	adds	r4, r6, r0
	ldrb	r0, [r4, #4]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0809D3DA
	ldrb	r1, [r4, #5]
	lsrs	r1, r1, #2
	adds	r0, r6, #0
	str	r3, [sp, #4]
	bl	func_0809D438
	str	r0, [sp]
	ldr	r3, [sp, #4]
	cmp	r0, #1
	bne	.L0809D3B4
	ldrb	r0, [r4, #4]
	movs	r1, #0x10
	rsbs	r1, r1, #0
	ands	r1, r0
	movs	r0, #2
	orrs	r1, r0
	strb	r1, [r4, #4]
	movs	r2, #0
	str	r2, [sp]
	movs	r5, #0
	mov	sb, r7
	mov	r8, r3
	b	.L0809D3A8
.L0809D37A:
	movs	r4, #0
	adds	r7, r5, #1
	b	.L0809D39C
.L0809D380:
	lsls	r0, r4, #1
	lsls	r1, r5, #3
	subs	r1, r1, r5
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r2, r6, r0
	ldrb	r1, [r2, #5]
	lsrs	r0, r1, #2
	cmp	r0, #1
	bne	.L0809D39A
	movs	r0, #3
	ands	r0, r1
	strb	r0, [r2, #5]
.L0809D39A:
	adds	r4, #1
.L0809D39C:
	adds	r0, r6, #0
	bl	func_0809D2DC
	cmp	r4, r0
	blt	.L0809D380
	adds	r5, r7, #0
.L0809D3A8:
	adds	r0, r6, #0
	bl	func_0809D2F0
	cmp	r5, r0
	blt	.L0809D37A
	b	.L0809D3C6
.L0809D3B4:
	ldrb	r0, [r4, #4]
	movs	r1, #0x10
	rsbs	r1, r1, #0
	ands	r1, r0
	movs	r0, #1
	orrs	r1, r0
	strb	r1, [r4, #4]
	mov	sb, r7
	mov	r8, r3
.L0809D3C6:
	mov	r1, r8
	mov	r2, sl
	subs	r0, r1, r2
	lsls	r0, r0, #3
	add	r0, sb
	adds	r0, r6, r0
	ldrb	r2, [r0, #5]
	movs	r1, #3
	ands	r1, r2
	strb	r1, [r0, #5]
.L0809D3DA:
	ldr	r0, [sp]
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0809D320, .-func_0809D320

@ ============================================================
@ func_0809D3EC   stan 0x0809D9B4   ours 0x0809D3EC (rom 0x09D3EC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D3EC
	.type func_0809D3EC, %function
func_0809D3EC:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	movs	r6, #0
	lsls	r1, r1, #1
	lsls	r0, r2, #3
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r4, r5, r1
	ldrb	r0, [r4, #4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #4
	bne	.L0809D42A
	ldrh	r1, [r4, #4]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x1a
	adds	r0, r5, #0
	adds	r2, r3, #0
	bl	func_0809D438
	adds	r6, r0, #0
	ldrb	r1, [r4, #4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #4]
	ldrh	r1, [r4, #4]
	ldr	r0, [pc, #0xc]
	ands	r0, r1
	strh	r0, [r4, #4]
.L0809D42A:
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC0F
	.size func_0809D3EC, .-func_0809D3EC

@ ============================================================
@ func_0809D438   stan 0x0809DA00   ours 0x0809D438 (rom 0x09D438)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D438
	.type func_0809D438, %function
func_0809D438:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r5, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	mov	r0, r8
	subs	r0, #3
	cmp	r0, #0x1f
	bls	.L0809D450
	b	.L0809D954
.L0809D450:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0809D460
	.word	0x0809D4E0
	.word	0x0809D53A
	.word	0x0809D53A
	.word	0x0809D53A
	.word	0x0809D53A
	.word	0x0809D53A
	.word	0x0809D53A
	.word	0x0809D5D4
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D634
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D954
	.word	0x0809D66E
	.word	0x0809D7DE
	.word	0x0809D934
	.word	0x1831480A
	.word	0xF7714668
	.word	0x4668FA0D
	.word	0x05808800
	.word	0x42884907
	.word	0x4907DC10
	.word	0x7811186A
	.word	0x40082004
	.word	0xD0002800
	.word	0x2004E0B0
	.word	0x0000E00E
	.word	0x00001BD8
	.word	0x4CC00000
	.word	0x00000625
	.word	0x182A4805
	.word	0x20017811
	.word	0x28004008
	.word	0x2001D106
	.word	0x70104308
	.word	0x0000E212
	.word	0x00000624
	.word	0x46882100
	.word	0x2400E20C
	.word	0x18B04A12
	.word	0xF9A2F772
	.word	0x42492101
	.word	0xD1004288
	.word	0x490F2401
	.word	0xF0011870
	.word	0x0600F8F3
	.word	0xD1002800
	.word	0x1C282401
	.word	0x1C324641
	.word	0xF9FEF000
	.word	0x28000600
	.word	0x2401D000
	.word	0xD0792C01
	.word	0x46402151
	.word	0x28053804
	.word	0x0080D821
	.word	0x18404903
	.word	0x46876800
	.word	0x00001C38
	.word	0x00001DAC
	.word	0x0809D594
	.word	0x0809D5AC
	.word	0x0809D5B0
	.word	0x0809D5B4
	.word	0x0809D5B8
	.word	0x0809D5BC
	.word	0x0809D5C0
	.word	0xE0082105
	.word	0xE006210D
	.word	0xE0042115
	.word	0xE002211D
	.word	0xE0002125
	.word	0x2951212D
	.word	0xE1C5D100
	.word	0x019222D2
	.word	0xF7FE18B0
	.word	0xE1BFFC11
	.word	0x23C82700
	.word	0x7C309302
	.word	0x00D108C2
	.word	0x07401A89
	.word	0x18090F40
	.word	0xAA039103
	.word	0x428BA802
	.word	0x1C10D900
	.word	0x28026800
	.word	0x2701D800
	.word	0x182C480B
	.word	0x20107821
	.word	0x28004008
	.word	0x2701D000
	.word	0x18704908
	.word	0xF93AF772
	.word	0x42492101
	.word	0xD1004288
	.word	0x2F002701
	.word	0x7820D122
	.word	0x43082110
	.word	0xE1937020
	.word	0x00000625
	.word	0x00001C38
	.word	0x21D22700
	.word	0x18700189
	.word	0xFBC2F7FE
	.word	0x28000600
	.word	0x2701D100
	.word	0x1C282404
	.word	0x1C321C21
	.word	0xF988F000
	.word	0x28000600
	.word	0x2701D000
	.word	0x2C093401
	.word	0x2F01DDF3
	.word	0xE175D000
	.word	0x46902200
	.word	0x2400E172
	.word	0x004921FA
	.word	0xF76E1870
	.word	0x2800FCE3
	.word	0x2401D100
	.word	0xF0001C28
	.word	0x0600F9AF
	.word	0x28080E00
	.word	0x4A10D108
	.word	0xF77218B0
	.word	0x2101F8F9
	.word	0x42884249
	.word	0x2401D100
	.word	0xD0002C00
	.word	0x480BE097
	.word	0x46681831
	.word	0xF92AF771
	.word	0x88004668
	.word	0x0D800580
	.word	0x289B3834
	.word	0x289BD04C
	.word	0x2866DC0F
	.word	0x2866D024
	.word	0x283CDC06
	.word	0xE081D015
	.word	0x00001C38
	.word	0x00001BD8
	.word	0xD025287B
	.word	0xD02F2898
	.word	0x28BEE078
	.word	0x28BED050
	.word	0x28ABDC02
	.word	0xE071D040
	.word	0xD05528CA
	.word	0xD05F28DE
	.word	0x4A04E06C
	.word	0x780A18A9
	.word	0x40102020
	.word	0xD05E2800
	.word	0x0000E064
	.word	0x00000625
	.word	0x18294804
	.word	0x2040780A
	.word	0x28004010
	.word	0x2040D15A
	.word	0x0000E052
	.word	0x00000625
	.word	0x18A94A04
	.word	0x2080780A
	.word	0x28004010
	.word	0x2080D14E
	.word	0x0000E046
	.word	0x00000625
	.word	0x18294804
	.word	0x2001780A
	.word	0x28004010
	.word	0x2001D142
	.word	0x0000E03A
	.word	0x00000626
	.word	0x18A94A04
	.word	0x2002780A
	.word	0x28004010
	.word	0x2002D136
	.word	0x0000E02E
	.word	0x00000626
	.word	0x18294804
	.word	0x2004780A
	.word	0x28004010
	.word	0x2004D12A
	.word	0x0000E022
	.word	0x00000626
	.word	0x18A94A04
	.word	0x2008780A
	.word	0x28004010
	.word	0x2008D11E
	.word	0x0000E016
	.word	0x00000626
	.word	0x18294804
	.word	0x2010780A
	.word	0x28004010
	.word	0x2010D112
	.word	0x0000E00A
	.word	0x00000626
	.word	0x18A94A05
	.word	0x2020780A
	.word	0x28004010
	.word	0x2020D106
	.word	0x70084310
	.word	0x0000E003
	.word	0x00000626
	.word	0x2C012401
	.word	0xE0BBD000
	.word	0x2400E0B8
	.word	0x004921FA
	.word	0xF76E1870
	.word	0x2800FC2B
	.word	0x2401D100
	.word	0xF0001C28
	.word	0x0600F937
	.word	0x28080E00
	.word	0x4A10D108
	.word	0xF77218B0
	.word	0x2101F841
	.word	0x42884249
	.word	0x2401D100
	.word	0xD1E02C00
	.word	0x1831480B
	.word	0xF7714668
	.word	0x4668F873
	.word	0x05808800
	.word	0x49080D80
	.word	0x28781840
	.word	0x2878D04E
	.word	0x2828DC11
	.word	0x2828D026
	.word	0x2800DC08
	.word	0xE7C9D017
	.word	0x00001C38
	.word	0x00001BD8
	.word	0xFFFFFECC
	.word	0xD025283C
	.word	0xD02F2850
	.word	0x28A0E7BE
	.word	0x28A0D048
	.word	0x288CDC02
	.word	0xE7B7D038
	.word	0xD04D28B4
	.word	0xD05728FF
	.word	0x4A04E7B2
	.word	0x780A18A9
	.word	0x40102002
	.word	0xD0572800
	.word	0x0000E7AA
	.word	0x00000624
	.word	0x18294804
	.word	0x2004780A
	.word	0x28004010
	.word	0x2004D1A0
	.word	0x0000E798
	.word	0x00000624
	.word	0x18A94A04
	.word	0x2008780A
	.word	0x28004010
	.word	0x2008D194
	.word	0x0000E78C
	.word	0x00000624
	.word	0x18294804
	.word	0x2010780A
	.word	0x28004010
	.word	0x2010D188
	.word	0x0000E780
	.word	0x00000624
	.word	0xE7744A00
	.word	0x00000624
	.word	0x18294804
	.word	0x2040780A
	.word	0x28004010
	.word	0xE777D000
	.word	0xE76F2040
	.word	0x00000624
	.word	0x18A94A04
	.word	0x2080780A
	.word	0x28004010
	.word	0xE76BD000
	.word	0xE7632080
	.word	0x00000624
	.word	0x18294804
	.word	0x2001780A
	.word	0x28004010
	.word	0xE75FD000
	.word	0xE7572001
	.word	0x00000625
	.word	0x18A94A04
	.word	0x2002780A
	.word	0x28004010
	.word	0xE753D000
	.word	0xE74B2002
	.word	0x00000625
	.word	0x18A94A05
	.word	0x2008780A
	.word	0x28004010
	.word	0x2008D106
	.word	0x70084310
	.word	0x0000E004
	.word	0x00000625
	.word	0x46802000
.L0809D954:
	mov	r0, r8
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0809D438, .-func_0809D438

@ ============================================================
@ func_0809D964   stan 0x0809DF2C   ours 0x0809D964 (rom 0x09D964)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D964
	.type func_0809D964, %function
func_0809D964:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r2, #0
	movs	r6, #0
	movs	r4, #0x51
	subs	r0, r1, #4
	cmp	r0, #5
	bhi	.L0809D9AE
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809D980
	.word	0x0809D998
	.word	0x0809D99C
	.word	0x0809D9A0
	.word	0x0809D9A4
	.word	0x0809D9A8
	.word	0x0809D9AC
	.word	0xE0082405
	.word	0xE006240D
	.word	0xE0042415
	.word	0xE002241D
	.word	0xE0002425
	.byte	0x2D
	.byte	0x24
.L0809D9AE:
	cmp	r4, #0x50
	bgt	.L0809D9D8
	ldr	r1, [pc, #0x2c]
	adds	r0, r7, r1
	adds	r1, r4, #0
	bl	sub_0800F90C
	movs	r5, #1
	rsbs	r5, r5, #0
	cmp	r0, r5
	beq	.L0809D9C6
	movs	r6, #1
.L0809D9C6:
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r4, #0
	bl	sub_0800B524
	cmp	r0, r5
	beq	.L0809D9D8
	movs	r6, #1
.L0809D9D8:
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001C38
	.size func_0809D964, .-func_0809D964

@ ============================================================
@ func_0809D9E4   stan 0x0809DFAC   ours 0x0809D9E4 (rom 0x09D9E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809D9E4
	.type func_0809D9E4, %function
func_0809D9E4:
	push	{lr}
	adds	r3, r0, #0
	ldr	r1, [pc, #0x70]
	adds	r0, r3, r1
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1a
	lsrs	r1, r0, #0x1f
	lsls	r0, r2, #0x19
	cmp	r0, #0
	bge	.L0809D9FA
	adds	r1, #1
.L0809D9FA:
	lsrs	r0, r2, #7
	cmp	r0, #0
	beq	.L0809DA06
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA06:
	ldr	r2, [pc, #0x58]
	adds	r0, r3, r2
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	cmp	r0, #0
	beq	.L0809DA18
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA18:
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L0809DA24
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA24:
	lsls	r0, r2, #0x1d
	cmp	r0, #0
	bge	.L0809DA30
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA30:
	lsls	r0, r2, #0x1c
	cmp	r0, #0
	bge	.L0809DA3C
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA3C:
	lsls	r0, r2, #0x1b
	cmp	r0, #0
	bge	.L0809DA48
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA48:
	lsls	r0, r2, #0x1a
	cmp	r0, #0
	bge	.L0809DA54
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA54:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x00000625
	.word	0x00000626
	.size func_0809D9E4, .-func_0809D9E4

@ ============================================================
@ func_0809DA64   stan 0x0809E02C   ours 0x0809DA64 (rom 0x09DA64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809DA64
	.type func_0809DA64, %function
func_0809DA64:
	push	{lr}
	adds	r3, r0, #0
	ldr	r1, [pc, #0x70]
	adds	r0, r3, r1
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1e
	lsrs	r1, r0, #0x1f
	lsls	r0, r2, #0x1d
	cmp	r0, #0
	bge	.L0809DA7A
	adds	r1, #1
.L0809DA7A:
	lsls	r0, r2, #0x1c
	cmp	r0, #0
	bge	.L0809DA86
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA86:
	lsls	r0, r2, #0x1b
	cmp	r0, #0
	bge	.L0809DA92
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA92:
	lsls	r0, r2, #0x1a
	cmp	r0, #0
	bge	.L0809DA9E
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DA9E:
	lsls	r0, r2, #0x19
	cmp	r0, #0
	bge	.L0809DAAA
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DAAA:
	lsrs	r0, r2, #7
	cmp	r0, #0
	beq	.L0809DAB6
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DAB6:
	ldr	r2, [pc, #0x28]
	adds	r0, r3, r2
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	cmp	r0, #0
	beq	.L0809DAC8
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DAC8:
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L0809DAD4
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809DAD4:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x00000624
	.word	0x00000625
	.size func_0809DA64, .-func_0809DA64

@ ============================================================
@ func_0809DAE4   stan 0x0809E0AC   ours 0x0809DAE4 (rom 0x09DAE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809DAE4
	.type func_0809DAE4, %function
func_0809DAE4:
	push	{lr}
	lsls	r3, r2, #3
	subs	r3, r3, r2
	lsls	r3, r3, #3
	adds	r3, #4
	adds	r0, r0, r3
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #4
	bhi	.L0809DB48
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809DB0C
	.word	0x0809DB20
	.word	0x0809DB28
	.word	0x0809DB30
	.word	0x0809DB38
	.word	0x0809DB40
	.word	0xE0124800
	.word	0x08462520
	.word	0xE00E4800
	.word	0x0846252C
	.word	0xE00A4800
	.word	0x08462538
	.word	0xE0064800
	.word	0x08462544
	.word	0xE0024800
	.word	0x08462550
.L0809DB48:
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_0809DAE4, .-func_0809DAE4

@ ============================================================
@ sub_0809DB50   no stan match   ours 0x0809DB50 (rom 0x09DB50)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DB50
	.type sub_0809DB50, %function
sub_0809DB50:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r7, r1, #0
	movs	r6, #0
	b	.L0809DB9A
.L0809DB5C:
	movs	r4, #0
	adds	r3, r6, #1
	b	.L0809DB8A
.L0809DB62:
	lsls	r2, r4, #1
	lsls	r0, r6, #3
	subs	r0, r0, r6
	lsls	r0, r0, #3
	adds	r2, r2, r0
	adds	r2, r5, r2
	ldrh	r0, [r2, #4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x1a
	adds	r0, r7, r0
	ldrb	r1, [r0]
	adds	r1, #1
	strb	r1, [r0]
	ldrb	r1, [r2, #5]
	lsrs	r1, r1, #2
	adds	r1, r7, r1
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	adds	r4, #1
.L0809DB8A:
	adds	r0, r5, #0
	str	r3, [sp]
	bl	func_0809D2DC
	ldr	r3, [sp]
	cmp	r4, r0
	blo	.L0809DB62
	adds	r6, r3, #0
.L0809DB9A:
	adds	r0, r5, #0
	bl	func_0809D2F0
	cmp	r6, r0
	blo	.L0809DB5C
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size sub_0809DB50, .-sub_0809DB50

@ ============================================================
@ func_0809DBAC   stan 0x0809E174   ours 0x0809DBAC (rom 0x09DBAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809DBAC
	.type func_0809DBAC, %function
func_0809DBAC:
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	bx	lr
	.word	0x00000624
	.size func_0809DBAC, .-func_0809DBAC

@ ============================================================
@ func_0809DBBC   stan 0x0809E184   ours 0x0809DBBC (rom 0x09DBBC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809DBBC
	.type func_0809DBBC, %function
func_0809DBBC:
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1f
	bx	lr
	.word	0x00000625
	.size func_0809DBBC, .-func_0809DBBC

@ ============================================================
@ func_0809DBCC   stan 0x0809E194   ours 0x0809DBCC (rom 0x09DBCC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809DBCC
	.type func_0809DBCC, %function
func_0809DBCC:
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1f
	bx	lr
	.word	0x00000625
	.size func_0809DBCC, .-func_0809DBCC

@ ============================================================
@ func_0809DBDC   stan 0x0809E1A4   ours 0x0809DBDC (rom 0x09DBDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0809DBDC
	.type func_0809DBDC, %function
func_0809DBDC:
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1f
	bx	lr
	.word	0x00000625
	.size func_0809DBDC, .-func_0809DBDC

@ ============================================================
@ sub_0809DBEC   no stan match   ours 0x0809DBEC (rom 0x09DBEC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DBEC
	.type sub_0809DBEC, %function
sub_0809DBEC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x7c]
	adds	r5, r2, r0
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_0800E904
	mov	r0, sp
	ldrh	r0, [r0]
	lsls	r0, r0, #0x16
	ldr	r1, [pc, #0x70]
	cmp	r0, r1
	ble	.L0809DC90
	add	r4, sp, #8
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800E904
	ldrh	r0, [r4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r1, [pc, #0x5c]
	adds	r4, r0, r1
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0809D1D4
	adds	r2, r0, #0
	ldr	r1, [pc, #0x54]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	lsls	r0, r0, #1
	adds	r2, r0, r1
	ldr	r5, [pc, #0x4c]
	movs	r3, #4
.L0809DC38:
	ldm	r5!, {r0}
	adds	r0, r6, r0
	ldrb	r1, [r2]
	strb	r1, [r0]
	adds	r2, #1
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809DC38
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0809D210
	adds	r2, r0, #0
	ldr	r1, [pc, #0x34]
	lsls	r0, r2, #3
	subs	r0, r0, r2
	lsls	r0, r0, #1
	adds	r2, r0, r1
	ldr	r4, [pc, #0x2c]
	movs	r3, #9
.L0809DC60:
	ldm	r4!, {r0}
	adds	r0, r6, r0
	ldrb	r1, [r2]
	strb	r1, [r0]
	adds	r2, #1
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809DC60
	b	.L0809DCF2
	.word	0x1BD80000
	.word	0x00000000
	.word	0xFECC4CC0
	.word	0x362CFFFF
	.word	0x36040810
	.word	0x37680810
	.word	0x37300810
	.byte	0x10
	.byte	0x08
.L0809DC90:
	add	r4, sp, #8
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	sub_0800E904
	ldrh	r0, [r4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	adds	r4, r0, #0
	subs	r4, #0x34
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0809CE50
	adds	r2, r0, #0
	ldr	r1, [pc, #0x4c]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	adds	r2, r0, r1
	ldr	r5, [pc, #0x48]
	movs	r3, #9
.L0809DCBA:
	ldm	r5!, {r0}
	adds	r0, r6, r0
	ldrb	r1, [r2]
	strb	r1, [r0]
	adds	r2, #1
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809DCBA
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0809CEA8
	adds	r2, r0, #0
	ldr	r1, [pc, #0x2c]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	lsls	r0, r0, #1
	adds	r2, r0, r1
	ldr	r4, [pc, #0x28]
	movs	r3, #0xd
.L0809DCE2:
	ldm	r4!, {r0}
	adds	r0, r6, r0
	ldrb	r1, [r2]
	strb	r1, [r0]
	adds	r2, #1
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809DCE2
.L0809DCF2:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08103A8C
	.word	0x08103A78
	.word	0x08103B00
	.word	0x08103AD8
	.word	0x1C02B510
	.word	0xC218C918
	.word	0x21322400
	.word	0x23207201
	.word	0x2100425B
	.word	0x7A827241
	.word	0x40113902
	.word	0x82047281
	.word	0x8241490A
	.word	0x400B7B01
	.word	0x89827303
	.word	0x40114908
	.word	0x7B428181
	.word	0x4249217D
	.word	0x73414011
	.word	0x4A0568C1
	.word	0x60C14011
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x0000FFFF
	.word	0xFFFFFC1F
	.word	0xFE007FFF
	.word	0x1C02B510
	.word	0xC218C918
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x47707A00
	.word	0x06C07A40
	.word	0x47700EC0
	.word	0x09C07A40
	.word	0x00004770
	.word	0x06807A40
	.word	0x47700FC0
	.word	0x06407A40
	.word	0x47700FC0
	.word	0x07C07A80
	.word	0x47700FC0
	.word	0xC00CC90C
	.word	0x00004770
	.size sub_0809DBEC, .-sub_0809DBEC

@ ============================================================
@ sub_0809DDA8   no stan match   ours 0x0809DDA8 (rom 0x09DDA8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DDA8
	.type sub_0809DDA8, %function
sub_0809DDA8:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #8]
	adds	r0, r0, r1
	cmp	r0, #0
	bge	.L0809DDB8
	movs	r0, #0
	b	.L0809DDBE
.L0809DDB8:
	cmp	r0, #0xff
	bls	.L0809DDBE
	movs	r0, #0xff
.L0809DDBE:
	strb	r0, [r2, #8]
	pop	{r0}
	bx	r0
	.word	0x4249B500
	.word	0xFFEEF7FF
	.word	0x4700BC01
	.word	0x47707201
	.size sub_0809DDA8, .-sub_0809DDA8

@ ============================================================
@ sub_0809DDD4   no stan match   ours 0x0809DDD4 (rom 0x09DDD4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DDD4
	.type sub_0809DDD4, %function
sub_0809DDD4:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2, #0xa]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	beq	.L0809DDEE
	ldrb	r0, [r2, #9]
	movs	r1, #0x20
	orrs	r0, r1
	movs	r1, #0x40
	orrs	r0, r1
	strb	r0, [r2, #9]
	b	.L0809DDF4
.L0809DDEE:
	movs	r0, #1
	orrs	r0, r1
	strb	r0, [r2, #0xa]
.L0809DDF4:
	ldrb	r1, [r2, #9]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2, #9]
	pop	{r0}
	bx	r0
	.word	0x22807A41
	.word	0x22204311
	.word	0x40114252
	.word	0x47707241
	.word	0x21417A42
	.word	0x40114249
	.word	0x47707241
	.size sub_0809DDD4, .-sub_0809DDD4

@ ============================================================
@ sub_0809DE20   no stan match   ours 0x0809DE20 (rom 0x09DE20)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DE20
	.type sub_0809DE20, %function
sub_0809DE20:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldrb	r2, [r4, #9]
	lsls	r0, r2, #0x1a
	cmp	r0, #0
	blt	.L0809DE5A
	lsrs	r0, r2, #7
	cmp	r0, #0
	bne	.L0809DE5A
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1e
	bhi	.L0809DE4C
	adds	r1, r0, #1
	movs	r0, #0x1f
	ands	r1, r0
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #9]
.L0809DE4C:
	cmp	r3, #9
	bhi	.L0809DE64
	adds	r0, r4, #0
	movs	r1, #1
	bl	sub_0809DDC4
	b	.L0809DE64
.L0809DE5A:
	ldrb	r1, [r4, #9]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #9]
.L0809DE64:
	ldrb	r0, [r4, #9]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0809DE74
	adds	r0, r4, #0
	movs	r1, #1
	bl	sub_0809DDA8
.L0809DE74:
	ldrb	r1, [r4, #9]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x41
	rsbs	r1, r1, #0
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r4, #9]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_0809DE20, .-sub_0809DE20

@ ============================================================
@ sub_0809DE90   no stan match   ours 0x0809DE90 (rom 0x09DE90)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DE90
	.type sub_0809DE90, %function
sub_0809DE90:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0809DD0C
	movs	r0, #0
	strh	r0, [r4, #0x14]
	ldrb	r1, [r4, #0x16]
	subs	r0, #8
	ands	r0, r1
	movs	r1, #0x39
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4, #0x16]
	ldrh	r1, [r4, #0x16]
	ldr	r0, [pc, #0x1c]
	ands	r0, r1
	strh	r0, [r4, #0x16]
	ldrb	r1, [r4, #0x17]
	movs	r0, #0xf
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x71
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4, #0x17]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE3F
	.word	0x47708A80
	.word	0x07407D80
	.word	0x47700F40
	.word	0x07007DC0
	.word	0x47700F40
	.word	0x05C08AC0
	.word	0x47700F40
	.word	0x07007DC0
	.word	0x47700F40
	.word	0x06407DC0
	.word	0x47700F40
	.size sub_0809DE90, .-sub_0809DE90

@ ============================================================
@ sub_0809DEFC   no stan match   ours 0x0809DEFC (rom 0x09DEFC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DEFC
	.type sub_0809DEFC, %function
sub_0809DEFC:
	push	{lr}
	adds	r2, r0, #0
	ldrh	r0, [r2, #0x14]
	adds	r0, r0, r1
	cmp	r0, #0
	bge	.L0809DF0C
	movs	r0, #0
	b	.L0809DF14
.L0809DF0C:
	ldr	r1, [pc, #0xc]
	cmp	r0, r1
	bls	.L0809DF14
	adds	r0, r1, #0
.L0809DF14:
	strh	r0, [r2, #0x14]
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size sub_0809DEFC, .-sub_0809DEFC

@ ============================================================
@ sub_0809DF20   no stan match   ours 0x0809DF20 (rom 0x09DF20)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DF20
	.type sub_0809DF20, %function
sub_0809DF20:
	push	{lr}
	rsbs	r1, r1, #0
	bl	sub_0809DEFC
	pop	{r0}
	bx	r0
	.word	0x47708281
	.size sub_0809DF20, .-sub_0809DF20

@ ============================================================
@ sub_0809DF30   no stan match   ours 0x0809DF30 (rom 0x09DF30)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809DF30
	.type sub_0809DF30, %function
sub_0809DF30:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r2, [r3, #0x16]
	lsls	r0, r2, #0x1d
	lsrs	r0, r0, #0x1d
	cmp	r0, #5
	bhi	.L0809DF54
	adds	r1, r0, #1
	movs	r0, #7
	ands	r1, r0
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x39
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r3, #0x16]
.L0809DF54:
	pop	{r0}
	bx	r0
	.word	0x1C02B500
	.word	0x05D88AD3
	.word	0x28040F40
	.word	0x1C41D80C
	.word	0x40012007
	.word	0x48050189
	.word	0x43084018
	.word	0x7DD182D0
	.word	0x4240200F
	.word	0x75D04008
	.word	0x4700BC01
	.word	0xFFFFFE3F
	.word	0x1C03B500
	.word	0x06507DDA
	.word	0x28040F40
	.word	0x3001D808
	.word	0x40082107
	.word	0x21710100
	.word	0x40114249
	.word	0x75D94301
	.word	0x4700BC01
	.word	0x1C04B570
	.word	0x06091C15
	.word	0xF7FF0E0E
	.word	0x0600FEE7
	.word	0xD0032800
	.word	0x21C81C20
	.word	0xFF9AF7FF
	.word	0x1C291C20
	.word	0xFF28F7FF
	.word	0xF7FF1C20
	.word	0x2800FED1
	.word	0x2D09D005
	.word	0x1C20D803
	.word	0xF7FF21C8
	.word	0x2E00FF9D
	.word	0x7DA0D01A
	.word	0x0F400740
	.word	0xD9112805
	.word	0xF7FF1C20
	.word	0x2804FEBF
	.word	0xF032D910
	.word	0x2164FCCD
	.word	0xFB40F032
	.word	0xDC092809
	.word	0x008921FA
	.word	0xF7FF1C20
	.word	0xE003FF85
	.word	0x21641C20
	.word	0xFF80F7FF
	.word	0x06907DA2
	.word	0x28060F40
	.word	0x3001D808
	.word	0x40082107
	.word	0x213900C0
	.word	0x40114249
	.word	0x75A14301
	.word	0x07107DE2
	.word	0x28060F40
	.word	0x3001D808
	.word	0x40082107
	.word	0x210F0040
	.word	0x40114249
	.word	0x75E14301
	.word	0xBC01BC70
	.word	0x00004700
	.size sub_0809DF30, .-sub_0809DF30

@ ============================================================
@ sub_0809E060   no stan match   ours 0x0809E060 (rom 0x09E060)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E060
	.type sub_0809E060, %function
sub_0809E060:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0809DD0C
	ldrb	r0, [r4, #0x1a]
	movs	r1, #3
	orrs	r0, r1
	movs	r1, #0x1d
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #4
	ands	r0, r1
	strb	r0, [r4, #0x1a]
	movs	r0, #0
	str	r0, [r4, #0x1c]
	strb	r0, [r4, #0x14]
	strb	r0, [r4, #0x15]
	strb	r0, [r4, #0x16]
	strb	r0, [r4, #0x17]
	strb	r0, [r4, #0x18]
	strb	r0, [r4, #0x19]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x07807E80
	.word	0x47700F80
	.word	0x06C07E80
	.word	0x47700F40
	.size sub_0809E060, .-sub_0809E060

@ ============================================================
@ sub_0809E0A4   no stan match   ours 0x0809E0A4 (rom 0x09E0A4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E0A4
	.type sub_0809E0A4, %function
sub_0809E0A4:
	push	{lr}
	cmp	r1, #2
	bls	.L0809E0AE
	movs	r0, #0
	b	.L0809E0B4
.L0809E0AE:
	adds	r0, #0x14
	adds	r0, r0, r1
	ldrb	r0, [r0]
.L0809E0B4:
	pop	{r1}
	bx	r1
	.word	0x06807E80
	.word	0x47700FC0
	.size sub_0809E0A4, .-sub_0809E0A4

@ ============================================================
@ sub_0809E0C0   no stan match   ours 0x0809E0C0 (rom 0x09E0C0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E0C0
	.type sub_0809E0C0, %function
sub_0809E0C0:
	push	{lr}
	cmp	r1, #2
	bls	.L0809E0CA
	movs	r0, #0
	b	.L0809E0D0
.L0809E0CA:
	adds	r0, #0x17
	adds	r0, r0, r1
	ldrb	r0, [r0]
.L0809E0D0:
	pop	{r1}
	bx	r1
	.word	0x1C0BB500
	.word	0xD80C2B02
	.word	0x18C13014
	.word	0x18897809
	.word	0xDA012900
	.word	0xE0022100
	.word	0xD90029FF
	.word	0x18C021FF
	.word	0xBC017001
	.word	0x00004700
	.size sub_0809E0C0, .-sub_0809E0C0

@ ============================================================
@ sub_0809E0FC   no stan match   ours 0x0809E0FC (rom 0x09E0FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E0FC
	.type sub_0809E0FC, %function
sub_0809E0FC:
	push	{r4, lr}
	movs	r3, #3
	ands	r1, r3
	ldrb	r4, [r0, #0x1a]
	movs	r3, #4
	rsbs	r3, r3, #0
	ands	r3, r4
	orrs	r3, r1
	movs	r1, #7
	ands	r2, r1
	lsls	r2, r2, #2
	movs	r1, #0x1d
	rsbs	r1, r1, #0
	ands	r3, r1
	orrs	r3, r2
	strb	r3, [r0, #0x1a]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x211D7E82
	.word	0x40114249
	.word	0x43112204
	.word	0x47707681
	.size sub_0809E0FC, .-sub_0809E0FC

@ ============================================================
@ sub_0809E134   no stan match   ours 0x0809E134 (rom 0x09E134)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E134
	.type sub_0809E134, %function
sub_0809E134:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r3, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r5, r2, #0x18
	ldrb	r0, [r4, #0x1a]
	movs	r1, #0x20
	orrs	r0, r1
	strb	r0, [r4, #0x1a]
	cmp	r5, #0
	beq	.L0809E15A
	adds	r0, r4, #0
	adds	r0, #0x17
	adds	r1, r0, r3
	ldrb	r0, [r1]
	cmp	r0, #0x1f
	beq	.L0809E15A
	adds	r0, #1
	strb	r0, [r1]
.L0809E15A:
	adds	r0, r4, #0
	adds	r0, #0x17
	adds	r0, r0, r3
	ldrb	r0, [r0]
	movs	r2, #1
	cmp	r0, #5
	bls	.L0809E176
	movs	r2, #2
	cmp	r0, #0xa
	bls	.L0809E176
	movs	r2, #4
	cmp	r0, #0x10
	bhi	.L0809E176
	movs	r2, #3
.L0809E176:
	cmp	r5, #0
	bne	.L0809E17C
	rsbs	r2, r2, #0
.L0809E17C:
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	sub_0809E0D4
	adds	r0, r4, #0
	movs	r1, #1
	bl	sub_0809DDA8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_0809E134, .-sub_0809E134

@ ============================================================
@ sub_0809E194   no stan match   ours 0x0809E194 (rom 0x09E194)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E194
	.type sub_0809E194, %function
sub_0809E194:
	push	{r4, lr}
	adds	r3, r0, #0
	ldrb	r2, [r3, #0x1a]
	movs	r4, #0x1c
	adds	r0, r4, #0
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E1D0
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1d
	subs	r0, #1
	movs	r1, #7
	ands	r0, r1
	lsls	r0, r0, #2
	movs	r1, #0x1d
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3, #0x1a]
	adds	r0, r1, #0
	ands	r0, r4
	cmp	r0, #0
	bne	.L0809E1C8
	movs	r0, #3
	orrs	r1, r0
	strb	r1, [r3, #0x1a]
.L0809E1C8:
	adds	r0, r3, #0
	movs	r1, #2
	bl	sub_0809DDC4
.L0809E1D0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_0809E194, .-sub_0809E194

@ ============================================================
@ sub_0809E1D8   no stan match   ours 0x0809E1D8 (rom 0x09E1D8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0809E1D8
	.type sub_0809E1D8, %function
sub_0809E1D8:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_080D099C
	movs	r1, #0x64
	bl	sub_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0809DE20
	ldrb	r1, [r4, #0x1a]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #0x1a]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x61C12100
	.word	0x00004770
	.word	0x61C12101
	.word	0x00004770
	.word	0x62016809
	.word	0x61C12102
	.word	0x00004770
	.word	0x62016809
	.word	0x61C12103
	.word	0x00004770
	.word	0x62016809
	.word	0x61C12104
	.word	0x00004770
	.word	0x61C12105
	.word	0x00004770
	.size sub_0809E1D8, .-sub_0809E1D8
