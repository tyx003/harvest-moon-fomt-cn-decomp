@ reconstruction of code_lib_sram.s
@ functions: 6   rom range: 0x0D2F30 - 0x0D30C4
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_080D3778   stan 0x080D3778   ours 0x080D2F30 (rom 0x0D2F30)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3778
	.type func_080D3778, %function
func_080D3778:
	push	{r4, lr}
	adds	r4, r0, #0
	subs	r3, r2, #1
	cmp	r2, #0
	beq	.L080D2F4C
	movs	r2, #1
	rsbs	r2, r2, #0
.L080D2F3E:
	ldrb	r0, [r4]
	strb	r0, [r1]
	adds	r4, #1
	adds	r1, #1
	subs	r3, #1
	cmp	r3, r2
	bne	.L080D2F3E
.L080D2F4C:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D3778, .-func_080D3778

@ ============================================================
@ func_080D379C   stan 0x080D379C   ours 0x080D2F54 (rom 0x0D2F54)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D379C
	.type func_080D379C, %function
func_080D379C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x80
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	ldr	r2, [pc, #0x20]
	ldrh	r0, [r2]
	ldr	r1, [pc, #0x20]
	ands	r0, r1
	movs	r1, #3
	orrs	r0, r1
	strh	r0, [r2]
	ldr	r3, [pc, #0x18]
	movs	r0, #1
	bics	r3, r0
	mov	r2, sp
	ldr	r0, [pc, #0x14]
	ldr	r1, [pc, #0x10]
	subs	r0, r0, r1
	lsls	r0, r0, #0xf
	b	.L080D2F9C
	.word	0x02040000
	.word	0xFFFC0400
	.word	0x2F310000
	.word	0x2F55080D
	.byte	0x0D
	.byte	0x08
.L080D2F90:
	ldrh	r0, [r3]
	strh	r0, [r2]
	adds	r3, #2
	adds	r2, #2
	subs	r0, r1, #1
	lsls	r0, r0, #0x10
.L080D2F9C:
	lsrs	r1, r0, #0x10
	cmp	r1, #0
	bne	.L080D2F90
	mov	r3, sp
	adds	r3, #1
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	sub_080D30D0
	add	sp, #0x80
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D379C, .-func_080D379C

@ ============================================================
@ func_080D3800   stan 0x080D3800   ours 0x080D2FB8 (rom 0x0D2FB8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3800
	.type func_080D3800, %function
func_080D3800:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r3, r2, #0
	ldr	r2, [pc, #0x2c]
	ldrh	r0, [r2]
	ldr	r1, [pc, #0x2c]
	ands	r0, r1
	movs	r1, #3
	orrs	r0, r1
	strh	r0, [r2]
	subs	r3, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r3, r0
	beq	.L080D2FE8
	adds	r1, r0, #0
.L080D2FDA:
	ldrb	r0, [r5]
	strb	r0, [r4]
	adds	r5, #1
	adds	r4, #1
	subs	r3, #1
	cmp	r3, r1
	bne	.L080D2FDA
.L080D2FE8:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x04000204
	.word	0x0000FFFC
	.size func_080D3800, .-func_080D3800

@ ============================================================
@ func_080D3840   stan 0x080D3840   ours 0x080D2FF8 (rom 0x0D2FF8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3840
	.type func_080D3840, %function
func_080D3840:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r3, r1, #0
	subs	r4, r2, #1
	cmp	r2, #0
	beq	.L080D301E
	movs	r2, #1
	rsbs	r2, r2, #0
.L080D3008:
	ldrb	r1, [r3]
	ldrb	r0, [r5]
	adds	r5, #1
	adds	r3, #1
	cmp	r1, r0
	beq	.L080D3018
	subs	r0, r3, #1
	b	.L080D3020
.L080D3018:
	subs	r4, #1
	cmp	r4, r2
	bne	.L080D3008
.L080D301E:
	movs	r0, #0
.L080D3020:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080D3840, .-func_080D3840

@ ============================================================
@ func_080D3870   stan 0x080D3870   ours 0x080D3028 (rom 0x0D3028)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D3870
	.type func_080D3870, %function
func_080D3870:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc0
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	ldr	r2, [pc, #0x20]
	ldrh	r0, [r2]
	ldr	r1, [pc, #0x20]
	ands	r0, r1
	movs	r1, #3
	orrs	r0, r1
	strh	r0, [r2]
	ldr	r3, [pc, #0x18]
	movs	r0, #1
	bics	r3, r0
	mov	r2, sp
	ldr	r0, [pc, #0x14]
	ldr	r1, [pc, #0x10]
	subs	r0, r0, r1
	lsls	r0, r0, #0xf
	b	.L080D3070
	.word	0x02040000
	.word	0xFFFC0400
	.word	0x2FF90000
	.word	0x3029080D
	.byte	0x0D
	.byte	0x08
.L080D3064:
	ldrh	r0, [r3]
	strh	r0, [r2]
	adds	r3, #2
	adds	r2, #2
	subs	r0, r1, #1
	lsls	r0, r0, #0x10
.L080D3070:
	lsrs	r1, r0, #0x10
	cmp	r1, #0
	bne	.L080D3064
	mov	r3, sp
	adds	r3, #1
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	sub_080D30D0
	add	sp, #0xc0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D3870, .-func_080D3870

@ ============================================================
@ func_080D38D4   stan 0x080D38D4   ours 0x080D308C (rom 0x0D308C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080D38D4
	.type func_080D38D4, %function
func_080D38D4:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	movs	r7, #0
	b	.L080D309E
.L080D3098:
	adds	r0, r7, #1
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
.L080D309E:
	cmp	r7, #2
	bhi	.L080D30BC
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D3800
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D3870
	adds	r3, r0, #0
	cmp	r3, #0
	bne	.L080D3098
.L080D30BC:
	adds	r0, r3, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x46C04700
	.word	0x46C04708
	.word	0x46C04710
	.word	0x46C04718
	.word	0x46C04720
	.word	0x46C04728
	.word	0x46C04730
	.word	0x46C04738
	.word	0x46C04740
	.word	0x46C04748
	.word	0x46C04750
	.word	0x46C04758
	.word	0x46C04760
	.word	0x46C04768
	.word	0x46C04770
	.size func_080D38D4, .-func_080D38D4
