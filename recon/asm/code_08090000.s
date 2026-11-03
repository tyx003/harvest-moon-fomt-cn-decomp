@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08090000 - 0x080A0000
@  file offset: 0x090000 - 0x0A0000
@  functions : 280
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_0809040C  @ ROM 0x09040C  (142 bytes, 63 ins)  [Stan: func_080908CC @ 080908CC]
@   refs: 0x08118CCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809040C
	.type func_0809040C, %function
func_0809040C:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r5, r1, #0
	mov	r0, sp
	bl	func_080CA480
	cmp	r5, #0
	bne	.L08090426
	ldr	r0, [r6, #0x78]
	bl	func_080CAB0C
	b	.L08090454
.L08090426:
	cmp	r5, #8
	bgt	.L08090440
	ldr	r4, [r6, #0x78]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	b	.L08090454
.L08090440:
	ldr	r4, [r6, #0x7c]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
.L08090454:
	mov	r1, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L08090468
	ldr	r0, [sp, #8]
	cmp	r0, #0
	bne	.L0809046A
.L08090468:
	movs	r1, #1
.L0809046A:
	cmp	r1, #0
	bne	.L08090492
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x28]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r6, r0
	movs	r0, #1
	str	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
.L08090492:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x08118CCC
	.size func_0809040C, .-func_0809040C

@ ------------------------------------------------------------
@ func_080904A0  @ ROM 0x0904A0  (1268 bytes, 531 ins)  [Stan: func_08090960 @ 08090960]
@   refs: 0x080E4E68, 0x080E4FC0, 0x080FFAC4, 0x080FFACC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080904A0
	.type func_080904A0, %function
func_080904A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080CDAA4
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	bl	func_0800F5D8
	mov	r8, r0
	movs	r0, #0xa7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x224]
	str	r0, [sp]
	add	r4, sp, #4
	movs	r0, #1
	strb	r0, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r3, r8
	bl	func_080CA7D4
	adds	r6, r7, #0
	adds	r6, #0x78
	adds	r5, r0, #0
	ldr	r1, [r7, #0x78]
	mov	sb, r4
	cmp	r5, r1
	beq	.L08090518
	cmp	r1, #0
	beq	.L08090518
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08090518:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0808E90C
	movs	r0, #0xcb
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x1c8]
	str	r0, [sp]
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r3, #8
	bl	func_080CB96C
	adds	r5, r7, #0
	adds	r5, #0x7c
	adds	r4, r0, #0
	ldr	r1, [r7, #0x7c]
	cmp	r4, r1
	beq	.L08090578
	cmp	r1, #0
	beq	.L08090578
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08090578:
	str	r4, [r5]
	ldr	r0, [r7, #0x7c]
	bl	func_080CBB20
	movs	r0, #0xc8
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_080CDB0C
	adds	r4, r7, #0
	adds	r4, #0x94
	adds	r5, r0, #0
	ldr	r0, [r4]
	str	r4, [sp, #0x10]
	cmp	r5, r0
	beq	.L080905A4
	cmp	r0, #0
	beq	.L080905A4
	movs	r1, #3
	bl	func_080CDBEC
.L080905A4:
	str	r5, [r4]
	ldr	r1, [sp, #0x10]
	ldr	r0, [r1]
	adds	r0, #0xbc
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_0808E9DC
	ldr	r2, [sp, #0x10]
	ldr	r0, [r2]
	bl	func_080CDDA8
	movs	r0, #0x8c
	bl	func_080005D4
	adds	r1, r7, #0
	movs	r2, #1
	bl	func_080CD1C0
	movs	r1, #0x8c
	adds	r1, r1, r7
	mov	r8, r1
	mov	sb, r0
	ldr	r5, [r1]
	mov	r6, r8
	cmp	sb, r5
	beq	.L0809060E
	cmp	r5, #0
	beq	.L0809060E
	ldr	r0, [pc, #0x130]
	str	r0, [r5, #0x24]
	adds	r4, r5, #0
	adds	r4, #0x1c
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	func_08000608
.L0809060E:
	mov	r2, sb
	mov	r0, r8
	str	r2, [r0]
	movs	r0, #0x88
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_080CE410
	movs	r1, #0x90
	adds	r1, r1, r7
	mov	r8, r1
	mov	sl, r0
	ldr	r5, [r1]
	mov	sb, r8
	cmp	sl, r5
	beq	.L08090664
	cmp	r5, #0
	beq	.L08090664
	adds	r4, r5, #0
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xb4]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L08090664:
	mov	r2, sl
	mov	r0, r8
	str	r2, [r0]
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808EAA8
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #8
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x78]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0xc]
	ldr	r1, [pc, #0x6c]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0xc]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r1, #0
	mov	r8, r1
.L080906CA:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080CDAD4
	ldr	r3, [sp, #0xc]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L080906CA
	mov	r2, r8
	cmp	r2, #0
	beq	.L080906F0
	b	.L08090978
.L080906F0:
	ldr	r0, [r6]
	ldr	r5, [r0, #4]
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r4, r7, r0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0809071C
	cmp	r0, #1
	bne	.L08090706
	b	.L0809095E
.L08090706:
	b	.L080906CA
	.word	0x080FFAC4
	.word	0x080FFACC
	.word	0x080E4E68
	.word	0x080E4FC0
	.word	0x00000889
.L0809071C:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L08090744
	ldr	r0, [r6]
	ldr	r0, [r0, #4]
	cmp	r0, #9
	ble	.L0809073C
	cmp	r0, #0xd
	bgt	.L0809073C
	adds	r0, r7, #0
	bl	func_0808EA8C
.L0809073C:
	ldr	r0, [r6]
	bl	func_080CD254
	b	.L080907C2
.L08090744:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L08090768
	ldr	r0, [r6]
	ldr	r0, [r0, #4]
	cmp	r0, #0xd
	ble	.L08090760
	adds	r0, r7, #0
	bl	func_0808EA70
.L08090760:
	ldr	r0, [r6]
	bl	func_080CD318
	b	.L080907C2
.L08090768:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809077E
	ldr	r0, [r6]
	bl	func_080CD4E0
	b	.L080907C2
.L0809077E:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L08090794
	ldr	r0, [r6]
	bl	func_080CD410
	b	.L080907C2
.L08090794:
	movs	r4, #0
	adds	r0, r7, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L080907B6
	adds	r0, r7, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	beq	.L080907B8
.L080907B6:
	movs	r4, #1
.L080907B8:
	cmp	r4, #0
	beq	.L080907CE
	ldr	r0, [r6]
	bl	func_080CD58C
.L080907C2:
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xcb
	bl	func_08008B74
	b	.L0809094C
.L080907CE:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080908DA
	mov	r1, sb
	ldr	r3, [r1]
	adds	r0, r3, #0
	adds	r0, #0x84
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0809080C
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	cmp	r1, #8
	bgt	.L080907FC
	adds	r0, r3, #0
	movs	r2, #0
	bl	func_080CE494
	b	.L0809094C
.L080907FC:
	ldr	r2, [sp, #0x10]
	ldr	r0, [r2]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r3, #0
	bl	func_080CE494
	b	.L0809094C
.L0809080C:
	ldr	r0, [r6]
	ldr	r4, [r0, #4]
	adds	r0, r3, #0
	bl	func_080CE860
	cmp	r4, r0
	bne	.L08090896
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_080CE860
	cmp	r0, #9
	ble	.L08090872
	ldr	r2, [sp, #0x10]
	ldr	r0, [r2]
	adds	r0, #0xbc
	ldr	r4, [r0]
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L08090872
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CE860
	adds	r1, r0, #0
	ldr	r0, [r6]
	ldr	r2, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808F2C4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080908CE
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808EAA8
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xc5
	bl	func_08008B74
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_080CE4E0
	b	.L0809094C
.L08090872:
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CE860
	adds	r4, r0, #0
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0808EBC0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080908B0
	b	.L080908CE
.L08090896:
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_080CE860
	adds	r1, r0, #0
	ldr	r0, [r6]
	ldr	r2, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808F2C4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080908CE
.L080908B0:
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808EAA8
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xc5
	bl	func_08008B74
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CE4E0
	b	.L0809094C
.L080908CE:
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L0809094C
.L080908DA:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L08090934
	mov	r0, sb
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0x84
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080908FE
	adds	r0, r1, #0
	bl	func_080CE4E0
	b	.L0809094C
.L080908FE:
	ldr	r2, [sp, #0xc]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0809094C
	movs	r1, #1
	mov	r8, r1
	adds	r0, r2, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x1c]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0xc]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	b	.L0809094C
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L08090934:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809094C
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0809040C
.L0809094C:
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	cmp	r5, r1
	bne	.L08090956
	b	.L080906CA
.L08090956:
	adds	r0, r7, #0
	bl	func_0808EAA8
	b	.L080906CA
.L0809095E:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L0809096A
	b	.L080906CA
.L0809096A:
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	func_0808EAA8
	mov	r2, r8
	str	r2, [r4]
	b	.L080906CA
.L08090978:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080904A0, .-func_080904A0

@ ------------------------------------------------------------
@ func_08090994  @ ROM 0x090994  (44 bytes, 20 ins)  [Stan: func_08090E54 @ 08090E54]
@   refs: 0x080E71DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090994
	.type func_08090994, %function
func_08090994:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0x86
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0808E8A4
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E71DC
	.size func_08090994, .-func_08090994

@ ------------------------------------------------------------
@ func_080909C4  @ ROM 0x0909C4  (60 bytes, 27 ins)  [Stan: func_08090E84 @ 08090E84]
@   refs: 0x080E71DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080909C4
	.type func_080909C4, %function
func_080909C4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080909E0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080909E0:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080909F2
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080909F2:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E71DC
	.size func_080909C4, .-func_080909C4

@ ------------------------------------------------------------
@ func_08090A04  @ ROM 0x090A04  (28 bytes, 13 ins)  [Stan: func_08090EC4 @ 08090EC4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090A04
	.type func_08090A04, %function
func_08090A04:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_080904A0
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08090A04, .-func_08090A04

@ ------------------------------------------------------------
@ func_08090A20  @ ROM 0x090A20  (112 bytes, 55 ins)  [Stan: func_08090EE0 @ 08090EE0]
@   refs: 0x080E71EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090A20
	.type func_08090A20, %function
func_08090A20:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r1, r2, #0
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	bl	func_080CD9AC
	ldr	r0, [pc, #0x5c]
	str	r0, [r6, #4]
	adds	r0, r6, #0
	adds	r0, #0x98
	movs	r3, #0
	strb	r3, [r0]
	adds	r2, r6, #0
	adds	r2, #0xfc
	ldr	r1, [r6, #8]
	ldr	r7, [pc, #0x50]
	adds	r0, r1, r7
	str	r0, [r2]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r2, r6, r0
	subs	r7, #8
	adds	r0, r1, r7
	str	r0, [r2]
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r6, r2
	adds	r7, #0xc
	adds	r1, r1, r7
	str	r1, [r0]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r6, r1
	str	r3, [r0]
	adds	r2, #8
	adds	r0, r6, r2
	str	r3, [r0]
	movs	r7, #0x88
	lsls	r7, r7, #1
	adds	r1, r6, r7
	ldr	r0, [r5]
	str	r3, [r5]
	str	r0, [r1]
	movs	r1, #0x8a
	lsls	r1, r1, #1
	adds	r0, r6, r1
	strb	r4, [r0]
	adds	r2, #0xc
	adds	r0, r6, r2
	strb	r3, [r0]
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E71EC
	.word	0x00001C34
	.size func_08090A20, .-func_08090A20

@ ------------------------------------------------------------
@ func_08090A98  @ ROM 0x090A98  (108 bytes, 47 ins)  [Stan: func_08090F58 @ 08090F58]
@   refs: 0x080E4E68, 0x080E71EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090A98
	.type func_08090A98, %function
func_08090A98:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x64]
	str	r0, [r6, #4]
	movs	r1, #0x88
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L08090ABA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08090ABA:
	movs	r1, #0x86
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r5, [r0]
	cmp	r5, #0
	beq	.L08090AF6
	adds	r4, r5, #0
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L08090AF6:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080E2CA4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E71EC
	.word	0x080E4E68
	.size func_08090A98, .-func_08090A98

@ ------------------------------------------------------------
@ func_08090B0C  @ ROM 0x090B0C  (190 bytes, 81 ins)  [Stan: func_08090FCC @ 08090FCC]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090B0C
	.type func_08090B0C, %function
func_08090B0C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r7, r1, #0
	movs	r5, #0
	cmp	r7, #0
	beq	.L08090B7A
.L08090B1A:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r0, [r0]
	adds	r1, r5, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090B74
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r4, #8]
	ldr	r2, [pc, #0x80]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DB40
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	add	r0, sp, #4
	bl	func_0800DC28
	ldr	r1, [r4, #0x78]
	str	r0, [sp]
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldr	r2, [pc, #0x60]
	adds	r3, r6, #0
	bl	func_080CAB14
.L08090B74:
	adds	r5, #1
	cmp	r5, r7
	blo	.L08090B1A
.L08090B7A:
	adds	r7, r4, #0
	adds	r7, #0xfc
	ldr	r0, [r7]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090BC2
	ldr	r0, [r7]
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r4, #8]
	ldr	r2, [pc, #0x34]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #9
	strb	r1, [r0]
	bl	func_0800DB40
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	ldr	r4, [r4, #0x78]
	ldr	r5, [pc, #0x20]
	ldr	r0, [r7]
	bl	func_0800DC28
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB300
.L08090BC2:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001BD8
	.word	0x083ED9FC
	.size func_08090B0C, .-func_08090B0C

@ ------------------------------------------------------------
@ func_08090BD4  @ ROM 0x090BD4  (488 bytes, 83 ins)  [Stan: func_08091094 @ 08091094]
@   refs: 0x08090C90, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090BD4
	.type func_08090BD4, %function
func_08090BD4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r7, r1, #0
	movs	r6, #0
	cmp	r6, r7
	bhs	.L08090C5E
.L08090BE2:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r1, r6, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090C58
	movs	r4, #0
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L08090C12
	cmp	r0, #1
	beq	.L08090C24
	b	.L08090C38
.L08090C12:
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DCC0
	b	.L08090C34
.L08090C24:
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	func_0800DF64
.L08090C34:
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
.L08090C38:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08090C48
	movs	r4, #0xb0
	lsls	r4, r4, #1
.L08090C48:
	ldr	r0, [r5, #0x7c]
	movs	r1, #1
	str	r1, [sp]
	adds	r1, r6, #0
	ldr	r2, [pc, #0x34]
	adds	r3, r4, #0
	bl	func_080CBF38
.L08090C58:
	adds	r6, #1
	cmp	r6, r7
	blo	.L08090BE2
.L08090C5E:
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r5, r2
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08090C72
	b	.L08090DB4
.L08090C72:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L08090C7E
	b	.L08090DB4
.L08090C7E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x083ED9FC
	.word	0x08090C90
	.word	0x08090CA8
	.word	0x08090CE4
	.word	0x08090D24
	.word	0x08090D58
	.word	0x08090DA8
	.word	0x08090DB4
	.word	0x00402080
	.word	0x6821182C
	.word	0xF77EA801
	.word	0xA801FA9B
	.word	0xF802F77D
	.word	0x0C060400
	.word	0xA8016821
	.word	0xFAD6F77E
	.word	0xF77EA801
	.word	0x0600FA17
	.word	0xD0012800
	.word	0x007626B0
	.word	0x49016FE8
	.word	0xE05A1C32
	.word	0x083ED9FC
	.word	0x00492180
	.word	0x6820186C
	.word	0xFAA4F77E
	.word	0x46681C01
	.word	0x7001300D
	.word	0xF934F77D
	.word	0x0C060400
	.word	0xA8016821
	.word	0xFAB6F77E
	.word	0xF77EA801
	.word	0x0600F9F7
	.word	0xD0012800
	.word	0x007626B0
	.word	0x49016FE8
	.word	0xE03A1C32
	.word	0x083ED9FC
	.word	0x4A0568A8
	.word	0xF00A1880
	.word	0x2800FC1F
	.word	0x6FE8D10A
	.word	0x4A034902
	.word	0x0000E02D
	.word	0x00001C70
	.word	0x08311B84
	.word	0x000003DA
	.word	0x49026FE8
	.word	0x009222DD
	.word	0x0000E021
	.word	0x08311B84
	.word	0x00492180
	.word	0x68001868
	.word	0xFAE0F77E
	.word	0x68A81C01
	.word	0x00D22282
	.word	0xF77B1880
	.word	0x2800FD81
	.word	0xF00AD01E
	.word	0x2800FCB5
	.word	0x6FE8D108
	.word	0x4A024901
	.word	0x0000E007
	.word	0x08311B84
	.word	0x0000073D
	.word	0x49036FE8
	.word	0x23014A03
	.word	0xFC66F03B
	.word	0x0000E00A
	.word	0x08311B84
	.word	0x00000734
	.word	0x49046FE8
	.word	0x23012235
	.word	0xFC5AF03B
.L08090DB4:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_08090BD4, .-func_08090BD4

@ ------------------------------------------------------------
@ func_08090DC0  @ ROM 0x090DC0  (300 bytes, 132 ins)  [Stan: func_08091280 @ 08091280]
@   refs: 0x080FFAE0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090DC0
	.type func_08090DC0, %function
func_08090DC0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r0, #0
	mov	r8, r0
	adds	r5, r6, #0
	adds	r5, #0x98
	mov	r1, r8
	strb	r1, [r5]
	cmp	r7, #0
	beq	.L08090E0E
	cmp	r7, #9
	beq	.L08090E34
	cmp	r7, #8
	bgt	.L08090E82
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r0, r0, r6
	mov	sb, r0
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090EBA
	b	.L08090E52
.L08090E0E:
	adds	r4, r6, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090EBA
	ldr	r0, [r4]
	bl	func_0800DBF0
	add	r2, sp, #8
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #1
	bl	func_080CE86C
	b	.L08090EB8
.L08090E34:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r4, r6, r1
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090EBA
	ldr	r2, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CEF10
	b	.L08090EB8
.L08090E52:
	adds	r5, r6, #0
	adds	r5, #0x98
	mov	r0, sb
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DBF0
	mov	r2, sp
	adds	r2, #9
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #0
	bl	func_080CE86C
	b	.L08090EB8
.L08090E82:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08090EBA
	ldr	r2, [sp]
	str	r2, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CF2BC
.L08090EB8:
	mov	r8, r0
.L08090EBA:
	mov	r0, r8
	cmp	r0, #0
	beq	.L08090ED0
	adds	r0, r6, #0
	adds	r0, #0x80
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	b	.L08090EDE
.L08090ED0:
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
.L08090EDE:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FFAE0
	.size func_08090DC0, .-func_08090DC0

@ ------------------------------------------------------------
@ func_08090EF0  @ ROM 0x090EF0  (42 bytes, 19 ins)  [Stan: func_080913B0 @ 080913B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090EF0
	.type func_08090EF0, %function
func_08090EF0:
	push	{lr}
	sub	sp, #4
	mov	r0, sp
	strb	r1, [r0]
	bl	func_0800DB10
	cmp	r0, #0x2f
	bgt	.L08090F12
	mov	r0, sp
	bl	func_0800DB10
	movs	r1, #7
	ands	r1, r0
	cmp	r1, #5
	bne	.L08090F12
	movs	r0, #1
	b	.L08090F14
.L08090F12:
	movs	r0, #0
.L08090F14:
	add	sp, #4
	pop	{r1}
	bx	r1
	.size func_08090EF0, .-func_08090EF0

@ ------------------------------------------------------------
@ func_08090F1C  @ ROM 0x090F1C  (68 bytes, 29 ins)  [Stan: func_080913DC @ 080913DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090F1C
	.type func_08090F1C, %function
func_08090F1C:
	push	{lr}
	sub	sp, #4
	mov	r0, sp
	strb	r1, [r0]
	bl	func_0800DF34
	cmp	r0, #0x12
	beq	.L08090F54
	mov	r0, sp
	bl	func_0800DF34
	cmp	r0, #0x13
	beq	.L08090F54
	mov	r0, sp
	bl	func_0800DF34
	cmp	r0, #0x14
	beq	.L08090F54
	mov	r0, sp
	bl	func_0800DF34
	cmp	r0, #0x15
	beq	.L08090F54
	mov	r0, sp
	bl	func_0800DF34
	cmp	r0, #0x1c
	bne	.L08090F58
.L08090F54:
	movs	r0, #1
	b	.L08090F5A
.L08090F58:
	movs	r0, #0
.L08090F5A:
	add	sp, #4
	pop	{r1}
	bx	r1
	.size func_08090F1C, .-func_08090F1C

@ ------------------------------------------------------------
@ func_08090F60  @ ROM 0x090F60  (128 bytes, 31 ins)  [Stan: func_08091420 @ 08091420]
@   refs: 0x08090F84
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090F60
	.type func_08090F60, %function
func_08090F60:
	push	{r4, r5, lr}
	adds	r4, r1, #0
	movs	r0, #7
	ands	r4, r0
	movs	r3, #0
	movs	r5, #0
	adds	r0, r2, #0
	subs	r0, #0x12
	cmp	r0, #0xa
	bhi	.L08090FC2
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08090F84
	.word	0x08090FB0
	.word	0x08090FB4
	.word	0x08090FB8
	.word	0x08090FBC
	.word	0x08090FC2
	.word	0x08090FC2
	.word	0x08090FC2
	.word	0x08090FC2
	.word	0x08090FC2
	.word	0x08090FC2
	.word	0x08090FC0
	.word	0xE0062301
	.word	0xE0042302
	.word	0xE0022303
	.word	0xE0002304
	.byte	0x07
	.byte	0x23
.L08090FC2:
	cmp	r4, r3
	bne	.L08090FCA
	movs	r5, #1
	b	.L08090FD8
.L08090FCA:
	cmp	r4, r3
	bls	.L08090FD2
	movs	r5, #2
	b	.L08090FD8
.L08090FD2:
	cmp	r4, r3
	bhs	.L08090FD8
	movs	r5, #3
.L08090FD8:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08090F60, .-func_08090F60

@ ------------------------------------------------------------
@ func_08090FE0  @ ROM 0x090FE0  (138 bytes, 36 ins)  [Stan: func_080914A0 @ 080914A0]
@   refs: 0x08091004
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08090FE0
	.type func_08090FE0, %function
func_08090FE0:
	push	{r4, r5, lr}
	adds	r3, r1, #0
	movs	r0, #7
	ands	r3, r0
	movs	r4, #0
	movs	r5, #0
	adds	r0, r2, #0
	subs	r0, #0x12
	cmp	r0, #0xa
	bhi	.L08091042
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08091004
	.word	0x08091030
	.word	0x08091034
	.word	0x08091038
	.word	0x0809103C
	.word	0x08091042
	.word	0x08091042
	.word	0x08091042
	.word	0x08091042
	.word	0x08091042
	.word	0x08091042
	.word	0x08091040
	.word	0xE0062401
	.word	0xE0042402
	.word	0xE0022403
	.word	0xE0002404
	.byte	0x07
	.byte	0x24
.L08091042:
	cmp	r3, r4
	bne	.L0809104A
	movs	r5, #0
	b	.L08091062
.L0809104A:
	cmp	r3, r4
	bls	.L08091052
	movs	r5, #1
	b	.L08091062
.L08091052:
	cmp	r3, r4
	bhs	.L08091062
	subs	r5, r4, r3
	cmp	r3, #6
	bne	.L08091062
	cmp	r4, #7
	bne	.L08091062
	movs	r5, #2
.L08091062:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08090FE0, .-func_08090FE0

@ ------------------------------------------------------------
@ func_0809106C  @ ROM 0x09106C  (772 bytes, 322 ins)  [Stan: func_0809152C @ 0809152C]
@   refs: 0x08091374, 0x080E4E68, 0x080E4FC0, 0x080E5254, 0x080FFAE4, 0x080FFAEC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809106C
	.type func_0809106C, %function
func_0809106C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	str	r0, [sp, #0x40]
	adds	r7, r1, #0
	adds	r0, r7, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080CDAA4
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	bl	func_0800F5D8
	mov	r8, r0
	movs	r0, #0xa7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x270]
	str	r0, [sp]
	add	r4, sp, #4
	movs	r0, #1
	strb	r0, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r3, r8
	bl	func_080CA7D4
	adds	r6, r7, #0
	adds	r6, #0x78
	adds	r5, r0, #0
	ldr	r1, [r7, #0x78]
	mov	sb, r4
	cmp	r5, r1
	beq	.L080910E8
	cmp	r1, #0
	beq	.L080910E8
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080910E8:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08090B0C
	movs	r0, #0xcb
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x214]
	str	r0, [sp]
	movs	r0, #1
	mov	r1, sb
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r3, r8
	bl	func_080CB96C
	adds	r5, r7, #0
	adds	r5, #0x7c
	adds	r4, r0, #0
	ldr	r1, [r7, #0x7c]
	cmp	r4, r1
	beq	.L08091148
	cmp	r1, #0
	beq	.L08091148
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08091148:
	str	r4, [r5]
	ldr	r0, [r7, #0x7c]
	bl	func_080CBB20
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08090BD4
	movs	r0, #0x8c
	bl	func_080005D4
	adds	r1, r7, #0
	movs	r2, #1
	bl	func_080CD1C0
	adds	r6, r7, #0
	adds	r6, #0x8c
	mov	r8, r0
	ldr	r5, [r6]
	str	r6, [sp, #0x60]
	cmp	r8, r5
	beq	.L080911A8
	cmp	r5, #0
	beq	.L080911A8
	ldr	r0, [pc, #0x1b0]
	str	r0, [r5, #0x24]
	adds	r4, r5, #0
	adds	r4, #0x1c
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	func_08000608
.L080911A8:
	mov	r0, r8
	str	r0, [r6]
	movs	r0, #0x88
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_080CE410
	adds	r6, r7, #0
	adds	r6, #0x90
	mov	r8, r0
	ldr	r5, [r6]
	str	r6, [sp, #0x64]
	cmp	r8, r5
	beq	.L080911FA
	cmp	r5, #0
	beq	.L080911FA
	adds	r4, r5, #0
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x138]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L080911FA:
	mov	r1, r8
	str	r1, [r6]
	movs	r0, #0x88
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_080CE410
	movs	r2, #0x86
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	r8, r2
	adds	r6, r0, #0
	ldr	r5, [r2]
	cmp	r6, r5
	beq	.L0809124E
	cmp	r5, #0
	beq	.L0809124E
	adds	r4, r5, #0
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xe4]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L0809124E:
	mov	r0, r8
	str	r6, [r0]
	ldr	r1, [sp, #0x60]
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_08090DC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0x10
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0xa8]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0x14]
	ldr	r1, [pc, #0x9c]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0x14]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r2, #0
	str	r2, [sp, #0x44]
	movs	r0, #0
	str	r0, [sp, #0x48]
	movs	r1, #0x51
	str	r1, [sp, #0x4c]
	movs	r2, #0x5f
	str	r2, [sp, #0x50]
	str	r0, [sp, #0x54]
	movs	r1, #0
	str	r1, [sp, #0x58]
	movs	r2, #0
	str	r2, [sp, #0x5c]
.L080912CA:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080CDAD4
	ldr	r0, [sp, #0x14]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r5, r0, #0x1f
	cmp	r5, #0
	bne	.L080912CA
	ldr	r0, [sp, #0x5c]
	cmp	r0, #0
	beq	.L0809133C
	movs	r0, #0x20
	bl	func_080005D4
	movs	r2, #0x88
	lsls	r2, r2, #1
	adds	r1, r7, r2
	ldr	r3, [r1]
	str	r5, [r1]
	adds	r2, #4
	adds	r1, r7, r2
	ldrb	r4, [r1]
	ldr	r2, [r7, #8]
	ldr	r1, [pc, #0x2c]
	str	r1, [r0]
	str	r5, [sp, #0x1c]
	str	r3, [r0, #4]
	str	r2, [r0, #8]
	movs	r1, #0x51
	str	r1, [r0, #0xc]
	movs	r1, #0x5f
	str	r1, [r0, #0x10]
	str	r5, [r0, #0x14]
	str	r5, [r0, #0x18]
	bl	func_08091FC0
	movs	r0, r0
	.word	0x080FFAE4
	.word	0x080FFAEC
	.word	0x080E4E68
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x080E5254
.L0809133C:
	ldr	r2, [sp, #0x60]
	ldr	r0, [r2]
	ldr	r0, [r0, #4]
	mov	sb, r0
	ldr	r1, [sp, #0x64]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.L08091358
	movs	r2, #0x86
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldr	r0, [r0]
	bl	func_080CE4F8
.L08091358:
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #7
	bhi	.L080912CA
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08091374
	.word	0x08091394
	.word	0x08091A40
	.word	0x08091B94
	.word	0x08091E1E
	.word	0x08091E64
	.word	0x08091F50
	.word	0x08091F80
	.word	0x08091FE0
	.word	0xF7771C38
	.word	0x2140FAA1
	.word	0x28004008
	.word	0x9A18D004
	.word	0xF03B6810
	.word	0xE03BFF55
	.word	0xF7771C38
	.word	0x2180FA95
	.word	0x28004008
	.word	0x9918D004
	.word	0xF03B6808
	.word	0xE02FFFAB
	.word	0xF7771C38
	.word	0x2110FA89
	.word	0x28004008
	.word	0x9A18D004
	.word	0xF03C6810
	.word	0xE023F883
	.word	0xF7771C38
	.word	0x2120FA7D
	.word	0x28004008
	.word	0x9918D004
	.word	0xF03C6808
	.word	0xE017F80F
	.word	0x1C382400
	.word	0xFA70F777
	.word	0x21010A00
	.word	0x29004001
	.word	0x1C38D107
	.word	0xFA68F777
	.word	0x21020A00
	.word	0x29004001
	.word	0x2401D000
	.word	0xD0092C00
	.word	0x68109A18
	.word	0xF8B4F03C
	.word	0x300C1C38
	.word	0xF77721CB
	.word	0xE2FBFBA3
	.word	0xF7771C38
	.word	0x2101FA4F
	.word	0x28004008
	.word	0xE2C3D100
	.word	0x68019819
	.word	0x30841C08
	.word	0x28007800
	.word	0xE1A7D000
	.word	0x68089918
	.word	0x29086841
	.word	0x2501DD3A
	.word	0xD10B2909
	.word	0x00522280
	.word	0x680018B8
	.word	0xFE82F77D
	.word	0x0E000600
	.word	0x43014241
	.word	0xE0110FCD
	.word	0x00522282
	.word	0x680418B8
	.word	0x22001C38
	.word	0xFA86F03C
	.word	0x1C201C01
	.word	0xFC16F77E
	.word	0xFDDCF77D
	.word	0x28000600
	.word	0x2500D100
	.word	0xD0002D00
	.word	0x1C3CE2C2
	.word	0x49093480
	.word	0xF7BF1C20
	.word	0x1C20FB35
	.word	0xF7BF21A8
	.word	0x1C38FB93
	.word	0x21C7300C
	.word	0xFB5AF777
	.word	0x00402084
	.word	0x20051839
	.word	0x0000E2AD
	.word	0x080FFAF4
	.word	0xD0002900
	.word	0x1C3DE094
	.word	0x682835FC
	.word	0xFB9AF77C
	.word	0x28000600
	.word	0xE29FD000
	.word	0xF77C6828
	.word	0x1C01FB81
	.word	0x7001A80D
	.word	0xFB0CF77C
	.word	0xDC6B282F
	.word	0xF77C6828
	.word	0x1C01FB77
	.word	0xF7FF1C38
	.word	0x0600FCF3
	.word	0xD0152800
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xFAFEF7BF
	.word	0x21AA1C20
	.word	0xFB5CF7BF
	.word	0x300C1C38
	.word	0xF77721C7
	.word	0x2284FB23
	.word	0x18B90052
	.word	0xE2762005
	.word	0x080FFB1C
	.word	0x68089919
	.word	0x68119A18
	.word	0x22006849
	.word	0xFFA4F03C
	.word	0xF77C6828
	.word	0x1C01FB4F
	.word	0x30354668
	.word	0xF77C7001
	.word	0x2107FAD9
	.word	0x29004001
	.word	0x68BCD116
	.word	0x18244809
	.word	0xF77C6828
	.word	0x1C01FB3F
	.word	0xF77C1C20
	.word	0x1C01FFDB
	.word	0x30364668
	.word	0xF77C7001
	.word	0x9013FAC5
	.word	0x91162101
	.word	0x0000E00C
	.word	0x00001BD8
	.word	0xF77C6828
	.word	0x1C01FB2B
	.word	0x30374668
	.word	0xF77C7001
	.word	0x9013FAB5
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xFAB2F7BF
	.word	0x21A81C20
	.word	0xFB10F7BF
	.word	0x300C1C38
	.word	0xF77721C5
	.word	0x2284FAD7
	.word	0x18B90052
	.word	0xE22A2005
	.word	0x080FFB54
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xFA9CF7BF
	.word	0x21A81C20
	.word	0xFAFAF7BF
	.word	0x300C1C38
	.word	0xF77721C7
	.word	0x2084FAC1
	.word	0x18390040
	.word	0xE2142005
	.word	0x080FFB80
	.word	0x00522282
	.word	0x682C18BD
	.word	0x22001C38
	.word	0xF9C2F03C
	.word	0x1C201C01
	.word	0xFBF0F77E
	.word	0xFAFCF77C
	.word	0x28000600
	.word	0xE201D000
	.word	0x68089918
	.word	0x682C6846
	.word	0x1C311C38
	.word	0xF03C2200
	.word	0x1C01F9AF
	.word	0xF77E1C20
	.word	0xF77CFBDD
	.word	0x1C01FAD7
	.word	0x7001A80E
	.word	0xFA62F77C
	.word	0xDD00282F
	.word	0x682CE090
	.word	0x1C311C38
	.word	0xF03C2200
	.word	0x1C01F99B
	.word	0xF77E1C20
	.word	0xF77CFBC9
	.word	0x1C01FAC3
	.word	0xF7FF1C38
	.word	0x0600FC3F
	.word	0xD0152800
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xFA4AF7BF
	.word	0x21A81C20
	.word	0xFAA8F7BF
	.word	0x300C1C38
	.word	0xF77721C7
	.word	0x2284FA6F
	.word	0x18B90052
	.word	0xE1C22005
	.word	0x080FFB1C
	.word	0x68089919
	.word	0x68119A18
	.word	0x22006849
	.word	0xFEF0F03C
	.word	0x1C38682C
	.word	0x22001C31
	.word	0xF96AF03C
	.word	0x1C201C01
	.word	0xFB98F77E
	.word	0xFA92F77C
	.word	0x46681C01
	.word	0x70013039
	.word	0xFA1CF77C
	.word	0x40012107
	.word	0xD11F2900
	.word	0x480E68BC
	.word	0x682D1824
	.word	0x1C311C38
	.word	0xF03C2200
	.word	0x1C01F951
	.word	0xF77E1C28
	.word	0xF77CFB7F
	.word	0x1C01FA79
	.word	0xF77C1C20
	.word	0x1C01FF15
	.word	0x303A4668
	.word	0xF77C7001
	.word	0x9013F9FF
	.word	0x91162101
	.word	0x0000E015
	.word	0x00001BD8
	.word	0x1C38682C
	.word	0x22001C31
	.word	0xF934F03C
	.word	0x1C201C01
	.word	0xFB62F77E
	.word	0xFA5CF77C
	.word	0x46681C01
	.word	0x7001303B
	.word	0xF9E6F77C
	.word	0x1C3C9013
	.word	0x49093480
	.word	0xF7BF1C20
	.word	0x1C20F9E3
	.word	0xF7BF21A8
	.word	0x1C38FA41
	.word	0x21C5300C
	.word	0xFA08F777
	.word	0x00522284
	.word	0x200518B9
	.word	0x0000E15B
	.word	0x080FFB54
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xF9CCF7BF
	.word	0x21A81C20
	.word	0xFA2AF7BF
	.word	0x300C1C38
	.word	0xF77721C7
	.word	0x2084F9F1
	.word	0x18390040
	.word	0xE1442005
	.word	0x080FFB80
	.word	0x68109A18
	.word	0x1C086844
	.word	0xF85AF03D
	.word	0xD1004284
	.word	0x9918E13A
	.word	0x68416808
	.word	0xDC372908
	.word	0x29002500
	.word	0x1C38D108
	.word	0x680030FC
	.word	0xFA24F77C
	.word	0x28000600
	.word	0xE014D112
	.word	0x00522282
	.word	0x680418B8
	.word	0x22001C38
	.word	0xF8D8F03C
	.word	0x1C201C01
	.word	0xFB06F77E
	.word	0xFA12F77C
	.word	0x28000600
	.word	0x2501D100
	.word	0xD1002D00
	.word	0x1C3CE114
	.word	0x49093480
	.word	0xF7BF1C20
	.word	0x1C20F987
	.word	0xF7BF21A8
	.word	0x1C38F9E5
	.word	0x21C7300C
	.word	0xF9ACF777
	.word	0x00402084
	.word	0x20051839
	.word	0x0000E0FF
	.word	0x080FFB98
	.word	0xD14F2909
	.word	0x00492180
	.word	0x6828187D
	.word	0xFC9AF77D
	.word	0x28000600
	.word	0xE0F1D000
	.word	0xF77D6828
	.word	0x1C06FCCD
	.word	0xD1292E01
	.word	0xF77D6828
	.word	0x1C01FCF1
	.word	0xF7FF1C38
	.word	0x0600FB5F
	.word	0xD01F2800
	.word	0x00522286
	.word	0x682018BC
	.word	0xFE38F03C
	.word	0x9A186820
	.word	0x68496811
	.word	0xF03C2200
	.word	0x6828FE0B
	.word	0xFCDAF77D
	.word	0xA80F1C01
	.word	0xF77C7001
	.word	0x9014FB53
	.word	0x300C1C38
	.word	0xF77721C5
	.word	0x2184F96D
	.word	0x18780049
	.word	0xE0C16006
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xF934F7BF
	.word	0x21A81C20
	.word	0xF992F7BF
	.word	0x300C1C38
	.word	0xF77721C7
	.word	0x2284F959
	.word	0x18B90052
	.word	0xE0AC2005
	.word	0x080FFB98
	.word	0x00402082
	.word	0x682C183D
	.word	0x22001C38
	.word	0xF85AF03C
	.word	0x1C201C01
	.word	0xF9EAF77E
	.word	0xFBB0F77D
	.word	0x28000600
	.word	0xE099D000
	.word	0x68089918
	.word	0x682C6846
	.word	0x1C311C38
	.word	0xF03C2200
	.word	0x1C01F847
	.word	0xF77E1C20
	.word	0xF77DF9D7
	.word	0x4680FBB5
	.word	0xD1402801
	.word	0x1C38682C
	.word	0x22001C31
	.word	0xF838F03C
	.word	0x1C201C01
	.word	0xF9C8F77E
	.word	0xFBCCF77D
	.word	0x1C381C01
	.word	0xFAF2F7FF
	.word	0x28000600
	.word	0x2286D02D
	.word	0x18BC0052
	.word	0xF03C6820
	.word	0x6820FDCB
	.word	0x68119A18
	.word	0x22006849
	.word	0xFD9EF03C
	.word	0x6820682D
	.word	0xFF80F03C
	.word	0x1C381C01
	.word	0xF03C2200
	.word	0x1C01F815
	.word	0xF77E1C28
	.word	0xF77DF9A5
	.word	0x1C01FBA9
	.word	0x303D4668
	.word	0xF77C7001
	.word	0x9014FAD9
	.word	0x300C1C38
	.word	0xF77721C5
	.word	0x2184F8F3
	.word	0x18780049
	.word	0x60024642
	.word	0x1C3CE046
	.word	0x49093480
	.word	0xF7BF1C20
	.word	0x1C20F8B9
	.word	0xF7BF21A8
	.word	0x1C38F917
	.word	0x21C7300C
	.word	0xF8DEF777
	.word	0x00402084
	.word	0x20051839
	.word	0x0000E031
	.word	0x080FFB98
	.word	0xF7761C38
	.word	0x2102FF83
	.word	0x28004008
	.word	0x2186D028
	.word	0x18780049
	.word	0x1C086801
	.word	0x78003084
	.word	0xD0032800
	.word	0xF03C1C08
	.word	0xE01BFD79
	.word	0x68119A19
	.word	0x30841C08
	.word	0x28007800
	.word	0x1C08D005
	.word	0xFD6EF03C
	.word	0x90162000
	.word	0x1C3CE00E
	.word	0x1C203480
	.word	0xF7BF21A8
	.word	0x4909F8E3
	.word	0xF7BF1C20
	.word	0x2284F87D
	.word	0x18B90052
	.word	0x60082007
	.word	0x68089918
	.word	0x45896841
	.word	0xE44AD100
	.word	0xF7FF1C38
	.word	0xE446F9C3
	.word	0x080FFBF0
	.word	0x22012400
	.word	0x08C89913
	.word	0xD81E2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08091A5C
	.word	0x08091A74
	.word	0x08091A78
	.word	0x08091A7C
	.word	0x08091A80
	.word	0x08091A84
	.word	0x08091A88
	.word	0xE0082201
	.word	0xE0062200
	.word	0xE0042202
	.word	0xE0022203
	.word	0xE0002204
	.word	0x98142205
	.word	0x280A3812
	.word	0x0080D829
	.word	0x18404901
	.word	0x46876800
	.word	0x08091AA0
	.word	0x08091ACC
	.word	0x08091AD4
	.word	0x08091ADC
	.word	0x08091AE4
	.word	0x08091AE6
	.word	0x08091AE6
	.word	0x08091AE6
	.word	0x08091AE6
	.word	0x08091AE6
	.word	0x08091AE6
	.word	0x08091AE4
	.word	0xE00A4C00
	.word	0x00001770
	.word	0xE0064C00
	.word	0x00004650
	.word	0xE0024C00
	.word	0x00008CA0
	.word	0x68B84C0F
	.word	0x1840490F
	.word	0xF77D1C11
	.word	0xF77DF80D
	.word	0x4284FA29
	.word	0x1C3CD91A
	.word	0x490B3480
	.word	0xF7BF1C20
	.word	0x1C20F809
	.word	0xF7BF21A8
	.word	0x2286F867
	.word	0x18B80052
	.word	0xF03C6800
	.word	0x2084FCE3
	.word	0x18390040
	.word	0x0000E20F
	.word	0x0000FFFF
	.word	0x00001BD8
	.word	0x080FFC24
	.word	0x99131C38
	.word	0xF7FF9A14
	.word	0x2802FA13
	.word	0x2802D010
	.word	0x2801D803
	.word	0xF7FFD005
	.word	0x2803FBC0
	.word	0xF7FFD01E
	.word	0x1C3CFBBC
	.word	0x49013480
	.word	0x0000E1E3
	.word	0x080FFC50
	.word	0x34801C3C
	.word	0x1C204908
	.word	0xFFD6F7BE
	.word	0x21A81C20
	.word	0xF834F7BF
	.word	0x90152001
	.word	0x00522284
	.word	0x200318B9
	.word	0xF7FF6008
	.word	0x0000FBA2
	.word	0x080FFC88
	.word	0x00402084
	.word	0xE1811839
	.word	0x38129814
	.word	0xD831280A
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08091BAC
	.word	0x08091BD8
	.word	0x08091BE0
	.word	0x08091BE6
	.word	0x08091BF0
	.word	0x08091C00
	.word	0x08091C00
	.word	0x08091C00
	.word	0x08091C00
	.word	0x08091C00
	.word	0x08091C00
	.word	0x08091BFC
	.word	0x008921FA
	.word	0xE00F9111
	.word	0x00D222FA
	.word	0x4801E00B
	.word	0xE0099011
	.word	0x00000BB8
	.word	0x91114901
	.word	0x0000E004
	.word	0x00001388
	.word	0x92114A77
	.word	0x0040208C
	.word	0x2100183C
	.word	0x464A4689
	.word	0x48747022
	.word	0x1C204680
	.word	0xFB8CF041
	.word	0x219F1826
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xFB84F041
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C30
	.word	0xF0411C22
	.word	0x1930FA89
	.word	0x70014649
	.word	0x9811AC08
	.word	0x22001C21
	.word	0xFEA0F7BC
	.word	0x0052228C
	.word	0x469019D2
	.word	0xF0414640
	.word	0x4641FB6B
	.word	0x46891809
	.word	0x1A0E219F
	.word	0x2E0046A2
	.word	0x4650D00F
	.word	0xFB60F041
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46514648
	.word	0xF0411C2A
	.word	0x464AFA65
	.word	0x20001951
	.word	0x48567008
	.word	0x46404681
	.word	0xFB4EF041
	.word	0x180C4641
	.word	0x1A0E219F
	.word	0xD00E2E00
	.word	0xF0414648
	.word	0x1C05FB45
	.word	0xD90042B5
	.word	0x1C201C35
	.word	0x1C2A4649
	.word	0xFA4AF041
	.word	0x20001961
	.word	0x1C387008
	.word	0x9A149913
	.word	0xF98CF7FF
	.word	0x46559012
	.word	0x22001C29
	.word	0xFE5CF7BC
	.word	0x0052228C
	.word	0x1C2018BC
	.word	0xFB28F041
	.word	0x46881821
	.word	0x1A0E219F
	.word	0xD00F2E00
	.word	0xF0411C28
	.word	0x1C05FB1F
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4651
	.word	0xFA24F041
	.word	0x19514642
	.word	0x70082000
	.word	0x46804836
	.word	0xF0411C20
	.word	0x1826FB0D
	.word	0x1A0D219F
	.word	0xD00E2D00
	.word	0xF0414640
	.word	0x1C04FB05
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xFA0AF041
	.word	0x20001931
	.word	0x68B87008
	.word	0x1840492A
	.word	0x21006800
	.word	0x42909A11
	.word	0x2101D200
	.word	0xD0512900
	.word	0x0040208C
	.word	0x4925183E
	.word	0x1C304689
	.word	0xFAE6F041
	.word	0x46901832
	.word	0x1A0D219F
	.word	0xD00F2D00
	.word	0xF0414648
	.word	0x1C04FADD
	.word	0xD90042AC
	.word	0x46401C2C
	.word	0x1C224649
	.word	0xF9E2F041
	.word	0x19014640
	.word	0x70082000
	.word	0x46884918
	.word	0x1C304644
	.word	0xFACAF041
	.word	0x219F1836
	.word	0x2D001A0D
	.word	0x1C20D00E
	.word	0xFAC2F041
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C30
	.word	0xF0411C22
	.word	0x1931F9C7
	.word	0x70082000
	.word	0x00522286
	.word	0x680018B8
	.word	0xFB88F03C
	.word	0x00402084
	.word	0x20051839
	.word	0x0000E012
	.word	0x0000C350
	.word	0x080FFCCC
	.word	0x080FFCDC
	.word	0x080FFCE4
	.word	0x00001AA8
	.word	0x080FFD04
	.word	0x080FFD08
	.word	0x00522284
	.word	0x200318B9
	.word	0x1C3C6008
	.word	0x208C3480
	.word	0x18390040
	.word	0xF7BE1C20
	.word	0x1C20FE83
	.word	0xF7BE21A8
	.word	0xF7FFFEE1
	.word	0x1C38FA56
	.word	0x68003088
	.word	0xD0012803
	.word	0xFA4FF7FF
	.word	0x34801C3C
	.word	0xF7BE1C20
	.word	0x4909FED9
	.word	0x20004A09
	.word	0x90019000
	.word	0x90039002
	.word	0x23001C20
	.word	0xFEA6F7BE
	.word	0x00522284
	.word	0x200418B9
	.word	0xF7FF6008
	.word	0x0000FA38
	.word	0x080FFD44
	.word	0x080FFD4C
	.word	0x30881C38
	.word	0x28036800
	.word	0xF7FFD001
	.word	0x1C3CFA2C
	.word	0x1C203480
	.word	0xFE80F7BE
	.word	0xD0032801
	.word	0xD04D2802
	.word	0xFA21F7FF
	.word	0x28009815
	.word	0x2100D008
	.word	0x22849115
	.word	0x18B90052
	.word	0x60082002
	.word	0xFA15F7FF
	.word	0x68089919
	.word	0xFCDCF03C
	.word	0xD1062800
	.word	0x30FC1C38
	.word	0x21016800
	.word	0xFEDAF77B
	.word	0x2282E013
	.word	0x18B80052
	.word	0x99196804
	.word	0xF03C6808
	.word	0x1C01FCCB
	.word	0x22001C38
	.word	0xFD60F03B
	.word	0x1C201C01
	.word	0xFF8EF77D
	.word	0xF77B2101
	.word	0x9A16FEC5
	.word	0xD0032A00
	.word	0x08C89913
	.word	0x901300C0
	.word	0x490A9805
	.word	0x2201300C
	.word	0xF7772301
	.word	0x1C38FA41
	.word	0xFD22F776
	.word	0x99056882
	.word	0xF0416912
	.word	0x2284F8DF
	.word	0x18B90052
	.word	0x60082006
	.word	0xF9D7F7FF
	.word	0x00000889
	.word	0x1C20490A
	.word	0xFDF8F7BE
	.word	0x21A81C20
	.word	0xFE56F7BE
	.word	0x00492186
	.word	0x68001878
	.word	0xFAD2F03C
	.word	0x00522284
	.word	0x200518B9
	.word	0xF7FF6008
	.word	0x0000F9C0
	.word	0x080FFBF0
	.word	0x30881C38
	.word	0x28036800
	.word	0xF7FFD001
	.word	0x1C38F9B6
	.word	0xF7BE3080
	.word	0x9918FE41
	.word	0x68416808
	.word	0xF7FE1C38
	.word	0x2284FF27
	.word	0x18B90052
	.word	0x60082000
	.word	0xF9A5F7FF
	.word	0x68019805
	.word	0x43084248
	.word	0x2D000FC5
	.word	0x2020D128
	.word	0xFB20F76E
	.word	0x00522288
	.word	0x680B18B9
	.word	0x3204600D
	.word	0x780C18B9
	.word	0x490D68BA
	.word	0x95076001
	.word	0x60826043
	.word	0x60C19913
	.word	0x61029A14
	.word	0x61419911
	.word	0x61829A12
	.word	0x95067704
	.word	0x60089910
	.word	0x29009905
	.word	0x6888D02C
	.word	0x1C0868C2
	.word	0xF0412103
	.word	0xE025F879
	.word	0x080E5254
	.word	0x30881C38
	.word	0x28036800
	.word	0xF7FFD001
	.word	0x9A05F96E
	.word	0x42486811
	.word	0x28004308
	.word	0xF7FFDA01
	.word	0x2001F966
	.word	0x49089017
	.word	0x300C1C10
	.word	0x23012201
	.word	0xF9B8F777
	.word	0xF7761C38
	.word	0x6882FC99
	.word	0x69129905
	.word	0xF856F041
	.word	0xF953F7FF
	.word	0x00000889
	.word	0xB01A9810
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_0809106C, .-func_0809106C

@ ------------------------------------------------------------
@ func_0809203C  @ ROM 0x09203C  (78 bytes, 37 ins)  [Stan: func_08092570 @ 08092570]
@   refs: 0x080E71F8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809203C
	.type func_0809203C, %function
func_0809203C:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r5, r1, #0
	mov	sb, r2
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	ldr	r0, [pc, #0x38]
	str	r0, [r6]
	ldr	r0, [r5]
	movs	r1, #0
	mov	r8, r1
	str	r1, [r5]
	str	r0, [sp]
	movs	r0, #0xdc
	lsls	r0, r0, #1
	bl	func_080005D4
	mov	r1, sp
	mov	r2, sb
	adds	r3, r4, #0
	bl	func_08090A20
	str	r0, [r6, #4]
	ldr	r0, [r5]
	mov	r1, r8
	str	r1, [r5]
	str	r0, [r6, #8]
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E71F8
	.size func_0809203C, .-func_0809203C

@ ------------------------------------------------------------
@ func_08092090  @ ROM 0x092090  (60 bytes, 27 ins)  [Stan: func_080925C4 @ 080925C4]
@   refs: 0x080E71F8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092090
	.type func_08092090, %function
func_08092090:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080920AC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080920AC:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080920BE
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080920BE:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E71F8
	.size func_08092090, .-func_08092090

@ ------------------------------------------------------------
@ func_080920D0  @ ROM 0x0920D0  (58 bytes, 27 ins)  [Stan: func_08092604 @ 08092604]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080920D0
	.type func_080920D0, %function
func_080920D0:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	ldr	r1, [r1, #4]
	mov	r0, sp
	bl	func_0809106C
	ldr	r2, [sp]
	mov	r0, sp
	str	r0, [sp, #4]
	str	r2, [sp, #8]
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r1]
	str	r2, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08092100
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08092100:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080920D0, .-func_080920D0

@ ------------------------------------------------------------
@ func_0809210C  @ ROM 0x09210C  (72 bytes, 35 ins)  [Stan: func_08092640 @ 08092640]
@   refs: 0x080E7208
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809210C
	.type func_0809210C, %function
func_0809210C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	bl	func_080CD9AC
	ldr	r0, [pc, #0x3c]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #0x98
	movs	r3, #0
	strb	r3, [r0]
	adds	r2, r4, #0
	adds	r2, #0xfc
	ldr	r1, [r4, #8]
	ldr	r5, [pc, #0x30]
	adds	r0, r1, r5
	str	r0, [r2]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r2, r4, r0
	subs	r5, #8
	adds	r0, r1, r5
	str	r0, [r2]
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r4, r2
	adds	r5, #0xc
	adds	r1, r1, r5
	str	r1, [r0]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r4, r1
	str	r3, [r0]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E7208
	.word	0x00001C34
	.size func_0809210C, .-func_0809210C

@ ------------------------------------------------------------
@ func_0809215C  @ ROM 0x09215C  (14 bytes, 6 ins)  [Stan: func_08092690 @ 08092690]
@   refs: 0x080E7208
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809215C
	.type func_0809215C, %function
func_0809215C:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080E2CA4
	pop	{r0}
	bx	r0
	.word	0x080E7208
	.size func_0809215C, .-func_0809215C

@ ------------------------------------------------------------
@ func_08092170  @ ROM 0x092170  (170 bytes, 73 ins)  [Stan: func_080926A4 @ 080926A4]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092170
	.type func_08092170, %function
func_08092170:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r5, #0
	cmp	r5, r7
	bhs	.L080921D4
.L0809217E:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r0, [r0]
	adds	r1, r5, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080921CE
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	add	r0, sp, #4
	bl	func_0800DC28
	ldr	r1, [r6, #0x78]
	str	r0, [sp]
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldr	r2, [pc, #0x54]
	adds	r3, r4, #0
	bl	func_080CAB14
.L080921CE:
	adds	r5, #1
	cmp	r5, r7
	blo	.L0809217E
.L080921D4:
	adds	r7, r6, #0
	adds	r7, #0xfc
	ldr	r0, [r7]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08092212
	ldr	r0, [r7]
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #9
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r5, [r6, #0x78]
	ldr	r6, [pc, #0x1c]
	ldr	r0, [r7]
	bl	func_0800DC28
	adds	r3, r0, #0
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080CB300
.L08092212:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_08092170, .-func_08092170

@ ------------------------------------------------------------
@ func_08092220  @ ROM 0x092220  (488 bytes, 83 ins)  [Stan: func_08092754 @ 08092754]
@   refs: 0x080922DC, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092220
	.type func_08092220, %function
func_08092220:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r7, r1, #0
	movs	r6, #0
	cmp	r6, r7
	bhs	.L080922AA
.L0809222E:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r1, r6, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080922A4
	movs	r4, #0
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L0809225E
	cmp	r0, #1
	beq	.L08092270
	b	.L08092284
.L0809225E:
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DCC0
	b	.L08092280
.L08092270:
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	func_0800DF64
.L08092280:
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
.L08092284:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08092294
	movs	r4, #0xb0
	lsls	r4, r4, #1
.L08092294:
	ldr	r0, [r5, #0x7c]
	movs	r1, #1
	str	r1, [sp]
	adds	r1, r6, #0
	ldr	r2, [pc, #0x34]
	adds	r3, r4, #0
	bl	func_080CBF38
.L080922A4:
	adds	r6, #1
	cmp	r6, r7
	blo	.L0809222E
.L080922AA:
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r5, r2
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080922BE
	b	.L08092400
.L080922BE:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L080922CA
	b	.L08092400
.L080922CA:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x083ED9FC
	.word	0x080922DC
	.word	0x080922F4
	.word	0x08092330
	.word	0x08092370
	.word	0x080923A4
	.word	0x080923F4
	.word	0x08092400
	.word	0x00402080
	.word	0x6821182C
	.word	0xF77CA801
	.word	0xA801FF75
	.word	0xFCDCF77B
	.word	0x0C060400
	.word	0xA8016821
	.word	0xFFB0F77C
	.word	0xF77CA801
	.word	0x0600FEF1
	.word	0xD0012800
	.word	0x007626B0
	.word	0x49016FE8
	.word	0xE05A1C32
	.word	0x083ED9FC
	.word	0x00492180
	.word	0x6820186C
	.word	0xFF7EF77C
	.word	0x46681C01
	.word	0x7001300D
	.word	0xFE0EF77B
	.word	0x0C060400
	.word	0xA8016821
	.word	0xFF90F77C
	.word	0xF77CA801
	.word	0x0600FED1
	.word	0xD0012800
	.word	0x007626B0
	.word	0x49016FE8
	.word	0xE03A1C32
	.word	0x083ED9FC
	.word	0x4A0568A8
	.word	0xF0091880
	.word	0x2800F8F9
	.word	0x6FE8D10A
	.word	0x4A034902
	.word	0x0000E02D
	.word	0x00001C70
	.word	0x08311B84
	.word	0x000003DA
	.word	0x49026FE8
	.word	0x009222DD
	.word	0x0000E021
	.word	0x08311B84
	.word	0x00492180
	.word	0x68001868
	.word	0xFFBAF77C
	.word	0x68A81C01
	.word	0x00D22282
	.word	0xF77A1880
	.word	0x2800FA5B
	.word	0xF009D01E
	.word	0x2800F98F
	.word	0x6FE8D108
	.word	0x4A024901
	.word	0x0000E007
	.word	0x08311B84
	.word	0x0000073D
	.word	0x49036FE8
	.word	0x23014A03
	.word	0xF940F03A
	.word	0x0000E00A
	.word	0x08311B84
	.word	0x00000734
	.word	0x49046FE8
	.word	0x23012235
	.word	0xF934F03A
.L08092400:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_08092220, .-func_08092220

@ ------------------------------------------------------------
@ func_0809240C  @ ROM 0x09240C  (300 bytes, 132 ins)  [Stan: func_08092940 @ 08092940]
@   refs: 0x080FFD60
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809240C
	.type func_0809240C, %function
func_0809240C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r0, #0
	mov	r8, r0
	adds	r5, r6, #0
	adds	r5, #0x98
	mov	r1, r8
	strb	r1, [r5]
	cmp	r7, #0
	beq	.L0809245A
	cmp	r7, #9
	beq	.L08092480
	cmp	r7, #8
	bgt	.L080924CE
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r0, r0, r6
	mov	sb, r0
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08092506
	b	.L0809249E
.L0809245A:
	adds	r4, r6, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08092506
	ldr	r0, [r4]
	bl	func_0800DBF0
	add	r2, sp, #8
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #1
	bl	func_080CE86C
	b	.L08092504
.L08092480:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r4, r6, r1
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08092506
	ldr	r2, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CEF10
	b	.L08092504
.L0809249E:
	adds	r5, r6, #0
	adds	r5, #0x98
	mov	r0, sb
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DBF0
	mov	r2, sp
	adds	r2, #9
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #0
	bl	func_080CE86C
	b	.L08092504
.L080924CE:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08092506
	ldr	r2, [sp]
	str	r2, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CF2BC
.L08092504:
	mov	r8, r0
.L08092506:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0809251C
	adds	r0, r6, #0
	adds	r0, #0x80
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	b	.L0809252A
.L0809251C:
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
.L0809252A:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FFD60
	.size func_0809240C, .-func_0809240C

@ ------------------------------------------------------------
@ func_0809253C  @ ROM 0x09253C  (596 bytes, 243 ins)  [Stan: func_08092A70 @ 08092A70]
@   refs: 0x080FFD64, 0x080FFD9C, 0x080FFDAC, 0x080FFDB4, 0x080FFDBC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809253C
	.type func_0809253C, %function
func_0809253C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x18
	adds	r5, r0, #0
	cmp	r1, #0
	bne	.L08092558
	adds	r0, #0xfc
	ldr	r0, [r0]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08092556
	b	.L08092750
.L08092556:
	b	.L0809272E
.L08092558:
	cmp	r1, #8
	bgt	.L0809258E
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r5, r2
	ldr	r4, [r0]
	adds	r0, r5, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #0xc
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809258C
	b	.L08092750
.L0809258C:
	b	.L0809272E
.L0809258E:
	cmp	r1, #9
	beq	.L08092594
	b	.L080926D0
.L08092594:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r4, r5, r1
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080925A8
	b	.L08092750
.L080925A8:
	ldr	r0, [r4]
	bl	func_0800F1E4
	adds	r6, r0, #0
	cmp	r6, #1
	beq	.L08092628
	cmp	r6, #1
	bgt	.L080925BE
	cmp	r6, #0
	beq	.L080925C4
	b	.L0809272E
.L080925BE:
	cmp	r6, #2
	beq	.L080926A8
	b	.L0809272E
.L080925C4:
	ldr	r0, [r4]
	bl	func_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080925F4
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r1, r5, r2
	b	.L0809274C
	.word	0x080FFD64
.L080925F4:
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r2, [pc, #0x24]
	ldr	r3, [pc, #0x24]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	adds	r0, r4, #0
	bl	func_08050BBC
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	b	.L08092784
	.word	0xFD9C0000
	.word	0xFDAC080F
	.word	0xFDB4080F
	.byte	0x0F
	.byte	0x08
.L08092628:
	ldr	r0, [r4]
	bl	func_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08092658
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r1, r5, r2
	b	.L0809274C
	.word	0x080FFD64
.L08092658:
	ldr	r0, [r4]
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x14
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0809272E
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r2, [pc, #0x24]
	ldr	r3, [pc, #0x24]
	str	r0, [sp]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	bl	func_08050BBC
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r5, r1
	str	r6, [r0]
	b	.L08092788
	.word	0x080FFD9C
	.word	0x080FFDAC
	.word	0x080FFDB4
.L080926A8:
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x45
	bl	func_08050BDC
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r0, r5, r2
	str	r6, [r0]
	b	.L08092750
	.word	0xFDBC0000
	.byte	0x0F
	.byte	0x08
.L080926D0:
	add	r6, sp, #0x10
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r5, r2
	ldr	r4, [r0]
	adds	r0, r5, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0x10]
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08092750
	adds	r0, r6, #0
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0809272E
	adds	r0, r6, #0
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L08092760
	adds	r0, r6, #0
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x15
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08092760
.L0809272E:
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x28]
	adds	r0, r4, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
.L0809274C:
	movs	r0, #2
	str	r0, [r1]
.L08092750:
	adds	r0, r5, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L08092788
	.word	0x080FFD64
.L08092760:
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r1, [pc, #0x28]
	ldr	r2, [pc, #0x2c]
	ldr	r3, [pc, #0x2c]
	str	r0, [sp]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	bl	func_08050BBC
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r1, r5, r2
.L08092784:
	movs	r0, #1
	str	r0, [r1]
.L08092788:
	add	sp, #0x18
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080FFD9C
	.word	0x080FFDAC
	.word	0x080FFDB4
	.size func_0809253C, .-func_0809253C

@ ------------------------------------------------------------
@ func_0809279C  @ ROM 0x09279C  (136 bytes, 57 ins)  [Stan: func_08092CD0 @ 08092CD0]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809279C
	.type func_0809279C, %function
func_0809279C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	cmp	r6, #9
	bne	.L080927C8
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_0800F508
	ldr	r0, [r5, #0x7c]
	ldr	r1, [pc, #0xc]
	movs	r2, #0xb0
	lsls	r2, r2, #1
	movs	r3, #1
	bl	func_080CC668
	b	.L08092804
	.word	0x083ED9FC
.L080927C8:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	bl	func_0800F104
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [pc, #0x2c]
	movs	r3, #0xb0
	lsls	r3, r3, #1
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CBF38
.L08092804:
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x20]
	adds	r0, r0, r1
	movs	r1, #0x64
	bl	func_0809A6F8
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	movs	r1, #1
	bl	func_080A048C
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.word	0x00001AA8
	.word	0x00001CD4
	.size func_0809279C, .-func_0809279C

@ ------------------------------------------------------------
@ func_08092830  @ ROM 0x092830  (1100 bytes, 457 ins)  [Stan: func_08092D64 @ 08092D64]
@   refs: 0x080E4E68, 0x080E4FC0, 0x080FFDD8, 0x080FFDE0, 0x080FFDE8, 0x080FFE18, 0x080FFE48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092830
	.type func_08092830, %function
func_08092830:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080CDAA4
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	bl	func_0800F5D8
	mov	r8, r0
	movs	r0, #0xa7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x1f8]
	str	r0, [sp]
	add	r4, sp, #4
	movs	r0, #1
	strb	r0, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r3, r8
	bl	func_080CA7D4
	adds	r6, r7, #0
	adds	r6, #0x78
	adds	r5, r0, #0
	ldr	r1, [r7, #0x78]
	mov	sb, r4
	cmp	r5, r1
	beq	.L080928A8
	cmp	r1, #0
	beq	.L080928A8
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080928A8:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08092170
	movs	r0, #0xcb
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x19c]
	str	r0, [sp]
	movs	r0, #1
	mov	r1, sb
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r3, r8
	bl	func_080CB96C
	adds	r5, r7, #0
	adds	r5, #0x7c
	adds	r4, r0, #0
	ldr	r1, [r7, #0x7c]
	cmp	r4, r1
	beq	.L08092908
	cmp	r1, #0
	beq	.L08092908
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08092908:
	str	r4, [r5]
	ldr	r0, [r7, #0x7c]
	bl	func_080CBB20
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08092220
	movs	r0, #0x8c
	bl	func_080005D4
	adds	r1, r7, #0
	movs	r2, #1
	bl	func_080CD1C0
	adds	r6, r7, #0
	adds	r6, #0x8c
	mov	r8, r0
	ldr	r5, [r6]
	mov	sb, r6
	cmp	r8, r5
	beq	.L08092968
	cmp	r5, #0
	beq	.L08092968
	ldr	r0, [pc, #0x138]
	str	r0, [r5, #0x24]
	adds	r4, r5, #0
	adds	r4, #0x1c
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r0, r5, #0
	bl	func_08000608
.L08092968:
	mov	r0, r8
	str	r0, [r6]
	movs	r0, #0x88
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_080CE410
	movs	r1, #0x90
	adds	r1, r1, r7
	mov	r8, r1
	adds	r6, r0, #0
	ldr	r5, [r1]
	cmp	r6, r5
	beq	.L080929BA
	cmp	r5, #0
	beq	.L080929BA
	adds	r4, r5, #0
	adds	r4, #0x74
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	subs	r4, #8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xc0]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L080929BA:
	mov	r2, r8
	str	r6, [r2]
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0809240C
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #8
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x84]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0xc]
	ldr	r1, [pc, #0x78]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0xc]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r2, #0
	str	r2, [sp, #0x10]
	mov	sl, r2
.L08092A22:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080CDAD4
	ldr	r3, [sp, #0xc]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r4, r0, #0x1f
	cmp	r4, #0
	bne	.L08092A22
	ldr	r0, [sp, #0x10]
	cmp	r0, #0
	beq	.L08092A4A
	b	.L08092C60
.L08092A4A:
	mov	r6, sb
	ldr	r0, [r6]
	ldr	r5, [r0, #4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r0, [r1]
	cmp	r0, #1
	bne	.L08092A60
	b	.L08092B84
.L08092A60:
	cmp	r0, #1
	bgt	.L08092A80
	cmp	r0, #0
	beq	.L08092A88
	b	.L08092A22
	.word	0xFDD80000
	.word	0xFDE0080F
	.word	0x4E68080F
	.word	0x4FC0080E
	.word	0x0889080E
	.byte	0x00
	.byte	0x00
.L08092A80:
	cmp	r0, #2
	bne	.L08092A86
	b	.L08092BF4
.L08092A86:
	b	.L08092A22
.L08092A88:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L08092A9E
	ldr	r0, [r6]
	bl	func_080CD254
	b	.L08092B10
.L08092A9E:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L08092AB4
	ldr	r0, [r6]
	bl	func_080CD318
	b	.L08092B10
.L08092AB4:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L08092ACA
	ldr	r0, [r6]
	bl	func_080CD4E0
	b	.L08092B10
.L08092ACA:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L08092AE0
	ldr	r0, [r6]
	bl	func_080CD410
	b	.L08092B10
.L08092AE0:
	movs	r4, #0
	adds	r0, r7, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L08092B02
	adds	r0, r7, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	beq	.L08092B04
.L08092B02:
	movs	r4, #1
.L08092B04:
	cmp	r4, #0
	beq	.L08092B1C
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CD58C
.L08092B10:
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xcb
	bl	func_08008B74
	b	.L08092B6C
.L08092B1C:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08092B38
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0809253C
	b	.L08092B6C
.L08092B38:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L08092B6C
	adds	r4, r7, #0
	adds	r4, #0x80
	adds	r0, r4, #0
	ldr	r1, [pc, #0x30]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	movs	r2, #1
	mov	sl, r2
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r7, r0
	movs	r0, #2
	str	r0, [r1]
.L08092B6C:
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	cmp	r5, r1
	bne	.L08092B78
	b	.L08092A22
.L08092B78:
	adds	r0, r7, #0
	bl	func_0809240C
	b	.L08092A22
	.word	0x080FFDE8
.L08092B84:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L08092B90
	b	.L08092A22
.L08092B90:
	adds	r4, r7, #0
	adds	r4, #0x80
	adds	r0, r4, #0
	bl	func_08050B7C
	adds	r5, r0, #0
	cmp	r5, #1
	beq	.L08092BA6
	cmp	r5, #2
	beq	.L08092BD4
	b	.L08092A22
.L08092BA6:
	adds	r0, r4, #0
	ldr	r1, [pc, #0x24]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0809279C
	movs	r2, #1
	mov	sl, r2
	movs	r0, #2
	mov	r1, r8
	str	r0, [r1]
	b	.L08092A22
	.word	0x080FFE18
.L08092BD4:
	adds	r0, r4, #0
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	adds	r0, r4, #0
	movs	r1, #0x43
	bl	func_08050BDC
	mov	r2, r8
	str	r5, [r2]
	b	.L08092A22
	.word	0xFE480000
	.byte	0x0F
	.byte	0x08
.L08092BF4:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L08092C00
	b	.L08092A22
.L08092C00:
	adds	r0, r7, #0
	adds	r0, #0x80
	bl	func_08050BE8
	mov	r0, sl
	cmp	r0, #0
	beq	.L08092C48
	ldr	r2, [sp, #0xc]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08092C3C
	movs	r1, #1
	str	r1, [sp, #0x10]
	adds	r0, r2, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x20]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0xc]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L08092C3C:
	mov	r2, r8
	str	r4, [r2]
	b	.L08092C54
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L08092C48:
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0809240C
.L08092C54:
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r1, r7, r2
	movs	r0, #0
	str	r0, [r1]
	b	.L08092A22
.L08092C60:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08092830, .-func_08092830

@ ------------------------------------------------------------
@ func_08092C7C  @ ROM 0x092C7C  (44 bytes, 20 ins)  [Stan: func_080931B0 @ 080931B0]
@   refs: 0x080E7214
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092C7C
	.type func_08092C7C, %function
func_08092C7C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0x86
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0809210C
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7214
	.size func_08092C7C, .-func_08092C7C

@ ------------------------------------------------------------
@ func_08092CAC  @ ROM 0x092CAC  (60 bytes, 27 ins)  [Stan: func_080931E0 @ 080931E0]
@   refs: 0x080E7214
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092CAC
	.type func_08092CAC, %function
func_08092CAC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08092CC8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08092CC8:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08092CDA
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08092CDA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7214
	.size func_08092CAC, .-func_08092CAC

@ ------------------------------------------------------------
@ func_08092CEC  @ ROM 0x092CEC  (28 bytes, 13 ins)  [Stan: func_08093220 @ 08093220]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092CEC
	.type func_08092CEC, %function
func_08092CEC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08092830
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08092CEC, .-func_08092CEC

@ ------------------------------------------------------------
@ func_08092D08  @ ROM 0x092D08  (190 bytes, 83 ins)  [Stan: func_0809323C @ 0809323C]
@   refs: 0x080E7224, 0x080E7330, 0x080E733C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092D08
	.type func_08092D08, %function
func_08092D08:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r5, r1, #0
	bl	func_0800844C
	adds	r4, r7, #0
	adds	r4, #8
	adds	r0, r4, #0
	bl	func_08093D10
	ldr	r0, [pc, #0xa8]
	str	r0, [r7, #8]
	adds	r0, r7, #0
	adds	r0, #0x38
	bl	func_080CFB50
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080E3234
	ldr	r0, [pc, #0x98]
	str	r0, [r7, #8]
	ldr	r0, [pc, #0x98]
	str	r0, [r7, #4]
	movs	r1, #0xe2
	lsls	r1, r1, #1
	adds	r0, r7, r1
	movs	r6, #1
	str	r6, [r0]
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_08094280
	movs	r2, #0xe4
	lsls	r2, r2, #1
	adds	r1, r7, r2
	str	r0, [r1]
	movs	r1, #0xe6
	lsls	r1, r1, #1
	adds	r0, r7, r1
	str	r5, [r0]
	add	r0, sp, #0xc
	bl	func_08008364
	add	r4, sp, #0x10
	adds	r0, r4, #0
	bl	func_08007714
	movs	r2, #0xe8
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r5, #0
	str	r5, [sp]
	add	r1, sp, #0xc
	str	r1, [sp, #4]
	str	r4, [sp, #8]
	movs	r1, #0
	movs	r2, #0x1d
	movs	r3, #0
	bl	func_08050A4C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800771C
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_0800836C
	movs	r2, #0xea
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r1, #1
	bl	func_08008B5C
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r7, r1
	strb	r5, [r0]
	movs	r2, #0xfa
	lsls	r2, r2, #2
	adds	r0, r7, r2
	str	r5, [r0]
	movs	r1, #0xfb
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strb	r6, [r0]
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E733C
	.word	0x080E7224
	.word	0x080E7330
	.size func_08092D08, .-func_08092D08

@ ------------------------------------------------------------
@ func_08092DD4  @ ROM 0x092DD4  (78 bytes, 34 ins)  [Stan: func_08093308 @ 08093308]
@   refs: 0x080E7224, 0x080E7330, 0x080E733C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092DD4
	.type func_08092DD4, %function
func_08092DD4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x48]
	str	r0, [r5, #8]
	ldr	r0, [pc, #0x48]
	str	r0, [r5, #4]
	movs	r1, #0xe8
	lsls	r1, r1, #1
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_08050A98
	movs	r1, #0xe4
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L08092E00
	movs	r1, #3
	bl	func_080942D8
.L08092E00:
	adds	r4, r5, #0
	adds	r4, #8
	ldr	r0, [pc, #0x24]
	str	r0, [r5, #8]
	bl	func_080CFB70
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08093D2C
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E7224
	.word	0x080E7330
	.word	0x080E733C
	.size func_08092DD4, .-func_08092DD4

@ ------------------------------------------------------------
@ func_08092E30  @ ROM 0x092E30  (1774 bytes, 260 ins)  [Stan: func_08093364 @ 08093364]
@   refs: 0x08093064, 0x08093114, 0x080CFF89, 0x080E4FC0, 0x080F97CC, 0x080F97D0, 0x080F97D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08092E30
	.type func_08092E30, %function
func_08092E30:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	movs	r3, #0xea
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #8]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	ldr	r3, [pc, #0x1c8]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	adds	r0, r7, #0
	bl	func_08008920
	add	r2, sp, #0x10
	ldr	r3, [pc, #0x1bc]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x1b4]
	mov	r8, r0
	movs	r5, #0x80
	lsls	r5, r5, #4
	adds	r0, r4, #0
	mov	r1, r8
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r6, [pc, #0x1a8]
	adds	r0, r4, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x1a0]
	movs	r2, #0x80
	lsls	r2, r2, #8
	movs	r0, #0
	bl	func_08008EC0
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0x10
	movs	r3, #0xb2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r1, #0
	mov	sb, r1
	strh	r2, [r0]
	ldr	r0, [pc, #0x180]
	ldr	r0, [r0]
	movs	r1, #0xc0
	lsls	r1, r1, #0x13
	ldr	r2, [pc, #0x17c]
	ldr	r2, [r2]
	bl	func_08008E6C
	ldr	r0, [pc, #0x178]
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08008EC0
	ldr	r0, [pc, #0x174]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r0, [pc, #0x168]
	mov	r1, r8
	adds	r2, r5, #0
	bl	func_08008EC0
	movs	r2, #0xe8
	lsls	r2, r2, #1
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_08050AE8
	adds	r0, r4, #0
	movs	r1, #0x38
	bl	func_08050BDC
	movs	r3, #0xe6
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r0, [r0]
	ldr	r1, [pc, #0x148]
	adds	r0, r0, r1
	movs	r1, #0x1f
	bl	func_0809F874
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08050BF4
	ldr	r1, [pc, #0x138]
	movs	r0, #7
	bl	func_080D07C4
	movs	r0, #0x80
	bl	func_0800050C
	movs	r0, #0
	movs	r1, #0x80
	bl	func_08000540
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0x10
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	mov	r2, sb
	str	r2, [r4]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0x100]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0x14]
	ldr	r1, [pc, #0xf4]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0x14]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r3, #0
	str	r3, [sp, #0x50]
.L08092F84:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r0, [r7, #8]
	movs	r1, #8
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r1, [r0, #0xc]
	mov	r0, sl
	bl	func_080D30C8
	movs	r2, #0xe8
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	r8, r2
	mov	r0, r8
	bl	func_08050AC0
	movs	r3, #0xec
	lsls	r3, r3, #1
	adds	r1, r7, r3
	str	r0, [r1]
	adds	r0, r7, #0
	bl	func_080088E4
	mov	sb, r0
	adds	r0, r7, #0
	bl	func_08008928
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008954
	movs	r2, #0xea
	lsls	r2, r2, #1
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, r8
	mov	r1, sb
	adds	r2, r6, #0
	adds	r3, r5, #0
	bl	func_08050AC8
	movs	r3, #0xee
	lsls	r3, r3, #1
	adds	r1, r7, r3
	str	r0, [r1]
	movs	r0, #0xfb
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldrb	r0, [r1]
	mov	r2, sl
	str	r2, [sp, #0x58]
	cmp	r0, #0
	beq	.L080930F2
	movs	r0, #0
	strb	r0, [r1]
	movs	r3, #0xfa
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #8
	bhi	.L080930F2
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00001E41
	.word	0x00001F42
	.word	0x0600F000
	.word	0x0600F800
	.word	0x06007FE0
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x03FF03FF
	.word	0x00001CD4
	.word	0x080CFF89
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x08093064
	.word	0x080930F2
	.word	0x080930F2
	.word	0x080930F2
	.word	0x080930F2
	.word	0x080930F2
	.word	0x080930F2
	.word	0x08093088
	.word	0x080930F2
	.word	0x080930F2
	.word	0x698168B8
	.word	0xF0409816
	.word	0x2801F81B
	.word	0x2801D006
	.word	0x2802DD2B
	.word	0x2803D010
	.word	0xE026D01C
	.word	0x004020E8
	.word	0x4904183C
	.word	0xF7BD1C20
	.word	0x1C20FD33
	.word	0xF7BD2138
	.word	0xE01AFD91
	.word	0x080FFFC0
	.word	0x004921E8
	.word	0x4904187C
	.word	0xF7BD1C20
	.word	0x1C20FD25
	.word	0xF7BD213A
	.word	0xE00CFD83
	.word	0x080FFFE0
	.word	0x005222E8
	.word	0x490A18BC
	.word	0xF7BD1C20
	.word	0x1C20FD17
	.word	0xF7BD213A
	.byte	0x75
	.byte	0xFD
.L080930F2:
	movs	r3, #0xfa
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #8
	bls	.L08093100
	b	.L080934E0
.L08093100:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	movs	r4, r0
	lsrs	r0, r2, #0x20
	.word	0x08093114
	.word	0x08093138
	.word	0x08093164
	.word	0x08093184
	.word	0x080931C4
	.word	0x08093224
	.word	0x08093296
	.word	0x0809340C
	.word	0x08093498
	.word	0x080934E0
	.word	0x004020E8
	.word	0x4908183C
	.word	0xF7BD1C20
	.word	0x1C20FCE9
	.word	0xF7BD2138
	.word	0x2101FD47
	.word	0x009222FA
	.word	0x600118B8
	.word	0x009B23FB
	.word	0xE1BE18F8
	.word	0x08100060
	.word	0x004921EE
	.word	0x68001878
	.word	0xD0002803
	.word	0x2102E1B6
	.word	0x009222FA
	.word	0x600118B8
	.word	0x009B23FB
	.word	0xE08518F9
	.word	0x004020E8
	.word	0x490B183C
	.word	0x4B0C4A0B
	.word	0x90002000
	.word	0x90029001
	.word	0xF7BD1C20
	.word	0x1C20FD0F
	.word	0xF7BD2139
	.word	0x2103FD1B
	.word	0x009222FA
	.word	0x600118B8
	.word	0x009B23FB
	.word	0xE06B18F9
	.word	0x081000D4
	.word	0x080FFF2C
	.word	0x080FFF34
	.word	0x004921EE
	.word	0x68001878
	.word	0xD0002803
	.word	0x22E8E186
	.word	0x18BC0052
	.word	0xF7BD1C20
	.word	0x1C02FCCF
	.word	0xD0022A01
	.word	0xD00A2A02
	.word	0x2004E17A
	.word	0x009B23FA
	.word	0x600818F9
	.word	0x008921FB
	.word	0x70021878
	.word	0x4908E170
	.word	0xF7BD1C20
	.word	0x1C20FC89
	.word	0xF7BD213A
	.word	0x2107FCE7
	.word	0x009222FA
	.word	0x600118B8
	.word	0x009B23FB
	.word	0xE13118F8
	.word	0x081000F4
	.word	0x005B23E4
	.word	0x682018FC
	.word	0xF86CF001
	.word	0xF0016820
	.word	0x9015F8B7
	.word	0xF0016820
	.word	0x4682F8B9
	.word	0xF0016820
	.word	0x4681F8BD
	.word	0xF0016820
	.word	0x4680F8BB
	.word	0xF0016820
	.word	0x1C06F8B9
	.word	0xF0016820
	.word	0x1C05F8B7
	.word	0xF0016820
	.word	0x68B9F8B5
	.word	0x92004642
	.word	0x95029601
	.word	0x688C9003
	.word	0x99159816
	.word	0x464B4652
	.word	0xFF2AF03F
	.word	0x23FA2105
	.word	0x18F8009B
	.word	0x20FB6001
	.word	0x18390080
	.word	0x70082001
	.word	0x21FBE124
	.word	0x18780089
	.word	0x70062601
	.word	0x694168B8
	.word	0xF03F9816
	.word	0x0600FF0F
	.word	0xD1002800
	.word	0x68B8E116
	.word	0x98166981
	.word	0xFF06F03F
	.word	0x2D001C05
	.word	0xE099D000
	.word	0x005222E8
	.word	0x494618BC
	.word	0xF7BD1C20
	.word	0x1C20FC23
	.word	0xF7BD2139
	.word	0x2107FC81
	.word	0x009B23FA
	.word	0x600118F8
	.word	0x008921FB
	.word	0x70061878
	.word	0x005222E2
	.word	0x600518B8
	.word	0x005B23E4
	.word	0x682818FD
	.word	0xF86AF001
	.word	0x004921E6
	.word	0x6821187C
	.word	0x18894A37
	.word	0x68286048
	.word	0xF88EF001
	.word	0x68201C01
	.word	0x18C04B34
	.word	0x35081C0D
	.word	0xD004428D
	.word	0x1C221A6C
	.word	0xFF42F03F
	.word	0xA9061900
	.word	0x90079506
	.word	0x22081C08
	.word	0xFF08F03F
	.word	0x004020E4
	.word	0x468119C0
	.word	0xAD086800
	.word	0xF0011C29
	.word	0x21E6F85B
	.word	0x19C90049
	.word	0x68084688
	.word	0x18864A25
	.word	0xF03F1C28
	.word	0x1C04FFE7
	.word	0xD9002C0E
	.word	0x1C30240E
	.word	0x1C221C29
	.word	0xFEECF03F
	.word	0x23001930
	.word	0x7003469A
	.word	0x68084649
	.word	0x1C29AD0C
	.word	0xF844F001
	.word	0x68104642
	.word	0x18C64B19
	.word	0xF03F1C28
	.word	0x1C04FFCD
	.word	0xD9002C0E
	.word	0x1C30240E
	.word	0x1C221C29
	.word	0xFED2F03F
	.word	0x46511930
	.word	0x464A7001
	.word	0xAD106810
	.word	0xF0011C29
	.word	0x4643F833
	.word	0x21886818
	.word	0x18460189
	.word	0xF03F1C28
	.word	0x1C04FFB3
	.word	0xD9002C0E
	.word	0x1C30240E
	.word	0x1C221C29
	.word	0xFEB8F03F
	.word	0x46521930
	.word	0xE07D7002
	.word	0x08100118
	.word	0x000021CC
	.word	0x000021D4
	.word	0x000021E0
	.word	0x000021F0
	.word	0x23FA2006
	.word	0x18F9009B
	.word	0x21FB6008
	.word	0x18780089
	.word	0xE0697006
	.word	0x005222E8
	.word	0x1C2018BC
	.word	0xFB54F7BD
	.word	0xD1612803
	.word	0x698168B8
	.word	0xF03F9816
	.word	0x2802FE51
	.word	0x2803D01C
	.word	0x490CD122
	.word	0xF7BD1C20
	.word	0x1C20FB71
	.word	0xF7BD2138
	.word	0x2107FBCF
	.word	0x009B23FA
	.word	0x600118F8
	.word	0x008020FB
	.word	0x20011839
	.word	0x22E27008
	.word	0x18B90052
	.word	0x60082002
	.word	0x0000E040
	.word	0x080FFFC0
	.word	0x1C20490B
	.word	0xFB56F7BD
	.word	0x21381C20
	.word	0xFBB4F7BD
	.word	0x23FA2107
	.word	0x18F8009B
	.word	0x21FB6001
	.word	0x18780089
	.word	0x70012101
	.word	0x005222E2
	.word	0x600118B8
	.word	0x0000E026
	.word	0x080FFFC0
	.word	0x005B23EE
	.word	0x680018F8
	.word	0xD11D2803
	.word	0xFB64F03C
	.word	0x90142001
	.word	0x491C9805
	.word	0x2201300C
	.word	0xF7752301
	.word	0x1C38FF63
	.word	0xFA44F775
	.word	0x99056882
	.word	0xF03F6912
	.word	0x2108FE01
	.word	0x009222FA
	.word	0x600118B8
	.word	0x009B23FB
	.word	0xA91418F8
	.word	0x70017809
.L080934E0:
	ldr	r0, [r7, #8]
	ldr	r1, [r0, #0x10]
	ldr	r0, [sp, #0x58]
	bl	func_080D30C8
	ldr	r3, [sp, #0x14]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	ldr	r2, [sp, #0x50]
	cmp	r2, #0
	bne	.L080934FC
	b	.L08092F84
.L080934FC:
	cmp	r0, #0
	beq	.L08093502
	b	.L08092F84
.L08093502:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000889
	.size func_08092E30, .-func_08092E30

@ ------------------------------------------------------------
@ func_08093524  @ ROM 0x093524  (44 bytes, 20 ins)  [Stan: func_08093A58 @ 08093A58]
@   refs: 0x080E7448
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093524
	.type func_08093524, %function
func_08093524:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xfc
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_08092D08
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7448
	.size func_08093524, .-func_08093524

@ ------------------------------------------------------------
@ func_08093554  @ ROM 0x093554  (60 bytes, 27 ins)  [Stan: func_08093A88 @ 08093A88]
@   refs: 0x080E7448
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093554
	.type func_08093554, %function
func_08093554:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08093570
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08093570:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08093582
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08093582:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7448
	.size func_08093554, .-func_08093554

@ ------------------------------------------------------------
@ func_08093594  @ ROM 0x093594  (12 bytes, 6 ins)  [Stan: func_08093AC8 @ 08093AC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093594
	.type func_08093594, %function
func_08093594:
	ldr	r0, [r0, #4]
	movs	r1, #0xe2
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r0, [r0]
	bx	lr
	.size func_08093594, .-func_08093594

@ ------------------------------------------------------------
@ func_080935A0  @ ROM 0x0935A0  (28 bytes, 13 ins)  [Stan: func_08093AD4 @ 08093AD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080935A0
	.type func_080935A0, %function
func_080935A0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08092E30
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x008921FB
	.word	0x21011840
	.word	0x47707001
	.word	0x23FA1C02
	.word	0x18D0009B
	.word	0x20FB6001
	.word	0x18110080
	.word	0x70082001
	.word	0x00004770
	.word	0x00004770
	.size func_080935A0, .-func_080935A0

@ ------------------------------------------------------------
@ func_080935E4  @ ROM 0x0935E4  (124 bytes, 56 ins)
@   refs: 0x080FFF2C, 0x080FFF34
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080935E4
	.type func_080935E4, %function
func_080935E4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r1, r0, #0
	movs	r4, #0
	movs	r0, #0xf9
	lsls	r0, r0, #2
	adds	r2, r1, r0
	ldr	r0, [r2]
	cmp	r0, #0
	beq	.L080935FE
	cmp	r0, #1
	beq	.L08093630
	b	.L08093656
.L080935FE:
	movs	r3, #0xee
	lsls	r3, r3, #1
	adds	r0, r1, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L08093656
	movs	r0, #1
	str	r0, [r2]
	movs	r2, #0xe8
	lsls	r2, r2, #1
	adds	r0, r1, r2
	ldr	r1, [pc, #0x10]
	ldr	r2, [pc, #0x14]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	str	r4, [sp, #0xc]
	movs	r3, #0
	bl	func_08050B98
	b	.L08093656
	.word	0x080FFF2C
	.word	0x080FFF34
.L08093630:
	movs	r3, #0xee
	lsls	r3, r3, #1
	adds	r0, r1, r3
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L08093656
	movs	r2, #0xe8
	lsls	r2, r2, #1
	adds	r0, r1, r2
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L08093650
	cmp	r0, #2
	beq	.L08093654
	b	.L08093656
.L08093650:
	movs	r4, #2
	b	.L08093656
.L08093654:
	movs	r4, #3
.L08093656:
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x1C02B510
	.word	0x008921F8
	.word	0x21001850
	.word	0x23F96001
	.word	0x18D0009B
	.word	0x20E86001
	.word	0x18140040
	.word	0x1C204905
	.word	0xFA4AF7BD
	.word	0x213A1C20
	.word	0xFAA8F7BD
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x080FFF8C
	.word	0x00004770
	.size func_080935E4, .-func_080935E4

@ ------------------------------------------------------------
@ func_0809369C  @ ROM 0x09369C  (32 bytes, 14 ins)
@   refs: 0x080FFF74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809369C
	.type func_0809369C, %function
func_0809369C:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r4, r4, r0
	ldr	r1, [pc, #0x14]
	adds	r0, r4, #0
	bl	func_08050B18
	adds	r0, r4, #0
	movs	r1, #0x38
	bl	func_08050BDC
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FFF74
	.word	0xF775B500
	.word	0x2102F907
	.word	0x28004008
	.word	0x2000D101
	.word	0x2001E000
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0x004020E8
	.word	0x49061824
	.word	0x22001C20
	.word	0xF7BD2300
	.word	0x1C20FA33
	.word	0xF7BD2138
	.word	0xBC10FA73
	.word	0x4700BC01
	.word	0x080FFF3C
	.word	0x00004770
	.size func_0809369C, .-func_0809369C

@ ------------------------------------------------------------
@ func_08093704  @ ROM 0x093704  (128 bytes, 53 ins)
@   refs: 0x080FFF24, 0x080FFF2C, 0x080FFF34
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093704
	.type func_08093704, %function
func_08093704:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r1, r0, #0
	movs	r6, #0
	movs	r0, #0xf9
	lsls	r0, r0, #2
	adds	r4, r1, r0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0809371E
	cmp	r0, #1
	beq	.L08093754
	b	.L0809377A
.L0809371E:
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r5, r1, r0
	adds	r0, r5, #0
	bl	func_08050AC0
	cmp	r0, #3
	bne	.L0809377A
	movs	r0, #1
	str	r0, [r4]
	ldr	r1, [pc, #0x14]
	ldr	r2, [pc, #0x14]
	ldr	r3, [pc, #0x18]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	adds	r0, r5, #0
	bl	func_08050BBC
	b	.L0809377A
	.word	0xFF240000
	.word	0xFF2C080F
	.word	0xFF34080F
	.byte	0x0F
	.byte	0x08
.L08093754:
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r4, r1, r0
	adds	r0, r4, #0
	bl	func_08050AC0
	cmp	r0, #3
	bne	.L0809377A
	adds	r0, r4, #0
	bl	func_08050B7C
	cmp	r0, #1
	beq	.L08093774
	cmp	r0, #2
	beq	.L08093778
	b	.L0809377A
.L08093774:
	movs	r6, #2
	b	.L0809377A
.L08093778:
	movs	r6, #3
.L0809377A:
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C02B510
	.word	0x008921F8
	.word	0x21001850
	.word	0x23F96001
	.word	0x18D0009B
	.word	0x20E86001
	.word	0x18140040
	.word	0x1C204906
	.word	0x23002200
	.word	0xF9D4F7BD
	.word	0x213A1C20
	.word	0xFA14F7BD
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x080FFEF4
	.word	0x1C04B510
	.word	0x004020E8
	.word	0x49061824
	.word	0x22001C20
	.word	0xF7BD2300
	.word	0x1C20F9BF
	.word	0xF7BD2138
	.word	0xBC10F9FF
	.word	0x4700BC01
	.word	0x080FFEDC
	.word	0x1C04B510
	.word	0x004020E8
	.word	0x49061824
	.word	0x22001C20
	.word	0xF7BD2300
	.word	0x1C20F9AB
	.word	0xF7BD2138
	.word	0xBC10F9EB
	.word	0x4700BC01
	.word	0x080FFEBC
	.word	0xF775B500
	.word	0x2102F85F
	.word	0x28004008
	.word	0x2000D101
	.word	0x2001E000
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0x004020E8
	.word	0x49061824
	.word	0x22001C20
	.word	0xF7BD2300
	.word	0x1C20F98B
	.word	0xF7BD2139
	.word	0xBC10F9CB
	.word	0x4700BC01
	.word	0x080FFE70
	.word	0xF775B500
	.word	0xBC02F83F
	.word	0x00004708
	.size func_08093704, .-func_08093704

@ ------------------------------------------------------------
@ func_0809385C  @ ROM 0x09385C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809385C
	.type func_0809385C, %function
func_0809385C:
	push	{lr}
	bl	func_080088CC
	pop	{r1}
	bx	r1
	.word	0x004921E2
	.word	0x68001840
	.word	0x00004770
	.word	0x60014904
	.word	0x60414904
	.word	0x60812100
	.word	0x73412101
	.word	0x00004770
	.word	0x080E755C
	.word	0x08100220
	.size func_0809385C, .-func_0809385C

@ ------------------------------------------------------------
@ func_08093890  @ ROM 0x093890  (26 bytes, 12 ins)  [Stan: func_08093DCC @ 08093DCC]
@   refs: 0x080E755C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093890
	.type func_08093890, %function
func_08093890:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080938A6
	adds	r0, r2, #0
	bl	func_08000608
.L080938A6:
	pop	{r0}
	bx	r0
	.word	0x080E755C
	.size func_08093890, .-func_08093890

@ ------------------------------------------------------------
@ func_080938B0  @ ROM 0x0938B0  (48 bytes, 23 ins)  [Stan: func_08093DEC @ 08093DEC]
@   refs: 0x08100130
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080938B0
	.type func_080938B0, %function
func_080938B0:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r3, #0
	ldr	r6, [sp, #0x14]
	ldr	r7, [sp, #0x18]
	ldr	r0, [r4]
	ldr	r3, [r0, #0x20]
	adds	r0, r4, #0
	bl	func_080D30D0
	str	r5, [r4, #0x14]
	str	r6, [r4, #0x18]
	str	r7, [r4, #0x1c]
	ldr	r0, [sp, #0x1c]
	str	r0, [r4, #0x20]
	ldr	r0, [sp, #0x20]
	str	r0, [r4, #0x24]
	ldr	r0, [pc, #0xc]
	str	r0, [r4, #8]
	movs	r0, #0
	strb	r0, [r4, #0xd]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08100130
	.size func_080938B0, .-func_080938B0

@ ------------------------------------------------------------
@ func_080938E4  @ ROM 0x0938E4  (202 bytes, 96 ins)  [Stan: func_08093E20 @ 08093E20]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080938E4
	.type func_080938E4, %function
func_080938E4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x24]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08093950
	str	r1, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	movs	r0, #0x12
	ldrsh	r2, [r1, r0]
	cmp	r2, #0
	ble	.L08093918
	movs	r3, #0x14
	ldrsh	r0, [r1, r3]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L0809391A
.L08093918:
	ldr	r1, [r1, #0x14]
.L0809391A:
	ldr	r0, [r4, #4]
	movs	r2, #0x10
	ldrsh	r0, [r0, r2]
	adds	r0, r4, r0
	bl	func_080D30C8
	ldr	r0, [r4, #4]
	movs	r3, #2
	ldrsh	r2, [r0, r3]
	cmp	r2, #0
	ble	.L08093942
	movs	r1, #4
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L08093944
.L08093942:
	ldr	r1, [r0, #4]
.L08093944:
	ldr	r0, [r4, #4]
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	adds	r0, r4, r0
	bl	func_080D30C8
.L08093950:
	ldr	r0, [r4, #4]
	movs	r3, #0x1a
	ldrsh	r2, [r0, r3]
	cmp	r2, #0
	ble	.L0809396C
	movs	r1, #0x1c
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L0809396E
.L0809396C:
	ldr	r1, [r0, #0x1c]
.L0809396E:
	ldr	r0, [r4, #4]
	movs	r2, #0x18
	ldrsh	r0, [r0, r2]
	adds	r0, r4, r0
	bl	func_080D30C8
	adds	r3, r0, #0
	ldr	r0, [r4, #4]
	movs	r1, #0xa
	ldrsh	r2, [r0, r1]
	cmp	r2, #0
	ble	.L08093998
	movs	r1, #0xc
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r2, [r0]
	b	.L0809399A
.L08093998:
	ldr	r2, [r0, #0xc]
.L0809399A:
	ldr	r0, [r4, #4]
	movs	r1, #8
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	adds	r1, r3, #0
	bl	func_080D30CC
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080938E4, .-func_080938E4

@ ------------------------------------------------------------
@ func_080939B0  @ ROM 0x0939B0  (50 bytes, 24 ins)  [Stan: func_08093EEC @ 08093EEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080939B0
	.type func_080939B0, %function
func_080939B0:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2, #4]
	movs	r1, #0x22
	ldrsh	r3, [r0, r1]
	cmp	r3, #0
	ble	.L080939D0
	movs	r1, #0x24
	ldrsh	r0, [r0, r1]
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r3, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L080939D2
.L080939D0:
	ldr	r1, [r0, #0x24]
.L080939D2:
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	ldrsh	r0, [r0, r3]
	adds	r0, r2, r0
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.word	0x47707B40
	.word	0x47706900
	.size func_080939B0, .-func_080939B0

@ ------------------------------------------------------------
@ func_080939EC  @ ROM 0x0939EC  (30 bytes, 13 ins)  [Stan: func_08093F28 @ 08093F28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080939EC
	.type func_080939EC, %function
func_080939EC:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldr	r0, [r4]
	ldr	r1, [r0, #0x30]
	adds	r0, r4, #0
	bl	func_080D30C8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080939EC, .-func_080939EC

@ ------------------------------------------------------------
@ func_08093A0C  @ ROM 0x093A0C  (98 bytes, 40 ins)  [Stan: func_08093F48 @ 08093F48]
@   refs: 0x08100158, 0x08100220, 0x08100248
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093A0C
	.type func_08093A0C, %function
func_08093A0C:
	push	{r4, lr}
	adds	r4, r0, #0
	cmp	r1, #1
	bne	.L08093A1E
	ldr	r0, [r4]
	ldr	r1, [r0, #0x3c]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08093A1E:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093A68
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093A48
	ldr	r0, [pc, #4]
	b	.L08093A66
	.word	0x02480000
	.byte	0x10
	.byte	0x08
.L08093A48:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x44]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093A64
	movs	r0, #1
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #0]
	b	.L08093A66
	.word	0x08100220
.L08093A64:
	ldr	r0, [pc, #8]
.L08093A66:
	str	r0, [r4, #8]
.L08093A68:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100158
	.size func_08093A0C, .-func_08093A0C

@ ------------------------------------------------------------
@ func_08093A74  @ ROM 0x093A74  (20 bytes, 9 ins)  [Stan: func_08093FB0 @ 08093FB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093A74
	.type func_08093A74, %function
func_08093A74:
	push	{lr}
	ldr	r2, [r0]
	ldr	r1, [r0, #0x14]
	ldr	r1, [r1]
	ldr	r3, [r2, #0x38]
	movs	r2, #0
	bl	func_080D30D0
	pop	{r0}
	bx	r0
	.size func_08093A74, .-func_08093A74

@ ------------------------------------------------------------
@ func_08093A88  @ ROM 0x093A88  (54 bytes, 23 ins)  [Stan: func_08093FC4 @ 08093FC4]
@   refs: 0x08100180, 0x08100248
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093A88
	.type func_08093A88, %function
func_08093A88:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093AB8
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093AB4
	ldr	r0, [pc, #0]
	b	.L08093AB6
	.word	0x08100248
.L08093AB4:
	ldr	r0, [pc, #8]
.L08093AB6:
	str	r0, [r4, #8]
.L08093AB8:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100180
	.size func_08093A88, .-func_08093A88

@ ------------------------------------------------------------
@ func_08093AC4  @ ROM 0x093AC4  (70 bytes, 31 ins)  [Stan: func_08094000 @ 08094000]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093AC4
	.type func_08093AC4, %function
func_08093AC4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x4c]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldr	r1, [r4, #0x14]
	str	r0, [r1, #8]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x50]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093AF6
	ldr	r0, [r4]
	ldr	r3, [r0, #0x38]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	func_080D30D0
	b	.L08093B04
.L08093AF6:
	ldr	r0, [r4]
	ldr	r3, [r0, #0x38]
	adds	r0, r4, #0
	movs	r1, #1
	movs	r2, #0
	bl	func_080D30D0
.L08093B04:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08093AC4, .-func_08093AC4

@ ------------------------------------------------------------
@ func_08093B0C  @ ROM 0x093B0C  (110 bytes, 45 ins)  [Stan: func_08094048 @ 08094048]
@   refs: 0x081001A8, 0x081001D0, 0x08100220, 0x08100248
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093B0C
	.type func_08093B0C, %function
func_08093B0C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093B74
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093B38
	ldr	r0, [pc, #0]
	b	.L08093B72
	.word	0x08100248
.L08093B38:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x54]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093B6C
	ldr	r0, [r4]
	ldr	r1, [r0, #0x58]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093B60
	ldr	r0, [pc, #0]
	b	.L08093B72
	.word	0x081001A8
.L08093B60:
	movs	r0, #1
	strb	r0, [r4, #0xc]
	ldr	r0, [pc, #0]
	b	.L08093B72
	.word	0x081001D0
.L08093B6C:
	movs	r0, #3
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #8]
.L08093B72:
	str	r0, [r4, #8]
.L08093B74:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100220
	.word	0x00004770
	.size func_08093B0C, .-func_08093B0C

@ ------------------------------------------------------------
@ func_08093B84  @ ROM 0x093B84  (30 bytes, 15 ins)  [Stan: func_080940C0 @ 080940C0]
@   refs: 0x081001D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093B84
	.type func_08093B84, %function
func_08093B84:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #2
	beq	.L08093B92
	cmp	r1, #3
	beq	.L08093B96
	b	.L08093B9E
.L08093B92:
	movs	r0, #1
	b	.L08093B98
.L08093B96:
	movs	r0, #0
.L08093B98:
	strb	r0, [r2, #0xc]
	ldr	r0, [pc, #8]
	str	r0, [r2, #8]
.L08093B9E:
	pop	{r0}
	bx	r0
	.word	0x081001D0
	.size func_08093B84, .-func_08093B84

@ ------------------------------------------------------------
@ func_08093BA8  @ ROM 0x093BA8  (44 bytes, 20 ins)  [Stan: func_080940E4 @ 080940E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093BA8
	.type func_08093BA8, %function
func_08093BA8:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L08093BC2
	ldr	r0, [r1]
	ldr	r3, [r0, #0x38]
	adds	r0, r1, #0
	movs	r1, #0
	movs	r2, #1
	bl	func_080D30D0
	b	.L08093BD0
.L08093BC2:
	ldr	r0, [r1]
	ldr	r3, [r0, #0x38]
	adds	r0, r1, #0
	movs	r1, #1
	movs	r2, #1
	bl	func_080D30D0
.L08093BD0:
	pop	{r0}
	bx	r0
	.size func_08093BA8, .-func_08093BA8

@ ------------------------------------------------------------
@ func_08093BD4  @ ROM 0x093BD4  (146 bytes, 58 ins)  [Stan: func_08094110 @ 08094110]
@   refs: 0x081001F8, 0x08100220, 0x08100248
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093BD4
	.type func_08093BD4, %function
func_08093BD4:
	push	{r4, lr}
	adds	r4, r0, #0
	cmp	r1, #1
	bne	.L08093BE6
	ldr	r0, [r4]
	ldr	r1, [r0, #0x3c]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08093BE6:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093C60
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093C10
	ldr	r0, [pc, #4]
	b	.L08093C5E
	.word	0x02480000
	.byte	0x10
	.byte	0x08
.L08093C10:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x44]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093C2C
	movs	r0, #1
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #0]
	b	.L08093C5E
	.word	0x08100220
.L08093C2C:
	ldrb	r0, [r4, #0xc]
	cmp	r0, #0
	bne	.L08093C40
	movs	r0, #1
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #4]
	b	.L08093C5E
	.word	0x02200000
	.byte	0x10
	.byte	0x08
.L08093C40:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x5c]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08093C5C
	movs	r0, #2
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #0]
	b	.L08093C5E
	.word	0x08100220
.L08093C5C:
	ldr	r0, [pc, #8]
.L08093C5E:
	str	r0, [r4, #8]
.L08093C60:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081001F8
	.size func_08093BD4, .-func_08093BD4

@ ------------------------------------------------------------
@ func_08093C6C  @ ROM 0x093C6C  (30 bytes, 14 ins)  [Stan: func_080941A8 @ 080941A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093C6C
	.type func_08093C6C, %function
func_08093C6C:
	push	{r4, r5, lr}
	sub	sp, #4
	ldr	r5, [r0]
	ldr	r1, [r0, #0x18]
	ldr	r2, [r0, #0x1c]
	ldr	r3, [r0, #0x20]
	ldr	r4, [r0, #0x24]
	str	r4, [sp]
	ldr	r4, [r5, #0x34]
	bl	func_080D30D4
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08093C6C, .-func_08093C6C

@ ------------------------------------------------------------
@ func_08093C8C  @ ROM 0x093C8C  (60 bytes, 25 ins)  [Stan: func_080941C8 @ 080941C8]
@   refs: 0x08100220, 0x08100248
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093C8C
	.type func_08093C8C, %function
func_08093C8C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093CC2
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093CBC
	ldr	r0, [pc, #4]
	b	.L08093CC0
	.word	0x02480000
	.byte	0x10
	.byte	0x08
.L08093CBC:
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #8]
.L08093CC0:
	str	r0, [r4, #8]
.L08093CC2:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100220
	.word	0x2101B500
	.word	0x68017341
	.word	0xF03F6AC9
	.word	0xBC01F9F7
	.word	0x00004700
	.word	0x00004770
	.word	0x00004770
	.size func_08093C8C, .-func_08093C8C

@ ------------------------------------------------------------
@ func_08093CE8  @ ROM 0x093CE8  (36 bytes, 15 ins)
@   refs: 0x08100130, 0x08100220
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093CE8
	.type func_08093CE8, %function
func_08093CE8:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #2
	beq	.L08093CF6
	cmp	r1, #3
	beq	.L08093D00
	b	.L08093D08
.L08093CF6:
	ldr	r0, [pc, #4]
	b	.L08093D06
	.word	0x01300000
	.byte	0x10
	.byte	0x08
.L08093D00:
	movs	r0, #1
	str	r0, [r2, #0x10]
	ldr	r0, [pc, #4]
.L08093D06:
	str	r0, [r2, #8]
.L08093D08:
	pop	{r0}
	bx	r0
	.word	0x08100220
	.size func_08093CE8, .-func_08093CE8

@ ------------------------------------------------------------
@ func_08093D10  @ ROM 0x093D10  (20 bytes, 10 ins)  [Stan: func_0809424C @ 0809424C]
@   refs: 0x080E7458, 0x08100360
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093D10
	.type func_08093D10, %function
func_08093D10:
	ldr	r1, [pc, #0x10]
	str	r1, [r0]
	ldr	r1, [pc, #0x10]
	str	r1, [r0, #4]
	movs	r1, #0
	str	r1, [r0, #8]
	movs	r1, #1
	strb	r1, [r0, #0xd]
	bx	lr
	movs	r0, r0
	.word	0x080E7458
	.word	0x08100360
	.size func_08093D10, .-func_08093D10

@ ------------------------------------------------------------
@ func_08093D2C  @ ROM 0x093D2C  (26 bytes, 12 ins)  [Stan: func_08094268 @ 08094268]
@   refs: 0x080E7458
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093D2C
	.type func_08093D2C, %function
func_08093D2C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08093D42
	adds	r0, r2, #0
	bl	func_08000608
.L08093D42:
	pop	{r0}
	bx	r0
	.word	0x080E7458
	.size func_08093D2C, .-func_08093D2C

@ ------------------------------------------------------------
@ func_08093D4C  @ ROM 0x093D4C  (48 bytes, 23 ins)  [Stan: func_08094288 @ 08094288]
@   refs: 0x08100270
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093D4C
	.type func_08093D4C, %function
func_08093D4C:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r3, #0
	ldr	r6, [sp, #0x14]
	ldr	r7, [sp, #0x18]
	ldr	r0, [r4]
	ldr	r3, [r0, #0x20]
	adds	r0, r4, #0
	bl	func_080D30D0
	str	r5, [r4, #0x14]
	str	r6, [r4, #0x20]
	str	r7, [r4, #0x24]
	ldr	r0, [sp, #0x1c]
	str	r0, [r4, #0x28]
	ldr	r0, [sp, #0x20]
	str	r0, [r4, #0x2c]
	ldr	r0, [pc, #0xc]
	str	r0, [r4, #8]
	movs	r0, #0
	strb	r0, [r4, #0xd]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08100270
	.size func_08093D4C, .-func_08093D4C

@ ------------------------------------------------------------
@ func_08093D80  @ ROM 0x093D80  (202 bytes, 96 ins)  [Stan: func_080942BC @ 080942BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093D80
	.type func_08093D80, %function
func_08093D80:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x24]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08093DEC
	str	r1, [r4, #4]
	movs	r0, #0
	str	r0, [r4, #8]
	movs	r0, #0x12
	ldrsh	r2, [r1, r0]
	cmp	r2, #0
	ble	.L08093DB4
	movs	r3, #0x14
	ldrsh	r0, [r1, r3]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L08093DB6
.L08093DB4:
	ldr	r1, [r1, #0x14]
.L08093DB6:
	ldr	r0, [r4, #4]
	movs	r2, #0x10
	ldrsh	r0, [r0, r2]
	adds	r0, r4, r0
	bl	func_080D30C8
	ldr	r0, [r4, #4]
	movs	r3, #2
	ldrsh	r2, [r0, r3]
	cmp	r2, #0
	ble	.L08093DDE
	movs	r1, #4
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L08093DE0
.L08093DDE:
	ldr	r1, [r0, #4]
.L08093DE0:
	ldr	r0, [r4, #4]
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	adds	r0, r4, r0
	bl	func_080D30C8
.L08093DEC:
	ldr	r0, [r4, #4]
	movs	r3, #0x1a
	ldrsh	r2, [r0, r3]
	cmp	r2, #0
	ble	.L08093E08
	movs	r1, #0x1c
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L08093E0A
.L08093E08:
	ldr	r1, [r0, #0x1c]
.L08093E0A:
	ldr	r0, [r4, #4]
	movs	r2, #0x18
	ldrsh	r0, [r0, r2]
	adds	r0, r4, r0
	bl	func_080D30C8
	adds	r3, r0, #0
	ldr	r0, [r4, #4]
	movs	r1, #0xa
	ldrsh	r2, [r0, r1]
	cmp	r2, #0
	ble	.L08093E34
	movs	r1, #0xc
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r2, [r0]
	b	.L08093E36
.L08093E34:
	ldr	r2, [r0, #0xc]
.L08093E36:
	ldr	r0, [r4, #4]
	movs	r1, #8
	ldrsh	r0, [r0, r1]
	adds	r0, r4, r0
	adds	r1, r3, #0
	bl	func_080D30CC
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08093D80, .-func_08093D80

@ ------------------------------------------------------------
@ func_08093E4C  @ ROM 0x093E4C  (50 bytes, 24 ins)  [Stan: func_08094388 @ 08094388]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093E4C
	.type func_08093E4C, %function
func_08093E4C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2, #4]
	movs	r1, #0x22
	ldrsh	r3, [r0, r1]
	cmp	r3, #0
	ble	.L08093E6C
	movs	r1, #0x24
	ldrsh	r0, [r0, r1]
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r3, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L08093E6E
.L08093E6C:
	ldr	r1, [r0, #0x24]
.L08093E6E:
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	ldrsh	r0, [r0, r3]
	adds	r0, r2, r0
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.word	0x47707B40
	.word	0x47706900
	.size func_08093E4C, .-func_08093E4C

@ ------------------------------------------------------------
@ func_08093E88  @ ROM 0x093E88  (30 bytes, 13 ins)  [Stan: func_080943C4 @ 080943C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093E88
	.type func_08093E88, %function
func_08093E88:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldr	r0, [r4]
	ldr	r1, [r0, #0x30]
	adds	r0, r4, #0
	bl	func_080D30C8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08093E88, .-func_08093E88

@ ------------------------------------------------------------
@ func_08093EA8  @ ROM 0x093EA8  (98 bytes, 40 ins)  [Stan: func_080943E4 @ 080943E4]
@   refs: 0x08100298, 0x08100360, 0x08100388
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093EA8
	.type func_08093EA8, %function
func_08093EA8:
	push	{r4, lr}
	adds	r4, r0, #0
	cmp	r1, #1
	bne	.L08093EBA
	ldr	r0, [r4]
	ldr	r1, [r0, #0x3c]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08093EBA:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093F04
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093EE4
	ldr	r0, [pc, #4]
	b	.L08093F02
	.word	0x03880000
	.byte	0x10
	.byte	0x08
.L08093EE4:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x44]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093F00
	movs	r0, #1
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #0]
	b	.L08093F02
	.word	0x08100360
.L08093F00:
	ldr	r0, [pc, #8]
.L08093F02:
	str	r0, [r4, #8]
.L08093F04:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100298
	.size func_08093EA8, .-func_08093EA8

@ ------------------------------------------------------------
@ func_08093F10  @ ROM 0x093F10  (30 bytes, 14 ins)  [Stan: func_0809444C @ 0809444C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093F10
	.type func_08093F10, %function
func_08093F10:
	push	{r4, lr}
	sub	sp, #4
	ldr	r4, [r0]
	ldr	r1, [r0, #0x14]
	adds	r3, r0, #0
	adds	r3, #0x18
	movs	r2, #8
	str	r2, [sp]
	ldr	r4, [r4, #0x34]
	bl	func_080D30D4
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08093F10, .-func_08093F10

@ ------------------------------------------------------------
@ func_08093F30  @ ROM 0x093F30  (54 bytes, 23 ins)  [Stan: func_0809446C @ 0809446C]
@   refs: 0x081002C0, 0x08100388
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093F30
	.type func_08093F30, %function
func_08093F30:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093F60
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093F5C
	ldr	r0, [pc, #0]
	b	.L08093F5E
	.word	0x08100388
.L08093F5C:
	ldr	r0, [pc, #8]
.L08093F5E:
	str	r0, [r4, #8]
.L08093F60:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081002C0
	.size func_08093F30, .-func_08093F30

@ ------------------------------------------------------------
@ func_08093F6C  @ ROM 0x093F6C  (62 bytes, 28 ins)  [Stan: func_080944A8 @ 080944A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093F6C
	.type func_08093F6C, %function
func_08093F6C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r1, [r4, #0x14]
	ldr	r0, [r4, #0x18]
	str	r0, [r1, #8]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x50]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093F96
	ldr	r0, [r4]
	ldr	r3, [r0, #0x38]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	func_080D30D0
	b	.L08093FA4
.L08093F96:
	ldr	r0, [r4]
	ldr	r3, [r0, #0x38]
	adds	r0, r4, #0
	movs	r1, #1
	movs	r2, #0
	bl	func_080D30D0
.L08093FA4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08093F6C, .-func_08093F6C

@ ------------------------------------------------------------
@ func_08093FAC  @ ROM 0x093FAC  (110 bytes, 45 ins)  [Stan: func_080944E8 @ 080944E8]
@   refs: 0x081002E8, 0x08100310, 0x08100360, 0x08100388
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08093FAC
	.type func_08093FAC, %function
func_08093FAC:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094014
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08093FD8
	ldr	r0, [pc, #0]
	b	.L08094012
	.word	0x08100388
.L08093FD8:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x54]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809400C
	ldr	r0, [r4]
	ldr	r1, [r0, #0x58]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094000
	ldr	r0, [pc, #0]
	b	.L08094012
	.word	0x081002E8
.L08094000:
	movs	r0, #1
	strb	r0, [r4, #0xc]
	ldr	r0, [pc, #0]
	b	.L08094012
	.word	0x08100310
.L0809400C:
	movs	r0, #3
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #8]
.L08094012:
	str	r0, [r4, #8]
.L08094014:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100360
	.word	0x00004770
	.size func_08093FAC, .-func_08093FAC

@ ------------------------------------------------------------
@ func_08094024  @ ROM 0x094024  (30 bytes, 15 ins)  [Stan: func_08094560 @ 08094560]
@   refs: 0x08100310
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094024
	.type func_08094024, %function
func_08094024:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #2
	beq	.L08094032
	cmp	r1, #3
	beq	.L08094036
	b	.L0809403E
.L08094032:
	movs	r0, #1
	b	.L08094038
.L08094036:
	movs	r0, #0
.L08094038:
	strb	r0, [r2, #0xc]
	ldr	r0, [pc, #8]
	str	r0, [r2, #8]
.L0809403E:
	pop	{r0}
	bx	r0
	.word	0x08100310
	.size func_08094024, .-func_08094024

@ ------------------------------------------------------------
@ func_08094048  @ ROM 0x094048  (44 bytes, 20 ins)  [Stan: func_08094584 @ 08094584]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094048
	.type func_08094048, %function
func_08094048:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L08094062
	ldr	r0, [r1]
	ldr	r3, [r0, #0x38]
	adds	r0, r1, #0
	movs	r1, #0
	movs	r2, #1
	bl	func_080D30D0
	b	.L08094070
.L08094062:
	ldr	r0, [r1]
	ldr	r3, [r0, #0x38]
	adds	r0, r1, #0
	movs	r1, #1
	movs	r2, #1
	bl	func_080D30D0
.L08094070:
	pop	{r0}
	bx	r0
	.size func_08094048, .-func_08094048

@ ------------------------------------------------------------
@ func_08094074  @ ROM 0x094074  (146 bytes, 58 ins)  [Stan: func_080945B0 @ 080945B0]
@   refs: 0x08100338, 0x08100360, 0x08100388
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094074
	.type func_08094074, %function
func_08094074:
	push	{r4, lr}
	adds	r4, r0, #0
	cmp	r1, #1
	bne	.L08094086
	ldr	r0, [r4]
	ldr	r1, [r0, #0x3c]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08094086:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094100
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080940B0
	ldr	r0, [pc, #4]
	b	.L080940FE
	.word	0x03880000
	.byte	0x10
	.byte	0x08
.L080940B0:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x44]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080940CC
	movs	r0, #1
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #0]
	b	.L080940FE
	.word	0x08100360
.L080940CC:
	ldrb	r0, [r4, #0xc]
	cmp	r0, #0
	bne	.L080940E0
	movs	r0, #1
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #4]
	b	.L080940FE
	.word	0x03600000
	.byte	0x10
	.byte	0x08
.L080940E0:
	ldr	r0, [r4]
	ldr	r1, [r0, #0x5c]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080940FC
	movs	r0, #2
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #0]
	b	.L080940FE
	.word	0x08100360
.L080940FC:
	ldr	r0, [pc, #8]
.L080940FE:
	str	r0, [r4, #8]
.L08094100:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100338
	.size func_08094074, .-func_08094074

@ ------------------------------------------------------------
@ func_0809410C  @ ROM 0x09410C  (30 bytes, 14 ins)  [Stan: func_08094648 @ 08094648]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809410C
	.type func_0809410C, %function
func_0809410C:
	push	{r4, r5, lr}
	sub	sp, #4
	ldr	r5, [r0]
	ldr	r1, [r0, #0x20]
	ldr	r2, [r0, #0x24]
	ldr	r3, [r0, #0x28]
	ldr	r4, [r0, #0x2c]
	str	r4, [sp]
	ldr	r4, [r5, #0x34]
	bl	func_080D30D4
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0809410C, .-func_0809410C

@ ------------------------------------------------------------
@ func_0809412C  @ ROM 0x09412C  (60 bytes, 25 ins)  [Stan: func_08094668 @ 08094668]
@   refs: 0x08100360, 0x08100388
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809412C
	.type func_0809412C, %function
func_0809412C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094162
	ldr	r0, [r4]
	ldr	r1, [r0, #0x48]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809415C
	ldr	r0, [pc, #4]
	b	.L08094160
	.word	0x03880000
	.byte	0x10
	.byte	0x08
.L0809415C:
	str	r0, [r4, #0x10]
	ldr	r0, [pc, #8]
.L08094160:
	str	r0, [r4, #8]
.L08094162:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x08100360
	.size func_0809412C, .-func_0809412C

@ ------------------------------------------------------------
@ func_0809416C  @ ROM 0x09416C  (18 bytes, 8 ins)  [Stan: func_080946A8 @ 080946A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809416C
	.type func_0809416C, %function
func_0809416C:
	push	{lr}
	movs	r1, #1
	strb	r1, [r0, #0xd]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x2c]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.word	0x00004770
	.word	0x00004770
	.size func_0809416C, .-func_0809416C

@ ------------------------------------------------------------
@ func_08094188  @ ROM 0x094188  (36 bytes, 15 ins)  [Stan: func_080946C4 @ 080946C4]
@   refs: 0x08100270, 0x08100360
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094188
	.type func_08094188, %function
func_08094188:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #2
	beq	.L08094196
	cmp	r1, #3
	beq	.L080941A0
	b	.L080941A8
.L08094196:
	ldr	r0, [pc, #4]
	b	.L080941A6
	.word	0x02700000
	.byte	0x10
	.byte	0x08
.L080941A0:
	movs	r0, #1
	str	r0, [r2, #0x10]
	ldr	r0, [pc, #4]
.L080941A6:
	str	r0, [r2, #8]
.L080941A8:
	pop	{r0}
	bx	r0
	.word	0x08100360
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x68806940
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x00004770
	.word	0x68806940
	.word	0x00004770
	.size func_08094188, .-func_08094188

@ ------------------------------------------------------------
@ func_08094280  @ ROM 0x094280  (82 bytes, 37 ins)  [Stan: func_080947BC @ 080947BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094280
	.type func_08094280, %function
func_08094280:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	str	r1, [r4]
	bl	func_080943C8
	bl	func_080005E4
	str	r0, [r4, #4]
	adds	r0, r4, #0
	bl	func_080943D0
	bl	func_080005E4
	str	r0, [r4, #8]
	movs	r3, #0
	movs	r6, #1
	adds	r5, r4, #0
	adds	r5, #0x18
.L080942A4:
	ldr	r0, [r4]
	adds	r2, r3, #0
	cmp	r3, #0
	bge	.L080942AE
	adds	r2, r3, #7
.L080942AE:
	asrs	r2, r2, #3
	lsls	r1, r2, #3
	subs	r1, r3, r1
	ldr	r7, [pc, #0x1c]
	adds	r0, r0, r7
	adds	r0, r0, r2
	ldrb	r0, [r0]
	asrs	r0, r1
	ands	r0, r6
	adds	r1, r5, r3
	strb	r0, [r1]
	adds	r3, #1
	cmp	r3, #0x30
	ble	.L080942A4
	adds	r0, r4, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000021D4
	.size func_08094280, .-func_08094280

@ ------------------------------------------------------------
@ func_080942D8  @ ROM 0x0942D8  (46 bytes, 20 ins)  [Stan: func_08094814 @ 08094814]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080942D8
	.type func_080942D8, %function
func_080942D8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080942E8
	bl	func_08000614
.L080942E8:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L080942F2
	bl	func_08000614
.L080942F2:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L08094300
	adds	r0, r4, #0
	bl	func_08000608
.L08094300:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080942D8, .-func_080942D8

@ ------------------------------------------------------------
@ func_08094308  @ ROM 0x094308  (140 bytes, 62 ins)  [Stan: func_08094844 @ 08094844]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094308
	.type func_08094308, %function
func_08094308:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r6, [r4, #4]
	ldr	r0, [r4]
	ldr	r2, [pc, #0x78]
	adds	r1, r0, r2
	ldr	r7, [r1]
	ldr	r1, [r1, #4]
	str	r1, [sp]
	adds	r0, #0x14
	bl	func_08009AFC
	mov	sb, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x68]
	adds	r0, r0, r1
	bl	func_0800E4C0
	mov	sl, r0
	ldr	r0, [r4]
	ldr	r2, [pc, #0x60]
	adds	r0, r0, r2
	bl	func_080A043C
	bl	func_0809E504
	mov	r8, r0
	ldr	r5, [r4]
	ldr	r0, [pc, #0x54]
	adds	r5, r5, r0
	str	r7, [r4, #0xc]
	ldr	r1, [sp]
	str	r1, [r4, #0x10]
	adds	r0, r4, #0
	adds	r1, r6, #0
	mov	r2, sb
	bl	func_08094458
	adds	r1, r6, #0
	adds	r1, #8
	adds	r0, r4, #0
	mov	r2, sl
	bl	func_08094458
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r4, #0
	mov	r2, r8
	bl	func_08094458
	adds	r6, #0x18
	adds	r0, r4, #0
	adds	r1, r6, #0
	adds	r2, r5, #0
	movs	r3, #4
	bl	func_08094438
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000021CC
	.word	0x00001BD8
	.word	0x00001CD4
	.word	0x000021DC
	.word	0x68004801
	.word	0x00004770
	.word	0x081005B0
	.word	0x68004801
	.word	0x00004770
	.word	0x081005B8
	.word	0x4770300C
	.word	0x4770300C
	.word	0x47706840
	.word	0x4770201C
	.word	0x47706880
	.word	0x47702020
	.word	0x47706940
	.size func_08094308, .-func_08094308

@ ------------------------------------------------------------
@ func_080943D8  @ ROM 0x0943D8  (12 bytes, 5 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080943D8
	.type func_080943D8, %function
func_080943D8:
	push	{lr}
	ldr	r2, [r0, #8]
	bl	func_080944C8
	pop	{r0}
	bx	r0
	.word	0x6882B500
	.word	0xF0003208
	.word	0xBC01F86D
	.word	0x00004700
	.size func_080943D8, .-func_080943D8

@ ------------------------------------------------------------
@ func_080943F4  @ ROM 0x0943F4  (14 bytes, 6 ins)  [Stan: func_0809495C @ 0809495C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080943F4
	.type func_080943F4, %function
func_080943F4:
	push	{lr}
	ldr	r2, [r0, #8]
	adds	r2, #0x10
	bl	func_080944C8
	pop	{r0}
	bx	r0
	.size func_080943F4, .-func_080943F4

@ ------------------------------------------------------------
@ func_08094404  @ ROM 0x094404  (12 bytes, 5 ins)  [Stan: func_08094940 @ 08094940]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094404
	.type func_08094404, %function
func_08094404:
	push	{lr}
	ldr	r2, [r0, #8]
	bl	func_080944C8
	pop	{r0}
	bx	r0
	.word	0x6882B500
	.word	0xF0003208
	.word	0xBC01F857
	.word	0x00004700
	.size func_08094404, .-func_08094404

@ ------------------------------------------------------------
@ func_08094420  @ ROM 0x094420  (14 bytes, 6 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094420
	.type func_08094420, %function
func_08094420:
	push	{lr}
	ldr	r2, [r0, #8]
	adds	r2, #0x10
	bl	func_080944C8
	pop	{r0}
	bx	r0
	.word	0x30186880
	.word	0x00004770
	.size func_08094420, .-func_08094420

@ ------------------------------------------------------------
@ func_08094438  @ ROM 0x094438  (32 bytes, 16 ins)  [Stan: func_08094974 @ 08094974]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094438
	.type func_08094438, %function
func_08094438:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r2, #0
	movs	r2, #0
	cmp	r2, r3
	bhs	.L08094452
.L08094444:
	adds	r0, r5, r2
	adds	r1, r4, r2
	ldrb	r1, [r1]
	strb	r1, [r0]
	adds	r2, #1
	cmp	r2, r3
	blo	.L08094444
.L08094452:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x1C0FB5F0
	.word	0x78102500
	.word	0xD0262800
	.word	0x8800480D
	.word	0x1C3C4684
	.word	0x78107851
	.word	0x43010200
	.word	0x23003202
	.word	0xD00A4561
	.word	0x1C584E07
	.word	0x0E030600
	.word	0xD8062BF9
	.word	0x19800058
	.word	0x42818800
	.word	0x2BF9D1F5
	.word	0x2000D904
	.word	0xE00A7020
	.word	0x081003BA
	.word	0x70201C58
	.word	0x35013401
	.word	0xD8022D06
	.word	0x28007810
	.word	0x2D07D1DC
	.word	0x2200D805
	.word	0x70021978
	.word	0x2D073501
	.word	0xBCF0D9FA
	.word	0x4700BC01
	.size func_08094438, .-func_08094438

@ ------------------------------------------------------------
@ func_080944C8  @ ROM 0x0944C8  (66 bytes, 33 ins)  [Stan: func_08094994 @ 08094994]
@   refs: 0x081003BA
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080944C8
	.type func_080944C8, %function
func_080944C8:
	push	{r4, r5, lr}
	adds	r4, r2, #0
	adds	r3, r1, #0
	movs	r2, #0
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08094500
	cmp	r0, #0xf9
	bhi	.L08094500
	ldr	r5, [pc, #0x30]
.L080944DC:
	subs	r0, #1
	lsls	r0, r0, #1
	adds	r0, r0, r5
	ldrh	r1, [r0]
	lsrs	r0, r1, #8
	strb	r0, [r3]
	adds	r3, #1
	strb	r1, [r3]
	adds	r3, #1
	adds	r2, #1
	cmp	r2, #6
	bgt	.L08094500
	adds	r0, r4, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08094500
	cmp	r0, #0xf9
	bls	.L080944DC
.L08094500:
	movs	r0, #0
	strb	r0, [r3]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x081003BA
	.size func_080944C8, .-func_080944C8

@ ------------------------------------------------------------
@ func_08094510  @ ROM 0x094510  (124 bytes, 61 ins)  [Stan: func_08094A3C @ 08094A3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094510
	.type func_08094510, %function
func_08094510:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	mov	r8, r0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x6c]
	add	r0, r8
	mov	sb, r0
	movs	r6, #0
.L08094524:
	lsls	r1, r6, #7
	adds	r1, r1, r6
	lsls	r1, r1, #2
	adds	r1, #4
	add	r1, r8
	adds	r4, r1, #4
	ldr	r0, [r1]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r5, r1, r0
	adds	r0, r4, #0
	adds	r1, r5, #0
	ldr	r2, [pc, #0x50]
	bl	func_080D30CC
	adds	r6, #1
	cmp	r4, r5
	beq	.L08094576
	movs	r1, #0x7f
	mov	ip, r1
.L0809454C:
	ldr	r0, [r4]
	mov	r1, ip
	ands	r0, r1
	lsls	r0, r0, #3
	mov	r1, sb
	adds	r3, r0, r1
	ldrb	r2, [r7]
	cmp	r2, #0x7f
	bhi	.L08094570
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r7, r0
	ldr	r1, [r3]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r7]
.L08094570:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0809454C
.L08094576:
	cmp	r6, #3
	bls	.L08094524
	movs	r0, #0
	mov	r1, r8
	strb	r0, [r1]
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000814
	.word	0x03000C08
	.size func_08094510, .-func_08094510

@ ------------------------------------------------------------
@ func_08094594  @ ROM 0x094594  (1174 bytes, 522 ins)  [Stan: func_08094AC0 @ 08094AC0]
@   refs: 0x080E7660, 0x080E766C, 0x082AD1F0, 0x084AE370, 0x084DA620, 0x084DABB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094594
	.type func_08094594, %function
func_08094594:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r4, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #4]
	bl	func_080CCD88
	ldr	r0, [pc, #0x3c0]
	str	r0, [r7, #4]
	adds	r0, r7, #0
	adds	r0, #0x8c
	str	r4, [r0]
	adds	r0, #4
	movs	r1, #0
	bl	func_08008B5C
	adds	r0, r7, #0
	adds	r0, #0x94
	movs	r1, #2
	bl	func_08008B5C
	adds	r6, r7, #0
	adds	r6, #0x98
	ldr	r1, [pc, #0x3a4]
	adds	r0, r6, #0
	bl	func_0805E410
	movs	r0, #0xc8
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r1, [pc, #0x398]
	bl	func_0805E410
	movs	r1, #0xf8
	adds	r1, r1, r7
	mov	sb, r1
	ldr	r1, [pc, #0x390]
	mov	r0, sb
	bl	func_0805E410
	movs	r2, #0x94
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	sl, r2
	ldr	r1, [pc, #0x384]
	mov	r0, sl
	bl	func_0805E410
	movs	r3, #0xac
	lsls	r3, r3, #1
	adds	r0, r7, r3
	adds	r1, r6, #0
	movs	r2, #3
	subs	r3, #0x58
	bl	func_0805E568
	movs	r1, #0xb6
	lsls	r1, r1, #1
	adds	r0, r7, r1
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0xc6
	lsls	r2, r2, #1
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0xc8
	lsls	r3, r3, #1
	adds	r0, r7, r3
	adds	r1, r6, #0
	movs	r2, #2
	subs	r3, #0x90
	bl	func_0805E568
	movs	r1, #0xd2
	lsls	r1, r1, #1
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0xe2
	lsls	r2, r2, #1
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0xe4
	lsls	r3, r3, #1
	adds	r0, r7, r3
	adds	r1, r6, #0
	movs	r2, #0
	subs	r3, #0xc8
	bl	func_0805E568
	movs	r1, #0xee
	lsls	r1, r1, #1
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0xfe
	lsls	r2, r2, #1
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0x80
	lsls	r3, r3, #2
	adds	r0, r7, r3
	adds	r1, r6, #0
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0x85
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0x8d
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0x8e
	lsls	r3, r3, #2
	adds	r0, r7, r3
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0x93
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0x9b
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0x9c
	lsls	r3, r3, #2
	adds	r0, r7, r3
	mov	r1, sb
	movs	r2, #1
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0xa1
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0xaa
	lsls	r3, r3, #2
	adds	r0, r7, r3
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	movs	r1, #0xaf
	lsls	r1, r1, #2
	adds	r0, r7, r1
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r5, [r0, #0x10]
	strb	r5, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r5, [r0, #0x18]
	movs	r2, #0xb7
	lsls	r2, r2, #2
	adds	r0, r7, r2
	strb	r5, [r0]
	movs	r3, #0xb8
	lsls	r3, r3, #2
	adds	r5, r7, r3
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r0, #0xba
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r1, #0xbc
	lsls	r1, r1, #2
	adds	r5, r7, r1
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r2, #0xbe
	lsls	r2, r2, #2
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_08007130
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r5, #4]
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r5, r7, r3
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #6
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r0, #0xc2
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r5, r7, r1
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r2, #0xc6
	lsls	r2, r2, #2
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #4
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r3, #0xc8
	lsls	r3, r3, #2
	adds	r5, r7, r3
	adds	r0, r5, #0
	bl	func_08007130
	str	r4, [r5, #4]
	movs	r0, #0xca
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #7
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r2, #0xcd
	lsls	r2, r2, #2
	adds	r1, r7, r2
	strh	r4, [r1]
	ldrh	r2, [r1, #0x12]
	ldr	r0, [pc, #0x14c]
	ands	r0, r2
	strh	r0, [r1, #0x12]
	ldrb	r2, [r1, #0x13]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r1, #0x13]
	movs	r2, #0
	movs	r1, #7
	movs	r3, #0xd1
	lsls	r3, r3, #2
	adds	r0, r7, r3
.L08094850:
	strh	r2, [r0]
	subs	r0, #2
	subs	r1, #1
	cmp	r1, #0
	bge	.L08094850
	movs	r0, #0xd2
	lsls	r0, r0, #2
	adds	r1, r7, r0
	movs	r0, #0
	strh	r0, [r1]
	ldrh	r2, [r1, #0x12]
	ldr	r0, [pc, #0x11c]
	ands	r0, r2
	strh	r0, [r1, #0x12]
	ldrb	r2, [r1, #0x13]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r1, #0x13]
	movs	r1, #0x8c
	adds	r1, r1, r7
	mov	sb, r1
	movs	r2, #0
	movs	r1, #7
	movs	r3, #0xd6
	lsls	r3, r3, #2
	adds	r0, r7, r3
.L08094886:
	strh	r2, [r0]
	subs	r0, #2
	subs	r1, #1
	cmp	r1, #0
	bge	.L08094886
	movs	r0, #7
	movs	r1, #1
	rsbs	r1, r1, #0
.L08094896:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08094896
	ldr	r0, [pc, #0xe8]
	adds	r4, r7, r0
	movs	r5, #7
	movs	r6, #1
	rsbs	r6, r6, #0
.L080948A6:
	adds	r0, r4, #0
	bl	func_0800EFCC
	adds	r4, #4
	subs	r5, #1
	cmp	r5, r6
	bne	.L080948A6
	ldr	r2, [pc, #0xd4]
	adds	r1, r7, r2
	ldr	r0, [pc, #0xd4]
	str	r0, [r1]
	movs	r3, #0
	mov	r8, r3
	movs	r2, #0
	strh	r2, [r1, #4]
	mov	r0, r8
	strb	r0, [r1, #6]
	strb	r0, [r1, #7]
	ldr	r1, [pc, #0xc8]
	adds	r0, r7, r1
	mov	r3, sp
	ldrb	r3, [r3, #4]
	strb	r3, [r0]
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [pc, #0xbc]
	adds	r0, r0, r1
	ldrb	r1, [r0]
	movs	r3, #0xda
	lsls	r3, r3, #2
	adds	r0, r7, r3
	strb	r1, [r0]
	movs	r0, #0xcc
	lsls	r0, r0, #2
	adds	r4, r7, r0
	strh	r2, [r4]
	ldr	r0, [r5]
	movs	r6, #0xfa
	lsls	r6, r6, #1
	adds	r0, r0, r6
	bl	func_0800BFB4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094908
	ldrh	r0, [r4]
	movs	r1, #1
	orrs	r0, r1
	strh	r0, [r4]
.L08094908:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809491E
	ldrh	r0, [r4]
	movs	r1, #2
	orrs	r0, r1
	strh	r0, [r4]
.L0809491E:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFC4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094934
	ldrh	r0, [r4]
	movs	r1, #4
	orrs	r0, r1
	strh	r0, [r4]
.L08094934:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFCC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809494A
	ldrh	r0, [r4]
	movs	r1, #8
	orrs	r0, r1
	strh	r0, [r4]
.L0809494A:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFD4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08094960
	ldrh	r0, [r4]
	movs	r1, #0x10
	orrs	r0, r1
	strh	r0, [r4]
.L08094960:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFDC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	b	.L0809499C
	.word	0x76600000
	.word	0xD1F0080E
	.word	0xE370082A
	.word	0xABB8084A
	.word	0xA620084D
	.word	0xF000084D
	.word	0x2BB0FFFF
	.word	0x33D80000
	.word	0x766C0000
	.word	0x035E080E
	.word	0x2C1A0000
	.byte	0x00
	.byte	0x00
.L0809499C:
	beq	.L080949A6
	ldrh	r0, [r4]
	movs	r1, #0x20
	orrs	r0, r1
	strh	r0, [r4]
.L080949A6:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFE4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080949BC
	ldrh	r0, [r4]
	movs	r1, #0x40
	orrs	r0, r1
	strh	r0, [r4]
.L080949BC:
	ldr	r0, [r5]
	adds	r0, r0, r6
	bl	func_0800BFEC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080949D6
	ldrh	r0, [r4]
	movs	r2, #0xf8
	lsls	r2, r2, #4
	adds	r1, r2, #0
	orrs	r0, r1
	strh	r0, [r4]
.L080949D6:
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [pc, #0x50]
	adds	r0, r0, r1
	bl	func_0800F5D8
	ldr	r2, [pc, #0x4c]
	adds	r1, r7, r2
	str	r0, [r1]
	ldr	r3, [pc, #0x48]
	adds	r5, r7, r3
	movs	r4, #7
.L080949EE:
	mov	r0, sp
	bl	func_0800EFCC
	ldr	r0, [sp]
	stm	r5!, {r0}
	subs	r4, #1
	cmp	r4, #0
	bge	.L080949EE
	movs	r2, #0
	movs	r1, #8
	ldr	r3, [pc, #0x34]
	adds	r0, r7, r3
.L08094A06:
	strb	r2, [r0]
	subs	r0, #1
	subs	r1, #1
	cmp	r1, #0
	bge	.L08094A06
	ldr	r0, [pc, #0x28]
	adds	r1, r7, r0
	movs	r0, #0
	strh	r0, [r1]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001C38
	.word	0x00002BA0
	.word	0x00002BB0
	.word	0x00002BAF
	.word	0x000033D0
	.size func_08094594, .-func_08094594

@ ------------------------------------------------------------
@ func_08094A40  @ ROM 0x094A40  (582 bytes, 54 ins)  [Stan: func_08094F6C @ 08094F6C]
@   refs: 0x08094A7C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094A40
	.type func_08094A40, %function
func_08094A40:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	mov	r8, r0
	adds	r4, r1, #0
	adds	r0, r4, #0
	bl	func_0800872C
	movs	r7, #0
	add	r0, sp, #4
	mov	sb, r0
.L08094A5A:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	movs	r2, #0
	ldrsh	r0, [r0, r2]
	cmp	r0, #7
	bls	.L08094A68
	b	.L08094C4A
.L08094A68:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x000033D0
	.word	0x08094A7C
	.word	0x08094A9C
	.word	0x08094AF4
	.word	0x08094B1C
	.word	0x08094B48
	.word	0x08094B94
	.word	0x08094BC8
	.word	0x08094C0C
	.word	0x08094C0C
	.word	0x18604911
	.word	0x28007800
	.word	0xE087D100
	.word	0x1860490F
	.word	0x70052500
	.word	0x009222DA
	.word	0x780818A1
	.word	0x480C08C3
	.word	0x70131822
	.word	0x21077808
	.word	0x28004008
	.word	0x1E58D101
	.word	0x22D97010
	.word	0x18A00092
	.word	0x32017005
	.word	0x700118A0
	.word	0x18214804
	.word	0x0000E052
	.word	0x0000035E
	.word	0x00000366
	.word	0x00000367
	.word	0x000033D0
	.word	0xF0001C20
	.word	0x0400F8C7
	.word	0x20011401
	.word	0x42814240
	.word	0x2701D100
	.word	0xD0002901
	.word	0x4A02E09D
	.word	0x200218A1
	.word	0xE0988008
	.word	0x000033D0
	.word	0xF0001C20
	.word	0x0400FC3F
	.word	0x20011402
	.word	0x42824240
	.word	0x2701D100
	.word	0xD1032A01
	.word	0x18214803
	.word	0x80082003
	.word	0xD0002A02
	.word	0xE01FE083
	.word	0x000033D0
	.word	0xF0001C20
	.word	0x0400FE89
	.word	0x20011402
	.word	0x42824240
	.word	0x2701D100
	.word	0xD1032A01
	.word	0x18214806
	.word	0x80082004
	.word	0xD16E2A02
	.word	0x18604904
	.word	0x28007800
	.word	0x2701D106
	.word	0x0000E067
	.word	0x000033D0
	.word	0x0000035E
	.word	0x18A14A02
	.word	0x80082001
	.word	0x0000E05D
	.word	0x000033D0
	.word	0xF0011C20
	.word	0x0400F91B
	.word	0x20011402
	.word	0x42824240
	.word	0x2701D100
	.word	0xD1032A01
	.word	0x18214805
	.word	0x80082005
	.word	0xD1482A02
	.word	0x18A14A02
	.word	0x80082003
	.word	0x0000E043
	.word	0x000033D0
	.word	0xF0021C20
	.word	0x0400F8CD
	.word	0x20011402
	.word	0x42824240
	.word	0x2701D100
	.word	0xD1032A01
	.word	0x18214809
	.word	0x80082004
	.word	0xD1032A02
	.word	0x18214806
	.word	0x80082003
	.word	0xD1002A03
	.word	0x2A042701
	.word	0x4A02D125
	.word	0x200618A1
	.word	0xE0208008
	.word	0x000033D0
	.word	0x1825480D
	.word	0x5E682100
	.word	0x40702606
	.word	0x43014241
	.word	0x1C200FC9
	.word	0xFCBEF002
	.word	0x14010400
	.word	0x42402001
	.word	0xD1004281
	.word	0x29012701
	.word	0x2200D109
	.word	0x28065EA8
	.word	0x2007D104
	.word	0xE0028028
	.word	0x000033D0
	.byte	0x2E
	.byte	0x80
.L08094C4A:
	cmp	r7, #1
	beq	.L08094C50
	b	.L08094A5A
.L08094C50:
	movs	r1, #0
	str	r1, [sp]
	mov	r0, sp
	str	r0, [sp, #4]
	mov	r2, sb
	str	r1, [r2, #4]
	ldr	r0, [sp, #4]
	str	r1, [r0]
	mov	r0, r8
	str	r1, [r0]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08094C76
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08094C76:
	mov	r0, r8
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08094A40, .-func_08094A40

@ ------------------------------------------------------------
@ func_08094C88  @ ROM 0x094C88  (966 bytes, 137 ins)  [Stan: func_080951B4 @ 080951B4]
@   refs: 0x08094D5C, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08094C88
	.type func_08094C88, %function
func_08094C88:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r6, r0, #0
	movs	r0, #0
	mov	sb, r0
	movs	r7, #0
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r1, #0xba
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r0, r6, #0
	bl	func_08097AC8
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	mov	r3, sb
	str	r3, [r4]
	str	r3, [r4, #4]
	ldr	r0, [pc, #0x54]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x48]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	adds	r0, r6, #0
	bl	func_08095054
	movs	r4, #0
	mov	sl, r4
.L08094D30:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	adds	r0, r7, #0
	cmp	r0, #4
	bls	.L08094D44
	b	.L08094FDC
.L08094D44:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x08094D5C
	.word	0x08094D70
	.word	0x08094D82
	.word	0x08094F9C
	.word	0x08094FA6
	.word	0x08094FCC
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x2701E12E
	.word	0x4913E12C
	.word	0x78051870
	.word	0x009222D9
	.word	0x780018B0
	.word	0x24004680
	.word	0xF7731C30
	.word	0x2110FDA1
	.word	0x28004008
	.word	0x1C30D107
	.word	0xFD9AF773
	.word	0x21010A00
	.word	0x29004001
	.word	0x2401D000
	.word	0xD0112C00
	.word	0x18F24B05
	.word	0x19304C05
	.word	0x78007811
	.word	0xD2074281
	.word	0x70101C48
	.word	0xE0261C01
	.word	0x00000366
	.word	0x00000367
	.word	0xE0202100
	.word	0x1C302400
	.word	0xFD7CF773
	.word	0x40082120
	.word	0xD1072800
	.word	0xF7731C30
	.word	0x0A00FD75
	.word	0x40012102
	.word	0xD0002900
	.word	0x2C002401
	.word	0x4B04D016
	.word	0x780818F1
	.word	0xD0052800
	.word	0x70083801
	.word	0xE0041C01
	.word	0x00000366
	.word	0x19304C03
	.word	0x4A037801
	.word	0x700118B0
	.word	0xE0332702
	.word	0x00000367
	.word	0x00000366
	.word	0xF7731C30
	.word	0x2180FD53
	.word	0x28004008
	.word	0x23D9D010
	.word	0x18F2009B
	.word	0x19304C04
	.word	0x78007811
	.word	0xD2054281
	.word	0x70101C48
	.word	0xE0171C01
	.word	0x00000365
	.word	0xE0132100
	.word	0xF7731C30
	.word	0x2140FD3B
	.word	0x28004008
	.word	0x23D9D010
	.word	0x18F1009B
	.word	0x28007808
	.word	0x3801D003
	.word	0x1C017008
	.word	0x4C09E002
	.word	0x78011930
	.word	0x009222D9
	.word	0x700118B0
	.word	0x18F04B06
	.word	0x42857800
	.word	0x1C30D00A
	.word	0x21CA3094
	.word	0xFE68F773
	.word	0x0000E00F
	.word	0x00000365
	.word	0x00000366
	.word	0x00A424D9
	.word	0x78001930
	.word	0xD0044580
	.word	0x30941C30
	.word	0xF77321CB
	.word	0x2400FE57
	.word	0xF7731C30
	.word	0x2101FD03
	.word	0x28004008
	.word	0x1C30D106
	.word	0xFCFCF773
	.word	0x40082108
	.word	0xD0002800
	.word	0x2C002401
	.word	0xAA02D047
	.word	0x80102000
	.word	0x481C8A51
	.word	0x82504008
	.word	0x20117CD1
	.word	0x40084240
	.word	0x1C3474D0
	.word	0x1C153494
	.word	0x308C1C30
	.word	0x23003202
	.word	0x800BA906
	.word	0x42913902
	.word	0x6800DAFB
	.word	0x18404912
	.word	0x18B14A12
	.word	0x23D9780A
	.word	0x18F1009B
	.word	0x780900D2
	.word	0x1C291852
	.word	0xFA38F005
	.word	0x20107CE9
	.word	0x28004008
	.word	0x1C20D016
	.word	0xF77321C5
	.word	0x24CDFE15
	.word	0x193100A4
	.word	0xC81C1C28
	.word	0xC80CC11C
	.word	0x2401C10C
	.word	0x270346A1
	.word	0x0000E03C
	.word	0xFFFFF000
	.word	0x00002214
	.word	0x00000366
	.word	0x21C71C20
	.word	0xFDFEF773
	.word	0x1C30E030
	.word	0xFCAAF773
	.word	0x40082102
	.word	0xD0292800
	.word	0x30941C30
	.word	0xF77321C6
	.word	0x2001FDF1
	.word	0x46814240
	.word	0xE01F2703
	.word	0xF0001C30
	.word	0x2701F859
	.word	0x9801E01A
	.word	0x300C4907
	.word	0x23012201
	.word	0xF9E6F774
	.word	0xF7731C30
	.word	0x6882FCC7
	.word	0x69129901
	.word	0xF884F03E
	.word	0xE0092704
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x468A2101
.L08094FDC:
	movs	r2, #0xd8
	lsls	r2, r2, #2
	adds	r1, r6, r2
	movs	r0, #0x10
	strh	r0, [r1]
	movs	r3, #0xd9
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldrb	r0, [r0]
	lsls	r0, r0, #4
	adds	r0, #0x28
	ldr	r4, [pc, #0x5c]
	adds	r1, r6, r4
	strh	r0, [r1]
	adds	r0, r6, #0
	bl	func_08097EB4
	mov	r0, sl
	cmp	r0, #0
	bne	.L08095006
	b	.L08094D30
.L08095006:
	movs	r1, #0xba
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	mov	r4, sb
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0809503C
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0809503C:
	adds	r0, r4, #0
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000362
	.size func_08094C88, .-func_08094C88

@ ------------------------------------------------------------
@ func_08095054  @ ROM 0x095054  (816 bytes, 377 ins)  [Stan: func_08095580 @ 08095580]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08095054
	.type func_08095054, %function
func_08095054:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	sl, r0
	add	r1, sp, #0xc
	movs	r0, #0
	strh	r0, [r1]
	ldrh	r2, [r1, #0x12]
	ldr	r0, [pc, #0xa8]
	ands	r0, r2
	strh	r0, [r1, #0x12]
	ldrb	r2, [r1, #0x13]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	ands	r0, r2
	strb	r0, [r1, #0x13]
	mov	r0, sp
	adds	r0, #0x3c
	str	r0, [sp, #0x5c]
	adds	r1, #0x14
	str	r1, [sp, #0x58]
	movs	r2, #0
	movs	r1, #7
	add	r0, sp, #0x1c
.L0809508A:
	strh	r2, [r0]
	subs	r0, #2
	subs	r1, #1
	cmp	r1, #0
	bge	.L0809508A
	ldr	r0, [pc, #0x80]
	add	r0, sl
	ldrb	r0, [r0]
	lsls	r0, r0, #3
	str	r0, [sp, #0x54]
	ldr	r1, [pc, #0x7c]
	add	r1, sl
	movs	r0, #0
	strb	r0, [r1]
	movs	r5, #0
.L080950A8:
	lsls	r4, r5, #2
	adds	r1, r4, r5
	lsls	r1, r1, #6
	adds	r1, r1, r5
	lsls	r1, r1, #2
	add	r1, sl
	add	r0, sp, #0x3c
	movs	r2, #0x14
	strh	r2, [r0]
	movs	r6, #2
	ldr	r3, [sp, #0x5c]
	strh	r6, [r3, #2]
	ldr	r0, [sp, #0x3c]
	movs	r7, #0xdd
	lsls	r7, r7, #2
	adds	r1, r1, r7
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0x54]
	adds	r2, r0, r5
	movs	r0, #0xda
	lsls	r0, r0, #2
	add	r0, sl
	mov	sb, r4
	adds	r1, r5, #1
	str	r1, [sp, #0x60]
	ldrb	r0, [r0]
	cmp	r2, r0
	blt	.L080950E6
	b	.L080951E4
.L080950E6:
	mov	r0, sl
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r3, [pc, #0x30]
	adds	r0, r0, r3
	add	r1, sp, #0xc
	bl	func_0809A3A8
	add	r0, sp, #0xc
	ldrh	r0, [r0]
	cmp	r0, #0xab
	bhi	.L08095124
	add	r0, sp, #0xc
	ldrh	r1, [r0]
	subs	r1, #1
	ldr	r0, [sp, #0x58]
	bl	func_0800DC88
	ldr	r0, [sp, #0x58]
	bl	func_0800DC98
	b	.L08095138
	.word	0xF0000000
	.word	0x0366FFFF
	.word	0x03650000
	.word	0x22140000
	.byte	0x00
	.byte	0x00
.L08095124:
	add	r4, sp, #0x40
	add	r0, sp, #0xc
	ldrh	r1, [r0]
	subs	r1, #0xac
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF38
.L08095138:
	adds	r2, r0, #0
	add	r0, sp, #0xc
	ldrb	r1, [r0, #0x13]
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809517C
	mov	r4, sb
	adds	r1, r4, r5
	lsls	r1, r1, #6
	adds	r1, r1, r5
	lsls	r1, r1, #2
	add	r1, sl
	add	r0, sp, #0x44
	movs	r6, #0x14
	strh	r6, [r0]
	movs	r7, #2
	strh	r7, [r0, #2]
	ldr	r0, [sp, #0x44]
	movs	r3, #0xdd
	lsls	r3, r3, #2
	adds	r1, r1, r3
	str	r2, [sp]
	movs	r4, #0
	str	r4, [sp, #4]
	movs	r6, #1
	str	r6, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r7, r5, #1
	str	r7, [sp, #0x60]
	b	.L080951DA
.L0809517C:
	movs	r4, #0
	ldrb	r0, [r2]
	add	r3, sp, #0x24
	add	r1, sp, #0x48
	mov	r8, r1
	adds	r6, r5, #1
	str	r6, [sp, #0x60]
	cmp	r0, #0
	beq	.L080951A4
	movs	r7, #0x81
	movs	r6, #0x48
	adds	r1, r3, #0
.L08095194:
	strb	r7, [r1]
	strb	r6, [r1, #1]
	adds	r2, #2
	adds	r1, #2
	adds	r4, #2
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L08095194
.L080951A4:
	adds	r0, r3, r4
	movs	r7, #0
	strb	r7, [r0]
	mov	r0, sb
	adds	r1, r0, r5
	lsls	r1, r1, #6
	adds	r1, r1, r5
	lsls	r1, r1, #2
	add	r1, sl
	add	r0, sp, #0x48
	movs	r2, #0x14
	strh	r2, [r0]
	movs	r6, #2
	mov	r4, r8
	strh	r6, [r4, #2]
	ldr	r0, [sp, #0x48]
	movs	r7, #0xdd
	lsls	r7, r7, #2
	adds	r1, r1, r7
	str	r3, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
.L080951DA:
	ldr	r1, [pc, #0x58]
	add	r1, sl
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
.L080951E4:
	mov	r0, sl
	bl	func_08008918
	mov	r4, sb
	adds	r2, r4, r5
	lsls	r1, r2, #6
	adds	r1, r1, r5
	lsls	r1, r1, #2
	add	r1, sl
	movs	r6, #0xdd
	lsls	r6, r6, #2
	adds	r1, r1, r6
	adds	r5, r0, #0
	lsls	r2, r2, #8
	ldr	r7, [pc, #0x34]
	adds	r2, r2, r7
	add	r0, sp, #0x20
	movs	r3, #0xa0
	lsls	r3, r3, #3
	bl	func_08008F14
	ldr	r0, [sp, #0x58]
	mov	sb, r0
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0809523C
	cmp	r1, #0
	beq	.L0809522A
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0809522A:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L080952FE
	.word	0x03650000
	.word	0x20000000
	.byte	0x00
	.byte	0x06
.L0809523C:
	str	r1, [sp, #0x64]
	movs	r6, #1
	str	r6, [sp, #0x50]
	ldr	r0, [r5]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L08095256
	adds	r0, r1, #0
.L08095256:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08095274
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08095278
	mov	r0, r8
	bl	func_080D3378
	b	.L08095278
.L08095274:
	movs	r0, #0
	mov	r8, r0
.L08095278:
	adds	r4, r0, #0
	str	r4, [sp, #0x68]
	ldr	r2, [r5]
	adds	r3, r4, #0
	b	.L08095296
.L08095282:
	cmp	r3, #0
	beq	.L08095292
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08095292:
	adds	r2, #0x10
	adds	r3, #0x10
.L08095296:
	ldr	r0, [sp, #0x64]
	cmp	r2, r0
	bne	.L08095282
	adds	r4, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L080952B8
	cmp	r4, #0
	beq	.L080952B4
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080952B4:
	adds	r4, #0x10
	b	.L080952DA
.L080952B8:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L080952D8
.L080952C0:
	cmp	r2, #0
	beq	.L080952D0
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080952D0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080952C0
.L080952D8:
	adds	r4, r2, #0
.L080952DA:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080952EA
.L080952E4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080952E4
.L080952EA:
	cmp	r0, #0
	beq	.L080952F2
	bl	func_080CFAE4
.L080952F2:
	ldr	r0, [sp, #0x68]
	add	r0, r8
	ldr	r7, [sp, #0x68]
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080952FE:
	ldr	r5, [sp, #0x60]
	cmp	r5, #7
	bgt	.L08095306
	b	.L080950A8
.L08095306:
	ldr	r1, [pc, #0x7c]
	add	r1, sl
	ldrb	r0, [r1]
	subs	r2, r0, #1
	strb	r2, [r1]
	movs	r3, #0xd9
	lsls	r3, r3, #2
	add	r3, sl
	ldrb	r1, [r3]
	lsls	r0, r2, #0x18
	lsrs	r0, r0, #0x18
	cmp	r1, r0
	bls	.L08095322
	strb	r2, [r3]
.L08095322:
	ldr	r4, [pc, #0x64]
	add	r4, sl
	ldrb	r0, [r4]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0680
	ldr	r1, [pc, #0x58]
	add	r1, sl
	strb	r0, [r1]
	ldrb	r0, [r4]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0688
	ldr	r1, [pc, #0x4c]
	add	r1, sl
	strb	r0, [r1]
	ldr	r1, [pc, #0x4c]
	add	r1, sl
	movs	r0, #0xd
	strb	r0, [r1]
	ldr	r4, [pc, #0x48]
	add	r4, sl
	ldrb	r0, [r4]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0680
	movs	r1, #0xdb
	lsls	r1, r1, #2
	add	r1, sl
	strb	r0, [r1]
	ldrb	r0, [r4]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0688
	ldr	r1, [pc, #0x2c]
	add	r1, sl
	strb	r0, [r1]
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000365
	.word	0x00000366
	.word	0x00000369
	.word	0x0000036A
	.word	0x0000036B
	.word	0x00000367
	.word	0x0000036D
	.size func_08095054, .-func_08095054

@ ------------------------------------------------------------
@ func_080953A0  @ ROM 0x0953A0  (1212 bytes, 151 ins)  [Stan: func_080958C0 @ 080958C0]
@   refs: 0x080954A0, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080953A0
	.type func_080953A0, %function
func_080953A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r6, r0, #0
	movs	r0, #0
	mov	r8, r0
	movs	r7, #0
	movs	r1, #1
	str	r1, [sp, #0xc]
	movs	r2, #0
	mov	sb, r2
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r3, #0xc8
	lsls	r3, r3, #2
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	ldr	r4, [pc, #0xac]
	adds	r5, r6, r4
	movs	r4, #7
.L080953DE:
	mov	r0, sp
	bl	func_0800EFCC
	ldr	r0, [sp]
	stm	r5!, {r0}
	subs	r4, #1
	cmp	r4, #0
	bge	.L080953DE
	movs	r2, #0
	movs	r1, #8
	ldr	r3, [pc, #0x98]
	adds	r0, r6, r3
.L080953F6:
	strb	r2, [r0]
	subs	r0, #1
	subs	r1, #1
	cmp	r1, #0
	bge	.L080953F6
	movs	r4, #0xcd
	lsls	r4, r4, #2
	adds	r1, r6, r4
	adds	r0, r6, #0
	bl	func_080984A4
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x5c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp]
	ldr	r1, [pc, #0x50]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r0, [pc, #0x38]
	adds	r1, r6, r0
	movs	r0, #2
	strb	r0, [r1]
	movs	r1, #0
	mov	sl, r1
.L0809546A:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	adds	r0, r7, #0
	cmp	r0, #0xa
	bls	.L0809547E
	b	.L080957F0
.L0809547E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00002BB0
	.word	0x00002BAF
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000033D2
	.word	0x080954A0
	.word	0x080954CC
	.word	0x08095520
	.word	0x08095570
	.word	0x08095598
	.word	0x080955B8
	.word	0x0809565C
	.word	0x0809568E
	.word	0x080956B4
	.word	0x080956EC
	.word	0x080957AC
	.word	0x080957E0
	.word	0x68019800
	.word	0x43084248
	.word	0xDA002800
	.word	0x4A07E18A
	.word	0x780218B0
	.word	0xD10F2A00
	.word	0x18F04B05
	.word	0x80022100
	.word	0x19304C04
	.word	0x27017001
	.word	0x0000E17C
	.word	0x0000035D
	.word	0x000033D4
	.word	0x000033D2
	.word	0x18314804
	.word	0x20012200
	.word	0x49038008
	.word	0x70021870
	.word	0xE16B2707
	.word	0x000033D4
	.word	0x000033D2
	.word	0x18B04A0A
	.word	0x06007800
	.word	0x28021600
	.word	0xE15FD000
	.word	0x18F04B07
	.word	0x06007800
	.word	0x28011600
	.word	0xE0CFD100
	.word	0xDC072801
	.word	0xD0092800
	.word	0x0000E152
	.word	0x000033D2
	.word	0x000033D3
	.word	0xD1002802
	.word	0xE149E0C4
	.word	0x30801C30
	.word	0xF7BB4902
	.word	0x2702FAD9
	.word	0x0000E142
	.word	0x081005D8
	.word	0x49089800
	.word	0x2202300C
	.word	0xF7732301
	.word	0x1C30FF01
	.word	0xF9E2F773
	.word	0x99006882
	.word	0xF03D6912
	.word	0x2703FD9F
	.word	0x0000E12E
	.word	0x00000889
	.word	0x68019800
	.word	0x43084248
	.word	0xDA002800
	.word	0x1C30E124
	.word	0x21AD3094
	.word	0xFAE2F773
	.word	0x46812078
	.word	0xE11B2704
	.word	0x04084649
	.word	0x18804A25
	.word	0x46990C03
	.word	0xDB002800
	.word	0x1C30E112
	.word	0xF9A8F773
	.word	0x2482AA01
	.word	0x1C210164
	.word	0x80018011
	.word	0x347C1C34
	.word	0x6FF12500
	.word	0xD00A428D
	.word	0xD0082900
	.word	0x00922284
	.word	0x68001888
	.word	0x1C086882
	.word	0xF03D2103
	.word	0x6025FD67
	.word	0x34781C34
	.word	0x6FB12500
	.word	0xD00A428D
	.word	0xD0082900
	.word	0x009B2384
	.word	0x680018C8
	.word	0x1C086882
	.word	0xF03D2103
	.word	0x6025FD55
	.word	0x04C921A0
	.word	0x80082000
	.word	0x94032400
	.word	0x49099800
	.word	0x2202300C
	.word	0xF7732301
	.word	0x1C30FE8B
	.word	0xF982F773
	.word	0x99006882
	.word	0xF03D6912
	.word	0x2705FD3F
	.word	0x0000E0CE
	.word	0xFFFF0000
	.word	0x00000889
	.word	0x68019800
	.word	0x43084248
	.word	0xDA002800
	.word	0x20D2E0C2
	.word	0x18310080
	.word	0x009222CD
	.word	0xC81C18B0
	.word	0xC818C11C
	.word	0x1C30C118
	.word	0xFD16F001
	.word	0x42402001
	.word	0x27064680
	.word	0x4907E0B0
	.word	0x78001870
	.word	0x16000600
	.word	0xD0002802
	.word	0x1C30E0A8
	.word	0x49033080
	.word	0xFA38F7BB
	.word	0xE0A12709
	.word	0x000033D2
	.word	0x081005D8
	.word	0x18B04A08
	.word	0x06007800
	.word	0x28021600
	.word	0xE095D000
	.word	0x18F04B05
	.word	0x06007800
	.word	0x28001600
	.word	0x2801D006
	.word	0xE08BD006
	.word	0x000033D2
	.word	0x000033D3
	.word	0xE0852708
	.word	0x46A02402
	.word	0xE0812709
	.word	0x008020D2
	.word	0x22CD1831
	.word	0x18B00092
	.word	0xC11CC81C
	.word	0xC118C818
	.word	0x48222500
	.word	0x27011834
	.word	0x008921D7
	.word	0x78001870
	.word	0x40784128
	.word	0x28004038
	.word	0x0069D00A
	.word	0x18B04A1C
	.word	0x21001840
	.word	0xA8028001
	.word	0xFC50F779
	.word	0x60209802
	.word	0x35013404
	.word	0xDDE72D07
	.word	0x00602400
	.word	0x18F14B14
	.word	0x88081809
	.word	0x28001C65
	.word	0x1C2BD129
	.word	0xDC262D07
	.word	0x2000468C
	.word	0x00684680
	.word	0x1840490D
	.word	0x00A01982
	.word	0x490A1980
	.word	0x00A81847
	.word	0x19841840
	.word	0x28008810
	.word	0x4663D010
	.word	0x68208018
	.word	0x46406038
	.word	0xA8018010
	.word	0xFC24F779
	.word	0x60209801
	.word	0x0000E009
	.word	0x00002BB0
	.word	0x0000034A
	.word	0x34043202
	.word	0x2B073301
	.word	0x1C2CDDE6
	.word	0xDDCA2C06
	.word	0x46882101
	.word	0xE0212709
	.word	0x30801C30
	.word	0xF7BB4909
	.word	0x9800F9B1
	.word	0x300C4908
	.word	0x23012201
	.word	0xFDDEF773
	.word	0xF7731C30
	.word	0x6882F8BF
	.word	0x69129900
	.word	0xFC7CF03D
	.word	0xE00B270A
	.word	0x081005D8
	.word	0x00000889
	.word	0x68019800
	.word	0x43084248
	.word	0xDB012800
	.word	0x46922201
.L080957F0:
	ldr	r3, [sp, #0xc]
	cmp	r3, #0
	beq	.L08095810
	ldr	r4, [pc, #0x64]
	adds	r0, r6, r4
	ldrh	r1, [r0]
	lsls	r1, r1, #0x14
	lsrs	r1, r1, #0x14
	movs	r2, #0xd7
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldrb	r2, [r0]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_08098C18
.L08095810:
	adds	r0, r6, #0
	bl	func_080CD0B0
	adds	r0, r6, #0
	bl	func_080977F4
	mov	r3, sl
	cmp	r3, #0
	bne	.L08095824
	b	.L0809546A
.L08095824:
	movs	r0, #0xc8
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r0, #0
	str	r0, [r4, #4]
	mov	r4, r8
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0809584A
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0809584A:
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000346
	.size func_080953A0, .-func_080953A0

@ ------------------------------------------------------------
@ func_08095860  @ ROM 0x095860  (1388 bytes, 151 ins)  [Stan: func_08095D80 @ 08095D80]
@   refs: 0x08095954, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08095860
	.type func_08095860, %function
func_08095860:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
	adds	r6, r0, #0
	movs	r0, #0
	str	r0, [sp, #8]
	mov	sl, r0
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r3, #0xd2
	lsls	r3, r3, #2
	adds	r1, r6, r3
	adds	r0, r6, #0
	bl	func_080987B0
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	ldr	r0, [sp, #8]
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x68]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x5c]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r1, #0
	mov	sb, r1
	movs	r2, #0
	str	r2, [sp, #0xc]
	mov	r8, r2
	movs	r3, #0
	str	r3, [sp, #0x10]
	movs	r4, #1
	rsbs	r4, r4, #0
	str	r4, [sp, #0x14]
	ldr	r0, [pc, #0x30]
	adds	r1, r6, r0
	movs	r0, #0xc8
	strh	r0, [r1]
	movs	r1, #0
	str	r1, [sp, #0x18]
.L08095924:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	mov	r0, sl
	cmp	r0, #6
	bls	.L08095938
	b	.L08095D58
.L08095938:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x00000362
	.word	0x08095954
	.word	0x08095970
	.word	0x08095984
	.word	0x08095BA8
	.word	0x08095CB4
	.word	0x08095CD8
	.word	0x08095D20
	.word	0x08095D48
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x2201E1EC
	.word	0xE1E94692
	.word	0x9F03464D
	.word	0xF7721C30
	.word	0x2110FFA7
	.word	0x28004008
	.word	0x2D02D006
	.word	0x4648DC02
	.word	0xE00F3001
	.word	0xE00D2000
	.word	0xF7721C30
	.word	0x2120FF99
	.word	0x28004008
	.word	0x464BD008
	.word	0xDD022B00
	.word	0x38014648
	.word	0x2003E000
	.word	0xE0154681
	.word	0x1C302400
	.word	0xFF88F772
	.word	0x40082180
	.word	0xD1062800
	.word	0xF7721C30
	.word	0x2140FF81
	.word	0x28004008
	.word	0x2401D000
	.word	0xD0032C00
	.word	0x9C032001
	.word	0x94034044
	.word	0xD102454D
	.word	0x42879803
	.word	0x1C30D004
	.word	0x21CB3094
	.word	0xF8B8F773
	.word	0x00889903
	.word	0x1887464A
	.word	0x1C794814
	.word	0x18090089
	.word	0x23D8780A
	.word	0x18F0009B
	.word	0x78498002
	.word	0x19304C10
	.word	0x98058001
	.word	0xD03442B8
	.word	0x21CC9705
	.word	0x18700089
	.word	0x41388800
	.word	0x40082101
	.word	0xD0252800
	.word	0xD0132F07
	.word	0x1C3C200B
	.word	0x48074344
	.word	0x1C351824
	.word	0x1C283580
	.word	0xF7BB2104
	.word	0x1C28F8E5
	.word	0xE00E1C21
	.word	0x08118A20
	.word	0x00000362
	.word	0x08100BA0
	.word	0x1C344D06
	.word	0x1C203480
	.word	0xF7BB2104
	.word	0x1C20F8D5
	.word	0x22001C29
	.word	0xF7BB2300
	.word	0xE006F867
	.word	0x081008FC
	.word	0x30801C30
	.word	0xF7BB4912
	.word	0x1C30F841
	.word	0xFF1CF772
	.word	0x40082101
	.word	0xD0282800
	.word	0x009222CC
	.word	0x880018B0
	.word	0x24014138
	.word	0x28004020
	.word	0x2F07D050
	.word	0x4809D018
	.word	0x881A1833
	.word	0x0D090511
	.word	0x40B81C20
	.word	0x4C064041
	.word	0x40011C20
	.word	0x40104805
	.word	0x80184308
	.word	0x0000E035
	.word	0x081005D8
	.word	0x0000035A
	.word	0x00000FFF
	.word	0xFFFFF000
	.word	0x90042001
	.word	0x468A2102
	.word	0x1C30E027
	.word	0xFEECF772
	.word	0x40082102
	.word	0xD0412800
	.word	0x18B44A0B
	.word	0x4D0B8823
	.word	0x40181C28
	.word	0xD0272800
	.word	0xD01F2F07
	.word	0x0D010518
	.word	0x40BA2201
	.word	0x40101C08
	.word	0xD00B2800
	.word	0x40294391
	.word	0x40184803
	.word	0xE0074308
	.word	0x0000035A
	.word	0x00000FFF
	.word	0xFFFFF000
	.word	0x40184804
	.word	0x1C308020
	.word	0x21C53094
	.word	0xF812F773
	.word	0x0000E102
	.word	0xFFFFF000
	.word	0x30941C30
	.word	0xF77321C7
	.word	0xE0F9F809
	.word	0x30941C30
	.word	0xF77321C6
	.word	0x2302F803
	.word	0x24059302
	.word	0x1C3046A2
	.word	0x49023080
	.word	0xFFCCF7BA
	.word	0x0000E0EA
	.word	0x081005D8
	.word	0xF7721C30
	.word	0x2108FEA3
	.word	0x28004008
	.word	0xE0DFD100
	.word	0x30941C30
	.word	0xF77221C5
	.word	0x2003FFE9
	.word	0xE0D74682
	.word	0x1C304644
	.word	0xFE96F772
	.word	0x40082180
	.word	0xD0062800
	.word	0xDC022C03
	.word	0x30014640
	.word	0x2000E00F
	.word	0x1C30E00D
	.word	0xFE88F772
	.word	0x40082140
	.word	0xD0082800
	.word	0x29004641
	.word	0x4640DD02
	.word	0xE0003801
	.word	0x46802004
	.word	0x1C30E01E
	.word	0xFE78F772
	.word	0x40082110
	.word	0xD0082800
	.word	0x44902202
	.word	0x2B044643
	.word	0x2005DD12
	.word	0x44804240
	.word	0x1C30E00E
	.word	0xFE68F772
	.word	0x40082120
	.word	0xD0072800
	.word	0x42492102
	.word	0x46424488
	.word	0xDA012A00
	.word	0x44982305
	.word	0xD0044544
	.word	0x30941C30
	.word	0xF77221CB
	.word	0x24D8FFA1
	.word	0x193100A4
	.word	0x80082090
	.word	0x01084641
	.word	0x4A183018
	.word	0x800818B1
	.word	0xF7721C30
	.word	0x2101FE43
	.word	0x28004008
	.word	0x4B14D015
	.word	0x882318F4
	.word	0x0D090519
	.word	0x32074642
	.word	0x40902001
	.word	0x4A104041
	.word	0x40011C10
	.word	0x4018480F
	.word	0x80204308
	.word	0x30941C30
	.word	0xF77221C5
	.word	0x1C30FF79
	.word	0xFE26F772
	.word	0x40082102
	.word	0xD0632800
	.word	0x93042300
	.word	0x46A22401
	.word	0x30941C30
	.word	0xF77221C6
	.word	0xE059FF69
	.word	0x00000362
	.word	0x0000035A
	.word	0x00000FFF
	.word	0xFFFFF000
	.word	0x1C344D07
	.word	0x1C203480
	.word	0xF7BA2104
	.word	0x1C20FFB1
	.word	0x22001C29
	.word	0xF7BA2300
	.word	0x2004FF43
	.word	0xE0414682
	.word	0x0810090C
	.word	0x1C302400
	.word	0xFDFAF772
	.word	0x40082101
	.word	0xD1062800
	.word	0xF7721C30
	.word	0x2102FDF3
	.word	0x28004008
	.word	0x2401D000
	.word	0xD02D2C00
	.word	0x30941C30
	.word	0xF77221C5
	.word	0x1C30FF37
	.word	0x49043080
	.word	0xFF04F7BA
	.word	0x91022101
	.word	0x46922205
	.word	0x0000E01E
	.word	0x081005D8
	.word	0x49089801
	.word	0x2201300C
	.word	0xF7732301
	.word	0x1C30FB29
	.word	0xFE0AF772
	.word	0x99016882
	.word	0xF03D6912
	.word	0x2306F9C7
	.word	0xE009469A
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x94062401
.L08095D58:
	ldr	r4, [sp, #0x10]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08098AD8
	ldr	r1, [pc, #0x68]
	adds	r0, r6, r1
	ldrh	r1, [r0]
	lsls	r1, r1, #0x14
	lsrs	r1, r1, #0x14
	adds	r0, r6, #0
	movs	r2, #0
	adds	r3, r4, #0
	bl	func_08098C18
	adds	r0, r6, #0
	bl	func_080CD0B0
	ldr	r2, [sp, #0x18]
	cmp	r2, #0
	bne	.L08095D84
	b	.L08095924
.L08095D84:
	movs	r3, #0xc8
	lsls	r3, r3, #2
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r0, #0xc2
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	ldr	r4, [sp, #8]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L08095DBA
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08095DBA:
	adds	r0, r4, #0
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000035A
	.size func_08095860, .-func_08095860

@ ------------------------------------------------------------
@ func_08095DD0  @ ROM 0x095DD0  (2162 bytes, 170 ins)  [Stan: func_080962F0 @ 080962F0]
@   refs: 0x08095EFC, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08095DD0
	.type func_08095DD0, %function
func_08095DD0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc4
	adds	r6, r0, #0
	movs	r0, #0
	str	r0, [sp, #0xa0]
	movs	r1, #0
	str	r1, [sp, #0xa4]
	add	r0, sp, #4
	add	r2, sp, #0xa0
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r0, #0xba
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r0, r6, #0
	bl	func_08099120
	adds	r0, r6, #0
	bl	func_08008920
	add	r1, sp, #0x84
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	ldr	r0, [sp, #0xa0]
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x80]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xc
	bl	func_08009308
	add	r5, sp, #0x88
	str	r4, [r5]
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	add	r2, sp, #0xa0
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08096644
	movs	r4, #0
	str	r4, [sp, #0xa8]
	movs	r0, #1
	str	r0, [sp, #0xac]
	movs	r1, #0
	str	r1, [sp, #0xb0]
	movs	r2, #1
	rsbs	r2, r2, #0
	str	r2, [sp, #0xb4]
	ldr	r4, [pc, #0x54]
	adds	r1, r6, r4
	movs	r0, #0xc8
	strh	r0, [r1]
	ldr	r0, [r5]
	ldr	r1, [pc, #0x50]
	adds	r0, #0xc
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r5]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r0, [pc, #0x38]
	adds	r1, r6, r0
	movs	r0, #2
	strb	r0, [r1]
	movs	r1, #0
	str	r1, [sp, #0xb8]
.L08095EC6:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r0, [sp, #0xa4]
	cmp	r0, #4
	bls	.L08095EDA
	b	.L080965D0
.L08095EDA:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E4FC0
	.word	0x00002B90
	.word	0x00000362
	.word	0x00000889
	.word	0x000033D2
	.word	0x08095EFC
	.word	0x08095F10
	.word	0x08095F24
	.word	0x08096578
	.word	0x08096598
	.word	0x080965C0
	.word	0x68019822
	.word	0x43084248
	.word	0xDA002800
	.word	0x2201E358
	.word	0xE3559229
	.word	0x4C0F2700
	.word	0x24001935
	.word	0xF7721C30
	.word	0x0A00FCD5
	.word	0x40012102
	.word	0xD1072900
	.word	0xF7721C30
	.word	0x0A00FCCD
	.word	0x40012101
	.word	0xD0002900
	.word	0x2C002401
	.word	0x2000D00A
	.word	0x2903992A
	.word	0x2004DC00
	.word	0x2201902A
	.word	0xE05B922B
	.word	0x00002B90
	.word	0xF7721C30
	.word	0x2110FCB7
	.word	0x28004008
	.word	0x9C2AD009
	.word	0xDC022C06
	.word	0x30011C20
	.word	0x2000E000
	.word	0x902C902A
	.word	0x1C30E048
	.word	0xFCA6F772
	.word	0x40082120
	.word	0xD0062800
	.word	0x2800982A
	.word	0x3801DD01
	.word	0x2007E7F0
	.word	0x1C30E7EE
	.word	0xFC98F772
	.word	0x40082180
	.word	0xD03B2800
	.word	0x3101992B
	.word	0x2902912B
	.word	0x2200DD1B
	.word	0x9C2A922B
	.word	0xDD292C03
	.word	0x18314803
	.word	0x28077808
	.word	0x3001D804
	.word	0xE0027008
	.word	0x00002B90
	.word	0x70282000
	.word	0xF0001C30
	.word	0x7828FB2F
	.word	0xD1172800
	.word	0x912C992A
	.word	0x922A2204
	.word	0x7828E012
	.word	0xD10F2800
	.word	0x2C019C2B
	.word	0x4909D10C
	.word	0x68011870
	.word	0x922A9A2C
	.word	0xDC052903
	.word	0x38041C10
	.word	0xDC014281
	.word	0x912A3103
	.word	0x30941C30
	.word	0xF77221CB
	.word	0xE049FDA7
	.word	0x00002BA0
	.word	0xF7721C30
	.word	0x2140FC55
	.word	0x28004008
	.word	0x9C2BD040
	.word	0x942B3C01
	.word	0xDA2A2C00
	.word	0x902B2002
	.word	0x2903992A
	.word	0x4A04DD31
	.word	0x780818B1
	.word	0xD0052800
	.word	0x70083801
	.word	0x0000E003
	.word	0x00002B90
	.word	0x70282008
	.word	0xF0001C30
	.word	0x7828FAEB
	.word	0xD10F2800
	.word	0x19304C06
	.word	0x982C6801
	.word	0x2903902A
	.word	0x3804DC17
	.word	0xDC144281
	.word	0x912A3103
	.word	0x0000E011
	.word	0x00002BA0
	.word	0x912A992C
	.word	0x9A2AE00B
	.word	0xDD082A03
	.word	0x28007828
	.word	0x9C2BD105
	.word	0xD1022C00
	.word	0x2004922C
	.word	0x1C30902A
	.word	0x21CB3094
	.word	0xFD5CF772
	.word	0x1870490E
	.word	0x18809A2B
	.word	0x20077801
	.word	0x1B009C2A
	.word	0x20014101
	.word	0x29004001
	.word	0x2701D000
	.word	0xD1002F00
	.word	0x982BE725
	.word	0xD00B2800
	.word	0x39011C01
	.word	0x20030089
	.word	0x40109A2A
	.word	0x1C4F1809
	.word	0x0000E003
	.word	0x00002BA4
	.word	0x20042700
	.word	0x40209C2A
	.word	0x01011080
	.word	0x4A181A09
	.word	0x189A00BB
	.word	0x781000C9
	.word	0x24D81809
	.word	0x193000A4
	.word	0x78518001
	.word	0x18B04A13
	.word	0x4C138001
	.word	0x78291935
	.word	0x9A2B00C9
	.word	0x18800050
	.word	0x9C2A1809
	.word	0x982D1909
	.word	0xD1004288
	.word	0x912DE0A5
	.word	0xD1002A00
	.word	0xAC23E09C
	.word	0x93301C20
	.word	0xFF3CF778
	.word	0x9B3046A0
	.word	0x2903992A
	.word	0x782ADD0C
	.word	0x1C301E7B
	.word	0xF0004641
	.word	0xE00BFC1D
	.word	0x08118A20
	.word	0x00000362
	.word	0x00002B90
	.word	0x4A101998
	.word	0x68001880
	.word	0x60204644
	.word	0xF7784640
	.word	0x0600FF61
	.word	0x2F000E07
	.word	0x4640D168
	.word	0xFFB2F778
	.word	0x28000600
	.word	0x4640D048
	.word	0xFF6CF778
	.word	0xD10B2800
	.word	0x1C20AC24
	.word	0xF7784641
	.word	0x1C20FF69
	.word	0xFD70F777
	.word	0x0000E00A
	.word	0x00002BAC
	.word	0xF7784640
	.word	0x1C01FF81
	.word	0x7001A826
	.word	0xFEB4F777
	.word	0xF03D1C05
	.word	0x1C04F8AD
	.word	0xD9002C7F
	.word	0xA801247F
	.word	0x1C221C29
	.word	0xFFB2F03C
	.word	0x19004668
	.word	0x70073004
	.word	0x4680480E
	.word	0xF03DA801
	.word	0x466FF89B
	.word	0x3704183F
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF03D4640
	.word	0x1C04F891
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C224641
	.word	0xFF96F03C
	.word	0x20001939
	.word	0xAD017008
	.word	0x0000E01D
	.word	0x08100948
	.word	0xF7784640
	.word	0x2800FF23
	.word	0xAC24D109
	.word	0x46411C20
	.word	0xFF20F778
	.word	0xF7771C20
	.word	0x1C05FDB5
	.word	0x4640E00B
	.word	0xFF3AF778
	.word	0x46681C01
	.word	0x70013099
	.word	0xFEAAF777
	.word	0xE0001C05
	.word	0x2D002500
	.word	0x1C34D00C
	.word	0x1C203480
	.word	0xF7BA2104
	.word	0x1C20FCD7
	.word	0x22001C29
	.word	0xF7BA2300
	.word	0xE004FC69
	.word	0x30801C30
	.word	0xF7BA491A
	.word	0x1C30FC45
	.word	0xFB20F772
	.word	0x40082101
	.word	0xD1002800
	.word	0x992BE0CE
	.word	0xD1002900
	.word	0x3901E0C4
	.word	0x20030089
	.word	0x40109A2A
	.word	0x2A03180F
	.word	0xE0A0DC00
	.word	0x1C28AD23
	.word	0xFE86F778
	.word	0x1834480D
	.word	0x1C307822
	.word	0x1C3B1C29
	.word	0xFB6AF000
	.word	0x1870490A
	.word	0x19007824
	.word	0x41397801
	.word	0x40012001
	.word	0x290046A8
	.word	0xE081D000
	.word	0x22942700
	.word	0x46911992
	.word	0x0000E007
	.word	0x081005D8
	.word	0x00002B90
	.word	0x00002BA7
	.word	0x2F073701
	.word	0x00BCDC70
	.word	0x1860491B
	.word	0xF7781830
	.word	0x0600FE9D
	.word	0x280046A2
	.word	0x4645D0F2
	.word	0xF7781C28
	.word	0x0600FE95
	.word	0xD15D2800
	.word	0xF7781C28
	.word	0x0600FEE7
	.word	0xD1552800
	.word	0xF7781C28
	.word	0x2800FEA1
	.word	0xAC25D120
	.word	0x1C291C20
	.word	0xFE9EF778
	.word	0xF7771C20
	.word	0x0400FCB9
	.word	0x46520C03
	.word	0x4C081990
	.word	0x68291900
	.word	0x6FB06001
	.word	0x21014A06
	.word	0x1C399100
	.word	0xFBD4F034
	.word	0x1C291C30
	.word	0xFB7EF000
	.word	0x0000E0E2
	.word	0x00002BB0
	.word	0x083ED9FC
	.word	0xF7784640
	.word	0x1C01FEA1
	.word	0x309A4668
	.word	0xF7777001
	.word	0x0600FDFF
	.word	0xD0212800
	.word	0xF7784640
	.word	0x1C01FE95
	.word	0x309B4668
	.word	0xF7777001
	.word	0x0400FDDD
	.word	0x19A00C03
	.word	0x18404908
	.word	0x68114642
	.word	0x6FB06001
	.word	0x21014A06
	.word	0x1C399100
	.word	0xFBA6F034
	.word	0x46411C30
	.word	0xFB50F000
	.word	0x0000E0B4
	.word	0x00002BB0
	.word	0x083ED9FC
	.word	0xE0294648
	.word	0xE0274648
	.word	0xE0254648
	.word	0xE0234648
	.word	0x1C291C30
	.word	0xFBEEF000
	.word	0x30941C30
	.word	0x00B8E0A1
	.word	0x19004C0A
	.word	0x1C201834
	.word	0xFE22F778
	.word	0x28000600
	.word	0x1C30D110
	.word	0xF0001C21
	.word	0x1C30FBDD
	.word	0x49043080
	.word	0xFB7CF7BA
	.word	0x30941C30
	.word	0x0000E08B
	.word	0x00002BB0
	.word	0x081005D8
	.word	0x30941C30
	.word	0xF77221C7
	.word	0xE0C9FB9D
	.word	0xF7721C30
	.word	0x2102FA49
	.word	0x28004008
	.word	0x2002D010
	.word	0x21039028
	.word	0x1C309129
	.word	0x49043080
	.word	0xFB5EF7BA
	.word	0x30941C30
	.word	0xF77221C6
	.word	0xE0B3FB87
	.word	0x081005D8
	.word	0xF7721C30
	.word	0x2108FA31
	.word	0x28004008
	.word	0xE0A9D100
	.word	0x22D72500
	.word	0x18B00092
	.word	0x24947005
	.word	0x46A119A4
	.word	0x19801C10
	.word	0x490E4680
	.word	0x46AA1874
	.word	0x2207AF23
	.word	0x1C20922F
	.word	0xFDD4F778
	.word	0x28000600
	.word	0x1C20D12A
	.word	0xFDE6F778
	.word	0xD10F2800
	.word	0x1C211C38
	.word	0xFDE4F778
	.word	0xF7771C38
	.word	0x4A03FBE9
	.word	0x445118B1
	.word	0xE00F3001
	.word	0x00002BB0
	.word	0x0000034A
	.word	0xF7781C20
	.word	0x1C01FDF7
	.word	0x7001A827
	.word	0xFD28F777
	.word	0x18B14A18
	.word	0x30AC4451
	.word	0x20018008
	.word	0x464240A8
	.word	0x43087811
	.word	0x20027010
	.word	0x35014482
	.word	0x992F3404
	.word	0x912F3901
	.word	0xDAC82900
	.word	0xD01F2D00
	.word	0x32801C32
	.word	0x2D07490D
	.word	0x2300DC09
	.word	0x4C0A0068
	.word	0x19801900
	.word	0x30028003
	.word	0x2D073501
	.word	0x1C10DDFA
	.word	0xFAF2F7BA
	.word	0x90282001
	.word	0x91292103
	.word	0x21C54648
	.word	0xFB18F772
	.word	0x0000E044
	.word	0x0000034A
	.word	0x081005D8
	.word	0x18B14A07
	.word	0x200A2200
	.word	0x4C068008
	.word	0x70021930
	.word	0x21C74648
	.word	0xFB06F772
	.word	0x90292002
	.word	0x0000E030
	.word	0x000033D4
	.word	0x000033D2
	.word	0x18704906
	.word	0x06007800
	.word	0x28021600
	.word	0x2201D124
	.word	0x922D4252
	.word	0x94292401
	.word	0x0000E01E
	.word	0x000033D2
	.word	0x49089822
	.word	0x2201300C
	.word	0xF7722301
	.word	0x1C30FEED
	.word	0xF9CEF772
	.word	0x99226882
	.word	0xF03C6912
	.word	0x2004FD8B
	.word	0xE0099029
	.word	0x00000889
	.word	0x68019822
	.word	0x43084248
	.word	0xDB012800
	.word	0x912E2101
.L080965D0:
	adds	r0, r6, #0
	bl	func_080995B0
	adds	r0, r6, #0
	bl	func_080CD0B0
	adds	r0, r6, #0
	bl	func_080977F4
	ldr	r2, [sp, #0xb8]
	cmp	r2, #0
	bne	.L080965EA
	b	.L08095EC6
.L080965EA:
	movs	r0, #0xba
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r5, #0
	str	r5, [r4, #4]
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r6, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	str	r5, [r4, #4]
	ldr	r4, [sp, #0xa0]
	ldr	r1, [sp, #0x88]
	cmp	r1, #0
	beq	.L08096630
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08096630:
	adds	r0, r4, #0
	add	sp, #0xc4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08095DD0, .-func_08095DD0

@ ------------------------------------------------------------
@ func_08096644  @ ROM 0x096644  (860 bytes, 373 ins)  [Stan: func_08096B88 @ 08096B88]
@   refs: 0x08118A44, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08096644
	.type func_08096644, %function
func_08096644:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	adds	r5, r0, #0
	movs	r0, #8
	mov	r8, r0
	add	r0, sp, #4
	bl	func_0800EFCC
	ldr	r1, [pc, #0x4c]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0809666E
	ldr	r2, [pc, #0x48]
	adds	r0, r5, r2
	ldr	r0, [r0]
	mov	r8, r0
.L0809666E:
	movs	r6, #0
	add	r3, sp, #0xc
	mov	sl, r3
	cmp	r6, r8
	bge	.L08096706
.L08096678:
	ldr	r4, [pc, #0x30]
	adds	r0, r5, r4
	ldrb	r2, [r0]
	adds	r0, r5, #0
	add	r1, sp, #4
	adds	r3, r6, #0
	bl	func_080969A4
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080966F8
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080966B4
	movs	r3, #0xb0
	lsls	r3, r3, #1
	b	.L080966E4
	.word	0x2B900000
	.word	0x2BA00000
	.byte	0x00
	.byte	0x00
.L080966B4:
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	bne	.L080966D0
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DCC0
	b	.L080966E0
.L080966D0:
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0x1c
	strb	r1, [r0]
	bl	func_0800DF64
.L080966E0:
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
.L080966E4:
	ldr	r0, [r5, #0x7c]
	str	r7, [sp]
	adds	r1, r6, #0
	ldr	r2, [pc, #8]
	bl	func_080CBF38
	b	.L08096700
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L080966F8:
	ldr	r0, [r5, #0x7c]
	adds	r1, r6, #0
	bl	func_080CC5FC
.L08096700:
	adds	r6, #1
	cmp	r6, r8
	blt	.L08096678
.L08096706:
	mov	r6, r8
	cmp	r6, #7
	bgt	.L0809671C
	mov	r4, r8
.L0809670E:
	ldr	r0, [r5, #0x7c]
	adds	r1, r4, #0
	bl	func_080CC5FC
	adds	r4, #1
	cmp	r4, #7
	ble	.L0809670E
.L0809671C:
	ldr	r7, [pc, #0x10]
	adds	r0, r5, r7
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08096738
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrh	r0, [r0]
	b	.L0809673A
	.word	0x2B900000
	.word	0x2BA00000
	.byte	0x00
	.byte	0x00
.L08096738:
	movs	r0, #8
.L0809673A:
	adds	r4, r0, #0
	ldr	r2, [pc, #0xec]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	movs	r1, #3
	cmp	r0, #0
	bne	.L0809674A
	ldr	r1, [pc, #0xe4]
.L0809674A:
	mov	r8, r1
	movs	r3, #0
	cmp	r3, r4
	bge	.L08096792
	ldr	r6, [pc, #0xe0]
	mov	sb, r6
	ldr	r6, [pc, #0xd8]
	ldr	r7, [pc, #0xdc]
.L0809675A:
	adds	r3, #1
	lsls	r0, r3, #2
	add	r0, sb
	ldrb	r1, [r0]
	adds	r1, #0xf
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldrb	r2, [r0, #1]
	adds	r0, r1, #1
	lsls	r0, r0, #1
	lsls	r2, r2, #6
	adds	r0, r0, r7
	adds	r0, r2, r0
	adds	r0, r0, r5
	lsls	r1, r1, #1
	adds	r1, r1, r7
	adds	r2, r2, r1
	adds	r2, r2, r5
	movs	r1, #1
.L08096780:
	strh	r6, [r2]
	strh	r6, [r0]
	adds	r0, #0x40
	adds	r2, #0x40
	subs	r1, #1
	cmp	r1, #0
	bge	.L08096780
	cmp	r3, r4
	blt	.L0809675A
.L08096792:
	cmp	r4, #7
	bhi	.L080967DA
	adds	r3, r4, #0
	cmp	r3, #7
	bgt	.L080967DA
	ldr	r7, [pc, #0x94]
	movs	r4, #3
	ldr	r6, [pc, #0x94]
.L080967A2:
	adds	r3, #1
	lsls	r0, r3, #2
	adds	r0, r0, r7
	ldrb	r1, [r0]
	adds	r1, #0xf
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldrb	r2, [r0, #1]
	adds	r0, r1, #1
	lsls	r0, r0, #1
	lsls	r2, r2, #6
	adds	r0, r0, r6
	adds	r0, r2, r0
	adds	r0, r0, r5
	lsls	r1, r1, #1
	adds	r1, r1, r6
	adds	r2, r2, r1
	adds	r2, r2, r5
	movs	r1, #1
.L080967C8:
	strh	r4, [r2]
	strh	r4, [r0]
	adds	r0, #0x40
	adds	r2, #0x40
	subs	r1, #1
	cmp	r1, #0
	bge	.L080967C8
	cmp	r3, #7
	ble	.L080967A2
.L080967DA:
	movs	r1, #0
	ldr	r7, [pc, #0x5c]
	adds	r0, r5, r7
.L080967E0:
	mov	r2, r8
	strh	r2, [r0]
	strh	r2, [r0, #2]
	adds	r0, #0x40
	adds	r1, #1
	cmp	r1, #1
	ble	.L080967E0
	adds	r0, r5, #0
	bl	func_08008918
	str	r0, [sp, #0x28]
	ldr	r3, [pc, #0x40]
	adds	r1, r5, r3
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x40]
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F14
	mov	sb, sl
	ldr	r4, [sp, #0x28]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	cmp	r1, r0
	beq	.L08096844
	cmp	r1, #0
	beq	.L08096822
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r6, r7}
	stm	r0!, {r2, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08096822:
	ldr	r3, [sp, #0x28]
	ldr	r0, [r3, #4]
	adds	r0, #0x10
	str	r0, [r3, #4]
	b	.L08096918
	.word	0x00002B90
	.word	0x0000101C
	.word	0x08118A44
	.word	0x00002BD0
	.word	0x00002C32
	.word	0x0600F800
.L08096844:
	str	r1, [sp, #0x2c]
	movs	r0, #1
	str	r0, [sp, #0x24]
	ldr	r4, [sp, #0x28]
	ldr	r1, [r4]
	ldr	r6, [sp, #0x2c]
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x20]
	add	r2, sp, #0x24
	add	r0, sp, #0x20
	cmp	r4, #1
	bhs	.L08096860
	adds	r0, r2, #0
.L08096860:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08096882
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0809687C
	mov	r0, sl
	bl	func_080D3378
.L0809687C:
	ldr	r7, [sp, #0x28]
	ldr	r1, [r7]
	b	.L08096886
.L08096882:
	movs	r0, #0
	mov	sl, r0
.L08096886:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	r3, r8
	b	.L080968A4
.L08096890:
	cmp	r3, #0
	beq	.L080968A0
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080968A0:
	adds	r2, #0x10
	adds	r3, #0x10
.L080968A4:
	ldr	r0, [sp, #0x2c]
	cmp	r2, r0
	bne	.L08096890
	adds	r4, r3, #0
	ldr	r0, [sp, #0x24]
	cmp	r0, #1
	bne	.L080968C6
	cmp	r4, #0
	beq	.L080968C2
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080968C2:
	adds	r4, #0x10
	b	.L080968EE
.L080968C6:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080968EC
.L080968CE:
	cmp	r2, #0
	beq	.L080968DE
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080968DE:
	movs	r6, #1
	rsbs	r6, r6, #0
	add	ip, r6
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L080968CE
.L080968EC:
	adds	r4, r2, #0
.L080968EE:
	ldr	r0, [sp, #0x28]
	ldr	r2, [r0, #4]
	ldr	r1, [r0]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08096900
.L080968FA:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L080968FA
.L08096900:
	cmp	r1, #0
	beq	.L0809690A
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0809690A:
	mov	r0, sl
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x28]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L08096918:
	ldr	r4, [pc, #0x4c]
	adds	r3, r5, r4
	ldrb	r1, [r3]
	ldr	r6, [pc, #0x4c]
	adds	r0, r5, r6
	movs	r2, #0
	strb	r1, [r0]
	ldr	r7, [pc, #0x48]
	adds	r1, r5, r7
	movs	r0, #0xd
	strb	r0, [r1]
	ldr	r1, [pc, #0x44]
	adds	r0, r5, r1
	movs	r6, #8
	strb	r6, [r0]
	ldr	r7, [pc, #0x40]
	adds	r4, r5, r7
	strb	r2, [r4]
	ldr	r0, [pc, #0x3c]
	adds	r2, r5, r0
	movs	r0, #0xff
	strb	r0, [r2]
	adds	r7, #2
	adds	r1, r5, r7
	movs	r0, #1
	rsbs	r0, r0, #0
	strb	r0, [r1]
	ldrb	r0, [r3]
	cmp	r0, #0
	bne	.L08096990
	strb	r6, [r4]
	ldr	r1, [pc, #0x28]
	adds	r0, r5, r1
	ldr	r0, [r0]
	cmp	r0, #2
	beq	.L08096984
	cmp	r0, #4
	beq	.L08096988
	b	.L08096990
	.word	0x2B900000
	.word	0x03690000
	.word	0x036A0000
	.word	0x036B0000
	.word	0x2BA40000
	.word	0x2BA50000
	.word	0x2BA00000
	.byte	0x00
	.byte	0x00
.L08096984:
	movs	r0, #0xfc
	strb	r0, [r2]
.L08096988:
	ldr	r2, [pc, #0x14]
	adds	r1, r5, r2
	movs	r0, #0xf0
	strb	r0, [r1]
.L08096990:
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00002BA6
	.size func_08096644, .-func_08096644

@ ------------------------------------------------------------
@ func_080969A4  @ ROM 0x0969A4  (202 bytes, 88 ins)  [Stan: func_08096EE8 @ 08096EE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080969A4
	.type func_080969A4, %function
func_080969A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r7, r1, #0
	adds	r6, r2, #0
	adds	r5, r3, #0
	movs	r0, #0
	mov	r8, r0
	cmp	r6, #0
	bne	.L080969F2
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	ldr	r0, [r0]
	cmp	r5, r0
	bge	.L080969E8
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [r7]
	movs	r0, #1
	mov	r8, r0
	b	.L08096A60
	.word	0x00002BA0
	.word	0x00001C38
.L080969E8:
	mov	r0, sp
	bl	func_0800EFCC
	ldr	r0, [sp]
	b	.L08096A5E
.L080969F2:
	adds	r0, r4, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C028
	subs	r1, r6, #1
	lsls	r1, r1, #3
	adds	r1, r1, r5
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, sp
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08096A56
	add	r5, sp, #4
	add	r4, sp, #8
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0800DE98
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #9
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0xa
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	bl	func_0800EFE4
	ldr	r0, [sp, #4]
	str	r0, [r7]
	mov	r0, sp
	bl	func_0800DED0
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	mov	r8, r0
	b	.L08096A60
.L08096A56:
	add	r0, sp, #4
	bl	func_0800EFCC
	ldr	r0, [sp, #4]
.L08096A5E:
	str	r0, [r7]
.L08096A60:
	mov	r0, r8
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080969A4, .-func_080969A4

@ ------------------------------------------------------------
@ func_08096A70  @ ROM 0x096A70  (352 bytes, 152 ins)  [Stan: func_08096FB4 @ 08096FB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08096A70
	.type func_08096A70, %function
func_08096A70:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	r8, r0
	adds	r5, r1, #0
	mov	r0, sp
	bl	func_0800EFCC
	ldr	r0, [pc, #0x20]
	mov	sb, r0
	adds	r0, r5, #0
	bl	func_0800F07C
	adds	r6, r0, #0
	cmp	r6, #0
	bne	.L08096AAC
	add	r4, sp, #4
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DC94
	b	.L08096ABC
	.word	0x0000FFFF
.L08096AAC:
	adds	r0, r5, #0
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DF34
.L08096ABC:
	mov	sl, r0
	movs	r5, #0
	ldr	r7, [pc, #0x38]
	add	r7, r8
.L08096AC4:
	mov	r0, r8
	mov	r1, sp
	movs	r2, #0
	adds	r3, r5, #0
	bl	func_080969A4
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08096B38
	mov	r0, sp
	bl	func_0800F07C
	cmp	r0, r6
	bne	.L08096B38
	cmp	r6, #0
	bne	.L08096B00
	add	r4, sp, #4
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DC94
	b	.L08096B12
	.word	0x00002BA7
.L08096B00:
	mov	r0, sp
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #9
	strb	r1, [r0]
	bl	func_0800DF34
.L08096B12:
	cmp	r0, sl
	bne	.L08096B38
	movs	r0, #1
	lsls	r0, r5
	ldrb	r1, [r7]
	orrs	r0, r1
	strb	r0, [r7]
	mov	r2, sb
	lsls	r1, r2, #0x10
	asrs	r0, r1, #0x10
	movs	r2, #1
	rsbs	r2, r2, #0
	cmp	r0, r2
	bne	.L08096B34
	lsls	r0, r5, #0x10
	lsrs	r0, r0, #0x10
	b	.L08096B36
.L08096B34:
	lsrs	r0, r1, #0x10
.L08096B36:
	mov	sb, r0
.L08096B38:
	adds	r5, #1
	cmp	r5, #7
	ble	.L08096AC4
	cmp	r6, #0
	bne	.L08096BBA
	movs	r6, #8
.L08096B44:
	adds	r0, r6, #0
	cmp	r6, #0
	bge	.L08096B4C
	adds	r0, r6, #7
.L08096B4C:
	asrs	r5, r0, #3
	lsls	r0, r5, #3
	subs	r7, r6, r0
	mov	r0, r8
	mov	r1, sp
	adds	r2, r5, #0
	adds	r3, r7, #0
	bl	func_080969A4
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08096BB4
	add	r4, sp, #4
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DC94
	movs	r1, #0
	cmp	sl, r0
	bne	.L08096B82
	movs	r1, #1
.L08096B82:
	cmp	r1, #0
	beq	.L08096BB4
	ldr	r2, [pc, #0x24]
	add	r2, r8
	adds	r2, r2, r5
	movs	r0, #1
	lsls	r0, r7
	ldrb	r1, [r2]
	orrs	r0, r1
	strb	r0, [r2]
	mov	r0, sb
	lsls	r1, r0, #0x10
	asrs	r0, r1, #0x10
	movs	r2, #1
	rsbs	r2, r2, #0
	cmp	r0, r2
	bne	.L08096BB0
	lsls	r0, r6, #0x10
	lsrs	r0, r0, #0x10
	b	.L08096BB2
	.word	0x2BA70000
	.byte	0x00
	.byte	0x00
.L08096BB0:
	lsrs	r0, r1, #0x10
.L08096BB2:
	mov	sb, r0
.L08096BB4:
	adds	r6, #1
	cmp	r6, #0x47
	ble	.L08096B44
.L08096BBA:
	mov	r1, sb
	lsls	r0, r1, #0x10
	asrs	r0, r0, #0x10
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08096A70, .-func_08096A70

@ ------------------------------------------------------------
@ func_08096BD0  @ ROM 0x096BD0  (406 bytes, 170 ins)  [Stan: func_08097114 @ 08097114]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08096BD0
	.type func_08096BD0, %function
func_08096BD0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	mov	sb, r0
	adds	r5, r1, #0
	mov	r0, sp
	bl	func_0800EFCC
	adds	r0, r5, #0
	bl	func_0800F07C
	mov	r8, r0
	cmp	r0, #0
	bne	.L08096C04
	add	r4, sp, #4
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DC94
	b	.L08096C14
.L08096C04:
	adds	r0, r5, #0
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	func_0800DF34
.L08096C14:
	mov	sl, r0
	movs	r4, #0
	add	r6, sp, #4
	ldr	r5, [pc, #0x3c]
	add	r5, sb
.L08096C1E:
	mov	r0, sb
	mov	r1, sp
	movs	r2, #0
	adds	r3, r4, #0
	bl	func_080969A4
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08096C7C
	mov	r0, sp
	bl	func_0800F07C
	cmp	r0, r8
	bne	.L08096C7C
	mov	r0, r8
	cmp	r0, #0
	bne	.L08096C5C
	adds	r0, r6, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r6, #0
	bl	func_0800DC94
	b	.L08096C6E
	.word	0x2BA70000
	.byte	0x00
	.byte	0x00
.L08096C5C:
	mov	r0, sp
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0xd
	strb	r1, [r0]
	bl	func_0800DF34
.L08096C6E:
	cmp	r0, sl
	bne	.L08096C7C
	movs	r1, #1
	lsls	r1, r4
	ldrb	r0, [r5]
	bics	r0, r1
	strb	r0, [r5]
.L08096C7C:
	adds	r4, #1
	cmp	r4, #7
	ble	.L08096C1E
	mov	r1, r8
	cmp	r1, #0
	bne	.L08096CE2
	movs	r5, #8
	add	r7, sp, #4
.L08096C8C:
	adds	r0, r5, #0
	cmp	r5, #0
	bge	.L08096C94
	adds	r0, r5, #7
.L08096C94:
	asrs	r4, r0, #3
	lsls	r0, r4, #3
	subs	r6, r5, r0
	mov	r0, sb
	mov	r1, sp
	adds	r2, r4, #0
	adds	r3, r6, #0
	bl	func_080969A4
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08096CDC
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r7, #0
	bl	func_0800DC94
	movs	r1, #0
	cmp	sl, r0
	bne	.L08096CC8
	movs	r1, #1
.L08096CC8:
	cmp	r1, #0
	beq	.L08096CDC
	ldr	r2, [pc, #0x4c]
	add	r2, sb
	adds	r2, r2, r4
	movs	r1, #1
	lsls	r1, r6
	ldrb	r0, [r2]
	bics	r0, r1
	strb	r0, [r2]
.L08096CDC:
	adds	r5, #1
	cmp	r5, #0x47
	ble	.L08096C8C
.L08096CE2:
	movs	r5, #0
	ldr	r4, [pc, #0x38]
	add	r4, sb
	add	r6, sp, #4
.L08096CEA:
	ldr	r0, [r4]
	str	r0, [sp]
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08096D4E
	mov	r0, sp
	bl	func_0800F07C
	cmp	r0, r8
	bne	.L08096D4E
	mov	r0, r8
	cmp	r0, #0
	bne	.L08096D24
	adds	r0, r6, #0
	mov	r1, sp
	bl	func_0800F084
	adds	r0, r6, #0
	bl	func_0800DC94
	b	.L08096D36
	.word	0x2BA70000
	.word	0x2BB00000
	.byte	0x00
	.byte	0x00
.L08096D24:
	mov	r0, sp
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0xe
	strb	r1, [r0]
	bl	func_0800DF34
.L08096D36:
	cmp	r0, sl
	bne	.L08096D4E
	add	r0, sp, #8
	bl	func_0800EFCC
	ldr	r0, [sp, #8]
	str	r0, [r4]
	mov	r1, sb
	ldr	r0, [r1, #0x78]
	adds	r1, r5, #0
	bl	func_080CB270
.L08096D4E:
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #7
	ble	.L08096CEA
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08096BD0, .-func_08096BD0

@ ------------------------------------------------------------
@ func_08096D68  @ ROM 0x096D68  (836 bytes, 132 ins)  [Stan: func_080972AC @ 080972AC]
@   refs: 0x08096E38, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08096D68
	.type func_08096D68, %function
func_08096D68:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	movs	r0, #0
	mov	r8, r0
	movs	r7, #0
	movs	r1, #1
	str	r1, [sp, #8]
	movs	r2, #0
	mov	sb, r2
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r3, #0xc8
	lsls	r3, r3, #2
	adds	r4, r6, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	movs	r0, #0xd2
	lsls	r0, r0, #2
	adds	r1, r6, r0
	adds	r0, r6, #0
	bl	func_080984A4
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	mov	r2, r8
	str	r2, [r4]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0x54]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x48]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r3, [pc, #0x30]
	adds	r1, r6, r3
	movs	r0, #2
	strb	r0, [r1]
	movs	r0, #0
	mov	sl, r0
.L08096E0A:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	adds	r0, r7, #0
	cmp	r0, #8
	bls	.L08096E1E
	b	.L08097040
.L08096E1E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000033D2
	.word	0x08096E38
	.word	0x08096E5C
	.word	0x08096E88
	.word	0x08096ED0
	.word	0x08096EF8
	.word	0x08096F18
	.word	0x08096FBC
	.word	0x08096FE2
	.word	0x08097008
	.word	0x08097030
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x4A05E0EA
	.word	0x220018B1
	.word	0x80082002
	.word	0x18F04B03
	.word	0x27017002
	.word	0x0000E0E0
	.word	0x000033D4
	.word	0x000033D2
	.word	0x18704908
	.word	0x06007800
	.word	0x28021600
	.word	0xE0D3D000
	.word	0x18B04A05
	.word	0x06007800
	.word	0x28001600
	.word	0x2702D106
	.word	0x0000E00A
	.word	0x000033D2
	.word	0x000033D3
	.word	0xDB032800
	.word	0xDC012802
	.word	0x27074680
	.word	0x30801C30
	.word	0xF7B94901
	.word	0xE0B9FE27
	.word	0x081005D8
	.word	0x49089801
	.word	0x2202300C
	.word	0xF7722301
	.word	0x1C30FA51
	.word	0xFD32F771
	.word	0x99016882
	.word	0xF03C6912
	.word	0x2703F8EF
	.word	0x0000E0A6
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDA002800
	.word	0x1C30E09C
	.word	0x21AD3094
	.word	0xFE32F771
	.word	0x46992378
	.word	0xE0932704
	.word	0x04084649
	.word	0x18804A25
	.word	0x46990C03
	.word	0xDB002800
	.word	0x1C30E08A
	.word	0xFCF8F771
	.word	0x2382466A
	.word	0x1C19015B
	.word	0x80018011
	.word	0x347C1C34
	.word	0x6FF12500
	.word	0xD00A428D
	.word	0xD0082900
	.word	0x00922284
	.word	0x68001888
	.word	0x1C086882
	.word	0xF03C2103
	.word	0x6025F8B7
	.word	0x34781C34
	.word	0x6FB12500
	.word	0xD00A428D
	.word	0xD0082900
	.word	0x009B2384
	.word	0x680018C8
	.word	0x1C086882
	.word	0xF03C2103
	.word	0x6025F8A5
	.word	0x04C921A0
	.word	0x80082000
	.word	0x90022000
	.word	0x49099801
	.word	0x2202300C
	.word	0xF7722301
	.word	0x1C30F9DB
	.word	0xFCD2F771
	.word	0x99016882
	.word	0xF03C6912
	.word	0x2705F88F
	.word	0x0000E046
	.word	0xFFFF0000
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDB3B2800
	.word	0xF0001C30
	.word	0x0400F871
	.word	0x21041400
	.word	0x28034688
	.word	0x2203D001
	.word	0x27064690
	.word	0x4B07E02E
	.word	0x780018F0
	.word	0x16000600
	.word	0xD1272802
	.word	0x30801C30
	.word	0xF7B94903
	.word	0x2707FD8F
	.word	0x0000E020
	.word	0x000033D2
	.word	0x081005D8
	.word	0x49089801
	.word	0x2201300C
	.word	0xF7722301
	.word	0x1C30F9B5
	.word	0xFC96F771
	.word	0x99016882
	.word	0xF03C6912
	.word	0x2708F853
	.word	0x0000E00A
	.word	0x00000889
	.word	0x68019801
	.word	0x43084248
	.word	0xDB012800
	.word	0x46822001
.L08097040:
	ldr	r1, [sp, #8]
	cmp	r1, #0
	beq	.L08097060
	ldr	r2, [pc, #0x64]
	adds	r0, r6, r2
	ldrh	r1, [r0]
	lsls	r1, r1, #0x14
	lsrs	r1, r1, #0x14
	movs	r3, #0xd7
	lsls	r3, r3, #2
	adds	r0, r6, r3
	ldrb	r2, [r0]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_08098C18
.L08097060:
	adds	r0, r6, #0
	bl	func_080CD0B0
	adds	r0, r6, #0
	bl	func_080977F4
	mov	r0, sl
	cmp	r0, #0
	bne	.L08097074
	b	.L08096E0A
.L08097074:
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r0, #0
	str	r0, [r4, #4]
	mov	r4, r8
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0809709A
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0809709A:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000035A
	.size func_08096D68, .-func_08096D68

@ ------------------------------------------------------------
@ func_080970B0  @ ROM 0x0970B0  (420 bytes, 176 ins)  [Stan: func_080975F4 @ 080975F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080970B0
	.type func_080970B0, %function
func_080970B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	adds	r7, r0, #0
	movs	r0, #0xd2
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r7, #0
	adds	r1, r4, #0
	mov	r2, sp
	bl	func_0809725C
	strh	r0, [r4]
	adds	r0, r7, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C028
	mov	sb, r0
	movs	r2, #1
	rsbs	r2, r2, #0
	mov	sl, r2
	ldr	r4, [pc, #0x40]
	adds	r6, r7, r4
	movs	r0, #7
	mov	r8, r0
.L080970F0:
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	adds	r5, r7, #0
	adds	r5, #0x8c
	cmp	r0, #0
	bne	.L08097142
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_08096A70
	lsls	r0, r0, #0x10
	asrs	r1, r0, #0x10
	cmp	r1, sl
	beq	.L08097142
	cmp	r1, #7
	bgt	.L08097134
	ldr	r0, [r5]
	ldr	r2, [pc, #0x18]
	adds	r0, r0, r2
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x14
	bl	func_0800EFCC
	ldr	r0, [sp, #0x14]
	str	r0, [r4]
	b	.L08097142
	.word	0x00002BB0
	.word	0x00001C38
.L08097134:
	subs	r1, #8
	mov	r0, sb
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DF14
.L08097142:
	adds	r6, #4
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	mov	r0, r8
	cmp	r0, #0
	bge	.L080970F0
	movs	r2, #0xd2
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldrh	r0, [r1]
	cmp	r0, #0xab
	bhi	.L080971B0
	add	r6, sp, #0x14
	adds	r1, r0, #0
	subs	r1, #1
	adds	r0, r6, #0
	bl	func_0800DC88
	mov	r0, sp
	ldrh	r1, [r0, #2]
	lsls	r1, r1, #0x18
	asrs	r1, r1, #0x18
	movs	r2, #4
	ldrsb	r2, [r0, r2]
	adds	r0, r6, #0
	bl	func_0800DDEC
	ldr	r5, [r5]
	ldr	r4, [pc, #0x2c]
	adds	r5, r5, r4
	add	r4, sp, #0x18
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x19
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x1a
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	bl	func_0800F390
	b	.L080971C8
	.word	0x1C2C0000
	.byte	0x00
	.byte	0x00
.L080971B0:
	add	r4, sp, #0x1c
	ldrh	r1, [r1]
	subs	r1, #0xac
	adds	r0, r4, #0
	bl	func_0800DF30
	ldr	r0, [r5]
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	ldrb	r1, [r4]
	bl	func_0800F3C8
.L080971C8:
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_080972BC
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	asrs	r2, r0, #0x10
	cmp	r2, #0
	beq	.L080971E8
	movs	r4, #0xd2
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldrh	r1, [r0]
	ldr	r4, [pc, #0x18]
	adds	r0, r7, r4
	strh	r1, [r0]
.L080971E8:
	cmp	r2, #1
	beq	.L08097218
	cmp	r2, #1
	bgt	.L08097200
	cmp	r2, #0
	beq	.L0809720A
	b	.L08097238
	.word	0x1C2C0000
	.word	0x33DC0000
	.byte	0x00
	.byte	0x00
.L08097200:
	cmp	r2, #2
	beq	.L08097224
	cmp	r2, #3
	beq	.L08097230
	b	.L08097238
.L0809720A:
	ldr	r0, [pc, #8]
	adds	r1, r7, r0
	movs	r0, #3
	b	.L08097236
	.word	0x33D40000
	.byte	0x00
	.byte	0x00
.L08097218:
	ldr	r2, [pc, #4]
	adds	r1, r7, r2
	movs	r0, #4
	b	.L08097236
	.word	0x000033D4
.L08097224:
	ldr	r4, [pc, #4]
	adds	r1, r7, r4
	movs	r0, #5
	b	.L08097236
	.word	0x000033D4
.L08097230:
	ldr	r0, [pc, #0x20]
	adds	r1, r7, r0
	movs	r0, #6
.L08097236:
	strh	r0, [r1]
.L08097238:
	ldr	r2, [pc, #0x1c]
	adds	r1, r7, r2
	movs	r0, #0
	strb	r0, [r1]
	lsls	r0, r3, #0x10
	asrs	r0, r0, #0x10
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000033D4
	.word	0x000033D2
	.size func_080970B0, .-func_080970B0

@ ------------------------------------------------------------
@ func_0809725C  @ ROM 0x09725C  (94 bytes, 43 ins)  [Stan: func_080977A0 @ 080977A0]
@   refs: 0x08100C24
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809725C
	.type func_0809725C, %function
func_0809725C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x14
	adds	r4, r2, #0
	mov	r0, sp
	bl	func_08099FC4
	adds	r1, r4, #0
	mov	r0, sp
	ldm	r0!, {r2, r3, r5}
	stm	r1!, {r2, r3, r5}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldrh	r0, [r4]
	cmp	r0, #0
	bne	.L080972B0
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	movs	r3, #0
	ldr	r6, [pc, #0x14]
	ldrh	r5, [r4, #6]
	adds	r2, r6, #2
	adds	r1, r6, #0
.L08097288:
	ldrh	r0, [r1]
	ands	r0, r5
	cmp	r0, #0
	beq	.L0809729C
	ldrh	r0, [r2]
	strh	r0, [r4]
	b	.L080972A6
	.word	0x0C240000
	.byte	0x10
	.byte	0x08
.L0809729C:
	adds	r2, #4
	adds	r1, #4
	adds	r3, #1
	cmp	r3, #7
	ble	.L08097288
.L080972A6:
	ldrh	r0, [r4]
	cmp	r0, #0
	bne	.L080972B0
	ldrh	r0, [r6, #0x22]
	strh	r0, [r4]
.L080972B0:
	ldrh	r0, [r4]
	add	sp, #0x14
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0809725C, .-func_0809725C

@ ------------------------------------------------------------
@ func_080972BC  @ ROM 0x0972BC  (732 bytes, 343 ins)  [Stan: func_08097800 @ 08097800]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080972BC
	.type func_080972BC, %function
func_080972BC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	adds	r7, r0, #0
	mov	sb, r1
	ldrh	r0, [r1]
	subs	r0, #0x9b
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bhi	.L0809731C
	adds	r4, r7, #0
	adds	r4, #0x8c
	ldr	r0, [r4]
	ldr	r1, [pc, #0x34]
	adds	r0, r0, r1
	mov	r2, sb
	ldrh	r1, [r2]
	bl	func_0809A490
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809730E
	ldr	r2, [r4]
	ldr	r3, [pc, #0x24]
	adds	r2, r2, r3
	ldrb	r3, [r2]
	lsls	r1, r3, #0x19
	lsrs	r1, r1, #0x1c
	adds	r1, #1
	movs	r0, #0xf
	ands	r1, r0
	lsls	r1, r1, #3
	movs	r0, #0x79
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r2]
.L0809730E:
	movs	r0, #0
	b	.L08097588
	.word	0x22140000
	.word	0x21C30000
	.byte	0x00
	.byte	0x00
.L0809731C:
	movs	r4, #0
	movs	r6, #0xda
	lsls	r6, r6, #2
	adds	r0, r7, r6
	ldrb	r0, [r0]
	cmp	r4, r0
	bge	.L080973CE
	movs	r0, #0x8c
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r3, [pc, #0x50]
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r6, r7, r1
	movs	r2, #0xcd
	lsls	r2, r2, #2
	adds	r5, r7, r2
.L0809733E:
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, r0, r3
	adds	r1, r5, #0
	adds	r2, r4, #0
	str	r3, [sp, #0x28]
	bl	func_0809A3A8
	ldrh	r0, [r6]
	ldr	r3, [sp, #0x28]
	ldrh	r2, [r5]
	cmp	r0, r2
	bne	.L080973C0
	ldr	r4, [pc, #0x2c]
	adds	r0, r7, r4
	ldrb	r1, [r0]
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	bne	.L080973CE
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, r0, r3
	adds	r1, r6, #0
	bl	func_0809A3F8
	mov	r2, sb
	ldrh	r0, [r2]
	cmp	r0, #0x50
	beq	.L08097394
	cmp	r0, #0x50
	bgt	.L0809738C
	cmp	r0, #0x19
	beq	.L08097394
	b	.L080973B6
	.word	0x00002214
	.word	0x00000347
.L0809738C:
	cmp	r0, #0x7e
	beq	.L08097394
	cmp	r0, #0x8d
	bne	.L080973B6
.L08097394:
	mov	r4, r8
	ldr	r3, [r4]
	ldr	r6, [pc, #0x20]
	adds	r3, r3, r6
	ldrb	r2, [r3]
	lsls	r0, r2, #0x19
	lsrs	r0, r0, #0x1c
	adds	r0, #1
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #3
	movs	r4, #0x79
	rsbs	r4, r4, #0
	adds	r1, r4, #0
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r3]
.L080973B6:
	movs	r0, #1
	b	.L08097588
	.word	0x21C30000
	.byte	0x00
	.byte	0x00
.L080973C0:
	adds	r4, #1
	movs	r1, #0xda
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldrb	r0, [r0]
	cmp	r4, r0
	blt	.L0809733E
.L080973CE:
	movs	r2, #0
	mov	ip, r2
	add	r1, sp, #0x14
	movs	r3, #0xcd
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	movs	r6, #0
	mov	r8, r6
	movs	r0, #0x16
	add	r0, sp, r0
	mov	sl, r0
	ldr	r1, [pc, #0x28]
	adds	r4, r7, r1
	adds	r5, r4, #0
.L080973F2:
	ldrh	r0, [r4]
	cmp	r0, #0
	beq	.L08097422
	movs	r2, #0
	ldrh	r3, [r5]
	mov	r1, sl
.L080973FE:
	adds	r0, r1, #0
	ldrh	r6, [r0]
	cmp	r3, r6
	beq	.L0809741C
	adds	r1, r0, #2
	adds	r2, #1
	cmp	r2, #7
	ble	.L080973FE
.L0809740E:
	cmp	r2, #8
	bne	.L08097422
	movs	r0, #1
	mov	ip, r0
	b	.L08097430
	.word	0x0000034A
.L0809741C:
	movs	r0, #0
	strh	r0, [r1]
	b	.L0809740E
.L08097422:
	adds	r4, #2
	adds	r5, #2
	movs	r1, #1
	add	r8, r1
	mov	r2, r8
	cmp	r2, #7
	ble	.L080973F2
.L08097430:
	movs	r1, #0
	mov	r3, sl
	ldrh	r0, [r3]
	cmp	r0, #0
	beq	.L08097440
	movs	r4, #1
	mov	ip, r4
	b	.L08097454
.L08097440:
	adds	r1, #1
	cmp	r1, #7
	bgt	.L08097454
	lsls	r0, r1, #1
	add	r0, sl
	ldrh	r0, [r0]
	cmp	r0, #0
	beq	.L08097440
	movs	r6, #1
	mov	ip, r6
.L08097454:
	ldr	r1, [pc, #0x20]
	adds	r0, r7, r1
	ldrh	r1, [r0]
	lsls	r1, r1, #0x14
	ldr	r2, [pc, #0x1c]
	adds	r0, r7, r2
	ldrh	r0, [r0]
	lsls	r0, r0, #0x14
	cmp	r1, r0
	beq	.L0809746C
	movs	r3, #1
	mov	ip, r3
.L0809746C:
	mov	r4, ip
	cmp	r4, #0
	bne	.L08097480
	movs	r0, #2
	b	.L08097588
	.word	0x035A0000
	.word	0x03460000
	.byte	0x00
	.byte	0x00
.L08097480:
	movs	r6, #0xcd
	lsls	r6, r6, #2
	adds	r1, r7, r6
	adds	r0, r7, #0
	mov	r2, sp
	bl	func_0809725C
	mov	r0, sb
	movs	r2, #2
	ldrsh	r1, [r0, r2]
	mov	r0, sp
	movs	r3, #2
	ldrsh	r0, [r0, r3]
	subs	r2, r1, r0
	mov	r4, sb
	movs	r6, #4
	ldrsh	r1, [r4, r6]
	mov	r0, sp
	movs	r3, #4
	ldrsh	r0, [r0, r3]
	subs	r1, r1, r0
	movs	r3, #0
	movs	r0, #0xb
	rsbs	r0, r0, #0
	cmp	r2, r0
	bgt	.L080974B8
	adds	r4, r3, #0
	b	.L080974F4
.L080974B8:
	movs	r0, #6
	rsbs	r0, r0, #0
	cmp	r2, r0
	bgt	.L080974C4
	movs	r4, #1
	b	.L080974F4
.L080974C4:
	movs	r0, #2
	rsbs	r0, r0, #0
	cmp	r2, r0
	bgt	.L080974D0
	movs	r4, #2
	b	.L080974F4
.L080974D0:
	movs	r0, #1
	rsbs	r0, r0, #0
	movs	r4, #3
	cmp	r2, r0
	beq	.L080974F4
	movs	r4, #4
	cmp	r2, #0
	beq	.L080974F4
	movs	r4, #5
	cmp	r2, #1
	beq	.L080974F4
	movs	r4, #6
	cmp	r2, #5
	ble	.L080974F4
	movs	r4, #8
	cmp	r2, #0xa
	bgt	.L080974F4
	movs	r4, #7
.L080974F4:
	movs	r0, #0xb
	rsbs	r0, r0, #0
	cmp	r1, r0
	bgt	.L08097506
	movs	r3, #0x11
	cmp	r4, #8
	bne	.L0809757A
	movs	r3, #0x10
	b	.L0809757A
.L08097506:
	movs	r0, #6
	rsbs	r0, r0, #0
	cmp	r1, r0
	bgt	.L08097518
	movs	r3, #0xf
	cmp	r4, #7
	bne	.L0809757A
	movs	r3, #0xe
	b	.L0809757A
.L08097518:
	movs	r0, #2
	rsbs	r0, r0, #0
	cmp	r1, r0
	bgt	.L0809752A
	movs	r3, #0xd
	cmp	r4, #6
	bne	.L0809757A
	movs	r3, #0xc
	b	.L0809757A
.L0809752A:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bne	.L0809753C
	movs	r3, #0xb
	cmp	r4, #5
	bne	.L0809757A
	movs	r3, #0xa
	b	.L0809757A
.L0809753C:
	cmp	r1, #0
	bne	.L0809754A
	movs	r3, #9
	cmp	r4, #4
	bne	.L0809757A
	movs	r3, #8
	b	.L0809757A
.L0809754A:
	cmp	r1, #1
	bne	.L08097558
	movs	r3, #7
	cmp	r4, #3
	bne	.L0809757A
	movs	r3, #6
	b	.L0809757A
.L08097558:
	cmp	r1, #5
	bgt	.L08097566
	movs	r3, #5
	cmp	r4, #2
	bne	.L0809757A
	movs	r3, #4
	b	.L0809757A
.L08097566:
	cmp	r1, #0xa
	bgt	.L08097574
	movs	r3, #3
	cmp	r4, #1
	bne	.L0809757A
	movs	r3, #2
	b	.L0809757A
.L08097574:
	rsbs	r0, r4, #0
	orrs	r0, r4
	lsrs	r3, r0, #0x1f
.L0809757A:
	ldr	r6, [pc, #0x1c]
	adds	r0, r7, r6
	strb	r4, [r0]
	ldr	r1, [pc, #0x18]
	adds	r0, r7, r1
	strb	r3, [r0]
	movs	r0, #3
.L08097588:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000033DE
	.word	0x000033DF
	.size func_080972BC, .-func_080972BC

@ ------------------------------------------------------------
@ func_080975A0  @ ROM 0x0975A0  (590 bytes, 244 ins)  [Stan: func_08097AE4 @ 08097AE4]
@   refs: 0x080E4FC0, 0x081005D8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080975A0
	.type func_080975A0, %function
func_080975A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	movs	r0, #0
	mov	sb, r0
	movs	r7, #0
	adds	r0, r6, #0
	bl	func_0800872C
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r4, r6, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	mov	r2, r8
	cmp	r2, #0
	bne	.L080975E4
	movs	r0, #0xd2
	lsls	r0, r0, #2
	adds	r1, r6, r0
	adds	r0, r6, #0
	bl	func_080984A4
	b	.L080975F0
.L080975E4:
	movs	r2, #0xcd
	lsls	r2, r2, #2
	adds	r1, r6, r2
	adds	r0, r6, #0
	bl	func_080984A4
.L080975F0:
	adds	r0, r6, #0
	bl	func_08008920
	mov	r1, sp
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x50]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x44]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	ldr	r0, [pc, #0x2c]
	adds	r1, r6, r0
	movs	r0, #2
	strb	r0, [r1]
	movs	r4, #0
.L0809764C:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	adds	r0, r7, #0
	cmp	r0, #1
	beq	.L080976B8
	cmp	r0, #1
	bgt	.L08097674
	cmp	r0, #0
	beq	.L0809767E
	b	.L08097766
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000033D2
.L08097674:
	cmp	r0, #2
	beq	.L08097722
	cmp	r0, #3
	beq	.L08097758
	b	.L08097766
.L0809767E:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08097766
	mov	r1, r8
	cmp	r1, #0
	bne	.L0809769C
	ldr	r2, [pc, #4]
	adds	r1, r6, r2
	movs	r0, #8
	b	.L080976A2
	.word	0x000033D4
.L0809769C:
	ldr	r0, [pc, #0x10]
	adds	r1, r6, r0
	movs	r0, #9
.L080976A2:
	strh	r0, [r1]
	ldr	r2, [pc, #0xc]
	adds	r1, r6, r2
	movs	r0, #0
	strb	r0, [r1]
	movs	r7, #1
	b	.L08097766
	.word	0x000033D4
	.word	0x000033D2
.L080976B8:
	ldr	r1, [pc, #0x24]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #2
	bne	.L08097766
	ldr	r2, [pc, #0x1c]
	adds	r0, r6, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	cmp	r0, #1
	beq	.L08097710
	cmp	r0, #1
	bgt	.L080976E8
	cmp	r0, #0
	beq	.L080976EE
	b	.L08097766
	.word	0x33D20000
	.word	0x33D30000
	.byte	0x00
	.byte	0x00
.L080976E8:
	cmp	r0, #2
	beq	.L0809771A
	b	.L08097766
.L080976EE:
	adds	r0, r6, #0
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	movs	r2, #0xd2
	lsls	r2, r2, #2
	adds	r1, r6, r2
	bl	func_0809A3F8
	movs	r0, #1
	rsbs	r0, r0, #0
	mov	sb, r0
	movs	r7, #2
	b	.L08097766
	.word	0x00002214
.L08097710:
	movs	r1, #1
	rsbs	r1, r1, #0
	mov	sb, r1
	movs	r7, #2
	b	.L08097766
.L0809771A:
	movs	r2, #1
	mov	sb, r2
	movs	r7, #2
	b	.L08097766
.L08097722:
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x28]
	bl	func_08050B18
	ldr	r0, [sp, #4]
	adds	r0, #0xc
	ldr	r1, [pc, #0x20]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r7, #3
	b	.L08097766
	.word	0x05D80000
	.word	0x08890810
	.byte	0x00
	.byte	0x00
.L08097758:
	ldr	r0, [sp, #4]
	ldr	r1, [r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L08097766
	movs	r4, #1
.L08097766:
	mov	r0, r8
	cmp	r0, #0
	bne	.L0809778C
	ldr	r1, [pc, #0x18]
	adds	r0, r6, r1
	ldrh	r1, [r0]
	lsls	r1, r1, #0x14
	lsrs	r1, r1, #0x14
	movs	r2, #0xd7
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldrb	r2, [r0]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_08098C18
	b	.L080977A6
	.word	0x0000035A
.L0809778C:
	ldr	r1, [pc, #0x60]
	adds	r0, r6, r1
	ldrh	r1, [r0]
	lsls	r1, r1, #0x14
	lsrs	r1, r1, #0x14
	movs	r2, #0xd7
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldrb	r2, [r0]
	adds	r0, r6, #0
	movs	r3, #0
	bl	func_08098C18
.L080977A6:
	adds	r0, r6, #0
	bl	func_080CD0B0
	adds	r0, r6, #0
	bl	func_080977F4
	cmp	r4, #0
	bne	.L080977B8
	b	.L0809764C
.L080977B8:
	movs	r0, #0xc8
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	movs	r0, #0
	str	r0, [r4, #4]
	mov	r4, sb
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080977DE
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080977DE:
	adds	r0, r4, #0
	add	sp, #8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000346
	.size func_080975A0, .-func_080975A0

@ ------------------------------------------------------------
@ func_080977F4  @ ROM 0x0977F4  (718 bytes, 18 ins)  [Stan: func_08097D38 @ 08097D38]
@   refs: 0x08097814
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080977F4
	.type func_080977F4, %function
func_080977F4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r0, #0x88
	ldr	r0, [r0]
	cmp	r0, #6
	bls	.L08097804
	b	.L08097ABA
.L08097804:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08097814
	.word	0x08097ABA
	.word	0x08097ABA
	.word	0x08097ABA
	.word	0x08097830
	.word	0x08097ABA
	.word	0x08097ABA
	.word	0x08097ABA
	.word	0x18344804
	.word	0x56202000
	.word	0xD1052800
	.word	0x70202003
	.word	0x0000E13B
	.word	0x000033D2
	.word	0xD1022805
	.word	0x70202002
	.word	0x2804E133
	.word	0x1C30D136
	.word	0xF7B93080
	.word	0x1C01F98F
	.word	0x70202003
	.word	0x18B04A09
	.word	0x28008800
	.word	0xE124DA00
	.word	0xDD052802
	.word	0xDD002809
	.word	0x2808E11F
	.word	0xE11CDA00
	.word	0xD1072901
	.word	0x18314802
	.word	0xE0102000
	.word	0x000033D4
	.word	0x000033D3
	.word	0xD1052902
	.word	0x18B14A01
	.word	0xE0062001
	.word	0x000033D3
	.word	0xD1032903
	.word	0x18314804
	.word	0x70082002
	.word	0x18B14A03
	.word	0x70082005
	.word	0x0000E0FF
	.word	0x000033D3
	.word	0x000033D2
	.word	0xD0002803
	.word	0x2005E0F7
	.word	0x49057020
	.word	0x88001870
	.word	0xD900280A
	.word	0x0080E0EF
	.word	0x18404902
	.word	0x46876800
	.word	0x000033D4
	.word	0x080978EC
	.word	0x08097918
	.word	0x08097948
	.word	0x0809796C
	.word	0x0809799C
	.word	0x080979B8
	.word	0x080979C0
	.word	0x080979DC
	.word	0x08097A18
	.word	0x08097A3C
	.word	0x08097A6C
	.word	0x08097AA0
	.word	0x30801C30
	.word	0x4A074906
	.word	0x24004B07
	.word	0x94019400
	.word	0x94039402
	.word	0xF934F7B9
	.word	0x18B14A04
	.word	0x0000E0A8
	.word	0x08100974
	.word	0x08100988
	.word	0x0810099C
	.word	0x000033D2
	.word	0x30801C30
	.word	0x4A054904
	.word	0x24004B05
	.word	0x94019400
	.word	0xF7B99402
	.word	0xE091F92F
	.word	0x081009B0
	.word	0x08100988
	.word	0x0810099C
	.word	0x30801C30
	.word	0x4A074906
	.word	0x24004B07
	.word	0x94019400
	.word	0x94039402
	.word	0xF90AF7B9
	.word	0x18B14A04
	.word	0x0000E07E
	.word	0x081009C8
	.word	0x081009DC
	.word	0x081009F4
	.word	0x000033D2
	.word	0x1C344D04
	.word	0x1C203480
	.word	0xF7B92104
	.word	0x4802F94F
	.word	0xE03C1832
	.word	0x08100A10
	.word	0x000033D8
	.word	0xE02E4D00
	.word	0x08100A24
	.word	0x1C344D04
	.word	0x1C203480
	.word	0xF7B92104
	.word	0x4802F93D
	.word	0xE02A1832
	.word	0x08100A50
	.word	0x000033D8
	.word	0x1C344D0A
	.word	0x1C203480
	.word	0xF7B92104
	.word	0x4908F92F
	.word	0x1C201872
	.word	0xF7B91C29
	.word	0x4A06F89B
	.word	0x200318B1
	.word	0x48057008
	.word	0x20071831
	.word	0xE0588008
	.word	0x08100A50
	.word	0x000033D8
	.word	0x000033D2
	.word	0x000033D4
	.word	0x1C344D06
	.word	0x1C203480
	.word	0xF7B92104
	.word	0x4904F911
	.word	0x1C201872
	.word	0xF7B91C29
	.word	0xE042F87D
	.word	0x08100A64
	.word	0x000033D8
	.word	0x30801C30
	.word	0x4A074906
	.word	0x24004B07
	.word	0x94019400
	.word	0x94039402
	.word	0xF8A2F7B9
	.word	0x18B14A04
	.word	0x0000E016
	.word	0x08100A84
	.word	0x08100AA0
	.word	0x08100ABC
	.word	0x000033D2
	.word	0x30801C30
	.word	0x4A084907
	.word	0x24004B08
	.word	0x94019400
	.word	0x94039402
	.word	0xF88AF7B9
	.word	0x18314805
	.word	0x70082004
	.word	0x0000E015
	.word	0x08100AD0
	.word	0x08100AEC
	.word	0x08100B08
	.word	0x000033D2
	.word	0x1C344D08
	.word	0x1C203480
	.word	0xF7B92104
	.word	0x1C20F8BB
	.word	0x22001C29
	.word	0xF7B92300
	.byte	0x4D
	.byte	0xF8
.L08097ABA:
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x08100B24
	.size func_080977F4, .-func_080977F4

@ ------------------------------------------------------------
@ func_08097AC8  @ ROM 0x097AC8  (918 bytes, 419 ins)  [Stan: func_0809800C @ 0809800C]
@   refs: 0x080F97CC, 0x080F97D0, 0x080F97D4, 0x08100B50, 0x084D6C38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08097AC8
	.type func_08097AC8, %function
func_08097AC8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xf8
	mov	sl, r0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r4, #0
	strh	r4, [r1]
	strh	r4, [r0, #0x14]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x16]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x18]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1a]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1c]
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	strh	r4, [r1]
	strh	r4, [r0, #0x1e]
	movs	r7, #0xc0
	lsls	r7, r7, #0x13
	movs	r2, #0x80
	lsls	r2, r2, #8
	movs	r0, #0
	adds	r1, r7, #0
	bl	func_08008EC0
	movs	r6, #1
	rsbs	r6, r6, #0
	ldr	r0, [pc, #0x32c]
	mov	r8, r0
	movs	r4, #0x80
	lsls	r4, r4, #4
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x31c]
	mov	sb, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	func_08008EC0
	ldr	r1, [pc, #0x314]
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	func_08008EC0
	mov	r0, sl
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r3, #0xf2
	lsls	r3, r3, #5
	adds	r2, r3, #0
	strh	r2, [r1]
	movs	r5, #0
	strh	r2, [r0]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x2f4]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xe]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x2e8]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xc]
	mov	r0, sl
	bl	func_08008920
	add	r2, sp, #0xc
	ldr	r3, [pc, #0x2dc]
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0, #0xa]
	ldr	r0, [pc, #0x2d8]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x2d8]
	ldr	r2, [r1]
	adds	r1, r7, #0
	bl	func_08008E6C
	ldr	r0, [pc, #0x2d0]
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_08008EC0
	movs	r0, #3
	str	r0, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	mov	r0, sb
	movs	r1, #0
	movs	r2, #0
	movs	r3, #0x20
	bl	func_080510AC
	ldr	r0, [pc, #0x2b8]
	ldr	r0, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #0x13
	movs	r2, #0x20
	bl	func_08008E6C
	ldr	r1, [pc, #0x2ac]
	movs	r7, #0xf8
	lsls	r7, r7, #2
	adds	r0, r7, #0
	strh	r0, [r1]
	ldr	r0, [pc, #0x2a8]
	strh	r5, [r0]
	adds	r1, #4
	ldr	r2, [pc, #0x2a4]
	adds	r0, r2, #0
	strh	r0, [r1]
	ldr	r1, [pc, #0x2a4]
	add	r1, sl
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	func_08008EC0
	movs	r5, #0x84
	lsls	r5, r5, #6
	movs	r1, #0
	mov	r3, sp
	adds	r3, #0x10
	str	r3, [sp, #0xe4]
	mov	r4, sp
	adds	r4, #0x18
	str	r4, [sp, #0xec]
	mov	r7, sp
	adds	r7, #0x20
	str	r7, [sp, #0xf0]
	mov	r0, sp
	adds	r0, #0x28
	str	r0, [sp, #0xf4]
	add	r2, sp, #0x30
	mov	sb, r2
	movs	r3, #0xae
	lsls	r3, r3, #1
	add	r3, sl
	str	r3, [sp, #0xe0]
	mov	r4, sl
	adds	r4, #0xc8
	str	r4, [sp, #0xe8]
	ldr	r7, [pc, #0x26c]
	add	r7, sl
	mov	r8, r7
.L08097C30:
	movs	r4, #0
	lsls	r0, r1, #1
	adds	r6, r5, #0
	adds	r6, #0x28
	adds	r1, #1
	mov	ip, r1
	adds	r1, r0, #4
	lsls	r1, r1, #6
	adds	r0, #5
	lsls	r0, r0, #6
	adds	r3, r5, #0
	adds	r3, #0x14
	mov	r7, r8
	adds	r2, r0, r7
	add	r1, r8
.L08097C4E:
	adds	r0, r5, r4
	strh	r0, [r1]
	strh	r3, [r2]
	adds	r3, #1
	adds	r2, #2
	adds	r1, #2
	adds	r4, #1
	cmp	r4, #0x13
	ble	.L08097C4E
	lsls	r0, r6, #0x10
	lsrs	r5, r0, #0x10
	mov	r1, ip
	cmp	r1, #7
	ble	.L08097C30
	ldr	r0, [pc, #0x228]
	add	r0, sl
	ldr	r1, [pc, #0x1f8]
	movs	r2, #0x80
	lsls	r2, r2, #4
	bl	func_08008E6C
	ldr	r4, [pc, #0x220]
	movs	r0, #0xc4
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r7, [pc, #0x214]
	adds	r1, r1, r7
	movs	r2, #0xe0
	lsls	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r5, [sp, #0xe4]
	movs	r0, #0
	str	r0, [sp, #0x10]
	strh	r0, [r5, #4]
	ldr	r1, [sp, #0xec]
	str	r0, [sp, #0x18]
	strh	r0, [r1, #4]
	ldr	r6, [sp, #0xf0]
	str	r0, [sp, #0x20]
	strh	r0, [r6, #4]
	str	r0, [sp, #0x28]
	ldr	r1, [sp, #0xf4]
	strh	r0, [r1, #4]
	movs	r0, #0xac
	lsls	r0, r0, #1
	add	r0, sl
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0xe0]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x30
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r4, sb
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldm	r4!, {r0, r1, r2}
	stm	r5!, {r0, r1, r2}
	ldm	r4!, {r0, r1, r3}
	stm	r5!, {r0, r1, r3}
	ldm	r4!, {r2, r3}
	stm	r5!, {r2, r3}
	ldr	r4, [sp, #0x20]
	movs	r0, #0xba
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x1a8]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x20]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08097D06
	ldrh	r2, [r6, #4]
.L08097D06:
	adds	r0, r4, #0
	bl	func_08008E6C
	mov	r0, sb
	ldr	r1, [sp, #0xe8]
	movs	r2, #0
	bl	func_0805E4D4
	ldr	r1, [sp, #0xe4]
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	ldr	r4, [sp, #0x20]
	movs	r0, #0xbe
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r5
	ldr	r0, [sp, #0x20]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08097D44
	ldr	r3, [sp, #0xf0]
	ldrh	r2, [r3, #4]
.L08097D44:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #0x18]
	movs	r0, #0xbc
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	adds	r1, r0, r7
	ldr	r0, [sp, #0x18]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08097D68
	ldr	r0, [sp, #0xec]
	ldrh	r2, [r0, #4]
.L08097D68:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r0, #0xc0
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	adds	r1, r1, r7
	movs	r2, #0xe0
	lsls	r2, r2, #3
	movs	r0, #0
	bl	func_08008EC0
	movs	r1, #0
	mov	sb, r1
	add	r4, sp, #0xc
	add	r6, sp, #0xd4
	ldr	r2, [pc, #0x114]
	mov	r8, r2
	movs	r7, #2
	add	r5, sp, #0xd8
	mov	r3, sp
	adds	r3, #0x54
	str	r3, [sp, #0xdc]
.L08097DA0:
	mov	r1, r8
	ldrb	r0, [r1]
	strb	r0, [r4]
	cmp	r0, #0
	beq	.L08097DFE
	ldrb	r0, [r1, #1]
	strb	r0, [r4, #1]
	strh	r7, [r6]
	strh	r7, [r6, #2]
	ldr	r0, [r6]
	add	r1, sp, #0x54
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r4]
	lsls	r0, r0, #8
	ldrb	r1, [r4, #1]
	orrs	r1, r0
	strh	r7, [r5]
	strh	r7, [r5, #2]
	ldr	r0, [r5]
	str	r1, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	add	r1, sp, #0x54
	movs	r3, #0
	bl	func_0804E3D4
	movs	r0, #0xc0
	lsls	r0, r0, #2
	add	r0, sl
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	mov	r2, sb
	lsls	r0, r2, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r3, [pc, #0xac]
	adds	r1, r1, r3
	ldr	r0, [sp, #0xdc]
	movs	r2, #0x80
	bl	func_08008E6C
.L08097DFE:
	movs	r0, #2
	add	r8, r0
	movs	r1, #1
	add	sb, r1
	mov	r2, sb
	cmp	r2, #0xa
	ble	.L08097DA0
	movs	r4, #0xc2
	lsls	r4, r4, #2
	add	r4, sl
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0x84]
	adds	r0, r0, r3
	movs	r7, #0xf8
	lsls	r7, r7, #2
	adds	r1, r7, #0
	strh	r1, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0x78]
	adds	r0, r0, r1
	movs	r1, #0
	strh	r1, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x68]
	adds	r0, r0, r2
	ldr	r3, [pc, #0x44]
	adds	r1, r3, #0
	strh	r1, [r0]
	add	sp, #0xf8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0600E000
	.word	0x0600F800
	.word	0x0600F000
	.word	0x00001C43
	.word	0x00001F41
	.word	0x00001E42
	.word	0x080F97CC
	.word	0x080F97D0
	.word	0x00030003
	.word	0x080F97D4
	.word	0x05000040
	.word	0x05000042
	.word	0x00004218
	.word	0x00002BD0
	.word	0x00002BD4
	.word	0x084D6C38
	.word	0x06010000
	.word	0x05000200
	.word	0x08100B50
	.word	0x05000202
	.word	0x05000204
	.size func_08097AC8, .-func_08097AC8

@ ------------------------------------------------------------
@ func_08097EB4  @ ROM 0x097EB4  (1520 bytes, 693 ins)  [Stan: func_080983E8 @ 080983E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08097EB4
	.type func_08097EB4, %function
func_08097EB4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x90
	mov	r8, r0
	mov	r1, sp
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0xc]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x14]
	strb	r2, [r1, #0x18]
	add	r6, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r6, #4]
	add	r5, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r5, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	ldr	r1, [pc, #0x29c]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	ldr	r4, [pc, #0x29c]
	ands	r0, r4
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	ldr	r1, [pc, #0x294]
	ands	r0, r1
	ldr	r1, [pc, #0x294]
	ands	r0, r1
	ldr	r1, [pc, #0x294]
	ands	r0, r1
	ldr	r1, [pc, #0x294]
	ands	r0, r1
	ldr	r1, [pc, #0x294]
	ands	r0, r1
	ldr	r1, [pc, #0x294]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	movs	r0, #0xc2
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x278]
	add	r3, sp, #0x5c
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x274]
	ands	r1, r0
	ands	r1, r4
	movs	r0, #0x80
	lsls	r0, r0, #3
	orrs	r1, r0
	str	r1, [r3, #4]
	ldr	r1, [pc, #0x268]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	movs	r1, #4
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	movs	r4, #0
	mov	sb, r3
	add	r0, sp, #0x64
	mov	sl, r0
	mov	r1, sp
	adds	r1, #0x3c
	str	r1, [sp, #0x80]
	movs	r5, #0xc0
	lsls	r5, r5, #2
	add	r5, r8
	movs	r6, #8
.L08097F72:
	ldr	r1, [pc, #0x24c]
	ands	r1, r6
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x248]
	ldr	r0, [sp, #0x5c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	lsls	r1, r4, #2
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x234]
	ldr	r1, [sp, #0x60]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x60]
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L08097FBE
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x5c]
	str	r0, [r1]
	mov	r7, sb
	ldrh	r0, [r7, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L08097FBE:
	adds	r6, #0x10
	adds	r4, #1
	cmp	r4, #0xa
	ble	.L08097F72
	ldr	r1, [pc, #0x1cc]
	ldr	r0, [sp, #0x64]
	ands	r0, r1
	ldr	r4, [pc, #0x1c8]
	ands	r0, r4
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	ldr	r1, [pc, #0x1c4]
	ands	r0, r1
	ldr	r1, [pc, #0x1c4]
	ands	r0, r1
	ldr	r1, [pc, #0x1c4]
	ands	r0, r1
	ldr	r1, [pc, #0x1c4]
	ands	r0, r1
	ldr	r1, [pc, #0x1c4]
	ands	r0, r1
	ldr	r1, [pc, #0x1c4]
	ands	r0, r1
	str	r0, [sp, #0x64]
	movs	r0, #0xc2
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x1ac]
	mov	r3, sl
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x1a4]
	ands	r1, r0
	ands	r1, r4
	movs	r0, #0x80
	lsls	r0, r0, #3
	orrs	r1, r0
	str	r1, [r3, #4]
	ldr	r1, [pc, #0x19c]
	ldr	r0, [sp, #0x64]
	ands	r0, r1
	movs	r1, #0xc
	orrs	r0, r1
	str	r0, [sp, #0x64]
	movs	r4, #0
	movs	r5, #0xae
	lsls	r5, r5, #1
	add	r5, r8
	mov	sb, r5
	movs	r6, #0xca
	lsls	r6, r6, #1
	add	r6, r8
	str	r6, [sp, #0x7c]
	movs	r7, #0xc4
	lsls	r7, r7, #2
	add	r7, r8
	str	r7, [sp, #0x84]
	movs	r7, #0xc0
	mov	r5, sl
.L08098048:
	ldr	r1, [pc, #0x174]
	ands	r1, r7
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x174]
	ldr	r0, [sp, #0x64]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x64]
	ldr	r0, [sp, #0x84]
	ldr	r1, [r0, #4]
	bl	func_08007D54
	ldr	r1, [pc, #0x168]
	add	r1, r8
	adds	r1, r1, r4
	ldrb	r1, [r1]
	adds	r1, r1, r0
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldr	r2, [pc, #0x158]
	ldr	r0, [r5, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r5, #4]
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0809809A
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x64]
	str	r0, [r1]
	mov	r6, sl
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0809809A:
	adds	r7, #8
	adds	r4, #1
	cmp	r4, #4
	ble	.L08098048
	movs	r5, #0xc4
	lsls	r5, r5, #1
	add	r5, r8
	movs	r4, #0xac
	lsls	r4, r4, #1
	add	r4, r8
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r5]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	mov	r7, sb
	ldr	r0, [r7]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r0, [sp, #0x80]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	ldr	r0, [sp, #0x80]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r1, sp
	movs	r0, #0xb6
	lsls	r0, r0, #1
	add	r0, r8
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0
	strh	r0, [r1]
	movs	r0, #8
	strh	r0, [r1, #2]
	movs	r4, #0xb8
	lsls	r4, r4, #2
	add	r4, r8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r0, #0xba
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r1, #1
	movs	r7, #1
	mov	sb, r7
	mov	r2, sb
	strh	r2, [r0, #8]
	strb	r1, [r0, #0x18]
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08098140
	b	.L08098296
.L08098140:
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x24]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08098160
	mov	r4, sp
	ldrh	r3, [r4, #0x28]
.L08098160:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r5, [pc, #0x68]
	adds	r2, r2, r5
	ldr	r0, [sp, #0x80]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r7, [sp, #0x80]
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080981D4
	cmp	r1, #0
	beq	.L0809818C
	adds	r0, r1, #0
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0809818C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08098296
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFC00
	.word	0x00000369
	.word	0x06010000
.L080981D4:
	str	r1, [sp, #0x88]
	mov	r5, sb
	str	r5, [sp, #0x70]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r1, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L080981EE
	adds	r0, r1, #0
.L080981EE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0809820C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08098210
	mov	r0, sb
	bl	func_080D3378
	b	.L08098210
.L0809820C:
	movs	r0, #0
	mov	sb, r0
.L08098210:
	adds	r5, r0, #0
	str	r5, [sp, #0x8c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L0809822E
.L0809821A:
	cmp	r3, #0
	beq	.L0809822A
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0809822A:
	adds	r2, #0x10
	adds	r3, #0x10
.L0809822E:
	ldr	r0, [sp, #0x88]
	cmp	r2, r0
	bne	.L0809821A
	adds	r5, r3, #0
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L08098250
	cmp	r5, #0
	beq	.L0809824C
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0809824C:
	adds	r5, #0x10
	b	.L08098272
.L08098250:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08098270
.L08098258:
	cmp	r2, #0
	beq	.L08098268
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098268:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08098258
.L08098270:
	adds	r5, r2, #0
.L08098272:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08098282
.L0809827C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0809827C
.L08098282:
	cmp	r0, #0
	beq	.L0809828A
	bl	func_080CFAE4
.L0809828A:
	ldr	r0, [sp, #0x8c]
	add	r0, sb
	ldr	r7, [sp, #0x8c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08098296:
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080982AC
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L080982AC:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	movs	r5, #0xe0
	lsls	r5, r5, #1
	add	r5, r8
	movs	r4, #0xc8
	lsls	r4, r4, #1
	add	r4, r8
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r5]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x7c]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r4, [sp, #0x80]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x1c
	ldm	r4!, {r1, r6, r7}
	stm	r0!, {r1, r6, r7}
	ldm	r4!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r4!, {r1, r7}
	stm	r0!, {r1, r7}
	mov	r1, sp
	movs	r0, #0xd2
	lsls	r0, r0, #1
	add	r0, r8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #8
	strh	r0, [r1, #2]
	movs	r4, #0xb8
	lsls	r4, r4, #2
	add	r4, r8
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	adds	r0, #2
	strh	r0, [r1, #6]
	movs	r0, #0xba
	lsls	r0, r0, #2
	add	r0, r8
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r1, #1
	movs	r3, #1
	mov	sb, r3
	mov	r6, sb
	strh	r6, [r0, #8]
	strb	r1, [r0, #0x18]
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08098354
	b	.L08098470
.L08098354:
	mov	r0, r8
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x24]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08098374
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L08098374:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x2c]
	adds	r2, r2, r1
	ldr	r0, [sp, #0x80]
	adds	r1, r7, #0
	bl	func_08008F14
	ldr	r2, [sp, #0x80]
	mov	sl, r2
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080983AC
	cmp	r1, #0
	beq	.L080983A0
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080983A0:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08098470
	.word	0x06010040
.L080983AC:
	str	r1, [sp, #0x88]
	mov	r7, sb
	str	r7, [sp, #0x78]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r1, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L080983C4
	adds	r0, r1, #0
.L080983C4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080983E2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080983E6
	mov	r0, sb
	bl	func_080D3378
	b	.L080983E6
.L080983E2:
	movs	r0, #0
	mov	sb, r0
.L080983E6:
	adds	r5, r0, #0
	str	r5, [sp, #0x8c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0x88]
	cmp	r2, r4
	beq	.L0809840E
.L080983F4:
	cmp	r3, #0
	beq	.L08098404
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098404:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0x88]
	cmp	r2, r5
	bne	.L080983F4
.L0809840E:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L0809842A
	cmp	r5, #0
	beq	.L08098426
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098426:
	adds	r5, #0x10
	b	.L0809844C
.L0809842A:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0809844A
.L08098432:
	cmp	r2, #0
	beq	.L08098442
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098442:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08098432
.L0809844A:
	adds	r5, r2, #0
.L0809844C:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0809845C
.L08098456:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08098456
.L0809845C:
	cmp	r0, #0
	beq	.L08098464
	bl	func_080CFAE4
.L08098464:
	ldr	r0, [sp, #0x8c]
	add	r0, sb
	ldr	r1, [sp, #0x8c]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08098470:
	mov	r0, r8
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08098486
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08098486:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	mov	r0, r8
	bl	func_08099E18
	add	sp, #0x90
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08097EB4, .-func_08097EB4

@ ------------------------------------------------------------
@ func_080984A4  @ ROM 0x0984A4  (776 bytes, 337 ins)  [Stan: func_080989DC @ 080989DC]
@   refs: 0x081005DA, 0x08100B68, 0x08100B70, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080984A4
	.type func_080984A4, %function
func_080984A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x84
	adds	r7, r0, #0
	mov	sb, r1
	bl	func_080CCE30
	adds	r4, r7, #0
	adds	r4, #0x78
	movs	r5, #0
	ldr	r1, [r7, #0x78]
	cmp	r5, r1
	beq	.L080984DA
	cmp	r1, #0
	beq	.L080984DA
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080984DA:
	str	r5, [r4]
	movs	r0, #0xa7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x180]
	str	r0, [sp]
	add	r4, sp, #4
	movs	r0, #0
	strb	r0, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #8
	bl	func_080CA7D4
	adds	r6, r7, #0
	adds	r6, #0x78
	adds	r5, r0, #0
	ldr	r1, [r7, #0x78]
	str	r4, [sp, #0x68]
	cmp	r5, r1
	beq	.L0809852E
	cmp	r1, #0
	beq	.L0809852E
	movs	r3, #0x84
	lsls	r3, r3, #2
	adds	r0, r1, r3
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0809852E:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	movs	r4, #0
	movs	r0, #0x7c
	adds	r0, r0, r7
	mov	r8, r0
	mov	r1, sb
	adds	r1, #2
	str	r1, [sp, #0x70]
	add	r2, sp, #0xc
	mov	sl, r2
	mov	r3, sp
	adds	r3, #0x14
	str	r3, [sp, #0x6c]
	mov	r0, sp
	adds	r0, #0x1c
	str	r0, [sp, #0x74]
	mov	r1, sp
	adds	r1, #0x24
	str	r1, [sp, #0x78]
	mov	r2, sp
	adds	r2, #0x2c
	str	r2, [sp, #0x7c]
	adds	r3, r7, #0
	adds	r3, #0xf8
	str	r3, [sp, #0x64]
	adds	r0, #0x3c
	str	r0, [sp, #0x60]
	adds	r1, #0x10
	str	r1, [sp, #0x80]
	movs	r6, #1
	ldr	r5, [pc, #0x108]
.L08098572:
	movs	r2, #0xcc
	lsls	r2, r2, #2
	adds	r0, r7, r2
	ldrh	r0, [r0]
	asrs	r0, r4
	ands	r0, r6
	cmp	r0, #0
	beq	.L08098590
	ldr	r0, [r7, #0x78]
	ldrh	r3, [r5]
	str	r6, [sp]
	adds	r1, r4, #0
	ldr	r2, [pc, #0xf4]
	bl	func_080CAB14
.L08098590:
	adds	r5, #2
	adds	r4, #1
	cmp	r4, #7
	ble	.L08098572
	mov	r4, r8
	movs	r5, #0
	ldr	r1, [r7, #0x7c]
	cmp	r5, r1
	beq	.L080985B8
	cmp	r1, #0
	beq	.L080985B8
	movs	r3, #0x84
	lsls	r3, r3, #2
	adds	r0, r1, r3
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080985B8:
	str	r5, [r4]
	movs	r0, #0xcb
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0xac]
	str	r0, [sp]
	movs	r0, #0
	ldr	r1, [sp, #0x68]
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r3, #8
	bl	func_080CB96C
	mov	r5, r8
	adds	r4, r0, #0
	ldr	r1, [r7, #0x7c]
	cmp	r4, r1
	beq	.L08098608
	cmp	r1, #0
	beq	.L08098608
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08098608:
	str	r4, [r5]
	ldr	r0, [r7, #0x7c]
	bl	func_080CBB20
	add	r0, sp, #8
	bl	func_0800EFCC
	ldr	r3, [pc, #0x70]
	adds	r0, r7, r3
	movs	r1, #0
	strb	r1, [r0]
	movs	r4, #0xd7
	lsls	r4, r4, #2
	adds	r0, r7, r4
	strb	r1, [r0]
	mov	r8, r1
	mov	sb, sl
	ldr	r0, [pc, #0x60]
	adds	r6, r7, r0
	ldr	r5, [sp, #0x70]
.L08098630:
	ldrh	r0, [r5]
	cmp	r0, #0
	beq	.L0809870C
	cmp	r0, #0xab
	bhi	.L08098690
	add	r4, sp, #0x10
	adds	r1, r0, #0
	subs	r1, #1
	adds	r0, r4, #0
	bl	func_0800DC88
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r2, [r0]
	lsls	r2, r2, #8
	orrs	r2, r1
	adds	r0, #1
	ldrb	r1, [r0]
	lsls	r1, r1, #0x10
	orrs	r1, r2
	mov	r0, sb
	bl	func_0800EFE4
	ldr	r0, [sp, #0xc]
	str	r0, [sp, #8]
	ldrh	r1, [r5]
	subs	r1, #1
	mov	r0, sb
	bl	func_0800DC88
	mov	r0, sb
	bl	func_0800DCC0
	b	.L080986BC
	.word	0x0B680000
	.word	0x05DA0810
	.word	0xD9FC0810
	.word	0x0B70083E
	.word	0x035D0810
	.word	0x2BB00000
	.byte	0x00
	.byte	0x00
.L08098690:
	ldrh	r1, [r5]
	subs	r1, #0xac
	add	r0, sp, #0x54
	bl	func_0800DF30
	add	r0, sp, #0x54
	ldrb	r1, [r0]
	mov	r0, sl
	bl	func_0800F020
	ldr	r0, [sp, #0xc]
	str	r0, [sp, #8]
	mov	r4, sp
	adds	r4, #0x55
	ldrh	r1, [r5]
	subs	r1, #0xac
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
.L080986BC:
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	ldr	r0, [r7, #0x7c]
	movs	r4, #1
	str	r4, [sp]
	mov	r1, r8
	ldr	r2, [pc, #0x30]
	bl	func_080CBF38
	ldr	r0, [sp, #8]
	str	r0, [r6]
	adds	r0, r7, #0
	add	r1, sp, #8
	bl	func_08096A70
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r0, r1
	beq	.L08098700
	movs	r2, #0xd7
	lsls	r2, r2, #2
	adds	r0, r7, r2
	adds	r1, r4, #0
	mov	r3, r8
	lsls	r1, r3
	ldrb	r2, [r0]
	orrs	r1, r2
	strb	r1, [r0]
	b	.L08098716
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08098700:
	ldr	r1, [pc, #4]
	adds	r0, r7, r1
	strb	r4, [r0]
	b	.L08098716
	.word	0x0000035D
.L0809870C:
	mov	r0, sl
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
.L08098716:
	adds	r6, #4
	adds	r5, #2
	movs	r2, #1
	add	r8, r2
	mov	r3, r8
	cmp	r3, #7
	ble	.L08098630
	movs	r0, #0
	str	r0, [sp, #0x14]
	ldr	r4, [sp, #0x6c]
	strh	r0, [r4, #4]
	str	r0, [sp, #0x1c]
	ldr	r1, [sp, #0x74]
	strh	r0, [r1, #4]
	str	r0, [sp, #0x24]
	ldr	r2, [sp, #0x78]
	strh	r0, [r2, #4]
	str	r0, [sp, #0x2c]
	ldr	r3, [sp, #0x7c]
	strh	r0, [r3, #4]
	ldr	r0, [sp, #0x64]
	ldr	r4, [r0]
	ldr	r0, [sp, #0x60]
	ldr	r3, [r4, #0xc]
	ldr	r1, [sp, #0x64]
	movs	r2, #1
	bl	func_080D30D0
	ldr	r0, [sp, #0x58]
	ldrh	r2, [r0]
	add	r0, sp, #0x34
	ldr	r3, [r4, #0x10]
	ldr	r1, [sp, #0x64]
	bl	func_080D30D0
	ldr	r0, [sp, #0x80]
	adds	r1, r0, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldr	r1, [sp, #0x6c]
	ldr	r0, [sp, #0x80]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x24]
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x24]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x24]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08098796
	ldr	r3, [sp, #0x78]
	ldrh	r2, [r3, #4]
.L08098796:
	adds	r0, r4, #0
	bl	func_08008E6C
	add	sp, #0x84
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x05000200
	.size func_080984A4, .-func_080984A4

@ ------------------------------------------------------------
@ func_080987B0  @ ROM 0x0987B0  (770 bytes, 356 ins)  [Stan: func_08098CE8 @ 08098CE8]
@   refs: 0x081005DA, 0x08100B68, 0x08100B95, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080987B0
	.type func_080987B0, %function
func_080987B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x104
	adds	r7, r0, #0
	bl	func_080CCE30
	adds	r4, r7, #0
	adds	r4, #0x78
	movs	r5, #0
	ldr	r1, [r7, #0x78]
	cmp	r5, r1
	beq	.L080987E4
	cmp	r1, #0
	beq	.L080987E4
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080987E4:
	str	r5, [r4]
	movs	r0, #0xa7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x2b0]
	str	r0, [sp]
	add	r1, sp, #4
	movs	r0, #0
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r3, #8
	bl	func_080CA7D4
	adds	r5, r7, #0
	adds	r5, #0x78
	adds	r4, r0, #0
	ldr	r1, [r7, #0x78]
	cmp	r4, r1
	beq	.L08098836
	cmp	r1, #0
	beq	.L08098836
	movs	r3, #0x84
	lsls	r3, r3, #2
	adds	r0, r1, r3
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08098836:
	str	r4, [r5]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	movs	r4, #0
	movs	r0, #0x7c
	adds	r0, r0, r7
	mov	sl, r0
	mov	r1, sp
	adds	r1, #0x14
	str	r1, [sp, #0xe0]
	mov	r2, sp
	adds	r2, #0x1c
	str	r2, [sp, #0xe4]
	mov	r3, sp
	adds	r3, #0x24
	str	r3, [sp, #0xe8]
	movs	r0, #0xf8
	adds	r0, r0, r7
	mov	r8, r0
	adds	r1, #0xbc
	str	r1, [sp, #0xec]
	add	r2, sp, #0x2c
	mov	sb, r2
	adds	r3, r7, #0
	adds	r3, #0xc8
	str	r3, [sp, #0xfc]
	mov	r0, sp
	adds	r0, #0xd8
	str	r0, [sp, #0xf0]
	adds	r1, #0xc
	str	r1, [sp, #0xf8]
	mov	r2, sp
	adds	r2, #0x50
	str	r2, [sp, #0x100]
	movs	r6, #1
	ldr	r5, [pc, #0x238]
.L08098880:
	movs	r3, #0xcc
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldrh	r0, [r0]
	asrs	r0, r4
	ands	r0, r6
	cmp	r0, #0
	beq	.L0809889E
	ldr	r0, [r7, #0x78]
	ldrh	r3, [r5]
	str	r6, [sp]
	adds	r1, r4, #0
	ldr	r2, [pc, #0x220]
	bl	func_080CAB14
.L0809889E:
	adds	r5, #2
	adds	r4, #1
	cmp	r4, #7
	ble	.L08098880
	mov	r4, sl
	movs	r5, #0
	ldr	r1, [r7, #0x7c]
	cmp	r5, r1
	beq	.L080988C6
	cmp	r1, #0
	beq	.L080988C6
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080988C6:
	str	r5, [r4]
	add	r1, sp, #0xc
	movs	r0, #0
	str	r0, [sp, #0xc]
	strh	r0, [r1, #4]
	ldr	r1, [sp, #0xe0]
	str	r0, [sp, #0x14]
	strh	r0, [r1, #4]
	ldr	r5, [sp, #0xe4]
	str	r0, [sp, #0x1c]
	strh	r0, [r5, #4]
	str	r0, [sp, #0x24]
	ldr	r3, [sp, #0xe8]
	strh	r0, [r3, #4]
	mov	r0, r8
	ldr	r4, [r0]
	ldr	r0, [sp, #0xec]
	ldr	r3, [r4, #0xc]
	mov	r1, r8
	movs	r2, #1
	bl	func_080D30D0
	add	r0, sp, #0xd0
	ldr	r0, [r0]
	ldrh	r2, [r0]
	add	r0, sp, #0x2c
	ldr	r3, [r4, #0x10]
	mov	r1, r8
	bl	func_080D30D0
	mov	r4, sb
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0xc
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldr	r4, [sp, #0x1c]
	movs	r3, #0xc8
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r6, [pc, #0x190]
	adds	r1, r0, r6
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0809893A
	ldrh	r2, [r5, #4]
.L0809893A:
	adds	r0, r4, #0
	bl	func_08008E6C
	mov	r0, sb
	ldr	r1, [sp, #0xfc]
	movs	r2, #0
	bl	func_0805E4D4
	add	r1, sp, #0xc
	mov	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	ldr	r4, [sp, #0x1c]
	movs	r3, #0xbe
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	adds	r1, r0, r6
	ldr	r0, [sp, #0x1c]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08098978
	ldr	r0, [sp, #0xe4]
	ldrh	r2, [r0, #4]
.L08098978:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #0x14]
	movs	r1, #0xbc
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r5, [pc, #0x134]
	adds	r1, r0, r5
	ldr	r0, [sp, #0x14]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0809899E
	ldr	r3, [sp, #0xe0]
	ldrh	r2, [r3, #4]
.L0809899E:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r4, #0xc0
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	adds	r1, r1, r5
	movs	r2, #0xe0
	lsls	r2, r2, #3
	movs	r0, #0
	bl	func_08008EC0
	movs	r0, #0
	mov	r8, r0
	add	r5, sp, #0xc
	movs	r1, #2
	mov	sb, r1
.L080989CA:
	movs	r6, #0
	mov	r0, r8
	adds	r0, #8
	mov	r2, r8
	lsls	r2, r2, #2
	mov	sl, r2
	mov	r3, r8
	adds	r3, #1
	str	r3, [sp, #0xf4]
	movs	r1, #0xb
	muls	r0, r1, r0
	ldr	r1, [pc, #0xe4]
	adds	r4, r0, r1
.L080989E4:
	ldrb	r0, [r4]
	strb	r0, [r5]
	ldrb	r0, [r4, #1]
	strb	r0, [r5, #1]
	add	r0, sp, #0xd8
	mov	r2, sb
	strh	r2, [r0]
	ldr	r3, [sp, #0xf0]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	add	r1, sp, #0x50
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r5]
	lsls	r0, r0, #8
	ldrb	r1, [r5, #1]
	orrs	r1, r0
	add	r0, sp, #0xdc
	mov	r2, sb
	strh	r2, [r0]
	ldr	r3, [sp, #0xf8]
	strh	r2, [r3, #2]
	ldr	r0, [r0]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	add	r1, sp, #0x50
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	mov	r0, sl
	add	r0, r8
	lsls	r0, r0, #2
	adds	r1, r1, r0
	lsls	r0, r6, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x7c]
	adds	r1, r1, r0
	ldr	r0, [sp, #0x100]
	movs	r2, #0x80
	bl	func_08008E6C
	adds	r4, #2
	adds	r6, #1
	cmp	r6, #4
	ble	.L080989E4
	ldr	r1, [sp, #0xf4]
	mov	r8, r1
	cmp	r1, #4
	ble	.L080989CA
	movs	r2, #0xc2
	lsls	r2, r2, #2
	adds	r4, r7, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0x4c]
	adds	r0, r0, r3
	movs	r2, #0xf8
	lsls	r2, r2, #2
	adds	r1, r2, #0
	strh	r1, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0x44]
	adds	r0, r0, r3
	movs	r1, #0
	strh	r1, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r4, [pc, #0x34]
	adds	r0, r0, r4
	ldr	r2, [pc, #0x34]
	adds	r1, r2, #0
	strh	r1, [r0]
	add	sp, #0x104
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08100B68
	.word	0x081005DA
	.word	0x083ED9FC
	.word	0x05000200
	.word	0x06010000
	.word	0x08100B95
	.word	0x05000202
	.word	0x05000204
	.word	0x00004218
	.size func_080987B0, .-func_080987B0

@ ------------------------------------------------------------
@ func_08098AD8  @ ROM 0x098AD8  (264 bytes, 128 ins)  [Stan: func_08099000 @ 08099000]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08098AD8
	.type func_08098AD8, %function
func_08098AD8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	lsls	r4, r1, #0x18
	lsrs	r4, r4, #0x18
	bl	func_08099E18
	cmp	r4, #1
	bne	.L08098BD0
	ldr	r1, [pc, #0xec]
	ldr	r0, [sp]
	ands	r0, r1
	ldr	r4, [pc, #0xe8]
	ands	r0, r4
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	ldr	r1, [pc, #0xe4]
	ands	r0, r1
	ldr	r1, [pc, #0xe4]
	ands	r0, r1
	ldr	r1, [pc, #0xe4]
	ands	r0, r1
	ldr	r1, [pc, #0xe4]
	ands	r0, r1
	ldr	r1, [pc, #0xe4]
	ands	r0, r1
	ldr	r1, [pc, #0xe4]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp]
	movs	r1, #0xc2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0xc8]
	ldr	r1, [sp, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0xc4]
	ands	r1, r0
	ands	r1, r4
	movs	r0, #0x80
	lsls	r0, r0, #3
	orrs	r1, r0
	str	r1, [sp, #4]
	movs	r1, #0
	mov	r4, sp
.L08098B50:
	movs	r5, #0
	lsls	r2, r1, #4
	mov	sb, r2
	lsls	r0, r1, #2
	adds	r2, r1, #1
	mov	sl, r2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	mov	r8, r0
	movs	r6, #0x98
.L08098B64:
	ldr	r0, [pc, #0xa0]
	ands	r0, r6
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0xa0]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	mov	r0, sb
	adds	r0, #0x10
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [pc, #0x94]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp]
	movs	r1, #0xc0
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r1, r5, #2
	add	r1, r8
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x78]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L08098BC2
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r1, [sp]
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L08098BC2:
	adds	r6, #0x10
	adds	r5, #1
	cmp	r5, #4
	ble	.L08098B64
	mov	r1, sl
	cmp	r1, #4
	ble	.L08098B50
.L08098BD0:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFFFC00
	.size func_08098AD8, .-func_08098AD8

@ ------------------------------------------------------------
@ func_08098C18  @ ROM 0x098C18  (1286 bytes, 606 ins)  [Stan: func_08099144 @ 08099144]
@   refs: 0x08118A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08098C18
	.type func_08098C18, %function
func_08098C18:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x80
	mov	sb, r0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	str	r1, [sp, #0x6c]
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	str	r2, [sp, #0x70]
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	str	r3, [sp, #0x74]
	mov	r1, sp
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0xc]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x14]
	strb	r2, [r1, #0x18]
	add	r5, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r5, #4]
	add	r1, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r1, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	movs	r6, #0xa8
	lsls	r6, r6, #2
	add	r6, sb
	movs	r4, #0x9c
	lsls	r4, r4, #2
	add	r4, sb
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r6]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r0, #0x9d
	lsls	r0, r0, #2
	add	r0, sb
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x3c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r5, #0
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	mov	r1, sp
	movs	r0, #0xa1
	lsls	r0, r0, #2
	add	r0, sb
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r7, #0xc6
	lsls	r7, r7, #2
	add	r7, sb
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r0, #0xc8
	lsls	r0, r0, #2
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r1, #1
	strb	r1, [r0, #0x18]
	ldrb	r0, [r6]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08098D00
	b	.L08098E2E
.L08098D00:
	ldr	r0, [sp, #0x24]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08098D0C
	mov	r2, sp
	ldrh	r1, [r2, #0x28]
.L08098D0C:
	cmp	r1, #0
	bne	.L08098D12
	b	.L08098E2E
.L08098D12:
	mov	r0, sb
	bl	func_08008918
	adds	r4, r0, #0
	ldr	r5, [sp, #0x24]
	ldr	r1, [r7, #4]
	adds	r0, r7, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08098D32
	mov	r7, sp
	ldrh	r3, [r7, #0x28]
.L08098D32:
	adds	r6, r4, #0
	lsls	r2, r2, #5
	ldr	r0, [pc, #0x30]
	adds	r2, r2, r0
	add	r0, sp, #0x3c
	adds	r1, r5, #0
	bl	func_08008F14
	add	r1, sp, #0x3c
	mov	sl, r1
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08098D6C
	cmp	r1, #0
	beq	.L08098D5E
	adds	r0, r1, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098D5E:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L08098E2E
	.word	0x00000000
	.byte	0x01
	.byte	0x06
.L08098D6C:
	str	r1, [sp, #0x78]
	movs	r5, #1
	str	r5, [sp, #0x60]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x5c]
	add	r1, sp, #0x60
	add	r0, sp, #0x5c
	cmp	r4, #1
	bhs	.L08098D86
	adds	r0, r1, #0
.L08098D86:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08098DA4
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08098DA8
	mov	r0, r8
	bl	func_080D3378
	b	.L08098DA8
.L08098DA4:
	movs	r0, #0
	mov	r8, r0
.L08098DA8:
	adds	r5, r0, #0
	str	r5, [sp, #0x7c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08098DC6
.L08098DB2:
	cmp	r3, #0
	beq	.L08098DC2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098DC2:
	adds	r2, #0x10
	adds	r3, #0x10
.L08098DC6:
	ldr	r0, [sp, #0x78]
	cmp	r2, r0
	bne	.L08098DB2
	adds	r5, r3, #0
	ldr	r0, [sp, #0x60]
	cmp	r0, #1
	bne	.L08098DE8
	cmp	r5, #0
	beq	.L08098DE4
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098DE4:
	adds	r5, #0x10
	b	.L08098E0A
.L08098DE8:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08098E08
.L08098DF0:
	cmp	r2, #0
	beq	.L08098E00
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098E00:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08098DF0
.L08098E08:
	adds	r5, r2, #0
.L08098E0A:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08098E1A
.L08098E14:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08098E14
.L08098E1A:
	cmp	r0, #0
	beq	.L08098E22
	bl	func_080CFAE4
.L08098E22:
	ldr	r0, [sp, #0x7c]
	add	r0, r8
	ldr	r7, [sp, #0x7c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L08098E2E:
	movs	r2, #0
	mov	r5, sp
	ldr	r6, [pc, #0x1d0]
.L08098E34:
	ldr	r1, [sp, #0x6c]
	asrs	r1, r2
	movs	r0, #1
	ands	r1, r0
	adds	r4, r2, #1
	cmp	r1, #0
	beq	.L08098E6E
	lsls	r1, r4, #2
	adds	r1, r1, r6
	ldrb	r0, [r1]
	adds	r0, #8
	strh	r0, [r5]
	ldrb	r0, [r1, #1]
	strh	r0, [r5, #2]
	mov	r0, sb
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08098E66
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L08098E66:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08098E6E:
	adds	r2, r4, #0
	cmp	r2, #6
	ble	.L08098E34
	movs	r0, #0xf8
	lsls	r0, r0, #4
	ldr	r1, [sp, #0x6c]
	ands	r0, r1
	cmp	r0, #0
	beq	.L08098EB2
	mov	r2, sp
	ldr	r1, [pc, #0x180]
	adds	r0, r1, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r0, #8
	strh	r0, [r2]
	adds	r1, #0x21
	ldrb	r0, [r1]
	strh	r0, [r2, #2]
	mov	r0, sb
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08098EAA
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08098EAA:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08098EB2:
	ldr	r5, [sp, #0x74]
	cmp	r5, #1
	beq	.L08098F06
	movs	r2, #0
	mov	r5, sp
	ldr	r6, [pc, #0x144]
.L08098EBE:
	ldr	r1, [sp, #0x70]
	asrs	r1, r2
	movs	r0, #1
	ands	r1, r0
	adds	r4, r2, #1
	cmp	r1, #0
	beq	.L08098EF8
	lsls	r1, r4, #2
	adds	r1, r1, r6
	ldrb	r0, [r1]
	adds	r0, #0x80
	strh	r0, [r5]
	ldrb	r0, [r1, #1]
	strh	r0, [r5, #2]
	mov	r0, sb
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08098EF0
	mov	r7, sp
	ldrh	r2, [r7, #0x20]
.L08098EF0:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08098EF8:
	adds	r2, r4, #0
	cmp	r2, #7
	ble	.L08098EBE
	ldr	r0, [sp, #0x74]
	cmp	r0, #1
	beq	.L08098F06
	b	.L0809910E
.L08098F06:
	movs	r5, #0xb6
	lsls	r5, r5, #2
	add	r5, sb
	movs	r4, #0xaa
	lsls	r4, r4, #2
	add	r4, sb
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r5]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r0, #0xab
	lsls	r0, r0, #2
	add	r0, sb
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x3c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x1c
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r7}
	stm	r0!, {r1, r2, r7}
	ldm	r4!, {r3, r7}
	stm	r0!, {r3, r7}
	mov	r1, sp
	movs	r0, #0xaf
	lsls	r0, r0, #2
	add	r0, sb
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r4, #0xca
	lsls	r4, r4, #2
	add	r4, sb
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r0, #0xc8
	lsls	r0, r0, #2
	add	r0, sb
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r7, #1
	mov	r8, r7
	mov	r1, r8
	strb	r1, [r0, #0x18]
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08098F9E
	b	.L080990CE
.L08098F9E:
	add	r1, sp, #0x24
	ldr	r0, [sp, #0x24]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08098FAA
	ldrh	r2, [r1, #4]
.L08098FAA:
	cmp	r2, #0
	bne	.L08098FB0
	b	.L080990CE
.L08098FB0:
	mov	r0, sb
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r7, [sp, #0x24]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08098FD0
	mov	r4, sp
	ldrh	r3, [r4, #0x28]
.L08098FD0:
	adds	r6, r5, #0
	lsls	r2, r2, #5
	ldr	r5, [pc, #0x30]
	adds	r2, r2, r5
	add	r0, sp, #0x3c
	adds	r1, r7, #0
	bl	func_08008F14
	add	r7, sp, #0x3c
	mov	sl, r7
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L0809900C
	cmp	r1, #0
	beq	.L08098FFC
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08098FFC:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080990CE
	.word	0x08118A20
	.word	0x06010000
.L0809900C:
	str	r1, [sp, #0x78]
	mov	r5, r8
	str	r5, [sp, #0x68]
	ldr	r0, [r6]
	adds	r7, r1, #0
	subs	r0, r7, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L08099026
	adds	r0, r1, #0
.L08099026:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08099044
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08099048
	mov	r0, r8
	bl	func_080D3378
	b	.L08099048
.L08099044:
	movs	r0, #0
	mov	r8, r0
.L08099048:
	adds	r5, r0, #0
	str	r5, [sp, #0x7c]
	ldr	r2, [r6]
	adds	r3, r5, #0
	b	.L08099066
.L08099052:
	cmp	r3, #0
	beq	.L08099062
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099062:
	adds	r2, #0x10
	adds	r3, #0x10
.L08099066:
	ldr	r0, [sp, #0x78]
	cmp	r2, r0
	bne	.L08099052
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L08099088
	cmp	r5, #0
	beq	.L08099084
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099084:
	adds	r5, #0x10
	b	.L080990AA
.L08099088:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080990A8
.L08099090:
	cmp	r2, #0
	beq	.L080990A0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080990A0:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08099090
.L080990A8:
	adds	r5, r2, #0
.L080990AA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080990BA
.L080990B4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080990B4
.L080990BA:
	cmp	r0, #0
	beq	.L080990C2
	bl	func_080CFAE4
.L080990C2:
	ldr	r0, [sp, #0x7c]
	add	r0, r8
	ldr	r7, [sp, #0x7c]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080990CE:
	movs	r4, #0
	mov	r5, sp
.L080990D2:
	adds	r0, r4, #7
	ldr	r1, [sp, #0x6c]
	asrs	r1, r0
	movs	r0, #1
	ands	r1, r0
	cmp	r1, #0
	beq	.L08099108
	movs	r0, #0x90
	strh	r0, [r5]
	lsls	r0, r4, #4
	adds	r0, #0x10
	strh	r0, [r5, #2]
	mov	r0, sb
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08099100
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L08099100:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08099108:
	adds	r4, #1
	cmp	r4, #4
	ble	.L080990D2
.L0809910E:
	add	sp, #0x80
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08098C18, .-func_08098C18

@ ------------------------------------------------------------
@ func_08099120  @ ROM 0x099120  (1112 bytes, 503 ins)  [Stan: func_0809964C @ 0809964C]
@   refs: 0x08100B78, 0x08100B84, 0x08100B88, 0x08118A44, 0x083ED9FC, 0x084D6C38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08099120
	.type func_08099120, %function
func_08099120:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x108
	adds	r7, r0, #0
	bl	func_080CCE30
	adds	r4, r7, #0
	adds	r4, #0x78
	movs	r5, #0
	ldr	r1, [r7, #0x78]
	cmp	r5, r1
	beq	.L08099154
	cmp	r1, #0
	beq	.L08099154
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08099154:
	str	r5, [r4]
	movs	r0, #0xa7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r6, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0xa0]
	str	r0, [sp]
	add	r4, sp, #4
	movs	r0, #0
	strb	r0, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #8
	bl	func_080CA7D4
	adds	r6, r7, #0
	adds	r6, #0x78
	adds	r5, r0, #0
	ldr	r1, [r7, #0x78]
	mov	r8, r4
	cmp	r5, r1
	beq	.L080991A8
	cmp	r1, #0
	beq	.L080991A8
	movs	r3, #0x84
	lsls	r3, r3, #2
	adds	r0, r1, r3
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080991A8:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	movs	r5, #0
	adds	r6, r7, #0
	adds	r6, #0x7c
	mov	r4, sp
	adds	r4, #0x10
	str	r4, [sp, #0xfc]
	mov	r0, sp
	adds	r0, #0x18
	str	r0, [sp, #0x100]
	mov	r1, sp
	adds	r1, #0x20
	str	r1, [sp, #0x104]
	add	r2, sp, #0x28
	mov	sb, r2
	movs	r3, #0xe6
	lsls	r3, r3, #1
	adds	r3, r7, r3
	str	r3, [sp, #0xf8]
	adds	r4, #0x20
	str	r4, [sp, #0xec]
	movs	r0, #0xf8
	adds	r0, r0, r7
	mov	sl, r0
	adds	r1, #0xb8
	str	r1, [sp, #0xf0]
	adds	r2, r7, #0
	adds	r2, #0xc8
	str	r2, [sp, #0xf4]
	ldr	r3, [pc, #0x2c]
	adds	r4, r7, r3
.L080991EC:
	adds	r0, r4, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0809923E
	adds	r0, r4, #0
	bl	func_0800F07C
	cmp	r0, #0
	bne	.L0809921C
	add	r0, sp, #0xc
	adds	r1, r4, #0
	bl	func_0800F084
	add	r0, sp, #0xc
	bl	func_0800DCC0
	b	.L0809922C
	.word	0x0B780000
	.word	0x2BB00810
	.byte	0x00
	.byte	0x00
.L0809921C:
	adds	r0, r4, #0
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xd4
	strb	r1, [r0]
	bl	func_0800DF64
.L0809922C:
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	ldr	r0, [r7, #0x78]
	movs	r1, #1
	str	r1, [sp]
	adds	r1, r5, #0
	ldr	r2, [pc, #0x33c]
	bl	func_080CAB14
.L0809923E:
	adds	r4, #4
	adds	r5, #1
	cmp	r5, #7
	ble	.L080991EC
	adds	r4, r6, #0
	movs	r5, #0
	ldr	r1, [r7, #0x7c]
	cmp	r5, r1
	beq	.L08099266
	cmp	r1, #0
	beq	.L08099266
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08099266:
	str	r5, [r4]
	movs	r0, #0xcb
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	func_08008918
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008948
	adds	r2, r0, #0
	ldr	r0, [pc, #0x2f8]
	str	r0, [sp]
	movs	r0, #0
	mov	r3, r8
	strb	r0, [r3]
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r3, #8
	bl	func_080CB96C
	adds	r5, r6, #0
	adds	r4, r0, #0
	ldr	r1, [r7, #0x7c]
	cmp	r4, r1
	beq	.L080992B6
	cmp	r1, #0
	beq	.L080992B6
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080992B6:
	str	r4, [r5]
	ldr	r0, [r7, #0x7c]
	bl	func_080CBB20
	ldr	r4, [pc, #0x2c0]
	movs	r3, #0xc4
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x2b0]
	adds	r1, r1, r0
	movs	r2, #0xe0
	lsls	r2, r2, #1
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r6, [sp, #0xfc]
	movs	r0, #0
	str	r0, [sp, #0x10]
	strh	r0, [r6, #4]
	ldr	r1, [sp, #0x100]
	str	r0, [sp, #0x18]
	strh	r0, [r1, #4]
	ldr	r1, [sp, #0x104]
	mov	r8, r1
	str	r0, [sp, #0x20]
	strh	r0, [r1, #4]
	str	r0, [sp, #0x28]
	mov	r2, sb
	strh	r0, [r2, #4]
	movs	r3, #0xe4
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0xf8]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x30
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r5, [sp, #0xec]
	adds	r0, r5, #0
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r6, #0
	adds	r0, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x20]
	movs	r1, #0xba
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x240]
	mov	sb, r2
	adds	r1, r0, r2
	ldr	r0, [sp, #0x20]
	movs	r2, #0
	cmp	r0, #0
	beq	.L08099356
	mov	r3, r8
	ldrh	r2, [r3, #4]
.L08099356:
	adds	r0, r4, #0
	bl	func_08008E6C
	mov	r0, sl
	ldr	r4, [r0]
	ldr	r0, [sp, #0xf0]
	ldr	r3, [r4, #0xc]
	mov	r1, sl
	movs	r2, #1
	bl	func_080D30D0
	add	r0, sp, #0xd8
	ldr	r0, [r0]
	ldrh	r2, [r0]
	adds	r0, r5, #0
	ldr	r3, [r4, #0x10]
	mov	r1, sl
	bl	func_080D30D0
	adds	r0, r5, #0
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r1, r6, #0
	adds	r0, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r4, [sp, #0x20]
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	mov	r2, sb
	adds	r1, r0, r2
	ldr	r0, [sp, #0x20]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080993B6
	mov	r3, r8
	ldrh	r2, [r3, #4]
.L080993B6:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r0, [sp, #0xec]
	ldr	r1, [sp, #0xf4]
	movs	r2, #0
	bl	func_0805E4D4
	ldr	r1, [sp, #0xfc]
	ldr	r0, [sp, #0xec]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	ldr	r4, [sp, #0x20]
	movs	r3, #0xbe
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #5
	mov	r2, sb
	adds	r1, r0, r2
	ldr	r0, [sp, #0x20]
	movs	r2, #0
	cmp	r0, #0
	beq	.L080993F6
	ldr	r3, [sp, #0x104]
	ldrh	r2, [r3, #4]
.L080993F6:
	adds	r0, r4, #0
	bl	func_08008E6C
	ldr	r4, [sp, #0x18]
	movs	r1, #0xbc
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_08007D54
	lsls	r0, r0, #5
	ldr	r2, [pc, #0x174]
	adds	r1, r0, r2
	ldr	r0, [sp, #0x18]
	movs	r2, #0
	cmp	r0, #0
	beq	.L0809941C
	ldr	r3, [sp, #0x100]
	ldrh	r2, [r3, #4]
.L0809941C:
	adds	r0, r4, #0
	bl	func_08008E6C
	movs	r4, #0xc0
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	lsls	r1, r1, #5
	ldr	r0, [pc, #0x150]
	adds	r1, r1, r0
	movs	r2, #0xe0
	lsls	r2, r2, #3
	movs	r0, #0
	bl	func_08008EC0
	movs	r1, #0
	mov	sl, r1
	add	r4, sp, #0xc
	add	r6, sp, #0xe0
	ldr	r2, [pc, #0x140]
	mov	sb, r2
	movs	r3, #2
	mov	r8, r3
	add	r5, sp, #0xe4
	mov	r0, sp
	adds	r0, #0x54
	str	r0, [sp, #0xe8]
.L08099458:
	mov	r1, sb
	ldrb	r0, [r1]
	strb	r0, [r4]
	cmp	r0, #0
	beq	.L080994BC
	ldrb	r0, [r1, #1]
	strb	r0, [r4, #1]
	mov	r2, r8
	strh	r2, [r6]
	strh	r2, [r6, #2]
	ldr	r0, [r6]
	add	r1, sp, #0x54
	movs	r2, #0
	bl	func_0804E5C8
	ldrb	r0, [r4]
	lsls	r0, r0, #8
	ldrb	r1, [r4, #1]
	orrs	r1, r0
	mov	r3, r8
	strh	r3, [r5]
	strh	r3, [r5, #2]
	ldr	r0, [r5]
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	add	r1, sp, #0x54
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E3D4
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r1, r0, #0
	mov	r2, sl
	lsls	r0, r2, #2
	adds	r1, r1, r0
	lsls	r1, r1, #5
	ldr	r3, [pc, #0xd0]
	adds	r1, r1, r3
	ldr	r0, [sp, #0xe8]
	movs	r2, #0x80
	bl	func_08008E6C
.L080994BC:
	movs	r0, #2
	add	sb, r0
	movs	r1, #1
	add	sl, r1
	mov	r2, sl
	cmp	r2, #0xa
	ble	.L08099458
	movs	r3, #0xc2
	lsls	r3, r3, #2
	adds	r4, r7, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r1, [pc, #0xac]
	adds	r0, r0, r1
	movs	r2, #0xf8
	lsls	r2, r2, #2
	adds	r1, r2, #0
	strh	r1, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r3, [pc, #0x9c]
	adds	r0, r0, r3
	movs	r1, #0
	strh	r1, [r0]
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	lsls	r0, r0, #5
	ldr	r4, [pc, #0x90]
	adds	r0, r0, r4
	ldr	r2, [pc, #0x90]
	adds	r1, r2, #0
	strh	r1, [r0]
	ldr	r0, [pc, #0x8c]
	ldr	r4, [pc, #0x90]
	adds	r1, r7, r4
	movs	r2, #0xc0
	lsls	r2, r2, #2
	bl	func_08008EC0
	movs	r3, #0
	ldr	r6, [pc, #0x84]
	ldr	r5, [pc, #0x88]
.L08099520:
	adds	r3, #1
	lsls	r0, r3, #2
	adds	r0, r0, r6
	ldrb	r1, [r0]
	ldrb	r2, [r0, #1]
	adds	r0, r1, #1
	lsls	r0, r0, #1
	lsls	r2, r2, #6
	adds	r0, r0, r4
	adds	r0, r2, r0
	adds	r0, r0, r7
	lsls	r1, r1, #1
	adds	r1, r1, r4
	adds	r2, r2, r1
	adds	r2, r2, r7
	movs	r1, #1
.L08099540:
	strh	r5, [r2]
	strh	r5, [r0]
	adds	r0, #0x40
	adds	r2, #0x40
	subs	r1, #1
	cmp	r1, #0
	bge	.L08099540
	cmp	r3, #7
	ble	.L08099520
	movs	r3, #8
	ldr	r4, [pc, #0x54]
	adds	r0, r7, r4
	movs	r2, #2
	movs	r1, #0xb
.L0809955C:
	strh	r3, [r0]
	strh	r2, [r0, #2]
	adds	r0, #0x40
	subs	r1, #1
	cmp	r1, #0
	bge	.L0809955C
	add	sp, #0x108
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.word	0x08100B84
	.word	0x084D6C38
	.word	0x06010000
	.word	0x05000200
	.word	0x08100B88
	.word	0x05000202
	.word	0x05000204
	.word	0x00004218
	.word	0x00030003
	.word	0x00002BD0
	.word	0x08118A44
	.word	0x0000101C
	.word	0x00002BEC
	.size func_08099120, .-func_08099120

@ ------------------------------------------------------------
@ func_080995B0  @ ROM 0x0995B0  (2150 bytes, 978 ins)  [Stan: func_08099ACC @ 08099ACC]
@   refs: 0x08118A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080995B0
	.type func_080995B0, %function
func_080995B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x98
	adds	r7, r0, #0
	mov	r1, sp
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0xc]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x14]
	strb	r2, [r1, #0x18]
	add	r5, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r5, #4]
	add	r4, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r4, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	adds	r0, r7, #0
	bl	func_08099E18
	ldr	r1, [pc, #0x288]
	adds	r0, r7, r1
	ldrb	r0, [r0]
	movs	r2, #0
	str	r2, [sp, #0x7c]
	cmp	r0, #0
	beq	.L08099608
	movs	r3, #0xc
	str	r3, [sp, #0x7c]
.L08099608:
	ldr	r1, [pc, #0x278]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	ldr	r4, [pc, #0x278]
	ands	r0, r4
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	ldr	r1, [pc, #0x270]
	ands	r0, r1
	ldr	r1, [pc, #0x270]
	ands	r0, r1
	ldr	r1, [pc, #0x270]
	ands	r0, r1
	ldr	r1, [pc, #0x270]
	ands	r0, r1
	ldr	r1, [pc, #0x270]
	ands	r0, r1
	ldr	r1, [pc, #0x270]
	ands	r0, r1
	adds	r1, #1
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	movs	r5, #0xc2
	lsls	r5, r5, #2
	adds	r0, r7, r5
	ldr	r1, [r0, #4]
	bl	func_080074C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r1, #0xf
	ands	r0, r1
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x254]
	add	r3, sp, #0x5c
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x250]
	ands	r1, r0
	ands	r1, r4
	movs	r0, #0x80
	lsls	r0, r0, #3
	orrs	r1, r0
	str	r1, [r3, #4]
	ldr	r1, [pc, #0x244]
	ldr	r0, [sp, #0x5c]
	ands	r0, r1
	str	r0, [sp, #0x5c]
	movs	r4, #0
	mov	sb, r3
	movs	r6, #0x9d
	lsls	r6, r6, #2
	adds	r6, r7, r6
	str	r6, [sp, #0x88]
	add	r0, sp, #0x3c
	mov	sl, r0
	movs	r1, #0xe6
	lsls	r1, r1, #1
	adds	r1, r7, r1
	str	r1, [sp, #0x80]
	movs	r2, #0x81
	lsls	r2, r2, #2
	adds	r2, r7, r2
	str	r2, [sp, #0x84]
	movs	r3, #0xc0
	lsls	r3, r3, #2
	adds	r3, r7, r3
	str	r3, [sp, #0x8c]
	movs	r6, #0xb8
	mov	r8, sb
.L08099698:
	ldr	r1, [pc, #0x214]
	ands	r1, r6
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x214]
	ldr	r0, [sp, #0x5c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x5c]
	ldr	r5, [sp, #0x8c]
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007D54
	lsls	r1, r4, #2
	adds	r0, r0, r1
	ldr	r1, [sp, #0x7c]
	adds	r0, r0, r1
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x1f8]
	mov	r3, r8
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L080996EC
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x5c]
	str	r0, [r1]
	mov	r5, sb
	ldrh	r0, [r5, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L080996EC:
	adds	r6, #0x10
	adds	r4, #1
	cmp	r4, #2
	ble	.L08099698
	ldr	r6, [pc, #0x188]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08099786
	mov	r0, sb
	ldrb	r1, [r0, #3]
	movs	r0, #0x3f
	ands	r0, r1
	mov	r1, sb
	strb	r0, [r1, #3]
	movs	r1, #0x18
	add	r0, sp, #0x5c
	strb	r1, [r0]
	movs	r5, #0
	mov	r4, sb
	movs	r2, #0xd0
	mov	r8, r2
	movs	r3, #0xc4
	lsls	r3, r3, #2
	adds	r3, r7, r3
	str	r3, [sp, #0x90]
.L08099720:
	ldr	r6, [pc, #0x18c]
	adds	r0, r6, #0
	mov	r2, r8
	ands	r2, r0
	ldrh	r0, [r4, #2]
	ldr	r3, [pc, #0x190]
	adds	r1, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r4, #2]
	ldr	r6, [sp, #0x90]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	ldr	r2, [pc, #0x140]
	adds	r1, r7, r2
	adds	r1, r1, r5
	ldrb	r2, [r1]
	adds	r2, r2, r0
	ldr	r3, [pc, #0x174]
	adds	r0, r3, #0
	ands	r2, r0
	ldrh	r0, [r4, #4]
	ldr	r6, [pc, #0x164]
	adds	r1, r6, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r4, #4]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldrb	r2, [r3]
	cmp	r2, #0x7f
	bhi	.L0809977C
	lsls	r1, r2, #3
	adds	r1, #4
	adds	r1, r3, r1
	ldr	r0, [sp, #0x5c]
	str	r0, [r1]
	mov	r6, sb
	ldrh	r0, [r6, #4]
	strh	r0, [r1, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0809977C:
	movs	r0, #8
	add	r8, r0
	adds	r5, #1
	cmp	r5, #2
	ble	.L08099720
.L08099786:
	movs	r1, #0xa8
	lsls	r1, r1, #2
	adds	r5, r7, r1
	movs	r2, #0x9c
	lsls	r2, r2, #2
	adds	r4, r7, r2
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r5]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x88]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	mov	r1, sl
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	mov	r0, sl
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r1, sp
	movs	r6, #0xa1
	lsls	r6, r6, #2
	adds	r0, r7, r6
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	movs	r6, #0xc6
	lsls	r6, r6, #2
	adds	r4, r7, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r1, #0xc8
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r0, #2
	strh	r0, [r1, #8]
	mov	r0, sp
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strb	r3, [r0, #0x18]
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L0809981A
	b	.L08099998
.L0809981A:
	ldr	r0, [sp, #0x24]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08099826
	mov	r5, sp
	ldrh	r1, [r5, #0x28]
.L08099826:
	cmp	r1, #0
	bne	.L0809982C
	b	.L08099998
.L0809982C:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	mov	r8, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0809984E
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L0809984E:
	str	r5, [sp, #0x90]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x70]
	adds	r2, r2, r1
	mov	r0, sl
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080998C8
	cmp	r1, #0
	beq	.L08099876
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099876:
	ldr	r5, [sp, #0x90]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08099998
	.word	0x00000369
	.word	0xFFFFFCFF
	.word	0xFFFFF3FF
	.word	0xFFFFDFFF
	.word	0xFFFF3FFF
	.word	0xF1FFFFFF
	.word	0xEFFFFFFF
	.word	0xDFFFFFFF
	.word	0x3FFFFFFF
	.word	0xFFFF0FFF
	.word	0x0000FFFF
	.word	0xFFFFFF00
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFC00
	.word	0xFFFFFE00
	.word	0x000003FF
	.word	0x06010000
.L080998C8:
	mov	r8, r1
	mov	r6, sb
	str	r6, [sp, #0x68]
	ldr	r1, [sp, #0x90]
	ldr	r0, [r1]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x64]
	add	r1, sp, #0x68
	add	r0, sp, #0x64
	cmp	r4, #1
	bhs	.L080998E4
	adds	r0, r1, #0
.L080998E4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08099902
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08099906
	mov	r0, sb
	bl	func_080D3378
	b	.L08099906
.L08099902:
	movs	r0, #0
	mov	sb, r0
.L08099906:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r3, [sp, #0x90]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L0809992C
.L08099914:
	cmp	r3, #0
	beq	.L08099924
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099924:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08099914
.L0809992C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x68]
	cmp	r0, #1
	bne	.L08099948
	cmp	r5, #0
	beq	.L08099944
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099944:
	adds	r5, #0x10
	b	.L08099970
.L08099948:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L0809996E
.L08099950:
	cmp	r2, #0
	beq	.L08099960
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099960:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08099950
.L0809996E:
	adds	r5, r2, #0
.L08099970:
	ldr	r6, [sp, #0x90]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08099982
.L0809997C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0809997C
.L08099982:
	cmp	r0, #0
	beq	.L0809998A
	bl	func_080CFAE4
.L0809998A:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	ldr	r2, [sp, #0x90]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08099998:
	movs	r6, #0
	mov	r5, sp
	ldr	r3, [pc, #0x17c]
	mov	r8, r3
.L080999A0:
	lsls	r0, r6, #2
	ldr	r4, [pc, #0x17c]
	adds	r0, r0, r4
	adds	r0, r7, r0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	adds	r4, r6, #1
	cmp	r0, #0
	bne	.L080999E0
	lsls	r1, r4, #2
	add	r1, r8
	ldrb	r0, [r1]
	adds	r0, #8
	strh	r0, [r5]
	ldrb	r0, [r1, #1]
	strh	r0, [r5, #2]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L080999D8
	mov	r0, sp
	ldrh	r2, [r0, #0x20]
.L080999D8:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L080999E0:
	ldr	r2, [pc, #0x140]
	adds	r1, r7, r2
	ldr	r3, [pc, #0x140]
	adds	r0, r7, r3
	ldrb	r1, [r1]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	asrs	r0, r6
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L08099A24
	lsls	r1, r4, #2
	add	r1, r8
	ldrb	r0, [r1]
	adds	r0, #0x80
	strh	r0, [r5]
	ldrb	r0, [r1, #1]
	strh	r0, [r5, #2]
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08099A1C
	mov	r6, sp
	ldrh	r2, [r6, #0x20]
.L08099A1C:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
.L08099A24:
	adds	r6, r4, #0
	cmp	r6, #7
	ble	.L080999A0
	movs	r0, #0xfc
	lsls	r0, r0, #1
	adds	r5, r7, r0
	movs	r1, #0xe4
	lsls	r1, r1, #1
	adds	r4, r7, r1
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r5]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x80]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r0, sl
	mov	r1, sl
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x1c
	mov	r0, sl
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	mov	r1, sp
	movs	r6, #0xee
	lsls	r6, r6, #1
	adds	r0, r7, r6
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x28
	strh	r0, [r1, #2]
	movs	r6, #0xb8
	lsls	r6, r6, #2
	adds	r4, r7, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	movs	r1, #0xba
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r1, #1
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strh	r3, [r0, #8]
	strb	r1, [r0, #0x18]
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08099AC8
	b	.L08099C00
.L08099AC8:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	mov	r8, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08099AEA
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L08099AEA:
	str	r5, [sp, #0x90]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x3c]
	adds	r2, r2, r1
	mov	r0, sl
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08099B30
	cmp	r1, #0
	beq	.L08099B12
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099B12:
	ldr	r5, [sp, #0x90]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08099C00
	.word	0x08118A20
	.word	0x00002BB0
	.word	0x00002B90
	.word	0x00002BA7
	.word	0x06010000
.L08099B30:
	mov	r8, r1
	mov	r6, sb
	str	r6, [sp, #0x70]
	ldr	r1, [sp, #0x90]
	ldr	r0, [r1]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x6c]
	add	r1, sp, #0x70
	add	r0, sp, #0x6c
	cmp	r4, #1
	bhs	.L08099B4C
	adds	r0, r1, #0
.L08099B4C:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08099B6A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08099B6E
	mov	r0, sb
	bl	func_080D3378
	b	.L08099B6E
.L08099B6A:
	movs	r0, #0
	mov	sb, r0
.L08099B6E:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r3, [sp, #0x90]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08099B94
.L08099B7C:
	cmp	r3, #0
	beq	.L08099B8C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099B8C:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08099B7C
.L08099B94:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x70]
	cmp	r0, #1
	bne	.L08099BB0
	cmp	r5, #0
	beq	.L08099BAC
	adds	r0, r5, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099BAC:
	adds	r5, #0x10
	b	.L08099BD8
.L08099BB0:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L08099BD6
.L08099BB8:
	cmp	r2, #0
	beq	.L08099BC8
	adds	r0, r2, #0
	add	r1, sp, #0x3c
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099BC8:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08099BB8
.L08099BD6:
	adds	r5, r2, #0
.L08099BD8:
	ldr	r6, [sp, #0x90]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08099BEA
.L08099BE4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08099BE4
.L08099BEA:
	cmp	r0, #0
	beq	.L08099BF2
	bl	func_080CFAE4
.L08099BF2:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	ldr	r2, [sp, #0x90]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08099C00:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08099C16
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08099C16:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	movs	r6, #0x8c
	lsls	r6, r6, #2
	adds	r5, r7, r6
	movs	r0, #0x80
	lsls	r0, r0, #2
	adds	r4, r7, r0
	adds	r0, r4, #0
	bl	func_0805E634
	str	r0, [r5]
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r4, [sp, #0x84]
	ldr	r0, [r4]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	mov	r4, sl
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x1c
	ldm	r4!, {r1, r2, r6}
	stm	r0!, {r1, r2, r6}
	ldm	r4!, {r1, r3, r6}
	stm	r0!, {r1, r3, r6}
	ldm	r4!, {r2, r3}
	stm	r0!, {r2, r3}
	mov	r1, sp
	movs	r4, #0x85
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r0, #0xe8
	strh	r0, [r1]
	movs	r0, #0x50
	strh	r0, [r1, #2]
	movs	r3, #0xb8
	lsls	r3, r3, #2
	adds	r4, r7, r3
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	mov	r1, sp
	adds	r0, #2
	strh	r0, [r1, #6]
	movs	r6, #0xba
	lsls	r6, r6, #2
	adds	r0, r7, r6
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	mov	r0, sp
	movs	r1, #1
	movs	r2, #1
	mov	sb, r2
	mov	r3, sb
	strh	r3, [r0, #8]
	strb	r1, [r0, #0x18]
	ldrb	r0, [r5]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	blt	.L08099CBE
	b	.L08099DE8
.L08099CBE:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	ldr	r6, [sp, #0x24]
	mov	r8, r6
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [sp, #0x24]
	movs	r3, #0
	cmp	r0, #0
	beq	.L08099CE0
	mov	r0, sp
	ldrh	r3, [r0, #0x28]
.L08099CE0:
	str	r5, [sp, #0x90]
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x2c]
	adds	r2, r2, r1
	mov	r0, sl
	mov	r1, r8
	bl	func_08008F14
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08099D18
	cmp	r1, #0
	beq	.L08099D08
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099D08:
	ldr	r5, [sp, #0x90]
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08099DE8
	.word	0x00400000
	.byte	0x01
	.byte	0x06
.L08099D18:
	mov	r8, r1
	mov	r6, sb
	str	r6, [sp, #0x78]
	ldr	r1, [sp, #0x90]
	ldr	r0, [r1]
	mov	r2, r8
	subs	r0, r2, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r1, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L08099D34
	adds	r0, r1, #0
.L08099D34:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08099D52
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08099D56
	mov	r0, sb
	bl	func_080D3378
	b	.L08099D56
.L08099D52:
	movs	r0, #0
	mov	sb, r0
.L08099D56:
	adds	r5, r0, #0
	str	r5, [sp, #0x94]
	ldr	r3, [sp, #0x90]
	ldr	r2, [r3]
	adds	r3, r5, #0
	cmp	r2, r8
	beq	.L08099D7C
.L08099D64:
	cmp	r3, #0
	beq	.L08099D74
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099D74:
	adds	r2, #0x10
	adds	r3, #0x10
	cmp	r2, r8
	bne	.L08099D64
.L08099D7C:
	adds	r5, r3, #0
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L08099D98
	cmp	r5, #0
	beq	.L08099D94
	adds	r0, r5, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099D94:
	adds	r5, #0x10
	b	.L08099DC0
.L08099D98:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L08099DBE
.L08099DA0:
	cmp	r2, #0
	beq	.L08099DB0
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r5, r6}
	stm	r0!, {r3, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08099DB0:
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
	adds	r2, #0x10
	mov	r5, r8
	cmp	r5, #0
	bne	.L08099DA0
.L08099DBE:
	adds	r5, r2, #0
.L08099DC0:
	ldr	r6, [sp, #0x90]
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08099DD2
.L08099DCC:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08099DCC
.L08099DD2:
	cmp	r0, #0
	beq	.L08099DDA
	bl	func_080CFAE4
.L08099DDA:
	ldr	r0, [sp, #0x94]
	add	r0, sb
	ldr	r1, [sp, #0x94]
	ldr	r2, [sp, #0x90]
	str	r1, [r2]
	str	r5, [r2, #4]
	str	r0, [r2, #0xc]
.L08099DE8:
	adds	r0, r7, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08099DFE
	mov	r4, sp
	ldrh	r2, [r4, #0x20]
.L08099DFE:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	add	sp, #0x98
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080995B0, .-func_080995B0

@ ------------------------------------------------------------
@ func_08099E18  @ ROM 0x099E18  (238 bytes, 112 ins)  [Stan: func_0809A3E0 @ 0809A3E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08099E18
	.type func_08099E18, %function
func_08099E18:
	push	{r4, r5, r6, lr}
	sub	sp, #0x5c
	adds	r5, r0, #0
	mov	r1, sp
	movs	r2, #0
	movs	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r0, [r1, #8]
	str	r0, [sp, #0xc]
	strb	r2, [r1, #0x10]
	strb	r2, [r1, #0x11]
	str	r0, [sp, #0x14]
	strb	r2, [r1, #0x18]
	add	r6, sp, #0x1c
	str	r0, [sp, #0x1c]
	strh	r0, [r6, #4]
	add	r1, sp, #0x24
	str	r0, [sp, #0x24]
	strh	r0, [r1, #4]
	add	r1, sp, #0x2c
	str	r0, [sp, #0x2c]
	strh	r0, [r1, #4]
	add	r1, sp, #0x34
	str	r0, [sp, #0x34]
	strh	r0, [r1, #4]
	movs	r0, #0x8e
	lsls	r0, r0, #2
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0805E634
	ldr	r1, [r4]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	movs	r4, #0x8f
	lsls	r4, r4, #2
	adds	r0, r5, r4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x3c
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x3c
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r6, #0
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	mov	r1, sp
	movs	r3, #0x93
	lsls	r3, r3, #2
	adds	r0, r5, r3
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r1, sp
	movs	r4, #0xd8
	lsls	r4, r4, #2
	adds	r0, r5, r4
	ldrh	r0, [r0]
	strh	r0, [r1]
	ldr	r2, [pc, #0x54]
	adds	r0, r5, r2
	ldrh	r0, [r0]
	strh	r0, [r1, #2]
	movs	r3, #0xbc
	lsls	r3, r3, #2
	adds	r0, r5, r3
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r1, sp
	strh	r0, [r1, #6]
	subs	r4, #0x68
	adds	r0, r5, r4
	ldr	r1, [r0, #4]
	bl	func_080074C8
	mov	r1, sp
	strh	r0, [r1, #4]
	movs	r2, #1
	movs	r0, #1
	strh	r0, [r1, #8]
	mov	r0, sp
	strb	r2, [r0, #0x18]
	adds	r0, r5, #0
	bl	func_08008928
	adds	r3, r0, #0
	ldr	r0, [sp, #0x1c]
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, #0
	beq	.L08099EF6
	ldrh	r2, [r6, #4]
.L08099EF6:
	adds	r0, r3, #0
	mov	r3, sp
	bl	func_0805E6E0
	add	sp, #0x5c
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00000362
	.size func_08099E18, .-func_08099E18

@ ------------------------------------------------------------
@ func_08099F0C  @ ROM 0x099F0C  (60 bytes, 28 ins)  [Stan: func_0809A4D4 @ 0809A4D4]
@   refs: 0x080E767C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08099F0C
	.type func_08099F0C, %function
func_08099F0C:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r6, r2, #0
	lsls	r4, r3, #0x18
	lsrs	r4, r4, #0x18
	ldr	r0, [pc, #0x28]
	str	r0, [r5]
	ldr	r0, [pc, #0x28]
	bl	func_080005D4
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_08094594
	str	r0, [r5, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r5, #8]
	adds	r0, r5, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E767C
	.word	0x000033E0
	.size func_08099F0C, .-func_08099F0C

@ ------------------------------------------------------------
@ func_08099F50  @ ROM 0x099F50  (60 bytes, 27 ins)  [Stan: func_0809A518 @ 0809A518]
@   refs: 0x080E767C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08099F50
	.type func_08099F50, %function
func_08099F50:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08099F6C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08099F6C:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08099F7E
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08099F7E:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E767C
	.size func_08099F50, .-func_08099F50

@ ------------------------------------------------------------
@ func_08099F90  @ ROM 0x099F90  (52 bytes, 24 ins)  [Stan: func_0809A558 @ 0809A558]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08099F90
	.type func_08099F90, %function
func_08099F90:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r4, #4]
	mov	r0, sp
	bl	func_08094A40
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08099FB2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08099FB2:
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08099F90, .-func_08099F90

@ ------------------------------------------------------------
@ func_08099FC4  @ ROM 0x099FC4  (798 bytes, 384 ins)  [Stan: func_0809A58C @ 0809A58C]
@   refs: 0x08100C48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08099FC4
	.type func_08099FC4, %function
func_08099FC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	str	r0, [sp, #0x24]
	str	r1, [sp, #0x28]
	ldr	r0, [pc, #0x78]
	mov	r8, r0
	add	r1, sp, #0x10
	movs	r0, #0
	strh	r0, [r1]
	ldr	r2, [sp, #0x28]
	ldrh	r0, [r2, #0x12]
	lsls	r0, r0, #0x14
	lsrs	r0, r0, #0x14
	strh	r0, [r1, #6]
	mov	r3, r8
	ldrh	r0, [r3]
	mov	sl, r1
	cmp	r0, #0
	bne	.L08099FF4
	b	.L0809A2C4
.L08099FF4:
	adds	r2, #2
	str	r2, [sp, #0x2c]
.L08099FF8:
	movs	r0, #0
	mov	r4, sl
	strh	r0, [r4, #2]
	strh	r0, [r4, #4]
	ldr	r1, [sp, #0x28]
	ldrh	r0, [r1, #0x12]
	lsls	r0, r0, #0x14
	lsrs	r4, r0, #0x14
	ldr	r2, [sp, #0x2c]
	mov	r1, sp
	movs	r3, #7
.L0809A00E:
	ldrh	r0, [r2]
	strh	r0, [r1]
	adds	r2, #2
	adds	r1, #2
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809A00E
	movs	r2, #0
	mov	ip, r2
	mov	r3, r8
	ldrh	r1, [r3, #6]
	movs	r0, #0x80
	lsls	r0, r0, #5
	ands	r0, r1
	adds	r5, r1, #0
	cmp	r0, #0
	beq	.L0809A048
	movs	r2, #0x42
	ands	r2, r4
	cmp	r2, #2
	beq	.L0809A044
	movs	r1, #0x40
	eors	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	mov	ip, r0
.L0809A044:
	ldr	r0, [pc, #0xc]
	ands	r4, r0
.L0809A048:
	movs	r3, #0
	movs	r6, #1
	adds	r1, r5, #0
	b	.L0809A05A
	.word	0x08100C48
	.word	0x0000FFBD
.L0809A058:
	adds	r3, #1
.L0809A05A:
	cmp	r3, #0xb
	bgt	.L0809A078
	adds	r2, r6, #0
	lsls	r2, r3
	ands	r2, r1
	cmp	r2, #0
	beq	.L0809A058
	adds	r0, r4, #0
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809A074
	eors	r4, r2
	b	.L0809A058
.L0809A074:
	movs	r0, #1
	mov	ip, r0
.L0809A078:
	cmp	r4, #0
	beq	.L0809A0BC
	mov	r1, r8
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	beq	.L0809A0B4
	adds	r2, r0, #0
	ldrh	r1, [r2]
	cmp	r1, #0
	beq	.L0809A0B4
	mov	r3, sl
.L0809A08E:
	adds	r0, r4, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809A0AC
	eors	r4, r1
	movs	r0, #2
	ldrsb	r0, [r2, r0]
	ldrh	r1, [r3, #2]
	adds	r1, r1, r0
	strh	r1, [r3, #2]
	movs	r0, #3
	ldrsb	r0, [r2, r0]
	ldrh	r1, [r3, #4]
	adds	r0, r0, r1
	strh	r0, [r3, #4]
.L0809A0AC:
	adds	r2, #4
	ldrh	r1, [r2]
	cmp	r1, #0
	bne	.L0809A08E
.L0809A0B4:
	cmp	r4, #0
	beq	.L0809A0BC
	movs	r2, #1
	mov	ip, r2
.L0809A0BC:
	mov	r3, r8
	ldr	r4, [r3, #8]
	ldrh	r0, [r4]
	cmp	r0, #0
	bne	.L0809A0C8
	b	.L0809A214
.L0809A0C8:
	mov	r7, sp
	movs	r0, #0x80
	lsls	r0, r0, #8
	mov	sb, r0
.L0809A0D0:
	ldr	r6, [pc, #0x14]
	ldrh	r1, [r4]
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	beq	.L0809A12A
	cmp	r1, r0
	bgt	.L0809A0F0
	subs	r0, #1
	cmp	r1, r0
	beq	.L0809A104
	b	.L0809A1A4
	.word	0xFFFF0000
	.word	0x02010000
	.byte	0x00
	.byte	0x00
.L0809A0F0:
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	beq	.L0809A150
	adds	r0, #1
	cmp	r1, r0
	beq	.L0809A176
	b	.L0809A1A4
	.word	0x02020000
	.byte	0x00
	.byte	0x00
.L0809A104:
	movs	r1, #0
	ldrh	r0, [r7]
	subs	r0, #0x10
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bls	.L0809A184
.L0809A112:
	adds	r1, #1
	cmp	r1, #7
	bgt	.L0809A1E4
	lsls	r0, r1, #1
	add	r0, sp, r0
	ldrh	r0, [r0]
	subs	r0, #0x10
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bhi	.L0809A112
	b	.L0809A19E
.L0809A12A:
	movs	r1, #0
	ldrh	r0, [r7]
	subs	r0, #0x1d
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bls	.L0809A184
.L0809A138:
	adds	r1, #1
	cmp	r1, #7
	bgt	.L0809A1E4
	lsls	r0, r1, #1
	add	r0, sp, r0
	ldrh	r0, [r0]
	subs	r0, #0x1d
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bhi	.L0809A138
	b	.L0809A19E
.L0809A150:
	movs	r1, #0
	ldrh	r0, [r7]
	subs	r0, #0x23
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bls	.L0809A184
.L0809A15E:
	adds	r1, #1
	cmp	r1, #7
	bgt	.L0809A1E4
	lsls	r0, r1, #1
	add	r0, sp, r0
	ldrh	r0, [r0]
	subs	r0, #0x23
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bhi	.L0809A15E
	b	.L0809A19E
.L0809A176:
	movs	r1, #0
	ldrh	r0, [r7]
	subs	r0, #0x17
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bhi	.L0809A188
.L0809A184:
	movs	r6, #0
	b	.L0809A1E4
.L0809A188:
	adds	r1, #1
	cmp	r1, #7
	bgt	.L0809A1E4
	lsls	r0, r1, #1
	add	r0, sp, r0
	ldrh	r0, [r0]
	subs	r0, #0x17
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #5
	bhi	.L0809A188
.L0809A19E:
	lsls	r0, r1, #0x10
	lsrs	r6, r0, #0x10
	b	.L0809A1E4
.L0809A1A4:
	movs	r2, #0
	ldrh	r1, [r4]
	ldr	r3, [pc, #0x2c]
	ands	r3, r1
	mov	r0, sb
	ands	r0, r1
	lsls	r0, r0, #0x10
	lsrs	r5, r0, #0x10
	mov	r1, sp
.L0809A1B6:
	ldrh	r0, [r1]
	cmp	r0, r3
	bne	.L0809A1DC
	lsls	r0, r2, #0x10
	lsrs	r6, r0, #0x10
	cmp	r5, #0
	beq	.L0809A1E4
	movs	r2, #0x80
	lsls	r2, r2, #8
.L0809A1C8:
	adds	r4, #2
	ldrh	r1, [r4]
	adds	r0, r2, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0809A1C8
	b	.L0809A1E4
	.word	0x0FFF0000
	.byte	0x00
	.byte	0x00
.L0809A1DC:
	adds	r1, #2
	adds	r2, #1
	cmp	r2, #7
	ble	.L0809A1B6
.L0809A1E4:
	lsls	r0, r6, #0x10
	asrs	r0, r0, #0x10
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r0, r1
	bne	.L0809A200
	ldrh	r1, [r4]
	mov	r0, sb
	ands	r0, r1
	cmp	r0, #0
	bne	.L0809A20A
	movs	r2, #1
	mov	ip, r2
	b	.L0809A214
.L0809A200:
	lsls	r0, r0, #1
	mov	r3, sp
	adds	r1, r3, r0
	movs	r0, #0
	strh	r0, [r1]
.L0809A20A:
	adds	r4, #2
	ldrh	r0, [r4]
	cmp	r0, #0
	beq	.L0809A214
	b	.L0809A0D0
.L0809A214:
	movs	r2, #0
	mov	r1, sp
	movs	r3, #7
.L0809A21A:
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0809A22A
	lsls	r0, r2, #0x10
	movs	r4, #0x80
	lsls	r4, r4, #9
	adds	r0, r0, r4
	lsrs	r2, r0, #0x10
.L0809A22A:
	adds	r1, #2
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809A21A
	cmp	r2, #0
	beq	.L0809A280
	mov	r1, r8
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L0809A280
	adds	r2, r0, #0
	ldrh	r0, [r2]
	cmp	r0, #0
	beq	.L0809A280
	mov	r3, sl
	movs	r7, #0
.L0809A24A:
	movs	r4, #0
	adds	r6, r2, #4
	ldrh	r5, [r2]
	mov	r1, sp
.L0809A252:
	ldrh	r0, [r1]
	cmp	r0, r5
	bne	.L0809A270
	strh	r7, [r1]
	movs	r0, #2
	ldrsb	r0, [r2, r0]
	ldrh	r1, [r3, #2]
	adds	r1, r1, r0
	strh	r1, [r3, #2]
	movs	r0, #3
	ldrsb	r0, [r2, r0]
	ldrh	r2, [r3, #4]
	adds	r0, r0, r2
	strh	r0, [r3, #4]
	b	.L0809A278
.L0809A270:
	adds	r1, #2
	adds	r4, #1
	cmp	r4, #7
	ble	.L0809A252
.L0809A278:
	adds	r2, r6, #0
	ldrh	r0, [r2]
	cmp	r0, #0
	bne	.L0809A24A
.L0809A280:
	movs	r2, #0
	mov	r1, sp
	movs	r3, #7
.L0809A286:
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0809A296
	lsls	r0, r2, #0x10
	movs	r4, #0x80
	lsls	r4, r4, #9
	adds	r0, r0, r4
	lsrs	r2, r0, #0x10
.L0809A296:
	adds	r1, #2
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809A286
	cmp	r2, #0
	beq	.L0809A2A6
	movs	r0, #1
	mov	ip, r0
.L0809A2A6:
	mov	r1, ip
	cmp	r1, #0
	bne	.L0809A2B6
	mov	r2, r8
	ldrh	r0, [r2]
	mov	r3, sl
	strh	r0, [r3]
	b	.L0809A2C4
.L0809A2B6:
	movs	r4, #0x14
	add	r8, r4
	mov	r1, r8
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0809A2C4
	b	.L08099FF8
.L0809A2C4:
	ldr	r1, [sp, #0x24]
	mov	r0, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r0, [sp, #0x24]
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08099FC4, .-func_08099FC4

@ ------------------------------------------------------------
@ func_0809A2E4  @ ROM 0x09A2E4  (190 bytes, 89 ins)  [Stan: func_0809A8AC @ 0809A8AC]
@   refs: 0x08100C48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A2E4
	.type func_0809A2E4, %function
func_0809A2E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r5, r0, #0
	adds	r2, r5, #0
	movs	r4, #0x7f
	ldr	r0, [pc, #0x70]
	mov	sb, r0
	movs	r6, #0
	ldr	r1, [pc, #0x6c]
	mov	r8, r1
	movs	r0, #0x11
	rsbs	r0, r0, #0
	mov	ip, r0
	movs	r7, #1
	rsbs	r7, r7, #0
.L0809A306:
	strh	r6, [r2]
	ldrh	r1, [r2, #0x12]
	mov	r0, r8
	ands	r0, r1
	strh	r0, [r2, #0x12]
	ldrb	r1, [r2, #0x13]
	mov	r0, ip
	ands	r0, r1
	strb	r0, [r2, #0x13]
	adds	r3, r2, #0
	adds	r3, #0x14
	subs	r4, #1
	movs	r1, #7
	adds	r0, r2, #0
	adds	r0, #0x10
.L0809A324:
	strh	r6, [r0]
	subs	r0, #2
	subs	r1, #1
	cmp	r1, #0
	bge	.L0809A324
	adds	r2, r3, #0
	cmp	r4, r7
	bne	.L0809A306
	movs	r1, #0xa0
	lsls	r1, r1, #4
	adds	r0, r5, r1
	movs	r1, #0
	strb	r1, [r0]
	ldr	r2, [pc, #0x2c]
	adds	r0, r5, r2
	strb	r1, [r0]
	adds	r2, #1
	adds	r0, r5, r2
	strb	r1, [r0]
	adds	r2, #1
	adds	r0, r5, r2
	strb	r1, [r0]
	adds	r2, #1
	adds	r0, r5, r2
	strb	r1, [r0]
	adds	r2, #1
	adds	r0, r5, r2
	strb	r1, [r0]
	movs	r0, #0
	movs	r3, #0
	mov	r2, sb
	b	.L0809A388
	.word	0x08100C48
	.word	0xFFFFF000
	.word	0x00000A01
.L0809A370:
	cmp	r1, r0
	beq	.L0809A386
	lsls	r0, r3, #2
	adds	r0, r0, r3
	lsls	r0, r0, #2
	adds	r0, r5, r0
	strh	r1, [r0]
	adds	r0, r3, #1
	lsls	r0, r0, #0x10
	lsrs	r3, r0, #0x10
	ldrh	r0, [r2]
.L0809A386:
	adds	r2, #0x14
.L0809A388:
	ldrh	r1, [r2]
	cmp	r1, #0
	bne	.L0809A370
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	strb	r3, [r0]
	adds	r0, r5, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000A06
	.size func_0809A2E4, .-func_0809A2E4

@ ------------------------------------------------------------
@ func_0809A3A8  @ ROM 0x09A3A8  (74 bytes, 37 ins)  [Stan: func_0809A970 @ 0809A970]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A3A8
	.type func_0809A3A8, %function
func_0809A3A8:
	push	{r4, lr}
	lsls	r3, r2, #2
	adds	r3, r3, r2
	lsls	r3, r3, #2
	adds	r0, r0, r3
	ldrh	r2, [r0]
	strh	r2, [r1]
	ldrh	r3, [r0, #0x12]
	lsls	r3, r3, #0x14
	lsrs	r3, r3, #0x14
	ldrh	r4, [r1, #0x12]
	ldr	r2, [pc, #0x34]
	ands	r2, r4
	orrs	r2, r3
	strh	r2, [r1, #0x12]
	ldrb	r2, [r0, #0x13]
	movs	r3, #0x10
	ands	r3, r2
	ldrb	r4, [r1, #0x13]
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r2, r4
	orrs	r2, r3
	strb	r2, [r1, #0x13]
	adds	r2, r0, #2
	adds	r1, #2
	movs	r3, #7
.L0809A3DE:
	ldrh	r0, [r2]
	strh	r0, [r1]
	adds	r2, #2
	adds	r1, #2
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809A3DE
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFFF000
	.size func_0809A3A8, .-func_0809A3A8

@ ------------------------------------------------------------
@ func_0809A3F8  @ ROM 0x09A3F8  (104 bytes, 47 ins)  [Stan: func_0809A9C0 @ 0809A9C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A3F8
	.type func_0809A3F8, %function
func_0809A3F8:
	push	{r4, r5, r6, r7, lr}
	adds	r2, r1, #0
	adds	r3, r0, #0
	movs	r1, #0
	ldr	r4, [pc, #0x44]
	adds	r0, r3, r4
	ldrb	r4, [r0]
	cmp	r1, r4
	bge	.L0809A45A
	ldrh	r5, [r2]
	ldr	r7, [pc, #0x3c]
	adds	r6, r2, #2
	adds	r4, r0, #0
.L0809A412:
	ldrh	r0, [r3]
	cmp	r0, r5
	bne	.L0809A450
	ldrb	r0, [r3, #0x13]
	movs	r1, #0x10
	orrs	r0, r1
	strb	r0, [r3, #0x13]
	ldrh	r1, [r2, #0x12]
	lsls	r1, r1, #0x14
	lsrs	r1, r1, #0x14
	ldrh	r2, [r3, #0x12]
	adds	r0, r7, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3, #0x12]
	adds	r2, r6, #0
	adds	r1, r3, #2
	movs	r3, #7
.L0809A436:
	ldrh	r0, [r2]
	strh	r0, [r1]
	adds	r2, #2
	adds	r1, #2
	subs	r3, #1
	cmp	r3, #0
	bge	.L0809A436
	b	.L0809A45A
	.word	0x0A060000
	.word	0xF0000000
	.byte	0xFF
	.byte	0xFF
.L0809A450:
	adds	r3, #0x14
	adds	r1, #1
	ldrb	r0, [r4]
	cmp	r1, r0
	blt	.L0809A412
.L0809A45A:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0809A3F8, .-func_0809A3F8

@ ------------------------------------------------------------
@ func_0809A460  @ ROM 0x09A460  (44 bytes, 22 ins)  [Stan: func_0809AA28 @ 0809AA28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A460
	.type func_0809A460, %function
func_0809A460:
	push	{lr}
	adds	r1, r0, #0
	movs	r3, #0
	ldr	r2, [pc, #0x24]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	cmp	r3, r0
	bge	.L0809A486
	adds	r2, r1, #0
	adds	r1, r0, #0
.L0809A474:
	ldrb	r0, [r2, #0x13]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0809A47E
	adds	r3, #1
.L0809A47E:
	adds	r2, #0x14
	subs	r1, #1
	cmp	r1, #0
	bne	.L0809A474
.L0809A486:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x00000A06
	.size func_0809A460, .-func_0809A460

@ ------------------------------------------------------------
@ func_0809A490  @ ROM 0x09A490  (118 bytes, 17 ins)  [Stan: func_0809AA58 @ 0809AA58]
@   refs: 0x0809A4B0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A490
	.type func_0809A490, %function
func_0809A490:
	push	{lr}
	adds	r2, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #0
	adds	r0, r1, #0
	subs	r0, #0x9b
	cmp	r0, #5
	bhi	.L0809A500
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809A4B0
	.word	0x0809A4C8
	.word	0x0809A4CE
	.word	0x0809A4D8
	.word	0x0809A4E0
	.word	0x0809A4E8
	.word	0x0809A4F0
	.word	0x010020A0
	.word	0x4801E011
	.word	0x0000E00F
	.word	0x00000A01
	.word	0xE00A4800
	.word	0x00000A02
	.word	0xE0064800
	.word	0x00000A03
	.word	0xE0024800
	.word	0x00000A04
	.word	0x18114805
	.word	0x28007808
	.word	0x2001D102
	.word	0x23017008
.L0809A500:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x00000A05
	.size func_0809A490, .-func_0809A490

@ ------------------------------------------------------------
@ func_0809A50C  @ ROM 0x09A50C  (48 bytes, 24 ins)  [Stan: func_0809AAD4 @ 0809AAD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A50C
	.type func_0809A50C, %function
func_0809A50C:
	push	{lr}
	adds	r1, r0, #0
	movs	r3, #0
	ldr	r2, [pc, #0x28]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	cmp	r3, r0
	bge	.L0809A536
	adds	r2, r0, #0
.L0809A51E:
	ldrh	r0, [r1]
	cmp	r0, #0xab
	bhi	.L0809A52E
	ldrb	r0, [r1, #0x13]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0809A52E
	adds	r3, #1
.L0809A52E:
	adds	r1, #0x14
	subs	r2, #1
	cmp	r2, #0
	bne	.L0809A51E
.L0809A536:
	adds	r0, r3, #0
	pop	{r1}
	bx	r1
	.word	0x00000A06
	.size func_0809A50C, .-func_0809A50C

@ ------------------------------------------------------------
@ func_0809A540  @ ROM 0x09A540  (128 bytes, 60 ins)  [Stan: func_0809AB08 @ 0809AB08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A540
	.type func_0809A540, %function
func_0809A540:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x28
	mov	r8, r0
	adds	r5, r1, #0
	mov	ip, r2
	mov	r0, sp
	movs	r1, #0
	strh	r1, [r0]
	movs	r6, #0
	movs	r2, #0
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	cmp	r2, r0
	bge	.L0809A5A6
	add	r4, sp, #0x14
	adds	r3, r5, #0
	adds	r1, r5, #0
.L0809A568:
	ldrh	r0, [r3]
	cmp	r0, #0xab
	bhi	.L0809A596
	ldrb	r0, [r3, #0x13]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0809A596
	cmp	r6, ip
	bne	.L0809A594
	adds	r0, r4, #0
	bl	func_08099FC4
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	b	.L0809A5A6
	.word	0x0A060000
	.byte	0x00
	.byte	0x00
.L0809A594:
	adds	r6, #1
.L0809A596:
	adds	r3, #0x14
	adds	r1, #0x14
	adds	r2, #1
	ldr	r7, [pc, #0x20]
	adds	r0, r5, r7
	ldrb	r0, [r0]
	cmp	r2, r0
	blt	.L0809A568
.L0809A5A6:
	mov	r1, r8
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	mov	r0, r8
	add	sp, #0x28
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000A06
	.size func_0809A540, .-func_0809A540

@ ------------------------------------------------------------
@ func_0809A5C4  @ ROM 0x09A5C4  (76 bytes, 37 ins)  [Stan: func_0809AB8C @ 0809AB8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A5C4
	.type func_0809A5C4, %function
func_0809A5C4:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xfa
	lsls	r0, r0, #1
	str	r0, [r4]
	ldrb	r1, [r4, #4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4, #4]
	movs	r1, #0
	str	r1, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0xfc
	str	r1, [r0]
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r0, r4, #0
	bl	func_0809A8A4
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809A5C4, .-func_0809A5C4

@ ------------------------------------------------------------
@ func_0809A610  @ ROM 0x09A610  (220 bytes, 110 ins)  [Stan: func_0809ABD8 @ 0809ABD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A610
	.type func_0809A610, %function
func_0809A610:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r3, r0, #0
	adds	r5, r1, #0
	adds	r4, r3, #0
	adds	r4, #0xfc
	movs	r0, #0
	ldr	r1, [r4]
	cmp	r1, #0
	bne	.L0809A626
	movs	r0, #1
.L0809A626:
	cmp	r0, #0
	beq	.L0809A64C
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	cmp	r1, #3
	bhi	.L0809A64C
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r2, r4, r0
	cmp	r2, #0
	beq	.L0809A646
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809A646:
	ldr	r0, [r4]
	adds	r0, #1
	str	r0, [r4]
.L0809A64C:
	movs	r0, #0
	ldr	r1, [r3, #8]
	adds	r4, r3, #0
	adds	r4, #8
	cmp	r1, #0
	bne	.L0809A65A
	movs	r0, #1
.L0809A65A:
	cmp	r0, #0
	beq	.L0809A680
	movs	r0, #0
	str	r0, [sp, #8]
	str	r0, [sp, #0xc]
	cmp	r1, #0x1d
	bhi	.L0809A680
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r2, r4, r0
	cmp	r2, #0
	beq	.L0809A67A
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #0xc]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809A67A:
	ldr	r0, [r3, #8]
	adds	r0, #1
	str	r0, [r3, #8]
.L0809A680:
	ldr	r0, [r3]
	adds	r1, r0, #0
	ldr	r6, [pc, #0x64]
	subs	r0, r6, r1
	cmp	r0, r5
	bls	.L0809A68E
	adds	r0, r5, #0
.L0809A68E:
	adds	r1, r1, r0
	str	r1, [r3]
	ldr	r0, [pc, #0x5c]
	cmp	r1, r0
	bls	.L0809A6A0
	ldrb	r0, [r3, #4]
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r3, #4]
.L0809A6A0:
	ldr	r0, [r3, #8]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r4, r4, r0
	adds	r1, r3, #0
	adds	r1, #0xfc
	ldr	r0, [r1]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	ldr	r2, [r4]
	subs	r0, r6, r2
	cmp	r0, r5
	bls	.L0809A6C2
	adds	r0, r5, #0
.L0809A6C2:
	adds	r0, r2, r0
	str	r0, [r4]
	ldr	r2, [r1]
	subs	r0, r6, r2
	cmp	r0, r5
	bls	.L0809A6D0
	adds	r0, r5, #0
.L0809A6D0:
	adds	r0, r2, r0
	str	r0, [r1]
	ldr	r1, [r4]
	ldr	r0, [pc, #0x1c]
	cmp	r1, r0
	bls	.L0809A6E4
	ldrb	r0, [r3, #4]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r3, #4]
.L0809A6E4:
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x3B9ACA00
	.word	0x05F5E0FF
	.word	0x0001869F
	.size func_0809A610, .-func_0809A610

@ ------------------------------------------------------------
@ func_0809A6F8  @ ROM 0x09A6F8  (222 bytes, 111 ins)  [Stan: func_0809ACC0 @ 0809ACC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A6F8
	.type func_0809A6F8, %function
func_0809A6F8:
	push	{r4, r5, lr}
	sub	sp, #0x10
	mov	ip, r0
	adds	r4, r1, #0
	mov	r3, ip
	adds	r3, #0xfc
	movs	r0, #0
	ldr	r1, [r3]
	cmp	r1, #0
	bne	.L0809A70E
	movs	r0, #1
.L0809A70E:
	cmp	r0, #0
	beq	.L0809A734
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	cmp	r1, #3
	bhi	.L0809A734
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r2, r3, r0
	cmp	r2, #0
	beq	.L0809A72E
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809A72E:
	ldr	r0, [r3]
	adds	r0, #1
	str	r0, [r3]
.L0809A734:
	movs	r0, #0
	mov	r2, ip
	ldr	r1, [r2, #8]
	mov	r3, ip
	adds	r3, #8
	cmp	r1, #0
	bne	.L0809A744
	movs	r0, #1
.L0809A744:
	cmp	r0, #0
	beq	.L0809A76C
	movs	r0, #0
	str	r0, [sp, #8]
	str	r0, [sp, #0xc]
	cmp	r1, #0x1d
	bhi	.L0809A76C
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r2, r3, r0
	cmp	r2, #0
	beq	.L0809A764
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #0xc]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809A764:
	mov	r1, ip
	ldr	r0, [r1, #8]
	adds	r0, #1
	str	r0, [r1, #8]
.L0809A76C:
	mov	r2, ip
	ldr	r0, [r2]
	cmp	r4, r0
	bls	.L0809A778
	movs	r0, #0
	b	.L0809A7CE
.L0809A778:
	adds	r1, r0, #0
	cmp	r0, r4
	bls	.L0809A780
	adds	r1, r4, #0
.L0809A780:
	subs	r0, r0, r1
	mov	r1, ip
	str	r0, [r1]
	ldr	r0, [r1, #8]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r3, r3, r0
	adds	r1, #0xfc
	ldr	r0, [r1]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	ldr	r2, [r3, #4]
	ldr	r5, [pc, #0x38]
	subs	r0, r5, r2
	cmp	r0, r4
	bls	.L0809A7A8
	adds	r0, r4, #0
.L0809A7A8:
	adds	r0, r2, r0
	str	r0, [r3, #4]
	ldr	r2, [r1, #4]
	subs	r0, r5, r2
	cmp	r0, r4
	bls	.L0809A7B6
	adds	r0, r4, #0
.L0809A7B6:
	adds	r0, r2, r0
	str	r0, [r1, #4]
	ldr	r1, [r3, #4]
	ldr	r0, [pc, #0x1c]
	cmp	r1, r0
	bls	.L0809A7CC
	mov	r2, ip
	ldrb	r0, [r2, #4]
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r2, #4]
.L0809A7CC:
	movs	r0, #1
.L0809A7CE:
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x3B9ACA00
	.word	0x0001869F
	.size func_0809A6F8, .-func_0809A6F8

@ ------------------------------------------------------------
@ func_0809A7E0  @ ROM 0x09A7E0  (194 bytes, 97 ins)  [Stan: func_0809ADA8 @ 0809ADA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A7E0
	.type func_0809A7E0, %function
func_0809A7E0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	mov	ip, r0
	mov	r3, ip
	adds	r3, #8
	movs	r1, #0
	mov	r2, ip
	ldr	r0, [r2, #8]
	cmp	r0, #0
	bne	.L0809A7F6
	movs	r1, #1
.L0809A7F6:
	cmp	r1, #0
	bne	.L0809A82E
	movs	r2, #0x90
	lsls	r2, r2, #1
	add	r2, ip
	ldr	r1, [r2]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r0, [r0]
	cmp	r1, r0
	bhs	.L0809A812
	str	r0, [r2]
.L0809A812:
	movs	r2, #0x92
	lsls	r2, r2, #1
	add	r2, ip
	ldr	r1, [r2]
	mov	r4, ip
	ldr	r0, [r4, #8]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r0, [r0, #4]
	cmp	r1, r0
	bhs	.L0809A82E
	str	r0, [r2]
.L0809A82E:
	mov	r6, ip
	adds	r6, #8
	mov	r0, ip
	ldr	r1, [r0, #8]
	cmp	r1, #0x1d
	bls	.L0809A876
	adds	r5, r6, #0
	mov	r7, ip
	adds	r7, #0xc
.L0809A840:
	cmp	r1, #0
	beq	.L0809A86E
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r0, r6, r0
	mov	r1, ip
	adds	r1, #0x14
	cmp	r1, r0
	beq	.L0809A868
	adds	r3, r1, #0
	adds	r4, r7, #0
	subs	r0, r0, r3
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L0809A868
.L0809A85E:
	ldm	r3!, {r0, r1}
	stm	r4!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L0809A85E
.L0809A868:
	ldr	r0, [r5]
	subs	r0, #1
	str	r0, [r5]
.L0809A86E:
	mov	r2, ip
	ldr	r1, [r2, #8]
	cmp	r1, #0x1d
	bhi	.L0809A840
.L0809A876:
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	cmp	r1, #0x1d
	bhi	.L0809A89A
	lsls	r0, r1, #3
	adds	r0, #4
	adds	r2, r6, r0
	cmp	r2, #0
	beq	.L0809A892
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809A892:
	mov	r4, ip
	ldr	r0, [r4, #8]
	adds	r0, #1
	str	r0, [r4, #8]
.L0809A89A:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0809A7E0, .-func_0809A7E0

@ ------------------------------------------------------------
@ func_0809A8A4  @ ROM 0x09A8A4  (428 bytes, 214 ins)  [Stan: func_0809AE6C @ 0809AE6C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809A8A4
	.type func_0809A8A4, %function
func_0809A8A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	mov	ip, r0
	mov	r3, ip
	adds	r3, #8
	movs	r1, #0
	mov	r2, ip
	ldr	r0, [r2, #8]
	cmp	r0, #0
	bne	.L0809A8C2
	movs	r1, #1
.L0809A8C2:
	cmp	r1, #0
	bne	.L0809A8FA
	movs	r2, #0x90
	lsls	r2, r2, #1
	add	r2, ip
	ldr	r1, [r2]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r0, [r0]
	cmp	r1, r0
	bhs	.L0809A8DE
	str	r0, [r2]
.L0809A8DE:
	movs	r2, #0x92
	lsls	r2, r2, #1
	add	r2, ip
	ldr	r1, [r2]
	mov	r4, ip
	ldr	r0, [r4, #8]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
	ldr	r0, [r0, #4]
	cmp	r1, r0
	bhs	.L0809A8FA
	str	r0, [r2]
.L0809A8FA:
	mov	r0, ip
	adds	r0, #0xfc
	movs	r1, #0
	ldr	r3, [r0]
	adds	r6, r0, #0
	cmp	r3, #0
	bne	.L0809A90A
	movs	r1, #1
.L0809A90A:
	cmp	r1, #0
	bne	.L0809A940
	movs	r2, #0x94
	lsls	r2, r2, #1
	add	r2, ip
	ldr	r1, [r2]
	subs	r0, r3, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r6, r0
	ldr	r0, [r0]
	cmp	r1, r0
	bhs	.L0809A926
	str	r0, [r2]
.L0809A926:
	movs	r2, #0x96
	lsls	r2, r2, #1
	add	r2, ip
	ldr	r1, [r2]
	ldr	r0, [r6]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r6, r0
	ldr	r0, [r0, #4]
	cmp	r1, r0
	bhs	.L0809A940
	str	r0, [r2]
.L0809A940:
	ldr	r0, [r6]
	movs	r1, #8
	add	r1, ip
	mov	sl, r1
	add	r2, sp, #8
	mov	sb, r2
	movs	r4, #0xc
	add	r4, ip
	mov	r8, r4
	cmp	r0, #3
	bls	.L0809A996
	adds	r4, r6, #0
	movs	r7, #0x80
	lsls	r7, r7, #1
	add	r7, ip
.L0809A95E:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0809A990
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r6, r0
	movs	r1, #0x84
	lsls	r1, r1, #1
	add	r1, ip
	cmp	r1, r0
	beq	.L0809A98A
	adds	r3, r1, #0
	adds	r5, r7, #0
	subs	r0, r0, r3
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L0809A98A
.L0809A980:
	ldm	r3!, {r0, r1}
	stm	r5!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L0809A980
.L0809A98A:
	ldr	r0, [r4]
	subs	r0, #1
	str	r0, [r4]
.L0809A990:
	ldr	r0, [r4]
	cmp	r0, #3
	bhi	.L0809A95E
.L0809A996:
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	adds	r1, r6, #0
	ldr	r0, [r1]
	cmp	r0, #3
	bhi	.L0809A9BC
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0809A9B6
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809A9B6:
	ldr	r0, [r6]
	adds	r0, #1
	str	r0, [r6]
.L0809A9BC:
	mov	r1, sb
	movs	r0, #0
	str	r0, [sp, #8]
	str	r0, [r1, #4]
	mov	r4, sl
	movs	r5, #1
	adds	r6, r1, #0
	mov	r1, ip
	ldr	r0, [r1, #8]
	cmp	r5, r0
	bls	.L0809AA0E
	lsls	r0, r0, #3
	adds	r0, #4
	mov	r1, r8
	adds	r0, r4, r0
	cmp	r1, r0
	beq	.L0809A9E8
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #0xc]
.L0809A9E2:
	stm	r1!, {r2, r3}
	cmp	r1, r0
	bne	.L0809A9E2
.L0809A9E8:
	ldr	r1, [r4]
	lsls	r0, r1, #3
	adds	r0, #4
	subs	r3, r5, r1
	adds	r2, r4, r0
	cmp	r3, #0
	beq	.L0809AA0A
.L0809A9F6:
	cmp	r2, #0
	beq	.L0809AA02
	ldr	r0, [r6]
	ldr	r1, [r6, #4]
	str	r0, [r2]
	str	r1, [r2, #4]
.L0809AA02:
	subs	r3, #1
	adds	r2, #8
	cmp	r3, #0
	bne	.L0809A9F6
.L0809AA0A:
	str	r5, [r4]
	b	.L0809AA40
.L0809AA0E:
	mov	r3, r8
	movs	r2, #1
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #0xc]
.L0809AA16:
	stm	r3!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bne	.L0809AA16
	adds	r5, r3, #0
	ldr	r0, [r4]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r4, r0
	adds	r2, r0, #0
	adds	r1, r5, #0
	ldr	r3, [r4]
	cmp	r1, r2
	beq	.L0809AA38
.L0809AA32:
	adds	r1, #8
	cmp	r1, r2
	bne	.L0809AA32
.L0809AA38:
	subs	r0, r0, r5
	asrs	r0, r0, #3
	subs	r0, r3, r0
	str	r0, [r4]
.L0809AA40:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0809A8A4, .-func_0809A8A4

@ ------------------------------------------------------------
@ func_0809AA50  @ ROM 0x09AA50  (30 bytes, 15 ins)  [Stan: func_0809B018 @ 0809B018]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AA50
	.type func_0809AA50, %function
func_0809AA50:
	push	{lr}
	adds	r3, r0, #0
	adds	r3, #8
	ldr	r2, [r0, #8]
	cmp	r1, r2
	blo	.L0809AA60
	adds	r0, #0xc
	b	.L0809AA6A
.L0809AA60:
	adds	r0, r1, #1
	subs	r0, r2, r0
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
.L0809AA6A:
	pop	{r1}
	bx	r1
	.size func_0809AA50, .-func_0809AA50

@ ------------------------------------------------------------
@ func_0809AA70  @ ROM 0x09AA70  (34 bytes, 17 ins)  [Stan: func_0809B038 @ 0809B038]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AA70
	.type func_0809AA70, %function
func_0809AA70:
	push	{lr}
	adds	r3, r0, #0
	adds	r3, #0xfc
	ldr	r2, [r3]
	cmp	r1, r2
	blo	.L0809AA84
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r0, r1
	b	.L0809AA8E
.L0809AA84:
	adds	r0, r1, #1
	subs	r0, r2, r0
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
.L0809AA8E:
	pop	{r1}
	bx	r1
	.size func_0809AA70, .-func_0809AA70

@ ------------------------------------------------------------
@ func_0809AA94  @ ROM 0x09AA94  (40 bytes, 20 ins)  [Stan: func_0809B05C @ 0809B05C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AA94
	.type func_0809AA94, %function
func_0809AA94:
	push	{lr}
	adds	r2, r0, #0
	adds	r1, r2, #0
	adds	r1, #8
	ldr	r0, [r2, #8]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r0, #0x90
	lsls	r0, r0, #1
	adds	r3, r2, r0
	ldr	r2, [r3]
	ldr	r0, [r1]
	cmp	r2, r0
	blo	.L0809AAB6
	adds	r1, r3, #0
.L0809AAB6:
	ldr	r0, [r1]
	pop	{r1}
	bx	r1
	.size func_0809AA94, .-func_0809AA94

@ ------------------------------------------------------------
@ func_0809AABC  @ ROM 0x09AABC  (42 bytes, 21 ins)  [Stan: func_0809B084 @ 0809B084]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AABC
	.type func_0809AABC, %function
func_0809AABC:
	push	{lr}
	adds	r2, r0, #0
	adds	r1, r2, #0
	adds	r1, #8
	ldr	r0, [r2, #8]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r0, #0x92
	lsls	r0, r0, #1
	adds	r3, r2, r0
	ldr	r2, [r3]
	ldr	r0, [r1, #4]
	adds	r1, #4
	cmp	r2, r0
	blo	.L0809AAE0
	adds	r1, r3, #0
.L0809AAE0:
	ldr	r0, [r1]
	pop	{r1}
	bx	r1
	.size func_0809AABC, .-func_0809AABC

@ ------------------------------------------------------------
@ func_0809AAE8  @ ROM 0x09AAE8  (40 bytes, 20 ins)  [Stan: func_0809B0B0 @ 0809B0B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AAE8
	.type func_0809AAE8, %function
func_0809AAE8:
	push	{lr}
	adds	r2, r0, #0
	adds	r1, r2, #0
	adds	r1, #0xfc
	ldr	r0, [r1]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r0, #0x94
	lsls	r0, r0, #1
	adds	r3, r2, r0
	ldr	r2, [r3]
	ldr	r0, [r1]
	cmp	r2, r0
	blo	.L0809AB0A
	adds	r1, r3, #0
.L0809AB0A:
	ldr	r0, [r1]
	pop	{r1}
	bx	r1
	.size func_0809AAE8, .-func_0809AAE8

@ ------------------------------------------------------------
@ func_0809AB10  @ ROM 0x09AB10  (42 bytes, 21 ins)  [Stan: func_0809B0D8 @ 0809B0D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AB10
	.type func_0809AB10, %function
func_0809AB10:
	push	{lr}
	adds	r2, r0, #0
	adds	r1, r2, #0
	adds	r1, #0xfc
	ldr	r0, [r1]
	subs	r0, #1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r0, #0x96
	lsls	r0, r0, #1
	adds	r3, r2, r0
	ldr	r2, [r3]
	ldr	r0, [r1, #4]
	adds	r1, #4
	cmp	r2, r0
	blo	.L0809AB34
	adds	r1, r3, #0
.L0809AB34:
	ldr	r0, [r1]
	pop	{r1}
	bx	r1
	.size func_0809AB10, .-func_0809AB10

@ ------------------------------------------------------------
@ func_0809AB3C  @ ROM 0x09AB3C  (14 bytes, 7 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AB3C
	.type func_0809AB3C, %function
func_0809AB3C:
	push	{r4, lr}
	adds	r2, r0, #0
	ldm	r1!, {r3, r4}
	stm	r2!, {r3, r4}
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809AB3C, .-func_0809AB3C

@ ------------------------------------------------------------
@ func_0809AB4C  @ ROM 0x09AB4C  (14 bytes, 7 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AB4C
	.type func_0809AB4C, %function
func_0809AB4C:
	push	{r4, lr}
	adds	r2, r0, #0
	ldm	r1!, {r3, r4}
	stm	r2!, {r3, r4}
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xC00CC90C
	.word	0x00004770
	.size func_0809AB4C, .-func_0809AB4C

@ ------------------------------------------------------------
@ func_0809AB64  @ ROM 0x09AB64  (108 bytes, 51 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AB64
	.type func_0809AB64, %function
func_0809AB64:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r1, r2, #0
	adds	r6, r3, #0
	bl	func_0809AB3C
	adds	r7, r5, #0
	adds	r7, #8
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0809AB88
	movs	r4, #0xc
.L0809AB88:
	adds	r0, r7, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r7, r4
	movs	r0, #0
	strb	r0, [r1]
	ldr	r1, [pc, #0x34]
	adds	r0, r1, #0
	ands	r6, r0
	ldrh	r1, [r5, #0x18]
	ldr	r0, [pc, #0x30]
	ands	r0, r1
	orrs	r0, r6
	strh	r0, [r5, #0x18]
	ldrb	r1, [r5, #0x19]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #9
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #8
	ands	r0, r1
	strb	r0, [r5, #0x19]
	ldr	r0, [r5, #0x18]
	ldr	r1, [pc, #0x18]
	ands	r0, r1
	str	r0, [r5, #0x18]
	adds	r0, r5, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.word	0x1C04B530
	.word	0xF7FF1C15
	.word	0x2000FFAB
	.word	0x490D7220
	.word	0x40051C08
	.word	0x480C8B21
	.word	0x43284008
	.word	0x7E618320
	.word	0x42402005
	.word	0x21094008
	.word	0x40084249
	.word	0x40083908
	.word	0x69A07660
	.word	0x40084905
	.word	0x1C2061A0
	.word	0xBC02BC30
	.word	0x00004708
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.word	0x1C02B500
	.word	0x21003208
	.word	0x28007A00
	.word	0x2101D100
	.word	0xD0032900
	.word	0xE0024800
	.word	0x08103194
	.word	0xBC021C10
	.word	0x00004708
	.word	0x07407E40
	.word	0x47700FC0
	.word	0x05808B00
	.word	0x47700D80
	.word	0x02C06980
	.word	0x47700E00
	.word	0x07007E40
	.word	0x47700FC0
	.word	0x06C07E40
	.word	0x47700FC0
	.size func_0809AB64, .-func_0809AB64

@ ------------------------------------------------------------
@ func_0809AC78  @ ROM 0x09AC78  (44 bytes, 20 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AC78
	.type func_0809AC78, %function
func_0809AC78:
	push	{r4, r5, r6, lr}
	adds	r5, r1, #0
	adds	r6, r0, #0
	adds	r6, #8
	adds	r0, r5, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0809AC8E
	movs	r4, #0xc
.L0809AC8E:
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x22047E41
	.word	0x76414311
	.word	0x00004770
	.size func_0809AC78, .-func_0809AC78

@ ------------------------------------------------------------
@ func_0809ACB0  @ ROM 0x09ACB0  (22 bytes, 11 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809ACB0
	.type func_0809ACB0, %function
func_0809ACB0:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2, #0x19]
	lsls	r0, r1, #0x1c
	cmp	r0, #0
	blt	.L0809ACC2
	movs	r0, #8
	orrs	r0, r1
	strb	r0, [r2, #0x19]
.L0809ACC2:
	pop	{r0}
	bx	r0
	.size func_0809ACB0, .-func_0809ACB0

@ ------------------------------------------------------------
@ func_0809ACC8  @ ROM 0x09ACC8  (22 bytes, 11 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809ACC8
	.type func_0809ACC8, %function
func_0809ACC8:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2, #0x19]
	lsls	r0, r1, #0x1b
	cmp	r0, #0
	blt	.L0809ACDA
	movs	r0, #0x10
	orrs	r0, r1
	strb	r0, [r2, #0x19]
.L0809ACDA:
	pop	{r0}
	bx	r0
	.size func_0809ACC8, .-func_0809ACC8

@ ------------------------------------------------------------
@ func_0809ACE0  @ ROM 0x09ACE0  (46 bytes, 23 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809ACE0
	.type func_0809ACE0, %function
func_0809ACE0:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [r3, #0x18]
	lsls	r0, r0, #0xb
	lsrs	r0, r0, #0x18
	adds	r2, r0, r1
	cmp	r2, #0
	bge	.L0809ACF4
	movs	r2, #0
	b	.L0809ACFA
.L0809ACF4:
	cmp	r2, #0xfa
	bls	.L0809ACFA
	movs	r2, #0xfa
.L0809ACFA:
	movs	r0, #0xff
	ands	r2, r0
	lsls	r2, r2, #0xd
	ldr	r0, [r3, #0x18]
	ldr	r1, [pc, #0xc]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r3, #0x18]
	pop	{r0}
	bx	r0
	.word	0xFFE01FFF
	.word	0x4249B500
	.word	0xFFE2F7FF
	.word	0x4700BC01
	.word	0x1C02B510
	.word	0x05988B13
	.word	0x480B0D81
	.word	0xD8074281
	.word	0x4C0A3101
	.word	0x40011C20
	.word	0x40184809
	.word	0x83104308
	.word	0x21097E50
	.word	0x40014249
	.word	0x42402011
	.word	0x76514001
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x000003FE
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x1C04B510
	.word	0xFEFCF7FF
	.word	0x77202000
	.word	0x38027F61
	.word	0x21034008
	.word	0x40084249
	.word	0x1C207760
	.word	0xBC02BC10
	.word	0x00004708
	.size func_0809ACE0, .-func_0809ACE0

@ ------------------------------------------------------------
@ func_0809AD88  @ ROM 0x09AD88  (34 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AD88
	.type func_0809AD88, %function
func_0809AD88:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809ABDC
	movs	r0, #0
	strb	r0, [r4, #0x1c]
	ldrb	r1, [r4, #0x1d]
	subs	r0, #2
	ands	r0, r1
	movs	r1, #3
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r4, #0x1d]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x47707F00
	.word	0x07C07F40
	.word	0x47700FC0
	.word	0x07807F40
	.word	0x47700FC0
	.size func_0809AD88, .-func_0809AD88

@ ------------------------------------------------------------
@ func_0809ADC0  @ ROM 0x09ADC0  (28 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809ADC0
	.type func_0809ADC0, %function
func_0809ADC0:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #0x1c]
	adds	r0, r0, r1
	cmp	r0, #0
	bge	.L0809ADD0
	movs	r0, #0
	b	.L0809ADD6
.L0809ADD0:
	cmp	r0, #0xfa
	bls	.L0809ADD6
	movs	r0, #0xfa
.L0809ADD6:
	strb	r0, [r2, #0x1c]
	pop	{r0}
	bx	r0
	.word	0x4249B500
	.word	0xFFEEF7FF
	.word	0x4700BC01
	.word	0x22017F41
	.word	0x77414311
	.word	0x00004770
	.word	0x22027F41
	.word	0x77414311
	.word	0x00004770
	.size func_0809ADC0, .-func_0809ADC0

@ ------------------------------------------------------------
@ func_0809AE00  @ ROM 0x09AE00  (138 bytes, 61 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AE00
	.type func_0809AE00, %function
func_0809AE00:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	lsls	r4, r1, #0x18
	lsrs	r4, r4, #0x18
	bl	func_0809AC68
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	adds	r0, r5, #0
	bl	func_0809AC70
	lsls	r0, r0, #0x18
	lsrs	r6, r0, #0x18
	adds	r0, r5, #0
	bl	func_0809AD20
	cmp	r4, #0
	bne	.L0809AE50
	cmp	r7, #0
	bne	.L0809AE50
	cmp	r6, #0
	bne	.L0809AE50
	ldrb	r1, [r5, #0x1d]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	bne	.L0809AE50
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	blt	.L0809AE50
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r0, #0x1d
	bgt	.L0809AE50
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_0809AD14
.L0809AE50:
	ldrb	r0, [r5, #0x1d]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	beq	.L0809AE6A
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_0809ADC0
	ldrb	r1, [r5, #0x1d]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5, #0x1d]
.L0809AE6A:
	ldrb	r0, [r5, #0x1d]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0809AE84
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_0809ACE0
	ldrb	r1, [r5, #0x1d]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5, #0x1d]
.L0809AE84:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0809AE00, .-func_0809AE00

@ ------------------------------------------------------------
@ func_0809AE8C  @ ROM 0x09AE8C  (76 bytes, 37 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AE8C
	.type func_0809AE8C, %function
func_0809AE8C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r5, [sp, #0xc]
	bl	func_0809AB64
	movs	r0, #0x1f
	ands	r5, r0
	ldrb	r1, [r4, #0x1c]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r5
	movs	r1, #0x21
	rsbs	r1, r1, #0
	ands	r0, r1
	subs	r1, #0x20
	ands	r0, r1
	movs	r1, #0x7f
	ands	r0, r1
	strb	r0, [r4, #0x1c]
	movs	r0, #0
	strb	r0, [r4, #0x1d]
	ldrh	r2, [r4, #0x1e]
	ldr	r1, [pc, #0x1c]
	adds	r0, r1, #0
	ands	r0, r2
	strh	r0, [r4, #0x1e]
	ldrb	r2, [r4, #0x1f]
	movs	r0, #1
	ands	r0, r2
	strb	r0, [r4, #0x1f]
	ldrh	r0, [r4, #0x20]
	ands	r1, r0
	strh	r1, [r4, #0x20]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE00
	.word	0x1C04B530
	.word	0xF7FF1C1D
	.word	0x201FFE7B
	.word	0x7F214005
	.word	0x42402020
	.word	0x43284008
	.word	0x42492121
	.word	0x39204008
	.word	0x217F4008
	.word	0x77204008
	.word	0x77602000
	.word	0x49078BE2
	.word	0x40101C08
	.word	0x7FE283E0
	.word	0x40102001
	.word	0x8C2077E0
	.word	0x84214001
	.word	0xBC301C20
	.word	0x4708BC02
	.word	0xFFFFFE00
	.word	0x06C07F00
	.word	0x47700EC0
	.word	0x06807F00
	.word	0x47700FC0
	.word	0x06407F00
	.word	0x47700FC0
	.word	0x09C07F00
	.word	0x00004770
	.word	0x07807F40
	.word	0x47700F80
	.word	0x05C08BC0
	.word	0x47700DC0
	.word	0x08527FC2
	.word	0x49028C00
	.word	0x01C04008
	.word	0x47704310
	.word	0x000001FF
	.size func_0809AE8C, .-func_0809AE8C

@ ------------------------------------------------------------
@ func_0809AF70  @ ROM 0x09AF70  (68 bytes, 29 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809AF70
	.type func_0809AF70, %function
func_0809AF70:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809AC60
	cmp	r0, #0x64
	bhi	.L0809AF80
	movs	r0, #0
	b	.L0809AFAE
.L0809AF80:
	cmp	r0, #0xc8
	bhi	.L0809AF88
	movs	r0, #1
	b	.L0809AFAE
.L0809AF88:
	adds	r0, r4, #0
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809AFAC
	adds	r0, r4, #0
	bl	func_0809AF5C
	ldr	r1, [pc, #8]
	cmp	r0, r1
	bls	.L0809AFA8
	movs	r0, #4
	b	.L0809AFAE
	.word	0x00008C9F
.L0809AFA8:
	movs	r0, #3
	b	.L0809AFAE
.L0809AFAC:
	movs	r0, #2
.L0809AFAE:
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xB084B5F0
	.word	0x1C0E1C04
	.word	0x05E88BE5
	.word	0x20FF0DC1
	.word	0x42810040
	.word	0x1988D80E
	.word	0x4A199000
	.word	0xAB019201
	.word	0x42904669
	.word	0x1C19D900
	.word	0x40116809
	.word	0x40284815
	.word	0x83E04308
	.word	0x08687FE5
	.word	0x4F118C21
	.word	0x01C94039
	.word	0x48114301
	.word	0xD8174281
	.word	0x91021989
	.word	0x90033001
	.word	0xAA02AB03
	.word	0xD9004281
	.word	0x68121C1A
	.word	0x4011217F
	.word	0x20010049
	.word	0x43084028
	.word	0x09D277E0
	.word	0x8C21403A
	.word	0x40084804
	.word	0x84204310
	.word	0xBCF0B004
	.word	0x4700BC01
	.word	0x000001FF
	.word	0xFFFFFE00
	.word	0x0000FFFE
	.word	0x49028BC2
	.word	0x83C14011
	.word	0x00004770
	.word	0xFFFFFE00
	.word	0x22807F01
	.word	0x77014311
	.word	0x00004770
	.word	0x217F7F02
	.word	0x77014011
	.word	0x211F7F42
	.word	0x77414011
	.word	0x00004770
	.word	0x22407F01
	.word	0x77014311
	.word	0x00004770
	.word	0x21417F02
	.word	0x40114249
	.word	0x7F427701
	.word	0x4249211D
	.word	0x77414011
	.word	0x00004770
	.size func_0809AF70, .-func_0809AF70

@ ------------------------------------------------------------
@ func_0809B094  @ ROM 0x09B094  (22 bytes, 11 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B094
	.type func_0809B094, %function
func_0809B094:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r1, [r2, #0x1c]
	lsls	r0, r1, #0x1a
	cmp	r0, #0
	blt	.L0809B0A6
	movs	r0, #0x20
	orrs	r0, r1
	strb	r0, [r2, #0x1c]
.L0809B0A6:
	pop	{r0}
	bx	r0
	.size func_0809B094, .-func_0809B094

@ ------------------------------------------------------------
@ func_0809B0AC  @ ROM 0x09B0AC  (434 bytes, 203 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B0AC
	.type func_0809B0AC, %function
func_0809B0AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	adds	r7, r1, #0
	bl	func_0809AD20
	ldrb	r2, [r5, #0x1c]
	lsls	r0, r2, #0x1a
	lsrs	r3, r0, #0x1f
	cmp	r3, #0
	beq	.L0809B0E6
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1e
	bhi	.L0809B0DC
	adds	r1, r0, #1
	movs	r0, #0x1f
	ands	r1, r0
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5, #0x1c]
.L0809B0DC:
	ldrb	r1, [r5, #0x1c]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r5, #0x1c]
.L0809B0E6:
	ldrh	r0, [r5, #0x1e]
	ldr	r1, [pc, #0x28]
	ands	r1, r0
	strh	r1, [r5, #0x1e]
	ldrb	r0, [r5, #0x1c]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0809B118
	cmp	r3, #0
	beq	.L0809B134
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	ldrb	r1, [r7]
	cmp	r0, r1
	bge	.L0809B134
	ldrb	r1, [r5, #0x1c]
	movs	r0, #0x41
	rsbs	r0, r0, #0
	ands	r0, r1
	b	.L0809B132
	.word	0xFFFFFE00
.L0809B118:
	cmp	r3, #0
	bne	.L0809B134
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	ldrb	r1, [r7, #1]
	cmp	r0, r1
	bge	.L0809B134
	ldrb	r0, [r5, #0x1c]
	movs	r1, #0x40
	orrs	r0, r1
.L0809B132:
	strb	r0, [r5, #0x1c]
.L0809B134:
	ldrb	r0, [r5, #0x1c]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0809B158
	ldrb	r2, [r5, #0x1d]
	lsls	r0, r2, #0x1b
	lsrs	r1, r0, #0x1d
	cmp	r1, #6
	bhi	.L0809B162
	adds	r1, #1
	movs	r0, #7
	ands	r1, r0
	lsls	r1, r1, #2
	movs	r0, #0x1d
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	b	.L0809B160
.L0809B158:
	ldrb	r1, [r5, #0x1d]
	movs	r0, #0x1d
	rsbs	r0, r0, #0
	ands	r0, r1
.L0809B160:
	strb	r0, [r5, #0x1d]
.L0809B162:
	ldrb	r1, [r5, #0x1c]
	lsrs	r0, r1, #7
	cmp	r0, #0
	bne	.L0809B1A6
	lsls	r0, r1, #0x19
	cmp	r0, #0
	bge	.L0809B1A6
	ldrb	r1, [r5, #0x1d]
	movs	r0, #0x1c
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809B182
	lsls	r0, r1, #0x1b
	lsrs	r0, r0, #0x1d
	subs	r4, r0, #1
	b	.L0809B184
.L0809B182:
	movs	r4, #0
.L0809B184:
	cmp	r4, #6
	bls	.L0809B18A
	movs	r4, #6
.L0809B18A:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r7, #2
	adds	r1, r1, r4
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L0809B1A6
	ldrb	r0, [r5, #0x1c]
	movs	r1, #0x80
	orrs	r0, r1
	strb	r0, [r5, #0x1c]
.L0809B1A6:
	ldrb	r0, [r5, #0x1c]
	lsrs	r1, r0, #7
	adds	r3, r0, #0
	cmp	r1, #0
	beq	.L0809B1C4
	ldrb	r2, [r5, #0x1d]
	lsrs	r1, r2, #5
	cmp	r1, #6
	bhi	.L0809B1CC
	adds	r1, #1
	lsls	r1, r1, #5
	movs	r0, #0x1f
	ands	r0, r2
	orrs	r0, r1
	b	.L0809B1CA
.L0809B1C4:
	ldrb	r1, [r5, #0x1d]
	movs	r0, #0x1f
	ands	r0, r1
.L0809B1CA:
	strb	r0, [r5, #0x1d]
.L0809B1CC:
	movs	r0, #0
	mov	r8, r0
	lsls	r0, r3, #0x18
	cmp	r0, #0
	bge	.L0809B208
	ldrb	r1, [r5, #0x1d]
	movs	r0, #0xe0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809B1E6
	lsrs	r0, r1, #5
	subs	r4, r0, #1
	b	.L0809B1E8
.L0809B1E6:
	movs	r4, #0
.L0809B1E8:
	cmp	r4, #4
	bls	.L0809B1EE
	movs	r4, #4
.L0809B1EE:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r7, #0
	adds	r1, #9
	adds	r1, r1, r4
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L0809B208
	movs	r1, #2
	mov	r8, r1
.L0809B208:
	mov	r0, r8
	cmp	r0, #0
	bne	.L0809B246
	adds	r4, r7, #0
	adds	r4, #0x10
	adds	r6, r7, #0
	adds	r6, #0x20
	adds	r0, r5, #0
	bl	func_0809AC58
	adds	r1, r0, #0
	adds	r0, r7, #0
	adds	r0, #0x14
	b	.L0809B228
.L0809B224:
	adds	r4, #4
	adds	r0, r4, #4
.L0809B228:
	cmp	r0, r6
	beq	.L0809B232
	ldrh	r0, [r4, #4]
	cmp	r0, r1
	bls	.L0809B224
.L0809B232:
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	ldrb	r4, [r4, #2]
	cmp	r0, r4
	bge	.L0809B246
	movs	r1, #1
	mov	r8, r1
.L0809B246:
	ldrb	r1, [r5, #0x1d]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	mov	r1, r8
	orrs	r0, r1
	strb	r0, [r5, #0x1d]
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0809B0AC, .-func_0809B0AC

@ ------------------------------------------------------------
@ func_0809B260  @ ROM 0x09B260  (68 bytes, 33 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B260
	.type func_0809B260, %function
func_0809B260:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [sp, #0xc]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_0809AE8C
	adds	r2, r4, #0
	adds	r2, #0x24
	ldrb	r1, [r2]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x3f
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r4, #0x24]
	ldr	r0, [pc, #0x1c]
	ands	r0, r1
	strh	r0, [r4, #0x24]
	movs	r0, #0
	str	r0, [r4, #0x28]
	movs	r1, #0
	strh	r0, [r4, #0x2c]
	adds	r0, r4, #0
	adds	r0, #0x2e
	strb	r1, [r0]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xFFFFF83F
	.word	0x1C04B510
	.word	0xFE16F7FF
	.word	0x32241C22
	.word	0x20027811
	.word	0x40084240
	.word	0x4249213F
	.word	0x70104008
	.word	0x48078CA1
	.word	0x84A04008
	.word	0x62A02000
	.word	0x85A02100
	.word	0x302E1C20
	.word	0x1C207001
	.word	0xBC02BC10
	.word	0x00004708
	.word	0xFFFFF83F
	.word	0x78003024
	.word	0x0FC007C0
	.word	0x00004770
	.size func_0809B260, .-func_0809B260

@ ------------------------------------------------------------
@ func_0809B2F4  @ ROM 0x09B2F4  (24 bytes, 12 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B2F4
	.type func_0809B2F4, %function
func_0809B2F4:
	push	{lr}
	adds	r0, #0x24
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	beq	.L0809B306
	lsls	r0, r1, #0x1a
	lsrs	r0, r0, #0x1b
	b	.L0809B308
.L0809B306:
	movs	r0, #0
.L0809B308:
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x78003024
	.word	0x280007C0
	.word	0x8C88D003
	.word	0x0EC00540
	.word	0x2000E000
	.word	0x4708BC02
	.word	0xF7FFB500
	.word	0xBC01FEB3
	.word	0x00004700
	.word	0x33241C03
	.word	0x22017819
	.word	0x223F4311
	.word	0x40114252
	.word	0x8C827019
	.word	0x40114901
	.word	0x47708481
	.word	0xFFFFF83F
	.word	0x33241C03
	.word	0x2102781A
	.word	0x40114249
	.word	0x4252223F
	.word	0x70194011
	.word	0x49028C82
	.word	0x84814011
	.word	0x00004770
	.word	0xFFFFF83F
	.word	0x62C16809
	.word	0x62812100
	.word	0x00004770
	.word	0x62C16809
	.word	0x62812101
	.word	0x00004770
	.word	0x6809684A
	.word	0x630262C1
	.word	0x62812102
	.word	0x00004770
	.word	0x62812103
	.word	0x00004770
	.size func_0809B2F4, .-func_0809B2F4

@ ------------------------------------------------------------
@ func_0809B3A8  @ ROM 0x09B3A8  (96 bytes, 45 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B3A8
	.type func_0809B3A8, %function
func_0809B3A8:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809B0AC
	adds	r0, r4, #0
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809B402
	adds	r3, r4, #0
	adds	r3, #0x24
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1a
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1e
	bhi	.L0809B3DC
	adds	r0, #1
	movs	r1, #0x1f
	ands	r0, r1
	lsls	r0, r0, #1
	movs	r1, #0x3f
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3]
.L0809B3DC:
	adds	r0, r4, #0
	bl	func_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0809B402
	ldrh	r2, [r4, #0x24]
	lsls	r0, r2, #0x15
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1e
	bhi	.L0809B402
	adds	r0, #1
	movs	r1, #0x1f
	ands	r0, r1
	lsls	r0, r0, #6
	ldr	r1, [pc, #0xc]
	ands	r1, r2
	orrs	r1, r0
	strh	r1, [r4, #0x24]
.L0809B402:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFFF83F
	.word	0x464EB570
	.word	0xB4604645
	.word	0x1C06B084
	.word	0xA9024689
	.word	0x880A2302
	.word	0x1C204C26
	.word	0x43184010
	.word	0x25F88008
	.word	0x2203784B
	.word	0x40181C10
	.word	0x70484328
	.word	0x884B2505
	.word	0x40181C20
	.word	0x80484328
	.word	0x400278C8
	.word	0x43022048
	.word	0x230170CA
	.word	0x1C20888A
	.word	0x43184010
	.word	0x466D8088
	.word	0x46802000
	.word	0x22064668
	.word	0xFE72F037
	.word	0x71A94641
	.word	0x46491C30
	.word	0x2301466A
	.word	0xFC76F7FF
	.word	0x62304640
	.word	0x40048DB0
	.word	0x1C3285B4
	.word	0x7811322D
	.word	0x4240201D
	.word	0x70104008
	.word	0x490B6AF0
	.word	0x21A04008
	.word	0x43080249
	.word	0x200062F0
	.word	0x84B14641
	.word	0x31261C31
	.word	0x1C307008
	.word	0xBC18B004
	.word	0x46A14698
	.word	0xBC02BC70
	.word	0x00004708
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.word	0x4646B570
	.word	0xB084B440
	.word	0xA9021C05
	.word	0x880A2302
	.word	0x1C204C23
	.word	0x43184010
	.word	0x26F88008
	.word	0x2203784B
	.word	0x40181C10
	.word	0x70484330
	.word	0x884B2605
	.word	0x40181C20
	.word	0x80484330
	.word	0x400278C8
	.word	0x43022048
	.word	0x230170CA
	.word	0x1C20888A
	.word	0x43184010
	.word	0x466E8088
	.word	0x46802000
	.word	0x22064668
	.word	0xFE18F037
	.word	0x71B14641
	.word	0x46691C28
	.word	0xF7FF2201
	.word	0x4640FC2F
	.word	0x8DA86228
	.word	0x85AC4004
	.word	0x322D1C2A
	.word	0x201D7811
	.word	0x40084240
	.word	0x6AE87010
	.word	0x40084908
	.word	0x200062E8
	.word	0x84A94641
	.word	0x31261C29
	.word	0x1C287008
	.word	0xBC08B004
	.word	0xBC704698
	.word	0x4708BC02
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.word	0xF7FFB500
	.word	0x2100FB73
	.word	0xD900283B
	.word	0x1C082101
	.word	0x4708BC02
	.word	0x62416809
	.word	0x62012100
	.word	0x00004770
	.word	0x6809684A
	.word	0x62826241
	.word	0x62012101
	.word	0x00004770
	.word	0x62416809
	.word	0x62012102
	.word	0x00004770
	.word	0x6809684A
	.word	0x62826241
	.word	0x62012103
	.word	0x00004770
	.word	0x62416809
	.word	0x62012104
	.word	0x00004770
	.word	0x6809684A
	.word	0x62826241
	.word	0x62012105
	.word	0x00004770
	.word	0x62416809
	.word	0x62012106
	.word	0x00004770
	.size func_0809B3A8, .-func_0809B3A8

@ ------------------------------------------------------------
@ func_0809B5E0  @ ROM 0x09B5E0  (38 bytes, 18 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B5E0
	.type func_0809B5E0, %function
func_0809B5E0:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r4, #0x2d
	ldrb	r1, [r4]
	movs	r2, #0x1c
	ands	r2, r1
	rsbs	r1, r2, #0
	orrs	r1, r2
	lsrs	r1, r1, #0x1f
	bl	func_0809AE00
	ldrb	r1, [r4]
	movs	r0, #0x1d
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809B5E0, .-func_0809B5E0

@ ------------------------------------------------------------
@ func_0809B608  @ ROM 0x09B608  (30 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B608
	.type func_0809B608, %function
func_0809B608:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809AD64
	movs	r0, #0
	str	r0, [r4, #0x20]
	movs	r1, #0
	strh	r0, [r4, #0x24]
	adds	r0, r4, #0
	adds	r0, #0x26
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809B608, .-func_0809B608

@ ------------------------------------------------------------
@ func_0809B628  @ ROM 0x09B628  (30 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B628
	.type func_0809B628, %function
func_0809B628:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809AD88
	movs	r0, #0
	str	r0, [r4, #0x20]
	movs	r1, #0
	strh	r0, [r4, #0x24]
	adds	r0, r4, #0
	adds	r0, #0x26
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809B628, .-func_0809B628

@ ------------------------------------------------------------
@ func_0809B648  @ ROM 0x09B648  (20 bytes, 9 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B648
	.type func_0809B648, %function
func_0809B648:
	push	{lr}
	bl	func_0809AC58
	movs	r1, #0
	cmp	r0, #0x77
	bls	.L0809B656
	movs	r1, #1
.L0809B656:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x62416809
	.word	0x62012100
	.word	0x00004770
	.word	0x6809684A
	.word	0x62826241
	.word	0x62012101
	.word	0x00004770
	.word	0x62012102
	.word	0x00004770
	.size func_0809B648, .-func_0809B648

@ ------------------------------------------------------------
@ func_0809B680  @ ROM 0x09B680  (28 bytes, 13 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B680
	.type func_0809B680, %function
func_0809B680:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #0
	bl	func_0809AE00
	movs	r0, #0
	str	r0, [r4, #0x20]
	movs	r1, #0
	strh	r0, [r4, #0x24]
	adds	r4, #0x26
	strb	r1, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xB081B510
	.word	0x98031C04
	.word	0x1C209000
	.word	0xFBF0F7FF
	.word	0x62602000
	.word	0x85202100
	.word	0x302A1C20
	.word	0x1C207001
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0xFC08F7FF
	.word	0x62602000
	.word	0x85202100
	.word	0x302A1C20
	.word	0x1C207001
	.word	0xBC02BC10
	.word	0x00004708
	.size func_0809B680, .-func_0809B680

@ ------------------------------------------------------------
@ func_0809B6E4  @ ROM 0x09B6E4  (20 bytes, 9 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B6E4
	.type func_0809B6E4, %function
func_0809B6E4:
	push	{lr}
	bl	func_0809AC58
	cmp	r0, #6
	bls	.L0809B6F2
	movs	r0, #1
	b	.L0809B6F4
.L0809B6F2:
	movs	r0, #0
.L0809B6F4:
	pop	{r1}
	bx	r1
	.word	0x1C04B530
	.word	0xF7FF2500
	.word	0x2801FFF1
	.word	0x1C20D10C
	.word	0xFC1CF7FF
	.word	0x28000600
	.word	0x1C20D106
	.word	0xFC12F7FF
	.word	0x28000600
	.word	0x2501D100
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0xF7FFB500
	.word	0xBC01FCB3
	.word	0x00004700
	.size func_0809B6E4, .-func_0809B6E4

@ ------------------------------------------------------------
@ func_0809B734  @ ROM 0x09B734  (34 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B734
	.type func_0809B734, %function
func_0809B734:
	push	{lr}
	bl	func_0809AF70
	cmp	r0, #4
	bne	.L0809B752
	bl	func_080D099C
	movs	r1, #0xff
	bl	func_080D0688
	movs	r1, #5
	cmp	r0, #0
	beq	.L0809B750
	movs	r1, #4
.L0809B750:
	adds	r0, r1, #0
.L0809B752:
	pop	{r1}
	bx	r1
	.word	0x62816809
	.word	0x62412100
	.word	0x00004770
	.word	0x62816809
	.word	0x62412101
	.word	0x00004770
	.size func_0809B734, .-func_0809B734

@ ------------------------------------------------------------
@ func_0809B770  @ ROM 0x09B770  (12 bytes, 5 ins)
@   refs: 0x0810319C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B770
	.type func_0809B770, %function
func_0809B770:
	push	{lr}
	ldr	r1, [pc, #8]
	bl	func_0809B0AC
	pop	{r0}
	bx	r0
	.word	0x0810319C
	.word	0xB081B510
	.word	0x98031C04
	.word	0x1C209000
	.word	0xFD68F7FF
	.word	0x32341C22
	.word	0x20027811
	.word	0x40084240
	.word	0x1C207010
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0xFD7CF7FF
	.word	0x32341C22
	.word	0x20027811
	.word	0x40084240
	.word	0x1C207010
	.word	0xBC02BC10
	.word	0x00004708
	.size func_0809B770, .-func_0809B770

@ ------------------------------------------------------------
@ func_0809B7C8  @ ROM 0x09B7C8  (48 bytes, 22 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B7C8
	.type func_0809B7C8, %function
func_0809B7C8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	bl	func_0809AF2C
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	func_0809AC58
	cmp	r5, #0xd
	bhi	.L0809B7E4
	cmp	r0, #0x13
	bhi	.L0809B7E4
	movs	r0, #0
	b	.L0809B7F2
.L0809B7E4:
	cmp	r5, #0x14
	bhi	.L0809B7F0
	cmp	r0, #0x21
	bhi	.L0809B7F0
	movs	r0, #1
	b	.L0809B7F2
.L0809B7F0:
	movs	r0, #2
.L0809B7F2:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x1C04B530
	.word	0x30342500
	.word	0x07C07800
	.word	0xD1172800
	.word	0xF7FF1C20
	.word	0x0600FD6D
	.word	0xD1112800
	.word	0xF7FF1C20
	.word	0x0600FB95
	.word	0xD10B2800
	.word	0xF7FF1C20
	.word	0x0600FB8B
	.word	0xD1052800
	.word	0xF7FF1C20
	.word	0x2802FFCB
	.word	0x2501D100
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x1C04B530
	.word	0xF7FF2500
	.word	0x0600FD4F
	.word	0xD10B2800
	.word	0xF7FF1C20
	.word	0x0600FB77
	.word	0xD1052800
	.word	0xF7FF1C20
	.word	0x2802FFB3
	.word	0x2501D100
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x78003034
	.word	0x0FC007C0
	.word	0x00004770
	.size func_0809B7C8, .-func_0809B7C8

@ ------------------------------------------------------------
@ func_0809B87C  @ ROM 0x09B87C  (46 bytes, 20 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B87C
	.type func_0809B87C, %function
func_0809B87C:
	push	{lr}
	adds	r3, r0, #0
	adds	r3, #0x34
	ldrb	r1, [r3]
	movs	r2, #1
	orrs	r1, r2
	strb	r1, [r3]
	bl	func_0809AF70
	cmp	r0, #4
	bne	.L0809B8A6
	bl	func_080D099C
	movs	r1, #0xff
	bl	func_080D0688
	movs	r1, #5
	cmp	r0, #0
	beq	.L0809B8A4
	movs	r1, #4
.L0809B8A4:
	adds	r0, r1, #0
.L0809B8A6:
	pop	{r1}
	bx	r1
	.size func_0809B87C, .-func_0809B87C

@ ------------------------------------------------------------
@ func_0809B8AC  @ ROM 0x09B8AC  (28 bytes, 13 ins)
@   refs: 0x081031BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B8AC
	.type func_0809B8AC, %function
func_0809B8AC:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x14]
	bl	func_0809B3A8
	adds	r4, #0x34
	ldrb	r1, [r4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081031BC
	.word	0xB081B510
	.word	0x98031C04
	.word	0x1C209000
	.word	0xFCC2F7FF
	.word	0x32341C22
	.word	0x20087811
	.word	0x40084240
	.word	0x1C207010
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0xFCD6F7FF
	.word	0x32341C22
	.word	0x20087811
	.word	0x40084240
	.word	0x1C207010
	.word	0xBC02BC10
	.word	0x00004708
	.size func_0809B8AC, .-func_0809B8AC

@ ------------------------------------------------------------
@ func_0809B914  @ ROM 0x09B914  (36 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B914
	.type func_0809B914, %function
func_0809B914:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	bl	func_0809AF2C
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	func_0809AC58
	cmp	r5, #0xd
	bhi	.L0809B930
	cmp	r0, #0x13
	bhi	.L0809B930
	movs	r0, #0
	b	.L0809B932
.L0809B930:
	movs	r0, #1
.L0809B932:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x3034B500
	.word	0x20077801
	.word	0x1C014008
	.word	0xD0002800
	.word	0x1C082101
	.word	0x4708BC02
	.word	0x1C04B530
	.word	0xF7FF2500
	.word	0x0600FCC7
	.word	0xD10B2800
	.word	0xF7FF1C20
	.word	0x2801FFD7
	.word	0x1C20D106
	.word	0xFFE4F7FF
	.word	0x28000600
	.word	0x2501D100
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x1C04B530
	.word	0xF7FF2500
	.word	0x0600FCAF
	.word	0xD1112800
	.word	0xF7FF1C20
	.word	0x0600FAD7
	.word	0xD10B2800
	.word	0xF7FF1C20
	.word	0x2801FFB9
	.word	0x1C20D106
	.word	0xFFC6F7FF
	.word	0x28000600
	.word	0x2501D100
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x1C03B500
	.word	0x78193334
	.word	0x43112207
	.word	0xF7FF7019
	.word	0x2804FAD1
	.word	0xF034D109
	.word	0x21FFFFE3
	.word	0xFE56F034
	.word	0x28002105
	.word	0x2104D000
	.word	0xBC021C08
	.word	0x00004708
	.size func_0809B914, .-func_0809B914

@ ------------------------------------------------------------
@ func_0809B9EC  @ ROM 0x09B9EC  (48 bytes, 23 ins)
@   refs: 0x081031DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809B9EC
	.type func_0809B9EC, %function
func_0809B9EC:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x28]
	bl	func_0809B3A8
	adds	r4, #0x34
	ldrb	r2, [r4]
	movs	r0, #7
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809BA16
	lsls	r0, r2, #0x1d
	lsrs	r0, r0, #0x1d
	subs	r0, #1
	movs	r1, #7
	ands	r0, r1
	movs	r1, #8
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4]
.L0809BA16:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x081031DC
	.word	0x4646B570
	.word	0xB084B440
	.word	0xA9021C05
	.word	0x00A4248D
	.word	0x46802000
	.word	0x4B17880A
	.word	0x40101C18
	.word	0x80084320
	.word	0x784C2600
	.word	0x1C102203
	.word	0x70484020
	.word	0x1C18884C
	.word	0x80484020
	.word	0x400278C8
	.word	0x888870CA
	.word	0x808B4003
	.word	0x4668466C
	.word	0xF0372206
	.word	0x71A6FB71
	.word	0x46691C28
	.word	0xF864F7FF
	.word	0x20807A29
	.word	0x40084240
	.word	0x43082164
	.word	0x46407228
	.word	0x1C2860E8
	.word	0xBC08B004
	.word	0xBC704698
	.word	0x4708BC02
	.word	0xFFFFFC00
	.word	0x06407A00
	.word	0x47700E40
	.size func_0809B9EC, .-func_0809B9EC

@ ------------------------------------------------------------
@ func_0809BAA0  @ ROM 0x09BAA0  (46 bytes, 23 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809BAA0
	.type func_0809BAA0, %function
func_0809BAA0:
	push	{lr}
	adds	r3, r0, #0
	ldrb	r0, [r3, #8]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x19
	subs	r2, r0, r1
	cmp	r2, #0
	bge	.L0809BAB4
	movs	r2, #0
	b	.L0809BABA
.L0809BAB4:
	cmp	r2, #0x64
	ble	.L0809BABA
	movs	r2, #0x64
.L0809BABA:
	movs	r0, #0x7f
	ands	r2, r0
	ldrb	r1, [r3, #8]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #8]
	pop	{r0}
	bx	r0
	.word	0x60C12100
	.word	0x00004770
	.size func_0809BAA0, .-func_0809BAA0

@ ------------------------------------------------------------
@ func_0809BAD8  @ ROM 0x09BAD8  (12 bytes, 6 ins)  [Stan: func_0809C0A0 @ 0809C0A0]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BAE4  @ ROM 0x09BAE4  (16 bytes, 8 ins)  [Stan: func_0809C0AC @ 0809C0AC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BAF4  @ ROM 0x09BAF4  (12 bytes, 6 ins)  [Stan: func_0809C0BC @ 0809C0BC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BB00  @ ROM 0x09BB00  (12 bytes, 6 ins)  [Stan: func_0809C0C8 @ 0809C0C8]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BB0C  @ ROM 0x09BB0C  (106 bytes, 50 ins)  [Stan: func_0809C0D4 @ 0809C0D4]
@ ------------------------------------------------------------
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
	bl	func_080D314C
	strb	r6, [r4, #6]
	adds	r0, r5, #0
	mov	r1, sp
	bl	func_0809AB5C
	add	r1, sp, #0x10
	adds	r0, r5, #0
	bl	func_0809BAD0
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

@ ------------------------------------------------------------
@ func_0809BB7C  @ ROM 0x09BB7C  (26 bytes, 13 ins)  [Stan: func_0809C144 @ 0809C144]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BB98  @ ROM 0x09BB98  (202 bytes, 14 ins)
@   refs: 0x0809BBB4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809BB98
	.type func_0809BB98, %function
func_0809BB98:
	push	{lr}
	adds	r0, r1, #0
	bl	func_0800DB10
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
	.size func_0809BB98, .-func_0809BB98

@ ------------------------------------------------------------
@ func_0809BC64  @ ROM 0x09BC64  (216 bytes, 13 ins)  [Stan: func_0809C22C @ 0809C22C]
@   refs: 0x0809BC7C
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BD3C  @ ROM 0x09BD3C  (18 bytes, 8 ins)  [Stan: func_0809C304 @ 0809C304]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BD50  @ ROM 0x09BD50  (20 bytes, 9 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809BD50
	.type func_0809BD50, %function
func_0809BD50:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809BC64
	adds	r4, #6
	adds	r4, r4, r0
	ldrb	r0, [r4]
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809BD50, .-func_0809BD50

@ ------------------------------------------------------------
@ func_0809BD64  @ ROM 0x09BD64  (94 bytes, 47 ins)  [Stan: func_0809C32C @ 0809C32C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BDC4  @ ROM 0x09BDC4  (48 bytes, 24 ins)  [Stan: func_0809C38C @ 0809C38C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BDF4  @ ROM 0x09BDF4  (36 bytes, 17 ins)  [Stan: func_0809C3BC @ 0809C3BC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BE18  @ ROM 0x09BE18  (64 bytes, 29 ins)  [Stan: func_0809C3E0 @ 0809C3E0]
@   refs: 0x081031FC
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BE58  @ ROM 0x09BE58  (34 bytes, 17 ins)  [Stan: func_0809C420 @ 0809C420]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BE7C  @ ROM 0x09BE7C  (46 bytes, 21 ins)  [Stan: func_0809C444 @ 0809C444]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BEAC  @ ROM 0x09BEAC  (64 bytes, 29 ins)  [Stan: func_0809C474 @ 0809C474]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BEEC  @ ROM 0x09BEEC  (46 bytes, 21 ins)  [Stan: func_0809C4B4 @ 0809C4B4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BF24  @ ROM 0x09BF24  (36 bytes, 18 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809BF24
	.type func_0809BF24, %function
func_0809BF24:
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
	.size func_0809BF24, .-func_0809BF24

@ ------------------------------------------------------------
@ func_0809BF48  @ ROM 0x09BF48  (158 bytes, 69 ins)  [Stan: func_0809C510 @ 0809C510]
@   refs: 0x08103210, 0x08106BDC, 0x08106BF4
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809BFEC  @ ROM 0x09BFEC  (26 bytes, 13 ins)  [Stan: func_0809C5B4 @ 0809C5B4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C008  @ ROM 0x09C008  (26 bytes, 13 ins)  [Stan: func_0809C5D0 @ 0809C5D0]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C02C  @ ROM 0x09C02C  (12 bytes, 6 ins)  [Stan: func_0809C5F4 @ 0809C5F4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C038  @ ROM 0x09C038  (68 bytes, 33 ins)  [Stan: func_0809C600 @ 0809C600]
@ ------------------------------------------------------------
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
	bl	func_080E354C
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

@ ------------------------------------------------------------
@ func_0809C07C  @ ROM 0x09C07C  (78 bytes, 37 ins)  [Stan: func_0809C644 @ 0809C644]
@ ------------------------------------------------------------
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
	bl	func_080D31B0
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

@ ------------------------------------------------------------
@ func_0809C0CC  @ ROM 0x09C0CC  (22 bytes, 11 ins)  [Stan: func_0809C694 @ 0809C694]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C0F4  @ ROM 0x09C0F4  (1696 bytes, 836 ins)  [Stan: func_0809C6BC @ 0809C6BC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C7B0  @ ROM 0x09C7B0  (30 bytes, 15 ins)  [Stan: func_0809CD78 @ 0809CD78]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C7D0  @ ROM 0x09C7D0  (46 bytes, 23 ins)  [Stan: func_0809CD98 @ 0809CD98]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C804  @ ROM 0x09C804  (32 bytes, 16 ins)  [Stan: func_0809CDCC @ 0809CDCC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C824  @ ROM 0x09C824  (38 bytes, 19 ins)  [Stan: func_0809CDEC @ 0809CDEC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C854  @ ROM 0x09C854  (8 bytes, 4 ins)  [Stan: func_0809CE1C @ 0809CE1C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C85C  @ ROM 0x09C85C  (12 bytes, 6 ins)  [Stan: func_0809CE24 @ 0809CE24]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C868  @ ROM 0x09C868  (74 bytes, 14 ins)  [Stan: func_0809CE30 @ 0809CE30]
@   refs: 0x0809C880
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C8B4  @ ROM 0x09C8B4  (12 bytes, 6 ins)  [Stan: func_0809CE7C @ 0809CE7C]
@   refs: 0x0810350C
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C8C4  @ ROM 0x09C8C4  (152 bytes, 76 ins)  [Stan: func_0809CE8C @ 0809CE8C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809C96C  @ ROM 0x09C96C  (564 bytes, 268 ins)  [Stan: func_0809CF34 @ 0809CF34]
@ ------------------------------------------------------------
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
	bl	func_080D0706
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
	bl	func_080D0706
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
	bl	func_080D099C
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0809D2DC
	adds	r1, r0, #0
	asrs	r4, r4, #8
	subs	r1, #2
	adds	r0, r4, #0
	bl	func_080D0706
	mov	sb, r0
	mov	r5, sb
	adds	r5, #1
	bl	func_080D099C
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0809D2F0
	adds	r1, r0, #0
	asrs	r4, r4, #8
	subs	r1, #2
	adds	r0, r4, #0
	bl	func_080D0706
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
	bl	func_080D099C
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

@ ------------------------------------------------------------
@ func_0809CBA0  @ ROM 0x09CBA0  (682 bytes, 318 ins)  [Stan: func_0809D168 @ 0809D168]
@   refs: 0x08103A78, 0x08103A8C, 0x08103AD8, 0x08103B00
@ ------------------------------------------------------------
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
	bl	func_080D099C
	asrs	r0, r0, #4
	ldr	r1, [sp, #0x10]
	ldr	r2, [sp, #0xc]
	adds	r4, r1, #0
	muls	r4, r2, r4
	adds	r1, r4, #0
	bl	func_080D0706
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
	bl	func_080D0706
	mov	r8, r0
	adds	r0, r4, #0
	ldr	r1, [sp, #0xc]
	bl	func_080D0692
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
	bl	func_080D099C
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
	bl	func_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0xc]
	bl	func_080D0706
	adds	r4, r0, #0
	bl	func_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0x10]
	bl	func_080D0706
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
	bl	func_080D099C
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

@ ------------------------------------------------------------
@ func_0809CE50  @ ROM 0x09CE50  (88 bytes, 44 ins)  [Stan: func_0809D418 @ 0809D418]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809CEA8  @ ROM 0x09CEA8  (142 bytes, 71 ins)  [Stan: func_0809D470 @ 0809D470]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809CF38  @ ROM 0x09CF38  (664 bytes, 308 ins)  [Stan: func_0809D500 @ 0809D500]
@   refs: 0x08103604, 0x0810362C, 0x08103730, 0x08103768
@ ------------------------------------------------------------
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
	bl	func_080D099C
	asrs	r0, r0, #4
	ldr	r1, [sp, #0x10]
	ldr	r2, [sp, #0xc]
	adds	r4, r1, #0
	muls	r4, r2, r4
	adds	r1, r4, #0
	bl	func_080D0706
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
	bl	func_080D0706
	adds	r7, r0, #0
	adds	r0, r4, #0
	ldr	r1, [sp, #0xc]
	bl	func_080D0692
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
	bl	func_080D099C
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
	bl	func_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0xc]
	bl	func_080D0706
	adds	r4, r0, #0
	bl	func_080D099C
	asrs	r0, r0, #8
	ldr	r1, [sp, #0x10]
	bl	func_080D0706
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
	bl	func_080D099C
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

@ ------------------------------------------------------------
@ func_0809D1D4  @ ROM 0x09D1D4  (58 bytes, 29 ins)  [Stan: func_0809D79C @ 0809D79C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D210  @ ROM 0x09D210  (198 bytes, 96 ins)  [Stan: func_0809D7D8 @ 0809D7D8]
@ ------------------------------------------------------------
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
	bl	func_080D0706
	adds	r0, #0x14
	b	.L0809D2D2
.L0809D2BC:
	cmp	r0, #0xc7
	bhi	.L0809D2CA
	movs	r1, #0xa
	bl	func_080D0706
	adds	r0, #0x20
	b	.L0809D2D2
.L0809D2CA:
	movs	r1, #0xa
	bl	func_080D0706
	adds	r0, #0x2b
.L0809D2D2:
	pop	{r1}
	bx	r1
	.word	0x47706800
	.size func_0809D210, .-func_0809D210

@ ------------------------------------------------------------
@ func_0809D2DC  @ ROM 0x09D2DC  (18 bytes, 9 ins)  [Stan: func_0809D8A4 @ 0809D8A4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D2F0  @ ROM 0x09D2F0  (26 bytes, 13 ins)  [Stan: func_0809D8B8 @ 0809D8B8]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D30C  @ ROM 0x09D30C  (20 bytes, 10 ins)  [Stan: func_0809D8D4 @ 0809D8D4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D320  @ ROM 0x09D320  (204 bytes, 99 ins)  [Stan: func_0809D8E8 @ 0809D8E8]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D3EC  @ ROM 0x09D3EC  (70 bytes, 34 ins)  [Stan: func_0809D9B4 @ 0809D9B4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D438  @ ROM 0x09D438  (1322 bytes, 25 ins)  [Stan: func_0809DA00 @ 0809DA00]
@   refs: 0x0809D460
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809D964  @ ROM 0x09D964  (124 bytes, 35 ins)  [Stan: func_0809DF2C @ 0809DF2C]
@   refs: 0x0809D980
@ ------------------------------------------------------------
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
	bl	func_0800F90C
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
	bl	func_0800B524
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

@ ------------------------------------------------------------
@ func_0809D9E4  @ ROM 0x09D9E4  (118 bytes, 59 ins)  [Stan: func_0809DFAC @ 0809DFAC]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DA64  @ ROM 0x09DA64  (118 bytes, 59 ins)  [Stan: func_0809E02C @ 0809E02C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DAE4  @ ROM 0x09DAE4  (106 bytes, 21 ins)  [Stan: func_0809E0AC @ 0809E0AC]
@   refs: 0x0809DB0C
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DB50  @ ROM 0x09DB50  (92 bytes, 44 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DB50
	.type func_0809DB50, %function
func_0809DB50:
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
	.size func_0809DB50, .-func_0809DB50

@ ------------------------------------------------------------
@ func_0809DBAC  @ ROM 0x09DBAC  (12 bytes, 6 ins)  [Stan: func_0809E174 @ 0809E174]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DBBC  @ ROM 0x09DBBC  (12 bytes, 6 ins)  [Stan: func_0809E184 @ 0809E184]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DBCC  @ ROM 0x09DBCC  (12 bytes, 6 ins)  [Stan: func_0809E194 @ 0809E194]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DBDC  @ ROM 0x09DBDC  (12 bytes, 6 ins)  [Stan: func_0809E1A4 @ 0809E1A4]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_0809DBEC  @ ROM 0x09DBEC  (270 bytes, 113 ins)
@   refs: 0x08103604, 0x0810362C, 0x08103730, 0x08103768, 0x08103A78, 0x08103A8C, 0x08103AD8, 0x08103B00
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DBEC
	.type func_0809DBEC, %function
func_0809DBEC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x7c]
	adds	r5, r2, r0
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_0800E904
	mov	r0, sp
	ldrh	r0, [r0]
	lsls	r0, r0, #0x16
	ldr	r1, [pc, #0x70]
	cmp	r0, r1
	ble	.L0809DC90
	add	r4, sp, #8
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800E904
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
	bl	func_0800E904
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
	.size func_0809DBEC, .-func_0809DBEC

@ ------------------------------------------------------------
@ func_0809DDA8  @ ROM 0x09DDA8  (28 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DDA8
	.type func_0809DDA8, %function
func_0809DDA8:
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
	.size func_0809DDA8, .-func_0809DDA8

@ ------------------------------------------------------------
@ func_0809DDD4  @ ROM 0x09DDD4  (46 bytes, 23 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DDD4
	.type func_0809DDD4, %function
func_0809DDD4:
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
	.size func_0809DDD4, .-func_0809DDD4

@ ------------------------------------------------------------
@ func_0809DE20  @ ROM 0x09DE20  (110 bytes, 53 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DE20
	.type func_0809DE20, %function
func_0809DE20:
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
	bl	func_0809DDC4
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
	bl	func_0809DDA8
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
	.size func_0809DE20, .-func_0809DE20

@ ------------------------------------------------------------
@ func_0809DE90  @ ROM 0x09DE90  (58 bytes, 28 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DE90
	.type func_0809DE90, %function
func_0809DE90:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809DD0C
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
	.size func_0809DE90, .-func_0809DE90

@ ------------------------------------------------------------
@ func_0809DEFC  @ ROM 0x09DEFC  (30 bytes, 15 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DEFC
	.type func_0809DEFC, %function
func_0809DEFC:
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
	.size func_0809DEFC, .-func_0809DEFC

@ ------------------------------------------------------------
@ func_0809DF20  @ ROM 0x09DF20  (12 bytes, 5 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DF20
	.type func_0809DF20, %function
func_0809DF20:
	push	{lr}
	rsbs	r1, r1, #0
	bl	func_0809DEFC
	pop	{r0}
	bx	r0
	.word	0x47708281
	.size func_0809DF20, .-func_0809DF20

@ ------------------------------------------------------------
@ func_0809DF30  @ ROM 0x09DF30  (40 bytes, 20 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809DF30
	.type func_0809DF30, %function
func_0809DF30:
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
	.size func_0809DF30, .-func_0809DF30

@ ------------------------------------------------------------
@ func_0809E060  @ ROM 0x09E060  (50 bytes, 24 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E060
	.type func_0809E060, %function
func_0809E060:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809DD0C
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
	.size func_0809E060, .-func_0809E060

@ ------------------------------------------------------------
@ func_0809E0A4  @ ROM 0x09E0A4  (20 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E0A4
	.type func_0809E0A4, %function
func_0809E0A4:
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
	.size func_0809E0A4, .-func_0809E0A4

@ ------------------------------------------------------------
@ func_0809E0C0  @ ROM 0x09E0C0  (20 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E0C0
	.type func_0809E0C0, %function
func_0809E0C0:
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
	.size func_0809E0C0, .-func_0809E0C0

@ ------------------------------------------------------------
@ func_0809E0FC  @ ROM 0x09E0FC  (38 bytes, 19 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E0FC
	.type func_0809E0FC, %function
func_0809E0FC:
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
	.size func_0809E0FC, .-func_0809E0FC

@ ------------------------------------------------------------
@ func_0809E134  @ ROM 0x09E134  (94 bytes, 45 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E134
	.type func_0809E134, %function
func_0809E134:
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
	bl	func_0809E0D4
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_0809DDA8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0809E134, .-func_0809E134

@ ------------------------------------------------------------
@ func_0809E194  @ ROM 0x09E194  (66 bytes, 32 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E194
	.type func_0809E194, %function
func_0809E194:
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
	bl	func_0809DDC4
.L0809E1D0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809E194, .-func_0809E194

@ ------------------------------------------------------------
@ func_0809E1D8  @ ROM 0x09E1D8  (38 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E1D8
	.type func_0809E1D8, %function
func_0809E1D8:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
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
	.size func_0809E1D8, .-func_0809E1D8

@ ------------------------------------------------------------
@ func_0809E23C  @ ROM 0x09E23C  (220 bytes, 103 ins)  [Stan: func_0809E804 @ 0809E804]
@   refs: 0x08103BE0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E23C
	.type func_0809E23C, %function
func_0809E23C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	cmp	r1, #6
	bhi	.L0809E2CC
	ldr	r0, [pc, #0x74]
	lsls	r1, r1, #2
	mov	r8, r1
	add	r8, r0
	mov	r0, r8
	ldrb	r6, [r0]
	ldrb	r1, [r0, #1]
	mov	sb, r1
	mov	r3, sp
	movs	r2, #0x1c
	ldrh	r1, [r3]
	ldr	r4, [pc, #0x60]
	adds	r0, r4, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r3]
	movs	r0, #0x3f
	mov	sl, r0
	adds	r1, r6, #0
	ands	r1, r0
	lsls	r1, r1, #2
	ldrb	r5, [r3, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r3, #1]
	lsrs	r6, r6, #6
	ldrh	r1, [r3, #2]
	adds	r0, r4, #0
	ands	r0, r1
	orrs	r0, r6
	strh	r0, [r3, #2]
	mov	r0, sb
	mov	r1, sl
	ands	r0, r1
	lsls	r0, r0, #2
	ldrb	r1, [r3, #3]
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r3, #3]
	mov	r0, sb
	lsrs	r0, r0, #6
	mov	sb, r0
	ldrh	r0, [r3, #4]
	ands	r4, r0
	mov	r1, sb
	orrs	r4, r1
	strh	r4, [r3, #4]
	mov	r0, r8
	ldrb	r4, [r0, #2]
	adds	r0, r7, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r4, [r7, #6]
	b	.L0809E306
	.word	0x3BE00000
	.word	0xFC000810
	.byte	0xFF
	.byte	0xFF
.L0809E2CC:
	mov	r1, sp
	movs	r4, #0x1c
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x44]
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
	adds	r0, r7, #0
	movs	r2, #6
	bl	func_080D314C
	strb	r5, [r7, #6]
.L0809E306:
	adds	r0, r7, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_0809E23C, .-func_0809E23C

@ ------------------------------------------------------------
@ func_0809E31C  @ ROM 0x09E31C  (132 bytes, 22 ins)  [Stan: func_0809E8E4 @ 0809E8E4]
@   refs: 0x0809E344
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E31C
	.type func_0809E31C, %function
func_0809E31C:
	push	{r4, lr}
	adds	r2, r0, #0
	adds	r4, r1, #0
	ldrb	r1, [r2]
	lsls	r1, r1, #0x1c
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1c
	lsrs	r3, r1, #0x1c
	cmp	r1, r0
	bne	.L0809E398
	cmp	r3, #8
	bhi	.L0809E398
	lsls	r0, r3, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0809E344
	.word	0x0809E368
	.word	0x0809E36C
	.word	0x0809E36C
	.word	0x0809E388
	.word	0x0809E388
	.word	0x0809E398
	.word	0x0809E388
	.word	0x0809E388
	.word	0x0809E388
	.word	0xE0162001
	.word	0x68102300
	.word	0x40104A04
	.word	0x40116821
	.word	0xD1004288
	.word	0x1C182301
	.word	0x0000E00B
	.word	0x00FFFF00
	.word	0x78502100
	.word	0x42A07864
	.word	0x2101D100
	.word	0xE0001C08
.L0809E398:
	movs	r0, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809E31C, .-func_0809E31C

@ ------------------------------------------------------------
@ func_0809E3A0  @ ROM 0x09E3A0  (30 bytes, 14 ins)  [Stan: func_0809E968 @ 0809E968]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E3A0
	.type func_0809E3A0, %function
func_0809E3A0:
	push	{r4, lr}
	adds	r2, r1, #0
	adds	r4, r0, #0
	adds	r4, #0x38
	adds	r1, r4, #0
	bl	func_080E3634
	adds	r1, r0, #0
	eors	r1, r4
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809E3A0, .-func_0809E3A0

@ ------------------------------------------------------------
@ func_0809E3C0  @ ROM 0x09E3C0  (12 bytes, 6 ins)  [Stan: func_0809E988 @ 0809E988]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E3C0
	.type func_0809E3C0, %function
func_0809E3C0:
	lsls	r1, r1, #3
	adds	r1, r1, r0
	ldm	r2!, {r0, r3}
	stm	r1!, {r0, r3}
	bx	lr
	movs	r0, r0
	.size func_0809E3C0, .-func_0809E3C0

@ ------------------------------------------------------------
@ func_0809E3CC  @ ROM 0x09E3CC  (34 bytes, 17 ins)  [Stan: func_0809E994 @ 0809E994]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E3CC
	.type func_0809E3CC, %function
func_0809E3CC:
	push	{r4, lr}
	sub	sp, #8
	lsls	r1, r1, #3
	mov	r4, sp
	ldrb	r3, [r4]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	strb	r2, [r4]
	adds	r1, r1, r0
	mov	r0, sp
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809E3CC, .-func_0809E3CC

@ ------------------------------------------------------------
@ func_0809E3F0  @ ROM 0x09E3F0  (172 bytes, 82 ins)  [Stan: func_0809E9B8 @ 0809E9B8]
@   refs: 0x08103BFC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E3F0
	.type func_0809E3F0, %function
func_0809E3F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x10
	adds	r7, r0, #0
	add	r1, sp, #8
	movs	r4, #0x1d
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x98]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r4
	strh	r0, [r1]
	movs	r6, #0x90
	ldrb	r4, [r1, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r4
	orrs	r0, r6
	strb	r0, [r1, #1]
	movs	r5, #1
	ldrh	r4, [r1, #2]
	adds	r0, r3, #0
	ands	r0, r4
	orrs	r0, r5
	strh	r0, [r1, #2]
	ldrb	r0, [r1, #3]
	ands	r2, r0
	orrs	r2, r6
	strb	r2, [r1, #3]
	ldrh	r0, [r1, #4]
	ands	r3, r0
	orrs	r3, r5
	strh	r3, [r1, #4]
	mov	r4, sp
	movs	r0, #0
	mov	r8, r0
	mov	r0, sp
	movs	r2, #6
	bl	func_080D314C
	mov	r1, r8
	strb	r1, [r4, #6]
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_0809DD0C
	adds	r5, r7, #0
	adds	r5, #0x14
	ldr	r6, [pc, #0x4c]
	adds	r0, r6, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0809E462
	movs	r4, #0xc
.L0809E462:
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r0, r5, r4
	mov	r1, r8
	strb	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #0x24
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x7d
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r2]
	adds	r0, r7, #0
	adds	r0, #0x25
	mov	r1, r8
	strb	r1, [r0]
	adds	r0, r7, #0
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x08103BFC
	.size func_0809E3F0, .-func_0809E3F0

@ ------------------------------------------------------------
@ func_0809E4A4  @ ROM 0x09E4A4  (92 bytes, 43 ins)  [Stan: func_0809EA6C @ 0809EA6C]
@   refs: 0x08103BFC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E4A4
	.type func_0809E4A4, %function
func_0809E4A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r0, #0
	mov	r8, r1
	adds	r1, r2, #0
	bl	func_0809DD0C
	adds	r6, r5, #0
	adds	r6, #0x14
	ldr	r7, [pc, #0x44]
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0809E4C8
	movs	r4, #0xc
.L0809E4C8:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	adds	r1, r5, #0
	adds	r1, #0x24
	mov	r2, r8
	ldrb	r0, [r2]
	strb	r0, [r1]
	adds	r1, #1
	movs	r0, #0
	strb	r0, [r1]
	adds	r2, r5, #0
	adds	r2, #0x26
	ldrb	r1, [r2]
	subs	r0, #2
	ands	r0, r1
	strb	r0, [r2]
	adds	r0, r5, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x08103BFC
	.word	0x47703014
	.word	0x78003024
	.word	0x00004770
	.word	0x78003025
	.word	0x00004770
	.size func_0809E4A4, .-func_0809E4A4

@ ------------------------------------------------------------
@ func_0809E518  @ ROM 0x09E518  (12 bytes, 6 ins)  [Stan: func_0809EAE0 @ 0809EAE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E518
	.type func_0809E518, %function
func_0809E518:
	adds	r0, #0x26
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	bx	lr
	movs	r0, r0
	.size func_0809E518, .-func_0809E518

@ ------------------------------------------------------------
@ func_0809E524  @ ROM 0x09E524  (12 bytes, 6 ins)  [Stan: func_0809EAEC @ 0809EAEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E524
	.type func_0809E524, %function
func_0809E524:
	adds	r0, #0x26
	ldrb	r1, [r0]
	movs	r2, #1
	orrs	r1, r2
	strb	r1, [r0]
	bx	lr
	.size func_0809E524, .-func_0809E524

@ ------------------------------------------------------------
@ func_0809E530  @ ROM 0x09E530  (40 bytes, 17 ins)  [Stan: func_0809EAF8 @ 0809EAF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E530
	.type func_0809E530, %function
func_0809E530:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	adds	r4, #0x25
	ldrb	r0, [r4]
	cmp	r0, #0xfe
	bhi	.L0809E552
	adds	r0, #1
	strb	r0, [r4]
.L0809E552:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809E530, .-func_0809E530

@ ------------------------------------------------------------
@ func_0809E558  @ ROM 0x09E558  (44 bytes, 20 ins)  [Stan: func_0809EB20 @ 0809EB20]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E558
	.type func_0809E558, %function
func_0809E558:
	push	{r4, r5, r6, lr}
	adds	r5, r1, #0
	adds	r6, r0, #0
	adds	r6, #0x14
	adds	r0, r5, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0xc
	bls	.L0809E56E
	movs	r4, #0xc
.L0809E56E:
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0809E558, .-func_0809E558

@ ------------------------------------------------------------
@ func_0809E584  @ ROM 0x09E584  (28 bytes, 13 ins)  [Stan: func_0809EB4C @ 0809EB4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E584
	.type func_0809E584, %function
func_0809E584:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809DD0C
	movs	r0, #0
	strb	r0, [r4, #0x14]
	ldrb	r1, [r4, #0x15]
	subs	r0, #2
	ands	r0, r1
	strb	r0, [r4, #0x15]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809E584, .-func_0809E584

@ ------------------------------------------------------------
@ func_0809E5A0  @ ROM 0x09E5A0  (8 bytes, 4 ins)  [Stan: func_0809EB68 @ 0809EB68]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E5A0
	.type func_0809E5A0, %function
func_0809E5A0:
	ldrb	r0, [r0, #0x14]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	bx	lr
	.size func_0809E5A0, .-func_0809E5A0

@ ------------------------------------------------------------
@ func_0809E5A8  @ ROM 0x09E5A8  (28 bytes, 14 ins)  [Stan: func_0809EB70 @ 0809EB70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E5A8
	.type func_0809E5A8, %function
func_0809E5A8:
	push	{lr}
	movs	r2, #0
	ldrb	r1, [r0, #0x14]
	lsls	r0, r1, #0x1c
	cmp	r0, #0
	beq	.L0809E5BE
	movs	r0, #0x70
	ands	r0, r1
	cmp	r0, #0
	bne	.L0809E5BE
	movs	r2, #1
.L0809E5BE:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0809E5A8, .-func_0809E5A8

@ ------------------------------------------------------------
@ func_0809E5C4  @ ROM 0x09E5C4  (28 bytes, 14 ins)  [Stan: func_0809EB8C @ 0809EB8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E5C4
	.type func_0809E5C4, %function
func_0809E5C4:
	push	{lr}
	movs	r2, #0
	ldrb	r1, [r0, #0x14]
	lsls	r0, r1, #0x1c
	cmp	r0, #0
	beq	.L0809E5DA
	movs	r0, #0x70
	ands	r0, r1
	cmp	r0, #0
	beq	.L0809E5DA
	lsrs	r2, r1, #7
.L0809E5DA:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0809E5C4, .-func_0809E5C4

@ ------------------------------------------------------------
@ func_0809E5E0  @ ROM 0x09E5E0  (44 bytes, 22 ins)  [Stan: func_0809EBA8 @ 0809EBA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E5E0
	.type func_0809E5E0, %function
func_0809E5E0:
	movs	r2, #0xf
	ands	r1, r2
	ldrb	r3, [r0, #0x14]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	orrs	r2, r1
	movs	r1, #0x71
	rsbs	r1, r1, #0
	ands	r2, r1
	movs	r1, #0x30
	orrs	r2, r1
	movs	r1, #0x80
	orrs	r2, r1
	strb	r2, [r0, #0x14]
	ldrb	r2, [r0, #0x15]
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0, #0x15]
	bx	lr
	movs	r0, r0
	.size func_0809E5E0, .-func_0809E5E0

@ ------------------------------------------------------------
@ func_0809E60C  @ ROM 0x09E60C  (24 bytes, 12 ins)  [Stan: func_0809EBD4 @ 0809EBD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E60C
	.type func_0809E60C, %function
func_0809E60C:
	ldrb	r2, [r0, #0x14]
	movs	r1, #0x10
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0, #0x14]
	ldrb	r2, [r0, #0x15]
	movs	r1, #2
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0, #0x15]
	bx	lr
	movs	r0, r0
	.size func_0809E60C, .-func_0809E60C

@ ------------------------------------------------------------
@ func_0809E624  @ ROM 0x09E624  (90 bytes, 42 ins)  [Stan: func_0809EBEC @ 0809EBEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E624
	.type func_0809E624, %function
func_0809E624:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	ldrb	r2, [r4, #0x14]
	lsrs	r0, r2, #7
	cmp	r0, #0
	beq	.L0809E64A
	movs	r0, #0x7f
	ands	r0, r2
	strb	r0, [r4, #0x14]
	b	.L0809E678
.L0809E64A:
	ldrb	r1, [r4, #0x15]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	beq	.L0809E678
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #0x15]
	movs	r0, #0x70
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E678
	lsls	r0, r2, #0x19
	lsrs	r0, r0, #0x1d
	subs	r0, #1
	movs	r1, #7
	ands	r0, r1
	lsls	r0, r0, #4
	movs	r1, #0x71
	rsbs	r1, r1, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4, #0x14]
.L0809E678:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809E624, .-func_0809E624

@ ------------------------------------------------------------
@ func_0809E680  @ ROM 0x09E680  (72 bytes, 35 ins)  [Stan: func_0809EC48 @ 0809EC48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E680
	.type func_0809E680, %function
func_0809E680:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_0809DD64
	mov	r0, sp
	ldrh	r0, [r0]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	adds	r1, r0, #0
	cmp	r0, #0x11
	beq	.L0809E6B8
	cmp	r0, #0x11
	bgt	.L0809E6A6
	cmp	r0, #7
	beq	.L0809E6B8
	b	.L0809E6AE
.L0809E6A6:
	cmp	r1, #0x1d
	beq	.L0809E6B8
	cmp	r1, #0x25
	beq	.L0809E6B8
.L0809E6AE:
	ldrb	r1, [r4, #0x15]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r1
	b	.L0809E6BE
.L0809E6B8:
	ldrb	r0, [r4, #0x15]
	movs	r1, #1
	orrs	r0, r1
.L0809E6BE:
	strb	r0, [r4, #0x15]
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0809E680, .-func_0809E680

@ ------------------------------------------------------------
@ func_0809E6C8  @ ROM 0x09E6C8  (66 bytes, 32 ins)  [Stan: func_0809EC90 @ 0809EC90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E6C8
	.type func_0809E6C8, %function
func_0809E6C8:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809DD0C
	ldrb	r1, [r4, #0x14]
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #0x14]
	ldrh	r1, [r4, #0x14]
	ldr	r0, [pc, #0x2c]
	ands	r0, r1
	strh	r0, [r4, #0x14]
	ldrb	r1, [r4, #0x15]
	movs	r0, #3
	rsbs	r0, r0, #0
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
	strb	r0, [r4, #0x15]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE3F
	.size func_0809E6C8, .-func_0809E6C8

@ ------------------------------------------------------------
@ func_0809E710  @ ROM 0x09E710  (8 bytes, 4 ins)  [Stan: func_0809ECD8 @ 0809ECD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E710
	.type func_0809E710, %function
func_0809E710:
	ldrb	r0, [r0, #0x14]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1a
	bx	lr
	.size func_0809E710, .-func_0809E710

@ ------------------------------------------------------------
@ func_0809E718  @ ROM 0x09E718  (34 bytes, 17 ins)  [Stan: func_0809ECE0 @ 0809ECE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E718
	.type func_0809E718, %function
func_0809E718:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldrb	r0, [r1, #0x14]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	beq	.L0809E734
	ldrh	r1, [r1, #0x14]
	movs	r0, #0xe0
	lsls	r0, r0, #1
	ands	r0, r1
	cmp	r0, #0
	bne	.L0809E734
	movs	r2, #1
.L0809E734:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0809E718, .-func_0809E718

@ ------------------------------------------------------------
@ func_0809E73C  @ ROM 0x09E73C  (96 bytes, 48 ins)  [Stan: func_0809ED04 @ 0809ED04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E73C
	.type func_0809E73C, %function
func_0809E73C:
	push	{lr}
	ldrb	r2, [r0, #0x15]
	movs	r0, #2
	ands	r0, r2
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
	movs	r0, #4
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E756
	adds	r1, #1
.L0809E756:
	movs	r0, #8
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E764
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809E764:
	movs	r0, #0x10
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E772
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809E772:
	movs	r0, #0x20
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E780
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809E780:
	movs	r0, #0x40
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E78E
	adds	r0, r1, #1
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
.L0809E78E:
	cmp	r1, #6
	beq	.L0809E796
	movs	r0, #0
	b	.L0809E798
.L0809E796:
	movs	r0, #1
.L0809E798:
	pop	{r1}
	bx	r1
	.size func_0809E73C, .-func_0809E73C

@ ------------------------------------------------------------
@ func_0809E79C  @ ROM 0x09E79C  (188 bytes, 21 ins)  [Stan: func_0809ED64 @ 0809ED64]
@   refs: 0x0809E7BC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E79C
	.type func_0809E79C, %function
func_0809E79C:
	push	{lr}
	adds	r2, r0, #0
	ldrb	r0, [r2, #0x14]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1a
	subs	r0, #4
	cmp	r0, #0x19
	bhi	.L0809E84A
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0809E7BC
	.word	0x0809E824
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E82A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E830
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E836
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E83C
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E84A
	.word	0x0809E842
	.word	0x21027D50
	.word	0x7D50E00D
	.word	0xE00A2104
	.word	0x21087D50
	.word	0x7D50E007
	.word	0xE0042110
	.word	0x21207D50
	.word	0x7D50E001
	.word	0x43082140
	.byte	0x50
	.byte	0x75
.L0809E84A:
	ldrb	r1, [r2, #0x14]
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2, #0x14]
	pop	{r0}
	bx	r0
	.size func_0809E79C, .-func_0809E79C

@ ------------------------------------------------------------
@ func_0809E858  @ ROM 0x09E858  (40 bytes, 20 ins)  [Stan: func_0809EE20 @ 0809EE20]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E858
	.type func_0809E858, %function
func_0809E858:
	push	{r4, lr}
	movs	r3, #0x3f
	ands	r1, r3
	ldrb	r4, [r0, #0x14]
	movs	r3, #0x40
	rsbs	r3, r3, #0
	ands	r3, r4
	orrs	r3, r1
	strb	r3, [r0, #0x14]
	movs	r1, #7
	ands	r2, r1
	lsls	r2, r2, #6
	ldrh	r3, [r0, #0x14]
	ldr	r1, [pc, #0xc]
	ands	r1, r3
	orrs	r1, r2
	strh	r1, [r0, #0x14]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFFFE3F
	.size func_0809E858, .-func_0809E858

@ ------------------------------------------------------------
@ func_0809E884  @ ROM 0x09E884  (60 bytes, 27 ins)  [Stan: func_0809EE4C @ 0809EE4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E884
	.type func_0809E884, %function
func_0809E884:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809DE20
	ldrh	r2, [r4, #0x14]
	movs	r0, #0xe0
	lsls	r0, r0, #1
	ands	r0, r2
	cmp	r0, #0
	beq	.L0809E8BA
	lsls	r0, r2, #0x17
	lsrs	r0, r0, #0x1d
	subs	r0, #1
	movs	r1, #7
	ands	r0, r1
	lsls	r0, r0, #6
	ldr	r1, [pc, #0xc]
	ands	r1, r2
	orrs	r1, r0
	strh	r1, [r4, #0x14]
.L0809E8BA:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFFFE3F
	.size func_0809E884, .-func_0809E884

@ ------------------------------------------------------------
@ func_0809E8C4  @ ROM 0x09E8C4  (24 bytes, 11 ins)  [Stan: func_0809EE8C @ 0809EE8C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E8C4
	.type func_0809E8C4, %function
func_0809E8C4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0809DD0C
	movs	r1, #0
	movs	r0, #0
	strh	r0, [r4, #0x14]
	strb	r1, [r4, #0x16]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809E8C4, .-func_0809E8C4

@ ------------------------------------------------------------
@ func_0809E8DC  @ ROM 0x09E8DC  (30 bytes, 15 ins)  [Stan: func_0809EEA4 @ 0809EEA4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E8DC
	.type func_0809E8DC, %function
func_0809E8DC:
	push	{lr}
	movs	r2, #1
	lsls	r2, r1
	ldrb	r3, [r0, #0x16]
	cmp	r1, r3
	bhs	.L0809E8F4
	ldrh	r0, [r0, #0x14]
	ands	r0, r2
	cmp	r0, #0
	bne	.L0809E8F4
	movs	r0, #1
	b	.L0809E8F6
.L0809E8F4:
	movs	r0, #0
.L0809E8F6:
	pop	{r1}
	bx	r1
	.word	0x408A2201
	.word	0x43118A81
	.word	0x47708281
	.size func_0809E8DC, .-func_0809E8DC

@ ------------------------------------------------------------
@ func_0809E908  @ ROM 0x09E908  (24 bytes, 12 ins)  [Stan: func_0809EED0 @ 0809EED0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E908
	.type func_0809E908, %function
func_0809E908:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #0x16]
	cmp	r0, #0xa
	bne	.L0809E916
	movs	r0, #0
	b	.L0809E91C
.L0809E916:
	adds	r0, #1
	strb	r0, [r1, #0x16]
	movs	r0, #1
.L0809E91C:
	pop	{r1}
	bx	r1
	.size func_0809E908, .-func_0809E908

@ ------------------------------------------------------------
@ func_0809E920  @ ROM 0x09E920  (3912 bytes, 1814 ins)  [Stan: func_0809EEE8 @ 0809EEE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809E920
	.type func_0809E920, %function
func_0809E920:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x3e8]
	add	sp, r4
	adds	r7, r0, #0
	ldrb	r1, [r7]
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7]
	ldrh	r1, [r7]
	ldr	r0, [pc, #0x3d8]
	ands	r0, r1
	strh	r0, [r7]
	ldr	r0, [r7]
	ldr	r1, [pc, #0x3d4]
	ands	r0, r1
	str	r0, [r7]
	ldrb	r1, [r7, #2]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7, #2]
	ldrh	r1, [r7, #2]
	ldr	r0, [pc, #0x3c8]
	ands	r0, r1
	strh	r0, [r7, #2]
	ldrb	r1, [r7, #3]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #0x1d
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r7, #3]
	adds	r0, r7, #4
	bl	func_0809E3F0
	adds	r1, r7, #0
	adds	r1, #0x2c
	movs	r0, #0
	strb	r0, [r1]
	adds	r2, r7, #0
	adds	r2, #0x2d
	ldrb	r1, [r2]
	subs	r0, #4
	ands	r0, r1
	movs	r1, #0x7d
	rsbs	r1, r1, #0
	ands	r0, r1
	strb	r0, [r2]
	adds	r0, r7, #0
	adds	r0, #0x30
	movs	r1, #0
	bl	func_080A11D8
	adds	r0, r7, #0
	adds	r0, #0x38
	movs	r1, #1
	bl	func_080A11D8
	adds	r0, r7, #0
	adds	r0, #0x40
	movs	r1, #2
	bl	func_080A11D8
	adds	r0, r7, #0
	adds	r0, #0x48
	movs	r1, #0
	bl	func_080A12C8
	adds	r0, r7, #0
	adds	r0, #0x50
	movs	r1, #1
	bl	func_080A12C8
	adds	r0, r7, #0
	adds	r0, #0x58
	movs	r1, #2
	bl	func_080A12C8
	adds	r0, r7, #0
	adds	r0, #0x60
	bl	func_080A13C4
	adds	r0, r7, #0
	adds	r0, #0x68
	bl	func_080A1424
	movs	r0, #0x70
	adds	r0, r0, r7
	mov	r8, r0
	add	r1, sp, #8
	ldrh	r2, [r1]
	ldr	r5, [pc, #0x340]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	movs	r0, #0
	mov	sl, r0
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	mov	r4, sp
	mov	r0, sp
	movs	r2, #6
	bl	func_080D314C
	mov	r1, sl
	strb	r1, [r4, #6]
	mov	r0, sp
	mov	r1, sp
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	mov	r1, sp
	bl	func_0809DD0C
	movs	r2, #0x84
	adds	r2, r2, r7
	mov	r8, r2
	add	r1, sp, #0x18
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x98
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x28
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x20
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DE90
	movs	r1, #0xb0
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x38
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x30
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xc4
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x48
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x40
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xd8
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x58
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x50
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809E6C8
	movs	r1, #0xf0
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x68
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x60
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x78
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x70
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x88
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x80
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x96
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x98
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	b	.L0809ED28
	.word	0xFFFFFD68
	.word	0xFFFFE03F
	.word	0xFFE01FFF
	.word	0xFFFFFE3F
	.word	0xFFFFFC00
.L0809ED28:
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x90
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0xa8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0xa0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0xb8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0xb0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DE90
	movs	r1, #0xb6
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0xc8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0xc0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xc0
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0xd8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0xd0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xca
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0xe8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0xe0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xd4
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0xf8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0xf0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xde
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x108
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x100
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x100
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xe8
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x118
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x110
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x110
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x128
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x120
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x120
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DE90
	movs	r1, #0xfe
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x138
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x130
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x130
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x148
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x140
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x140
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DE90
	movs	r1, #0x8a
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x158
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x150
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x150
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x8f
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x168
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x160
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x160
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x94
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x178
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x170
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x170
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	r8, r1
	add	r1, sp, #0x188
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x180
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r0, sl
	strb	r0, [r4, #6]
	add	r4, sp, #0x180
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, r8
	adds	r1, r4, #0
	bl	func_0809DE90
	movs	r1, #0x9f
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sb, r1
	add	r1, sp, #0x198
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	mov	r8, r0
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x190
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r1, sl
	strb	r1, [r4, #6]
	add	r4, sp, #0x190
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sb
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r2, #0xa4
	lsls	r2, r2, #2
	adds	r6, r7, r2
	add	r1, sp, #0x1a8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r0, [r1, #3]
	movs	r2, #3
	ands	r2, r0
	strb	r2, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x1a0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	mov	r1, sl
	strb	r1, [r4, #6]
	add	r4, sp, #0x1a0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0809E584
	movs	r2, #0xaa
	lsls	r2, r2, #2
	adds	r2, r2, r7
	mov	sl, r2
	add	r1, sp, #0x1b8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x1b0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x1b0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xaf
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x1c8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x1c0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x1c0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xb4
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x1d8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x1d0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x1d0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x1e8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x1e0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x1e0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809DE90
	movs	r1, #0xbf
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x1f8
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x1f0
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x1f0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x208
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	movs	r2, #0x8d
	lsls	r2, r2, #2
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	mov	r0, r8
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r0, [r1, #3]
	mov	r2, r8
	ands	r2, r0
	strb	r2, [r1, #3]
	ldrh	r0, [r1, #4]
	ands	r5, r0
	strh	r5, [r1, #4]
	add	r4, sp, #0x200
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x200
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E8C4
	movs	r1, #0xca
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x218
	movs	r2, #0x8d
	lsls	r2, r2, #2
	mov	r8, r2
	ldrh	r2, [r1]
	ldr	r5, [pc, #0x2f4]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x210
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x210
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809DD0C
	movs	r1, #0xcf
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x228
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x220
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x220
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	movs	r1, #0xd8
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x238
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x230
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x230
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	movs	r1, #0xe1
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x248
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x240
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x240
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	movs	r1, #0xea
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x258
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x250
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x250
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	movs	r1, #0xf3
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x268
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x260
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x260
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	movs	r1, #0xfc
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x278
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r2, [r1, #3]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #3]
	ldrh	r2, [r1, #4]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #4]
	add	r4, sp, #0x270
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r0, #0
	strb	r0, [r4, #6]
	add	r4, sp, #0x270
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	ldr	r1, [pc, #0x9c]
	adds	r1, r1, r7
	mov	sl, r1
	add	r1, sp, #0x288
	ldrh	r2, [r1]
	adds	r0, r5, #0
	ands	r0, r2
	mov	r2, r8
	orrs	r0, r2
	strh	r0, [r1]
	ldrb	r2, [r1, #1]
	movs	r0, #3
	ands	r0, r2
	strb	r0, [r1, #1]
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	strh	r0, [r1, #2]
	ldrb	r0, [r1, #3]
	movs	r2, #3
	ands	r2, r0
	strb	r2, [r1, #3]
	ldrh	r0, [r1, #4]
	ands	r5, r0
	strh	r5, [r1, #4]
	add	r4, sp, #0x280
	adds	r0, r4, #0
	movs	r2, #6
	bl	func_080D314C
	movs	r1, #0
	strb	r1, [r4, #6]
	add	r4, sp, #0x280
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #8
	bl	func_080D314C
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_0809E060
	movs	r0, #0x87
	lsls	r0, r0, #3
	adds	r2, r7, r0
	movs	r3, #6
	movs	r5, #0x10
	rsbs	r5, r5, #0
	movs	r4, #1
	rsbs	r4, r4, #0
.L0809F832:
	ldrb	r1, [r2]
	adds	r0, r5, #0
	ands	r0, r1
	strb	r0, [r2]
	adds	r2, #8
	subs	r3, #1
	cmp	r3, r4
	bne	.L0809F832
	movs	r1, #0x8e
	lsls	r1, r1, #3
	adds	r0, r7, r1
	movs	r1, #0
	str	r1, [r0]
	ldr	r2, [pc, #0x20]
	adds	r0, r7, r2
	strb	r1, [r0]
	adds	r0, r7, #0
	movs	r3, #0xa6
	lsls	r3, r3, #2
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x00000414
	.word	0x00000474
	.size func_0809E920, .-func_0809E920

@ ------------------------------------------------------------
@ func_0809F874  @ ROM 0x09F874  (52 bytes, 22 ins)  [Stan: func_0809FE3C @ 0809FE3C]
@   refs: 0x08103BFC, 0x08103D9C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809F874
	.type func_0809F874, %function
func_0809F874:
	push	{lr}
	movs	r2, #0
	cmp	r1, #0x2a
	bhi	.L0809F87E
	movs	r2, #1
.L0809F87E:
	cmp	r2, #0
	bne	.L0809F88C
	ldr	r0, [pc, #4]
	b	.L0809F8A4
	.word	0x3BFC0000
	.byte	0x10
	.byte	0x08
.L0809F88C:
	cmp	r1, #0
	beq	.L0809F89C
	cmp	r1, #0x23
	bne	.L0809F89C
	adds	r0, #4
	bl	func_0809E504
	b	.L0809F8A4
.L0809F89C:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #3
	adds	r1, r1, r0
	ldr	r0, [r1]
.L0809F8A4:
	pop	{r1}
	bx	r1
	.word	0x08103D9C
	.size func_0809F874, .-func_0809F874

@ ------------------------------------------------------------
@ func_0809F8AC  @ ROM 0x09F8AC  (440 bytes, 67 ins)  [Stan: func_0809FE74 @ 0809FE74]
@   refs: 0x0809F8F0, 0x08103D9C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809F8AC
	.type func_0809F8AC, %function
func_0809F8AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r3, r1, #0
	mov	r8, r2
	movs	r0, #0
	cmp	r3, #0x2a
	bhi	.L0809F8C6
	movs	r0, #1
.L0809F8C6:
	cmp	r0, #0
	bne	.L0809F8DC
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r6
	movs	r2, #0x3c
	movs	r1, #0x7d
	rsbs	r1, r1, #0
	ands	r0, r1
	orrs	r0, r2
	b	.L0809FA54
.L0809F8DC:
	cmp	r3, #0x23
	bls	.L0809F8E2
	b	.L0809FA1C
.L0809F8E2:
	lsls	r0, r3, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809F8F0
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809F980
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809F980
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809F980
	.word	0x0809FA1C
	.word	0x0809F980
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809F980
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809F980
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA1C
	.word	0x0809FA14
	.word	0x492300D8
	.word	0x1C061840
	.word	0x07817930
	.word	0x0EC00640
	.word	0x0F892703
	.word	0x42642404
	.word	0x430C402C
	.word	0x281D3801
	.word	0x211ED902
	.word	0xFEAFF030
	.word	0x468A211F
	.word	0x40104652
	.word	0x237D0080
	.word	0x4699425B
	.word	0x43034023
	.word	0x46401C1D
	.word	0x07917802
	.word	0x42810798
	.word	0x0651D120
	.word	0x31010EC9
	.word	0x0EC00658
	.word	0x42813001
	.word	0x7971D118
	.word	0x0F800788
	.word	0x0EC90649
	.word	0x24044038
	.word	0x466A4264
	.word	0x40147812
	.word	0x1E484304
	.word	0xD902281D
	.word	0xF030211E
	.word	0x4653FE84
	.word	0x00804018
	.word	0x400C4649
	.word	0x43051C25
	.word	0xE0211C28
	.word	0x08103D9C
	.word	0xF7FE1D20
	.word	0xE01BFD77
.L0809FA1C:
	lsls	r0, r3, #3
	ldr	r1, [pc, #0x44]
	adds	r0, r0, r1
	ldrb	r0, [r0, #4]
	lsls	r1, r0, #0x1e
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	lsrs	r1, r1, #0x1e
	movs	r4, #4
	rsbs	r4, r4, #0
	ands	r4, r7
	orrs	r4, r1
	subs	r1, r0, #1
	cmp	r1, #0x1d
	bls	.L0809FA44
	adds	r0, r1, #0
	movs	r1, #0x1e
	bl	func_080D0706
	adds	r1, r0, #0
.L0809FA44:
	movs	r0, #0x1f
	ands	r1, r0
	lsls	r1, r1, #2
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r4, r0
	orrs	r4, r1
	adds	r0, r4, #0
.L0809FA54:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x08103D9C
	.size func_0809F8AC, .-func_0809F8AC

@ ------------------------------------------------------------
@ func_0809FA68  @ ROM 0x09FA68  (452 bytes, 14 ins)  [Stan: func_080A0030 @ 080A0030]
@   refs: 0x0809FA80
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FA68
	.type func_0809FA68, %function
func_0809FA68:
	push	{lr}
	adds	r2, r0, #0
	subs	r0, r1, #1
	cmp	r0, #0x29
	bhi	.L0809FB28
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809FA80
	.word	0x0809FB34
	.word	0x0809FB3A
	.word	0x0809FB40
	.word	0x0809FB46
	.word	0x0809FB4C
	.word	0x0809FB52
	.word	0x0809FB58
	.word	0x0809FB5E
	.word	0x0809FB64
	.word	0x0809FB6A
	.word	0x0809FB70
	.word	0x0809FB76
	.word	0x0809FB7C
	.word	0x0809FB82
	.word	0x0809FB88
	.word	0x0809FB8E
	.word	0x0809FB94
	.word	0x0809FB9A
	.word	0x0809FBA0
	.word	0x0809FBA6
	.word	0x0809FBAC
	.word	0x0809FBB2
	.word	0x0809FBB8
	.word	0x0809FBBE
	.word	0x0809FBC4
	.word	0x0809FBCA
	.word	0x0809FBD0
	.word	0x0809FBD6
	.word	0x0809FBDC
	.word	0x0809FBE2
	.word	0x0809FBE8
	.word	0x0809FBEE
	.word	0x0809FBF4
	.word	0x0809FBFA
	.word	0x0809FB2C
	.word	0x0809FC00
	.word	0x0809FC06
	.word	0x0809FC0C
	.word	0x0809FC12
	.word	0x0809FC18
	.word	0x0809FC1E
	.word	0x0809FC24
.L0809FB28:
	movs	r0, #0
	b	.L0809FC28
	.word	0xF0001C10
	.word	0xE079F945
	.word	0x30701C10
	.word	0x1C10E076
	.word	0xE0733084
	.word	0x30981C10
	.word	0x1C10E070
	.word	0xE06D30B0
	.word	0x30C41C10
	.word	0x1C10E06A
	.word	0xE06730D8
	.word	0x30F01C10
	.word	0x2182E064
	.word	0xE0600049
	.word	0x0049218C
	.word	0x2196E05D
	.word	0xE05A0049
	.word	0x004921A0
	.word	0x21AAE057
	.word	0xE0540049
	.word	0x004921B6
	.word	0x21C0E051
	.word	0xE04E0049
	.word	0x004921CA
	.word	0x21D4E04B
	.word	0xE0480049
	.word	0x004921DE
	.word	0x21E8E045
	.word	0xE0420049
	.word	0x004921F2
	.word	0x21FEE03F
	.word	0xE03C0049
	.word	0x00892184
	.word	0x218AE039
	.word	0xE0360089
	.word	0x0089218F
	.word	0x2194E033
	.word	0xE0300089
	.word	0x00892199
	.word	0x219FE02D
	.word	0xE02A0089
	.word	0x008921A4
	.word	0x21AAE027
	.word	0xE0240089
	.word	0x008921AF
	.word	0x21B4E021
	.word	0xE01E0089
	.word	0x008921B9
	.word	0x21BFE01B
	.word	0xE0180089
	.word	0x008921C4
	.word	0x21CAE015
	.word	0xE0120089
	.word	0x008921CF
	.word	0x21D8E00F
	.word	0xE00C0089
	.word	0x008921E1
	.word	0x21EAE009
	.word	0xE0060089
	.word	0x008921F3
	.word	0x21FCE003
	.word	0xE0000089
	.word	0x18504901
.L0809FC28:
	pop	{r1}
	bx	r1
	.word	0x00000414
	.size func_0809FA68, .-func_0809FA68

@ ------------------------------------------------------------
@ func_0809FC30  @ ROM 0x09FC30  (184 bytes, 14 ins)  [Stan: func_080A01F8 @ 080A01F8]
@   refs: 0x0809FC48
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FC30
	.type func_0809FC30, %function
func_0809FC30:
	push	{lr}
	adds	r2, r0, #0
	subs	r0, r1, #3
	cmp	r0, #0x1c
	bhi	.L0809FCBC
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0809FC48
	.word	0x0809FCC0
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCC6
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCCC
	.word	0x0809FCBC
	.word	0x0809FCD2
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCD8
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCBC
	.word	0x0809FCDE
.L0809FCBC:
	movs	r0, #0
	b	.L0809FCE4
	.word	0x30981C10
	.word	0x21AAE00E
	.word	0xE00A0049
	.word	0x004921F2
	.word	0x2184E007
	.word	0xE0040089
	.word	0x00892199
	.word	0x21B9E001
	.word	0x18500089
.L0809FCE4:
	pop	{r1}
	bx	r1
	.word	0x1C02B500
	.word	0x38241C08
	.word	0xD8152806
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0809FD04
	.word	0x0809FD24
	.word	0x0809FD2A
	.word	0x0809FD30
	.word	0x0809FD36
	.word	0x0809FD3C
	.word	0x0809FD42
	.word	0x0809FD48
	.word	0xE0132000
	.word	0x008921CF
	.word	0x21D8E00F
	.word	0xE00C0089
	.word	0x008921E1
	.word	0x21EAE009
	.word	0xE0060089
	.word	0x008921F3
	.word	0x21FCE003
	.word	0xE0000089
	.word	0x18504901
	.word	0x4708BC02
	.word	0x00000414
	.size func_0809FC30, .-func_0809FC30

@ ------------------------------------------------------------
@ func_0809FD54  @ ROM 0x09FD54  (100 bytes, 14 ins)  [Stan: func_080A031C @ 080A031C]
@   refs: 0x0809FD6C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FD54
	.type func_0809FD54, %function
func_0809FD54:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #6
	bhi	.L0809FD88
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0809FD6C
	.word	0x0809FD8C
	.word	0x0809FD92
	.word	0x0809FD98
	.word	0x0809FD9E
	.word	0x0809FDA4
	.word	0x0809FDAA
	.word	0x0809FDB0
.L0809FD88:
	movs	r0, #0
	b	.L0809FDB4
	.word	0x008921CF
	.word	0x21D8E00F
	.word	0xE00C0089
	.word	0x008921E1
	.word	0x21EAE009
	.word	0xE0060089
	.word	0x008921F3
	.word	0x21FCE003
	.word	0xE0000089
	.word	0x18504901
.L0809FDB4:
	pop	{r1}
	bx	r1
	.word	0x00000414
	.size func_0809FD54, .-func_0809FD54

@ ------------------------------------------------------------
@ func_0809FDBC  @ ROM 0x09FDBC  (22 bytes, 11 ins)  [Stan: func_080A0384 @ 080A0384]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FDBC
	.type func_0809FDBC, %function
func_0809FDBC:
	push	{lr}
	adds	r1, r0, #0
	ldrb	r0, [r1, #3]
	lsls	r0, r0, #0x1e
	movs	r2, #0
	cmp	r0, #0
	bge	.L0809FDCC
	adds	r2, r1, #4
.L0809FDCC:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_0809FDBC, .-func_0809FDBC

@ ------------------------------------------------------------
@ func_0809FDD4  @ ROM 0x09FDD4  (8 bytes, 4 ins)  [Stan: func_080A039C @ 080A039C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FDD4
	.type func_0809FDD4, %function
func_0809FDD4:
	ldrb	r0, [r0, #3]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1d
	bx	lr
	.size func_0809FDD4, .-func_0809FDD4

@ ------------------------------------------------------------
@ func_0809FDDC  @ ROM 0x09FDDC  (20 bytes, 10 ins)  [Stan: func_080A03A4 @ 080A03A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FDDC
	.type func_0809FDDC, %function
func_0809FDDC:
	movs	r2, #7
	ands	r1, r2
	lsls	r1, r1, #2
	ldrb	r3, [r0, #3]
	movs	r2, #0x1d
	rsbs	r2, r2, #0
	ands	r2, r3
	orrs	r2, r1
	strb	r2, [r0, #3]
	bx	lr
	.size func_0809FDDC, .-func_0809FDDC

@ ------------------------------------------------------------
@ func_0809FDF0  @ ROM 0x09FDF0  (96 bytes, 45 ins)  [Stan: func_080A03B8 @ 080A03B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FDF0
	.type func_0809FDF0, %function
func_0809FDF0:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r0, r1, #0
	adds	r1, r2, #0
	bl	func_0809FA68
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L0809FE0C
	adds	r0, r6, #0
	bl	func_0809DD64
	b	.L0809FE46
.L0809FE0C:
	mov	r1, sp
	movs	r4, #2
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x3c]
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
	adds	r0, r6, #0
	movs	r2, #6
	bl	func_080D314C
	strb	r5, [r6, #6]
.L0809FE46:
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_0809FDF0, .-func_0809FDF0

@ ------------------------------------------------------------
@ func_0809FE54  @ ROM 0x09FE54  (116 bytes, 52 ins)  [Stan: func_080A041C @ 080A041C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FE54
	.type func_0809FE54, %function
func_0809FE54:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x98
	bl	func_0809DED4
	cmp	r0, #4
	bls	.L0809FE66
	movs	r0, #3
	b	.L0809FEC2
.L0809FE66:
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #4
	bls	.L0809FE78
	movs	r0, #0xc
	b	.L0809FEC2
.L0809FE78:
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #4
	bls	.L0809FE8A
	movs	r0, #0x13
	b	.L0809FEC2
.L0809FE8A:
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #4
	bls	.L0809FE9C
	movs	r0, #0x15
	b	.L0809FEC2
.L0809FE9C:
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #4
	bls	.L0809FEAE
	movs	r0, #0x19
	b	.L0809FEC2
.L0809FEAE:
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #4
	bhi	.L0809FEC0
	movs	r0, #0
	b	.L0809FEC2
.L0809FEC0:
	movs	r0, #0x1f
.L0809FEC2:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809FE54, .-func_0809FE54

@ ------------------------------------------------------------
@ func_0809FEC8  @ ROM 0x09FEC8  (116 bytes, 52 ins)  [Stan: func_080A0490 @ 080A0490]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FEC8
	.type func_0809FEC8, %function
func_0809FEC8:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x98
	bl	func_0809DED4
	cmp	r0, #5
	bls	.L0809FEDA
	movs	r0, #3
	b	.L0809FF36
.L0809FEDA:
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #5
	bls	.L0809FEEC
	movs	r0, #0xc
	b	.L0809FF36
.L0809FEEC:
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #5
	bls	.L0809FEFE
	movs	r0, #0x13
	b	.L0809FF36
.L0809FEFE:
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #5
	bls	.L0809FF10
	movs	r0, #0x15
	b	.L0809FF36
.L0809FF10:
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #5
	bls	.L0809FF22
	movs	r0, #0x19
	b	.L0809FF36
.L0809FF22:
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r0, r4, r1
	bl	func_0809DED4
	cmp	r0, #5
	bhi	.L0809FF34
	movs	r0, #0
	b	.L0809FF36
.L0809FF34:
	movs	r0, #0x1f
.L0809FF36:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0809FEC8, .-func_0809FEC8

@ ------------------------------------------------------------
@ func_0809FF3C  @ ROM 0x09FF3C  (18 bytes, 8 ins)  [Stan: func_080A0504 @ 080A0504]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FF3C
	.type func_0809FF3C, %function
func_0809FF3C:
	push	{lr}
	bl	func_0809FEC8
	adds	r1, r0, #0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	pop	{r1}
	bx	r1
	.size func_0809FF3C, .-func_0809FF3C

@ ------------------------------------------------------------
@ func_0809FF50  @ ROM 0x09FF50  (120 bytes, 30 ins)  [Stan: func_080A0518 @ 080A0518]
@   refs: 0x0809FF70
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FF50
	.type func_0809FF50, %function
func_0809FF50:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	movs	r5, #1
	movs	r4, #1
.L0809FF58:
	adds	r0, r4, #0
	subs	r0, #0x17
	cmp	r0, #0xc
	bhi	.L0809FFA4
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0809FF70
	.word	0x0809FFBA
	.word	0x0809FFA4
	.word	0x0809FFA4
	.word	0x0809FFBA
	.word	0x0809FFA4
	.word	0x0809FFA4
	.word	0x0809FFA4
	.word	0x0809FFBA
	.word	0x0809FFA4
	.word	0x0809FFBA
	.word	0x0809FFA4
	.word	0x0809FFA4
	.word	0x0809FFBA
.L0809FFA4:
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0809FA68
	cmp	r0, #0
	beq	.L0809FFBA
	bl	func_0809DD74
	cmp	r0, #0xf9
	bhi	.L0809FFBA
	movs	r5, #0
.L0809FFBA:
	adds	r4, #1
	cmp	r4, #0x2a
	bls	.L0809FF58
	adds	r0, r5, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x06807800
	.word	0x47700E80
	.word	0x04C08800
	.word	0x47700E40
	.word	0x02C06800
	.word	0x47700E00
	.size func_0809FF50, .-func_0809FF50

@ ------------------------------------------------------------
@ func_0809FFE0  @ ROM 0x09FFE0  (28 bytes, 14 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0809FFE0
	.type func_0809FFE0, %function
func_0809FFE0:
	push	{lr}
	cmp	r1, #1
	beq	.L0809FFF2
	cmp	r1, #1
	blo	.L0809FFEE
	cmp	r1, #2
	beq	.L0809FFF6
.L0809FFEE:
	adds	r0, #0x30
	b	.L0809FFF8
.L0809FFF2:
	adds	r0, #0x38
	b	.L0809FFF8
.L0809FFF6:
	adds	r0, #0x40
.L0809FFF8:
	pop	{r1}
	bx	r1
	.word	0x2901B500
	.word	0x2901D005
	.word	0x2902D301
	.word	0x3048D003
	.word	0x3050E002
	.word	0x3058E000
	.word	0x4708BC02
	.word	0x47703060
	.word	0x47703068
	.size func_0809FFE0, .-func_0809FFE0
