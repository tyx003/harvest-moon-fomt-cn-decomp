@ C++ runtime allocation wrappers (libagbc++), not reconstructed yet
@ our ROM : 0x08000584 - 0x0800063A  (file 0x000584 - 0x00063A)
@ these are __builtin_new / __builtin_delete family thunks;
@ kept as assembly until the exact runtime symbol names are pinned down.

	.syntax unified

@ ------------------------------------------------------------
@ sub_08000584   ours 0x08000584 (rom 0x000584)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_08000584
	.type sub_08000584, %function
sub_08000584:
	push	{lr}
	bl	sub_080005D4
	pop	{r1}
	bx	r1
	movs	r0, r0
	.size sub_08000584, .-sub_08000584

@ ------------------------------------------------------------
@ sub_08000590   ours 0x08000590 (rom 0x000590)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_08000590
	.type sub_08000590, %function
sub_08000590:
	push	{lr}
	bl	sub_08000608
	pop	{r0}
	bx	r0
	movs	r0, r0
	.size sub_08000590, .-sub_08000590

@ ------------------------------------------------------------
@ sub_0800059C   ours 0x0800059C (rom 0x00059C)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_0800059C
	.type sub_0800059C, %function
sub_0800059C:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #0
	bl	sub_080CFA7C
	cmp	r0, #0
	bne	.L080005BE
	ldr	r0, [pc, #0xc]
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080005BC
	bl	sub_080D30C4
	b	.L080005A0
	lsls	r0, r0, #0x13
	lsls	r0, r0, #0xc
	movs	r0, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	ldr	r1, [pc, #8]
	ldr	r2, [r1]
	str	r0, [r1]
	adds	r0, r2, #0
	bx	lr
	movs	r0, r0
	lsls	r0, r0, #0x13
	lsls	r0, r0, #0xc
	.size sub_0800059C, .-sub_0800059C

@ ------------------------------------------------------------
@ sub_080005D4   ours 0x080005D4 (rom 0x0005D4)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_080005D4
	.type sub_080005D4, %function
sub_080005D4:
	push	{lr}
	bl	sub_0800059C
	cmp	r0, #0
	bne	.L080005E0
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size sub_080005D4, .-sub_080005D4

@ ------------------------------------------------------------
@ sub_080005E4   ours 0x080005E4 (rom 0x0005E4)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_080005E4
	.type sub_080005E4, %function
sub_080005E4:
	push	{lr}
	bl	sub_080005D4
	pop	{r1}
	bx	r1
	movs	r0, r0
	.size sub_080005E4, .-sub_080005E4

@ ------------------------------------------------------------
@ sub_080005F0   ours 0x080005F0 (rom 0x0005F0)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_080005F0
	.type sub_080005F0, %function
sub_080005F0:
	push	{lr}
	bl	sub_0800059C
	pop	{r1}
	bx	r1
	movs	r0, r0
	.size sub_080005F0, .-sub_080005F0

@ ------------------------------------------------------------
@ sub_080005FC   ours 0x080005FC (rom 0x0005FC)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_080005FC
	.type sub_080005FC, %function
sub_080005FC:
	push	{lr}
	bl	sub_080005F0
	pop	{r1}
	bx	r1
	movs	r0, r0
	.size sub_080005FC, .-sub_080005FC

@ ------------------------------------------------------------
@ sub_08000608   ours 0x08000608 (rom 0x000608)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_08000608
	.type sub_08000608, %function
sub_08000608:
	push	{lr}
	bl	sub_080CFAE4
	pop	{r0}
	bx	r0
	movs	r0, r0
	.size sub_08000608, .-sub_08000608

@ ------------------------------------------------------------
@ sub_08000614   ours 0x08000614 (rom 0x000614)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_08000614
	.type sub_08000614, %function
sub_08000614:
	push	{lr}
	bl	sub_08000608
	pop	{r0}
	bx	r0
	movs	r0, r0
	.size sub_08000614, .-sub_08000614

@ ------------------------------------------------------------
@ sub_08000620   ours 0x08000620 (rom 0x000620)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_08000620
	.type sub_08000620, %function
sub_08000620:
	push	{lr}
	bl	sub_080CFAE4
	pop	{r0}
	bx	r0
	movs	r0, r0
	.size sub_08000620, .-sub_08000620

@ ------------------------------------------------------------
@ sub_0800062C   ours 0x0800062C (rom 0x00062C)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_0800062C
	.type sub_0800062C, %function
sub_0800062C:
	push	{lr}
	bl	sub_08000620
	pop	{r0}
	bx	r0
	movs	r0, r0
	.size sub_0800062C, .-sub_0800062C

@ ------------------------------------------------------------
@ sub_08000638   ours 0x08000638 (rom 0x000638)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global sub_08000638
	.type sub_08000638, %function
sub_08000638:
	bx	lr
	movs	r0, r0
	.size sub_08000638, .-sub_08000638
