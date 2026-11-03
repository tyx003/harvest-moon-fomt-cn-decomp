@ reconstruction of interrupt.s
@ functions: 16   rom range: 0x0004C4 - 0x000636
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_080004C4   stan 0x080004C4   ours 0x080004C4 (rom 0x0004C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080004C4
	.type func_080004C4, %function
func_080004C4:
	push	{r4, lr}
	ldr	r0, [pc, #0x20]
	bl	func_08000528
	ldr	r1, [pc, #0x1c]
	ldr	r0, [pc, #0x20]
	str	r0, [r1]
	movs	r4, #0
.L080004D4:
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080D100C
	adds	r4, #1
	cmp	r4, #0xd
	bls	.L080004D4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.word	0x03007FFC
	.word	0x03000958
	.size func_080004C4, .-func_080004C4

@ ============================================================
@ func_080004F4   stan 0x080004F4   ours 0x080004F4 (rom 0x0004F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080004F4
	.type func_080004F4, %function
func_080004F4:
	push	{lr}
	lsls	r0, r0, #0x10
	ldr	r1, [pc, #0xc]
	bl	sub_080D30C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	pop	{r1}
	bx	r1
	.word	0x03000A1C
	.size func_080004F4, .-func_080004F4

@ ============================================================
@ func_0800050C   stan 0x0800050C   ours 0x0800050C (rom 0x00050C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0800050C
	.type func_0800050C, %function
func_0800050C:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r1, [pc, #0x10]
	strh	r0, [r1]
	bl	func_080004F4
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	pop	{r1}
	bx	r1
	.word	0x04000202
	.size func_0800050C, .-func_0800050C

@ ============================================================
@ func_08000528   stan 0x08000528   ours 0x08000528 (rom 0x000528)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000528
	.type func_08000528, %function
func_08000528:
	push	{lr}
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r1, [pc, #0xc]
	bl	sub_080D30C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	pop	{r1}
	bx	r1
	.word	0x03000A1C
	.size func_08000528, .-func_08000528

@ ============================================================
@ func_08000540   stan 0x08000540   ours 0x08000540 (rom 0x000540)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000540
	.type func_08000540, %function
func_08000540:
	push	{lr}
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	bl	func_080D101C
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	pop	{r1}
	bx	r1
	.size func_08000540, .-func_08000540

@ ============================================================
@ sub_08000554   no stan match   ours 0x08000554 (rom 0x000554)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08000554
	.type sub_08000554, %function
sub_08000554:
	push	{lr}
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #0
	bl	sub_080D2F0C
	pop	{r0}
	bx	r0
	.size sub_08000554, .-sub_08000554

@ ============================================================
@ func_08000568   stan 0x08000568   ours 0x08000568 (rom 0x000568)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08000568
	.type func_08000568, %function
func_08000568:
	push	{lr}
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #1
	bl	sub_080D2F0C
	pop	{r0}
	bx	r0
	.word	0x47701C08
	.word	0x47701C08
	.size func_08000568, .-func_08000568

@ ============================================================
@ sub_08000584   no stan match   ours 0x08000584 (rom 0x000584)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08000584
	.type sub_08000584, %function
sub_08000584:
	push	{lr}
	bl	sub_080005D4
	pop	{r1}
	bx	r1
	.size sub_08000584, .-sub_08000584

@ ============================================================
@ sub_08000590   no stan match   ours 0x08000590 (rom 0x000590)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08000590
	.type sub_08000590, %function
sub_08000590:
	push	{lr}
	bl	sub_08000608
	pop	{r0}
	bx	r0
	.size sub_08000590, .-sub_08000590

@ ============================================================
@ sub_0800059C   no stan match   ours 0x0800059C (rom 0x00059C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800059C
	.type sub_0800059C, %function
sub_0800059C:
	push	{r4, lr}
	adds	r4, r0, #0
.L080005A0:
	adds	r0, r4, #0
	bl	malloc
	cmp	r0, #0
	bne	.L080005BE
	ldr	r0, [pc, #0xc]
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080005BC
	bl	sub_080D30C4
	b	.L080005A0
	.word	0x030004C0
.L080005BC:
	movs	r0, #0
.L080005BE:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x680A4902
	.word	0x1C106008
	.word	0x00004770
	.word	0x030004C0
	.word	0xF7FFB500
	.word	0x2800FFE1
	.word	0x2000D100
	.word	0x4708BC02
	.word	0xF7FFB500
	.word	0xBC02FFF5
	.word	0x00004708
	.size sub_0800059C, .-sub_0800059C

@ ============================================================
@ sub_080005F0   no stan match   ours 0x080005F0 (rom 0x0005F0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080005F0
	.type sub_080005F0, %function
sub_080005F0:
	push	{lr}
	bl	sub_0800059C
	pop	{r1}
	bx	r1
	.size sub_080005F0, .-sub_080005F0

@ ============================================================
@ sub_080005FC   no stan match   ours 0x080005FC (rom 0x0005FC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080005FC
	.type sub_080005FC, %function
sub_080005FC:
	push	{lr}
	bl	sub_080005F0
	pop	{r1}
	bx	r1
	.size sub_080005FC, .-sub_080005FC

@ ============================================================
@ sub_08000608   no stan match   ours 0x08000608 (rom 0x000608)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08000608
	.type sub_08000608, %function
sub_08000608:
	push	{lr}
	bl	free
	pop	{r0}
	bx	r0
	.size sub_08000608, .-sub_08000608

@ ============================================================
@ sub_08000614   no stan match   ours 0x08000614 (rom 0x000614)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08000614
	.type sub_08000614, %function
sub_08000614:
	push	{lr}
	bl	sub_08000608
	pop	{r0}
	bx	r0
	.size sub_08000614, .-sub_08000614

@ ============================================================
@ sub_08000620   no stan match   ours 0x08000620 (rom 0x000620)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08000620
	.type sub_08000620, %function
sub_08000620:
	push	{lr}
	bl	free
	pop	{r0}
	bx	r0
	.size sub_08000620, .-sub_08000620

@ ============================================================
@ sub_0800062C   no stan match   ours 0x0800062C (rom 0x00062C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0800062C
	.type sub_0800062C, %function
sub_0800062C:
	push	{lr}
	bl	sub_08000620
	pop	{r0}
	bx	r0
	.word	0x00004770
	.word	0x00004770
	.size sub_0800062C, .-sub_0800062C
