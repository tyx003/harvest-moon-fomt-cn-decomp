@ reconstruction of code_entities.s
@ functions: 185   rom range: 0x01FDF4 - 0x0321C0
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ func_0801FDF4   stan 0x08020060   ours 0x0801FDF4 (rom 0x01FDF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0801FDF4
	.type func_0801FDF4, %function
func_0801FDF4:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	sub_080D30C8
	movs	r1, #0
	ldrh	r4, [r4, #4]
	cmp	r0, r4
	bne	.L0801FE0C
	movs	r1, #1
.L0801FE0C:
	adds	r0, r1, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0801FDF4, .-func_0801FDF4

@ ============================================================
@ func_0801FE14   stan 0x08020080   ours 0x0801FE14 (rom 0x01FE14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0801FE14
	.type func_0801FE14, %function
func_0801FE14:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	movs	r4, #0
	movs	r5, #0
	cmp	r1, #0
	beq	.L0801FE4C
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r0, #0
	cmp	r0, #1
	beq	.L0801FE42
	cmp	r0, #1
	bgt	.L0801FE34
	cmp	r0, #0
	beq	.L0801FE3E
	b	.L0801FE4C
.L0801FE34:
	cmp	r2, #2
	beq	.L0801FE46
	cmp	r2, #3
	beq	.L0801FE4A
	b	.L0801FE4C
.L0801FE3E:
	adds	r5, r1, #0
	b	.L0801FE4C
.L0801FE42:
	rsbs	r5, r1, #0
	b	.L0801FE4C
.L0801FE46:
	rsbs	r4, r1, #0
	b	.L0801FE4C
.L0801FE4A:
	adds	r4, r1, #0
.L0801FE4C:
	str	r4, [r3, #0x18]
	str	r5, [r3, #0x1c]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0801FE14, .-func_0801FE14

@ ============================================================
@ func_0801FE58   stan 0x080200C4   ours 0x0801FE58 (rom 0x01FE58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0801FE58
	.type func_0801FE58, %function
func_0801FE58:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	mov	r8, r1
	adds	r6, r4, #0
	adds	r6, #0x30
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L0801FEBA
	adds	r0, r4, #0
	bl	func_0801FDF4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801FEBA
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	adds	r7, r6, #0
	mov	r0, r8
	lsls	r6, r0, #0x10
	cmp	r4, r5
	beq	.L0801FEAC
.L0801FE96:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0801FEA6
	ldr	r0, [r4]
	b	.L0801FEB0
.L0801FEA6:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0801FE96
.L0801FEAC:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0801FEB0:
	lsrs	r1, r6, #0x10
	bl	func_08008B74
	movs	r0, #1
	strb	r0, [r7]
.L0801FEBA:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0801FE58, .-func_0801FE58

@ ============================================================
@ func_0801FEC4   stan 0x08020130   ours 0x0801FEC4 (rom 0x01FEC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0801FEC4
	.type func_0801FEC4, %function
func_0801FEC4:
	push	{r4, lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L0801FEFA
	movs	r4, #0
	adds	r2, r0, #0
	adds	r2, #0x30
	movs	r1, #0
	ldrh	r0, [r2, #0xe]
	cmp	r0, #0
	beq	.L0801FEE4
	movs	r0, #0x10
	ldrsh	r1, [r2, r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r1, r0, #0x1f
.L0801FEE4:
	cmp	r1, #0
	beq	.L0801FEF4
	adds	r0, r2, #0
	bl	func_0805E5D8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0801FEF6
.L0801FEF4:
	movs	r4, #1
.L0801FEF6:
	adds	r0, r4, #0
	b	.L0801FEFC
.L0801FEFA:
	movs	r0, #1
.L0801FEFC:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0801FEC4, .-func_0801FEC4

@ ============================================================
@ func_0801FF04   stan 0x08020170   ours 0x0801FF04 (rom 0x01FF04)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0801FF04
	.type func_0801FF04, %function
func_0801FF04:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	ldr	r2, [r7, #8]
	ldr	r3, [r7, #0xc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r2
	mov	sl, r0
	ldr	r0, [r7, #0x1c]
	adds	r0, r0, r3
	mov	sb, r0
	cmp	r1, #0
	beq	.L0802001A
	adds	r4, r1, #0
	asrs	r2, r2, #0x10
	str	r2, [sp]
	asrs	r6, r3, #0x10
	asrs	r0, r0, #0x10
	subs	r5, r0, r6
	mov	r1, sl
	asrs	r0, r1, #0x10
	subs	r2, r0, r2
	mov	r8, r2
	cmp	r5, #0
	ble	.L0801FF70
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L0801FF50
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L0801FF52
.L0801FF50:
	adds	r0, r1, #0
.L0801FF52:
	cmp	r5, r0
	ble	.L0801FF70
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L0801FF68
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L0801FF6A
.L0801FF68:
	adds	r0, r1, #0
.L0801FF6A:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L0801FF70:
	cmp	r5, #0
	bge	.L0801FFA6
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FF86
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L0801FF88
.L0801FF86:
	adds	r0, r1, #0
.L0801FF88:
	cmp	r5, r0
	bge	.L0801FFA6
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FF9E
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L0801FFA0
.L0801FF9E:
	adds	r0, r1, #0
.L0801FFA0:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L0801FFA6:
	mov	r0, r8
	cmp	r0, #0
	bge	.L0801FFE0
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FFBE
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L0801FFC0
.L0801FFBE:
	adds	r0, r1, #0
.L0801FFC0:
	cmp	r8, r0
	bge	.L0801FFE0
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L0801FFD6
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L0801FFD8
.L0801FFD6:
	adds	r0, r1, #0
.L0801FFD8:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sl, r0
.L0801FFE0:
	mov	r0, r8
	cmp	r0, #0
	ble	.L0802001A
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L0801FFF8
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L0801FFFA
.L0801FFF8:
	adds	r0, r1, #0
.L0801FFFA:
	cmp	r8, r0
	ble	.L0802001A
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08020010
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L08020012
.L08020010:
	adds	r0, r1, #0
.L08020012:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sl, r0
.L0802001A:
	mov	r0, sl
	str	r0, [r7, #8]
	mov	r1, sb
	str	r1, [r7, #0xc]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0801FF04, .-func_0801FF04

@ ============================================================
@ func_08020034   stan 0x080202A0   ours 0x08020034 (rom 0x020034)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08020034
	.type func_08020034, %function
func_08020034:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	adds	r1, r3, #0
	subs	r1, #9
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #5
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.word	0x00004770
	.word	0x00004770
	.word	0x47702000
	.word	0x47702000
	.word	0x47702000
	.word	0x47702000
	.word	0x47702000
	.word	0x47702000
	.word	0x47702000
	.word	0x47702000
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.word	0x47702005
	.word	0x47702005
	.word	0x00004770
	.word	0x00004770
	.word	0x00004770
	.size func_08020034, .-func_08020034

@ ============================================================
@ func_080200A4   stan 0x08020310   ours 0x080200A4 (rom 0x0200A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080200A4
	.type func_080200A4, %function
func_080200A4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r4, r2, #0
	adds	r5, r3, #0
	add	r0, sp, #4
	adds	r1, r4, #0
	bl	sub_0809AB4C
	movs	r3, #0xd0
	lsls	r3, r3, #2
	adds	r0, r6, #0
	adds	r1, r7, #0
	add	r2, sp, #4
	bl	sub_0801FDCC
	ldr	r0, [pc, #0x44]
	str	r0, [r6, #0x14]
	str	r4, [r6, #0x34]
	str	r5, [r6, #0x38]
	adds	r1, r6, #0
	adds	r1, #0x40
	movs	r0, #0
	strb	r0, [r1]
	ldr	r0, [r4, #0x20]
	cmp	r0, #5
	bne	.L08020118
	ldr	r0, [r7]
	ldr	r2, [r0, #0x40]
	adds	r0, r7, #0
	movs	r1, #0x4b
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08020118
	ldrh	r0, [r4, #4]
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L08020110
	ldr	r1, [r6, #8]
	ldr	r2, [r6, #0xc]
	ldrh	r3, [r6, #0x22]
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_08038108
	b	.L08020118
	.word	0x080E5908
.L08020110:
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_080201A4
.L08020118:
	adds	r0, r6, #0
	bl	func_08020FF8
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08020F78
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080200A4, .-func_080200A4

@ ============================================================
@ sub_08020138   no stan match   ours 0x08020138 (rom 0x020138)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08020138
	.type sub_08020138, %function
sub_08020138:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x58]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802015E
	movs	r1, #0x3c
	ldrsh	r0, [r5, r1]
	lsls	r0, r0, #0x10
	str	r0, [r5, #8]
	movs	r1, #0x3e
	ldrsh	r0, [r5, r1]
	lsls	r0, r0, #0x10
	str	r0, [r5, #0xc]
.L0802015E:
	ldr	r4, [r5, #0x34]
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_08031F04
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_0809AB5C
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08020186
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08020186:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08020194
	adds	r0, r5, #0
	bl	sub_08000608
.L08020194:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E5908
	.word	0x080E5690
	.size sub_08020138, .-sub_08020138

@ ============================================================
@ func_080201A4   stan 0x08020410   ours 0x080201A4 (rom 0x0201A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080201A4
	.type func_080201A4, %function
func_080201A4:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #0x34]
	ldr	r0, [r0, #0x20]
	cmp	r0, #5
	bne	.L080201BA
	adds	r0, r4, #0
	bl	func_08021054
.L080201BA:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	ldr	r2, [pc, #0x2c]
	ldr	r0, [sp]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [pc, #0x28]
	ands	r0, r1
	str	r0, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B580
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08020F78
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.size func_080201A4, .-func_080201A4

@ ============================================================
@ func_080201F4   stan 0x08020460   ours 0x080201F4 (rom 0x0201F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080201F4
	.type func_080201F4, %function
func_080201F4:
	push	{lr}
	movs	r1, #0
	ldr	r0, [r0, #0x34]
	ldr	r0, [r0, #0x20]
	cmp	r0, #5
	bne	.L08020202
	movs	r1, #1
.L08020202:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x1C04B510
	.word	0xF828F000
	.word	0x31301C21
	.word	0x70082000
	.word	0x28008CA0
	.word	0x3801D001
	.word	0x8CE0E000
	.word	0x692284A0
	.word	0xD0042A00
	.word	0x68C16850
	.word	0xF0B21C10
	.word	0xBC10FF49
	.word	0x4700BC01
	.word	0x1C04B530
	.word	0xF0111C0D
	.word	0x0600FF5F
	.word	0xD0022800
	.word	0xF0001C20
	.word	0x1C20F807
	.word	0xF0111C29
	.word	0xBC30FFB3
	.word	0x4700BC01
	.size func_080201F4, .-func_080201F4

@ ============================================================
@ func_08020260   stan 0x080204CC   ours 0x08020260 (rom 0x020260)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08020260
	.type func_08020260, %function
func_08020260:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xfc
	adds	r6, r0, #0
	ldr	r0, [r6]
	str	r0, [sp, #0xd8]
	ldr	r1, [r6, #0x34]
	mov	sl, r1
	mov	r0, sl
	bl	sub_0809B56C
	adds	r5, r0, #0
	ldrh	r2, [r6, #4]
	str	r2, [sp, #0xdc]
	ldr	r3, [sp, #0xd8]
	ldr	r1, [r3]
	add	r0, sp, #8
	ldr	r3, [r1, #0x34]
	ldr	r1, [sp, #0xd8]
	bl	sub_080D30D0
	ldr	r1, [r6, #0x14]
	add	r4, sp, #0x7c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	movs	r1, #0
	movs	r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0xdc]
	cmp	r4, #8
	bgt	.L080202AC
	movs	r0, #1
.L080202AC:
	cmp	r0, #0
	beq	.L080202B6
	cmp	r5, #1
	bne	.L080202B6
	movs	r1, #1
.L080202B6:
	adds	r2, r1, #0
	cmp	r2, #0
	beq	.L080202D0
	mov	r7, r8
	movs	r1, #4
	ldrsh	r0, [r7, r1]
	add	r1, sp, #0x7c
	movs	r3, #0
	ldrsh	r1, [r1, r3]
	subs	r0, r0, r1
	adds	r0, #0x10
	str	r0, [sp, #0xe0]
	b	.L080202D4
.L080202D0:
	movs	r4, #0
	str	r4, [sp, #0xe0]
.L080202D4:
	cmp	r2, #0
	beq	.L080202EA
	mov	r7, r8
	movs	r1, #6
	ldrsh	r0, [r7, r1]
	movs	r2, #2
	ldrsh	r1, [r7, r2]
	subs	r0, r0, r1
	adds	r0, #0x10
	str	r0, [sp, #0xe4]
	b	.L080202EE
.L080202EA:
	movs	r3, #0
	str	r3, [sp, #0xe4]
.L080202EE:
	add	r4, sp, #0x14
	movs	r7, #0x21
	str	r7, [sp, #0x14]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	str	r7, [r4, #0xc]
	add	r1, sp, #0x28
	add	r0, sp, #8
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [sp, #0x7c]
	ldr	r1, [sp, #0x80]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	movs	r0, #0x20
	str	r0, [r4, #0x28]
	ldr	r1, [sp, #0xe0]
	str	r1, [sp, #0x40]
	ldr	r2, [sp, #0xe4]
	str	r2, [sp, #0x44]
	ldr	r3, [sp, #0xd8]
	ldr	r0, [r3]
	ldr	r2, [r0, #0x40]
	adds	r0, r3, #0
	movs	r1, #0
	bl	sub_080D30CC
	mov	sb, r0
	ldr	r7, [sp, #0xd8]
	ldr	r0, [r7]
	ldr	r2, [r0, #0x40]
	adds	r0, r7, #0
	movs	r1, #0x4a
	bl	sub_080D30CC
	adds	r7, r0, #0
	movs	r0, #0
	str	r0, [sp, #0xe8]
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrb	r1, [r0]
	str	r0, [sp, #0xf8]
	cmp	r1, #0
	bne	.L0802034C
	b	.L08020482
.L0802034C:
	movs	r1, #0
	ldrh	r0, [r6, #0x24]
	cmp	r0, #0
	bne	.L08020356
	movs	r1, #1
.L08020356:
	cmp	r1, #0
	bne	.L0802035C
	b	.L08020482
.L0802035C:
	add	r1, sp, #0xe8
	ldrb	r2, [r1]
	ldr	r1, [sp, #0xf8]
	strb	r2, [r1]
	movs	r2, #0x3c
	ldrsh	r0, [r6, r2]
	lsls	r0, r0, #0x10
	str	r0, [r6, #8]
	movs	r3, #0x3e
	ldrsh	r0, [r6, r3]
	lsls	r0, r0, #0x10
	str	r0, [r6, #0xc]
	ldr	r1, [r6, #0x14]
	add	r4, sp, #0x84
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	ldr	r0, [r4]
	ldr	r1, [r4, #4]
	str	r0, [sp, #0x7c]
	str	r1, [sp, #0x80]
	mov	r4, r8
	movs	r0, #4
	ldrsh	r5, [r4, r0]
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	subs	r5, r5, r0
	adds	r5, #0x10
	mov	ip, r5
	movs	r2, #6
	ldrsh	r4, [r4, r2]
	mov	r3, r8
	movs	r5, #2
	ldrsh	r0, [r3, r5]
	subs	r4, r4, r0
	adds	r4, #0x10
	mov	r8, r4
	add	r1, sp, #0x48
	movs	r0, #0x21
	str	r0, [sp, #0x48]
	movs	r2, #0x21
	rsbs	r2, r2, #0
	str	r2, [r1, #4]
	str	r2, [r1, #8]
	str	r0, [r1, #0xc]
	add	r2, sp, #0x5c
	add	r0, sp, #8
	ldm	r0!, {r3, r4, r5}
	stm	r2!, {r3, r4, r5}
	ldr	r2, [sp, #0x7c]
	ldr	r3, [sp, #0x80]
	str	r2, [sp, #0x68]
	str	r3, [sp, #0x6c]
	movs	r0, #0x20
	str	r0, [r1, #0x28]
	mov	r2, ip
	str	r2, [sp, #0x74]
	mov	r3, r8
	str	r3, [sp, #0x78]
	add	r0, sp, #0x14
	movs	r2, #0x34
	bl	memcpy
	mov	r4, sb
	cmp	r4, #0
	beq	.L08020404
	ldrh	r0, [r4, #4]
	ldr	r5, [sp, #0xdc]
	cmp	r0, r5
	bne	.L08020404
	ldr	r1, [r4, #0x14]
	add	r4, sp, #0x8c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	mov	r1, sb
	bl	sub_080D30CC
	add	r0, sp, #0x14
	adds	r1, r4, #0
	movs	r2, #1
	bl	func_080AB4C8
.L08020404:
	cmp	r7, #0
	beq	.L08020428
	ldrh	r0, [r7, #4]
	ldr	r1, [sp, #0xdc]
	cmp	r0, r1
	bne	.L08020428
	ldr	r1, [r7, #0x14]
	add	r4, sp, #0x94
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	add	r0, sp, #0x14
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L08020428:
	adds	r0, r6, #0
	bl	func_08020FF8
	adds	r1, r0, #0
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r2, [r4]
	adds	r0, r6, #0
	bl	func_08020F78
	mov	r2, sl
	ldr	r0, [r2, #0x20]
	cmp	r0, #5
	beq	.L08020448
	bl	sub_08020E34
.L08020448:
	ldr	r3, [sp, #0xe8]
	cmp	r3, #0
	bne	.L08020466
	ldr	r5, [sp, #0xd8]
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0x4b
	bl	sub_080D30CC
	str	r0, [sp, #0xe8]
	cmp	r0, #0
	bne	.L08020466
	bl	sub_08020E34
.L08020466:
	ldr	r7, [sp, #0xe8]
	ldrh	r0, [r7, #4]
	ldr	r1, [sp, #0xdc]
	cmp	r0, r1
	beq	.L08020474
	bl	sub_08020E34
.L08020474:
	ldrh	r1, [r6, #0x22]
	ldrb	r2, [r4]
	adds	r0, r7, #0
	bl	func_0803812C
	bl	sub_08020E34
.L08020482:
	mov	r2, sb
	cmp	r2, #0
	beq	.L080204A8
	ldrh	r0, [r2, #4]
	ldr	r3, [sp, #0xdc]
	cmp	r0, r3
	bne	.L080204A8
	ldr	r1, [r2, #0x14]
	add	r4, sp, #0x9c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	mov	r1, sb
	bl	sub_080D30CC
	add	r0, sp, #0x14
	adds	r1, r4, #0
	movs	r2, #1
	bl	func_080AB4C8
.L080204A8:
	cmp	r7, #0
	beq	.L080204CC
	ldrh	r0, [r7, #4]
	ldr	r4, [sp, #0xdc]
	cmp	r0, r4
	bne	.L080204CC
	ldr	r1, [r7, #0x14]
	add	r4, sp, #0xa4
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	add	r0, sp, #0x14
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080204CC:
	ldr	r7, [sp, #0xf8]
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L080204D6
	b	.L0802062E
.L080204D6:
	cmp	r5, #1
	beq	.L080204DC
	b	.L0802062E
.L080204DC:
	movs	r1, #0xa
	ldrsh	r0, [r6, r1]
	str	r0, [sp, #0xec]
	movs	r3, #0xe
	ldrsh	r2, [r6, r3]
	str	r2, [sp, #0xf0]
	ldr	r4, [r6, #0x18]
	mov	r8, r4
	ldr	r7, [r6, #0x1c]
	adds	r4, r0, #0
	adds	r5, r2, #0
	cmp	r7, #0
	ble	.L08020528
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x3c]
	cmp	r1, r0
	ble	.L08020508
	add	r0, sp, #0x14
	bl	func_080AB294
	ldr	r0, [sp, #0x14]
	b	.L0802050A
.L08020508:
	adds	r0, r1, #0
.L0802050A:
	cmp	r0, #0
	bne	.L08020528
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x3c]
	cmp	r1, r0
	ble	.L0802051C
	add	r0, sp, #0x14
	bl	func_080AB294
.L0802051C:
	add	r1, sp, #0x24
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L08020528
	ldr	r2, [sp, #0xe4]
	adds	r5, r5, r2
.L08020528:
	cmp	r7, #0
	bge	.L08020560
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x3c]
	cmn	r1, r0
	bge	.L0802053E
	add	r0, sp, #0x14
	bl	func_080AB308
	ldr	r0, [sp, #0x18]
	b	.L08020540
.L0802053E:
	adds	r0, r1, #0
.L08020540:
	cmp	r0, #0
	bne	.L08020560
	ldr	r1, [sp, #0x3c]
	ldr	r0, [sp, #0x18]
	cmn	r0, r1
	bge	.L08020552
	add	r0, sp, #0x14
	bl	func_080AB308
.L08020552:
	movs	r3, #0x25
	add	r3, sp, r3
	ldrb	r0, [r3]
	cmp	r0, #0
	beq	.L08020560
	ldr	r7, [sp, #0xe4]
	subs	r5, r5, r7
.L08020560:
	mov	r0, r8
	cmp	r0, #0
	bge	.L0802059A
	ldr	r1, [sp, #0x1c]
	ldr	r0, [sp, #0x3c]
	cmn	r1, r0
	bge	.L08020578
	add	r0, sp, #0x14
	bl	func_080AB380
	ldr	r0, [sp, #0x1c]
	b	.L0802057A
.L08020578:
	adds	r0, r1, #0
.L0802057A:
	cmp	r0, #0
	bne	.L0802059A
	ldr	r1, [sp, #0x3c]
	ldr	r0, [sp, #0x1c]
	cmn	r0, r1
	bge	.L0802058C
	add	r0, sp, #0x14
	bl	func_080AB380
.L0802058C:
	movs	r1, #0x26
	add	r1, sp, r1
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0802059A
	ldr	r2, [sp, #0xe0]
	subs	r4, r4, r2
.L0802059A:
	mov	r3, r8
	cmp	r3, #0
	ble	.L080205D4
	ldr	r1, [sp, #0x20]
	ldr	r0, [sp, #0x3c]
	cmp	r1, r0
	ble	.L080205B2
	add	r0, sp, #0x14
	bl	func_080AB3FC
	ldr	r0, [sp, #0x20]
	b	.L080205B4
.L080205B2:
	adds	r0, r1, #0
.L080205B4:
	cmp	r0, #0
	bne	.L080205D4
	ldr	r1, [sp, #0x20]
	ldr	r0, [sp, #0x3c]
	cmp	r1, r0
	ble	.L080205C6
	add	r0, sp, #0x14
	bl	func_080AB3FC
.L080205C6:
	movs	r7, #0x27
	add	r7, sp, r7
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L080205D4
	ldr	r0, [sp, #0xe0]
	adds	r4, r4, r0
.L080205D4:
	ldr	r1, [sp, #0xec]
	cmp	r4, r1
	bne	.L080205E0
	ldr	r2, [sp, #0xf0]
	cmp	r5, r2
	beq	.L0802062E
.L080205E0:
	strh	r4, [r6, #0x3c]
	strh	r5, [r6, #0x3e]
	movs	r0, #1
	ldr	r3, [sp, #0xf8]
	strb	r0, [r3]
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r2, [r4]
	adds	r0, r6, #0
	movs	r1, #0xc
	bl	func_08020F78
	mov	r5, sl
	ldr	r0, [r5, #0x20]
	cmp	r0, #5
	bne	.L0802062E
	ldr	r7, [sp, #0xe8]
	cmp	r7, #0
	bne	.L0802061A
	ldr	r1, [sp, #0xd8]
	ldr	r0, [r1]
	ldr	r2, [r0, #0x40]
	adds	r0, r1, #0
	movs	r1, #0x4b
	bl	sub_080D30CC
	str	r0, [sp, #0xe8]
	cmp	r0, #0
	beq	.L0802062E
.L0802061A:
	ldr	r2, [sp, #0xe8]
	ldrh	r0, [r2, #4]
	ldr	r3, [sp, #0xdc]
	cmp	r0, r3
	bne	.L0802062E
	ldrh	r1, [r6, #0x22]
	ldrb	r2, [r4]
	ldr	r0, [sp, #0xe8]
	bl	func_0803812C
.L0802062E:
	mov	r4, sl
	ldr	r0, [r4, #0x20]
	cmp	r0, #6
	bls	.L0802063A
	bl	sub_08020E34
.L0802063A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08020648
	.word	0x08020664
	.word	0x080207E8
	.word	0x080208CC
	.word	0x080209A8
	.word	0x08020ACC
	.word	0x08020B78
	.word	0x08020CA0
	.word	0x44552524
	.word	0x465746A9
	.word	0x2C008CBC
	.word	0x69B5D044
	.word	0x200069F7
	.word	0x2D004680
	.word	0x9907DA0B
	.word	0x42C1980F
	.word	0xA805DA03
	.word	0xFE7AF08A
	.word	0x20109907
	.word	0x42814240
	.word	0x2D00DC29
	.word	0x9908DD0B
	.word	0x4281980F
	.word	0xA805DD04
	.word	0xFEAAF08A
	.word	0xE0009808
	.word	0x280F1C08
	.word	0x2F00DD1B
	.word	0x9906DA0B
	.word	0x42C1980F
	.word	0xA805DA03
	.word	0xFE22F08A
	.word	0x20109906
	.word	0x42814240
	.word	0x2F00DC0D
	.word	0x9905DD0D
	.word	0x4281980F
	.word	0xA805DD04
	.word	0xFDDAF08A
	.word	0xE0009805
	.word	0x280F1C08
	.word	0x2101DC01
	.word	0x46424688
	.word	0xD0012A00
	.word	0xE0712400
	.word	0xE06F3C01
	.word	0x78189B3E
	.word	0xD16B2800
	.word	0xF7FF1C30
	.word	0x0600FBDD
	.word	0xD0652800
	.word	0xF07A4650
	.word	0x2801FF2B
	.word	0x9C36D120
	.word	0x6C026820
	.word	0x212D1C20
	.word	0xFCD2F0B2
	.word	0xD0172800
	.word	0x9D378880
	.word	0xD11342A8
	.word	0x21A91C30
	.word	0xFB8EF7FF
	.word	0xA92B4A05
	.word	0x40106808
	.word	0x40104A04
	.word	0x46506008
	.word	0xFF42F07A
	.word	0x0000E30B
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x68389F36
	.word	0x004921A2
	.word	0x68011840
	.word	0xF0B21C38
	.word	0x7A80FCAD
	.word	0x0EC006C0
	.word	0x38062400
	.word	0xD900280E
	.word	0x46502401
	.word	0xFEF4F07A
	.word	0x434C2168
	.word	0x43482134
	.word	0x18404915
	.word	0x1C201824
	.word	0xF08A210D
	.word	0x1C07FD65
	.word	0x182400B8
	.word	0x78A0253C
	.word	0xF08A4368
	.word	0x7861FD0B
	.word	0x180C4369
	.word	0x30201C30
	.word	0x20047805
	.word	0xFD02F08A
	.word	0x29001C01
	.word	0x2903D005
	.word	0x1C28D003
	.word	0xFD08F08A
	.word	0x464A1C05
	.word	0x1C307097
	.word	0x1C2A1C39
	.word	0xFBCEF000
	.word	0x801C464B
	.word	0x0000E328
	.word	0x080F0098
	.word	0x34244654
	.word	0x8CBD4657
	.word	0xD0002D00
	.word	0x88623D01
	.word	0xD0002A00
	.word	0x993E3A01
	.word	0x28007808
	.word	0x4653D003
	.word	0x8062849D
	.word	0x2D00E312
	.word	0x464FD04D
	.word	0xD04A2F00
	.word	0x993788B8
	.word	0xD1464288
	.word	0x5FF3270A
	.word	0x5E31200E
	.word	0x200A464F
	.word	0x46B85E3F
	.word	0x200E464F
	.word	0x46B95E3F
	.word	0x1AF84647
	.word	0xDA002800
	.word	0x280F4240
	.word	0x464FDC06
	.word	0x28001A78
	.word	0x4240DA00
	.word	0xDD2C280F
	.word	0xD00F2A00
	.word	0x5FE02704
	.word	0x28001AC0
	.word	0x4240DA00
	.word	0xDC1F280F
	.word	0x5FE02706
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC17280F
	.word	0x30201C30
	.word	0xAA057800
	.word	0x90019200
	.word	0x46421C18
	.word	0xF08A464B
	.word	0x1C02FEF5
	.word	0x21021C30
	.word	0xFB70F000
	.word	0xF08A201E
	.word	0x1C42FC91
	.word	0x80A34643
	.word	0x80E7464F
	.word	0x80628025
	.word	0x4A05E2C2
	.word	0x6808A92C
	.word	0x22B44010
	.word	0x4A034310
	.word	0x60084010
	.word	0x0000E250
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x37244657
	.word	0x8C804650
	.word	0x28004680
	.word	0x2101D002
	.word	0x44884249
	.word	0x6A514652
	.word	0x0E450248
	.word	0xD0002D00
	.word	0x78FC3D01
	.word	0xD0002C00
	.word	0x9B3E3C01
	.word	0x28007818
	.word	0x4641D003
	.word	0x84814650
	.word	0x4642E034
	.word	0xD03B2A00
	.word	0x28000208
	.word	0x9B36DA08
	.word	0x6C026818
	.word	0x212D1C18
	.word	0xFBD6F0B2
	.word	0xE0001C03
	.word	0x2B00464B
	.word	0x8898D02C
	.word	0x42889937
	.word	0x2C00D128
	.word	0x220AD11A
	.word	0x240E5EB0
	.word	0x240A5F31
	.word	0x240E5F1A
	.word	0x1C345F1B
	.word	0x78243420
	.word	0xAC0546A1
	.word	0x464C9400
	.word	0xF08A9401
	.word	0x1C02FF9B
	.word	0x21021C30
	.word	0xFB0AF000
	.word	0xF08A201E
	.word	0x1C44FC2B
	.word	0x80384640
	.word	0x4005207F
	.word	0x208078B9
	.word	0x40084240
	.word	0x70B84328
	.word	0xE25770FC
	.word	0xF0111C30
	.word	0x4A05FBE9
	.word	0x6808A92D
	.word	0x22B44010
	.word	0x4A034310
	.word	0x60084010
	.word	0x0000E1E2
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x35244655
	.word	0x8C8F4651
	.word	0xD0002F00
	.word	0x886C3F01
	.word	0xD0002C00
	.word	0x9A3E3C01
	.word	0x28007810
	.word	0x4653D003
	.word	0x806C849F
	.word	0x2F00E232
	.word	0x9936D06D
	.word	0x6C026808
	.word	0x214B1C08
	.word	0xFB76F0B2
	.word	0x2800903A
	.word	0x8880D05A
	.word	0x42909A37
	.word	0x230AD156
	.word	0x200E5EF2
	.word	0x9B3A5E31
	.word	0x5E1B200A
	.word	0x9B3A4699
	.word	0x5E1B200E
	.word	0x464B4698
	.word	0x28001A98
	.word	0x4240DA00
	.word	0xDC062807
	.word	0x1A584643
	.word	0xDA002800
	.word	0x28074240
	.word	0x2C00DD2A
	.word	0x2304D00F
	.word	0x1A805EE8
	.word	0xDA002800
	.word	0x28074240
	.word	0x2306DC34
	.word	0x1A405EE8
	.word	0xDA002800
	.word	0x28074240
	.word	0x1C30DC2C
	.word	0x78003020
	.word	0x9400AC05
	.word	0x1C109001
	.word	0x4643464A
	.word	0xFE0EF08A
	.word	0x1C301C02
	.word	0xF0002102
	.word	0x201EFA89
	.word	0xFBAAF08A
	.word	0x46481C44
	.word	0x464180A8
	.word	0xE01380E9
	.word	0xF08A2078
	.word	0x0400FBA1
	.word	0x4B050C00
	.word	0x680AA92E
	.word	0x4302401A
	.word	0x4650600A
	.word	0xFD92F07A
	.word	0x0000E169
	.word	0xFFFF0000
	.word	0xD0022C00
	.word	0x806C802F
	.word	0x1C30E1C6
	.word	0xF7FF21AA
	.word	0x4A05F9D5
	.word	0x6808A92F
	.word	0x22B44010
	.word	0x4A034310
	.word	0x60084010
	.word	0x0000E150
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x68109A36
	.word	0x98366C02
	.word	0xF0B2214B
	.word	0x903AFAF9
	.word	0x8C994653
	.word	0xD0002900
	.word	0x9C3A3901
	.word	0xD0332C00
	.word	0x9D3788A0
	.word	0xD12F42A8
	.word	0xD12A2900
	.word	0x21A91C30
	.word	0xF9ACF7FF
	.word	0xF07A4650
	.word	0x1C01F8AD
	.word	0x1A400108
	.word	0x21FB0180
	.word	0xFDBFF0AF
	.word	0x007F27F0
	.word	0x040019C0
	.word	0x0C00A930
	.word	0x6B706008
	.word	0xFD4EF07A
	.word	0xF0001C30
	.word	0x1C01FA65
	.word	0x34201C34
	.word	0x1C307822
	.word	0xFA1EF000
	.word	0x68F268B1
	.word	0x78208C73
	.word	0x983A9000
	.word	0xFADEF017
	.word	0x4650E172
	.word	0xE16F8481
	.word	0x21AA1C30
	.word	0xF97EF7FF
	.word	0xA9324A04
	.word	0x40106808
	.word	0x431022B4
	.word	0x40104A02
	.word	0xE0F96008
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x35244655
	.word	0x68089936
	.word	0x1C086C02
	.word	0xF0B2214B
	.word	0x903AFAA1
	.word	0x8C974652
	.word	0xD0002F00
	.word	0x886A3F01
	.word	0xD0002A00
	.word	0x9B3E3A01
	.word	0x28007818
	.word	0x4654D003
	.word	0x806A84A7
	.word	0x983AE142
	.word	0xD05B2800
	.word	0x99378880
	.word	0xD1574288
	.word	0xD05E2F00
	.word	0x2B00464B
	.word	0x8898D05B
	.word	0xD1584288
	.word	0x5F33240A
	.word	0x5E31200E
	.word	0x200A464C
	.word	0x943D5E24
	.word	0x200E464C
	.word	0x46A05E24
	.word	0x1AE09C3D
	.word	0xDA002800
	.word	0x280F4240
	.word	0x4644DC06
	.word	0x28001A60
	.word	0x4240DA00
	.word	0xDD30280F
	.word	0xD00F2A00
	.word	0x5F282404
	.word	0x28001AC0
	.word	0x4240DA00
	.word	0xDC2D280F
	.word	0x5F282406
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC25280F
	.word	0x34201C34
	.word	0xAA057820
	.word	0x90019200
	.word	0x9A3D1C18
	.word	0xF08A4643
	.word	0x1C02FD1F
	.word	0x21021C30
	.word	0xF99AF000
	.word	0x78228C71
	.word	0xF017983A
	.word	0x201EFA6F
	.word	0xFAB6F08A
	.word	0xAB3D1C42
	.word	0x80AB881B
	.word	0x80EC4644
	.word	0x1C30E006
	.word	0xF7FF21A9
	.word	0xE008F8F7
	.word	0xD0022A00
	.word	0x806A802F
	.word	0x1C30E0DE
	.word	0xF7FF21AA
	.word	0x1C30F8ED
	.word	0xF9E8F000
	.word	0xA9334A04
	.word	0x40106808
	.word	0x431022B4
	.word	0x40104A02
	.word	0xE0656008
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x44552524
	.word	0x46C146A8
	.word	0x8CBC4657
	.word	0xD0002C00
	.word	0x993E3C01
	.word	0x28007808
	.word	0x4652D002
	.word	0xE0B98494
	.word	0x68189B36
	.word	0x1C186C02
	.word	0xF0B2212D
	.word	0x1C05F9FF
	.word	0xD1002D00
	.word	0x88A8E098
	.word	0x42B89F37
	.word	0xE093D000
	.word	0x5E70210A
	.word	0x220E4684
	.word	0x230A5EB1
	.word	0x270E5EEA
	.word	0x46475FEB
	.word	0x280078B8
	.word	0x2C00D050
	.word	0x4664D14B
	.word	0x28001B10
	.word	0x4240DA00
	.word	0xDC13280F
	.word	0x29001A59
	.word	0x4249DA00
	.word	0xDC0D290F
	.word	0x6C416968
	.word	0xF0B21C28
	.word	0x0600F9D3
	.word	0xD0052800
	.word	0x30806968
	.word	0x1C286801
	.word	0xF9CAF0B2
	.word	0xF08A20FB
	.word	0x1C04FA43
	.word	0xF07A4650
	.word	0x21FBF835
	.word	0x428C1A09
	.word	0x20B4D21E
	.word	0xFA38F08A
	.word	0x0C000400
	.word	0xA9344B0A
	.word	0x401A680A
	.word	0x48094302
	.word	0x600A4002
	.word	0xF07A4650
	.word	0x1C30FC0B
	.word	0xF944F000
	.word	0x1C301C01
	.word	0x78023020
	.word	0xF0001C30
	.word	0xE059F8FD
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x464D2000
	.word	0x201E70A8
	.word	0xFA16F08A
	.word	0x464F1C44
	.word	0xE04B803C
	.word	0x1B504665
	.word	0xDA002800
	.word	0x280F4240
	.word	0x1A58DC05
	.word	0xDA002800
	.word	0x280F4240
	.word	0x2C00DD16
	.word	0x1C30D111
	.word	0x78003020
	.word	0x9700AF05
	.word	0x46609001
	.word	0xFC56F08A
	.word	0x1C301C02
	.word	0xF0002102
	.word	0x201EF8D1
	.word	0xF9F2F08A
	.word	0x46481C44
	.word	0xE0278004
	.word	0x21D21C30
	.word	0xF836F7FF
	.word	0x30201C30
	.word	0x1C307802
	.word	0xF000210B
	.word	0x2001F8BF
	.word	0x70884649
	.word	0x46522024
	.word	0xE0158490
	.word	0xA9354A23
	.word	0x40106808
	.word	0x431022B4
	.word	0x40104A21
	.word	0x46506008
	.word	0xFBB0F07A
	.word	0xF0001C30
	.word	0x1C01F8E9
	.word	0x30201C30
	.word	0x1C307802
	.word	0xF8A2F000
	.word	0x280069B0
	.word	0x69F0D102
	.word	0xD0142800
	.word	0x2B029B37
	.word	0x9C36D008
	.word	0x69416820
	.word	0xF0B21C20
	.word	0x9D37F93B
	.word	0xD1084285
	.word	0x78389F3E
	.word	0x2800A905
	.word	0x2100D000
	.word	0xF7FF1C30
	.word	0x4651F84D
	.word	0x28056A08
	.word	0x9A3AD10A
	.word	0xD0072A00
	.word	0x9B378890
	.word	0xD1034298
	.word	0x609068B0
	.word	0x60D068F0
	.word	0xBC38B03F
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.size func_08020260, .-func_08020260

@ ============================================================
@ func_08020EA0   stan 0x0802110C   ours 0x08020EA0 (rom 0x020EA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08020EA0
	.type func_08020EA0, %function
func_08020EA0:
	push	{r4, r5, lr}
	adds	r4, r1, #0
	ldr	r5, [pc, #0x18]
	lsls	r4, r4, #1
	ldr	r0, [r0, #0x34]
	bl	sub_0809B56C
	cmp	r0, #1
	bne	.L08020EB4
	adds	r4, #0x1a
.L08020EB4:
	adds	r0, r4, r5
	ldrh	r0, [r0]
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080F0168
	.size func_08020EA0, .-func_08020EA0

@ ============================================================
@ func_08020EC4   stan 0x08021130   ours 0x08020EC4 (rom 0x020EC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08020EC4
	.type func_08020EC4, %function
func_08020EC4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	cmp	r1, #0xc
	bhi	.L08020F10
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08020EDC
	.word	0x08020F10
	.word	0x08020F14
	.word	0x08020F1A
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F10
	.word	0x08020F20
.L08020F10:
	movs	r0, #0
	b	.L08020F6E
	.word	0x02002080
	.word	0x2080E029
	.word	0xE0260240
	.word	0x46686961
	.word	0x1C2168CA
	.word	0xF8D0F0B2
	.word	0x99019800
	.word	0x91039002
	.word	0x2210A902
	.word	0x30201C20
	.word	0x1C0B7800
	.word	0xDB102800
	.word	0xDD022801
	.word	0xDD052803
	.word	0x2106E00B
	.word	0x22025E58
	.word	0xE0035E99
	.word	0x5E882204
	.word	0x5E892200
	.word	0x1C021A40
	.word	0x04103210
	.word	0xF0AF211E
	.byte	0x89
	.byte	0xFB
.L08020F6E:
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08020EC4, .-func_08020EC4

@ ============================================================
@ func_08020F78   stan 0x080211E4   ours 0x08020F78 (rom 0x020F78)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08020F78
	.type func_08020F78, %function
func_08020F78:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	cmp	r5, #0xc
	beq	.L08020F8E
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08020F8E
	movs	r5, #0xc
.L08020F8E:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08020EA0
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08020FA4
	adds	r0, r4, #0
	bl	sub_08031F44
.L08020FA4:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r6
	beq	.L08020FB6
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_08031F2C
.L08020FB6:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08020EC4
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0801FE14
	adds	r0, r4, #0
	adds	r0, #0x41
	adds	r6, r0, #0
	ldrb	r0, [r6]
	cmp	r5, r0
	beq	.L08020FF0
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r5, #8
	bne	.L08020FDC
	movs	r1, #8
.L08020FDC:
	cmp	r1, #0
	blt	.L08020FEA
	adds	r0, r4, #0
	movs	r2, #1
	bl	sub_08032118
	b	.L08020FF0
.L08020FEA:
	adds	r0, r4, #0
	bl	sub_0803215C
.L08020FF0:
	strb	r5, [r6]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08020F78, .-func_08020F78

@ ============================================================
@ func_08020FF8   stan 0x08021264   ours 0x08020FF8 (rom 0x020FF8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08020FF8
	.type func_08020FF8, %function
func_08020FF8:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2, #0x34]
	ldr	r0, [r0, #0x20]
	cmp	r0, #6
	bhi	.L08021030
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08021014
	.word	0x08021034
	.word	0x0802103C
	.word	0x0802103C
	.word	0x0802103C
	.word	0x08021030
	.word	0x0802103C
	.word	0x08021040
.L08021030:
	movs	r0, #3
	b	.L08021050
	.word	0x30266B50
	.word	0xE0097800
	.word	0xE0072002
	.word	0x30266B50
	.word	0x21027800
	.word	0xD0002800
	.word	0x1C08210B
.L08021050:
	pop	{r1}
	bx	r1
	.size func_08020FF8, .-func_08020FF8

@ ============================================================
@ func_08021054   stan 0x080212C0   ours 0x08021054 (rom 0x021054)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021054
	.type func_08021054, %function
func_08021054:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4b
	bl	sub_080D30CC
	adds	r5, r0, #0
	cmp	r5, #0
	beq	.L08021128
	adds	r0, #0x26
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08021128
	ldr	r0, [r6, #8]
	mov	sb, r0
	ldr	r2, [r6, #0xc]
	mov	r8, r2
	movs	r0, #8
	mov	sl, r0
	ldrh	r7, [r6, #4]
	ldr	r4, [r6]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	sub_080D30C8
	cmp	r7, r0
	beq	.L080210A2
	cmp	r7, #2
	beq	.L080210A2
	movs	r2, #0
	mov	sl, r2
.L080210A2:
	ldr	r1, [r4]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	adds	r1, r4, #0
	adds	r2, r7, #0
	bl	sub_080D30D0
	mov	r7, sp
	adds	r6, #0x20
	b	.L080210D2
.L080210B6:
	ldr	r1, [r5, #0x14]
	add	r4, sp, #0xc
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r5, #0
	bl	sub_080D30CC
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_080ABAA8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08021122
.L080210D2:
	mov	r0, sl
	lsls	r1, r0, #0x10
	ldrb	r0, [r6]
	adds	r2, r0, #0
	cmp	r0, #1
	beq	.L080210FC
	cmp	r0, #1
	bgt	.L080210E8
	cmp	r0, #0
	beq	.L080210F2
	b	.L08021116
.L080210E8:
	cmp	r2, #2
	beq	.L08021106
	cmp	r2, #3
	beq	.L0802110C
	b	.L08021116
.L080210F2:
	mov	r2, sb
	str	r2, [r5, #8]
	mov	r2, r8
	adds	r0, r2, r1
	b	.L08021114
.L080210FC:
	mov	r0, sb
	str	r0, [r5, #8]
	mov	r2, r8
	subs	r0, r2, r1
	b	.L08021114
.L08021106:
	mov	r2, sb
	subs	r0, r2, r1
	b	.L08021110
.L0802110C:
	mov	r2, sb
	adds	r0, r2, r1
.L08021110:
	str	r0, [r5, #8]
	mov	r0, r8
.L08021114:
	str	r0, [r5, #0xc]
.L08021116:
	movs	r2, #1
	rsbs	r2, r2, #0
	add	sl, r2
	mov	r0, sl
	cmp	r0, #0
	bge	.L080210B6
.L08021122:
	adds	r0, r5, #0
	bl	func_08038290
.L08021128:
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x78003040
	.word	0x40482101
	.word	0x00004770
	.size func_08021054, .-func_08021054

@ ============================================================
@ sub_08021144   no stan match   ours 0x08021144 (rom 0x021144)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08021144
	.type sub_08021144, %function
sub_08021144:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080211BE
	ldr	r0, [r4, #0x34]
	ldr	r0, [r0, #0x20]
	cmp	r0, #5
	bne	.L08021160
	adds	r0, r4, #0
	bl	func_08021054
.L08021160:
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x58]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	ldr	r0, [pc, #0x50]
	ands	r1, r0
	ldr	r0, [pc, #0x50]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B59C
	adds	r0, r4, #0
	bl	func_08020FF8
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08020F78
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xaa
	bl	func_0801FE58
.L080211BE:
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0xFF7FFFFF
	.word	0x00FFFFFF
	.size sub_08021144, .-sub_08021144

@ ============================================================
@ func_080211D8   stan 0x08021444   ours 0x080211D8 (rom 0x0211D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080211D8
	.type func_080211D8, %function
func_080211D8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldrh	r0, [r7]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L0802129E
	ldr	r1, [r6, #0x34]
	ldr	r0, [r1, #0x20]
	cmp	r0, #5
	beq	.L0802129E
	adds	r0, r1, #0
	bl	sub_0809AC60
	mov	r8, r0
	bl	sub_0801FDAC
	movs	r1, #0xa
	ldrsh	r3, [r6, r1]
	ldrb	r1, [r7, #1]
	lsrs	r1, r1, #2
	ldrh	r2, [r7, #2]
	ldr	r4, [pc, #0x9c]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r1
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	subs	r2, r2, r3
	movs	r3, #0xe
	ldrsh	r5, [r6, r3]
	ldrb	r3, [r7, #3]
	lsrs	r3, r3, #2
	ldrh	r1, [r7, #4]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r3
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	subs	r1, r1, r5
	adds	r3, r2, #0
	muls	r3, r2, r3
	adds	r2, r3, #0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r2, r2, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	cmp	r2, r0
	bgt	.L0802129E
	ldr	r0, [r6, #0x34]
	ldr	r0, [r0, #0x20]
	cmp	r0, #5
	bne	.L08021258
	adds	r0, r6, #0
	bl	func_08021054
.L08021258:
	mov	r3, r8
	lsls	r0, r3, #4
	subs	r0, r0, r3
	lsls	r0, r0, #6
	movs	r1, #0xfb
	bl	__udivsi3
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp]
	ldr	r0, [r6, #0x34]
	mov	r1, sp
	bl	sub_0809B58C
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08021298
	adds	r0, r6, #0
	bl	func_08020FF8
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08020F78
.L08021298:
	ldr	r0, [r6, #0x34]
	bl	sub_0809ADF4
.L0802129E:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_080211D8, .-func_080211D8

@ ============================================================
@ func_080212B0   stan 0x0802151C   ours 0x080212B0 (rom 0x0212B0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080212B0
	.type func_080212B0, %function
func_080212B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldr	r0, [r6, #0x34]
	bl	sub_0809B56C
	cmp	r0, #1
	bne	.L08021380
	ldrh	r0, [r7]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L08021380
	ldr	r0, [r6, #0x34]
	bl	sub_0809ADAC
	mov	r8, r0
	bl	sub_0801FDAC
	movs	r1, #0xa
	ldrsh	r3, [r6, r1]
	ldrb	r1, [r7, #1]
	lsrs	r1, r1, #2
	ldrh	r2, [r7, #2]
	ldr	r4, [pc, #0xa0]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r1
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	subs	r2, r2, r3
	movs	r3, #0xe
	ldrsh	r5, [r6, r3]
	ldrb	r3, [r7, #3]
	lsrs	r3, r3, #2
	ldrh	r1, [r7, #4]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r3
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	subs	r1, r1, r5
	adds	r3, r2, #0
	muls	r3, r2, r3
	adds	r2, r3, #0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r2, r2, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	cmp	r2, r0
	bgt	.L08021380
	adds	r0, r6, #0
	movs	r1, #0xa9
	bl	func_0801FE58
	ldr	r0, [r6, #0x34]
	ldr	r0, [r0, #0x20]
	cmp	r0, #5
	bne	.L0802133A
	adds	r0, r6, #0
	bl	func_08021054
.L0802133A:
	mov	r3, r8
	lsls	r0, r3, #4
	subs	r0, r0, r3
	lsls	r0, r0, #6
	movs	r1, #0xfb
	bl	__udivsi3
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp]
	ldr	r0, [r6, #0x34]
	mov	r1, sp
	bl	sub_0809B5A8
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0802137A
	adds	r0, r6, #0
	bl	func_08020FF8
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08020F78
.L0802137A:
	ldr	r0, [r6, #0x34]
	bl	sub_0809ADE8
.L08021380:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_080212B0, .-func_080212B0

@ ============================================================
@ sub_08021390   no stan match   ours 0x08021390 (rom 0x021390)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08021390
	.type sub_08021390, %function
sub_08021390:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	subs	r1, r3, #4
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #5
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.word	0x47702000
	.size sub_08021390, .-sub_08021390

@ ============================================================
@ func_080213B4   stan 0x08021620   ours 0x080213B4 (rom 0x0213B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080213B4
	.type func_080213B4, %function
func_080213B4:
	push	{lr}
	cmp	r0, #0
	beq	.L080213BE
	cmp	r0, #1
	beq	.L080213C2
.L080213BE:
	movs	r0, #6
	b	.L080213C4
.L080213C2:
	movs	r0, #8
.L080213C4:
	pop	{r1}
	bx	r1
	.word	0x4646B570
	.word	0xB084B440
	.word	0x6B681C05
	.word	0xF8CAF07A
	.word	0x208C1C06
	.word	0xF8FAF7DF
	.word	0x1C304680
	.word	0xFFE4F7FF
	.word	0x1C301C04
	.word	0xFFE2F7FF
	.word	0x90019400
	.word	0x96022600
	.word	0x7006A803
	.word	0x1C294640
	.word	0x23062202
	.word	0xFF24F010
	.word	0x46A01C04
	.word	0x78283541
	.word	0xD1152808
	.word	0x30701C20
	.word	0xF03D2108
	.word	0x1C20F8C3
	.word	0x21013084
	.word	0x30027001
	.word	0x30017006
	.word	0x1C227001
	.word	0x2302328A
	.word	0x20047811
	.word	0x40084240
	.word	0x70104318
	.word	0xB0044640
	.word	0x4698BC08
	.word	0xBC02BC70
	.word	0x00004708
	.size func_080213B4, .-func_080213B4

@ ============================================================
@ func_08021450   stan 0x080216BC   ours 0x08021450 (rom 0x021450)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021450
	.type func_08021450, %function
func_08021450:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_0809AB4C
	ldr	r3, [pc, #0x64]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, sp
	bl	sub_0801FDCC
	ldr	r0, [pc, #0x5c]
	str	r0, [r6, #0x14]
	str	r5, [r6, #0x34]
	adds	r1, r6, #0
	adds	r1, #0x3d
	movs	r0, #0
	strb	r0, [r1]
	ldr	r0, [r4]
	ldr	r2, [r0, #0x40]
	adds	r0, r4, #0
	movs	r1, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	movs	r0, #0
	cmp	r2, #0
	beq	.L080214A2
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r2, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r0, r0, #0x1f
.L080214A2:
	adds	r1, r6, #0
	adds	r1, #0x3e
	strb	r0, [r1]
	adds	r0, r6, #0
	bl	func_08021E68
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08021DDC
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00000782
	.word	0x080E5868
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684816
	.word	0x303D1C28
	.word	0x28007800
	.word	0x2138D007
	.word	0x04005E68
	.word	0x213A60A8
	.word	0x04005E68
	.word	0x6B6C60E8
	.word	0x1C294668
	.word	0xFD02F010
	.word	0x46691C20
	.word	0xFB2AF079
	.word	0x6168480B
	.word	0x29006929
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF0B12103
	.word	0x2001FDD7
	.word	0x28004030
	.word	0x1C28D002
	.word	0xF86EF7DF
	.word	0xBC70B002
	.word	0x4700BC01
	.word	0x080E5868
	.word	0x080E5690
	.word	0xB081B510
	.word	0x04091C04
	.word	0x4A0C0C09
	.word	0x40109800
	.word	0x490B4308
	.word	0x90004008
	.word	0x46696B60
	.word	0xF880F07A
	.word	0xF0001C20
	.word	0x1C01FC83
	.word	0x30201C20
	.word	0x1C207802
	.word	0xFC36F000
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB0B6B4E0
	.word	0x68301C06
	.word	0x1C304682
	.word	0x7800303E
	.word	0xD0002800
	.word	0x6B71E32F
	.word	0x1C08912F
	.word	0xF850F07A
	.word	0x88B21C05
	.word	0x46539230
	.word	0xA8026819
	.word	0x46516B4B
	.word	0xFD8AF0B1
	.word	0xAC1F6971
	.word	0x68CA1C20
	.word	0xF0B11C31
	.word	0x2100FD81
	.word	0x46A02000
	.word	0x2C089C30
	.word	0x2001DC00
	.word	0xD0022800
	.word	0xD1002D01
	.word	0x1C0A2101
	.word	0xD0092A00
	.word	0x21044647
	.word	0xA91F5E78
	.word	0x5EC92300
	.word	0x30101A40
	.word	0xE0019031
	.word	0x94312400
	.word	0xD0082A00
	.word	0x21064647
	.word	0x22025E78
	.word	0x1A405EB9
	.word	0x90323010
	.word	0x2300E001
	.word	0xAC059332
	.word	0x97052721
	.word	0x42402021
	.word	0x60A06060
	.word	0xA90A60E7
	.word	0xC88CA802
	.word	0x981FC18C
	.word	0x900D9920
	.word	0x2020910E
	.word	0x993162A0
	.word	0x9A329110
	.word	0x46539211
	.word	0x6C026818
	.word	0x21004650
	.word	0xFD3CF0B1
	.word	0x46574681
	.word	0x6C026838
	.word	0x214A4650
	.word	0xFD34F0B1
	.word	0x1C301C07
	.word	0x7801303D
	.word	0x29009035
	.word	0x2100D06E
	.word	0x28008CB0
	.word	0x2101D100
	.word	0xD0672900
	.word	0x99352000
	.word	0x22387008
	.word	0x04005EB0
	.word	0x233A60B0
	.word	0x04005EF0
	.word	0x697160F0
	.word	0x1C20AC21
	.word	0x1C3168CA
	.word	0xFD14F0B1
	.word	0x68616820
	.word	0x9120901F
	.word	0x20044644
	.word	0x21005E25
	.word	0x1A2D5E60
	.word	0x46AA3510
	.word	0x5EA42206
	.word	0x25024643
	.word	0x1A245F58
	.word	0x46A03410
	.word	0x2021A912
	.word	0x22219012
	.word	0x604A4252
	.word	0x60C8608A
	.word	0xA802AA17
	.word	0xC238C838
	.word	0x9B209A1F
	.word	0x931B921A
	.word	0x62882020
	.word	0x921D4652
	.word	0x931E4643
	.word	0x2234A805
	.word	0xFD26F0B1
	.word	0x2C00464C
	.word	0x88A0D00F
	.word	0x42A89D30
	.word	0x6961D10B
	.word	0x1C20AC23
	.word	0x464968CA
	.word	0xFCD8F0B1
	.word	0x1C21A805
	.word	0xF0892201
	.word	0x2F00FED1
	.word	0xE1E2D100
	.word	0x993088B8
	.word	0xD0004288
	.word	0x6979E1DD
	.word	0x1C20AC25
	.word	0x1C3968CA
	.word	0xFCC4F0B1
	.word	0x1C21A805
	.word	0xF0892200
	.word	0xE1D0FEBD
	.word	0x2A00464A
	.word	0x8890D00F
	.word	0x42989B30
	.word	0x6951D10B
	.word	0x1C20AC27
	.word	0x464968CA
	.word	0xFCB0F0B1
	.word	0x1C21A805
	.word	0xF0892201
	.word	0x2F00FEA9
	.word	0x88B8D00F
	.word	0x42A09C30
	.word	0x6979D10B
	.word	0x1C20AC29
	.word	0x1C3968CA
	.word	0xFC9EF0B1
	.word	0x1C21A805
	.word	0xF0892200
	.word	0x9F35FE97
	.word	0x28007838
	.word	0xE090D000
	.word	0xD0002D01
	.word	0x210AE08D
	.word	0x90335E70
	.word	0x5EF2230E
	.word	0x69B49234
	.word	0x69F746A0
	.word	0x1C151C04
	.word	0xDD182F00
	.word	0x980F9905
	.word	0xDD044281
	.word	0xF089A805
	.word	0x9805FD61
	.word	0x1C08E000
	.word	0xD10C2800
	.word	0x980F9905
	.word	0xDD024281
	.word	0xF089A805
	.word	0xA909FD55
	.word	0x28007808
	.word	0x9A32D001
	.word	0x2F0018AD
	.word	0x9906DA19
	.word	0x42C1980F
	.word	0xA805DA04
	.word	0xFD80F089
	.word	0xE0009806
	.word	0x28001C08
	.word	0x990FD10D
	.word	0x42C89806
	.word	0xA805DA02
	.word	0xFD74F089
	.word	0x446B2325
	.word	0x28007818
	.word	0x9F32D001
	.word	0x46401BED
	.word	0xDA192800
	.word	0x980F9907
	.word	0xDA0442C1
	.word	0xF089A805
	.word	0x9807FD9F
	.word	0x1C08E000
	.word	0xD10D2800
	.word	0x9807990F
	.word	0xDA0242C8
	.word	0xF089A805
	.word	0x2126FD93
	.word	0x78084469
	.word	0xD0012800
	.word	0x1AA49A31
	.word	0x2B004643
	.word	0x9908DD19
	.word	0x4281980F
	.word	0xA805DD04
	.word	0xFDC0F089
	.word	0xE0009808
	.word	0x28001C08
	.word	0x9908D10D
	.word	0x4281980F
	.word	0xA805DD02
	.word	0xFDB4F089
	.word	0x446F2727
	.word	0x28007838
	.word	0x9831D001
	.word	0x99331824
	.word	0xD102428C
	.word	0x42959A34
	.word	0x8734D00B
	.word	0x20018775
	.word	0x70189B35
	.word	0x30201C30
	.word	0x1C307802
	.word	0xF0002106
	.word	0x9C2FFA8B
	.word	0x28016A20
	.word	0xE0A5D100
	.word	0xDC022801
	.word	0xD0042800
	.word	0x2802E188
	.word	0xE117D100
	.word	0x9D2FE184
	.word	0x46A93524
	.word	0x8CBC9F2F
	.word	0xD0442C00
	.word	0x69F769B5
	.word	0x46802000
	.word	0xDA0B2D00
	.word	0x980F9907
	.word	0xDA0342C1
	.word	0xF089A805
	.word	0x9907FD3B
	.word	0x42402010
	.word	0xDC294281
	.word	0xDD0B2D00
	.word	0x980F9908
	.word	0xDD044281
	.word	0xF089A805
	.word	0x9808FD6B
	.word	0x1C08E000
	.word	0xDD1B280F
	.word	0xDA0B2F00
	.word	0x980F9906
	.word	0xDA0342C1
	.word	0xF089A805
	.word	0x9906FCE3
	.word	0x42402010
	.word	0xDC0D4281
	.word	0xDD0D2F00
	.word	0x980F9905
	.word	0xDD044281
	.word	0xF089A805
	.word	0x9805FC9B
	.word	0x1C08E000
	.word	0xDC01280F
	.word	0x46882101
	.word	0x2A004642
	.word	0x2400D001
	.word	0x3C01E04D
	.word	0x9B35E04B
	.word	0x28007818
	.word	0x1C30D147
	.word	0xFA9EF7FE
	.word	0x28000600
	.word	0x4654D041
	.word	0x25A26820
	.word	0x1940006D
	.word	0x46506801
	.word	0xFB94F0B1
	.word	0x06C07A80
	.word	0x25000EC0
	.word	0x280E3806
	.word	0x2501D900
	.word	0xF079982F
	.word	0x00ECFE49
	.word	0x00E41B64
	.word	0x1A0900C1
	.word	0x48150089
	.word	0x18641809
	.word	0x21071C20
	.word	0xFC4AF089
	.word	0x00B81C07
	.word	0x253C1824
	.word	0x436878A0
	.word	0xFBF0F089
	.word	0x43697861
	.word	0x1C30180C
	.word	0x78053020
	.word	0xF0892004
	.word	0x1C01FBE7
	.word	0xD0052900
	.word	0xD0032903
	.word	0xF0891C28
	.word	0x1C05FBED
	.word	0x70874648
	.word	0x1C391C30
	.word	0xF0001C2A
	.word	0x4649F9E5
	.word	0xE0E9800C
	.word	0x080F019C
	.word	0x34249C2F
	.word	0x8C959A2F
	.word	0xD0002D00
	.word	0x88623D01
	.word	0xD0002A00
	.word	0x2D003A01
	.word	0x464BD051
	.word	0xD04E2B00
	.word	0x9F308898
	.word	0xD14A42B8
	.word	0x5E33200A
	.word	0x5FF1270E
	.word	0x270A4648
	.word	0x46805FC0
	.word	0x270E4648
	.word	0x46815FC0
	.word	0x1AF84647
	.word	0xDA002800
	.word	0x280F4240
	.word	0x464FDC06
	.word	0x28001A78
	.word	0x4240DA00
	.word	0xDD30280F
	.word	0x78389F35
	.word	0xD1292800
	.word	0xD00F2A00
	.word	0x5FE02704
	.word	0x28001AC0
	.word	0x4240DA00
	.word	0xDC1F280F
	.word	0x5FE02706
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC17280F
	.word	0x30201C30
	.word	0xAA057800
	.word	0x90019200
	.word	0x46421C18
	.word	0xF089464B
	.word	0x1C02FDDF
	.word	0x21021C30
	.word	0xF98CF000
	.word	0xF089201E
	.word	0x1C42FB7B
	.word	0x80A34643
	.word	0x80E7464F
	.word	0x80628025
	.word	0x4A0BE088
	.word	0x6808A92B
	.word	0x22B44010
	.word	0x4A094310
	.word	0x60084010
	.word	0xF079982F
	.word	0x1C30FDB5
	.word	0xF9B8F000
	.word	0x1C301C01
	.word	0x78023020
	.word	0xF0001C30
	.word	0xE071F96B
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x3024982F
	.word	0x1C334681
	.word	0x781C3320
	.word	0x5EB1220A
	.word	0x270E468C
	.word	0xAA2C5FF5
	.word	0x21D02078
	.word	0x80518010
	.word	0x21BCA82D
	.word	0x46880089
	.word	0x46472184
	.word	0x80418007
	.word	0x1C01469A
	.word	0x28099830
	.word	0x2C00D112
	.word	0x2302D110
	.word	0x1C285ED1
	.word	0x1A083808
	.word	0xDA002800
	.word	0x28074240
	.word	0x1C30DC28
	.word	0x46422102
	.word	0xF7FE2394
	.word	0xE021F84F
	.word	0x2F029F30
	.word	0x2C01D11E
	.word	0x2300D11C
	.word	0x46645EC8
	.word	0x28001B00
	.word	0x4240DA00
	.word	0xDC13280F
	.word	0x5FC92702
	.word	0x30081C28
	.word	0x28001A08
	.word	0x4240DA00
	.word	0xDC092807
	.word	0x5E122000
	.word	0x2102A82C
	.word	0x3B205E43
	.word	0x21091C30
	.word	0xF82CF7FE
	.word	0x8810464A
	.word	0xD0022800
	.word	0x80103801
	.word	0x4A13E014
	.word	0x6808A92E
	.word	0x22B44010
	.word	0x4A114310
	.word	0x60084010
	.word	0xF079982F
	.word	0x1C30FD41
	.word	0xF944F000
	.word	0x46531C01
	.word	0x1C30781A
	.word	0xF8F8F000
	.word	0x78209C35
	.word	0x2800A905
	.word	0x2100D000
	.word	0xF7FE1C30
	.word	0x1C31F983
	.word	0x20003130
	.word	0x8CB07008
	.word	0xD0052800
	.word	0xE0043801
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x84B08CF0
	.word	0x2B006933
	.word	0x6858D004
	.word	0x1C1868C1
	.word	0xFA4EF0B1
	.word	0xBC38B036
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x1C04B530
	.word	0x303E1C0D
	.word	0x28007800
	.word	0x6820D00D
	.word	0x6C0A6801
	.word	0xF0B12100
	.word	0x6941FA3B
	.word	0x680931A0
	.word	0xFA34F0B1
	.word	0x28000600
	.word	0x1C20D103
	.word	0xF0101C29
	.word	0xBC30FAA9
	.word	0x4700BC01
	.size func_08021450, .-func_08021450

@ ============================================================
@ func_08021C74   stan 0x08021EE0   ours 0x08021C74 (rom 0x021C74)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021C74
	.type func_08021C74, %function
func_08021C74:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B648
	adds	r5, r0, #0
	cmp	r5, #1
	bne	.L08021CBE
	ldr	r1, [pc, #0x40]
	ldr	r0, [sp]
	ands	r0, r1
	movs	r1, #0x78
	orrs	r0, r1
	ldr	r1, [pc, #0x38]
	ands	r0, r1
	str	r0, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B65C
	adds	r0, r4, #0
	bl	func_08021E68
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08021DDC
	adds	r0, r4, #0
	adds	r0, #0x3e
	strb	r5, [r0]
	ldr	r0, [r4, #0x34]
	bl	sub_0809ADE8
.L08021CBE:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.size func_08021C74, .-func_08021C74

@ ============================================================
@ func_08021CD0   stan 0x08021F3C   ours 0x08021CD0 (rom 0x021CD0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021CD0
	.type func_08021CD0, %function
func_08021CD0:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x3e
	movs	r0, #0
	strb	r0, [r1]
	ldr	r1, [pc, #0x34]
	ldr	r0, [sp]
	ands	r0, r1
	movs	r1, #0x78
	orrs	r0, r1
	ldr	r1, [pc, #0x2c]
	ands	r0, r1
	str	r0, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B65C
	adds	r0, r4, #0
	bl	func_08021E68
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08021DDC
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.size func_08021CD0, .-func_08021CD0

@ ============================================================
@ func_08021D1C   stan 0x08021F88   ours 0x08021D1C (rom 0x021D1C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021D1C
	.type func_08021D1C, %function
func_08021D1C:
	push	{r4, r5, lr}
	adds	r4, r1, #0
	ldr	r5, [pc, #0x18]
	ldr	r0, [r0, #0x34]
	bl	sub_0809B648
	lsls	r1, r0, #3
	subs	r1, r1, r0
	adds	r1, r1, r4
	lsls	r1, r1, #1
	adds	r1, r1, r5
	ldrh	r0, [r1]
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080F020C
	.size func_08021D1C, .-func_08021D1C

@ ============================================================
@ func_08021D40   stan 0x08021FAC   ours 0x08021D40 (rom 0x021D40)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021D40
	.type func_08021D40, %function
func_08021D40:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	cmp	r1, #6
	bhi	.L08021D74
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08021D58
	.word	0x08021D74
	.word	0x08021D78
	.word	0x08021D7E
	.word	0x08021D74
	.word	0x08021D74
	.word	0x08021D74
	.word	0x08021D84
.L08021D74:
	movs	r0, #0
	b	.L08021DD2
	.word	0x02002080
	.word	0x2080E029
	.word	0xE0260240
	.word	0x46686961
	.word	0x1C2168CA
	.word	0xF99EF0B1
	.word	0x99019800
	.word	0x91039002
	.word	0x2210A902
	.word	0x30201C20
	.word	0x1C0B7800
	.word	0xDB102800
	.word	0xDD022801
	.word	0xDD052803
	.word	0x2106E00B
	.word	0x22025E58
	.word	0xE0035E99
	.word	0x5E882204
	.word	0x5E892200
	.word	0x1C021A40
	.word	0x04103210
	.word	0xF0AE210C
	.byte	0x57
	.byte	0xFC
.L08021DD2:
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08021D40, .-func_08021D40

@ ============================================================
@ func_08021DDC   stan 0x08022048   ours 0x08021DDC (rom 0x021DDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021DDC
	.type func_08021DDC, %function
func_08021DDC:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	cmp	r5, #6
	beq	.L08021DF2
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08021DF2
	movs	r5, #6
.L08021DF2:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08021D1C
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08021E08
	adds	r0, r4, #0
	bl	sub_08031F44
.L08021E08:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r6
	beq	.L08021E1A
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_08031F2C
.L08021E1A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08021D40
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0801FE14
	adds	r0, r4, #0
	adds	r0, #0x3c
	adds	r6, r0, #0
	ldrb	r0, [r6]
	cmp	r5, r0
	beq	.L08021E5E
	adds	r0, r4, #0
	adds	r0, #0x3e
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08021E5E
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r5, #4
	bne	.L08021E4A
	movs	r1, #8
.L08021E4A:
	cmp	r1, #0
	blt	.L08021E58
	adds	r0, r4, #0
	movs	r2, #1
	bl	sub_08032118
	b	.L08021E5E
.L08021E58:
	adds	r0, r4, #0
	bl	sub_0803215C
.L08021E5E:
	strb	r5, [r6]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08021DDC, .-func_08021DDC

@ ============================================================
@ func_08021E68   stan 0x080220D4   ours 0x08021E68 (rom 0x021E68)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021E68
	.type func_08021E68, %function
func_08021E68:
	push	{lr}
	ldr	r0, [r0, #0x34]
	ldr	r1, [r0, #0x20]
	cmp	r1, #1
	beq	.L08021E8A
	cmp	r1, #1
	bgt	.L08021E7C
	cmp	r1, #0
	beq	.L08021E84
	b	.L08021E80
.L08021E7C:
	cmp	r1, #2
	beq	.L08021E8E
.L08021E80:
	movs	r0, #0
	b	.L08021E90
.L08021E84:
	adds	r0, #0x26
	ldrb	r0, [r0]
	b	.L08021E90
.L08021E8A:
	movs	r0, #2
	b	.L08021E90
.L08021E8E:
	movs	r0, #1
.L08021E90:
	pop	{r1}
	bx	r1
	.word	0xB081B510
	.word	0x6B621C04
	.word	0x28026A10
	.word	0x490FD11A
	.word	0x40089800
	.word	0x430821B4
	.word	0x4008490D
	.word	0x1C109000
	.word	0xF0794669
	.word	0x1C20FBD1
	.word	0x7800303D
	.word	0xD1092800
	.word	0xF7FF1C20
	.word	0x1C01FFCF
	.word	0x30201C20
	.word	0x1C207802
	.word	0xFF82F7FF
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x6B40B500
	.word	0xFEBCF078
	.word	0x40482101
	.word	0x4708BC02
	.word	0x1C04B510
	.word	0xF0786B60
	.word	0x0600FEB3
	.word	0xD1062800
	.word	0x21016B60
	.word	0xFEE8F078
	.word	0xF0786B60
	.word	0x1C20FECD
	.word	0x22002101
	.word	0xF8FCF010
	.word	0x21A71C20
	.word	0xFF98F7FD
	.word	0xBC01BC10
	.word	0x00004700
	.size func_08021E68, .-func_08021E68

@ ============================================================
@ sub_08021F30   no stan match   ours 0x08021F30 (rom 0x021F30)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08021F30
	.type sub_08021F30, %function
sub_08021F30:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	cmp	r2, #0x3b
	bls	.L08021F78
	adds	r5, r4, #0
	adds	r5, #0x20
	ldrb	r0, [r5]
	cmp	r0, r1
	beq	.L08021F4A
	adds	r0, r4, #0
	bl	sub_08031F2C
.L08021F4A:
	ldr	r1, [pc, #0x34]
	ldr	r0, [sp]
	ands	r0, r1
	movs	r1, #0x3c
	orrs	r0, r1
	str	r0, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B678
	adds	r0, r4, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08021F78
	adds	r0, r4, #0
	bl	func_08021E68
	adds	r1, r0, #0
	ldrb	r2, [r5]
	adds	r0, r4, #0
	bl	func_08021DDC
.L08021F78:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.size sub_08021F30, .-sub_08021F30

@ ============================================================
@ func_08021F84   stan 0x080221F0   ours 0x08021F84 (rom 0x021F84)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08021F84
	.type func_08021F84, %function
func_08021F84:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldrh	r0, [r7]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L0802202E
	ldr	r0, [r6, #0x34]
	bl	sub_0809AC60
	bl	sub_0801FDAC
	movs	r1, #0xa
	ldrsh	r3, [r6, r1]
	ldrb	r1, [r7, #1]
	lsrs	r1, r1, #2
	ldrh	r2, [r7, #2]
	ldr	r4, [pc, #0x88]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r1
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	subs	r2, r2, r3
	movs	r3, #0xe
	ldrsh	r5, [r6, r3]
	ldrb	r3, [r7, #3]
	lsrs	r3, r3, #2
	ldrh	r1, [r7, #4]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r3
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	subs	r1, r1, r5
	adds	r3, r2, #0
	muls	r3, r2, r3
	adds	r2, r3, #0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r2, r2, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	cmp	r2, r0
	bgt	.L0802202E
	ldr	r0, [r6, #0x34]
	bl	sub_0809AC60
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #6
	lsrs	r1, r1, #8
	movs	r3, #0xf0
	lsls	r3, r3, #1
	adds	r1, r1, r3
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	str	r1, [sp]
	ldr	r0, [r6, #0x34]
	mov	r1, sp
	bl	sub_0809B668
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08022028
	adds	r0, r6, #0
	bl	func_08021E68
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08021DDC
.L08022028:
	ldr	r0, [r6, #0x34]
	bl	sub_0809ADF4
.L0802202E:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_08021F84, .-func_08021F84

@ ============================================================
@ func_0802203C   stan 0x080222A8   ours 0x0802203C (rom 0x02203C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802203C
	.type func_0802203C, %function
func_0802203C:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x10
	adds	r6, r0, #0
	mov	r8, r1
	adds	r4, r2, #0
	adds	r0, r4, #0
	bl	func_080220B4
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	func_080220C8
	str	r5, [sp]
	str	r0, [sp, #4]
	movs	r1, #0
	str	r1, [sp, #8]
	add	r0, sp, #0xc
	strb	r1, [r0]
	adds	r0, r6, #0
	mov	r1, r8
	movs	r2, #5
	movs	r3, #0xd
	bl	func_08032250
	ldr	r0, [pc, #0x10]
	str	r0, [r6, #4]
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E58F4
	.word	0x1C04B530
	.word	0x68221C0D
	.word	0x230A8890
	.word	0x230E5ED1
	.word	0xF0105ED2
	.word	0x1C21FAFB
	.word	0x7008318B
	.word	0x1C291C20
	.word	0xF9BCF010
	.word	0xBC01BC30
	.word	0x00004700
	.size func_0802203C, .-func_0802203C

@ ============================================================
@ func_080220B4   stan 0x08022320   ours 0x080220B4 (rom 0x0220B4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080220B4
	.type func_080220B4, %function
func_080220B4:
	push	{lr}
	cmp	r0, #0
	beq	.L080220BE
	cmp	r0, #1
	beq	.L080220C2
.L080220BE:
	movs	r0, #1
	b	.L080220C4
.L080220C2:
	movs	r0, #2
.L080220C4:
	pop	{r1}
	bx	r1
	.size func_080220B4, .-func_080220B4

@ ============================================================
@ func_080220C8   stan 0x08022334   ours 0x080220C8 (rom 0x0220C8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080220C8
	.type func_080220C8, %function
func_080220C8:
	push	{lr}
	cmp	r0, #0
	beq	.L080220D2
	cmp	r0, #1
	beq	.L080220D6
.L080220D2:
	movs	r0, #0xe
	b	.L080220D8
.L080220D6:
	movs	r0, #0xf
.L080220D8:
	pop	{r1}
	bx	r1
	.word	0x1C04B570
	.word	0xF7DE208C
	.word	0x1C05FA77
	.word	0xF0796B60
	.word	0x1C02FAAD
	.word	0x1C211C28
	.word	0xFFA2F7FF
	.word	0x1C2E1C05
	.word	0x7820343C
	.word	0xD1162804
	.word	0x30701C28
	.word	0xF03C2108
	.word	0x1C28FA4B
	.word	0x22003084
	.word	0x70012101
	.word	0x70023002
	.word	0x70013001
	.word	0x328A1C2A
	.word	0x78112302
	.word	0x42402004
	.word	0x43184008
	.word	0x1C307010
	.word	0xBC02BC70
	.word	0x00004708
	.size func_080220C8, .-func_080220C8

@ ============================================================
@ func_0802213C   stan 0x080223A8   ours 0x0802213C (rom 0x02213C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802213C
	.type func_0802213C, %function
func_0802213C:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	mov	r0, sp
	adds	r1, r6, #0
	bl	sub_0809AB4C
	movs	r3, #0xe4
	lsls	r3, r3, #3
	adds	r0, r4, #0
	adds	r1, r5, #0
	mov	r2, sp
	bl	sub_0801FDCC
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #0x14]
	str	r6, [r4, #0x34]
	adds	r0, r4, #0
	bl	func_080226E4
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08022648
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E57DC
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684810
	.word	0x46686B6C
	.word	0xF00F1C29
	.word	0x1C20FEB5
	.word	0xF0784669
	.word	0x480CFCDD
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFF8AF0B0
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7DE1C28
	.word	0xB002FA21
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E57DC
	.word	0x080E5690
	.word	0xB081B510
	.word	0x04091C04
	.word	0x4A0C0C09
	.word	0x40109800
	.word	0x490B4308
	.word	0x90004008
	.word	0x46696B60
	.word	0xFAB0F079
	.word	0xF0001C20
	.word	0x1C01FA73
	.word	0x30201C20
	.word	0x1C207802
	.word	0xFA1EF000
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x1C04B510
	.word	0xF82AF000
	.word	0x31301C21
	.word	0x70082000
	.word	0x28008CA0
	.word	0x3801D001
	.word	0x8CE0E000
	.word	0x692284A0
	.word	0xD0042A00
	.word	0x68C16850
	.word	0xF0B01C10
	.word	0xBC10FF3F
	.word	0x4700BC01
	.word	0x1C04B530
	.word	0xF00F1C0D
	.word	0x0600FF55
	.word	0xD0032800
	.word	0x1C291C20
	.word	0xF808F000
	.word	0x1C291C20
	.word	0xFFA8F00F
	.word	0xBC01BC30
	.word	0x00004700
	.size func_0802213C, .-func_0802213C

@ ============================================================
@ func_08022278   stan 0x080224E4   ours 0x08022278 (rom 0x022278)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08022278
	.type func_08022278, %function
func_08022278:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x74
	mov	sb, r0
	ldr	r7, [r0, #0x34]
	ldr	r0, [r0]
	mov	r8, r0
	mov	r2, sb
	ldrh	r2, [r2, #4]
	str	r2, [sp, #0x64]
	cmp	r2, #2
	bne	.L0802233A
	ldrb	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0802233A
	adds	r0, r7, #0
	bl	sub_0809AF54
	adds	r5, r0, #0
	adds	r0, r7, #0
	movs	r1, #1
	bl	sub_0809AFB4
	adds	r0, r7, #0
	bl	sub_0809AF54
	adds	r4, r0, #0
	cmp	r5, #0xb3
	bhi	.L080222E6
	cmp	r4, #0xb3
	bls	.L080222E6
	mov	r3, r8
	ldr	r0, [r3]
	movs	r6, #0xa2
	lsls	r6, r6, #1
	adds	r0, r0, r6
	ldr	r1, [r0]
	mov	r0, r8
	bl	sub_080D30C8
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080222E6
	adds	r0, r7, #0
	bl	sub_0809AF3C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080222E6
	adds	r0, r7, #0
	bl	sub_0809B070
.L080222E6:
	cmp	r5, #0xef
	bhi	.L080222F4
	cmp	r4, #0xef
	bls	.L080222F4
	adds	r0, r7, #0
	bl	sub_0809B728
.L080222F4:
	ldr	r0, [pc, #0x10c]
	cmp	r5, r0
	bhi	.L0802233A
	cmp	r4, r0
	bls	.L0802233A
	mov	r1, r8
	ldr	r0, [r1]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r0, r2
	ldr	r1, [r0]
	mov	r0, r8
	bl	sub_080D30C8
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L0802233A
	adds	r0, r7, #0
	bl	sub_0809AF3C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08022332
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, #0x1d
	bhi	.L08022332
	adds	r0, r7, #0
	bl	sub_0809B07C
.L08022332:
	adds	r0, r7, #0
	movs	r1, #1
	bl	sub_0809ACE0
.L0802233A:
	mov	r3, r8
	ldr	r1, [r3]
	add	r0, sp, #8
	ldr	r3, [r1, #0x34]
	mov	r1, r8
	ldr	r2, [sp, #0x64]
	bl	sub_080D30D0
	mov	r6, sb
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x48
	ldr	r2, [r1, #0xc]
	mov	r1, sb
	bl	sub_080D30CC
	ldr	r0, [sp, #0x48]
	ldr	r1, [sp, #0x4c]
	str	r0, [sp, #0x6c]
	str	r1, [sp, #0x70]
	add	r4, sp, #0x14
	movs	r1, #0x10
	mov	sl, r1
	movs	r5, #0
	movs	r1, #0x11
	str	r1, [sp, #0x14]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	str	r1, [r4, #0xc]
	add	r1, sp, #0x28
	add	r0, sp, #8
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [sp, #0x6c]
	ldr	r1, [sp, #0x70]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	mov	r1, sl
	str	r1, [r4, #0x28]
	str	r5, [r4, #0x2c]
	str	r5, [r4, #0x30]
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r2, [r0, #0x40]
	mov	r0, r8
	movs	r1, #0
	bl	sub_080D30CC
	adds	r6, r0, #0
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r2, [r0, #0x40]
	mov	r0, r8
	movs	r1, #0x4a
	bl	sub_080D30CC
	adds	r5, r0, #0
	cmp	r6, #0
	beq	.L080223D2
	ldrh	r0, [r6, #4]
	ldr	r1, [sp, #0x64]
	cmp	r0, r1
	bne	.L080223D2
	ldr	r1, [r6, #0x14]
	add	r4, sp, #0x50
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	sub_080D30CC
	add	r0, sp, #0x14
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080223D2:
	cmp	r5, #0
	beq	.L080223F6
	ldrh	r0, [r5, #4]
	ldr	r2, [sp, #0x64]
	cmp	r0, r2
	bne	.L080223F6
	ldr	r1, [r5, #0x14]
	add	r4, sp, #0x58
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r5, #0
	bl	sub_080D30CC
	add	r0, sp, #0x14
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080223F6:
	ldr	r0, [r7, #0x24]
	cmp	r0, #0
	beq	.L08022408
	cmp	r0, #1
	bne	.L08022402
	b	.L08022548
.L08022402:
	b	.L08022628
	.word	0x0000012B
.L08022408:
	movs	r3, #0x28
	adds	r3, r3, r7
	mov	sl, r3
	ldrh	r4, [r7, #0x28]
	cmp	r4, #0
	beq	.L0802249A
	mov	r6, sb
	ldr	r5, [r6, #0x18]
	ldr	r6, [r6, #0x1c]
	movs	r7, #0
	cmp	r5, #0
	bge	.L08022438
	ldr	r1, [sp, #0x1c]
	ldr	r0, [sp, #0x3c]
	cmn	r1, r0
	bge	.L08022430
	add	r0, sp, #0x14
	bl	func_080AB380
	ldr	r1, [sp, #0x1c]
.L08022430:
	movs	r0, #0x10
	rsbs	r0, r0, #0
	cmp	r1, r0
	bgt	.L0802248C
.L08022438:
	cmp	r5, #0
	ble	.L08022454
	ldr	r1, [sp, #0x20]
	ldr	r0, [sp, #0x3c]
	cmp	r1, r0
	ble	.L0802244E
	add	r0, sp, #0x14
	bl	func_080AB3FC
	ldr	r0, [sp, #0x20]
	b	.L08022450
.L0802244E:
	adds	r0, r1, #0
.L08022450:
	cmp	r0, #0xf
	ble	.L0802248C
.L08022454:
	cmp	r6, #0
	bge	.L08022470
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x3c]
	cmn	r1, r0
	bge	.L08022468
	add	r0, sp, #0x14
	bl	func_080AB308
	ldr	r1, [sp, #0x18]
.L08022468:
	movs	r0, #0x10
	rsbs	r0, r0, #0
	cmp	r1, r0
	bgt	.L0802248C
.L08022470:
	cmp	r6, #0
	ble	.L0802248E
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x3c]
	cmp	r1, r0
	ble	.L08022486
	add	r0, sp, #0x14
	bl	func_080AB294
	ldr	r0, [sp, #0x14]
	b	.L08022488
.L08022486:
	adds	r0, r1, #0
.L08022488:
	cmp	r0, #0xf
	bgt	.L0802248E
.L0802248C:
	movs	r7, #1
.L0802248E:
	cmp	r7, #0
	beq	.L08022496
	movs	r4, #0
	b	.L0802253E
.L08022496:
	subs	r4, #1
	b	.L0802253E
.L0802249A:
	mov	r0, sb
	bl	func_0801FEC4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802253E
	mov	r1, r8
	ldr	r0, [r1]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r0, r2
	ldr	r1, [r0]
	mov	r0, r8
	bl	sub_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r6, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L080224C8
	movs	r6, #1
.L080224C8:
	adds	r0, r7, #0
	bl	sub_0809B6E4
	adds	r5, r0, #0
	adds	r0, r7, #0
	bl	sub_0809AF44
	lsls	r4, r6, #2
	adds	r4, r4, r6
	lsls	r4, r4, #4
	lsls	r1, r5, #2
	adds	r1, r1, r5
	lsls	r1, r1, #3
	ldr	r2, [pc, #0x60]
	adds	r1, r1, r2
	adds	r4, r4, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #2
	adds	r4, r4, r1
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_080AB264
	adds	r6, r0, #0
	lsls	r0, r6, #2
	adds	r4, r4, r0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB1C0
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r4, r1, r0
	mov	r0, sb
	adds	r0, #0x20
	ldrb	r5, [r0]
	movs	r0, #4
	bl	func_080AB1C0
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08022530
	cmp	r1, #3
	beq	.L08022530
	adds	r0, r5, #0
	bl	func_080AB1DC
	adds	r5, r0, #0
.L08022530:
	mov	r0, sb
	adds	r1, r6, #0
	adds	r2, r5, #0
	bl	func_08022648
	mov	r3, sl
	strb	r6, [r3, #2]
.L0802253E:
	mov	r6, sl
	strh	r4, [r6]
	b	.L08022628
	.word	0x080F0228
.L08022548:
	adds	r0, r7, #0
	adds	r0, #0x28
	str	r0, [sp, #0x68]
	ldrh	r1, [r7, #0x28]
	mov	sl, r1
	cmp	r1, #0
	beq	.L0802255C
	movs	r2, #1
	rsbs	r2, r2, #0
	add	sl, r2
.L0802255C:
	ldr	r1, [r7, #0x28]
	lsls	r0, r1, #9
	lsrs	r5, r0, #0x19
	cmp	r5, #0
	beq	.L08022568
	subs	r5, #1
.L08022568:
	ldr	r3, [sp, #0x68]
	ldrb	r4, [r3, #3]
	cmp	r4, #0
	beq	.L08022572
	subs	r4, #1
.L08022572:
	mov	r0, sl
	cmp	r0, #0
	beq	.L080225FC
	lsls	r0, r1, #8
	cmp	r0, #0
	bge	.L08022590
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r2, [r0, #0x40]
	mov	r0, r8
	movs	r1, #0x2d
	bl	sub_080D30CC
	adds	r1, r0, #0
	b	.L08022592
.L08022590:
	adds	r1, r6, #0
.L08022592:
	cmp	r1, #0
	beq	.L080225FC
	ldrh	r0, [r1, #4]
	ldr	r2, [sp, #0x64]
	cmp	r0, r2
	bne	.L080225FC
	cmp	r4, #0
	bne	.L080225E2
	mov	r3, sb
	movs	r0, #0xa
	ldrsh	r6, [r3, r0]
	movs	r2, #0xe
	ldrsh	r4, [r3, r2]
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r0, #0xe
	ldrsh	r3, [r1, r0]
	movs	r7, #1
	cmp	r5, #0
	beq	.L080225BC
	movs	r7, #4
.L080225BC:
	mov	r0, sb
	adds	r0, #0x20
	ldrb	r0, [r0]
	add	r1, sp, #0x14
	str	r1, [sp]
	str	r0, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080AB890
	adds	r2, r0, #0
	mov	r0, sb
	adds	r1, r7, #0
	bl	func_08022648
	movs	r0, #0x1e
	bl	func_080AB1C0
	adds	r4, r0, #1
.L080225E2:
	mov	r3, sl
	ldr	r2, [sp, #0x68]
	strh	r3, [r2]
	movs	r0, #0x7f
	ands	r5, r0
	ldrb	r1, [r2, #2]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r5
	strb	r0, [r2, #2]
	strb	r4, [r2, #3]
	b	.L08022628
.L080225FC:
	ldr	r1, [pc, #0x40]
	ldr	r0, [sp, #0x60]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	ldr	r1, [pc, #0x3c]
	ands	r0, r1
	str	r0, [sp, #0x60]
	add	r1, sp, #0x60
	adds	r0, r7, #0
	bl	sub_0809B758
	mov	r0, sb
	bl	func_080226E4
	adds	r1, r0, #0
	mov	r0, sb
	adds	r0, #0x20
	ldrb	r2, [r0]
	mov	r0, sb
	bl	func_08022648
.L08022628:
	mov	r0, sb
	add	r1, sp, #0x14
	bl	func_0801FF04
	add	sp, #0x74
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.size func_08022278, .-func_08022278

@ ============================================================
@ func_08022648   stan 0x080228B4   ours 0x08022648 (rom 0x022648)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08022648
	.type func_08022648, %function
func_08022648:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	bl	func_08022714
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08022662
	adds	r0, r4, #0
	bl	sub_08031F44
.L08022662:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r6
	beq	.L08022674
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_08031F2C
.L08022674:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08022738
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0801FE14
	adds	r0, r4, #0
	adds	r0, #0x38
	adds	r7, r0, #0
	ldrb	r0, [r7]
	cmp	r5, r0
	beq	.L080226DA
	movs	r6, #1
	rsbs	r6, r6, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B6E4
	movs	r1, #0
	cmp	r0, #0
	beq	.L080226A2
	movs	r1, #3
.L080226A2:
	cmp	r5, r1
	bne	.L080226C4
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L080226C4
	movs	r6, #8
.L080226C4:
	cmp	r6, #0
	blt	.L080226D4
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r2, #1
	bl	sub_08032118
	b	.L080226DA
.L080226D4:
	adds	r0, r4, #0
	bl	sub_0803215C
.L080226DA:
	strb	r5, [r7]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08022648, .-func_08022648

@ ============================================================
@ func_080226E4   stan 0x08022950   ours 0x080226E4 (rom 0x0226E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080226E4
	.type func_080226E4, %function
func_080226E4:
	push	{lr}
	ldr	r0, [r0, #0x34]
	ldr	r1, [r0, #0x24]
	cmp	r1, #0
	beq	.L080226F6
	cmp	r1, #1
	beq	.L080226FC
	movs	r0, #0
	b	.L0802270E
.L080226F6:
	adds	r0, #0x2a
	ldrb	r0, [r0]
	b	.L0802270E
.L080226FC:
	adds	r0, #0x2a
	ldrb	r1, [r0]
	movs	r0, #0x7f
	ands	r0, r1
	movs	r1, #1
	cmp	r0, #0
	beq	.L0802270C
	movs	r1, #4
.L0802270C:
	adds	r0, r1, #0
.L0802270E:
	pop	{r1}
	bx	r1
	.size func_080226E4, .-func_080226E4

@ ============================================================
@ func_08022714   stan 0x08022980   ours 0x08022714 (rom 0x022714)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08022714
	.type func_08022714, %function
func_08022714:
	push	{r4, r5, lr}
	adds	r4, r1, #0
	ldr	r5, [pc, #0x18]
	ldr	r0, [r0, #0x34]
	bl	sub_0809B6E4
	lsls	r1, r0, #2
	adds	r1, r1, r0
	adds	r1, r1, r4
	lsls	r1, r1, #1
	adds	r1, r1, r5
	ldrh	r0, [r1]
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080F02C8
	.size func_08022714, .-func_08022714

@ ============================================================
@ func_08022738   stan 0x080229A4   ours 0x08022738 (rom 0x022738)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08022738
	.type func_08022738, %function
func_08022738:
	push	{lr}
	cmp	r1, #1
	beq	.L08022742
	movs	r0, #0
	b	.L08022746
.L08022742:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L08022746:
	pop	{r1}
	bx	r1
	.word	0x47702001
	.size func_08022738, .-func_08022738

@ ============================================================
@ sub_08022750   no stan match   ours 0x08022750 (rom 0x022750)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08022750
	.type sub_08022750, %function
sub_08022750:
	push	{lr}
	ldr	r0, [r0, #0x34]
	bl	sub_0809AF44
	pop	{r1}
	bx	r1
	.word	0x1C04B530
	.word	0x88A02500
	.word	0xD10C2802
	.word	0xF0786B60
	.word	0x0600FBEB
	.word	0xD1062800
	.word	0xF0786B60
	.word	0x0600FBE1
	.word	0xD1002800
	.word	0x1C282501
	.word	0xBC02BC30
	.word	0x00004708
	.size sub_08022750, .-sub_08022750

@ ============================================================
@ sub_0802278C   no stan match   ours 0x0802278C (rom 0x02278C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802278C
	.type sub_0802278C, %function
sub_0802278C:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x6c]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x68]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	ldr	r0, [pc, #0x60]
	ands	r1, r0
	ldr	r0, [pc, #0x60]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B764
	adds	r0, r4, #0
	bl	func_080226E4
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08022648
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	ldr	r0, [r4, #0x34]
	bl	sub_0809B070
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	ldr	r0, [r4, #0x34]
	bl	sub_0809B6E4
	movs	r1, #0xa5
	cmp	r0, #1
	bne	.L080227FC
	movs	r1, #0xa6
.L080227FC:
	adds	r0, r4, #0
	bl	func_0801FE58
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0xFF7FFFFF
	.word	0x00FFFFFF
	.word	0x1C04B510
	.word	0xF0786B60
	.word	0x6B60FC1B
	.word	0xFB88F078
	.word	0x28000600
	.word	0x6B60D002
	.word	0xFC22F078
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0802278C, .-sub_0802278C

@ ============================================================
@ sub_08022840   no stan match   ours 0x08022840 (rom 0x022840)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08022840
	.type sub_08022840, %function
sub_08022840:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x6c]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x68]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x10
	orrs	r1, r0
	ldr	r0, [pc, #0x5c]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B764
	adds	r0, r4, #0
	bl	func_080226E4
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08022648
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	ldr	r0, [r4, #0x34]
	bl	sub_0809B070
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	ldr	r0, [r4, #0x34]
	bl	sub_0809B6E4
	movs	r1, #0xa5
	cmp	r0, #1
	bne	.L080228B2
	movs	r1, #0xa6
.L080228B2:
	adds	r0, r4, #0
	bl	func_0801FE58
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0x00FFFFFF
	.word	0x230AB510
	.word	0x240E5ECA
	.word	0x1FD15F0B
	.word	0x1F198001
	.word	0x32078041
	.word	0x33058082
	.word	0xBC1080C3
	.word	0x4710BC04
	.word	0x47702000
	.size sub_08022840, .-sub_08022840

@ ============================================================
@ func_080228F0   stan 0x08022B5C   ours 0x080228F0 (rom 0x0228F0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080228F0
	.type func_080228F0, %function
func_080228F0:
	push	{lr}
	cmp	r0, #0
	beq	.L080228FA
	cmp	r0, #1
	beq	.L080228FE
.L080228FA:
	movs	r0, #6
	b	.L08022900
.L080228FE:
	movs	r0, #7
.L08022900:
	pop	{r1}
	bx	r1
	.word	0xB084B5F0
	.word	0x6B781C07
	.word	0xFEEAF078
	.word	0x208C1C05
	.word	0xFE5EF7DD
	.word	0x1C281C06
	.word	0xFFE6F7FF
	.word	0x1C281C04
	.word	0xFFE4F7FF
	.word	0x90019400
	.word	0x95022500
	.word	0x7005A803
	.word	0x1C391C30
	.word	0x23092202
	.word	0xFC88F00F
	.word	0x6B781C04
	.word	0xFECEF078
	.word	0x28002100
	.word	0x2103D000
	.word	0x30381C38
	.word	0x42887800
	.word	0x6838D123
	.word	0x22A26801
	.word	0x18890052
	.word	0xF0B06809
	.word	0x7A80FBAF
	.word	0x0EC006C0
	.word	0x280E3806
	.word	0x1C20D915
	.word	0x21083070
	.word	0xFE12F03B
	.word	0x30841C20
	.word	0x70012101
	.word	0x70053002
	.word	0x70013001
	.word	0x338A1C23
	.word	0x78192202
	.word	0x42402004
	.word	0x43104008
	.word	0x1C207018
	.word	0xBCF0B004
	.word	0x4708BC02
	.size func_080228F0, .-func_080228F0

@ ============================================================
@ func_080229AC   stan 0x08022C18   ours 0x080229AC (rom 0x0229AC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080229AC
	.type func_080229AC, %function
func_080229AC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	mov	r0, sp
	adds	r1, r6, #0
	bl	sub_0809AB4C
	movs	r3, #0xac
	lsls	r3, r3, #2
	adds	r0, r4, #0
	adds	r1, r5, #0
	mov	r2, sp
	bl	sub_0801FDCC
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #0x14]
	str	r6, [r4, #0x34]
	adds	r0, r4, #0
	bl	func_0802310C
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_0802309C
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E5750
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684810
	.word	0x46686B6C
	.word	0xF00F1C29
	.word	0x1C20FA7D
	.word	0xF0784669
	.word	0x480CF8A5
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFB52F0B0
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7DD1C28
	.word	0xB002FDE9
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E5750
	.word	0x080E5690
	.word	0xB081B510
	.word	0x04091C04
	.word	0x4A0C0C09
	.word	0x40109800
	.word	0x490B4308
	.word	0x90004008
	.word	0x46696B60
	.word	0xFC88F078
	.word	0xF0001C20
	.word	0x1C01FB4F
	.word	0x30201C20
	.word	0x1C207802
	.word	0xFB10F000
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB0A8B4E0
	.word	0x68074680
	.word	0x46816B40
	.word	0x88924642
	.word	0x2A029224
	.word	0x7908D162
	.word	0xD05F2800
	.word	0xF0784648
	.word	0x1C05FA4F
	.word	0x21014648
	.word	0xFA7AF078
	.word	0xF0784648
	.word	0x1C04FA47
	.word	0xD8152DB3
	.word	0xD9132CB3
	.word	0x23A26838
	.word	0x18C0005B
	.word	0x1C386801
	.word	0xFAF4F0B0
	.word	0x28006800
	.word	0x4648D008
	.word	0xFA28F078
	.word	0x28000600
	.word	0x4648D102
	.word	0xFABCF078
	.word	0xD8172DEF
	.word	0xD9152CEF
	.word	0x26846838
	.word	0x19800076
	.word	0x230A4641
	.word	0x260E5ECA
	.word	0xA9125F8B
	.word	0x804B800A
	.word	0x1C386802
	.word	0xFAD6F0B0
	.word	0x28000600
	.word	0x4648D002
	.word	0xFBFEF078
	.word	0x42854843
	.word	0x4284D81E
	.word	0x6838D91C
	.word	0x004921A2
	.word	0x68011840
	.word	0xF0B01C38
	.word	0x6800FAC1
	.word	0xD1112800
	.word	0xF0784648
	.word	0x0600F9F5
	.word	0xD0072800
	.word	0xF0882064
	.word	0x281DFB31
	.word	0x4648D802
	.word	0xFA8AF078
	.word	0x21014648
	.word	0xF8B8F078
	.word	0xA8026839
	.word	0x1C396B4B
	.word	0xF0B09A24
	.word	0x4642FAA9
	.word	0xA8136951
	.word	0x464168CA
	.word	0xFAA0F0B0
	.word	0x99149813
	.word	0x91279026
	.word	0x2110AC05
	.word	0x2500468A
	.word	0x91052111
	.word	0x42402011
	.word	0x60A06060
	.word	0xA90A60E1
	.word	0xC84CA802
	.word	0x9826C14C
	.word	0x900D9927
	.word	0x4651910E
	.word	0x62E562A1
	.word	0x68386325
	.word	0x1C386C02
	.word	0xF0B02100
	.word	0x1C06FA7F
	.word	0x6C026838
	.word	0x214A1C38
	.word	0xFA78F0B0
	.word	0x2E001C05
	.word	0x88B0D00F
	.word	0x42909A24
	.word	0x6971D10B
	.word	0x1C20AC15
	.word	0x1C3168CA
	.word	0xFA6AF0B0
	.word	0x1C21A805
	.word	0xF0882200
	.word	0x2D00FC63
	.word	0x88A8D00F
	.word	0x42989B24
	.word	0x6969D10B
	.word	0x1C20AC17
	.word	0x1C2968CA
	.word	0xFA58F0B0
	.word	0x1C21A805
	.word	0xF0882200
	.word	0x4649FC51
	.word	0x28016A88
	.word	0xE0B7D100
	.word	0xDC052801
	.word	0xD00A2800
	.word	0x0000E208
	.word	0x0000012B
	.word	0xD1002802
	.word	0x2803E116
	.word	0xE185D100
	.word	0x222CE1FE
	.word	0x4692444A
	.word	0x8D9C464B
	.word	0xD0422C00
	.word	0x69B54646
	.word	0x270069F6
	.word	0xDA0B2D00
	.word	0x980F9907
	.word	0xDA0342C1
	.word	0xF088A805
	.word	0x9907FB85
	.word	0x42402010
	.word	0xDC294281
	.word	0xDD0B2D00
	.word	0x980F9908
	.word	0xDD044281
	.word	0xF088A805
	.word	0x9808FBB5
	.word	0x1C08E000
	.word	0xDD1B280F
	.word	0xDA0B2E00
	.word	0x980F9906
	.word	0xDA0342C1
	.word	0xF088A805
	.word	0x9906FB2D
	.word	0x42402010
	.word	0xDC0D4281
	.word	0xDD0C2E00
	.word	0x980F9905
	.word	0xDD044281
	.word	0xF088A805
	.word	0x9805FAE5
	.word	0x1C08E000
	.word	0xDC00280F
	.word	0x2F002701
	.word	0x2400D001
	.word	0x3C01E05D
	.word	0x4640E05B
	.word	0xF8EEF7FD
	.word	0x28000600
	.word	0x6838D055
	.word	0x004921A2
	.word	0x68011840
	.word	0xF0B01C38
	.word	0x7A80F9E5
	.word	0x0EC006C0
	.word	0x38062100
	.word	0xD900280E
	.word	0x00C82101
	.word	0x01401A40
	.word	0x18454909
	.word	0xF0784648
	.word	0x0600F913
	.word	0x00C10E00
	.word	0x008C1A09
	.word	0xF0784648
	.word	0x0600FADD
	.word	0xD0052800
	.word	0x30A81C20
	.word	0xE009182D
	.word	0x080F02DC
	.word	0xF0784648
	.word	0x00C1FD41
	.word	0x00C91A09
	.word	0x190D1869
	.word	0x21071C28
	.word	0xFA86F088
	.word	0x00B41C06
	.word	0x253C192C
	.word	0x436878A0
	.word	0xFA2CF088
	.word	0x43697861
	.word	0x4640180C
	.word	0x78053020
	.word	0xF0882004
	.word	0x1C01FA23
	.word	0xD0052900
	.word	0xD0032903
	.word	0xF0881C28
	.word	0x1C05FA29
	.word	0x1C314640
	.word	0xF0001C2A
	.word	0x4652F983
	.word	0x46537096
	.word	0xE155801C
	.word	0x302C4648
	.word	0x46499025
	.word	0x468A8D89
	.word	0xD0022900
	.word	0x42522201
	.word	0x464B4492
	.word	0x02486AD9
	.word	0x2D000E45
	.word	0x3D01D000
	.word	0x78C49825
	.word	0xD0002C00
	.word	0x46523C01
	.word	0xD0402A00
	.word	0x28000208
	.word	0x6838DA07
	.word	0x1C386C02
	.word	0xF0B0212D
	.word	0x1C01F973
	.word	0x1C31E000
	.word	0xD0322900
	.word	0x9B248888
	.word	0xD12E4298
	.word	0xD11F2C00
	.word	0x200A4647
	.word	0x220E5E3E
	.word	0x230A5EBC
	.word	0x270E5ECA
	.word	0x27015FCB
	.word	0xD0002D00
	.word	0x46402706
	.word	0x78003020
	.word	0x9100A905
	.word	0x1C309001
	.word	0xF0881C21
	.word	0x1C02FD33
	.word	0x1C394640
	.word	0xF934F000
	.word	0xF088201E
	.word	0x1C44F9C3
	.word	0x9A254653
	.word	0x207F8013
	.word	0x78914005
	.word	0x42402080
	.word	0x43284008
	.word	0x70D47090
	.word	0x4905E0FA
	.word	0x40089819
	.word	0x430821B4
	.word	0x40084903
	.word	0xA9199019
	.word	0x0000E063
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x342C464C
	.word	0x8DBD464F
	.word	0xD0002D00
	.word	0x88623D01
	.word	0xD0002A00
	.word	0x2D003A01
	.word	0x2E00D048
	.word	0x88B0D046
	.word	0x42889924
	.word	0x4647D142
	.word	0x5E3B200A
	.word	0x5E39200E
	.word	0x5E37200A
	.word	0x270E46BA
	.word	0x46575FF6
	.word	0x28001AF8
	.word	0x4240DA00
	.word	0xDC05280F
	.word	0x28001A70
	.word	0x4240DA00
	.word	0xDD2B280F
	.word	0xD00F2A00
	.word	0x5FE02704
	.word	0x28001AC0
	.word	0x4240DA00
	.word	0xDC1E280F
	.word	0x5FE02706
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC16280F
	.word	0x30204640
	.word	0xAA057800
	.word	0x90019200
	.word	0x46521C18
	.word	0xF0881C33
	.word	0x1C02FBBB
	.word	0x21014640
	.word	0xF8C8F000
	.word	0xF088201E
	.word	0x1C42F957
	.word	0x80A34653
	.word	0x802580E6
	.word	0xE0958062
	.word	0x981A490B
	.word	0x21B44008
	.word	0x490A4308
	.word	0x901A4008
	.word	0x4648A91A
	.word	0xFA20F078
	.word	0xF0004640
	.word	0x1C01F8E7
	.word	0x30204640
	.word	0x46407802
	.word	0xF8A8F000
	.word	0x0000E07E
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x362C464E
	.word	0x30204640
	.word	0x46477801
	.word	0x5EBC220A
	.word	0x5EFD230E
	.word	0x98241C07
	.word	0xD1212825
	.word	0xD11F2900
	.word	0xF7E9A81B
	.word	0x981BFF5D
	.word	0xA81C901C
	.word	0x5E812202
	.word	0x38081C28
	.word	0x28001A08
	.word	0x4240DA00
	.word	0xDC3F2807
	.word	0xF7E6A81D
	.word	0x981DFDA3
	.word	0xA81E901E
	.word	0x5EC22300
	.word	0x5E432102
	.word	0x46403310
	.word	0xF7FC2102
	.word	0xE02FFE2B
	.word	0x2A029A24
	.word	0x2901D12C
	.word	0xA81FD12A
	.word	0xFD8EF7E6
	.word	0x9020981F
	.word	0x1C01A820
	.word	0x5EC82300
	.word	0x28001B00
	.word	0x4240DA00
	.word	0xDC1B280F
	.word	0x5E092002
	.word	0x30081C28
	.word	0x28001A08
	.word	0x4240DA00
	.word	0xDC112807
	.word	0xF7E9A821
	.word	0x9921FF1F
	.word	0x6001A822
	.word	0x5E422100
	.word	0x5E432102
	.word	0x46403B20
	.word	0xF7FC2125
	.word	0x4648FDFD
	.word	0xF814F078
	.word	0x28008830
	.word	0x3801D002
	.word	0xE0138030
	.word	0xA9234A11
	.word	0x40106808
	.word	0x431022B4
	.word	0x40104A0F
	.word	0x46486008
	.word	0xF99EF078
	.word	0xF0004640
	.word	0x1C01F865
	.word	0x4640783A
	.word	0xF828F000
	.word	0xA9054640
	.word	0xFF58F7FC
	.word	0x31304641
	.word	0x70082000
	.word	0x8C904642
	.word	0xD0072800
	.word	0x84903801
	.word	0x0000E007
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x8CD84643
	.word	0x46468498
	.word	0x2A006932
	.word	0x6850D004
	.word	0x1C1068C1
	.word	0xF81EF0B0
	.word	0xBC38B028
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.size func_080229AC, .-func_080229AC

@ ============================================================
@ func_0802309C   stan 0x08023308   ours 0x0802309C (rom 0x02309C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802309C
	.type func_0802309C, %function
func_0802309C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	bl	func_08023148
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L080230B6
	adds	r0, r4, #0
	bl	sub_08031F44
.L080230B6:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r6
	beq	.L080230C8
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_08031F2C
.L080230C8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08023194
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0801FE14
	adds	r0, r4, #0
	adds	r0, #0x38
	adds	r6, r0, #0
	ldrb	r0, [r6]
	cmp	r5, r0
	beq	.L08023102
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r5, #4
	bne	.L080230EE
	movs	r1, #8
.L080230EE:
	cmp	r1, #0
	blt	.L080230FC
	adds	r0, r4, #0
	movs	r2, #1
	bl	sub_08032118
	b	.L08023102
.L080230FC:
	adds	r0, r4, #0
	bl	sub_0803215C
.L08023102:
	strb	r5, [r6]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0802309C, .-func_0802309C

@ ============================================================
@ func_0802310C   stan 0x08023378   ours 0x0802310C (rom 0x02310C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802310C
	.type func_0802310C, %function
func_0802310C:
	push	{lr}
	ldr	r0, [r0, #0x34]
	ldr	r1, [r0, #0x28]
	cmp	r1, #1
	beq	.L0802312E
	cmp	r1, #1
	bgt	.L08023120
	cmp	r1, #0
	beq	.L08023128
	b	.L08023124
.L08023120:
	cmp	r1, #3
	ble	.L08023142
.L08023124:
	movs	r0, #0
	b	.L08023144
.L08023128:
	adds	r0, #0x2e
	ldrb	r0, [r0]
	b	.L08023144
.L0802312E:
	adds	r0, #0x2e
	ldrb	r1, [r0]
	movs	r0, #0x7f
	ands	r0, r1
	movs	r1, #1
	cmp	r0, #0
	beq	.L0802313E
	movs	r1, #6
.L0802313E:
	adds	r0, r1, #0
	b	.L08023144
.L08023142:
	movs	r0, #1
.L08023144:
	pop	{r1}
	bx	r1
	.size func_0802310C, .-func_0802310C

@ ============================================================
@ func_08023148   stan 0x080233B4   ours 0x08023148 (rom 0x023148)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023148
	.type func_08023148, %function
func_08023148:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r6, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08023168
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2F4
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r6, r1, #0x1f
.L08023168:
	ldr	r7, [pc, #0xc]
	lsls	r5, r5, #1
	cmp	r6, #0
	beq	.L0802317C
	adds	r0, r5, #0
	adds	r0, #0x2a
	b	.L0802318A
	.word	0x049C0000
	.byte	0x0F
	.byte	0x08
.L0802317C:
	ldr	r0, [r4, #0x34]
	bl	sub_0809B7C8
	lsls	r1, r0, #3
	subs	r1, r1, r0
	lsls	r1, r1, #1
	adds	r0, r5, r1
.L0802318A:
	adds	r0, r7, r0
	ldrh	r0, [r0]
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08023148, .-func_08023148

@ ============================================================
@ func_08023194   stan 0x08023400   ours 0x08023194 (rom 0x023194)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023194
	.type func_08023194, %function
func_08023194:
	push	{lr}
	cmp	r1, #1
	beq	.L0802319E
	movs	r0, #0
	b	.L080231A2
.L0802319E:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L080231A2:
	pop	{r1}
	bx	r1
	.size func_08023194, .-func_08023194

@ ============================================================
@ sub_080231A8   no stan match   ours 0x080231A8 (rom 0x0231A8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080231A8
	.type sub_080231A8, %function
sub_080231A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldrh	r0, [r7]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L08023280
	ldr	r0, [r6, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08023280
	ldr	r0, [r6, #0x34]
	bl	sub_0809AC60
	mov	r8, r0
	bl	sub_0801FDAC
	movs	r1, #0xa
	ldrsh	r3, [r6, r1]
	ldrb	r1, [r7, #1]
	lsrs	r1, r1, #2
	ldrh	r2, [r7, #2]
	ldr	r4, [pc, #0x4c]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r1
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	subs	r2, r2, r3
	movs	r3, #0xe
	ldrsh	r5, [r6, r3]
	ldrb	r3, [r7, #3]
	lsrs	r3, r3, #2
	ldrh	r1, [r7, #4]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r3
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	subs	r1, r1, r5
	adds	r3, r2, #0
	muls	r3, r2, r3
	adds	r2, r3, #0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r2, r2, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	cmp	r2, r0
	bgt	.L08023280
	ldr	r0, [r6, #0x34]
	bl	sub_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08023234
	movs	r4, #0x1e
	b	.L08023244
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L08023234:
	ldr	r0, [r6, #0x34]
	bl	sub_0809AF3C
	lsls	r0, r0, #0x18
	movs	r4, #0x64
	cmp	r0, #0
	beq	.L08023244
	movs	r4, #0x46
.L08023244:
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, r4
	bhs	.L08023280
	mov	r3, r8
	lsls	r0, r3, #4
	subs	r0, r0, r3
	lsls	r0, r0, #6
	lsrs	r0, r0, #8
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp]
	ldr	r0, [r6, #0x34]
	mov	r1, sp
	bl	sub_0809B390
	adds	r0, r6, #0
	bl	func_0802310C
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_0802309C
.L08023280:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xB081B510
	.word	0x6B621C04
	.word	0x28036A90
	.word	0x490DD115
	.word	0x40089800
	.word	0x430821B4
	.word	0x4008490B
	.word	0x1C109000
	.word	0xF0784669
	.word	0x1C20F863
	.word	0xFF2AF7FF
	.word	0x1C201C01
	.word	0x78023020
	.word	0xF7FF1C20
	.word	0xB001FEEB
	.word	0xBC01BC10
	.word	0x00004700
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x47702001
	.size sub_080231A8, .-sub_080231A8

@ ============================================================
@ sub_080232DC   no stan match   ours 0x080232DC (rom 0x0232DC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080232DC
	.type sub_080232DC, %function
sub_080232DC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080232FC
	ldr	r0, [r4, #0x34]
	bl	sub_0809B840
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r5, r0, #0x1f
.L080232FC:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x6B40B500
	.word	0xFCAEF077
	.word	0x40482101
	.word	0x4708BC02
	.word	0x6B40B500
	.word	0xFA6EF078
	.word	0x4708BC02
	.word	0x6B40B500
	.word	0xFE0EF077
	.word	0x4708BC02
	.word	0x1C04B530
	.word	0x88A02500
	.word	0xD10C2802
	.word	0xF0776B60
	.word	0x0600FE03
	.word	0xD1062800
	.word	0xF0776B60
	.word	0x0600FDF9
	.word	0xD1002800
	.word	0x1C282501
	.word	0xBC02BC30
	.word	0x00004708
	.size sub_080232DC, .-sub_080232DC

@ ============================================================
@ sub_0802335C   no stan match   ours 0x0802335C (rom 0x02335C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802335C
	.type sub_0802335C, %function
sub_0802335C:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080233B2
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x60]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x5c]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B384
	adds	r0, r4, #0
	bl	func_0802310C
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_0802309C
.L080233B2:
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	ldr	r0, [r4, #0x34]
	bl	sub_0809B070
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xa2
	bl	func_0801FE58
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0xFF7FFFFF
	.word	0x00FFFFFF
	.word	0x6B40B500
	.word	0xFFA0F077
	.word	0x4700BC01
	.word	0x1C04B510
	.word	0xF0776B60
	.word	0x0600FC33
	.word	0xD1062800
	.word	0x21016B60
	.word	0xFC68F077
	.word	0xF0776B60
	.word	0x6B60FC4D
	.word	0xFD90F077
	.word	0x28000600
	.word	0x2064D007
	.word	0xFECCF087
	.word	0xD802281D
	.word	0xF0776B60
	.word	0x6B60FE25
	.word	0xFD86F077
	.word	0x28000600
	.word	0x1C20D108
	.word	0x22002101
	.word	0xFE68F00E
	.word	0x21A11C20
	.word	0xFD04F7FC
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_0802335C, .-sub_0802335C

@ ============================================================
@ sub_08023458   no stan match   ours 0x08023458 (rom 0x023458)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08023458
	.type sub_08023458, %function
sub_08023458:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r1, #1
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xa1
	bl	func_0801FE58
	ldr	r0, [r4, #0x34]
	bl	sub_0809B87C
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x1C04B510
	.word	0xF0776B60
	.word	0x6B60FDED
	.word	0xFD5AF077
	.word	0x28000600
	.word	0x6B60D002
	.word	0xFDF4F077
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_08023458, .-sub_08023458

@ ============================================================
@ sub_0802349C   no stan match   ours 0x0802349C (rom 0x02349C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802349C
	.type sub_0802349C, %function
sub_0802349C:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080234F4
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x60]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x5c]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x10
	orrs	r1, r0
	ldr	r0, [pc, #0x50]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B384
	adds	r0, r4, #0
	bl	func_0802310C
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_0802309C
.L080234F4:
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	ldr	r0, [r4, #0x34]
	bl	sub_0809B070
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xa2
	bl	func_0801FE58
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0x00FFFFFF
	.word	0xB081B570
	.word	0x1C0E1C04
	.word	0x6B601C15
	.word	0xFED8F077
	.word	0x28000600
	.word	0x2D3BD11C
	.word	0x1C25D91A
	.word	0x78283520
	.word	0xD00342B0
	.word	0x1C311C20
	.word	0xFCECF00E
	.word	0x9800490A
	.word	0x213C4008
	.word	0x90004308
	.word	0x46696B60
	.word	0xFF1CF077
	.word	0xF7FF1C20
	.word	0x1C01FDCF
	.word	0x1C20782A
	.word	0xFD92F7FF
	.word	0xBC70B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.size sub_0802349C, .-sub_0802349C

@ ============================================================
@ func_08023584   stan 0x080237F0   ours 0x08023584 (rom 0x023584)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023584
	.type func_08023584, %function
func_08023584:
	push	{lr}
	cmp	r0, #1
	bls	.L0802358E
	cmp	r0, #2
	beq	.L08023592
.L0802358E:
	movs	r0, #1
	b	.L08023594
.L08023592:
	movs	r0, #2
.L08023594:
	pop	{r1}
	bx	r1
	.size func_08023584, .-func_08023584

@ ============================================================
@ func_08023598   stan 0x08023804   ours 0x08023598 (rom 0x023598)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023598
	.type func_08023598, %function
func_08023598:
	push	{lr}
	cmp	r0, #1
	beq	.L080235AA
	cmp	r0, #1
	blo	.L080235A6
	cmp	r0, #2
	beq	.L080235AE
.L080235A6:
	movs	r0, #9
	b	.L080235B0
.L080235AA:
	movs	r0, #0xb
	b	.L080235B0
.L080235AE:
	movs	r0, #0xc
.L080235B0:
	pop	{r1}
	bx	r1
	.word	0x4646B570
	.word	0xB084B440
	.word	0x6B681C05
	.word	0xF902F078
	.word	0x208C1C06
	.word	0xF804F7DD
	.word	0x1C304680
	.word	0xFFD8F7FF
	.word	0x1C301C04
	.word	0xFFDEF7FF
	.word	0x90019400
	.word	0x96022600
	.word	0x7006A803
	.word	0x1C294640
	.word	0x230C2204
	.word	0xFE2EF00E
	.word	0x46A01C04
	.word	0x78283538
	.word	0xD1152804
	.word	0x30701C20
	.word	0xF03A2108
	.word	0x1C20FFCD
	.word	0x21013084
	.word	0x30027001
	.word	0x30017006
	.word	0x1C227001
	.word	0x2302328A
	.word	0x20047811
	.word	0x40084240
	.word	0x70104318
	.word	0xB0044640
	.word	0x4698BC08
	.word	0xBC02BC70
	.word	0x00004708
	.size func_08023598, .-func_08023598

@ ============================================================
@ func_0802363C   stan 0x080238A8   ours 0x0802363C (rom 0x02363C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802363C
	.type func_0802363C, %function
func_0802363C:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	mov	r0, sp
	adds	r1, r6, #0
	bl	sub_0809AB4C
	ldr	r3, [pc, #0x30]
	adds	r0, r4, #0
	adds	r1, r5, #0
	mov	r2, sp
	bl	sub_0801FDCC
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	str	r6, [r4, #0x34]
	adds	r0, r4, #0
	bl	func_08023DB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08023D44
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00000921
	.word	0x080E56C4
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684810
	.word	0x46686B6C
	.word	0xF00E1C29
	.word	0x1C20FC33
	.word	0xF0774669
	.word	0x480CFA5B
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFD08F0AF
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7DC1C28
	.word	0xB002FF9F
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E56C4
	.word	0x080E5690
	.word	0xB081B510
	.word	0x04091C04
	.word	0x4A0C0C09
	.word	0x40109800
	.word	0x490B4308
	.word	0x90004008
	.word	0x46696B60
	.word	0xFE3EF077
	.word	0xF0001C20
	.word	0x1C01FB59
	.word	0x30201C20
	.word	0x1C207802
	.word	0xFB1AF000
	.word	0xBC10B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB0A8B4E0
	.word	0x68074680
	.word	0x46816B40
	.word	0x88924642
	.word	0x2A029224
	.word	0x7908D162
	.word	0xD05F2800
	.word	0xF0774648
	.word	0x1C05FC05
	.word	0x21014648
	.word	0xFC30F077
	.word	0xF0774648
	.word	0x1C04FBFD
	.word	0xD8152DB3
	.word	0xD9132CB3
	.word	0x23A26838
	.word	0x18C0005B
	.word	0x1C386801
	.word	0xFCAAF0AF
	.word	0x28006800
	.word	0x4648D008
	.word	0xFBDEF077
	.word	0x28000600
	.word	0x4648D102
	.word	0xFC72F077
	.word	0xD8172DEF
	.word	0xD9152CEF
	.word	0x26846838
	.word	0x19800076
	.word	0x230A4641
	.word	0x260E5ECA
	.word	0xA9125F8B
	.word	0x804B800A
	.word	0x1C386802
	.word	0xFC8CF0AF
	.word	0x28000600
	.word	0x4648D002
	.word	0xFDB4F077
	.word	0x42854843
	.word	0x4284D81E
	.word	0x6838D91C
	.word	0x004921A2
	.word	0x68011840
	.word	0xF0AF1C38
	.word	0x6800FC77
	.word	0xD1112800
	.word	0xF0774648
	.word	0x0600FBAB
	.word	0xD0072800
	.word	0xF0872064
	.word	0x281DFCE7
	.word	0x4648D802
	.word	0xFC40F077
	.word	0x21014648
	.word	0xFA6EF077
	.word	0xA8026839
	.word	0x1C396B4B
	.word	0xF0AF9A24
	.word	0x4642FC5F
	.word	0xA8136951
	.word	0x464168CA
	.word	0xFC56F0AF
	.word	0x99149813
	.word	0x91279026
	.word	0x2110AC05
	.word	0x2500468A
	.word	0x91052111
	.word	0x42402011
	.word	0x60A06060
	.word	0xA90A60E1
	.word	0xC84CA802
	.word	0x9826C14C
	.word	0x900D9927
	.word	0x4651910E
	.word	0x62E562A1
	.word	0x68386325
	.word	0x1C386C02
	.word	0xF0AF2100
	.word	0x1C06FC35
	.word	0x6C026838
	.word	0x214A1C38
	.word	0xFC2EF0AF
	.word	0x2E001C05
	.word	0x88B0D00F
	.word	0x42909A24
	.word	0x6971D10B
	.word	0x1C20AC15
	.word	0x1C3168CA
	.word	0xFC20F0AF
	.word	0x1C21A805
	.word	0xF0872200
	.word	0x2D00FE19
	.word	0x88A8D00F
	.word	0x42989B24
	.word	0x6969D10B
	.word	0x1C20AC17
	.word	0x1C2968CA
	.word	0xFC0EF0AF
	.word	0x1C21A805
	.word	0xF0872200
	.word	0x4649FE07
	.word	0x28016A88
	.word	0xE0C1D100
	.word	0xDC052801
	.word	0xD00A2800
	.word	0x0000E212
	.word	0x0000012B
	.word	0xD1002802
	.word	0x2803E120
	.word	0xE18FD100
	.word	0x222CE208
	.word	0x4692444A
	.word	0x8D9C464B
	.word	0xD0422C00
	.word	0x69B54646
	.word	0x270069F6
	.word	0xDA0B2D00
	.word	0x980F9907
	.word	0xDA0342C1
	.word	0xF087A805
	.word	0x9907FD3B
	.word	0x42402010
	.word	0xDC294281
	.word	0xDD0B2D00
	.word	0x980F9908
	.word	0xDD044281
	.word	0xF087A805
	.word	0x9808FD6B
	.word	0x1C08E000
	.word	0xDD1B280F
	.word	0xDA0B2E00
	.word	0x980F9906
	.word	0xDA0342C1
	.word	0xF087A805
	.word	0x9906FCE3
	.word	0x42402010
	.word	0xDC0D4281
	.word	0xDD0C2E00
	.word	0x980F9905
	.word	0xDD044281
	.word	0xF087A805
	.word	0x9805FC9B
	.word	0x1C08E000
	.word	0xDC00280F
	.word	0x2F002701
	.word	0x2400D001
	.word	0x3C01E067
	.word	0x4640E065
	.word	0xFAA4F7FC
	.word	0x28000600
	.word	0x6838D05F
	.word	0x004921A2
	.word	0x68011840
	.word	0xF0AF1C38
	.word	0x7A80FB9B
	.word	0x0EC006C0
	.word	0x38062100
	.word	0xD900280E
	.word	0x00C82101
	.word	0x01401A40
	.word	0x18454909
	.word	0xF0774648
	.word	0x0600FAC9
	.word	0x00C10E00
	.word	0x008C1A09
	.word	0xF0774648
	.word	0x0600FC93
	.word	0xD0052800
	.word	0x30A81C20
	.word	0xE013182D
	.word	0x080F04D4
	.word	0xF0774648
	.word	0x0600FFAF
	.word	0xD0032800
	.word	0x30701C20
	.word	0xE007182D
	.word	0xF0774648
	.word	0x00C1FF93
	.word	0x00C91A09
	.word	0x190D1869
	.word	0x21071C28
	.word	0xFC32F087
	.word	0x00B41C06
	.word	0x253C192C
	.word	0x436878A0
	.word	0xFBD8F087
	.word	0x43697861
	.word	0x4640180C
	.word	0x78053020
	.word	0xF0872004
	.word	0x1C01FBCF
	.word	0xD0052900
	.word	0xD0032903
	.word	0xF0871C28
	.word	0x1C05FBD5
	.word	0x1C314640
	.word	0xF0001C2A
	.word	0x4652F983
	.word	0x46537096
	.word	0xE155801C
	.word	0x302C4648
	.word	0x46499025
	.word	0x468A8D89
	.word	0xD0022900
	.word	0x42522201
	.word	0x464B4492
	.word	0x02486AD9
	.word	0x2D000E45
	.word	0x3D01D000
	.word	0x78C49825
	.word	0xD0002C00
	.word	0x46523C01
	.word	0xD0402A00
	.word	0x28000208
	.word	0x6838DA07
	.word	0x1C386C02
	.word	0xF0AF212D
	.word	0x1C01FB1F
	.word	0x1C31E000
	.word	0xD0322900
	.word	0x9B248888
	.word	0xD12E4298
	.word	0xD11F2C00
	.word	0x200A4647
	.word	0x220E5E3E
	.word	0x230A5EBC
	.word	0x270E5ECA
	.word	0x27015FCB
	.word	0xD0002D00
	.word	0x46402706
	.word	0x78003020
	.word	0x9100A905
	.word	0x1C309001
	.word	0xF0871C21
	.word	0x1C02FEDF
	.word	0x1C394640
	.word	0xF934F000
	.word	0xF087201E
	.word	0x1C44FB6F
	.word	0x9A254653
	.word	0x207F8013
	.word	0x78914005
	.word	0x42402080
	.word	0x43284008
	.word	0x70D47090
	.word	0x4905E0FA
	.word	0x40089819
	.word	0x430821B4
	.word	0x40084903
	.word	0xA9199019
	.word	0x0000E063
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x342C464C
	.word	0x8DBD464F
	.word	0xD0002D00
	.word	0x88623D01
	.word	0xD0002A00
	.word	0x2D003A01
	.word	0x2E00D048
	.word	0x88B0D046
	.word	0x42889924
	.word	0x4647D142
	.word	0x5E3B200A
	.word	0x5E39200E
	.word	0x5E37200A
	.word	0x270E46BA
	.word	0x46575FF6
	.word	0x28001AF8
	.word	0x4240DA00
	.word	0xDC05280F
	.word	0x28001A70
	.word	0x4240DA00
	.word	0xDD2B280F
	.word	0xD00F2A00
	.word	0x5FE02704
	.word	0x28001AC0
	.word	0x4240DA00
	.word	0xDC1E280F
	.word	0x5FE02706
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC16280F
	.word	0x30204640
	.word	0xAA057800
	.word	0x90019200
	.word	0x46521C18
	.word	0xF0871C33
	.word	0x1C02FD67
	.word	0x21014640
	.word	0xF8C8F000
	.word	0xF087201E
	.word	0x1C42FB03
	.word	0x80A34653
	.word	0x802580E6
	.word	0xE0958062
	.word	0x981A490B
	.word	0x21B44008
	.word	0x490A4308
	.word	0x901A4008
	.word	0x4648A91A
	.word	0xFBCCF077
	.word	0xF0004640
	.word	0x1C01F8E7
	.word	0x30204640
	.word	0x46407802
	.word	0xF8A8F000
	.word	0x0000E07E
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x362C464E
	.word	0x30204640
	.word	0x46477801
	.word	0x5EBC220A
	.word	0x5EFD230E
	.word	0x98241C07
	.word	0xD1212825
	.word	0xD11F2900
	.word	0xF7E9A81B
	.word	0x981BF909
	.word	0xA81C901C
	.word	0x5E812202
	.word	0x38081C28
	.word	0x28001A08
	.word	0x4240DA00
	.word	0xDC3F2807
	.word	0xF7E5A81D
	.word	0x981DFF4F
	.word	0xA81E901E
	.word	0x5EC22300
	.word	0x5E432102
	.word	0x46403310
	.word	0xF7FB2102
	.word	0xE02FFFD7
	.word	0x2A029A24
	.word	0x2901D12C
	.word	0xA81FD12A
	.word	0xFF3AF7E5
	.word	0x9020981F
	.word	0x1C01A820
	.word	0x5EC82300
	.word	0x28001B00
	.word	0x4240DA00
	.word	0xDC1B280F
	.word	0x5E092002
	.word	0x30081C28
	.word	0x28001A08
	.word	0x4240DA00
	.word	0xDC112807
	.word	0xF7E9A821
	.word	0x9921F8CB
	.word	0x6001A822
	.word	0x5E422100
	.word	0x5E432102
	.word	0x46403B20
	.word	0xF7FB2125
	.word	0x4648FFA9
	.word	0xF9C0F077
	.word	0x28008830
	.word	0x3801D002
	.word	0xE0138030
	.word	0xA9234A11
	.word	0x40106808
	.word	0x431022B4
	.word	0x40104A0F
	.word	0x46486008
	.word	0xFB4AF077
	.word	0xF0004640
	.word	0x1C01F865
	.word	0x4640783A
	.word	0xF828F000
	.word	0xA9054640
	.word	0xF904F7FC
	.word	0x31304641
	.word	0x70082000
	.word	0x8C904642
	.word	0xD0072800
	.word	0x84903801
	.word	0x0000E007
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x8CD84643
	.word	0x46468498
	.word	0x2A006932
	.word	0x6850D004
	.word	0x1C1068C1
	.word	0xF9CAF0AF
	.word	0xBC38B028
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.size func_0802363C, .-func_0802363C

@ ============================================================
@ func_08023D44   stan 0x08023FB0   ours 0x08023D44 (rom 0x023D44)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023D44
	.type func_08023D44, %function
func_08023D44:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	bl	func_08023DF0
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08023D5E
	adds	r0, r4, #0
	bl	sub_08031F44
.L08023D5E:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r6
	beq	.L08023D70
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	sub_08031F2C
.L08023D70:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08023E50
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0801FE14
	adds	r0, r4, #0
	adds	r0, #0x38
	adds	r6, r0, #0
	ldrb	r0, [r6]
	cmp	r5, r0
	beq	.L08023DAA
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r5, #4
	bne	.L08023D96
	movs	r1, #8
.L08023D96:
	cmp	r1, #0
	blt	.L08023DA4
	adds	r0, r4, #0
	movs	r2, #1
	bl	sub_08032118
	b	.L08023DAA
.L08023DA4:
	adds	r0, r4, #0
	bl	sub_0803215C
.L08023DAA:
	strb	r5, [r6]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08023D44, .-func_08023D44

@ ============================================================
@ func_08023DB4   stan 0x08024020   ours 0x08023DB4 (rom 0x023DB4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023DB4
	.type func_08023DB4, %function
func_08023DB4:
	push	{lr}
	ldr	r0, [r0, #0x34]
	ldr	r1, [r0, #0x28]
	cmp	r1, #1
	beq	.L08023DD6
	cmp	r1, #1
	bgt	.L08023DC8
	cmp	r1, #0
	beq	.L08023DD0
	b	.L08023DCC
.L08023DC8:
	cmp	r1, #3
	ble	.L08023DEA
.L08023DCC:
	movs	r0, #0
	b	.L08023DEC
.L08023DD0:
	adds	r0, #0x2e
	ldrb	r0, [r0]
	b	.L08023DEC
.L08023DD6:
	adds	r0, #0x2e
	ldrb	r1, [r0]
	movs	r0, #0x7f
	ands	r0, r1
	movs	r1, #1
	cmp	r0, #0
	beq	.L08023DE6
	movs	r1, #6
.L08023DE6:
	adds	r0, r1, #0
	b	.L08023DEC
.L08023DEA:
	movs	r0, #1
.L08023DEC:
	pop	{r1}
	bx	r1
	.size func_08023DB4, .-func_08023DB4

@ ============================================================
@ func_08023DF0   stan 0x0802405C   ours 0x08023DF0 (rom 0x023DF0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023DF0
	.type func_08023DF0, %function
func_08023DF0:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r6, #0
	ldr	r0, [r5, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08023E10
	ldr	r0, [r5, #0x34]
	bl	sub_0809B2F4
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r6, r1, #0x1f
.L08023E10:
	ldr	r7, [pc, #0xc]
	lsls	r4, r4, #1
	cmp	r6, #0
	beq	.L08023E24
	adds	r0, r4, #0
	adds	r0, #0x2a
	b	.L08023E44
	.word	0x06940000
	.byte	0x0F
	.byte	0x08
.L08023E24:
	ldr	r0, [r5, #0x34]
	bl	sub_0809B938
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08023E36
	adds	r0, r4, #0
	adds	r0, #0x1c
	b	.L08023E44
.L08023E36:
	ldr	r0, [r5, #0x34]
	bl	sub_0809B914
	lsls	r1, r0, #3
	subs	r1, r1, r0
	lsls	r1, r1, #1
	adds	r0, r4, r1
.L08023E44:
	adds	r0, r7, r0
	ldrh	r0, [r0]
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08023DF0, .-func_08023DF0

@ ============================================================
@ func_08023E50   stan 0x080240BC   ours 0x08023E50 (rom 0x023E50)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08023E50
	.type func_08023E50, %function
func_08023E50:
	push	{lr}
	cmp	r1, #1
	beq	.L08023E5A
	movs	r0, #0
	b	.L08023E5E
.L08023E5A:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L08023E5E:
	pop	{r1}
	bx	r1
	.size func_08023E50, .-func_08023E50

@ ============================================================
@ sub_08023E64   no stan match   ours 0x08023E64 (rom 0x023E64)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08023E64
	.type sub_08023E64, %function
sub_08023E64:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	ldrh	r0, [r7]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L08023F38
	ldr	r0, [r6, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08023F38
	ldr	r0, [r6, #0x34]
	bl	sub_0809AC60
	bl	sub_0801FDAC
	movs	r1, #0xa
	ldrsh	r3, [r6, r1]
	ldrb	r1, [r7, #1]
	lsrs	r1, r1, #2
	ldrh	r2, [r7, #2]
	ldr	r4, [pc, #0x48]
	ands	r2, r4
	lsls	r2, r2, #6
	orrs	r2, r1
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	subs	r2, r2, r3
	movs	r3, #0xe
	ldrsh	r5, [r6, r3]
	ldrb	r3, [r7, #3]
	lsrs	r3, r3, #2
	ldrh	r1, [r7, #4]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r3
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	subs	r1, r1, r5
	adds	r3, r2, #0
	muls	r3, r2, r3
	adds	r2, r3, #0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r2, r2, r1
	adds	r1, r0, #0
	muls	r1, r0, r1
	adds	r0, r1, #0
	cmp	r2, r0
	bgt	.L08023F38
	ldr	r0, [r6, #0x34]
	bl	sub_0809AF44
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08023EE8
	movs	r4, #0x1e
	b	.L08023EF8
	.word	0x000003FF
.L08023EE8:
	ldr	r0, [r6, #0x34]
	bl	sub_0809AF3C
	lsls	r0, r0, #0x18
	movs	r4, #0x64
	cmp	r0, #0
	beq	.L08023EF8
	movs	r4, #0x46
.L08023EF8:
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, r4
	bhs	.L08023F38
	ldr	r0, [r6, #0x34]
	bl	sub_0809AC60
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #6
	lsrs	r1, r1, #8
	movs	r3, #0xf0
	lsls	r3, r3, #1
	adds	r1, r1, r3
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	str	r1, [sp]
	ldr	r0, [r6, #0x34]
	mov	r1, sp
	bl	sub_0809B390
	adds	r0, r6, #0
	bl	func_08023DB4
	adds	r1, r0, #0
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r6, #0
	bl	func_08023D44
.L08023F38:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xB081B510
	.word	0x6B621C04
	.word	0x28036A90
	.word	0x490DD115
	.word	0x40089800
	.word	0x430821B4
	.word	0x4008490B
	.word	0x1C109000
	.word	0xF0774669
	.word	0x1C20FA09
	.word	0xFF24F7FF
	.word	0x1C201C01
	.word	0x78023020
	.word	0xF7FF1C20
	.word	0xB001FEE5
	.word	0xBC01BC10
	.word	0x00004700
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x47702001
	.size sub_08023E64, .-sub_08023E64

@ ============================================================
@ sub_08023F90   no stan match   ours 0x08023F90 (rom 0x023F90)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08023F90
	.type sub_08023F90, %function
sub_08023F90:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08023FB0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B980
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r0, r0, #0
	lsrs	r5, r0, #0x1f
.L08023FB0:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x6B40B500
	.word	0xFE54F076
	.word	0x40482101
	.word	0x4708BC02
	.word	0x6B40B500
	.word	0xFCC0F077
	.word	0x4708BC02
	.word	0x6B40B500
	.word	0xFFB4F076
	.word	0x4708BC02
	.word	0x1C04B530
	.word	0x88A02500
	.word	0xD10C2802
	.word	0xF0766B60
	.word	0x0600FFA9
	.word	0xD1062800
	.word	0xF0766B60
	.word	0x0600FF9F
	.word	0xD1002800
	.word	0x1C282501
	.word	0xBC02BC30
	.word	0x00004708
	.size sub_08023F90, .-sub_08023F90

@ ============================================================
@ sub_08024010   no stan match   ours 0x08024010 (rom 0x024010)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08024010
	.type sub_08024010, %function
sub_08024010:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08024066
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x60]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x5c]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B384
	adds	r0, r4, #0
	bl	func_08023DB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08023D44
.L08024066:
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	ldr	r0, [r4, #0x34]
	bl	sub_0809B070
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xa4
	bl	func_0801FE58
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0xFF7FFFFF
	.word	0x00FFFFFF
	.word	0x6B40B500
	.word	0xF946F077
	.word	0x4700BC01
	.word	0x1C04B510
	.word	0xF0766B60
	.word	0x0600FDD9
	.word	0xD1062800
	.word	0x21016B60
	.word	0xFE0EF076
	.word	0xF0766B60
	.word	0x6B60FDF3
	.word	0xFF36F076
	.word	0x28000600
	.word	0x2064D007
	.word	0xF872F087
	.word	0xD802281D
	.word	0xF0766B60
	.word	0x6B60FFCB
	.word	0xFF2CF076
	.word	0x28000600
	.word	0x1C20D108
	.word	0x22002101
	.word	0xF80EF00E
	.word	0x21A31C20
	.word	0xFEAAF7FB
	.word	0xBC01BC10
	.word	0x00004700
	.size sub_08024010, .-sub_08024010

@ ============================================================
@ sub_0802410C   no stan match   ours 0x0802410C (rom 0x02410C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802410C
	.type sub_0802410C, %function
sub_0802410C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r1, #1
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xa3
	bl	func_0801FE58
	ldr	r0, [r4, #0x34]
	bl	sub_0809B9BC
	adds	r5, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x38
	ldrb	r1, [r0]
	adds	r0, r4, #0
	bl	func_08023DF0
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08024142
	adds	r0, r4, #0
	bl	sub_08031F44
.L08024142:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size sub_0802410C, .-sub_0802410C

@ ============================================================
@ sub_0802414C   no stan match   ours 0x0802414C (rom 0x02414C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802414C
	.type sub_0802414C, %function
sub_0802414C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B05C
	ldr	r0, [r4, #0x34]
	bl	sub_0809AF3C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08024168
	ldr	r0, [r4, #0x34]
	bl	sub_0809B07C
.L08024168:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size sub_0802414C, .-sub_0802414C

@ ============================================================
@ sub_08024170   no stan match   ours 0x08024170 (rom 0x024170)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08024170
	.type sub_08024170, %function
sub_08024170:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	bl	sub_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080241C8
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x60]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x5c]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x10
	orrs	r1, r0
	ldr	r0, [pc, #0x50]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	sub_0809B384
	adds	r0, r4, #0
	bl	func_08023DB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r4, #0
	bl	func_08023D44
.L080241C8:
	ldr	r0, [r4, #0x34]
	movs	r1, #0xa
	bl	sub_0809AD14
	ldr	r0, [r4, #0x34]
	bl	sub_0809B070
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	sub_08032118
	adds	r0, r4, #0
	movs	r1, #0xa4
	bl	func_0801FE58
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0x00FFFFFF
	.word	0xB081B570
	.word	0x1C0E1C04
	.word	0x6B601C15
	.word	0xF86EF077
	.word	0x28000600
	.word	0x2D3BD11C
	.word	0x1C25D91A
	.word	0x78283520
	.word	0xD00342B0
	.word	0x1C311C20
	.word	0xFE82F00D
	.word	0x9800490A
	.word	0x213C4008
	.word	0x90004308
	.word	0x46696B60
	.word	0xF8B2F077
	.word	0xF7FF1C20
	.word	0x1C01FDB9
	.word	0x1C20782A
	.word	0xFD7CF7FF
	.word	0xBC70B001
	.word	0x4700BC01
	.word	0xFFFF0000
	.size sub_08024170, .-sub_08024170

@ ============================================================
@ func_08024258   stan 0x080244C4   ours 0x08024258 (rom 0x024258)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024258
	.type func_08024258, %function
func_08024258:
	push	{lr}
	cmp	r0, #0
	beq	.L08024262
	cmp	r0, #1
	beq	.L08024266
.L08024262:
	movs	r0, #1
	b	.L08024268
.L08024266:
	movs	r0, #2
.L08024268:
	pop	{r1}
	bx	r1
	.size func_08024258, .-func_08024258

@ ============================================================
@ func_0802426C   stan 0x080244D8   ours 0x0802426C (rom 0x02426C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802426C
	.type func_0802426C, %function
func_0802426C:
	push	{lr}
	cmp	r0, #0
	beq	.L08024276
	cmp	r0, #1
	beq	.L0802427A
.L08024276:
	movs	r0, #0xa
	b	.L0802427C
.L0802427A:
	movs	r0, #0xd
.L0802427C:
	pop	{r1}
	bx	r1
	.word	0x4646B570
	.word	0xB084B440
	.word	0x6B681C05
	.word	0xFB42F077
	.word	0x208C1C06
	.word	0xF99EF7DC
	.word	0x1C304680
	.word	0xFFDCF7FF
	.word	0x1C301C04
	.word	0xFFE2F7FF
	.word	0x90019400
	.word	0x96022600
	.word	0x7006A803
	.word	0x1C294640
	.word	0x230B2204
	.word	0xFFC8F00D
	.word	0x46A01C04
	.word	0x78283538
	.word	0xD1152804
	.word	0x30701C20
	.word	0xF03A2108
	.word	0x1C20F967
	.word	0x21013084
	.word	0x30027001
	.word	0x30017006
	.word	0x1C227001
	.word	0x2302328A
	.word	0x20047811
	.word	0x40084240
	.word	0x70104318
	.word	0xB0044640
	.word	0x4698BC08
	.word	0xBC02BC70
	.word	0x00004708
	.word	0x80031FCB
	.word	0x80431F13
	.word	0x80813107
	.word	0x80C23205
	.word	0x00004770
	.word	0x80031FCB
	.word	0x80431F13
	.word	0x80813107
	.word	0x80C23205
	.word	0x00004770
	.size func_0802426C, .-func_0802426C

@ ============================================================
@ sub_08024330   no stan match   ours 0x08024330 (rom 0x024330)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08024330
	.type sub_08024330, %function
sub_08024330:
	push	{lr}
	adds	r2, r0, #0
	adds	r1, r2, #0
	adds	r1, #0x30
	movs	r0, #0
	strb	r0, [r1]
	ldrh	r0, [r2, #0x24]
	cmp	r0, #0
	beq	.L08024346
	subs	r0, #1
	b	.L08024348
.L08024346:
	ldrh	r0, [r2, #0x26]
.L08024348:
	strh	r0, [r2, #0x24]
	ldr	r2, [r2, #0x10]
	cmp	r2, #0
	beq	.L0802435A
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L0802435A:
	pop	{r0}
	bx	r0
	.word	0x80031FCB
	.word	0x3B091C13
	.word	0x31078043
	.word	0x32058081
	.word	0x477080C2
	.size sub_08024330, .-sub_08024330

@ ============================================================
@ func_08024374   stan 0x080245E0   ours 0x08024374 (rom 0x024374)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024374
	.type func_08024374, %function
func_08024374:
	push	{lr}
	subs	r0, #0x32
	cmp	r0, #0x13
	bhi	.L0802444A
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0802438C
	.word	0x080243DC
	.word	0x080243E0
	.word	0x080243E4
	.word	0x080243E8
	.word	0x080243EC
	.word	0x080243F0
	.word	0x080243F4
	.word	0x080243F8
	.word	0x080243FC
	.word	0x08024400
	.word	0x08024404
	.word	0x08024408
	.word	0x0802440C
	.word	0x08024410
	.word	0x08024414
	.word	0x08024418
	.word	0x0802441C
	.word	0x08024420
	.word	0x08024424
	.word	0x08024446
	.word	0xE0352000
	.word	0xE0332001
	.word	0xE0312002
	.word	0xE02F2003
	.word	0xE02D2004
	.word	0xE02B2005
	.word	0xE0292006
	.word	0xE0272007
	.word	0xE0252008
	.word	0xE0232009
	.word	0xE021200A
	.word	0xE01F200B
	.word	0xE01D200C
	.word	0xE01B200D
	.word	0xE019200E
	.word	0xE0172014
	.word	0xE015200F
	.word	0xE0132010
	.word	0xFABAF0AC
	.word	0x008921FA
	.word	0xF92CF0AC
	.word	0xF0AC210A
	.word	0x0600F925
	.word	0x28040E00
	.word	0x2012D801
	.word	0x2011E004
	.word	0x2013E002
	.byte	0x00
	.byte	0xE0
.L0802444A:
	movs	r0, #0x15
	pop	{r1}
	bx	r1
	.size func_08024374, .-func_08024374

@ ============================================================
@ func_08024450   stan 0x080246BC   ours 0x08024450 (rom 0x024450)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024450
	.type func_08024450, %function
func_08024450:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r1, #0
	bl	sub_0800DB10
	subs	r0, #0x20
	cmp	r0, #7
	bhi	.L080244B0
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08024470
	.word	0x08024490
	.word	0x08024494
	.word	0x08024498
	.word	0x0802449C
	.word	0x080244A0
	.word	0x080244A4
	.word	0x080244A4
	.word	0x080244A8
	.word	0xE00A2000
	.word	0xE0082001
	.word	0xE0062002
	.word	0xE0042003
	.word	0xE0022004
	.word	0xE0002005
	.word	0x42A02006
	.word	0x1C04D900
.L080244B0:
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08024450, .-func_08024450

@ ============================================================
@ func_080244B8   stan 0x08024724   ours 0x080244B8 (rom 0x0244B8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080244B8
	.type func_080244B8, %function
func_080244B8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	adds	r7, r0, #0
	str	r1, [sp, #0x40]
	adds	r6, r2, #0
	adds	r0, r1, #0
	adds	r1, r6, #0
	bl	func_080ABAA8
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080244DC
	b	.L080246F0
.L080244DC:
	movs	r0, #6
	ldrsh	r4, [r6, r0]
	subs	r0, r4, #1
	movs	r1, #7
	ands	r0, r1
	mvns	r0, r0
	mov	sb, r0
	mov	r3, sb
	str	r3, [sp, #0x44]
	ldrh	r2, [r6, #2]
	adds	r0, r1, #0
	ands	r0, r2
	movs	r2, #8
	subs	r0, r2, r0
	str	r0, [sp, #0x4c]
	str	r0, [sp, #0x48]
	movs	r0, #4
	ldrsh	r5, [r6, r0]
	subs	r0, r5, #1
	ands	r0, r1
	mvns	r0, r0
	mov	r8, r0
	mov	r3, r8
	str	r3, [sp, #0x50]
	ldrh	r0, [r6]
	ands	r1, r0
	subs	r2, r2, r1
	mov	sl, r2
	mov	r0, sl
	str	r0, [sp, #0x54]
	movs	r1, #0
	ldrsh	r3, [r6, r1]
	movs	r0, #2
	ldrsh	r1, [r6, r0]
	mov	r2, sp
	mov	r0, sp
	strh	r3, [r0]
	add	r1, sb
	strh	r1, [r2, #2]
	strh	r5, [r2, #4]
	add	r4, sb
	strh	r4, [r2, #6]
	ldr	r0, [sp, #0x40]
	mov	r1, sp
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	beq	.L0802454E
	movs	r0, #0
	strh	r0, [r7]
	mov	r3, sb
	strh	r3, [r7, #2]
	b	.L080246F4
.L0802454E:
	movs	r0, #0
	ldrsh	r3, [r6, r0]
	movs	r1, #2
	ldrsh	r0, [r6, r1]
	movs	r1, #4
	ldrsh	r4, [r6, r1]
	movs	r1, #6
	ldrsh	r2, [r6, r1]
	add	r1, sp, #8
	strh	r3, [r1]
	ldr	r3, [sp, #0x4c]
	adds	r0, r3, r0
	strh	r0, [r1, #2]
	strh	r4, [r1, #4]
	adds	r2, r3, r2
	strh	r2, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x58]
	cmp	r0, #0
	beq	.L0802458C
	strh	r5, [r7]
	add	r3, sp, #0x4c
	ldrh	r3, [r3]
	strh	r3, [r7, #2]
	b	.L080246F4
.L0802458C:
	movs	r5, #0
	ldrsh	r0, [r6, r5]
	movs	r1, #2
	ldrsh	r3, [r6, r1]
	movs	r5, #4
	ldrsh	r2, [r6, r5]
	movs	r1, #6
	ldrsh	r4, [r6, r1]
	add	r1, sp, #0x10
	add	r0, r8
	strh	r0, [r1]
	strh	r3, [r1, #2]
	add	r2, r8
	strh	r2, [r1, #4]
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r3, #1
	eors	r0, r3
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	beq	.L080245C6
	mov	r5, r8
	strh	r5, [r7]
	add	r0, sp, #0x58
	ldrh	r0, [r0]
	b	.L080246F2
.L080245C6:
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r1, #2
	ldrsh	r3, [r6, r1]
	movs	r1, #4
	ldrsh	r2, [r6, r1]
	movs	r1, #6
	ldrsh	r4, [r6, r1]
	add	r1, sp, #0x18
	add	r0, sl
	strh	r0, [r1]
	strh	r3, [r1, #2]
	add	r2, sl
	strh	r2, [r1, #4]
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r3, #1
	eors	r0, r3
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080245FC
	mov	r0, sl
	strh	r0, [r7]
	strh	r5, [r7, #2]
	b	.L080246F4
.L080245FC:
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r3, #2
	ldrsh	r2, [r6, r3]
	movs	r5, #4
	ldrsh	r3, [r6, r5]
	movs	r1, #6
	ldrsh	r4, [r6, r1]
	add	r1, sp, #0x20
	add	r0, r8
	strh	r0, [r1]
	add	r2, sb
	strh	r2, [r1, #2]
	add	r3, r8
	strh	r3, [r1, #4]
	add	r4, sb
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r3, #1
	eors	r0, r3
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08024636
	mov	r5, r8
	strh	r5, [r7]
	mov	r0, sb
	b	.L080246F2
.L08024636:
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r3, #2
	ldrsh	r2, [r6, r3]
	movs	r5, #4
	ldrsh	r3, [r6, r5]
	movs	r1, #6
	ldrsh	r4, [r6, r1]
	add	r1, sp, #0x28
	add	r0, sl
	strh	r0, [r1]
	ldr	r5, [sp, #0x44]
	adds	r2, r5, r2
	strh	r2, [r1, #2]
	add	r3, sl
	strh	r3, [r1, #4]
	adds	r4, r5, r4
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08024672
	mov	r3, sl
	strh	r3, [r7]
	strh	r5, [r7, #2]
	b	.L080246F4
.L08024672:
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r3, #2
	ldrsh	r2, [r6, r3]
	movs	r5, #4
	ldrsh	r3, [r6, r5]
	movs	r1, #6
	ldrsh	r4, [r6, r1]
	add	r1, sp, #0x30
	ldr	r5, [sp, #0x50]
	adds	r0, r5, r0
	strh	r0, [r1]
	ldr	r0, [sp, #0x4c]
	adds	r2, r0, r2
	strh	r2, [r1, #2]
	adds	r3, r5, r3
	strh	r3, [r1, #4]
	adds	r4, r0, r4
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080246AE
	strh	r5, [r7]
	add	r5, sp, #0x4c
	b	.L080246EA
.L080246AE:
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r3, #2
	ldrsh	r2, [r6, r3]
	movs	r5, #4
	ldrsh	r3, [r6, r5]
	movs	r1, #6
	ldrsh	r4, [r6, r1]
	add	r1, sp, #0x38
	ldr	r5, [sp, #0x54]
	adds	r0, r5, r0
	strh	r0, [r1]
	ldr	r0, [sp, #0x48]
	adds	r2, r0, r2
	strh	r2, [r1, #2]
	adds	r3, r5, r3
	strh	r3, [r1, #4]
	adds	r4, r0, r4
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x40]
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080246F0
	strh	r5, [r7]
	add	r5, sp, #0x48
.L080246EA:
	ldrh	r5, [r5]
	strh	r5, [r7, #2]
	b	.L080246F4
.L080246F0:
	strh	r0, [r7]
.L080246F2:
	strh	r0, [r7, #2]
.L080246F4:
	adds	r0, r7, #0
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080244B8, .-func_080244B8

@ ============================================================
@ func_08024708   stan 0x08024974   ours 0x08024708 (rom 0x024708)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024708
	.type func_08024708, %function
func_08024708:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r4, r2, #0
	bl	func_0802B69C
	ldr	r0, [pc, #0xf0]
	str	r0, [r7, #0x14]
	str	r4, [r7, #0x34]
	ldr	r0, [pc, #0xec]
	adds	r4, r4, r0
	str	r4, [r7, #0x38]
	adds	r0, r7, #0
	adds	r0, #0x3c
	movs	r4, #0
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	adds	r1, r7, #0
	adds	r1, #0x3f
	movs	r0, #0xf
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x40
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	adds	r0, #1
	strb	r4, [r0]
	adds	r0, #2
	movs	r5, #0
	strh	r4, [r0]
	adds	r6, r7, #0
	adds	r6, #0x60
	ldr	r0, [pc, #0xbc]
	str	r0, [r7, #0x60]
	strh	r4, [r6, #4]
	adds	r0, r7, #0
	adds	r0, #0x68
	bl	sub_0800EFCC
	strb	r5, [r6, #0xc]
	strb	r5, [r6, #0xd]
	movs	r0, #0x3b
	str	r0, [r6, #0x10]
	strb	r5, [r6, #0x14]
	adds	r0, r7, #0
	adds	r0, #0x78
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r1, r7, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x94]
	strh	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x80
	str	r4, [r0]
	adds	r0, #8
	strb	r5, [r0]
	strb	r5, [r0, #1]
	str	r4, [r0, #4]
	str	r4, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	str	r4, [r0, #0x18]
	adds	r1, #0x28
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0xa6
	strh	r4, [r0]
	adds	r0, #2
	movs	r1, #1
	rsbs	r1, r1, #0
	str	r1, [r0]
	adds	r0, #4
	str	r1, [r0]
	adds	r0, #4
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r1, r7, #0
	adds	r1, #0xb2
	movs	r0, #0x64
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0xb3
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, #0xc
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	adds	r0, r7, #0
	bl	sub_0802C070
	adds	r0, r7, #0
	bl	func_0802CEEC
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	ldrh	r0, [r7, #0x22]
	cmp	r0, r1
	beq	.L080247FA
	adds	r0, r7, #0
	bl	sub_08031F44
.L080247FA:
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5A98
	.word	0x00001BD8
	.word	0x080F06E0
	.word	0x0000FFFF
	.size func_08024708, .-func_08024708

@ ============================================================
@ func_08024814   stan 0x08024A80   ours 0x08024814 (rom 0x024814)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024814
	.type func_08024814, %function
func_08024814:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x38]
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_08031F04
	adds	r0, r4, #0
	mov	r1, sp
	bl	sub_0800EB14
	ldr	r0, [r5, #0x38]
	adds	r6, r0, #0
	adds	r6, #0x54
	adds	r0, r6, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080248FE
	adds	r0, r6, #0
	bl	sub_0800F1E4
	cmp	r0, #5
	bhi	.L080248FE
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E5A98
	.word	0x08024860
	.word	0x080248FE
	.word	0x08024878
	.word	0x080248AC
	.word	0x080248B8
	.word	0x080248E6
	.word	0x080248FE
	.word	0xF7EA1C30
	.word	0x1C01FCDD
	.word	0x7001A802
	.word	0xFB56F7E9
	.word	0xD1382835
	.word	0x48066B6C
	.word	0x46681824
	.word	0xF7FB1C29
	.word	0x1C20F9C7
	.word	0x22064669
	.word	0xFC54F0AE
	.word	0x0000E02B
	.word	0x00001CCC
	.word	0x48016B6C
	.word	0xE00F1824
	.word	0x00001C70
	.word	0x20826B6C
	.word	0x182400C0
	.word	0xF7EA1C30
	.word	0x1C01FD2F
	.word	0xF7E71C20
	.word	0x1C04FFD3
	.word	0xD0142C00
	.word	0x1C294668
	.word	0xFB14F00D
	.word	0x46691C20
	.word	0xF93CF076
	.word	0x6B6CE00B
	.word	0x014020E5
	.word	0x46681824
	.word	0xF7FB1C29
	.word	0x1C20F999
	.word	0xF7EB4669
	.byte	0x7B
	.byte	0xFB
.L080248FE:
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08024914
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	sub_080D30CC
.L08024914:
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L08024922
	adds	r0, r5, #0
	bl	sub_08000608
.L08024922:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_08024814, .-func_08024814

@ ============================================================
@ func_08024930   stan 0x08024B9C   ours 0x08024930 (rom 0x024930)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024930
	.type func_08024930, %function
func_08024930:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #2
	ldrh	r0, [r4, #4]
	cmp	r0, #0x13
	bne	.L0802495E
	ldr	r1, [r4, #0x34]
	ldr	r2, [pc, #0x38]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L0802495C
	subs	r2, #0x25
	adds	r0, r1, r2
	movs	r1, #0x4a
	bl	func_0809C0CC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802495E
.L0802495C:
	movs	r5, #1
.L0802495E:
	adds	r0, r4, #0
	adds	r0, #0x21
	strb	r5, [r0]
	movs	r0, #0xa1
	lsls	r0, r0, #2
	bl	sub_080005D4
	adds	r1, r4, #0
	bl	func_0802AFF4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00002171
	.size func_08024930, .-func_08024930

@ ============================================================
@ func_0802497C   stan 0x08024BE8   ours 0x0802497C (rom 0x02497C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802497C
	.type func_0802497C, %function
func_0802497C:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	sub_0801FB54
	adds	r0, r4, #0
	bl	func_0802A31C
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0802497C, .-func_0802497C

@ ============================================================
@ func_08024990   stan 0x08024BFC   ours 0x08024990 (rom 0x024990)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024990
	.type func_08024990, %function
func_08024990:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080249CC
	movs	r0, #0xa
	ldrsh	r1, [r4, r0]
	movs	r0, #0xe
	ldrsh	r2, [r4, r0]
	mov	r4, sp
	subs	r3, r1, #7
	mov	r0, sp
	strh	r3, [r0]
	adds	r0, r2, #0
	subs	r0, #9
	strh	r0, [r4, #2]
	adds	r1, #7
	strh	r1, [r4, #4]
	adds	r2, #5
	strh	r2, [r4, #6]
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	b	.L080249D8
.L080249CC:
	add	r0, sp, #8
	adds	r1, r4, #0
	bl	sub_080321A0
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #0xc]
.L080249D8:
	str	r0, [r5]
	str	r1, [r5, #4]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r2}
	bx	r2
	.size func_08024990, .-func_08024990

@ ============================================================
@ func_080249E8   stan 0x08024C54   ours 0x080249E8 (rom 0x0249E8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080249E8
	.type func_080249E8, %function
func_080249E8:
	push	{lr}
	movs	r1, #1
	strb	r1, [r0, #6]
	bl	sub_0803215C
	pop	{r0}
	bx	r0
	.size func_080249E8, .-func_080249E8

@ ============================================================
@ func_080249F8   stan 0x08024C64   ours 0x080249F8 (rom 0x0249F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080249F8
	.type func_080249F8, %function
func_080249F8:
	push	{lr}
	movs	r1, #0
	strb	r1, [r0, #6]
	bl	sub_0803215C
	pop	{r0}
	bx	r0
	.size func_080249F8, .-func_080249F8

@ ============================================================
@ func_08024A08   stan 0x08024C74   ours 0x08024A08 (rom 0x024A08)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024A08
	.type func_08024A08, %function
func_08024A08:
	adds	r2, r0, #0
	adds	r0, #0x3c
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, #2
	strb	r1, [r0]
	adds	r0, #0x68
	strh	r1, [r0]
	bx	lr
	movs	r0, r0
	.size func_08024A08, .-func_08024A08

@ ============================================================
@ func_08024A1C   stan 0x08024C88   ours 0x08024A1C (rom 0x024A1C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024A1C
	.type func_08024A1C, %function
func_08024A1C:
	adds	r2, r0, #0
	adds	r2, #0x3c
	movs	r1, #8
	strb	r1, [r2]
	adds	r0, #0x3d
	movs	r1, #0xff
	strb	r1, [r0]
	bx	lr
	.size func_08024A1C, .-func_08024A1C

@ ============================================================
@ func_08024A2C   stan 0x08024C98   ours 0x08024A2C (rom 0x024A2C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024A2C
	.type func_08024A2C, %function
func_08024A2C:
	adds	r0, #0x3c
	movs	r1, #0
	strb	r1, [r0]
	bx	lr
	.size func_08024A2C, .-func_08024A2C

@ ============================================================
@ func_08024A34   stan 0x08024CA0   ours 0x08024A34 (rom 0x024A34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024A34
	.type func_08024A34, %function
func_08024A34:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08024A5A
	adds	r0, r4, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	cmp	r0, #0x2a
	bgt	.L08024A5A
	cmp	r0, #0x24
	blt	.L08024A5A
	movs	r0, #1
	b	.L08024A5C
.L08024A5A:
	movs	r0, #0
.L08024A5C:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08024A34, .-func_08024A34

@ ============================================================
@ func_08024A64   stan 0x08024CD0   ours 0x08024A64 (rom 0x024A64)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024A64
	.type func_08024A64, %function
func_08024A64:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x60
	adds	r5, r0, #0
	mov	sl, r1
	ldr	r1, [r1]
	mov	r0, sl
	ldrb	r2, [r0, #4]
	adds	r0, r5, #0
	bl	func_0802EE80
	adds	r0, r5, #0
	bl	func_0802CB60
	adds	r0, r5, #0
	bl	func_0802CEEC
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	ldrh	r0, [r5, #0x22]
	cmp	r0, r1
	beq	.L08024A9C
	adds	r0, r5, #0
	bl	sub_08031F44
.L08024A9C:
	ldrh	r0, [r5, #0x24]
	cmp	r0, #0
	beq	.L08024AA6
	subs	r0, #1
	b	.L08024AA8
.L08024AA6:
	ldrh	r0, [r5, #0x26]
.L08024AA8:
	strh	r0, [r5, #0x24]
	ldr	r2, [r5, #0x10]
	cmp	r2, #0
	beq	.L08024ABA
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L08024ABA:
	ldr	r0, [r5, #0x18]
	cmp	r0, #0
	bne	.L08024AC8
	ldr	r0, [r5, #0x1c]
	cmp	r0, #0
	bne	.L08024AC8
	b	.L08024D12
.L08024AC8:
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	cmp	r0, #0x35
	bne	.L08024AD4
	b	.L08024D12
.L08024AD4:
	ldr	r1, [r5, #0x14]
	add	r0, sp, #0x20
	ldr	r2, [r1, #0xc]
	adds	r1, r5, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x20]
	ldr	r1, [sp, #0x24]
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	add	r3, sp, #0x28
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L08024B66
	cmp	r0, #1
	bgt	.L08024B02
	cmp	r0, #0
	beq	.L08024B0E
	b	.L08024C82
.L08024B02:
	cmp	r0, #2
	beq	.L08024BB6
	cmp	r0, #3
	bne	.L08024B0C
	b	.L08024C28
.L08024B0C:
	b	.L08024C82
.L08024B0E:
	movs	r1, #0
	ldrsh	r0, [r3, r1]
	movs	r2, #6
	ldrsh	r1, [r3, r2]
	add	r2, sp, #0x30
	subs	r1, #1
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024B3A
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r7, sp
	adds	r1, r7, r0
	cmp	r1, #0
	beq	.L08024B34
	ldr	r0, [sp, #0x30]
	str	r0, [r1]
.L08024B34:
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
.L08024B3A:
	movs	r1, #4
	ldrsh	r0, [r3, r1]
	movs	r2, #6
	ldrsh	r1, [r3, r2]
	add	r2, sp, #0x34
	subs	r0, #1
	subs	r1, #1
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bls	.L08024B54
	b	.L08024C82
.L08024B54:
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r7, sp
	adds	r1, r7, r0
	cmp	r1, #0
	bne	.L08024B62
	b	.L08024C7C
.L08024B62:
	ldr	r0, [sp, #0x34]
	b	.L08024C7A
.L08024B66:
	movs	r1, #0
	ldrsh	r0, [r3, r1]
	movs	r7, #2
	ldrsh	r2, [r3, r7]
	add	r1, sp, #0x38
	strh	r0, [r1]
	strh	r2, [r1, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024B90
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L08024B8A
	ldr	r0, [sp, #0x38]
	str	r0, [r1]
.L08024B8A:
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
.L08024B90:
	movs	r7, #4
	ldrsh	r0, [r3, r7]
	movs	r1, #2
	ldrsh	r2, [r3, r1]
	add	r1, sp, #0x3c
	subs	r0, #1
	strh	r0, [r1]
	strh	r2, [r1, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024C82
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L08024C7C
	ldr	r0, [sp, #0x3c]
	b	.L08024C7A
.L08024BB6:
	movs	r7, #0
	ldrsh	r0, [r3, r7]
	movs	r1, #2
	ldrsh	r2, [r3, r1]
	add	r1, sp, #0x40
	strh	r0, [r1]
	strh	r2, [r1, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024BE0
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L08024BDA
	ldr	r0, [sp, #0x40]
	str	r0, [r1]
.L08024BDA:
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
.L08024BE0:
	movs	r7, #0
	ldrsh	r0, [r3, r7]
	movs	r2, #6
	ldrsh	r1, [r3, r2]
	add	r2, sp, #0x44
	subs	r1, #1
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024C82
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r7, sp
	adds	r1, r7, r0
	cmp	r1, #0
	beq	.L08024C7C
	ldr	r0, [sp, #0x44]
	b	.L08024C7A
.L08024C06:
	mov	r0, r8
	ldr	r2, [r0]
	movs	r7, #0xa0
	lsls	r7, r7, #1
	adds	r2, r2, r7
	lsls	r0, r1, #0xf
	lsrs	r0, r0, #0x11
	add	r1, sp, #0x50
	movs	r3, #0
	str	r0, [sp, #0x50]
	str	r3, [r1, #4]
	ldr	r3, [r2]
	mov	r0, r8
	movs	r2, #0
	bl	sub_080D30D0
	b	.L08024CFC
.L08024C28:
	movs	r1, #4
	ldrsh	r0, [r3, r1]
	movs	r7, #2
	ldrsh	r2, [r3, r7]
	add	r1, sp, #0x48
	subs	r0, #1
	strh	r0, [r1]
	strh	r2, [r1, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024C54
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r1, r2, r0
	cmp	r1, #0
	beq	.L08024C4E
	ldr	r0, [sp, #0x48]
	str	r0, [r1]
.L08024C4E:
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
.L08024C54:
	movs	r7, #4
	ldrsh	r0, [r3, r7]
	movs	r2, #6
	ldrsh	r1, [r3, r2]
	add	r2, sp, #0x4c
	subs	r0, #1
	subs	r1, #1
	strh	r0, [r2]
	strh	r1, [r2, #2]
	ldr	r0, [sp]
	cmp	r0, #3
	bhi	.L08024C82
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r7, sp
	adds	r1, r7, r0
	cmp	r1, #0
	beq	.L08024C7C
	ldr	r0, [sp, #0x4c]
.L08024C7A:
	str	r0, [r1]
.L08024C7C:
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
.L08024C82:
	ldrh	r2, [r5, #4]
	ldr	r0, [r5]
	mov	r8, r0
	add	r4, sp, #0x14
	ldr	r1, [r0]
	adds	r0, r4, #0
	ldr	r3, [r1, #0x34]
	mov	r1, r8
	bl	sub_080D30D0
	mov	ip, r4
	movs	r6, #0
	ldr	r0, [sp]
	add	r1, sp, #4
	mov	sb, r1
	cmp	r6, r0
	bhs	.L08024CFC
	ldr	r3, [sp, #0x14]
	ldrh	r2, [r4, #8]
	str	r2, [sp, #0x5c]
	mov	r4, sb
.L08024CAC:
	ldrh	r0, [r4]
	lsls	r0, r0, #0x10
	asrs	r2, r0, #0x13
	ldrh	r0, [r4, #2]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x13
	cmp	r3, #0
	beq	.L08024CE2
	ldr	r7, [sp, #0x5c]
	cmp	r2, r7
	bhi	.L08024CE2
	mov	r1, ip
	ldrh	r1, [r1, #0xa]
	cmp	r0, r1
	bhi	.L08024CE2
	mov	r7, ip
	ldr	r1, [r7, #4]
	ldr	r7, [sp, #0x5c]
	muls	r0, r7, r0
	adds	r0, r0, r2
	cmp	r1, #0
	beq	.L08024CDC
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L08024CDC:
	lsls	r0, r0, #2
	adds	r0, r3, r0
	b	.L08024CE4
.L08024CE2:
	movs	r0, #0
.L08024CE4:
	cmp	r0, #0
	beq	.L08024CF2
	ldr	r1, [r0]
	ldr	r0, [pc, #0xb4]
	ands	r0, r1
	cmp	r0, #0
	bne	.L08024C06
.L08024CF2:
	adds	r4, #4
	adds	r6, #1
	ldr	r0, [sp]
	cmp	r6, r0
	blo	.L08024CAC
.L08024CFC:
	ldr	r0, [sp]
	lsls	r0, r0, #2
	adds	r0, #4
	mov	r2, sp
	adds	r1, r2, r0
	mov	r0, sb
	cmp	r0, r1
	beq	.L08024D12
.L08024D0C:
	adds	r0, #4
	cmp	r0, r1
	bne	.L08024D0C
.L08024D12:
	mov	r7, sl
	ldrb	r0, [r7, #4]
	cmp	r0, #0
	beq	.L08024D90
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x84]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08024D4E
	adds	r0, r4, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x58
	strb	r1, [r0]
	bl	sub_0800DB10
	cmp	r0, #0x4e
	bne	.L08024D4E
	ldr	r0, [r5, #0x14]
	ldr	r3, [r0, #0x64]
	adds	r0, r5, #0
	movs	r1, #1
	movs	r2, #0
	bl	sub_080D30D0
.L08024D4E:
	adds	r0, r4, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08024D90
	adds	r0, r4, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x59
	strb	r1, [r0]
	bl	sub_0800DB10
	cmp	r0, #0x4f
	bne	.L08024D90
	ldr	r0, [r5, #0x34]
	ldr	r2, [pc, #0x34]
	adds	r0, r0, r2
	bl	sub_0800EE0C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08024D90
	ldr	r0, [r5, #0x14]
	movs	r2, #1
	rsbs	r2, r2, #0
	ldr	r3, [r0, #0x64]
	adds	r0, r5, #0
	movs	r1, #0
	bl	sub_080D30D0
.L08024D90:
	add	sp, #0x60
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0001FFFC
	.word	0x00001C34
	.word	0x00001BD8
	.size func_08024A64, .-func_08024A64

@ ============================================================
@ func_08024DAC   stan 0x08025018   ours 0x08024DAC (rom 0x024DAC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024DAC
	.type func_08024DAC, %function
func_08024DAC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r1, r4, #0
	adds	r1, #0xc1
	movs	r0, #0
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0xc2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08024DF6
	adds	r0, r4, #0
	adds	r0, #0xc0
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08024DEE
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0
	bl	func_0802EE80
	adds	r0, r4, #0
	bl	func_0802CEEC
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08024DEE
	adds	r0, r4, #0
	bl	sub_08031F44
.L08024DEE:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080321C0
.L08024DF6:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08024DAC, .-func_08024DAC

@ ============================================================
@ func_08024DFC   stan 0x08025068   ours 0x08024DFC (rom 0x024DFC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024DFC
	.type func_08024DFC, %function
func_08024DFC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x70]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08024E1C
	b	.L08024F7C
.L08024E1C:
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08024E2A
	ldr	r0, [pc, #0x64]
	adds	r1, r1, r0
	movs	r0, #1
	strb	r0, [r1]
.L08024E2A:
	ldr	r0, [r5, #0x38]
	bl	sub_0800E4D0
	mov	sl, r0
	ldr	r0, [r5, #0x38]
	bl	sub_0800E4FC
	mov	r8, r0
	ldr	r0, [r5, #0x38]
	adds	r1, r4, #0
	bl	sub_0800E9C4
	ldr	r0, [r5, #0x38]
	bl	sub_0800E4D0
	adds	r6, r0, #0
	ldr	r0, [r5, #0x38]
	bl	sub_0800E4DC
	mov	sb, r0
	ldr	r0, [r5, #0x38]
	ldr	r1, [sp]
	bl	sub_0800EA48
	ldr	r0, [r5, #0x38]
	bl	sub_0800E4DC
	adds	r7, r0, #0
	cmp	r4, #0
	bgt	.L08024E6C
	ldr	r1, [sp]
	cmp	r1, #0
	bge	.L08024EEC
.L08024E6C:
	adds	r1, r5, #0
	adds	r1, #0xc3
	ldrb	r0, [r1]
	subs	r0, #0x24
	adds	r4, r1, #0
	cmp	r0, #6
	bhi	.L08024EEC
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x000034C4
	.word	0x00000281
	.word	0x08024E90
	.word	0x08024EAC
	.word	0x08024EB6
	.word	0x08024EC4
	.word	0x08024ED2
	.word	0x08024ED8
	.word	0x08024EDE
	.word	0x08024EE4
	.word	0x08484641
	.word	0xD91B4286
	.word	0x4640E018
	.word	0xF0AB2105
	.word	0x4286FBEA
	.word	0xE011D914
	.word	0x21144640
	.word	0xFBE3F0AB
	.word	0xD90D4286
	.word	0x2E00E00A
	.word	0xE007D00A
	.word	0xD8072F31
	.word	0x2F4FE004
	.word	0xE001D804
	.word	0xD0012F64
	.word	0x70202000
.L08024EEC:
	mov	r0, sb
	cmp	r0, #0x64
	beq	.L08024F02
	cmp	r7, #0x64
	bne	.L08024F02
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x2a
	strb	r0, [r1]
	movs	r0, #1
	b	.L08024F7E
.L08024F02:
	mov	r1, sb
	cmp	r1, #0x4f
	bhi	.L08024F14
	cmp	r7, #0x4f
	bls	.L08024F14
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x29
	b	.L08024F7A
.L08024F14:
	mov	r0, sb
	cmp	r0, #0x31
	bhi	.L08024F26
	cmp	r7, #0x31
	bls	.L08024F26
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x28
	b	.L08024F7A
.L08024F26:
	mov	r1, sl
	cmp	r1, #0
	beq	.L08024F38
	cmp	r6, #0
	bne	.L08024F38
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x27
	b	.L08024F7A
.L08024F38:
	mov	r0, r8
	movs	r1, #0x14
	bl	__udivsi3
	cmp	sl, r0
	bls	.L08024F50
	cmp	r6, r0
	bhi	.L08024F50
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x26
	b	.L08024F7A
.L08024F50:
	mov	r0, r8
	movs	r1, #5
	bl	__udivsi3
	cmp	sl, r0
	bls	.L08024F68
	cmp	r6, r0
	bhi	.L08024F68
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x25
	b	.L08024F7A
.L08024F68:
	mov	r1, r8
	lsrs	r0, r1, #1
	cmp	sl, r0
	bls	.L08024F7C
	cmp	r6, r0
	bhi	.L08024F7C
	adds	r1, r5, #0
	adds	r1, #0xc3
	movs	r0, #0x24
.L08024F7A:
	strb	r0, [r1]
.L08024F7C:
	movs	r0, #0
.L08024F7E:
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08024DFC, .-func_08024DFC

@ ============================================================
@ func_08024F90   stan 0x080251FC   ours 0x08024F90 (rom 0x024F90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024F90
	.type func_08024F90, %function
func_08024F90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	mov	r8, r1
	adds	r6, r3, #0
	ldr	r7, [sp, #0x20]
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [sp]
	str	r1, [sp, #4]
	movs	r5, #1
	cmp	r5, r7
	bhi	.L08024FCE
	mov	r4, sp
.L08024FAE:
	ldrh	r0, [r4]
	adds	r0, r0, r6
	strh	r0, [r4]
	ldrh	r0, [r4, #4]
	adds	r0, r0, r6
	strh	r0, [r4, #4]
	mov	r0, r8
	mov	r1, sp
	bl	func_080ABAA8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08024FCE
	adds	r5, #1
	cmp	r5, r7
	bls	.L08024FAE
.L08024FCE:
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08024F90, .-func_08024F90

@ ============================================================
@ func_08024FDC   stan 0x08025248   ours 0x08024FDC (rom 0x024FDC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08024FDC
	.type func_08024FDC, %function
func_08024FDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	mov	r8, r1
	adds	r6, r3, #0
	ldr	r7, [sp, #0x20]
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [sp]
	str	r1, [sp, #4]
	movs	r5, #1
	cmp	r5, r7
	bhi	.L0802501A
	mov	r4, sp
.L08024FFA:
	ldrh	r0, [r4, #2]
	adds	r0, r0, r6
	strh	r0, [r4, #2]
	ldrh	r0, [r4, #6]
	adds	r0, r0, r6
	strh	r0, [r4, #6]
	mov	r0, r8
	mov	r1, sp
	bl	func_080ABAA8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802501A
	adds	r5, #1
	cmp	r5, r7
	bls	.L08024FFA
.L0802501A:
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08024FDC, .-func_08024FDC

@ ============================================================
@ func_08025028   stan 0x08025294   ours 0x08025028 (rom 0x025028)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025028
	.type func_08025028, %function
func_08025028:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x28
	mov	ip, r1
	adds	r7, r2, #0
	mov	r4, sp
	movs	r1, #0x88
	lsls	r1, r1, #1
	subs	r2, r1, #1
	mov	r0, sp
	strh	r2, [r0]
	movs	r2, #0xaf
	strh	r2, [r4, #2]
	ldr	r0, [pc, #0x40]
	adds	r1, r1, r0
	strh	r1, [r4, #4]
	subs	r0, #0x70
	strh	r0, [r4, #6]
	mov	r0, sp
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	movs	r6, #4
	ldrsh	r5, [r3, r6]
	subs	r0, r0, r5
	movs	r1, #0
	ldrsh	r4, [r3, r1]
	ldr	r6, [pc, #0x2c]
	adds	r1, r4, r6
	ands	r0, r1
	movs	r1, #6
	ldrsh	r6, [r3, r1]
	subs	r2, r2, r6
	ands	r0, r2
	movs	r2, #2
	ldrsh	r3, [r3, r2]
	ldr	r2, [pc, #0x1c]
	adds	r1, r3, r2
	ands	r0, r1
	cmp	r0, #0
	bge	.L080250F4
	cmp	r7, #1
	beq	.L080250AE
	cmp	r7, #1
	bgt	.L08025090
	cmp	r7, #0
	beq	.L0802509A
	b	.L080250F4
	.word	0x000002B1
	.word	0xFFFFFC3F
	.word	0xFFFFFDBF
.L08025090:
	cmp	r7, #2
	beq	.L080250C4
	cmp	r7, #3
	beq	.L080250CE
	b	.L080250F4
.L0802509A:
	subs	r2, r6, r3
	adds	r2, #0x10
	add	r1, sp, #8
	strh	r4, [r1]
	adds	r0, r2, r3
	strh	r0, [r1, #2]
	strh	r5, [r1, #4]
	adds	r2, r2, r6
	strh	r2, [r1, #6]
	b	.L080250E0
.L080250AE:
	subs	r0, r6, r3
	adds	r0, #0x10
	rsbs	r0, r0, #0
	add	r1, sp, #0x10
	strh	r4, [r1]
	adds	r2, r0, r3
	strh	r2, [r1, #2]
	strh	r5, [r1, #4]
	adds	r0, r0, r6
	strh	r0, [r1, #6]
	b	.L080250E0
.L080250C4:
	subs	r0, r5, r4
	adds	r0, #0x10
	rsbs	r0, r0, #0
	add	r1, sp, #0x18
	b	.L080250D4
.L080250CE:
	subs	r0, r5, r4
	adds	r0, #0x10
	add	r1, sp, #0x20
.L080250D4:
	adds	r2, r0, r4
	strh	r2, [r1]
	strh	r3, [r1, #2]
	adds	r0, r0, r5
	strh	r0, [r1, #4]
	strh	r6, [r1, #6]
.L080250E0:
	mov	r0, ip
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080250F4
	movs	r0, #1
	b	.L080250F6
.L080250F4:
	movs	r0, #0
.L080250F6:
	add	sp, #0x28
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08025028, .-func_08025028

@ ============================================================
@ func_08025100   stan 0x0802536C   ours 0x08025100 (rom 0x025100)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025100
	.type func_08025100, %function
func_08025100:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	mov	sb, r0
	mov	r8, r1
	str	r2, [sp, #0x4c]
	ldrh	r0, [r0, #4]
	str	r0, [sp, #0x50]
	mov	r2, sb
	ldr	r1, [r2]
	ldr	r2, [r1]
	add	r0, sp, #8
	ldr	r3, [r2, #0x34]
	ldr	r2, [sp, #0x50]
	bl	sub_080D30D0
	add	r5, sp, #8
	mov	sl, r5
	mov	r0, sb
	movs	r1, #0xa
	ldrsh	r0, [r0, r1]
	str	r0, [sp, #0x54]
	mov	r2, sb
	movs	r5, #0xe
	ldrsh	r2, [r2, r5]
	str	r2, [sp, #0x58]
	mov	r0, sb
	ldr	r1, [r0, #0x14]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	mov	r1, sb
	bl	sub_080D30CC
	adds	r6, r4, #0
	mov	r1, r8
	cmp	r1, #1
	beq	.L08025198
	cmp	r1, #1
	bgt	.L0802515C
	cmp	r1, #0
	beq	.L08025168
	b	.L08025554
.L0802515C:
	mov	r2, r8
	cmp	r2, #2
	beq	.L080251CA
	cmp	r2, #3
	beq	.L080251F2
	b	.L08025554
.L08025168:
	ldr	r0, [sp, #0x4c]
	str	r0, [sp, #0x1c]
	add	r2, sp, #0x1c
	mov	r5, r8
	str	r5, [sp]
	str	r5, [sp, #4]
	add	r0, sp, #8
	adds	r1, r6, #0
	movs	r3, #0
	bl	func_080ABB5C
	ldr	r1, [sp, #0x1c]
	cmp	r1, #0
	beq	.L08025230
	ldr	r0, [sp, #0x58]
	adds	r0, r0, r1
	str	r0, [sp, #0x58]
	ldrh	r0, [r6, #2]
	adds	r0, r0, r1
	strh	r0, [r6, #2]
	ldrh	r0, [r6, #6]
	adds	r0, r0, r1
	strh	r0, [r6, #6]
	b	.L08025222
.L08025198:
	ldr	r0, [sp, #0x4c]
	rsbs	r0, r0, #0
	str	r0, [sp, #0x1c]
	add	r3, sp, #0x1c
	movs	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080ABB5C
	ldr	r1, [sp, #0x1c]
	cmp	r1, #0
	beq	.L08025230
	ldr	r2, [sp, #0x58]
	adds	r2, r2, r1
	str	r2, [sp, #0x58]
	ldrh	r0, [r6, #2]
	adds	r0, r0, r1
	strh	r0, [r6, #2]
	ldrh	r0, [r6, #6]
	adds	r0, r0, r1
	strh	r0, [r6, #6]
	b	.L08025222
.L080251CA:
	ldr	r0, [sp, #0x4c]
	rsbs	r0, r0, #0
	str	r0, [sp, #0x1c]
	add	r0, sp, #0x1c
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_080ABB5C
	ldr	r1, [sp, #0x1c]
	cmp	r1, #0
	beq	.L08025230
	ldr	r5, [sp, #0x54]
	adds	r5, r5, r1
	str	r5, [sp, #0x54]
	b	.L08025216
.L080251F2:
	ldr	r0, [sp, #0x4c]
	str	r0, [sp, #0x1c]
	movs	r0, #0
	str	r0, [sp]
	add	r0, sp, #0x1c
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_080ABB5C
	ldr	r1, [sp, #0x1c]
	cmp	r1, #0
	beq	.L08025230
	ldr	r0, [sp, #0x54]
	adds	r0, r0, r1
	str	r0, [sp, #0x54]
.L08025216:
	ldrh	r0, [r6]
	adds	r0, r0, r1
	strh	r0, [r6]
	ldrh	r0, [r6, #4]
	adds	r0, r0, r1
	strh	r0, [r6, #4]
.L08025222:
	ldr	r1, [sp, #0x1c]
	cmp	r1, #0
	bge	.L0802522A
	rsbs	r1, r1, #0
.L0802522A:
	ldr	r0, [sp, #0x4c]
	subs	r0, r0, r1
	str	r0, [sp, #0x4c]
.L08025230:
	ldr	r0, [sp, #0x4c]
	cmp	r0, #0
	bne	.L08025238
	b	.L08025546
.L08025238:
	mov	r7, r8
	movs	r0, #0
	str	r0, [sp, #0x48]
	ldr	r0, [sp, #0x14]
	ldr	r1, [sp, #0x18]
	str	r0, [sp, #0x20]
	str	r1, [sp, #0x24]
	cmp	r7, #1
	beq	.L0802526E
	cmp	r7, #1
	bgt	.L08025254
	cmp	r7, #0
	beq	.L0802525E
	b	.L0802529E
.L08025254:
	cmp	r7, #2
	beq	.L0802527E
	cmp	r7, #3
	beq	.L08025290
	b	.L0802529E
.L0802525E:
	add	r1, sp, #0x20
	ldrh	r0, [r1, #2]
	adds	r0, #1
	strh	r0, [r1, #2]
	ldrh	r0, [r1, #6]
	adds	r0, #1
	strh	r0, [r1, #6]
	b	.L0802529E
.L0802526E:
	add	r1, sp, #0x20
	ldrh	r0, [r1, #2]
	subs	r0, #1
	strh	r0, [r1, #2]
	ldrh	r0, [r1, #6]
	subs	r0, #1
	strh	r0, [r1, #6]
	b	.L0802529E
.L0802527E:
	add	r1, sp, #0x20
	movs	r2, #1
	rsbs	r2, r2, #0
	ldrh	r0, [r1]
	adds	r0, r0, r2
	strh	r0, [r1]
	ldrh	r0, [r1, #4]
	adds	r0, r0, r2
	b	.L0802529C
.L08025290:
	add	r1, sp, #0x20
	ldrh	r0, [r1]
	adds	r0, #1
	strh	r0, [r1]
	ldrh	r0, [r1, #4]
	adds	r0, #1
.L0802529C:
	strh	r0, [r1, #4]
.L0802529E:
	mov	r1, r8
	cmp	r1, #0
	bge	.L080252A6
	b	.L080253F8
.L080252A6:
	cmp	r1, #1
	ble	.L080252FE
	cmp	r1, #3
	ble	.L080252B0
	b	.L080253F8
.L080252B0:
	add	r4, sp, #0x20
	movs	r3, #1
	rsbs	r3, r3, #0
	movs	r0, #8
	str	r0, [sp]
	mov	r0, sb
	mov	r1, sl
	adds	r2, r4, #0
	bl	func_08024FDC
	str	r0, [sp, #0x48]
	cmp	r0, #8
	bhi	.L080253AA
	rsbs	r2, r0, #0
	add	r0, sp, #0x14
	movs	r5, #0
	ldrsh	r3, [r0, r5]
	movs	r1, #2
	ldrsh	r0, [r6, r1]
	movs	r5, #4
	ldrsh	r4, [r6, r5]
	movs	r1, #6
	ldrsh	r5, [r6, r1]
	add	r1, sp, #0x28
	strh	r3, [r1]
	adds	r0, r2, r0
	strh	r0, [r1, #2]
	strh	r4, [r1, #4]
	adds	r2, r2, r5
	strh	r2, [r1, #6]
	mov	r0, sl
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080253AA
	b	.L080253A2
.L080252FE:
	add	r4, sp, #0x20
	movs	r3, #1
	rsbs	r3, r3, #0
	movs	r0, #8
	str	r0, [sp]
	mov	r0, sb
	mov	r1, sl
	adds	r2, r4, #0
	bl	func_08024F90
	str	r0, [sp, #0x48]
	cmp	r0, #8
	bhi	.L0802534E
	rsbs	r2, r0, #0
	add	r0, sp, #0x14
	movs	r5, #0
	ldrsh	r0, [r0, r5]
	movs	r1, #2
	ldrsh	r3, [r6, r1]
	movs	r5, #4
	ldrsh	r4, [r6, r5]
	movs	r1, #6
	ldrsh	r5, [r6, r1]
	add	r1, sp, #0x30
	adds	r0, r2, r0
	strh	r0, [r1]
	strh	r3, [r1, #2]
	adds	r2, r2, r4
	strh	r2, [r1, #4]
	strh	r5, [r1, #6]
	mov	r0, sl
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802534E
	movs	r7, #2
	b	.L080253F8
.L0802534E:
	movs	r0, #8
	str	r0, [sp]
	mov	r0, sb
	mov	r1, sl
	add	r2, sp, #0x20
	movs	r3, #1
	bl	func_08024F90
	str	r0, [sp, #0x48]
	cmp	r0, #8
	bhi	.L080253F8
	add	r0, sp, #0x14
	movs	r2, #2
	ldrsh	r3, [r6, r2]
	movs	r5, #4
	ldrsh	r4, [r6, r5]
	movs	r2, #6
	ldrsh	r1, [r6, r2]
	mov	ip, r1
	add	r1, sp, #0x38
	add	r2, sp, #0x48
	movs	r5, #0
	ldrsh	r0, [r0, r5]
	ldrh	r5, [r2]
	adds	r0, r0, r5
	strh	r0, [r1]
	strh	r3, [r1, #2]
	ldrh	r0, [r2]
	adds	r0, r0, r4
	strh	r0, [r1, #4]
	mov	r0, ip
	strh	r0, [r1, #6]
	mov	r0, sl
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080253F8
	movs	r7, #3
	b	.L080253F8
.L080253A2:
	movs	r7, #1
	b	.L080253F8
.L080253A6:
	ldr	r0, [r4]
	b	.L08025458
.L080253AA:
	movs	r0, #8
	str	r0, [sp]
	mov	r0, sb
	mov	r1, sl
	add	r2, sp, #0x20
	movs	r3, #1
	bl	func_08024FDC
	str	r0, [sp, #0x48]
	cmp	r0, #8
	bhi	.L080253F8
	add	r0, sp, #0x14
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	movs	r2, #2
	ldrsh	r3, [r6, r2]
	movs	r5, #4
	ldrsh	r4, [r6, r5]
	movs	r1, #6
	ldrsh	r5, [r6, r1]
	add	r1, sp, #0x40
	strh	r0, [r1]
	add	r2, sp, #0x48
	ldrh	r0, [r2]
	adds	r0, r0, r3
	strh	r0, [r1, #2]
	strh	r4, [r1, #4]
	ldrh	r0, [r2]
	adds	r0, r0, r5
	strh	r0, [r1, #6]
	mov	r0, sl
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080253F8
	movs	r7, #0
.L080253F8:
	cmp	r7, r8
	beq	.L08025402
	ldr	r0, [sp, #0x48]
	cmp	r0, #3
	bls	.L080254FC
.L08025402:
	ldr	r2, [sp, #0x50]
	cmp	r2, #2
	bne	.L080254FC
	mov	r0, sb
	adds	r0, #0x3e
	ldrb	r0, [r0]
	cmp	r0, #2
	bne	.L080254FC
	mov	r0, sb
	mov	r1, sl
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08025028
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080254FC
	mov	r5, sb
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	mov	r7, sb
	adds	r7, #0x3c
	cmp	r4, r5
	beq	.L08025454
.L08025442:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080253A6
	adds	r4, #4
	cmp	r4, r5
	bne	.L08025442
.L08025454:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08025458:
	movs	r1, #0x69
	bl	func_08008B74
	movs	r3, #0
	movs	r5, #0
	mov	r0, r8
	cmp	r0, #1
	beq	.L08025490
	cmp	r0, #1
	bgt	.L08025472
	cmp	r0, #0
	beq	.L0802547E
	b	.L080254C8
.L08025472:
	mov	r1, r8
	cmp	r1, #2
	beq	.L080254A2
	cmp	r1, #3
	beq	.L080254B4
	b	.L080254C8
.L0802547E:
	movs	r2, #6
	ldrsh	r0, [r6, r2]
	movs	r5, #2
	ldrsh	r1, [r6, r5]
	subs	r0, r0, r1
	adds	r3, r0, #0
	adds	r3, #0x10
	ldr	r0, [sp, #0x58]
	b	.L080254C6
.L08025490:
	movs	r1, #6
	ldrsh	r0, [r6, r1]
	movs	r2, #2
	ldrsh	r1, [r6, r2]
	subs	r0, r0, r1
	adds	r0, #0x10
	rsbs	r3, r0, #0
	ldr	r0, [sp, #0x58]
	b	.L080254C6
.L080254A2:
	movs	r1, #4
	ldrsh	r0, [r6, r1]
	add	r1, sp, #0x14
	movs	r2, #0
	ldrsh	r1, [r1, r2]
	subs	r0, r0, r1
	adds	r0, #0x10
	rsbs	r3, r0, #0
	b	.L080254C4
.L080254B4:
	movs	r1, #4
	ldrsh	r0, [r6, r1]
	add	r1, sp, #0x14
	movs	r2, #0
	ldrsh	r1, [r1, r2]
	subs	r0, r0, r1
	adds	r3, r0, #0
	adds	r3, #0x10
.L080254C4:
	ldr	r0, [sp, #0x54]
.L080254C6:
	adds	r5, r0, r3
.L080254C8:
	adds	r1, r7, #0
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080254DE
	movs	r0, #0x2c
	strb	r0, [r1]
	mov	r1, sb
	adds	r1, #0x80
	lsls	r0, r3, #0xc
	str	r0, [r1]
	b	.L080254F4
.L080254DE:
	cmp	r0, #7
	bne	.L08025546
	movs	r0, #0x2d
	strb	r0, [r7]
	mov	r4, sb
	adds	r4, #0x80
	lsls	r0, r3, #0x10
	movs	r1, #0xc
	bl	sub_080D0680
	str	r0, [r4]
.L080254F4:
	mov	r0, sb
	adds	r0, #0x84
	strh	r5, [r0]
	b	.L08025546
.L080254FC:
	cmp	r7, r8
	beq	.L08025546
	add	r3, sp, #0x4c
	ldr	r1, [sp, #0x48]
	ldr	r0, [sp, #0x4c]
	add	r2, sp, #0x48
	cmp	r1, r0
	bls	.L0802550E
	adds	r2, r3, #0
.L0802550E:
	ldr	r0, [r2]
	cmp	r7, #1
	beq	.L08025530
	cmp	r7, #1
	bgt	.L0802551E
	cmp	r7, #0
	beq	.L08025528
	b	.L08025546
.L0802551E:
	cmp	r7, #2
	beq	.L08025538
	cmp	r7, #3
	beq	.L08025540
	b	.L08025546
.L08025528:
	ldr	r1, [sp, #0x58]
	adds	r1, r1, r0
	str	r1, [sp, #0x58]
	b	.L08025546
.L08025530:
	ldr	r2, [sp, #0x58]
	subs	r2, r2, r0
	str	r2, [sp, #0x58]
	b	.L08025546
.L08025538:
	ldr	r5, [sp, #0x54]
	subs	r5, r5, r0
	str	r5, [sp, #0x54]
	b	.L08025546
.L08025540:
	ldr	r1, [sp, #0x54]
	adds	r1, r1, r0
	str	r1, [sp, #0x54]
.L08025546:
	ldr	r2, [sp, #0x54]
	lsls	r0, r2, #0x10
	mov	r5, sb
	str	r0, [r5, #8]
	ldr	r1, [sp, #0x58]
	lsls	r0, r1, #0x10
	str	r0, [r5, #0xc]
.L08025554:
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08025100, .-func_08025100

@ ============================================================
@ func_08025564   stan 0x080257D0   ours 0x08025564 (rom 0x025564)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025564
	.type func_08025564, %function
func_08025564:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	lsls	r1, r1, #0x18
	cmp	r1, #0
	bne	.L0802557A
	ldr	r0, [r4, #0x38]
	bl	sub_0800EB1C
	b	.L08025580
.L08025576:
	ldr	r0, [r4]
	b	.L080255C0
.L0802557A:
	ldr	r0, [r4, #0x38]
	bl	sub_0800EBA4
.L08025580:
	cmp	r0, #0
	beq	.L080255C6
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #0x13
	strb	r0, [r1]
	adds	r0, r4, #0
	bl	func_0802A56C
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L080255BC
.L080255AA:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025576
	adds	r4, #4
	cmp	r4, r5
	bne	.L080255AA
.L080255BC:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080255C0:
	movs	r1, #0x6b
	bl	func_08008B74
.L080255C6:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08025564, .-func_08025564

@ ============================================================
@ func_080255CC   stan 0x08025838   ours 0x080255CC (rom 0x0255CC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080255CC
	.type func_080255CC, %function
func_080255CC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	lsls	r1, r1, #0x18
	cmp	r1, #0
	bne	.L080255E2
	ldr	r0, [r4, #0x38]
	bl	sub_0800EB1C
	b	.L080255E8
.L080255DE:
	ldr	r0, [r4]
	b	.L08025628
.L080255E2:
	ldr	r0, [r4, #0x38]
	bl	sub_0800EBA4
.L080255E8:
	cmp	r0, #0
	beq	.L0802562E
	adds	r0, r4, #0
	bl	func_0802A31C
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #0x14
	strb	r0, [r1]
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08025624
.L08025612:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080255DE
	adds	r4, #4
	cmp	r4, r5
	bne	.L08025612
.L08025624:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08025628:
	movs	r1, #0x6b
	bl	func_08008B74
.L0802562E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080255CC, .-func_080255CC

@ ============================================================
@ func_08025634   stan 0x080258A0   ours 0x08025634 (rom 0x025634)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025634
	.type func_08025634, %function
func_08025634:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r1, [r4, #0x38]
	adds	r1, #0x54
	mov	r0, sp
	bl	sub_0800F274
	mov	r0, sp
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080256C6
	ldr	r0, [r4, #0x38]
	adds	r0, #0x60
	bl	sub_0800F614
	adds	r1, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	beq	.L080256BE
	ldr	r0, [r4, #0x38]
	adds	r0, #0x60
	bl	sub_0800FCBC
	ldr	r1, [sp]
	str	r1, [r0]
	ldr	r0, [r4, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #0x12
	strb	r0, [r1]
	adds	r0, r4, #0
	bl	func_0802A56C
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L080256AE
.L0802569C:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080256BA
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802569C
.L080256AE:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080256B2:
	movs	r1, #0x6b
	bl	func_08008B74
	b	.L080256CE
.L080256BA:
	ldr	r0, [r4]
	b	.L080256B2
.L080256BE:
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #4
	b	.L080256CC
.L080256C6:
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #0
.L080256CC:
	strb	r0, [r1]
.L080256CE:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08025634, .-func_08025634

@ ============================================================
@ func_080256D8   stan 0x08025944   ours 0x080256D8 (rom 0x0256D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080256D8
	.type func_080256D8, %function
func_080256D8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x38]
	adds	r5, r0, #0
	adds	r5, #0x5c
	adds	r0, r5, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080257C8
	ldr	r4, [r4, #0x38]
	adds	r0, r5, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	sub_0800DB10
	subs	r0, #5
	cmp	r0, #0x28
	bhi	.L080257C8
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08025720
	.word	0x080257C4
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C4
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C4
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C4
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C4
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C8
	.word	0x080257C4
	.word	0xE0002001
.L080257C8:
	movs	r0, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080256D8, .-func_080256D8

@ ============================================================
@ func_080257D4   stan 0x08025A40   ours 0x080257D4 (rom 0x0257D4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080257D4
	.type func_080257D4, %function
func_080257D4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r4, r1, #0x18
	bl	func_080256D8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025826
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r6, [r0, #4]
	adds	r5, #0x3c
	cmp	r4, r6
	beq	.L08025812
.L08025800:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025822
	adds	r4, #4
	cmp	r4, r6
	bne	.L08025800
.L08025812:
	subs	r0, r6, #4
	ldr	r0, [r0]
.L08025816:
	movs	r1, #0xc7
	bl	func_08008B74
	movs	r0, #0
	strb	r0, [r5]
	b	.L08025888
.L08025822:
	ldr	r0, [r4]
	b	.L08025816
.L08025826:
	cmp	r4, #0
	bne	.L08025836
	ldr	r0, [r5, #0x38]
	bl	sub_0800EC2C
	b	.L0802583C
.L08025832:
	ldr	r0, [r4]
	b	.L08025882
.L08025836:
	ldr	r0, [r5, #0x38]
	bl	sub_0800EC90
.L0802583C:
	cmp	r0, #0
	beq	.L08025888
	adds	r1, r5, #0
	adds	r1, #0x3c
	movs	r0, #0x15
	strb	r0, [r1]
	adds	r1, #1
	movs	r0, #0x14
	strb	r0, [r1]
	adds	r0, r5, #0
	bl	func_0802A2A4
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802587E
.L0802586C:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025832
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802586C
.L0802587E:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08025882:
	movs	r1, #0xbc
	bl	func_08008B74
.L08025888:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080257D4, .-func_080257D4

@ ============================================================
@ func_08025890   stan 0x08025AFC   ours 0x08025890 (rom 0x025890)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025890
	.type func_08025890, %function
func_08025890:
	push	{lr}
	ldrh	r0, [r0, #4]
	cmp	r0, #8
	ble	.L0802589C
	movs	r0, #0
	b	.L0802589E
.L0802589C:
	movs	r0, #1
.L0802589E:
	pop	{r1}
	bx	r1
	.size func_08025890, .-func_08025890

@ ============================================================
@ func_080258A4   stan 0x08025B10   ours 0x080258A4 (rom 0x0258A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080258A4
	.type func_080258A4, %function
func_080258A4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	movs	r4, #0
	bl	func_08025890
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080258C0
	ldr	r0, [r5, #0x34]
	ldr	r0, [r0, #8]
	subs	r0, #1
	cmp	r0, #1
	bhi	.L080258C0
	movs	r4, #1
.L080258C0:
	ldr	r0, [r5, #0x34]
	ldrh	r0, [r0, #0x12]
	lsls	r1, r0, #0x1b
	lsrs	r0, r1, #0x1b
	cmp	r0, #0x15
	bls	.L080258CE
	adds	r4, #1
.L080258CE:
	lsrs	r0, r1, #0x1b
	cmp	r0, #5
	bhi	.L080258D6
	adds	r4, #2
.L080258D6:
	ldr	r0, [r5, #0x38]
	bl	sub_0800E4D0
	cmp	r0, #0
	bne	.L080258E2
	adds	r4, #2
.L080258E2:
	adds	r0, r5, #0
	bl	func_080256D8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080258F0
	adds	r4, #0xa
.L080258F0:
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080258A4, .-func_080258A4

@ ============================================================
@ func_080258F8   stan 0x08025B64   ours 0x080258F8 (rom 0x0258F8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080258F8
	.type func_080258F8, %function
func_080258F8:
	push	{r4, r5, r6, lr}
	sub	sp, #0x28
	adds	r6, r0, #0
	cmp	r1, #0x22
	bhi	.L0802599C
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08025910
	.word	0x0802599C
	.word	0x0802599C
	.word	0x08025A46
	.word	0x080259A6
	.word	0x080259B4
	.word	0x080259BC
	.word	0x080259C6
	.word	0x080259D0
	.word	0x080259DA
	.word	0x080259E2
	.word	0x080259FC
	.word	0x08025A62
	.word	0x08025A8C
	.word	0x08025A98
	.word	0x08025AA2
	.word	0x08025AAE
	.word	0x08025ABA
	.word	0x08025AC6
	.word	0x08025AD0
	.word	0x08025ADC
	.word	0x08025AE8
	.word	0x08025AF4
	.word	0x08025AFE
	.word	0x08025B0A
	.word	0x08025B16
	.word	0x08025B22
	.word	0x08025B2C
	.word	0x08025B38
	.word	0x08025B44
	.word	0x08025B50
	.word	0x08025B5A
	.word	0x08025B66
	.word	0x08025B72
	.word	0x08025B7E
	.word	0x08025BA0
.L0802599C:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	b	.L08025BC2
	.word	0x30806970
	.word	0x1C306801
	.word	0xFB8BF0AD
	.word	0xAC02E106
	.word	0x21051C20
	.word	0x466CE016
	.word	0x1C203409
	.word	0xE011210D
	.word	0x340A466C
	.word	0x21151C20
	.word	0x466CE00C
	.word	0x1C20340B
	.word	0xE007211D
	.word	0x1C20AC03
	.word	0xE0032125
	.word	0x340D466C
	.word	0x212D1C20
	.word	0xF88FF7E8
	.word	0x1C211C30
	.word	0xFAD5F001
	.word	0x6820E0E4
	.word	0x466CE020
	.word	0x1C20340E
	.word	0xF7E8214D
	.word	0x1C30F882
	.word	0xF0011C21
	.word	0x6830FAC8
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0AD6809
	.word	0x6804FB54
	.word	0x42AC6845
	.word	0x6820D008
	.word	0xF955F7E3
	.word	0x28000600
	.word	0x3404D0E1
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7E321B6
	.word	0xE0BDF898
	.word	0xFFA9F0AA
	.word	0x28001C01
	.word	0x310FDA00
	.word	0x01091109
	.word	0x31051A41
	.word	0xF0011C30
	.word	0xE0AFFD28
	.word	0xAC016975
	.word	0x21361C20
	.word	0xF90DF7E8
	.word	0x46687821
	.word	0x78003005
	.word	0x43080200
	.word	0x31064669
	.word	0x04097809
	.word	0x46684301
	.word	0xFAADF7E9
	.word	0x6975E082
	.word	0x340F466C
	.word	0x21111C20
	.word	0x6975E076
	.word	0x1C20AC04
	.word	0xE0712112
	.word	0x466C6975
	.word	0x1C203411
	.word	0xE06B2113
	.word	0x466C6975
	.word	0x1C203412
	.word	0xE0652114
	.word	0x466C6975
	.word	0x1C203413
	.word	0xE05F2115
	.word	0xAC056975
	.word	0x21161C20
	.word	0x6975E05A
	.word	0x3415466C
	.word	0x21171C20
	.word	0x6975E054
	.word	0x3416466C
	.word	0x21181C20
	.word	0x6975E04E
	.word	0x3417466C
	.word	0x21191C20
	.word	0x6975E048
	.word	0x1C20AC06
	.word	0xE043211A
	.word	0x466C6975
	.word	0x1C203419
	.word	0xE03D211B
	.word	0x466C6975
	.word	0x1C20341A
	.word	0xE037211C
	.word	0x466C6975
	.word	0x1C20341B
	.word	0xE031211D
	.word	0xAC076975
	.word	0x211E1C20
	.word	0x6975E02C
	.word	0x341D466C
	.word	0x211F1C20
	.word	0x6975E026
	.word	0x341E466C
	.word	0x21201C20
	.word	0x6975E020
	.word	0x341F466C
	.word	0x21211C20
	.word	0x6975E01A
	.word	0x1C20AC08
	.word	0xE0152122
	.word	0x466C6975
	.word	0x1C203421
	.word	0xE00F2123
	.word	0x466C6975
	.word	0x1C203422
	.word	0xE0092124
	.word	0x466C6975
	.word	0x1C203423
	.word	0xE0032125
	.word	0xAC096975
	.word	0x21261C20
	.word	0xF9D3F7E8
	.word	0x46687821
	.word	0xFA47F7E9
	.word	0x1C306DEB
	.word	0x22004669
	.word	0xFA99F0AD
	.word	0x6975E010
	.word	0x3425466C
	.word	0x21331C20
	.word	0xF9C1F7E8
	.word	0x46687821
	.word	0xFA35F7E9
	.word	0x1C306DEB
	.word	0x22004669
	.word	0xFA87F0AD
.L08025BC2:
	add	sp, #0x28
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080258F8, .-func_080258F8

@ ============================================================
@ func_08025BCC   stan 0x08025E38   ours 0x08025BCC (rom 0x025BCC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025BCC
	.type func_08025BCC, %function
func_08025BCC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x38]
	adds	r0, #0x54
	bl	sub_0800F4A0
	adds	r0, r4, #0
	bl	func_0802A31C
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r5, #0
	movs	r0, #0x11
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L08025C2E
	cmp	r3, #1
	bgt	.L08025BFC
	cmp	r3, #0
	beq	.L08025C44
	b	.L08025C56
.L08025BFC:
	cmp	r3, #2
	beq	.L08025C06
	cmp	r3, #3
	beq	.L08025C1C
	b	.L08025C56
.L08025C06:
	adds	r0, r4, #0
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L08025C54
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08025C1C:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L08025C54
.L08025C2E:
	adds	r0, r4, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r5, [r0, #4]
	b	.L08025C52
	.word	0xFFF60000
.L08025C40:
	ldr	r0, [r4]
	b	.L08025C84
.L08025C44:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L08025C52:
	str	r1, [r0, #8]
.L08025C54:
	str	r2, [r0, #0x14]
.L08025C56:
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08025C80
.L08025C6E:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025C40
	adds	r4, #4
	cmp	r4, r5
	bne	.L08025C6E
.L08025C80:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08025C84:
	movs	r1, #0x6a
	bl	func_08008B74
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08025BCC, .-func_08025BCC

@ ============================================================
@ func_08025C90   stan 0x08025EFC   ours 0x08025C90 (rom 0x025C90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025C90
	.type func_08025C90, %function
func_08025C90:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r0, [r4, #0x38]
	adds	r0, #0x54
	bl	sub_0800F4D0
	adds	r0, r4, #0
	bl	func_0802A31C
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r5, #0
	movs	r0, #0x11
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L08025CF6
	cmp	r3, #1
	bgt	.L08025CC4
	cmp	r3, #0
	beq	.L08025D0C
	b	.L08025D1E
.L08025CC4:
	cmp	r3, #2
	beq	.L08025CCE
	cmp	r3, #3
	beq	.L08025CE4
	b	.L08025D1E
.L08025CCE:
	adds	r0, r4, #0
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L08025D1C
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08025CE4:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L08025D1C
.L08025CF6:
	adds	r0, r4, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r5, [r0, #4]
	b	.L08025D1A
	.word	0xFFF60000
.L08025D08:
	ldr	r0, [r4]
	b	.L08025D4C
.L08025D0C:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L08025D1A:
	str	r1, [r0, #8]
.L08025D1C:
	str	r2, [r0, #0x14]
.L08025D1E:
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08025D48
.L08025D36:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025D08
	adds	r4, #4
	cmp	r4, r5
	bne	.L08025D36
.L08025D48:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08025D4C:
	movs	r1, #0x6a
	bl	func_08008B74
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08025C90, .-func_08025C90

@ ============================================================
@ func_08025D58   stan 0x08025FC4   ours 0x08025D58 (rom 0x025D58)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025D58
	.type func_08025D58, %function
func_08025D58:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x38]
	adds	r0, #0x54
	bl	sub_0800F4B8
	adds	r0, r4, #0
	bl	func_0802A31C
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r5, #0
	movs	r0, #0x11
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L08025DBA
	cmp	r3, #1
	bgt	.L08025D88
	cmp	r3, #0
	beq	.L08025DD0
	b	.L08025DE2
.L08025D88:
	cmp	r3, #2
	beq	.L08025D92
	cmp	r3, #3
	beq	.L08025DA8
	b	.L08025DE2
.L08025D92:
	adds	r0, r4, #0
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L08025DE0
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08025DA8:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L08025DE0
.L08025DBA:
	adds	r0, r4, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r5, [r0, #4]
	b	.L08025DDE
	.word	0xFFF60000
.L08025DCC:
	ldr	r0, [r4]
	b	.L08025E10
.L08025DD0:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L08025DDE:
	str	r1, [r0, #8]
.L08025DE0:
	str	r2, [r0, #0x14]
.L08025DE2:
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08025E0C
.L08025DFA:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08025DCC
	adds	r4, #4
	cmp	r4, r5
	bne	.L08025DFA
.L08025E0C:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08025E10:
	movs	r1, #0x6a
	bl	func_08008B74
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x1C04B530
	.word	0x0C090409
	.word	0x30546BA0
	.word	0xFB62F7E9
	.word	0xF0041C20
	.word	0x1C21FA75
	.word	0x2500313C
	.word	0x70082011
	.word	0x30201C20
	.word	0x2B017803
	.word	0x2B01D01D
	.word	0x2B00DC02
	.word	0xE02CD024
	.word	0xD0022B02
	.word	0xD00B2B03
	.word	0x1C20E027
	.word	0x49033088
	.word	0x031222C0
	.word	0x60856041
	.word	0x0000E01E
	.word	0xFFF60000
	.word	0x30881C20
	.word	0x030921A0
	.word	0x031222C0
	.word	0x60856041
	.word	0x1C20E012
	.word	0x49023088
	.word	0x031222C0
	.word	0xE00A6045
	.word	0xFFF60000
	.word	0xE01F6820
	.word	0x30881C20
	.word	0x030921A0
	.word	0x031222C0
	.word	0x60816043
	.word	0x68206142
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0AD6809
	.word	0x6804F907
	.word	0x42AC6845
	.word	0x6820D008
	.word	0xFF08F7E2
	.word	0x28000600
	.word	0x3404D0E2
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7E2216A
	.word	0xBC30FE4B
	.word	0x4700BC01
	.size func_08025D58, .-func_08025D58

@ ============================================================
@ func_08025EE4   stan 0x08026150   ours 0x08025EE4 (rom 0x025EE4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08025EE4
	.type func_08025EE4, %function
func_08025EE4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r6, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	mov	r8, r2
	add	r4, sp, #8
	adds	r0, r4, #0
	bl	sub_0800E0D0
	adds	r0, r6, #0
	bl	sub_0800F07C
	adds	r7, r4, #0
	cmp	r0, #0
	beq	.L08025F10
	cmp	r0, #1
	beq	.L08025F3A
	b	.L08025F50
.L08025F10:
	mov	r4, sp
	adds	r4, #9
	mov	r0, sp
	adds	r1, r6, #0
	bl	sub_0800F084
	mov	r0, sp
	ldrb	r1, [r0]
	adds	r0, #1
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #2
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r4, #0
	bl	sub_0800E0DC
	b	.L08025F4C
.L08025F3A:
	mov	r4, sp
	adds	r4, #0xa
	adds	r0, r6, #0
	bl	sub_0800F0C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E128
.L08025F4C:
	ldrb	r0, [r4]
	strb	r0, [r7]
.L08025F50:
	ldr	r0, [r5, #0x34]
	adds	r4, r0, #0
	adds	r4, #0x54
	adds	r0, r7, #0
	bl	sub_0800E178
	cmp	r0, #0
	beq	.L08025F82
	adds	r0, r7, #0
	bl	sub_0800E174
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08025F82
	adds	r0, r7, #0
	bl	sub_0800E174
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800B234
.L08025F82:
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	ldr	r1, [r6]
	str	r1, [sp, #4]
	bl	sub_0800F3F8
	mov	r0, r8
	cmp	r0, #0
	beq	.L08025F9C
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	bl	sub_0800F508
.L08025F9C:
	adds	r0, r5, #0
	bl	func_0802A31C
	adds	r0, r5, #0
	adds	r0, #0x3c
	movs	r4, #0
	movs	r1, #0x11
	strb	r1, [r0]
	subs	r0, #0x1c
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L08025FEE
	cmp	r3, #1
	bgt	.L08025FBE
	cmp	r3, #0
	beq	.L08026004
	b	.L08026016
.L08025FBE:
	cmp	r3, #2
	beq	.L08025FC8
	cmp	r3, #3
	beq	.L08025FDC
	b	.L08026016
.L08025FC8:
	adds	r0, r5, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	b	.L08026014
	.word	0xFFF60000
.L08025FDC:
	adds	r0, r5, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	b	.L08026014
.L08025FEE:
	adds	r0, r5, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r4, [r0, #4]
	b	.L08026012
	.word	0xFFF60000
.L08026000:
	ldr	r0, [r4]
	b	.L08026044
.L08026004:
	adds	r0, r5, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L08026012:
	str	r1, [r0, #8]
.L08026014:
	str	r2, [r0, #0x14]
.L08026016:
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08026040
.L0802602E:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08026000
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802602E
.L08026040:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08026044:
	movs	r1, #0x6a
	bl	func_08008B74
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08025EE4, .-func_08025EE4

@ ============================================================
@ func_08026058   stan 0x080262C4   ours 0x08026058 (rom 0x026058)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08026058
	.type func_08026058, %function
func_08026058:
	push	{r4, r5, lr}
	sub	sp, #8
	ldr	r0, [r0, #0x34]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	adds	r0, r5, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080260CC
	adds	r0, r5, #0
	bl	sub_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080260CC
	adds	r0, r5, #0
	bl	sub_0800F1E4
	cmp	r0, #0
	beq	.L08026090
	cmp	r0, #1
	beq	.L080260B8
	b	.L080260CC
	.word	0x1C2C0000
	.byte	0x00
	.byte	0x00
.L08026090:
	add	r4, sp, #4
	mov	r0, sp
	adds	r1, r5, #0
	bl	sub_0800F1EC
	mov	r0, sp
	ldrb	r1, [r0]
	adds	r0, #1
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #2
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r4, #0
	bl	sub_0800E0DC
	b	.L080260D6
.L080260B8:
	mov	r4, sp
	adds	r4, #5
	adds	r0, r5, #0
	bl	sub_0800F238
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E128
	b	.L080260D6
.L080260CC:
	mov	r4, sp
	adds	r4, #6
	adds	r0, r4, #0
	bl	sub_0800E0D0
.L080260D6:
	ldrb	r0, [r4]
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08026058, .-func_08026058

@ ============================================================
@ func_080260E0   stan 0x0802634C   ours 0x080260E0 (rom 0x0260E0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080260E0
	.type func_080260E0, %function
func_080260E0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	ldr	r0, [r6, #0x38]
	bl	sub_0800EAD0
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r5, #0
	movs	r7, #1
	strb	r7, [r0]
	strb	r5, [r0, #1]
	ldr	r1, [pc, #0x64]
	movs	r2, #0x88
	lsls	r2, r2, #0xd
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	str	r2, [r0, #0x14]
	ldr	r4, [r6, #0x10]
	cmp	r4, #0
	beq	.L08026130
	ldr	r0, [r4]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0xb4
	ldr	r2, [pc, #0x44]
	bl	func_0805E594
	adds	r0, r4, #0
	adds	r0, #0xc8
	strb	r7, [r0]
	adds	r0, #2
	strb	r5, [r0]
	adds	r0, #1
	strb	r7, [r0]
.L08026130:
	adds	r3, r6, #0
	adds	r3, #0x3c
	movs	r0, #0x2f
	strb	r0, [r3]
	adds	r2, r6, #0
	adds	r2, #0x3d
	movs	r0, #0x78
	strb	r0, [r2]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x1c]
	strh	r0, [r1]
	ldrb	r0, [r3]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L08026156
	b	.L08026578
.L08026156:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0xFFF80000
	.word	0x000001DD
	.word	0x0000FFFF
	.word	0x08026170
	.word	0x08026258
	.word	0x08026332
	.word	0x080262CC
	.word	0x08026332
	.word	0x0802631C
	.word	0x08026332
	.word	0x0802644E
	.word	0x0802645A
	.word	0x0802656E
	.word	0x0802636A
	.word	0x0802654E
	.word	0x08026350
	.word	0x08026350
	.word	0x0802634A
	.word	0x08026350
	.word	0x08026356
	.word	0x0802635A
	.word	0x0802653C
	.word	0x08026548
	.word	0x0802635E
	.word	0x08026364
	.word	0x0802654E
	.word	0x08026442
	.word	0x08026448
	.word	0x08026454
	.word	0x080263B8
	.word	0x080263B8
	.word	0x0802638A
	.word	0x080263A8
	.word	0x080263A8
	.word	0x080263E8
	.word	0x08026402
	.word	0x0802641E
	.word	0x0802653C
	.word	0x080264A4
	.word	0x080264C0
	.word	0x080264D8
	.word	0x080264DE
	.word	0x080264E4
	.word	0x080264E8
	.word	0x080264EC
	.word	0x080264F2
	.word	0x080264F8
	.word	0x080264F8
	.word	0x080264FE
	.word	0x08026514
	.word	0x08026538
	.word	0x0802654E
	.word	0x08026542
	.word	0x0802653C
	.word	0x08026542
	.word	0x08026548
	.word	0x0802654E
	.word	0x08026552
	.word	0x0802653C
	.word	0x0802653C
	.word	0x08026542
	.word	0x08026542
	.word	0x30546BB0
	.word	0xFF88F7E8
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xFF4EF7E8
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFC74F7E7
	.word	0x1C201C01
	.word	0xF910F7E8
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFF26F7E8
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E83054
	.word	0x0600FF1B
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E7305C
	.word	0x1C01FC3B
	.word	0xF7E81C20
	.word	0x1C01F8D7
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFC2CF7E7
	.word	0x1C201C01
	.word	0xF8C8F7E8
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFC0CF7E7
	.word	0x1C201C01
	.word	0xF8A8F7E8
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFBFEF7E7
	.word	0x1C201C01
	.word	0xF89AF7E8
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E7305C
	.word	0x1C01FBF1
	.word	0xF7E81C20
	.word	0x1C01F88D
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E7305C
	.word	0x1C01FBE3
	.word	0xF7E81C20
	.word	0x1C01F87F
	.word	0x30064668
	.word	0xF7E77001
	.word	0x8038FB81
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02FE33
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFE0CF0AC
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02FDFF
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E83054
	.word	0x0600FE35
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02FDD5
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF00B1C10
	.word	0xE021FD09
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E83054
	.word	0x0600FE0B
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.byte	0x06
	.byte	0xE0
.L0802656A:
	ldr	r0, [r4]
	b	.L080265B2
	.word	0x25F67810
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L08026578:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	adds	r6, #0xc0
	cmp	r4, r5
	beq	.L080265AE
.L0802659C:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802656A
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802659C
.L080265AE:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080265B2:
	movs	r1, #0xb6
	bl	func_08008B74
	movs	r0, #1
	strb	r0, [r6]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080260E0, .-func_080260E0

@ ============================================================
@ func_080265C4   stan 0x08026830   ours 0x080265C4 (rom 0x0265C4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080265C4
	.type func_080265C4, %function
func_080265C4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	ldr	r0, [r6, #0x38]
	bl	sub_0800EADC
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r5, #0
	movs	r7, #1
	strb	r7, [r0]
	strb	r5, [r0, #1]
	ldr	r1, [pc, #0x64]
	movs	r2, #0x88
	lsls	r2, r2, #0xd
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	str	r2, [r0, #0x14]
	ldr	r4, [r6, #0x10]
	cmp	r4, #0
	beq	.L08026614
	ldr	r0, [r4]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0xb4
	ldr	r2, [pc, #0x44]
	bl	func_0805E594
	adds	r0, r4, #0
	adds	r0, #0xc8
	strb	r7, [r0]
	adds	r0, #2
	strb	r5, [r0]
	adds	r0, #1
	strb	r7, [r0]
.L08026614:
	adds	r3, r6, #0
	adds	r3, #0x3c
	movs	r0, #0x2f
	strb	r0, [r3]
	adds	r2, r6, #0
	adds	r2, #0x3d
	movs	r0, #0x78
	strb	r0, [r2]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x1c]
	strh	r0, [r1]
	ldrb	r0, [r3]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L0802663A
	b	.L08026A5C
.L0802663A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0xFFF80000
	.word	0x0000015F
	.word	0x0000FFFF
	.word	0x08026654
	.word	0x0802673C
	.word	0x08026816
	.word	0x080267B0
	.word	0x08026816
	.word	0x08026800
	.word	0x08026816
	.word	0x08026932
	.word	0x0802693E
	.word	0x08026A52
	.word	0x0802684E
	.word	0x08026A32
	.word	0x08026834
	.word	0x08026834
	.word	0x0802682E
	.word	0x08026834
	.word	0x0802683A
	.word	0x0802683E
	.word	0x08026A20
	.word	0x08026A2C
	.word	0x08026842
	.word	0x08026848
	.word	0x08026A32
	.word	0x08026926
	.word	0x0802692C
	.word	0x08026938
	.word	0x0802689C
	.word	0x0802689C
	.word	0x0802686E
	.word	0x0802688C
	.word	0x0802688C
	.word	0x080268CC
	.word	0x080268E6
	.word	0x08026902
	.word	0x08026A20
	.word	0x08026988
	.word	0x080269A4
	.word	0x080269BC
	.word	0x080269C2
	.word	0x080269C8
	.word	0x080269CC
	.word	0x080269D0
	.word	0x080269D6
	.word	0x080269DC
	.word	0x080269DC
	.word	0x080269E2
	.word	0x080269F8
	.word	0x08026A1C
	.word	0x08026A32
	.word	0x08026A26
	.word	0x08026A20
	.word	0x08026A26
	.word	0x08026A2C
	.word	0x08026A32
	.word	0x08026A36
	.word	0x08026A20
	.word	0x08026A20
	.word	0x08026A26
	.word	0x08026A26
	.word	0x30546BB0
	.word	0xFD16F7E8
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xFCDCF7E8
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFA02F7E7
	.word	0x1C201C01
	.word	0xFE9EF7E7
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFCB4F7E8
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E83054
	.word	0x0600FCA9
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E7305C
	.word	0x1C01F9C9
	.word	0xF7E71C20
	.word	0x1C01FE65
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xF9BAF7E7
	.word	0x1C201C01
	.word	0xFE56F7E7
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xF99AF7E7
	.word	0x1C201C01
	.word	0xFE36F7E7
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xF98CF7E7
	.word	0x1C201C01
	.word	0xFE28F7E7
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E7305C
	.word	0x1C01F97F
	.word	0xF7E71C20
	.word	0x1C01FE1B
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E7305C
	.word	0x1C01F971
	.word	0xF7E71C20
	.word	0x1C01FE0D
	.word	0x30064668
	.word	0xF7E77001
	.word	0x8038F90F
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02FBC1
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFB9AF0AC
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02FB8D
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E83054
	.word	0x0600FBC3
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02FB63
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF00B1C10
	.word	0xE021FA97
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E83054
	.word	0x0600FB99
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.byte	0x06
	.byte	0xE0
.L08026A4E:
	ldr	r0, [r4]
	b	.L08026A96
	.word	0x25F67810
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L08026A5C:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	adds	r6, #0xc0
	cmp	r4, r5
	beq	.L08026A92
.L08026A80:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08026A4E
	adds	r4, #4
	cmp	r4, r5
	bne	.L08026A80
.L08026A92:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08026A96:
	movs	r1, #0xb6
	bl	func_08008B74
	movs	r0, #1
	strb	r0, [r6]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080265C4, .-func_080265C4

@ ============================================================
@ func_08026AA8   stan 0x08026D14   ours 0x08026AA8 (rom 0x026AA8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08026AA8
	.type func_08026AA8, %function
func_08026AA8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r5, r1, #0x10
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r4, #0
	movs	r0, #0x11
	strb	r0, [r1]
	adds	r2, r6, #0
	adds	r2, #0x88
	movs	r0, #1
	strb	r0, [r2]
	strb	r4, [r2, #1]
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L08026B02
	cmp	r3, #1
	bgt	.L08026ADA
	cmp	r3, #0
	beq	.L08026B10
	b	.L08026B1E
.L08026ADA:
	cmp	r3, #2
	beq	.L08026AE4
	cmp	r3, #3
	beq	.L08026AF4
	b	.L08026B1E
.L08026AE4:
	ldr	r0, [pc, #8]
	movs	r1, #0xc0
	lsls	r1, r1, #0xc
	str	r0, [r2, #4]
	str	r4, [r2, #8]
	b	.L08026B1C
	.word	0xFFF60000
.L08026AF4:
	movs	r0, #0xa0
	lsls	r0, r0, #0xc
	movs	r1, #0xc0
	lsls	r1, r1, #0xc
	str	r0, [r2, #4]
	str	r4, [r2, #8]
	b	.L08026B1C
.L08026B02:
	ldr	r0, [pc, #8]
	movs	r1, #0xc0
	lsls	r1, r1, #0xc
	str	r4, [r2, #4]
	b	.L08026B1A
	.word	0xFFF60000
.L08026B10:
	movs	r0, #0xa0
	lsls	r0, r0, #0xc
	movs	r1, #0xc0
	lsls	r1, r1, #0xc
	str	r3, [r2, #4]
.L08026B1A:
	str	r0, [r2, #8]
.L08026B1C:
	str	r1, [r2, #0x14]
.L08026B1E:
	ldr	r4, [r6, #0x10]
	cmp	r4, #0
	beq	.L08026B4E
	ldr	r0, [r4]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0xb4
	adds	r2, r5, #0
	bl	func_0805E594
	adds	r0, r4, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L08026B4E:
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r0, r6, #0
	adds	r0, #0x7c
	ldr	r1, [pc, #0x1c]
	strh	r1, [r0]
	adds	r1, r6, #0
	adds	r1, #0x3c
	ldrb	r1, [r1]
	adds	r7, r0, #0
	cmp	r1, #0x39
	bls	.L08026B68
	b	.L08026F84
.L08026B68:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000FFFF
	.word	0x08026B7C
	.word	0x08026C64
	.word	0x08026D3E
	.word	0x08026CD8
	.word	0x08026D3E
	.word	0x08026D28
	.word	0x08026D3E
	.word	0x08026E5A
	.word	0x08026E66
	.word	0x08026F76
	.word	0x08026D76
	.word	0x08026F5A
	.word	0x08026D5C
	.word	0x08026D5C
	.word	0x08026D56
	.word	0x08026D5C
	.word	0x08026D62
	.word	0x08026D66
	.word	0x08026F48
	.word	0x08026F54
	.word	0x08026D6A
	.word	0x08026D70
	.word	0x08026F5A
	.word	0x08026E4E
	.word	0x08026E54
	.word	0x08026E60
	.word	0x08026DC4
	.word	0x08026DC4
	.word	0x08026D96
	.word	0x08026DB4
	.word	0x08026DB4
	.word	0x08026DF4
	.word	0x08026E0E
	.word	0x08026E2A
	.word	0x08026F48
	.word	0x08026EB0
	.word	0x08026ECC
	.word	0x08026EE4
	.word	0x08026EEA
	.word	0x08026EF0
	.word	0x08026EF4
	.word	0x08026EF8
	.word	0x08026EFE
	.word	0x08026F04
	.word	0x08026F04
	.word	0x08026F0A
	.word	0x08026F20
	.word	0x08026F44
	.word	0x08026F5A
	.word	0x08026F4E
	.word	0x08026F48
	.word	0x08026F4E
	.word	0x08026F54
	.word	0x08026F5A
	.word	0x08026F5E
	.word	0x08026F48
	.word	0x08026F48
	.word	0x08026F4E
	.word	0x08026F4E
	.word	0x30546BB0
	.word	0xFA82F7E8
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xFA48F7E8
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFF6EF7E6
	.word	0x1C201C01
	.word	0xFC0AF7E7
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFA20F7E8
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E83054
	.word	0x0600FA15
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FF35
	.word	0xF7E71C20
	.word	0x1C01FBD1
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFF26F7E6
	.word	0x1C201C01
	.word	0xFBC2F7E7
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFF06F7E6
	.word	0x1C201C01
	.word	0xFBA2F7E7
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFEF8F7E6
	.word	0x1C201C01
	.word	0xFB94F7E7
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FEEB
	.word	0xF7E71C20
	.word	0x1C01FB87
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FEDD
	.word	0xF7E71C20
	.word	0x1C01FB79
	.word	0x30064668
	.word	0xF7E67001
	.word	0x8038FE7B
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02F92D
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xF906F0AC
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02F8F9
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E83054
	.word	0x0600F92F
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AC212C
	.word	0x1C02F8CF
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF00B1C10
	.word	0xE021F803
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E83054
	.word	0x0600F905
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.word	0x1C30E006
	.word	0x7800303D
	.word	0x280025F6
	.word	0x25F2D000
.L08026F84:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	adds	r1, r6, #0
	adds	r1, #0xc0
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08026AA8, .-func_08026AA8

@ ============================================================
@ func_08026FA0   stan 0x0802720C   ours 0x08026FA0 (rom 0x026FA0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08026FA0
	.type func_08026FA0, %function
func_08026FA0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	sb, r1
	adds	r0, #0x88
	movs	r7, #0
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0]
	strb	r7, [r0, #1]
	ldr	r1, [pc, #0x88]
	movs	r2, #0x88
	lsls	r2, r2, #0xd
	str	r1, [r0, #4]
	str	r7, [r0, #8]
	str	r2, [r0, #0x14]
	ldr	r5, [r6, #0x10]
	cmp	r5, #0
	beq	.L08027002
	mov	r0, sb
	bl	sub_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	mov	r3, r8
	strb	r3, [r0]
	adds	r0, #2
	strb	r7, [r0]
	adds	r0, #1
	strb	r3, [r0]
.L08027002:
	ldr	r4, [r6, #0x38]
	adds	r4, #0x60
	mov	r0, sb
	bl	sub_0800DB10
	adds	r1, r0, #0
	adds	r0, r4, #0
	movs	r2, #1
	bl	sub_0800FEA8
	adds	r3, r6, #0
	adds	r3, #0x3c
	movs	r0, #0x34
	strb	r0, [r3]
	adds	r2, r6, #0
	adds	r2, #0x3d
	movs	r0, #0x78
	strb	r0, [r2]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x1c]
	strh	r0, [r1]
	ldrb	r0, [r3]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L0802703C
	b	.L0802745C
.L0802703C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0xFFF80000
	.word	0x0000FFFF
	.word	0x08027054
	.word	0x0802713C
	.word	0x08027216
	.word	0x080271B0
	.word	0x08027216
	.word	0x08027200
	.word	0x08027216
	.word	0x08027332
	.word	0x0802733E
	.word	0x08027452
	.word	0x0802724E
	.word	0x08027432
	.word	0x08027234
	.word	0x08027234
	.word	0x0802722E
	.word	0x08027234
	.word	0x0802723A
	.word	0x0802723E
	.word	0x08027420
	.word	0x0802742C
	.word	0x08027242
	.word	0x08027248
	.word	0x08027432
	.word	0x08027326
	.word	0x0802732C
	.word	0x08027338
	.word	0x0802729C
	.word	0x0802729C
	.word	0x0802726E
	.word	0x0802728C
	.word	0x0802728C
	.word	0x080272CC
	.word	0x080272E6
	.word	0x08027302
	.word	0x08027420
	.word	0x08027388
	.word	0x080273A4
	.word	0x080273BC
	.word	0x080273C2
	.word	0x080273C8
	.word	0x080273CC
	.word	0x080273D0
	.word	0x080273D6
	.word	0x080273DC
	.word	0x080273DC
	.word	0x080273E2
	.word	0x080273F8
	.word	0x0802741C
	.word	0x08027432
	.word	0x08027426
	.word	0x08027420
	.word	0x08027426
	.word	0x0802742C
	.word	0x08027432
	.word	0x08027436
	.word	0x08027420
	.word	0x08027420
	.word	0x08027426
	.word	0x08027426
	.word	0x30546BB0
	.word	0xF816F7E8
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xFFDCF7E7
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFD02F7E6
	.word	0x1C201C01
	.word	0xF99EF7E7
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFFB4F7E7
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E73054
	.word	0x0600FFA9
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FCC9
	.word	0xF7E71C20
	.word	0x1C01F965
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFCBAF7E6
	.word	0x1C201C01
	.word	0xF956F7E7
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFC9AF7E6
	.word	0x1C201C01
	.word	0xF936F7E7
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFC8CF7E6
	.word	0x1C201C01
	.word	0xF928F7E7
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FC7F
	.word	0xF7E71C20
	.word	0x1C01F91B
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FC71
	.word	0xF7E71C20
	.word	0x1C01F90D
	.word	0x30064668
	.word	0xF7E67001
	.word	0x8038FC0F
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02FEC1
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFE9AF0AB
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02FE8D
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E73054
	.word	0x0600FEC3
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02FE63
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF00A1C10
	.word	0xE021FD97
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E73054
	.word	0x0600FE99
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.byte	0x06
	.byte	0xE0
.L0802744E:
	ldr	r0, [r4]
	b	.L08027496
	.word	0x25F67810
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L0802745C:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	adds	r6, #0xc0
	cmp	r4, r5
	beq	.L08027492
.L08027480:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802744E
	adds	r4, #4
	cmp	r4, r5
	bne	.L08027480
.L08027492:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08027496:
	movs	r1, #0xbc
	bl	func_08008B74
	movs	r0, #1
	strb	r0, [r6]
	add	sp, #8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08026FA0, .-func_08026FA0

@ ============================================================
@ func_080274B0   stan 0x0802771C   ours 0x080274B0 (rom 0x0274B0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080274B0
	.type func_080274B0, %function
func_080274B0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	ldr	r0, [r6, #0x34]
	ldr	r2, [pc, #0x70]
	adds	r0, r0, r2
	bl	func_0809A610
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r5, #0
	movs	r7, #1
	strb	r7, [r0]
	strb	r5, [r0, #1]
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	str	r5, [r0, #4]
	str	r5, [r0, #8]
	str	r1, [r0, #0x14]
	ldr	r4, [r6, #0x10]
	cmp	r4, #0
	beq	.L08027502
	ldr	r0, [r4]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0xb4
	movs	r2, #0x6a
	bl	func_0805E594
	adds	r0, r4, #0
	adds	r0, #0xc8
	strb	r7, [r0]
	adds	r0, #2
	strb	r5, [r0]
	adds	r0, #1
	strb	r7, [r0]
.L08027502:
	adds	r2, r6, #0
	adds	r2, #0x3c
	movs	r0, #0x31
	strb	r0, [r2]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x1c]
	strh	r0, [r1]
	ldrb	r0, [r2]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L08027520
	b	.L08027944
.L08027520:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00001AA8
	.word	0x0000FFFF
	.word	0x08027538
	.word	0x08027620
	.word	0x080276FA
	.word	0x08027694
	.word	0x080276FA
	.word	0x080276E4
	.word	0x080276FA
	.word	0x08027816
	.word	0x08027822
	.word	0x08027936
	.word	0x08027732
	.word	0x08027916
	.word	0x08027718
	.word	0x08027718
	.word	0x08027712
	.word	0x08027718
	.word	0x0802771E
	.word	0x08027722
	.word	0x08027904
	.word	0x08027910
	.word	0x08027726
	.word	0x0802772C
	.word	0x08027916
	.word	0x0802780A
	.word	0x08027810
	.word	0x0802781C
	.word	0x08027780
	.word	0x08027780
	.word	0x08027752
	.word	0x08027770
	.word	0x08027770
	.word	0x080277B0
	.word	0x080277CA
	.word	0x080277E6
	.word	0x08027904
	.word	0x0802786C
	.word	0x08027888
	.word	0x080278A0
	.word	0x080278A6
	.word	0x080278AC
	.word	0x080278B0
	.word	0x080278B4
	.word	0x080278BA
	.word	0x080278C0
	.word	0x080278C0
	.word	0x080278C6
	.word	0x080278DC
	.word	0x08027900
	.word	0x08027916
	.word	0x0802790A
	.word	0x08027904
	.word	0x0802790A
	.word	0x08027910
	.word	0x08027916
	.word	0x0802791A
	.word	0x08027904
	.word	0x08027904
	.word	0x0802790A
	.word	0x0802790A
	.word	0x30546BB0
	.word	0xFDA4F7E7
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17E
	.word	0xE17BD000
	.word	0x006D25A7
	.word	0x1C30E178
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16DE08C
	.word	0xD0092802
	.word	0x1C30E16A
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1571C0D
	.word	0x30546BB0
	.word	0xFD6AF7E7
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFA90F7E6
	.word	0x1C201C01
	.word	0xFF2CF7E6
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFD42F7E7
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE125D000
	.word	0x6BB0E107
	.word	0xF7E73054
	.word	0x0600FD37
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E11A
	.word	0x259BE118
	.word	0xE115006D
	.word	0x006D25CF
	.word	0x254EE112
	.word	0x2546E110
	.word	0x259FE10E
	.word	0xE10B006D
	.word	0x006D25A1
	.word	0x1C30E108
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FA57
	.word	0xF7E61C20
	.word	0x1C01FEF3
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFA48F7E6
	.word	0x1C201C01
	.word	0xFEE4F7E6
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DE
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFA28F7E6
	.word	0x1C201C01
	.word	0xFEC4F7E6
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFA1AF7E6
	.word	0x1C201C01
	.word	0xFEB6F7E6
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01FA0D
	.word	0xF7E61C20
	.word	0x1C01FEA9
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E6305C
	.word	0x1C01F9FF
	.word	0xF7E61C20
	.word	0x1C01FE9B
	.word	0x30064668
	.word	0xF7E67001
	.word	0x8038F99D
	.word	0x25FDE09C
	.word	0xE099006D
	.word	0x006D25CB
	.word	0x2589E096
	.word	0xE093006D
	.word	0x006D258B
	.word	0x6830E090
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02FC4F
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07FD003
	.word	0xD00B2802
	.word	0x25EAE07C
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFC28F0AB
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02FC1B
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04E
	.word	0xE04B006D
	.word	0xE04925FE
	.word	0xE04725FA
	.word	0x006D2591
	.word	0x258FE044
	.word	0xE041006D
	.word	0x006D258D
	.word	0x6BB0E03E
	.word	0xF7E73054
	.word	0x0600FC51
	.word	0x006D25A5
	.word	0xD0352800
	.word	0xE0333D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02FBF1
	.word	0x8C504903
	.word	0xD0274288
	.word	0xF00A1C10
	.word	0xE023FB25
	.word	0x00000792
	.word	0xE01F253E
	.word	0x006D25A3
	.word	0x25A9E01C
	.word	0xE019006D
	.word	0x006D259D
	.word	0x2542E016
	.word	0x6BB0E014
	.word	0xF7E73054
	.word	0x0600FC27
	.word	0x006D25E3
	.word	0xD10B2800
	.word	0x006D25AB
	.byte	0x08
	.byte	0xE0
.L08027932:
	ldr	r0, [r4]
	b	.L0802797E
	.word	0x303D1C30
	.word	0x25F67800
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L08027944:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	adds	r6, #0xc0
	cmp	r4, r5
	beq	.L0802797A
.L08027968:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08027932
	adds	r4, #4
	cmp	r4, r5
	bne	.L08027968
.L0802797A:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802797E:
	movs	r1, #0x6a
	bl	func_08008B74
	movs	r0, #1
	strb	r0, [r6]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080274B0, .-func_080274B0

@ ============================================================
@ func_08027990   stan 0x08027BFC   ours 0x08027990 (rom 0x027990)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08027990
	.type func_08027990, %function
func_08027990:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r6, r0, #0
	ldr	r0, [r6, #0x34]
	ldr	r1, [pc, #0xf0]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080279B2
	b	.L08027F00
.L080279B2:
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #4
	beq	.L080279BE
	b	.L08027F00
.L080279BE:
	ldr	r0, [r6, #0x34]
	movs	r2, #0xe5
	lsls	r2, r2, #5
	adds	r0, r0, r2
	bl	sub_0800FFB0
	cmp	r0, #0
	bne	.L080279D0
	b	.L08027F16
.L080279D0:
	ldr	r0, [r6, #0x34]
	movs	r3, #0xe5
	lsls	r3, r3, #5
	adds	r0, r0, r3
	bl	sub_0800FFB4
	adds	r4, r0, #0
	ldr	r0, [r6, #0x34]
	movs	r1, #0xe5
	lsls	r1, r1, #5
	adds	r0, r0, r1
	bl	func_0800FFB8
	adds	r5, r0, #0
	adds	r7, r6, #0
	adds	r7, #0x88
	movs	r2, #0x3c
	adds	r2, r2, r6
	mov	sl, r2
	adds	r3, r6, #0
	adds	r3, #0xc0
	str	r3, [sp, #0x10]
	movs	r0, #0x7c
	adds	r0, r0, r6
	mov	sb, r0
	cmp	r4, r5
	beq	.L08027A1E
.L08027A06:
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xae
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r4, #1
	cmp	r4, r5
	bne	.L08027A06
.L08027A1E:
	ldr	r0, [r6, #0x34]
	movs	r3, #0xe5
	lsls	r3, r3, #5
	adds	r0, r0, r3
	bl	func_08010004
	movs	r0, #0
	mov	r8, r0
	str	r0, [r7, #4]
	str	r0, [r7, #8]
	str	r0, [r7, #0x14]
	ldr	r5, [r6, #0x10]
	cmp	r5, #0
	beq	.L08027A6C
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r4, [r0]
	adds	r4, #0x36
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	mov	r2, r8
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L08027A6C:
	movs	r0, #0x2e
	mov	r3, sl
	strb	r0, [r3]
	movs	r0, #1
	ldr	r1, [sp, #0x10]
	strb	r0, [r1]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	ldr	r0, [pc, #0x18]
	mov	r2, sb
	strh	r0, [r2]
	ldrb	r0, [r3]
	cmp	r0, #0x39
	bls	.L08027A8A
	b	.L08027EC4
.L08027A8A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00001C2C
	.word	0x0000FFFF
	.word	0x08027AA0
	.word	0x08027B88
	.word	0x08027C62
	.word	0x08027BFC
	.word	0x08027C62
	.word	0x08027C4C
	.word	0x08027C62
	.word	0x08027D94
	.word	0x08027DA0
	.word	0x08027EB6
	.word	0x08027C9A
	.word	0x08027E96
	.word	0x08027C80
	.word	0x08027C80
	.word	0x08027C7A
	.word	0x08027C80
	.word	0x08027C86
	.word	0x08027C8A
	.word	0x08027E84
	.word	0x08027E90
	.word	0x08027C8E
	.word	0x08027C94
	.word	0x08027E96
	.word	0x08027D88
	.word	0x08027D8E
	.word	0x08027D9A
	.word	0x08027CE8
	.word	0x08027CE8
	.word	0x08027CBA
	.word	0x08027CD8
	.word	0x08027CD8
	.word	0x08027D18
	.word	0x08027D3C
	.word	0x08027D62
	.word	0x08027E84
	.word	0x08027DEC
	.word	0x08027E08
	.word	0x08027E20
	.word	0x08027E26
	.word	0x08027E2C
	.word	0x08027E30
	.word	0x08027E34
	.word	0x08027E3A
	.word	0x08027E40
	.word	0x08027E40
	.word	0x08027E46
	.word	0x08027E5C
	.word	0x08027E80
	.word	0x08027E96
	.word	0x08027E8A
	.word	0x08027E84
	.word	0x08027E8A
	.word	0x08027E90
	.word	0x08027E96
	.word	0x08027E9A
	.word	0x08027E84
	.word	0x08027E84
	.word	0x08027E8A
	.word	0x08027E8A
	.word	0x30546BB0
	.word	0xFAF0F7E7
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E184
	.word	0x2800DC03
	.word	0xE16ED100
	.word	0x2802E18A
	.word	0xE187D000
	.word	0x006D25A7
	.word	0x1C30E184
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE179E08C
	.word	0xD0092802
	.word	0x1C30E176
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1631C0D
	.word	0x30546BB0
	.word	0xFAB6F7E7
	.word	0x28000600
	.word	0xE13ED100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFFDCF7E5
	.word	0x1C201C01
	.word	0xFC78F7E6
	.word	0x70084669
	.word	0xE0874668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFA8EF7E7
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE131D000
	.word	0x6BB0E113
	.word	0xF7E73054
	.word	0x0600FA83
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E126
	.word	0x259BE124
	.word	0xE121006D
	.word	0x006D25CF
	.word	0x254EE11E
	.word	0x2546E11C
	.word	0x259FE11A
	.word	0xE117006D
	.word	0x006D25A1
	.word	0x1C30E114
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FFA3
	.word	0xF7E61C20
	.word	0x1C01FC3F
	.word	0x30014668
	.word	0x25F5E060
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFF94F7E5
	.word	0x1C201C01
	.word	0xFC30F7E6
	.word	0x46681C01
	.word	0xE02B3002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0EA
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFF74F7E5
	.word	0x1C201C01
	.word	0xFC10F7E6
	.word	0x46681C01
	.word	0xE0313003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFF66F7E5
	.word	0x1C201C01
	.word	0xFC02F7E6
	.word	0xA8011C01
	.word	0xF7E57001
	.word	0x464AFF05
	.word	0xE0C38010
	.word	0x6BB4256E
	.word	0x305C1C20
	.word	0xFF54F7E5
	.word	0x1C201C01
	.word	0xFBF0F7E6
	.word	0x46681C01
	.word	0x70013005
	.word	0xFEF2F7E5
	.word	0x8018464B
	.word	0x2572E0B0
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FF41
	.word	0xF7E61C20
	.word	0x1C01FBDD
	.word	0x30064668
	.word	0xF7E57001
	.word	0x4649FEDF
	.word	0xE09D8008
	.word	0x006D25FD
	.word	0x25CBE09A
	.word	0xE097006D
	.word	0x006D2589
	.word	0x258BE094
	.word	0xE091006D
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xF990F0AB
	.word	0x1C301C02
	.word	0x7800303E
	.word	0xD00D2801
	.word	0xDC022801
	.word	0xD0032800
	.word	0x2802E080
	.word	0xE07DD00C
	.word	0x490125EA
	.word	0x0000E04F
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xF968F0AB
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02F95B
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04E
	.word	0xE04B006D
	.word	0xE04925FE
	.word	0xE04725FA
	.word	0x006D2591
	.word	0x258FE044
	.word	0xE041006D
	.word	0x006D258D
	.word	0x6BB0E03E
	.word	0xF7E73054
	.word	0x0600F991
	.word	0x006D25A5
	.word	0xD0352800
	.word	0xE0333D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AB212C
	.word	0x1C02F931
	.word	0x8C504903
	.word	0xD0274288
	.word	0xF00A1C10
	.word	0xE023F865
	.word	0x00000792
	.word	0xE01F253E
	.word	0x006D25A3
	.word	0x25A9E01C
	.word	0xE019006D
	.word	0x006D259D
	.word	0x2542E016
	.word	0x6BB0E014
	.word	0xF7E73054
	.word	0x0600F967
	.word	0x006D25E3
	.word	0xD10B2800
	.word	0x006D25AB
	.byte	0x08
	.byte	0xE0
.L08027EB2:
	ldr	r0, [r4]
	b	.L08027EFC
	.word	0x303D1C30
	.word	0x25F67800
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L08027EC4:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08027EF8
.L08027EE6:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08027EB2
	adds	r4, #4
	cmp	r4, r5
	bne	.L08027EE6
.L08027EF8:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08027EFC:
	movs	r1, #0x6e
	b	.L080283C2
.L08027F00:
	adds	r0, r6, #0
	bl	func_08026058
	mov	r4, sp
	adds	r4, #7
	strb	r0, [r4]
	adds	r0, r4, #0
	bl	sub_0800E178
	cmp	r0, #0
	bne	.L08027F1A
.L08027F16:
	movs	r0, #0
	b	.L080283C8
.L08027F1A:
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r3, #0xae
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r2, [r1]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r1, r6, #0
	adds	r1, #0xc0
	movs	r0, #1
	strb	r0, [r1]
	adds	r2, r6, #0
	adds	r2, #0x3c
	movs	r0, #0xe
	strb	r0, [r2]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	subs	r1, #0x44
	ldr	r0, [pc, #0x18]
	strh	r0, [r1]
	ldrb	r0, [r2]
	mov	sb, r1
	cmp	r0, #0x39
	bls	.L08027F50
	b	.L08028388
.L08027F50:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000FFFF
	.word	0x08027F64
	.word	0x0802804C
	.word	0x08028126
	.word	0x080280C0
	.word	0x08028126
	.word	0x08028110
	.word	0x08028126
	.word	0x08028258
	.word	0x08028264
	.word	0x0802837A
	.word	0x0802815E
	.word	0x0802835A
	.word	0x08028144
	.word	0x08028144
	.word	0x0802813E
	.word	0x08028144
	.word	0x0802814A
	.word	0x0802814E
	.word	0x08028348
	.word	0x08028354
	.word	0x08028152
	.word	0x08028158
	.word	0x0802835A
	.word	0x0802824C
	.word	0x08028252
	.word	0x0802825E
	.word	0x080281AC
	.word	0x080281AC
	.word	0x0802817E
	.word	0x0802819C
	.word	0x0802819C
	.word	0x080281DC
	.word	0x08028200
	.word	0x08028226
	.word	0x08028348
	.word	0x080282B0
	.word	0x080282CC
	.word	0x080282E4
	.word	0x080282EA
	.word	0x080282F0
	.word	0x080282F4
	.word	0x080282F8
	.word	0x080282FE
	.word	0x08028304
	.word	0x08028304
	.word	0x0802830A
	.word	0x08028320
	.word	0x08028344
	.word	0x0802835A
	.word	0x0802834E
	.word	0x08028348
	.word	0x0802834E
	.word	0x08028354
	.word	0x0802835A
	.word	0x0802835E
	.word	0x08028348
	.word	0x08028348
	.word	0x0802834E
	.word	0x0802834E
	.word	0x30546BB0
	.word	0xF88EF7E7
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E184
	.word	0x2800DC03
	.word	0xE16ED100
	.word	0x2802E18A
	.word	0xE187D000
	.word	0x006D25A7
	.word	0x1C30E184
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE179E08C
	.word	0xD0092802
	.word	0x1C30E176
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1631C0D
	.word	0x30546BB0
	.word	0xF854F7E7
	.word	0x28000600
	.word	0xE13ED100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFD7AF7E5
	.word	0x1C201C01
	.word	0xFA16F7E6
	.word	0xA8021C01
	.word	0x0000E09A
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xF82CF7E7
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE131D000
	.word	0x6BB0E113
	.word	0xF7E73054
	.word	0x0600F821
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E126
	.word	0x259BE124
	.word	0xE121006D
	.word	0x006D25CF
	.word	0x254EE11E
	.word	0x2546E11C
	.word	0x259FE11A
	.word	0xE117006D
	.word	0x006D25A1
	.word	0x1C30E114
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FD41
	.word	0xF7E61C20
	.word	0x1C01F9DD
	.word	0x30094668
	.word	0x25F5E03A
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFD32F7E5
	.word	0x1C201C01
	.word	0xF9CEF7E6
	.word	0x46681C01
	.word	0xE03E300A
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0EA
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFD12F7E5
	.word	0x1C201C01
	.word	0xF9AEF7E6
	.word	0x46681C01
	.word	0xE031300B
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFD04F7E5
	.word	0x1C201C01
	.word	0xF9A0F7E6
	.word	0xA8031C01
	.word	0xF7E57001
	.word	0x464AFCA3
	.word	0xE0C38010
	.word	0x6BB4256E
	.word	0x305C1C20
	.word	0xFCF2F7E5
	.word	0x1C201C01
	.word	0xF98EF7E6
	.word	0x46681C01
	.word	0x7001300D
	.word	0xFC90F7E5
	.word	0x8018464B
	.word	0x2572E0B0
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FCDF
	.word	0xF7E61C20
	.word	0x1C01F97B
	.word	0x300E4668
	.word	0xF7E57001
	.word	0x4649FC7D
	.word	0xE09D8008
	.word	0x006D25FD
	.word	0x25CBE09A
	.word	0xE097006D
	.word	0x006D2589
	.word	0x258BE094
	.word	0xE091006D
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFF2EF0AA
	.word	0x1C301C02
	.word	0x7800303E
	.word	0xD00D2801
	.word	0xDC022801
	.word	0xD0032800
	.word	0x2802E080
	.word	0xE07DD00C
	.word	0x490125EA
	.word	0x0000E04F
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFF06F0AA
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02FEF9
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04E
	.word	0xE04B006D
	.word	0xE04925FE
	.word	0xE04725FA
	.word	0x006D2591
	.word	0x258FE044
	.word	0xE041006D
	.word	0x006D258D
	.word	0x6BB0E03E
	.word	0xF7E63054
	.word	0x0600FF2F
	.word	0x006D25A5
	.word	0xD0352800
	.word	0xE0333D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02FECF
	.word	0x8C504903
	.word	0xD0274288
	.word	0xF0091C10
	.word	0xE023FE03
	.word	0x00000792
	.word	0xE01F253E
	.word	0x006D25A3
	.word	0x25A9E01C
	.word	0xE019006D
	.word	0x006D259D
	.word	0x2542E016
	.word	0x6BB0E014
	.word	0xF7E63054
	.word	0x0600FF05
	.word	0x006D25E3
	.word	0xD10B2800
	.word	0x006D25AB
	.byte	0x08
	.byte	0xE0
.L08028376:
	ldr	r0, [r4]
	b	.L080283C0
	.word	0x303D1C30
	.word	0x25F67800
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L08028388:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L080283BC
.L080283AA:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08028376
	adds	r4, #4
	cmp	r4, r5
	bne	.L080283AA
.L080283BC:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080283C0:
	movs	r1, #0x6c
.L080283C2:
	bl	func_08008B74
	movs	r0, #1
.L080283C8:
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08027990, .-func_08027990

@ ============================================================
@ func_080283D8   stan 0x08028644   ours 0x080283D8 (rom 0x0283D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080283D8
	.type func_080283D8, %function
func_080283D8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	ldr	r0, [r6, #0x34]
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
	cmp	r4, #0
	beq	.L080283F2
	b	.L080288DA
.L080283F2:
	adds	r1, r6, #0
	adds	r1, #0xc0
	movs	r0, #1
	strb	r0, [r1]
	subs	r1, #0x84
	movs	r0, #0xb
	strb	r0, [r1]
	adds	r2, r6, #0
	adds	r2, #0x88
	movs	r0, #0xa8
	lsls	r0, r0, #0xd
	str	r4, [r2, #4]
	str	r4, [r2, #8]
	str	r0, [r2, #0x14]
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r3, [r0]
	adds	r7, r1, #0
	cmp	r3, #1
	beq	.L0802844C
	cmp	r3, #1
	bgt	.L08028428
	cmp	r3, #0
	beq	.L0802845C
	b	.L08028464
	.word	0x00001C2C
.L08028428:
	cmp	r3, #2
	beq	.L08028432
	cmp	r3, #3
	beq	.L0802843C
	b	.L08028464
.L08028432:
	ldr	r0, [pc, #4]
	b	.L0802843E
	.word	0x55560000
	.byte	0xFE
	.byte	0xFF
.L0802843C:
	ldr	r0, [pc, #8]
.L0802843E:
	str	r0, [r2, #0xc]
	str	r4, [r2, #0x10]
	str	r4, [r2, #0x18]
	b	.L08028464
	.word	0xAAAA0000
	.byte	0x01
	.byte	0x00
.L0802844C:
	ldr	r0, [pc, #8]
	str	r4, [r2, #0xc]
	str	r0, [r2, #0x10]
	str	r4, [r2, #0x18]
	b	.L08028464
	.word	0x55560000
	.byte	0xFE
	.byte	0xFF
.L0802845C:
	ldr	r0, [pc, #0x24]
	str	r3, [r2, #0xc]
	str	r0, [r2, #0x10]
	str	r3, [r2, #0x18]
.L08028464:
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x18]
	strh	r0, [r1]
	ldrb	r0, [r7]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L0802847A
	b	.L0802889C
.L0802847A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	add	r2, sp, #0x2a8
	movs	r1, r0
	.word	0x0000FFFF
	.word	0x08028490
	.word	0x08028578
	.word	0x08028652
	.word	0x080285EC
	.word	0x08028652
	.word	0x0802863C
	.word	0x08028652
	.word	0x0802876E
	.word	0x0802877A
	.word	0x0802888E
	.word	0x0802868A
	.word	0x0802886E
	.word	0x08028670
	.word	0x08028670
	.word	0x0802866A
	.word	0x08028670
	.word	0x08028676
	.word	0x0802867A
	.word	0x0802885C
	.word	0x08028868
	.word	0x0802867E
	.word	0x08028684
	.word	0x0802886E
	.word	0x08028762
	.word	0x08028768
	.word	0x08028774
	.word	0x080286D8
	.word	0x080286D8
	.word	0x080286AA
	.word	0x080286C8
	.word	0x080286C8
	.word	0x08028708
	.word	0x08028722
	.word	0x0802873E
	.word	0x0802885C
	.word	0x080287C4
	.word	0x080287E0
	.word	0x080287F8
	.word	0x080287FE
	.word	0x08028804
	.word	0x08028808
	.word	0x0802880C
	.word	0x08028812
	.word	0x08028818
	.word	0x08028818
	.word	0x0802881E
	.word	0x08028834
	.word	0x08028858
	.word	0x0802886E
	.word	0x08028862
	.word	0x0802885C
	.word	0x08028862
	.word	0x08028868
	.word	0x0802886E
	.word	0x08028872
	.word	0x0802885C
	.word	0x0802885C
	.word	0x08028862
	.word	0x08028862
	.word	0x30546BB0
	.word	0xFDF8F7E6
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17E
	.word	0xE17BD000
	.word	0x006D25A7
	.word	0x1C30E178
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16DE08C
	.word	0xD0092802
	.word	0x1C30E16A
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1571C0D
	.word	0x30546BB0
	.word	0xFDBEF7E6
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFAE4F7E5
	.word	0x1C201C01
	.word	0xFF80F7E5
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFD96F7E6
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE125D000
	.word	0x6BB0E107
	.word	0xF7E63054
	.word	0x0600FD8B
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E11A
	.word	0x259BE118
	.word	0xE115006D
	.word	0x006D25CF
	.word	0x254EE112
	.word	0x2546E110
	.word	0x259FE10E
	.word	0xE10B006D
	.word	0x006D25A1
	.word	0x1C30E108
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FAAB
	.word	0xF7E51C20
	.word	0x1C01FF47
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFA9CF7E5
	.word	0x1C201C01
	.word	0xFF38F7E5
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DE
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFA7CF7E5
	.word	0x1C201C01
	.word	0xFF18F7E5
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFA6EF7E5
	.word	0x1C201C01
	.word	0xFF0AF7E5
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FA61
	.word	0xF7E51C20
	.word	0x1C01FEFD
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01FA53
	.word	0xF7E51C20
	.word	0x1C01FEEF
	.word	0x30064668
	.word	0xF7E57001
	.word	0x8038F9F1
	.word	0x25FDE09C
	.word	0xE099006D
	.word	0x006D25CB
	.word	0x2589E096
	.word	0xE093006D
	.word	0x006D258B
	.word	0x6830E090
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02FCA3
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07FD003
	.word	0xD00B2802
	.word	0x25EAE07C
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFC7CF0AA
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02FC6F
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04E
	.word	0xE04B006D
	.word	0xE04925FE
	.word	0xE04725FA
	.word	0x006D2591
	.word	0x258FE044
	.word	0xE041006D
	.word	0x006D258D
	.word	0x6BB0E03E
	.word	0xF7E63054
	.word	0x0600FCA5
	.word	0x006D25A5
	.word	0xD0352800
	.word	0xE0333D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02FC45
	.word	0x8C504903
	.word	0xD0274288
	.word	0xF0091C10
	.word	0xE023FB79
	.word	0x00000792
	.word	0xE01F253E
	.word	0x006D25A3
	.word	0x25A9E01C
	.word	0xE019006D
	.word	0x006D259D
	.word	0x2542E016
	.word	0x6BB0E014
	.word	0xF7E63054
	.word	0x0600FC7B
	.word	0x006D25E3
	.word	0xD10B2800
	.word	0x006D25AB
	.byte	0x08
	.byte	0xE0
.L0802888A:
	ldr	r0, [r4]
	b	.L080288D4
	.word	0x303D1C30
	.word	0x25F67800
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L0802889C:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L080288D0
.L080288BE:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802888A
	adds	r4, #4
	cmp	r4, r5
	bne	.L080288BE
.L080288D0:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080288D4:
	movs	r1, #0x6c
	bl	func_08008B74
.L080288DA:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080283D8, .-func_080283D8

@ ============================================================
@ func_080288E4   stan 0x08028B50   ours 0x080288E4 (rom 0x0288E4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080288E4
	.type func_080288E4, %function
func_080288E4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r6, #0
	adds	r7, #0x3c
	movs	r0, #0xe
	strb	r0, [r7]
	adds	r1, r6, #0
	adds	r1, #0xc0
	movs	r0, #1
	strb	r0, [r1]
	ldr	r0, [r6, #0x34]
	ldr	r1, [pc, #0x34]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	bne	.L0802898E
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #3
	bgt	.L0802898E
	cmp	r0, #2
	blt	.L0802898E
	movs	r0, #0xd
	strb	r0, [r7]
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L0802896A
	cmp	r3, #1
	bgt	.L08028938
	cmp	r3, #0
	beq	.L0802897C
	b	.L0802898E
	.word	0x00001C2C
.L08028938:
	cmp	r3, #2
	beq	.L08028942
	cmp	r3, #3
	beq	.L08028958
	b	.L0802898E
.L08028942:
	adds	r0, r6, #0
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L0802898C
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08028958:
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L0802898C
.L0802896A:
	adds	r0, r6, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r5, [r0, #4]
	b	.L0802898A
	.word	0xFFF60000
.L0802897C:
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L0802898A:
	str	r1, [r0, #8]
.L0802898C:
	str	r2, [r0, #0x14]
.L0802898E:
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r0, r6, #0
	adds	r0, #0x7c
	ldr	r1, [pc, #0x1c]
	strh	r1, [r0]
	adds	r1, r6, #0
	adds	r1, #0x3c
	ldrb	r1, [r1]
	adds	r7, r0, #0
	cmp	r1, #0x39
	bls	.L080289A8
	b	.L08028DC8
.L080289A8:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0000FFFF
	.word	0x080289BC
	.word	0x08028AA4
	.word	0x08028B7E
	.word	0x08028B18
	.word	0x08028B7E
	.word	0x08028B68
	.word	0x08028B7E
	.word	0x08028C9A
	.word	0x08028CA6
	.word	0x08028DBA
	.word	0x08028BB6
	.word	0x08028D9A
	.word	0x08028B9C
	.word	0x08028B9C
	.word	0x08028B96
	.word	0x08028B9C
	.word	0x08028BA2
	.word	0x08028BA6
	.word	0x08028D88
	.word	0x08028D94
	.word	0x08028BAA
	.word	0x08028BB0
	.word	0x08028D9A
	.word	0x08028C8E
	.word	0x08028C94
	.word	0x08028CA0
	.word	0x08028C04
	.word	0x08028C04
	.word	0x08028BD6
	.word	0x08028BF4
	.word	0x08028BF4
	.word	0x08028C34
	.word	0x08028C4E
	.word	0x08028C6A
	.word	0x08028D88
	.word	0x08028CF0
	.word	0x08028D0C
	.word	0x08028D24
	.word	0x08028D2A
	.word	0x08028D30
	.word	0x08028D34
	.word	0x08028D38
	.word	0x08028D3E
	.word	0x08028D44
	.word	0x08028D44
	.word	0x08028D4A
	.word	0x08028D60
	.word	0x08028D84
	.word	0x08028D9A
	.word	0x08028D8E
	.word	0x08028D88
	.word	0x08028D8E
	.word	0x08028D94
	.word	0x08028D9A
	.word	0x08028D9E
	.word	0x08028D88
	.word	0x08028D88
	.word	0x08028D8E
	.word	0x08028D8E
	.word	0x30546BB0
	.word	0xFB62F7E6
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17E
	.word	0xE17BD000
	.word	0x006D25A7
	.word	0x1C30E178
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16DE08C
	.word	0xD0092802
	.word	0x1C30E16A
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1571C0D
	.word	0x30546BB0
	.word	0xFB28F7E6
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xF84EF7E5
	.word	0x1C201C01
	.word	0xFCEAF7E5
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFB00F7E6
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE125D000
	.word	0x6BB0E107
	.word	0xF7E63054
	.word	0x0600FAF5
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E11A
	.word	0x259BE118
	.word	0xE115006D
	.word	0x006D25CF
	.word	0x254EE112
	.word	0x2546E110
	.word	0x259FE10E
	.word	0xE10B006D
	.word	0x006D25A1
	.word	0x1C30E108
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E5305C
	.word	0x1C01F815
	.word	0xF7E51C20
	.word	0x1C01FCB1
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xF806F7E5
	.word	0x1C201C01
	.word	0xFCA2F7E5
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DE
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFFE6F7E4
	.word	0x1C201C01
	.word	0xFC82F7E5
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFFD8F7E4
	.word	0x1C201C01
	.word	0xFC74F7E5
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FFCB
	.word	0xF7E51C20
	.word	0x1C01FC67
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FFBD
	.word	0xF7E51C20
	.word	0x1C01FC59
	.word	0x30064668
	.word	0xF7E47001
	.word	0x8038FF5B
	.word	0x25FDE09C
	.word	0xE099006D
	.word	0x006D25CB
	.word	0x2589E096
	.word	0xE093006D
	.word	0x006D258B
	.word	0x6830E090
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02FA0D
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07FD003
	.word	0xD00B2802
	.word	0x25EAE07C
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xF9E6F0AA
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02F9D9
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04E
	.word	0xE04B006D
	.word	0xE04925FE
	.word	0xE04725FA
	.word	0x006D2591
	.word	0x258FE044
	.word	0xE041006D
	.word	0x006D258D
	.word	0x6BB0E03E
	.word	0xF7E63054
	.word	0x0600FA0F
	.word	0x006D25A5
	.word	0xD0352800
	.word	0xE0333D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0AA212C
	.word	0x1C02F9AF
	.word	0x8C504903
	.word	0xD0274288
	.word	0xF0091C10
	.word	0xE023F8E3
	.word	0x00000792
	.word	0xE01F253E
	.word	0x006D25A3
	.word	0x25A9E01C
	.word	0xE019006D
	.word	0x006D259D
	.word	0x2542E016
	.word	0x6BB0E014
	.word	0xF7E63054
	.word	0x0600F9E5
	.word	0x006D25E3
	.word	0xD10B2800
	.word	0x006D25AB
	.byte	0x08
	.byte	0xE0
.L08028DB6:
	ldr	r0, [r4]
	b	.L08028E00
	.word	0x303D1C30
	.word	0x25F67800
	.word	0xD0002800
	.byte	0xF2
	.byte	0x25
.L08028DC8:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08028DFC
.L08028DEA:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08028DB6
	adds	r4, #4
	cmp	r4, r5
	bne	.L08028DEA
.L08028DFC:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08028E00:
	movs	r1, #0x6c
	bl	func_08008B74
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080288E4, .-func_080288E4

@ ============================================================
@ func_08028E10   stan 0x0802907C   ours 0x08028E10 (rom 0x028E10)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08028E10
	.type func_08028E10, %function
func_08028E10:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x48]
	adds	r4, r0, r1
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08028E5A
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #1
	bne	.L08028E4C
	adds	r0, r4, #0
	bl	sub_0800F238
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	sub_0800DF34
	cmp	r0, #0x35
	bne	.L08028E4C
	ldr	r0, [r5, #0x38]
	bl	sub_0800ED0C
.L08028E4C:
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	adds	r0, r5, #0
	bl	func_0802A56C
.L08028E5A:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001C2C
	.size func_08028E10, .-func_08028E10

@ ============================================================
@ func_08028E68   stan 0x080290D4   ours 0x08028E68 (rom 0x028E68)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08028E68
	.type func_08028E68, %function
func_08028E68:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r7, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r5, r2, #0x18
	adds	r0, #0xa4
	movs	r4, #1
	strb	r4, [r0]
	ldr	r0, [r6, #0x34]
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08028E94
	movs	r0, #0
	b	.L080292E4
	.word	0x1C2C0000
	.byte	0x00
	.byte	0x00
.L08028E94:
	adds	r0, r6, #0
	adds	r0, #0xc0
	strb	r4, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r5, #0
	bl	func_08025EE4
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x18]
	strh	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L08028EBE
	b	.L080292D8
.L08028EBE:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000FFFF
	.word	0x08028ED0
	.word	0x08028FB8
	.word	0x08029092
	.word	0x0802902C
	.word	0x08029092
	.word	0x0802907C
	.word	0x08029092
	.word	0x080291AE
	.word	0x080291BA
	.word	0x080292CA
	.word	0x080290CA
	.word	0x080292AE
	.word	0x080290B0
	.word	0x080290B0
	.word	0x080290AA
	.word	0x080290B0
	.word	0x080290B6
	.word	0x080290BA
	.word	0x0802929C
	.word	0x080292A8
	.word	0x080290BE
	.word	0x080290C4
	.word	0x080292AE
	.word	0x080291A2
	.word	0x080291A8
	.word	0x080291B4
	.word	0x08029118
	.word	0x08029118
	.word	0x080290EA
	.word	0x08029108
	.word	0x08029108
	.word	0x08029148
	.word	0x08029162
	.word	0x0802917E
	.word	0x0802929C
	.word	0x08029204
	.word	0x08029220
	.word	0x08029238
	.word	0x0802923E
	.word	0x08029244
	.word	0x08029248
	.word	0x0802924C
	.word	0x08029252
	.word	0x08029258
	.word	0x08029258
	.word	0x0802925E
	.word	0x08029274
	.word	0x08029298
	.word	0x080292AE
	.word	0x080292A2
	.word	0x0802929C
	.word	0x080292A2
	.word	0x080292A8
	.word	0x080292AE
	.word	0x080292B2
	.word	0x0802929C
	.word	0x0802929C
	.word	0x080292A2
	.word	0x080292A2
	.word	0x30546BB0
	.word	0xF8D8F7E6
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xF89EF7E6
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFDC4F7E4
	.word	0x1C201C01
	.word	0xFA60F7E5
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xF876F7E6
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E63054
	.word	0x0600F86B
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FD8B
	.word	0xF7E51C20
	.word	0x1C01FA27
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFD7CF7E4
	.word	0x1C201C01
	.word	0xFA18F7E5
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFD5CF7E4
	.word	0x1C201C01
	.word	0xF9F8F7E5
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFD4EF7E4
	.word	0x1C201C01
	.word	0xF9EAF7E5
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FD41
	.word	0xF7E51C20
	.word	0x1C01F9DD
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FD33
	.word	0xF7E51C20
	.word	0x1C01F9CF
	.word	0x30064668
	.word	0xF7E47001
	.word	0x8038FCD1
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FF83
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFF5CF0A9
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FF4F
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E53054
	.word	0x0600FF85
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FF25
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF0081C10
	.word	0xE021FE59
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E53054
	.word	0x0600FF5B
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.word	0x1C30E006
	.word	0x7800303D
	.word	0x280025F6
	.word	0x25F2D000
.L080292D8:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	movs	r0, #1
.L080292E4:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08028E68, .-func_08028E68

@ ============================================================
@ func_080292EC   stan 0x08029558   ours 0x080292EC (rom 0x0292EC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_080292EC
	.type func_080292EC, %function
func_080292EC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r0, #0xa4
	movs	r4, #1
	strb	r4, [r0]
	ldr	r0, [r6, #0x34]
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08029310
	movs	r0, #0
	b	.L0802975C
	.word	0x00001C2C
.L08029310:
	adds	r0, r6, #0
	adds	r0, #0xc0
	strb	r4, [r0]
	adds	r0, r6, #0
	bl	func_08025D58
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x18]
	strh	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L08029336
	b	.L08029750
.L08029336:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000FFFF
	.word	0x08029348
	.word	0x08029430
	.word	0x0802950A
	.word	0x080294A4
	.word	0x0802950A
	.word	0x080294F4
	.word	0x0802950A
	.word	0x08029626
	.word	0x08029632
	.word	0x08029742
	.word	0x08029542
	.word	0x08029726
	.word	0x08029528
	.word	0x08029528
	.word	0x08029522
	.word	0x08029528
	.word	0x0802952E
	.word	0x08029532
	.word	0x08029714
	.word	0x08029720
	.word	0x08029536
	.word	0x0802953C
	.word	0x08029726
	.word	0x0802961A
	.word	0x08029620
	.word	0x0802962C
	.word	0x08029590
	.word	0x08029590
	.word	0x08029562
	.word	0x08029580
	.word	0x08029580
	.word	0x080295C0
	.word	0x080295DA
	.word	0x080295F6
	.word	0x08029714
	.word	0x0802967C
	.word	0x08029698
	.word	0x080296B0
	.word	0x080296B6
	.word	0x080296BC
	.word	0x080296C0
	.word	0x080296C4
	.word	0x080296CA
	.word	0x080296D0
	.word	0x080296D0
	.word	0x080296D6
	.word	0x080296EC
	.word	0x08029710
	.word	0x08029726
	.word	0x0802971A
	.word	0x08029714
	.word	0x0802971A
	.word	0x08029720
	.word	0x08029726
	.word	0x0802972A
	.word	0x08029714
	.word	0x08029714
	.word	0x0802971A
	.word	0x0802971A
	.word	0x30546BB0
	.word	0xFE9CF7E5
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xFE62F7E5
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFB88F7E4
	.word	0x1C201C01
	.word	0xF824F7E5
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFE3AF7E5
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E53054
	.word	0x0600FE2F
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FB4F
	.word	0xF7E41C20
	.word	0x1C01FFEB
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFB40F7E4
	.word	0x1C201C01
	.word	0xFFDCF7E4
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFB20F7E4
	.word	0x1C201C01
	.word	0xFFBCF7E4
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xFB12F7E4
	.word	0x1C201C01
	.word	0xFFAEF7E4
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FB05
	.word	0xF7E41C20
	.word	0x1C01FFA1
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01FAF7
	.word	0xF7E41C20
	.word	0x1C01FF93
	.word	0x30064668
	.word	0xF7E47001
	.word	0x8038FA95
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FD47
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFD20F0A9
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FD13
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E53054
	.word	0x0600FD49
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FCE9
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF0081C10
	.word	0xE021FC1D
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E53054
	.word	0x0600FD1F
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.word	0x1C30E006
	.word	0x7800303D
	.word	0x280025F6
	.word	0x25F2D000
.L08029750:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	movs	r0, #1
.L0802975C:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080292EC, .-func_080292EC

@ ============================================================
@ func_08029764   stan 0x080299D0   ours 0x08029764 (rom 0x029764)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08029764
	.type func_08029764, %function
func_08029764:
	push	{lr}
	adds	r1, r0, #0
	adds	r1, #0xa4
	movs	r2, #0
	strb	r2, [r1]
	subs	r1, #0x1c
	strb	r2, [r1]
	movs	r1, #0xc9
	lsls	r1, r1, #1
	bl	sub_08031F44
	pop	{r0}
	bx	r0
	.size func_08029764, .-func_08029764

@ ============================================================
@ func_08029780   stan 0x080299EC   ours 0x08029780 (rom 0x029780)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08029780
	.type func_08029780, %function
func_08029780:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r1, r6, #0
	adds	r1, #0xa4
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r6, #0
	bl	func_0802A31C
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08029864
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	movs	r3, #0x3c
	adds	r3, r3, r6
	mov	r8, r3
	movs	r0, #0x20
	adds	r0, r0, r6
	mov	sb, r0
	adds	r7, r6, #0
	adds	r7, #0x7c
	movs	r1, #0xc0
	adds	r1, r1, r6
	mov	sl, r1
	cmp	r4, r5
	beq	.L080297EA
.L080297D8:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802980E
	adds	r4, #4
	cmp	r4, r5
	bne	.L080297D8
.L080297EA:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L080297EE:
	movs	r1, #0x6a
	bl	func_08008B74
	movs	r4, #0
	movs	r0, #0x11
	mov	r2, r8
	strb	r0, [r2]
	mov	r0, sb
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L0802983C
	cmp	r3, #1
	bgt	.L08029812
	cmp	r3, #0
	beq	.L08029850
	b	.L08029878
.L0802980E:
	ldr	r0, [r4]
	b	.L080297EE
.L08029812:
	cmp	r3, #2
	beq	.L0802981C
	cmp	r3, #3
	beq	.L08029828
	b	.L08029878
.L0802981C:
	adds	r0, r6, #0
	adds	r0, #0x88
	ldr	r1, [pc, #0]
	b	.L08029830
	.word	0xFFF60000
.L08029828:
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
.L08029830:
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	str	r2, [r0, #0x14]
	b	.L08029878
.L0802983C:
	adds	r0, r6, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r4, [r0, #4]
	b	.L0802985E
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08029850:
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L0802985E:
	str	r1, [r0, #8]
	str	r2, [r0, #0x14]
	b	.L08029878
.L08029864:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	mov	r8, r1
	adds	r7, r6, #0
	adds	r7, #0x7c
	movs	r1, #0xc0
	adds	r1, r1, r6
	mov	sl, r1
.L08029878:
	movs	r5, #0xc9
	lsls	r5, r5, #1
	ldr	r0, [pc, #0x14]
	strh	r0, [r7]
	mov	r2, r8
	ldrb	r0, [r2]
	cmp	r0, #0x39
	bls	.L0802988A
	b	.L08029CA4
.L0802988A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000FFFF
	.word	0x0802989C
	.word	0x08029984
	.word	0x08029A5E
	.word	0x080299F8
	.word	0x08029A5E
	.word	0x08029A48
	.word	0x08029A5E
	.word	0x08029B7A
	.word	0x08029B86
	.word	0x08029C96
	.word	0x08029A96
	.word	0x08029C7A
	.word	0x08029A7C
	.word	0x08029A7C
	.word	0x08029A76
	.word	0x08029A7C
	.word	0x08029A82
	.word	0x08029A86
	.word	0x08029C68
	.word	0x08029C74
	.word	0x08029A8A
	.word	0x08029A90
	.word	0x08029C7A
	.word	0x08029B6E
	.word	0x08029B74
	.word	0x08029B80
	.word	0x08029AE4
	.word	0x08029AE4
	.word	0x08029AB6
	.word	0x08029AD4
	.word	0x08029AD4
	.word	0x08029B14
	.word	0x08029B2E
	.word	0x08029B4A
	.word	0x08029C68
	.word	0x08029BD0
	.word	0x08029BEC
	.word	0x08029C04
	.word	0x08029C0A
	.word	0x08029C10
	.word	0x08029C14
	.word	0x08029C18
	.word	0x08029C1E
	.word	0x08029C24
	.word	0x08029C24
	.word	0x08029C2A
	.word	0x08029C40
	.word	0x08029C64
	.word	0x08029C7A
	.word	0x08029C6E
	.word	0x08029C68
	.word	0x08029C6E
	.word	0x08029C74
	.word	0x08029C7A
	.word	0x08029C7E
	.word	0x08029C68
	.word	0x08029C68
	.word	0x08029C6E
	.word	0x08029C6E
	.word	0x30546BB0
	.word	0xFBF2F7E5
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17C
	.word	0xE179D000
	.word	0x006D25A7
	.word	0x1C30E176
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16BE08C
	.word	0xD0092802
	.word	0x1C30E168
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1551C0D
	.word	0x30546BB0
	.word	0xFBB8F7E5
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xF8DEF7E4
	.word	0x1C201C01
	.word	0xFD7AF7E4
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xFB90F7E5
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE123D000
	.word	0x6BB0E107
	.word	0xF7E53054
	.word	0x0600FB85
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E118
	.word	0x259BE116
	.word	0xE113006D
	.word	0x006D25CF
	.word	0x254EE110
	.word	0x2546E10E
	.word	0x259FE10C
	.word	0xE109006D
	.word	0x006D25A1
	.word	0x1C30E106
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01F8A5
	.word	0xF7E41C20
	.word	0x1C01FD41
	.word	0x30014668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xF896F7E4
	.word	0x1C201C01
	.word	0xFD32F7E4
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DC
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xF876F7E4
	.word	0x1C201C01
	.word	0xFD12F7E4
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BB42576
	.word	0x305C1C20
	.word	0xF868F7E4
	.word	0x1C201C01
	.word	0xFD04F7E4
	.word	0xA8011C01
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01F85B
	.word	0xF7E41C20
	.word	0x1C01FCF7
	.word	0x30054668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E4305C
	.word	0x1C01F84D
	.word	0xF7E41C20
	.word	0x1C01FCE9
	.word	0x30064668
	.word	0xF7E37001
	.word	0x8038FFEB
	.word	0x25FDE09A
	.word	0xE097006D
	.word	0x006D25CB
	.word	0x2589E094
	.word	0xE091006D
	.word	0x006D258B
	.word	0x6830E08E
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FA9D
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x25EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xFA76F0A9
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FA69
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04C
	.word	0xE049006D
	.word	0xE04725FE
	.word	0xE04525FA
	.word	0x006D2591
	.word	0x258FE042
	.word	0xE03F006D
	.word	0x006D258D
	.word	0x6BB0E03C
	.word	0xF7E53054
	.word	0x0600FA9F
	.word	0x006D25A5
	.word	0xD0332800
	.word	0xE0313D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02FA3F
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF0081C10
	.word	0xE021F973
	.word	0x00000792
	.word	0xE01D253E
	.word	0x006D25A3
	.word	0x25A9E01A
	.word	0xE017006D
	.word	0x006D259D
	.word	0x2542E014
	.word	0x6BB0E012
	.word	0xF7E53054
	.word	0x0600FA75
	.word	0x006D25E3
	.word	0xD1092800
	.word	0x006D25AB
	.word	0x1C30E006
	.word	0x7800303D
	.word	0x280025F6
	.word	0x25F2D000
.L08029CA4:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	movs	r0, #1
	mov	r1, sl
	strb	r0, [r1]
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08029780, .-func_08029780

@ ============================================================
@ func_08029CC4   stan 0x08029F30   ours 0x08029CC4 (rom 0x029CC4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08029CC4
	.type func_08029CC4, %function
func_08029CC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r3, r1, #0
	adds	r0, #0xa4
	movs	r1, #0
	mov	r8, r1
	movs	r7, #1
	strb	r7, [r0]
	subs	r0, #0x1c
	strb	r7, [r0]
	mov	r1, r8
	strb	r1, [r0, #1]
	ldr	r1, [pc, #0x80]
	movs	r2, #0x88
	lsls	r2, r2, #0xd
	str	r1, [r0, #4]
	mov	r1, r8
	str	r1, [r0, #8]
	str	r2, [r0, #0x14]
	ldr	r5, [r6, #0x10]
	cmp	r5, #0
	beq	.L08029D32
	mov	r0, sp
	adds	r1, r3, #0
	bl	sub_0800DB0C
	mov	r0, sp
	bl	sub_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	strb	r7, [r0]
	adds	r0, #2
	mov	r3, r8
	strb	r3, [r0]
	adds	r0, #1
	strb	r7, [r0]
.L08029D32:
	adds	r3, r6, #0
	adds	r3, #0x3c
	movs	r0, #0x34
	strb	r0, [r3]
	adds	r2, r6, #0
	adds	r2, #0x3d
	movs	r0, #0x78
	strb	r0, [r2]
	movs	r5, #0xc9
	lsls	r5, r5, #1
	adds	r1, r6, #0
	adds	r1, #0x7c
	ldr	r0, [pc, #0x1c]
	strh	r0, [r1]
	ldrb	r0, [r3]
	adds	r7, r1, #0
	cmp	r0, #0x39
	bls	.L08029D58
	b	.L0802A174
.L08029D58:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0xFFF80000
	.word	0x0000FFFF
	.word	0x08029D70
	.word	0x08029E58
	.word	0x08029F32
	.word	0x08029ECC
	.word	0x08029F32
	.word	0x08029F1C
	.word	0x08029F32
	.word	0x0802A04E
	.word	0x0802A05A
	.word	0x0802A16A
	.word	0x08029F6A
	.word	0x0802A14E
	.word	0x08029F50
	.word	0x08029F50
	.word	0x08029F4A
	.word	0x08029F50
	.word	0x08029F56
	.word	0x08029F5A
	.word	0x0802A13C
	.word	0x0802A148
	.word	0x08029F5E
	.word	0x08029F64
	.word	0x0802A14E
	.word	0x0802A042
	.word	0x0802A048
	.word	0x0802A054
	.word	0x08029FB8
	.word	0x08029FB8
	.word	0x08029F8A
	.word	0x08029FA8
	.word	0x08029FA8
	.word	0x08029FE6
	.word	0x0802A002
	.word	0x0802A01E
	.word	0x0802A13C
	.word	0x0802A0A4
	.word	0x0802A0C0
	.word	0x0802A0D8
	.word	0x0802A0DE
	.word	0x0802A0E4
	.word	0x0802A0E8
	.word	0x0802A0EC
	.word	0x0802A0F2
	.word	0x0802A0F8
	.word	0x0802A0F8
	.word	0x0802A0FE
	.word	0x0802A114
	.word	0x0802A138
	.word	0x0802A14E
	.word	0x0802A142
	.word	0x0802A13C
	.word	0x0802A142
	.word	0x0802A148
	.word	0x0802A14E
	.word	0x0802A152
	.word	0x0802A13C
	.word	0x0802A13C
	.word	0x0802A142
	.word	0x0802A142
	.word	0x30546BB0
	.word	0xF988F7E5
	.word	0x28000600
	.word	0x1C30D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E178
	.word	0x2800DC03
	.word	0xE162D100
	.word	0x2802E17A
	.word	0xE177D000
	.word	0x006D25A7
	.word	0x1C30E174
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE169E08C
	.word	0xD0092802
	.word	0x1C30E166
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C30
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1531C0D
	.word	0x30546BB0
	.word	0xF94EF7E5
	.word	0x28000600
	.word	0xE132D100
	.word	0x303F1C30
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C31
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BB48805
	.word	0x305C1C20
	.word	0xFE74F7E3
	.word	0x1C201C01
	.word	0xFB10F7E4
	.word	0x46681C01
	.word	0xE08F3001
	.word	0x080F082C
	.word	0x30546BB0
	.word	0xF926F7E5
	.word	0x25C90600
	.word	0x2800006D
	.word	0xE121D000
	.word	0x6BB0E107
	.word	0xF7E53054
	.word	0x0600F91B
	.word	0x006D25C9
	.word	0xD0002800
	.word	0x3D40E116
	.word	0x259BE114
	.word	0xE111006D
	.word	0x006D25CF
	.word	0x254EE10E
	.word	0x2546E10C
	.word	0x259FE10A
	.word	0xE107006D
	.word	0x006D25A1
	.word	0x1C30E104
	.word	0x88053044
	.word	0x1C206BB4
	.word	0xF7E3305C
	.word	0x1C01FE3B
	.word	0xF7E41C20
	.word	0x1C01FAD7
	.word	0x30024668
	.word	0x25F5E056
	.word	0x6BB4006D
	.word	0x305C1C20
	.word	0xFE2CF7E3
	.word	0x1C201C01
	.word	0xFAC8F7E4
	.word	0x46681C01
	.word	0xE0473003
	.word	0x324E1C32
	.word	0x314F1C31
	.word	0x780B7810
	.word	0xD1024298
	.word	0x006D25C9
	.word	0x7808E0DA
	.word	0x1A407811
	.word	0x006D25C1
	.word	0xD1002801
	.word	0x6BB43504
	.word	0x305C1C20
	.word	0xFE0CF7E3
	.word	0x1C201C01
	.word	0xFAA8F7E4
	.word	0xA8011C01
	.word	0x2576E028
	.word	0x1C206BB4
	.word	0xF7E3305C
	.word	0x1C01FDFF
	.word	0xF7E41C20
	.word	0x1C01FA9B
	.word	0x30054668
	.word	0x256EE01A
	.word	0x1C206BB4
	.word	0xF7E3305C
	.word	0x1C01FDF1
	.word	0xF7E41C20
	.word	0x1C01FA8D
	.word	0x30064668
	.word	0x2572E00C
	.word	0x1C206BB4
	.word	0xF7E3305C
	.word	0x1C01FDE3
	.word	0xF7E41C20
	.word	0x1C01FA7F
	.word	0x30074668
	.word	0xF7E37001
	.word	0x8038FD81
	.word	0x25FDE098
	.word	0xE095006D
	.word	0x006D25CB
	.word	0x2589E092
	.word	0xE08F006D
	.word	0x006D258B
	.word	0x6830E08C
	.word	0x6C0A6801
	.word	0xF0A9212C
	.word	0x1C02F833
	.word	0x303E1C30
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07BD003
	.word	0xD00B2802
	.word	0x25EAE078
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490125EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490125E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x006D25AD
	.word	0x68016830
	.word	0x212C6C0A
	.word	0xF80CF0A9
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6830259A
	.word	0x6C0A6801
	.word	0xF0A8212C
	.word	0x1C02FFFF
	.word	0xE0284900
	.word	0x0000077A
	.word	0x006D2583
	.word	0x2581E04A
	.word	0xE047006D
	.word	0xE04525FE
	.word	0xE04325FA
	.word	0x006D2591
	.word	0x258FE040
	.word	0xE03D006D
	.word	0x006D258D
	.word	0x6BB0E03A
	.word	0xF7E53054
	.word	0x0600F835
	.word	0x006D25A5
	.word	0xD0312800
	.word	0xE02F3D40
	.word	0x683025E2
	.word	0x6C0A6801
	.word	0xF0A8212C
	.word	0x1C02FFD5
	.word	0x8C504903
	.word	0xD0234288
	.word	0xF0071C10
	.word	0xE01FFF09
	.word	0x00000792
	.word	0xE01B253E
	.word	0x006D25A3
	.word	0x25A9E018
	.word	0xE015006D
	.word	0x006D259D
	.word	0x2542E012
	.word	0x6BB0E010
	.word	0xF7E53054
	.word	0x0600F80B
	.word	0x006D25E3
	.word	0xD1072800
	.word	0x006D25AB
	.word	0x7810E004
	.word	0x280025F6
	.word	0x25F2D000
.L0802A174:
	lsls	r1, r5, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	adds	r1, r6, #0
	adds	r1, #0xc0
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08029CC4, .-func_08029CC4

@ ============================================================
@ func_0802A194   stan 0x0802A400   ours 0x0802A194 (rom 0x02A194)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A194
	.type func_0802A194, %function
func_0802A194:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r0, #0xa4
	movs	r1, #0
	mov	r8, r1
	movs	r2, #1
	mov	sb, r2
	mov	r1, sb
	strb	r1, [r0]
	subs	r0, #0x1c
	strb	r1, [r0]
	mov	r2, r8
	strb	r2, [r0, #1]
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	mov	r2, r8
	str	r2, [r0, #4]
	str	r2, [r0, #8]
	str	r1, [r0, #0x14]
	ldr	r5, [r6, #0x10]
	cmp	r5, #0
	beq	.L0802A1FE
	adds	r0, r7, #0
	bl	sub_0800DCC0
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	mov	r1, sb
	strb	r1, [r0]
	adds	r0, #2
	mov	r2, r8
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L0802A1FE:
	ldr	r5, [r6, #0x14]
	adds	r0, r7, #0
	bl	sub_0800DCE8
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	sub_0800DD1C
	adds	r2, r0, #0
	ldr	r3, [r5, #0x64]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_080D30D0
	adds	r0, r7, #0
	bl	sub_0800DD8C
	cmp	r0, #0
	bne	.L0802A22C
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x36
	b	.L0802A232
.L0802A22C:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x37
.L0802A232:
	strb	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0xc0
	movs	r1, #1
	strb	r1, [r0]
	movs	r1, #0xa3
	lsls	r1, r1, #1
	adds	r0, r6, #0
	bl	sub_08031F44
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802A194, .-func_0802A194

@ ============================================================
@ func_0802A254   stan 0x0802A4C0   ours 0x0802A254 (rom 0x02A254)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A254
	.type func_0802A254, %function
func_0802A254:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	adds	r5, r1, #0
	adds	r1, r3, #0
	adds	r1, #0x88
	movs	r0, #1
	strb	r0, [r1]
	cmp	r2, #1
	beq	.L0802A26A
	cmp	r2, #0
	bne	.L0802A26C
.L0802A26A:
	strb	r2, [r1, #1]
.L0802A26C:
	ldr	r4, [r3, #0x10]
	cmp	r4, #0
	beq	.L0802A29C
	ldr	r0, [r4]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	adds	r0, #0xb4
	adds	r2, r5, #0
	bl	func_0805E594
	adds	r0, r4, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L0802A29C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0802A254, .-func_0802A254

@ ============================================================
@ func_0802A2A4   stan 0x0802A510   ours 0x0802A2A4 (rom 0x02A2A4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A2A4
	.type func_0802A2A4, %function
func_0802A2A4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r3, r0, #0
	adds	r0, #0x88
	movs	r6, #0
	movs	r7, #1
	strb	r7, [r0]
	strb	r6, [r0, #1]
	ldr	r1, [pc, #0x60]
	movs	r2, #0x88
	lsls	r2, r2, #0xd
	str	r1, [r0, #4]
	str	r6, [r0, #8]
	str	r2, [r0, #0x14]
	ldr	r5, [r3, #0x10]
	cmp	r5, #0
	beq	.L0802A30E
	ldr	r4, [r3, #0x38]
	adds	r0, r4, #0
	adds	r0, #0x5c
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	sub_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	strb	r7, [r0]
	adds	r0, #2
	strb	r6, [r0]
	adds	r0, #1
	strb	r7, [r0]
.L0802A30E:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFF80000
	.size func_0802A2A4, .-func_0802A2A4

@ ============================================================
@ func_0802A31C   stan 0x0802A588   ours 0x0802A31C (rom 0x02A31C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A31C
	.type func_0802A31C, %function
func_0802A31C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	adds	r6, r0, #0
	ldr	r0, [r6, #0x38]
	adds	r4, r0, #0
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r7, r0, #0x18
	cmp	r7, #0
	beq	.L0802A33C
	b	.L0802A556
.L0802A33C:
	adds	r0, r6, #0
	adds	r0, #0x88
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r0]
	strb	r7, [r0, #1]
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	str	r7, [r0, #4]
	str	r7, [r0, #8]
	str	r1, [r0, #0x14]
	ldr	r0, [r6, #0x10]
	cmp	r0, #0
	bne	.L0802A35C
	b	.L0802A55E
.L0802A35C:
	adds	r5, r0, #0
	adds	r0, r4, #0
	bl	sub_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802A392
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	movs	r2, #0xb0
	lsls	r2, r2, #1
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	mov	r1, r8
	strb	r1, [r0]
	adds	r0, #2
	strb	r7, [r0]
	b	.L0802A550
.L0802A392:
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #5
	bls	.L0802A39E
	b	.L0802A55E
.L0802A39E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0802A3AC
	.word	0x0802A3C4
	.word	0x0802A3DA
	.word	0x0802A452
	.word	0x0802A4A8
	.word	0x0802A50C
	.word	0x0802A522
	.word	0x1C214668
	.word	0xFF10F7E4
	.word	0xF7E34668
	.word	0x1C04FC77
	.word	0x0C240424
	.word	0x1C20E0A7
	.word	0xFF2CF7E4
	.word	0xA8011C01
	.word	0xF7E37001
	.word	0x281BFDA5
	.word	0x1C30D124
	.word	0xFA4EF7FB
	.word	0x0E040600
	.word	0xD00A2C00
	.word	0x68006828
	.word	0x6E496801
	.word	0xFE60F0A8
	.word	0x1C281C01
	.word	0x220430B4
	.word	0x6828E095
	.word	0x68016800
	.word	0xF0A86E49
	.word	0x1C01FE55
	.word	0x30B41C28
	.word	0xF0342203
	.word	0x1C28F8B5
	.word	0x210130C8
	.word	0x30027001
	.word	0xE08B7004
	.word	0xF7E41C20
	.word	0x1C01FEFD
	.word	0x30054668
	.word	0xF7E37001
	.word	0x1C04FD8D
	.word	0x0C240424
	.word	0x6B70E06B
	.word	0x18804A0C
	.word	0xF888F071
	.word	0x2C001C04
	.word	0x6828D116
	.word	0x68016800
	.word	0xF0A86E89
	.word	0x1C01FE2D
	.word	0x30B41C28
	.word	0xF0344A05
	.word	0x1C28F88D
	.word	0x210130C8
	.word	0x30027001
	.word	0xE0637004
	.word	0x00001C70
	.word	0x000003DA
	.word	0x68006828
	.word	0x6E896801
	.word	0xFE16F0A8
	.word	0x1C281C01
	.word	0x22DD30B4
	.word	0xE04A0092
	.word	0xF7E41C20
	.word	0x1C01FF3B
	.word	0x22826B70
	.word	0x188000D2
	.word	0xF9DCF7E2
	.word	0xF912F071
	.word	0x2C001C04
	.word	0x6828D114
	.word	0x68016800
	.word	0xF0A86E89
	.word	0x1C01FDFB
	.word	0x30B41C28
	.word	0xF0344A04
	.word	0x1C28F85B
	.word	0x210130C8
	.word	0x30027001
	.word	0xE0317004
	.word	0x0000073D
	.word	0x68006828
	.word	0x6E896801
	.word	0xFDE6F0A8
	.word	0x1C281C01
	.word	0x4A0130B4
	.word	0x0000E01B
	.word	0x00000734
	.word	0x68006828
	.word	0x6E496801
	.word	0xFDD8F0A8
	.word	0x1C281C01
	.word	0x223530B4
	.word	0x1C20E00D
	.word	0xFF0CF7E4
	.word	0x68281C04
	.word	0x68016800
	.word	0xF0A86E49
	.word	0x1C01FDC9
	.word	0x30B41C28
	.word	0xF0341C22
	.word	0x1C28F829
	.word	0x220030C8
	.word	0x70012101
	.word	0x70023002
.L0802A550:
	adds	r0, #1
	strb	r1, [r0]
	b	.L0802A55E
.L0802A556:
	adds	r1, r6, #0
	adds	r1, #0x88
	movs	r0, #0
	strb	r0, [r1]
.L0802A55E:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802A31C, .-func_0802A31C

@ ============================================================
@ func_0802A56C   stan 0x0802A7D8   ours 0x0802A56C (rom 0x02A56C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A56C
	.type func_0802A56C, %function
func_0802A56C:
	adds	r0, #0x88
	movs	r1, #0
	strb	r1, [r0]
	bx	lr
	.size func_0802A56C, .-func_0802A56C

@ ============================================================
@ func_0802A574   stan 0x0802A7E0   ours 0x0802A574 (rom 0x02A574)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A574
	.type func_0802A574, %function
func_0802A574:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r5, r0, #0
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	mov	r8, r0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802A594
	b	.L0802A806
.L0802A594:
	mov	r0, r8
	bl	sub_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802A5A2
	b	.L0802A7D4
.L0802A5A2:
	movs	r1, #0xa
	ldrsh	r0, [r5, r1]
	mov	sb, r0
	movs	r0, #0xe
	ldrsh	r4, [r5, r0]
	mov	sl, r4
	mov	r4, sb
	mov	r7, sl
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L0802A5D0
	cmp	r0, #1
	bgt	.L0802A5C6
	cmp	r0, #0
	beq	.L0802A5DC
	b	.L0802A5FA
.L0802A5C6:
	cmp	r0, #2
	beq	.L0802A5E6
	cmp	r0, #3
	beq	.L0802A5F2
	b	.L0802A5FA
.L0802A5D0:
	movs	r1, #0x14
	rsbs	r1, r1, #0
	adds	r1, r1, r7
	mov	sl, r1
	subs	r7, #0x10
	b	.L0802A5FA
.L0802A5DC:
	movs	r0, #0x14
	adds	r0, r0, r7
	mov	sl, r0
	adds	r7, #0x10
	b	.L0802A5FA
.L0802A5E6:
	movs	r1, #0x14
	rsbs	r1, r1, #0
	adds	r1, r1, r4
	mov	sb, r1
	subs	r4, #0x10
	b	.L0802A5FA
.L0802A5F2:
	movs	r0, #0x14
	adds	r0, r0, r4
	mov	sb, r0
	adds	r4, #0x10
.L0802A5FA:
	ldr	r1, [r5]
	str	r1, [sp, #0x30]
	ldrh	r6, [r5, #4]
	ldr	r1, [r1]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	ldr	r1, [sp, #0x30]
	adds	r2, r6, #0
	bl	sub_080D30D0
	mov	r5, sp
	mov	r0, r8
	bl	sub_0800F1E4
	cmp	r0, #5
	bls	.L0802A61C
	b	.L0802A806
.L0802A61C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0802A62C
	.word	0x0802A7D4
	.word	0x0802A644
	.word	0x0802A7D8
	.word	0x0802A7DC
	.word	0x0802A7E0
	.word	0x0802A806
	.word	0xF7E44640
	.word	0xA905FDF7
	.word	0x1C087008
	.word	0xFC9EF7E3
	.word	0x28000600
	.word	0xE0D4D100
	.word	0xF7E3A805
	.word	0x3831FC69
	.word	0xD9002829
	.word	0x0080E0B4
	.word	0x18404901
	.word	0x46876800
	.word	0x0802A678
	.word	0x0802A720
	.word	0x0802A736
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A732
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A7D4
	.word	0x0802A736
	.word	0x0802A736
	.word	0x46491C28
	.word	0xF0814652
	.word	0x0600FC6F
	.word	0xD0022800
	.word	0x2003E050
	.word	0x980CE068
	.word	0x46816800
	.word	0x448921E8
	.word	0x481DA903
	.word	0x46404680
	.word	0x880A4006
	.word	0x1C284D1B
	.word	0x43304010
	.word	0x04248008
	.word	0x203F0C22
	.word	0x40024682
	.word	0x784E0092
	.word	0x1C182303
	.word	0x43104030
	.word	0x0DA47048
	.word	0x40044640
	.word	0x1C28884A
	.word	0x43204010
	.word	0x043A8048
	.word	0x46540C10
	.word	0x00804020
	.word	0x402378CC
	.word	0x70CB4303
	.word	0x46400D92
	.word	0x88884002
	.word	0x43154005
	.word	0x464C808D
	.word	0x980C6823
	.word	0xF0A8AA05
	.word	0x2801FC93
	.word	0x2801D02B
	.word	0x2800DC06
	.word	0xE026D007
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0xD0022802
	.word	0x2001E01F
	.word	0xA805E01E
	.word	0xFBB2F7E3
	.word	0xD0182831
.L0802A7D4:
	movs	r0, #0
	b	.L0802A808
	.word	0xE002A906
	.word	0xE000A908
	.word	0x1FE0A90A
	.word	0x1F388008
	.word	0x1DE08048
	.word	0x1D788088
	.word	0x1C2880C8
	.word	0xF958F081
	.word	0x21010600
	.word	0xD0002800
	.word	0x1C082102
	.byte	0x00
	.byte	0xE0
.L0802A806:
	movs	r0, #2
.L0802A808:
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0802A574, .-func_0802A574

@ ============================================================
@ func_0802A818   stan 0x0802AA84   ours 0x0802A818 (rom 0x02A818)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A818
	.type func_0802A818, %function
func_0802A818:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	mov	r8, r0
	movs	r0, #0
	mov	sb, r0
	mov	r1, r8
	ldr	r0, [r1, #0x34]
	ldr	r1, [pc, #0x3c]
	adds	r5, r0, r1
	adds	r0, r5, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802A85E
	mov	r0, r8
	ldr	r4, [r0, #0x34]
	ldr	r1, [pc, #0x2c]
	adds	r4, r4, r1
	adds	r0, r5, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	add	r1, sp, #8
	strb	r0, [r1]
	movs	r0, #0
	bl	func_08024450
	mov	sb, r0
.L0802A85E:
	mov	r1, r8
	ldr	r0, [r1, #0x34]
	ldr	r1, [pc, #0x10]
	adds	r7, r0, r1
	movs	r6, #0
	b	.L0802A8B2
	.word	0x1C340000
	.word	0x1BD80000
	.word	0x1C380000
	.byte	0x00
	.byte	0x00
.L0802A878:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	sub_0800F848
	adds	r5, r0, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802A8B0
	mov	r0, r8
	ldr	r4, [r0, #0x34]
	ldr	r1, [pc, #0x90]
	adds	r4, r4, r1
	adds	r0, r5, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	mov	r1, sp
	adds	r1, #9
	strb	r0, [r1]
	mov	r0, sb
	bl	func_08024450
	mov	sb, r0
.L0802A8B0:
	adds	r6, #1
.L0802A8B2:
	adds	r0, r7, #0
	bl	sub_0800F5D8
	cmp	r6, r0
	blo	.L0802A878
	mov	r1, r8
	ldr	r0, [r1, #0x34]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r7, r0, r1
	movs	r6, #0
.L0802A8C8:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	sub_0800B3E8
	adds	r5, r0, #0
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802A900
	mov	r0, r8
	ldr	r4, [r0, #0x34]
	ldr	r1, [pc, #0x40]
	adds	r4, r4, r1
	adds	r0, r5, #0
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	mov	r1, sp
	adds	r1, #0xa
	strb	r0, [r1]
	mov	r0, sb
	bl	func_08024450
	mov	sb, r0
.L0802A900:
	adds	r6, #1
	cmp	r6, #0x3f
	bls	.L0802A8C8
	ldr	r1, [pc, #0x20]
	mov	r0, sp
	movs	r2, #7
	bl	memcpy
	mov	r0, sp
	add	r0, sb
	ldrb	r0, [r0]
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001BD8
	.word	0x080F0A14
	.size func_0802A818, .-func_0802A818

@ ============================================================
@ func_0802A92C   stan 0x0802AB98   ours 0x0802A92C (rom 0x02A92C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A92C
	.type func_0802A92C, %function
func_0802A92C:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r0, r1, #0
	cmp	r2, #1
	beq	.L0802A94A
	cmp	r2, #1
	bgt	.L0802A940
	cmp	r2, #0
	beq	.L0802A960
	b	.L0802A9AE
.L0802A940:
	cmp	r2, #2
	beq	.L0802A97A
	cmp	r2, #3
	beq	.L0802A992
	b	.L0802A9AE
.L0802A94A:
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	movs	r4, #0xe
	ldrsh	r2, [r0, r4]
	subs	r0, r1, #4
	strh	r0, [r3]
	adds	r0, r2, #0
	subs	r0, #0x14
	strh	r0, [r3, #2]
	adds	r1, #4
	b	.L0802A9A6
.L0802A960:
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	movs	r4, #0xe
	ldrsh	r2, [r0, r4]
	subs	r0, r1, #4
	strh	r0, [r3]
	subs	r0, r2, #6
	strh	r0, [r3, #2]
	adds	r1, #4
	strh	r1, [r3, #4]
	adds	r2, #0x12
	strh	r2, [r3, #6]
	b	.L0802A9B8
.L0802A97A:
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	movs	r4, #0xe
	ldrsh	r2, [r0, r4]
	adds	r0, r1, #0
	subs	r0, #0x14
	strh	r0, [r3]
	adds	r0, r2, #0
	subs	r0, #0xe
	strh	r0, [r3, #2]
	adds	r1, #4
	b	.L0802A9A6
.L0802A992:
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	movs	r4, #0xe
	ldrsh	r2, [r0, r4]
	subs	r0, r1, #4
	strh	r0, [r3]
	adds	r0, r2, #0
	subs	r0, #0xe
	strh	r0, [r3, #2]
	adds	r1, #0x14
.L0802A9A6:
	strh	r1, [r3, #4]
	adds	r2, #2
	strh	r2, [r3, #6]
	b	.L0802A9B8
.L0802A9AE:
	movs	r0, #0
	strh	r0, [r3]
	strh	r0, [r3, #2]
	strh	r0, [r3, #4]
	strh	r0, [r3, #6]
.L0802A9B8:
	adds	r0, r3, #0
	pop	{r4}
	pop	{r2}
	bx	r2
	.size func_0802A92C, .-func_0802A92C

@ ============================================================
@ func_0802A9C0   stan 0x0802AC2C   ours 0x0802A9C0 (rom 0x02A9C0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802A9C0
	.type func_0802A9C0, %function
func_0802A9C0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x38
	mov	sb, r0
	adds	r6, r2, #0
	adds	r5, r1, #0
	ldr	r0, [r0]
	str	r0, [sp, #0x18]
	mov	r1, sb
	ldrh	r1, [r1, #4]
	str	r1, [sp, #0x1c]
	mov	r2, sb
	movs	r3, #0xa
	ldrsh	r2, [r2, r3]
	str	r2, [sp, #0x20]
	mov	r0, sb
	movs	r1, #0xe
	ldrsh	r0, [r0, r1]
	str	r0, [sp, #0x24]
	mov	r0, sb
	adds	r0, #0x20
	ldrb	r2, [r0]
	mov	r0, sp
	mov	r1, sb
	bl	func_0802A92C
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [sp, #8]
	str	r1, [sp, #0xc]
	add	r2, sp, #8
	mov	r8, r2
	movs	r3, #0x64
	str	r3, [sp, #0x28]
	movs	r0, #0
	str	r0, [sp, #0x2c]
	movs	r1, #0x2b
	mov	sl, r1
	add	r7, sp, #0x10
.L0802AA14:
	mov	r2, sl
	str	r2, [sp, #0x30]
	ldr	r3, [sp, #0x18]
	ldr	r0, [r3]
	ldr	r2, [r0, #0x40]
	adds	r0, r3, #0
	mov	r1, sl
	bl	sub_080D30CC
	adds	r4, r0, #0
	movs	r0, #0
	add	r1, sp, #0x34
	strb	r0, [r1]
	cmp	r4, #0
	beq	.L0802AAB4
	ldrh	r0, [r4, #4]
	ldr	r2, [sp, #0x1c]
	cmp	r0, r2
	bne	.L0802AAB4
	ldr	r1, [r4, #0x14]
	adds	r0, r7, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30CC
	mov	r3, r8
	movs	r0, #0
	ldrsh	r2, [r3, r0]
	movs	r1, #4
	ldrsh	r0, [r7, r1]
	subs	r2, r2, r0
	movs	r3, #0
	ldrsh	r0, [r7, r3]
	mov	r1, r8
	movs	r3, #4
	ldrsh	r1, [r1, r3]
	subs	r0, r0, r1
	ands	r2, r0
	mov	r1, r8
	movs	r3, #2
	ldrsh	r0, [r1, r3]
	movs	r3, #6
	ldrsh	r1, [r7, r3]
	subs	r0, r0, r1
	ands	r2, r0
	movs	r1, #2
	ldrsh	r0, [r7, r1]
	mov	r3, r8
	movs	r1, #6
	ldrsh	r3, [r3, r1]
	subs	r0, r0, r3
	ands	r2, r0
	cmp	r2, #0
	bge	.L0802AAB4
	asrs	r2, r5, #0x10
	cmp	r2, #0
	beq	.L0802AAAE
	cmp	r2, #0
	ble	.L0802AA9C
	lsls	r0, r6, #0x10
	asrs	r0, r0, #0x10
	adds	r0, r4, r0
	ldr	r1, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r1
	subs	r0, #4
	ldr	r1, [r0]
	b	.L0802AA9E
.L0802AA9C:
	adds	r1, r6, #0
.L0802AA9E:
	lsls	r0, r5, #0x10
	asrs	r0, r0, #0x10
	adds	r0, r4, r0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AAB4
.L0802AAAE:
	movs	r2, #1
	add	r3, sp, #0x34
	strb	r2, [r3]
.L0802AAB4:
	add	r0, sp, #0x34
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802AAEE
	movs	r2, #0xa
	ldrsh	r1, [r4, r2]
	ldr	r3, [sp, #0x20]
	subs	r1, r1, r3
	movs	r2, #0xe
	ldrsh	r0, [r4, r2]
	ldr	r3, [sp, #0x24]
	subs	r0, r0, r3
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r0, r1, r0
	adds	r1, r0, #0
	ldr	r2, [sp, #0x28]
	cmp	r2, #0x64
	beq	.L0802AAE8
	ldr	r3, [sp, #0x2c]
	cmp	r3, r0
	ble	.L0802AAEE
.L0802AAE8:
	ldr	r0, [sp, #0x30]
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
.L0802AAEE:
	movs	r1, #1
	add	sl, r1
	mov	r2, sl
	cmp	r2, #0x45
	bls	.L0802AA14
	mov	r0, sb
	adds	r0, #0xb2
	add	r3, sp, #0x28
	ldrb	r3, [r3]
	strb	r3, [r0]
	add	sp, #0x38
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802A9C0, .-func_0802A9C0

@ ============================================================
@ func_0802AB14   stan 0x0802AD80   ours 0x0802AB14 (rom 0x02AB14)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802AB14
	.type func_0802AB14, %function
func_0802AB14:
	push	{r4, r5, lr}
	sub	sp, #0x30
	adds	r5, r0, #0
	ldr	r0, [r5, #0x38]
	bl	sub_0800E938
	adds	r4, r0, #0
	ldr	r0, [r5, #0x38]
	bl	sub_0800ED6C
	ldr	r0, [r5, #0x38]
	bl	sub_0800E938
	cmp	r4, r0
	bne	.L0802AB34
	b	.L0802AC2C
.L0802AB34:
	ldr	r0, [r5, #0x38]
	bl	sub_0800E938
	adds	r1, r0, #0
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	beq	.L0802ABBC
	cmp	r1, r0
	bhi	.L0802AB60
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	beq	.L0802AB88
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	beq	.L0802ABA4
	b	.L0802AC2C
	.word	0x000F4240
	.word	0x00002710
	.word	0x000186A0
.L0802AB60:
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	beq	.L0802ABEC
	cmp	r1, r0
	bhi	.L0802AB7C
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	beq	.L0802ABD2
	b	.L0802AC2C
	.word	0xE1000000
	.word	0x968005F5
	.byte	0x98
	.byte	0x00
.L0802AB7C:
	ldr	r0, [pc, #4]
	cmp	r1, r0
	beq	.L0802AC10
	b	.L0802AC2C
	.word	0x3B9ACA00
.L0802AB88:
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa0
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r2, [pc, #0xc]
	movs	r3, #0
	str	r2, [sp]
	str	r3, [sp, #4]
	ldr	r3, [r1]
	mov	r1, sp
	b	.L0802AC02
	.word	0x00000336
.L0802ABA4:
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #8
	ldr	r3, [pc, #4]
	movs	r4, #0
	str	r3, [sp, #8]
	b	.L0802ABFE
	.word	0x00000337
.L0802ABBC:
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x10
	movs	r3, #0xce
	lsls	r3, r3, #2
	movs	r4, #0
	str	r3, [sp, #0x10]
	b	.L0802ABFE
.L0802ABD2:
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x18
	ldr	r3, [pc, #8]
	movs	r4, #0
	str	r3, [sp, #0x18]
	b	.L0802ABFE
	.word	0x03390000
	.byte	0x00
	.byte	0x00
.L0802ABEC:
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x20
	ldr	r3, [pc, #0x10]
	movs	r4, #0
	str	r3, [sp, #0x20]
.L0802ABFE:
	str	r4, [r1, #4]
	ldr	r3, [r2]
.L0802AC02:
	movs	r2, #1
	bl	sub_080D30D0
	b	.L0802AC2C
	.word	0x033A0000
	.byte	0x00
	.byte	0x00
.L0802AC10:
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x28
	ldr	r3, [pc, #0x14]
	movs	r4, #0
	str	r3, [sp, #0x28]
	str	r4, [r1, #4]
	ldr	r3, [r2]
	movs	r2, #1
	bl	sub_080D30D0
.L0802AC2C:
	add	sp, #0x30
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000033B
	.size func_0802AB14, .-func_0802AB14

@ ============================================================
@ func_0802AC38   stan 0x0802AEA4   ours 0x0802AC38 (rom 0x02AC38)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802AC38
	.type func_0802AC38, %function
func_0802AC38:
	push	{r4, r5, r6, lr}
	sub	sp, #0x1c
	adds	r4, r0, #0
	ldr	r1, [r4]
	ldrh	r6, [r4, #4]
	ldr	r2, [r1]
	mov	r0, sp
	ldr	r3, [r2, #0x34]
	adds	r2, r6, #0
	bl	sub_080D30D0
	mov	r5, sp
	ldr	r1, [r4, #0x14]
	add	r0, sp, #0xc
	ldr	r2, [r1, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0xc]
	ldr	r1, [sp, #0x10]
	str	r0, [sp, #0x14]
	str	r1, [sp, #0x18]
	add	r4, sp, #0x14
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_080ABAA8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AC76
	b	.L0802ADD2
.L0802AC76:
	adds	r1, r6, #0
	subs	r1, #0x34
	ldr	r0, [pc, #0x44]
	cmp	r1, r0
	bls	.L0802AC82
	b	.L0802ADDC
.L0802AC82:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0802AC8C
	adds	r0, #7
.L0802AC8C:
	asrs	r6, r0, #3
	movs	r1, #2
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0802AC98
	adds	r0, #7
.L0802AC98:
	asrs	r0, r0, #3
	ldr	r2, [sp]
	ldrh	r3, [r5, #8]
	cmp	r2, #0
	beq	.L0802ACC4
	cmp	r6, r3
	bhi	.L0802ACC4
	ldrh	r1, [r5, #0xa]
	cmp	r0, r1
	bhi	.L0802ACC4
	ldr	r1, [sp, #4]
	muls	r0, r3, r0
	adds	r0, r0, r6
	cmp	r1, #0
	beq	.L0802ACBA
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L0802ACBA:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L0802ACC6
	.word	0x000001FF
.L0802ACC4:
	movs	r0, #0
.L0802ACC6:
	cmp	r0, #0
	beq	.L0802ACD6
	ldr	r0, [r0]
	ldr	r1, [pc, #0x44]
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802ACD6
	b	.L0802ADD2
.L0802ACD6:
	movs	r1, #0
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0802ACE0
	adds	r0, #7
.L0802ACE0:
	asrs	r6, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	subs	r0, r1, #1
	cmp	r0, #0
	bge	.L0802ACEE
	adds	r0, r1, #6
.L0802ACEE:
	asrs	r0, r0, #3
	ldr	r2, [r5]
	cmp	r2, #0
	beq	.L0802AD18
	cmp	r6, r3
	bhi	.L0802AD18
	ldrh	r1, [r5, #0xa]
	cmp	r0, r1
	bhi	.L0802AD18
	ldr	r1, [r5, #4]
	muls	r0, r3, r0
	adds	r0, r0, r6
	cmp	r1, #0
	beq	.L0802AD0E
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L0802AD0E:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L0802AD1A
	.word	0x0001FFFC
.L0802AD18:
	movs	r0, #0
.L0802AD1A:
	cmp	r0, #0
	beq	.L0802AD28
	ldr	r0, [r0]
	ldr	r1, [pc, #0x40]
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802ADD2
.L0802AD28:
	movs	r0, #4
	ldrsh	r1, [r4, r0]
	subs	r0, r1, #1
	cmp	r0, #0
	bge	.L0802AD34
	adds	r0, r1, #6
.L0802AD34:
	asrs	r6, r0, #3
	movs	r1, #2
	ldrsh	r0, [r4, r1]
	cmp	r0, #0
	bge	.L0802AD40
	adds	r0, #7
.L0802AD40:
	asrs	r0, r0, #3
	cmp	r2, #0
	beq	.L0802AD68
	cmp	r6, r3
	bhi	.L0802AD68
	ldrh	r1, [r5, #0xa]
	cmp	r0, r1
	bhi	.L0802AD68
	ldr	r1, [r5, #4]
	muls	r0, r3, r0
	adds	r0, r0, r6
	cmp	r1, #0
	beq	.L0802AD5E
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L0802AD5E:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L0802AD6A
	.word	0x0001FFFC
.L0802AD68:
	movs	r0, #0
.L0802AD6A:
	cmp	r0, #0
	beq	.L0802AD78
	ldr	r0, [r0]
	ldr	r1, [pc, #0x44]
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802ADD2
.L0802AD78:
	movs	r0, #4
	ldrsh	r1, [r4, r0]
	subs	r0, r1, #1
	cmp	r0, #0
	bge	.L0802AD84
	adds	r0, r1, #6
.L0802AD84:
	asrs	r6, r0, #3
	movs	r0, #6
	ldrsh	r1, [r4, r0]
	subs	r0, r1, #1
	cmp	r0, #0
	bge	.L0802AD92
	adds	r0, r1, #6
.L0802AD92:
	asrs	r0, r0, #3
	adds	r4, r2, #0
	cmp	r4, #0
	beq	.L0802ADC2
	cmp	r6, r3
	bhi	.L0802ADC2
	ldrh	r1, [r5, #0xa]
	cmp	r0, r1
	bhi	.L0802ADC2
	ldr	r1, [r5, #4]
	muls	r0, r3, r0
	adds	r0, r0, r6
	cmp	r1, #0
	beq	.L0802ADBC
	adds	r0, r1, r0
	ldrb	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, r4, r0
	b	.L0802ADC4
	.word	0x0001FFFC
.L0802ADBC:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L0802ADC4
.L0802ADC2:
	movs	r0, #0
.L0802ADC4:
	cmp	r0, #0
	beq	.L0802ADDC
	ldr	r0, [r0]
	ldr	r1, [pc, #0xc]
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802ADDC
.L0802ADD2:
	movs	r0, #1
	b	.L0802ADDE
	.word	0xFFFC0000
	.byte	0x01
	.byte	0x00
.L0802ADDC:
	movs	r0, #0
.L0802ADDE:
	add	sp, #0x1c
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0802AC38, .-func_0802AC38

@ ============================================================
@ func_0802ADE8   stan 0x0802B054   ours 0x0802ADE8 (rom 0x02ADE8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802ADE8
	.type func_0802ADE8, %function
func_0802ADE8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x28
	adds	r5, r0, #0
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0xd0]
	adds	r0, r0, r1
	bl	func_0809D9E4
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bne	.L0802AE4E
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0xc4]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	movs	r4, #0x30
	ands	r4, r0
	cmp	r4, #0
	bne	.L0802AE4E
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	bl	sub_0800F1E4
	cmp	r0, #1
	bne	.L0802AE4E
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	bl	sub_0800F238
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	sub_0800DF34
	cmp	r0, #0x25
	bne	.L0802AE4E
	ldr	r0, [r5]
	ldr	r3, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r3, r3, r1
	add	r1, sp, #4
	movs	r2, #0xcc
	lsls	r2, r2, #2
	str	r2, [sp, #4]
	str	r4, [r1, #4]
	ldr	r3, [r3]
	movs	r2, #0
	bl	sub_080D30D0
.L0802AE4E:
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x70]
	adds	r0, r0, r1
	bl	func_0809DA64
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #9
	bne	.L0802AEAC
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x68]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	movs	r4, #0x18
	ands	r4, r0
	cmp	r4, #0
	bne	.L0802AEAC
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	bl	sub_0800F1E4
	cmp	r0, #1
	bne	.L0802AEAC
	ldr	r0, [r5, #0x38]
	adds	r0, #0x54
	bl	sub_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	sub_0800DF34
	cmp	r0, #0x26
	bne	.L0802AEAC
	ldr	r0, [r5]
	ldr	r3, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r3, r3, r1
	add	r1, sp, #0x10
	ldr	r2, [pc, #0x30]
	str	r2, [sp, #0x10]
	str	r4, [r1, #4]
	ldr	r3, [r3]
	movs	r2, #0
	bl	sub_080D30D0
.L0802AEAC:
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x24]
	adds	r0, r0, r1
	ldrb	r1, [r0]
	movs	r0, #0xc0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802AF50
	movs	r7, #1
	movs	r6, #0
	ldr	r4, [pc, #0x14]
	b	.L0802AEE0
	.word	0x00002E58
	.word	0x00002189
	.word	0x0000218B
	.word	0x00000332
	.word	0x00002194
	.word	0x080F0A1C
.L0802AEDC:
	adds	r4, #4
	adds	r6, #1
.L0802AEE0:
	cmp	r6, #8
	bhi	.L0802AEF6
	ldr	r0, [r5, #0x34]
	adds	r0, #0x54
	ldr	r1, [r4]
	bl	sub_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802AEDC
	movs	r7, #0
.L0802AEF6:
	cmp	r7, #0
	beq	.L0802AF50
	ldr	r0, [r5, #0x34]
	ldr	r4, [pc, #0x68]
	adds	r0, r0, r4
	bl	func_0809DBBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AF50
	ldr	r0, [r5, #0x34]
	adds	r0, r0, r4
	bl	func_0809DBCC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AF50
	ldr	r0, [r5, #0x34]
	adds	r0, r0, r4
	bl	func_0809D9E4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AF50
	ldr	r0, [r5, #0x34]
	adds	r0, r0, r4
	bl	func_0809DBDC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AF50
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x18
	ldr	r3, [pc, #0x28]
	movs	r4, #0
	str	r3, [sp, #0x18]
	str	r4, [r1, #4]
	ldr	r3, [r2]
	movs	r2, #0
	bl	sub_080D30D0
.L0802AF50:
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldrb	r1, [r0]
	movs	r0, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802AFE4
	movs	r7, #1
	movs	r6, #0
	ldr	r4, [pc, #0xc]
	b	.L0802AF7C
	.word	0x00002E58
	.word	0x0000034D
	.word	0x00002195
	.word	0x080F0A40
.L0802AF78:
	adds	r4, #4
	adds	r6, #1
.L0802AF7C:
	cmp	r6, #0xd
	bhi	.L0802AF92
	ldr	r0, [r5, #0x34]
	adds	r0, #0x54
	ldr	r1, [r4]
	bl	sub_0800B104
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802AF78
	movs	r7, #0
.L0802AF92:
	cmp	r7, #0
	beq	.L0802AFE4
	ldr	r0, [r5, #0x34]
	movs	r1, #0xd2
	lsls	r1, r1, #6
	adds	r0, r0, r1
	bl	func_0809BD64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AFE4
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	bl	func_0809DBAC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AFE4
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x30]
	adds	r0, r0, r1
	bl	func_0809DA64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802AFE4
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	add	r1, sp, #0x20
	ldr	r3, [pc, #0x18]
	movs	r4, #0
	str	r3, [sp, #0x20]
	str	r4, [r1, #4]
	ldr	r3, [r2]
	movs	r2, #0
	bl	sub_080D30D0
.L0802AFE4:
	add	sp, #0x28
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00002E58
	.word	0x0000034E
	.size func_0802ADE8, .-func_0802ADE8

@ ============================================================
@ func_0802AFF4   stan 0x0802B260   ours 0x0802AFF4 (rom 0x02AFF4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802AFF4
	.type func_0802AFF4, %function
func_0802AFF4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	sb, r0
	mov	r8, r1
	ldr	r3, [pc, #0x130]
	movs	r0, #3
	str	r0, [sp]
	movs	r4, #1
	str	r4, [sp, #4]
	movs	r5, #0
	str	r5, [sp, #8]
	str	r4, [sp, #0xc]
	add	r0, sp, #0x10
	strb	r4, [r0]
	mov	r0, sb
	movs	r2, #6
	bl	func_080322F4
	ldr	r0, [pc, #0x118]
	mov	r1, sb
	str	r0, [r1, #4]
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	mov	r0, r8
	ldr	r3, [r0]
	mov	r0, sb
	adds	r0, #0x8c
	movs	r2, #2
	str	r2, [sp]
	str	r4, [sp, #4]
	add	r4, sp, #8
	strb	r5, [r4]
	movs	r2, #0
	bl	func_080A4438
	mov	r1, sb
	adds	r1, #0xcc
	str	r5, [r1]
	ldr	r0, [pc, #0xec]
	add	r0, sb
	strb	r5, [r0]
	movs	r2, #0
	str	r2, [sp, #0x5c]
	str	r4, [sp, #0x68]
	mov	r3, sp
	adds	r3, #0x18
	str	r3, [sp, #0x60]
	mov	r4, sp
	adds	r4, #0x58
	str	r4, [sp, #0x64]
	add	r0, sp, #0x14
	mov	sl, r0
	movs	r7, #0
	adds	r6, r1, #0
.L0802B072:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	mov	r2, r8
	ldr	r3, [r2]
	mov	r4, sl
	strb	r7, [r4]
	str	r7, [sp]
	movs	r0, #0x12
	str	r0, [sp, #4]
	ldr	r0, [sp, #0x68]
	strb	r7, [r0]
	add	r0, sp, #0x18
	movs	r2, #0
	bl	func_080A4438
	ldr	r1, [sp, #0x64]
	strh	r7, [r1]
	strh	r7, [r1, #2]
	ldr	r1, [r6]
	cmp	r1, #5
	bhi	.L0802B108
	lsls	r0, r1, #3
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r5, r6, r0
	cmp	r5, #0
	beq	.L0802B102
	ldrb	r0, [r4]
	strb	r0, [r5]
	adds	r4, r5, #4
	adds	r0, r4, #0
	add	r1, sp, #0x18
	bl	func_080DBFF4
	ldr	r0, [pc, #0x80]
	str	r0, [r4, #0x24]
	adds	r1, r5, #0
	adds	r1, #0x2c
	add	r0, sp, #0x40
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0x54
	ldrb	r1, [r0]
	adds	r0, r5, #0
	adds	r0, #0x40
	strb	r1, [r0]
	mov	r0, sp
	adds	r0, #0x55
	ldrb	r0, [r0]
	adds	r1, r5, #0
	adds	r1, #0x41
	strb	r0, [r1]
	mov	r0, sp
	adds	r0, #0x56
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	mov	r0, sp
	adds	r0, #0x57
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	ldr	r0, [sp, #0x58]
	str	r0, [r5, #0x44]
.L0802B102:
	ldr	r0, [r6]
	adds	r0, #1
	str	r0, [r6]
.L0802B108:
	ldr	r0, [sp, #0x60]
	movs	r1, #2
	bl	func_080A41EC
	ldr	r4, [sp, #0x5c]
	adds	r4, #1
	str	r4, [sp, #0x5c]
	cmp	r4, #5
	bls	.L0802B072
	movs	r1, #0xa0
	lsls	r1, r1, #2
	add	r1, sb
	movs	r0, #0
	strb	r0, [r1]
	mov	r0, sb
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0A78
	.word	0x080E5B48
	.word	0x00000281
	.word	0x080E5C5C
	.size func_0802AFF4, .-func_0802AFF4

@ ============================================================
@ func_0802B148   stan 0x0802B3B4   ours 0x0802B148 (rom 0x02B148)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B148
	.type func_0802B148, %function
func_0802B148:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	bl	func_080323A0
	ldr	r4, [r5]
	adds	r0, r5, #0
	adds	r0, #0x44
	ldrb	r3, [r0]
	adds	r2, r4, #0
	adds	r2, #0x7c
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x3c]
	cmp	r1, r0
	beq	.L0802B16E
	cmp	r3, #0
	bne	.L0802B16E
	orrs	r0, r1
	strh	r0, [r2]
.L0802B16E:
	adds	r0, r4, #0
	adds	r0, #0x88
	movs	r1, #0
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0802B17C
	movs	r1, #1
.L0802B17C:
	cmp	r1, #0
	beq	.L0802B1A8
	adds	r1, r5, #0
	adds	r1, #0xcb
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0802B1A4
	adds	r0, r5, #0
	adds	r0, #0xb4
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0802B1A8
	adds	r1, r5, #0
	adds	r1, #0xc8
	movs	r0, #1
	b	.L0802B1A6
	.word	0x0000FFFF
.L0802B1A4:
	movs	r0, #0
.L0802B1A6:
	strb	r0, [r1]
.L0802B1A8:
	movs	r7, #0
	movs	r2, #0
	adds	r4, r5, #0
	adds	r4, #0xfc
	ldr	r0, [pc, #0x28]
	adds	r6, r5, r0
	adds	r5, #0xd0
.L0802B1B6:
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.L0802B1EC
	ldrb	r0, [r4, #0x17]
	cmp	r0, #0
	bne	.L0802B1E0
	adds	r0, r4, #0
	str	r2, [sp]
	bl	func_0805E634
	adds	r1, r0, #0
	lsls	r0, r1, #0x1e
	ldr	r2, [sp]
	cmp	r0, #0
	bge	.L0802B1D8
	movs	r0, #1
	strb	r0, [r4, #0x14]
.L0802B1D8:
	adds	r0, r1, #0
	b	.L0802B1E4
	.word	0x00000113
.L0802B1E0:
	strb	r2, [r6]
	movs	r0, #2
.L0802B1E4:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0802B1EC
	strb	r2, [r5]
.L0802B1EC:
	adds	r4, #0x48
	adds	r6, #0x48
	adds	r5, #0x48
	adds	r7, #1
	cmp	r7, #5
	bls	.L0802B1B6
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802B148, .-func_0802B148

@ ============================================================
@ func_0802B200   stan 0x0802B46C   ours 0x0802B200 (rom 0x02B200)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B200
	.type func_0802B200, %function
func_0802B200:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	mov	r8, r0
	ldr	r1, [r0]
	movs	r0, #0xa0
	lsls	r0, r0, #2
	add	r0, r8
	ldrb	r7, [r0]
	mov	r4, r8
	adds	r4, #0xcc
	lsls	r0, r7, #3
	adds	r0, r0, r7
	lsls	r0, r0, #3
	adds	r0, #4
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r5, #0xe
	ldrsh	r3, [r1, r5]
	adds	r1, #0x20
	ldrb	r6, [r1]
	movs	r1, #1
	adds	r5, r7, #0
	ands	r5, r1
	adds	r4, r4, r0
	strb	r1, [r4]
	mov	r1, sp
	mov	r0, sp
	strh	r2, [r0]
	strh	r3, [r1, #2]
	ldr	r0, [sp]
	str	r0, [r4, #0x44]
	cmp	r6, #1
	beq	.L0802B25A
	cmp	r6, #1
	ble	.L0802B252
	cmp	r6, #2
	beq	.L0802B264
	cmp	r6, #3
	beq	.L0802B270
.L0802B252:
	movs	r0, #0xca
	lsls	r0, r0, #3
	adds	r1, r5, r0
	b	.L0802B274
.L0802B25A:
	ldr	r3, [pc, #4]
	b	.L0802B272
	.word	0x06520000
	.byte	0x00
	.byte	0x00
.L0802B264:
	ldr	r0, [pc, #4]
	adds	r1, r5, r0
	b	.L0802B274
	.word	0x06540000
	.byte	0x00
	.byte	0x00
.L0802B270:
	ldr	r3, [pc, #0x38]
.L0802B272:
	adds	r1, r5, r3
.L0802B274:
	adds	r0, r4, #0
	adds	r0, #0x2c
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x40
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, r7, #1
	movs	r1, #0
	cmp	r0, #5
	bhi	.L0802B298
	adds	r1, r0, #0
.L0802B298:
	movs	r0, #0xa0
	lsls	r0, r0, #2
	add	r0, r8
	strb	r1, [r0]
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000656
	.size func_0802B200, .-func_0802B200

@ ============================================================
@ sub_0802B2B0   no stan match   ours 0x0802B2B0 (rom 0x02B2B0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802B2B0
	.type sub_0802B2B0, %function
sub_0802B2B0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x78
	str	r0, [sp, #0x4c]
	str	r1, [sp, #0x50]
	ldr	r0, [r0]
	str	r0, [sp, #0x54]
	ldrh	r1, [r0, #4]
	mov	sb, r1
	ldr	r2, [r0]
	mov	sl, r2
	ldr	r0, [sp, #0x4c]
	adds	r0, #0x44
	ldrb	r0, [r0]
	str	r0, [sp, #0x58]
	ldr	r3, [sp, #0x54]
	ldr	r6, [r3, #8]
	asrs	r1, r6, #0x10
	ldr	r0, [r3, #0xc]
	adds	r7, r0, #0
	asrs	r2, r7, #0x10
	add	r4, sp, #0x34
	ldr	r5, [sp, #0x50]
	ldr	r0, [r5]
	ldr	r3, [r5, #8]
	str	r0, [sp, #0x34]
	str	r3, [r4, #4]
	mov	r0, sb
	bl	func_08032694
	mov	r8, r0
	ldr	r0, [sp, #0x4c]
	adds	r0, #0x8b
	mov	r1, r8
	strb	r1, [r0]
	ldr	r5, [sp, #0x54]
	adds	r5, #0x88
	movs	r1, #0
	ldrb	r0, [r5]
	cmp	r0, #1
	bne	.L0802B30A
	movs	r1, #1
.L0802B30A:
	cmp	r1, #0
	bne	.L0802B310
	b	.L0802B456
.L0802B310:
	ldr	r0, [sp, #0x54]
	adds	r0, #0xa4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0802B31C
	b	.L0802B456
.L0802B31C:
	ldr	r0, [r5, #4]
	adds	r0, r6, r0
	asrs	r0, r0, #0x10
	ldr	r2, [sp, #0x50]
	movs	r3, #0xc
	ldrsh	r1, [r2, r3]
	subs	r0, r0, r1
	str	r0, [sp, #0x5c]
	ldr	r0, [r5, #8]
	adds	r4, r7, r0
	asrs	r1, r4, #0x10
	movs	r7, #0xe
	ldrsh	r0, [r2, r7]
	subs	r6, r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r1
	str	r0, [sp, #0x60]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #1
	bne	.L0802B34A
	movs	r1, #1
.L0802B34A:
	cmp	r1, #0
	beq	.L0802B36A
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0, #0x58]
	mov	r0, sl
	bl	sub_080D30C8
	ldr	r2, [sp, #0x50]
	ldr	r1, [r2, #8]
	movs	r2, #0
	str	r2, [sp]
	ldr	r2, [sp, #0x5c]
	adds	r3, r6, #0
	bl	func_0803ABEC
.L0802B36A:
	ldr	r0, [r5, #0x14]
	subs	r1, r4, r0
	asrs	r1, r1, #0x10
	ldr	r3, [sp, #0x50]
	movs	r4, #0xe
	ldrsh	r2, [r3, r4]
	subs	r1, r1, r2
	str	r1, [sp, #0x74]
	movs	r1, #2
	asrs	r0, r0, #0x10
	cmp	r0, #0xf
	ble	.L0802B390
	mov	r5, sb
	cmp	r5, #8
	bgt	.L0802B38E
	mov	r7, r8
	cmp	r7, #1
	bne	.L0802B390
.L0802B38E:
	movs	r1, #1
.L0802B390:
	ldr	r5, [sp, #0x4c]
	adds	r5, #0x8c
	add	r0, sp, #0x34
	mov	r8, r0
	adds	r0, r1, #0
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	ldr	r0, [sp, #0x4c]
	adds	r0, #0xb4
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	ldr	r0, [sp, #0x4c]
	adds	r0, #0xb8
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r6, sp, #0x14
	ldr	r3, [sp, #0x38]
	ldr	r2, [r5]
	ldr	r0, [sp, #0x4c]
	adds	r0, #0x90
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0802B400
	ldrh	r0, [r5, #0xc]
	ldr	r1, [sp, #0x4c]
	adds	r1, #0x9c
	ldr	r7, [sp, #0x60]
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r1, [sp, #0x5c]
	ldr	r2, [sp, #0x74]
	adds	r3, r4, #0
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L0802B402
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L0802B400:
	movs	r0, #0
.L0802B402:
	cmp	r0, #0
	beq	.L0802B456
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r7, r0, #0
	cmp	r1, #0
	beq	.L0802B456
	mov	r0, r8
	ldr	r1, [r0]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802B438
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0802B452
.L0802B438:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0802B452
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0802B452:
	movs	r0, #0
	strb	r0, [r7]
.L0802B456:
	movs	r1, #0
	str	r1, [sp, #0x64]
	mov	r2, sp
	adds	r2, #0x34
	str	r2, [sp, #0x68]
	ldr	r3, [sp, #0x4c]
	adds	r3, #0xe4
	str	r3, [sp, #0x6c]
	ldr	r5, [sp, #0x4c]
	adds	r5, #0xd8
	ldr	r4, [sp, #0x4c]
	adds	r4, #0xd4
	mov	r8, r4
	ldr	r7, [sp, #0x4c]
	adds	r7, #0xd0
	str	r7, [sp, #0x70]
.L0802B476:
	ldr	r0, [sp, #0x50]
	movs	r2, #0xc
	ldrsh	r1, [r0, r2]
	movs	r3, #0xe
	ldrsh	r2, [r0, r3]
	ldr	r4, [sp, #0x70]
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L0802B540
	movs	r7, #0x3c
	ldrsh	r0, [r5, r7]
	subs	r0, r0, r1
	mov	sb, r0
	movs	r1, #0x3e
	ldrsh	r0, [r5, r1]
	subs	r4, r0, r2
	mov	r6, r8
	ldr	r1, [r5, #0x24]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x30]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x28]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	ldr	r3, [sp, #0x38]
	ldr	r2, [r6]
	ldr	r1, [r5, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0802B4E8
	ldrh	r0, [r5, #8]
	movs	r1, #0x80
	lsls	r1, r1, #8
	str	r1, [sp]
	adds	r1, r7, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r2, [sp, #0x6c]
	str	r2, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	adds	r2, r4, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #8]
	bl	sub_080D30D4
	b	.L0802B4EA
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L0802B4E8:
	movs	r0, #0
.L0802B4EA:
	cmp	r0, #0
	beq	.L0802B540
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L0802B540
	ldr	r3, [sp, #0x68]
	ldr	r1, [r3]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802B520
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0802B53A
.L0802B520:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0802B53A
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0802B53A:
	movs	r0, #0
	mov	r4, sb
	strb	r0, [r4]
.L0802B540:
	ldr	r7, [sp, #0x6c]
	adds	r7, #0x48
	str	r7, [sp, #0x6c]
	adds	r5, #0x48
	movs	r0, #0x48
	add	r8, r0
	ldr	r1, [sp, #0x70]
	adds	r1, #0x48
	str	r1, [sp, #0x70]
	ldr	r2, [sp, #0x64]
	adds	r2, #1
	str	r2, [sp, #0x64]
	cmp	r2, #5
	bls	.L0802B476
	ldr	r0, [sp, #0x4c]
	ldr	r1, [sp, #0x50]
	bl	func_08032424
	ldr	r3, [sp, #0x58]
	cmp	r3, #0
	bne	.L0802B576
	ldr	r4, [sp, #0x4c]
	ldr	r5, [pc, #0x34]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802B666
.L0802B576:
	ldr	r7, [sp, #0x54]
	ldr	r0, [r7, #0x38]
	bl	sub_0800E4DC
	cmp	r0, #0x4f
	bls	.L0802B5AC
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r2, [r0, #0x48]
	mov	r0, sl
	movs	r1, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [pc, #0x10]
	ldr	r4, [r0, #0x54]
	mov	r0, sl
	movs	r3, #1
	bl	sub_080D30D4
	b	.L0802B606
	.word	0x00000281
	.word	0x08311B64
.L0802B5AC:
	ldr	r4, [sp, #0x4c]
	ldr	r5, [pc, #0xc8]
	adds	r0, r4, r5
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802B606
	mov	r7, sl
	ldr	r0, [r7]
	ldr	r1, [r0, #0x68]
	mov	r0, sl
	bl	sub_080D30C8
	adds	r4, r0, #0
	ldr	r0, [sp, #0x54]
	ldrh	r2, [r0, #0x22]
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r2, r0
	ldr	r5, [r4]
	add	r0, sp, #0x3c
	ldr	r3, [r5, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x3c]
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r5, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30D0
	ldr	r0, [r7]
	ldr	r2, [r0, #0x48]
	mov	r0, sl
	movs	r1, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	ldr	r0, [r7]
	ldr	r1, [sp, #0x24]
	ldr	r4, [r0, #0x54]
	mov	r0, sl
	movs	r3, #1
	bl	sub_080D30D4
.L0802B606:
	ldr	r5, [sp, #0x54]
	adds	r5, #0x7c
	ldrh	r1, [r5]
	ldr	r0, [pc, #0x6c]
	cmp	r1, r0
	beq	.L0802B65C
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0, #0x64]
	mov	r0, sl
	bl	sub_080D30C8
	adds	r4, r0, #0
	ldrh	r2, [r5]
	ldr	r5, [r4]
	add	r0, sp, #0x44
	ldr	r3, [r5, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x44]
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r5, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30D0
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r2, [r0, #0x48]
	mov	r0, sl
	movs	r1, #2
	bl	sub_080D30CC
	adds	r2, r0, #0
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x24]
	ldr	r4, [r0, #0x54]
	mov	r0, sl
	movs	r3, #1
	bl	sub_080D30D4
.L0802B65C:
	ldr	r4, [sp, #0x4c]
	ldr	r5, [pc, #0x18]
	adds	r1, r4, r5
	movs	r0, #0
	strb	r0, [r1]
.L0802B666:
	add	sp, #0x78
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000281
	.word	0x0000FFFF
	.size sub_0802B2B0, .-sub_0802B2B0

@ ============================================================
@ func_0802B680   stan 0x0802B8EC   ours 0x0802B680 (rom 0x02B680)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B680
	.type func_0802B680, %function
func_0802B680:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xc8
	bl	sub_080005D4
	adds	r1, r4, #0
	adds	r2, r5, #0
	bl	func_08024708
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0802B680, .-func_0802B680

@ ============================================================
@ func_0802B69C   stan 0x0802B908   ours 0x0802B69C (rom 0x02B69C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B69C
	.type func_0802B69C, %function
func_0802B69C:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	adds	r1, r2, r0
	add	r0, sp, #4
	bl	sub_0800E904
	movs	r0, #0xc9
	lsls	r0, r0, #1
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r5, #0
	add	r2, sp, #4
	movs	r3, #2
	bl	sub_08031E70
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00001BD8
	.word	0x080E5BAC
	.size func_0802B69C, .-func_0802B69C

@ ============================================================
@ func_0802B6D8   stan 0x0802B944   ours 0x0802B6D8 (rom 0x02B6D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B6D8
	.type func_0802B6D8, %function
func_0802B6D8:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x14
	adds	r5, r0, #0
	mov	sb, r1
	add	r1, sp, #0xc
	movs	r4, #0x8d
	lsls	r4, r4, #2
	movs	r0, #0
	mov	r8, r0
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x58]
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
	add	r4, sp, #4
	adds	r0, r4, #0
	movs	r2, #6
	bl	memcpy
	strb	r6, [r4, #6]
	mov	r0, r8
	str	r0, [sp]
	adds	r0, r5, #0
	mov	r1, sb
	add	r2, sp, #4
	movs	r3, #2
	bl	sub_08031E70
	ldr	r0, [pc, #0x14]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x080E5B5C
	.size func_0802B6D8, .-func_0802B6D8

@ ============================================================
@ func_0802B754   stan 0x0802B9C0   ours 0x0802B754 (rom 0x02B754)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B754
	.type func_0802B754, %function
func_0802B754:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0802B6D8
	ldr	r0, [pc, #0x40]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	adds	r0, #0x34
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #3
	strb	r1, [r0]
	strb	r1, [r0, #1]
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	str	r1, [r0, #0xc]
	str	r1, [r0, #0x10]
	str	r1, [r0, #0x14]
	str	r1, [r0, #0x18]
	adds	r0, #0x1c
	strb	r1, [r0]
	adds	r0, #2
	movs	r2, #0
	strh	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r2, [r0]
	adds	r0, r4, #0
	bl	sub_0801FB54
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E5A34
	.word	0x1C04B510
	.word	0xF7D420D0
	.word	0x1C21FF13
	.word	0xFA86F000
	.word	0xBC02BC10
	.word	0x00004708
	.size func_0802B754, .-func_0802B754

@ ============================================================
@ sub_0802B7BC   no stan match   ours 0x0802B7BC (rom 0x02B7BC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802B7BC
	.type sub_0802B7BC, %function
sub_0802B7BC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r1, r4, #0
	adds	r1, #0x58
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0802B7F4
	adds	r0, r4, #0
	adds	r0, #0x54
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802B7F8
	adds	r0, r4, #0
	bl	func_0802B808
	adds	r0, r4, #0
	bl	func_0802B9DC
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L0802B7F8
	adds	r0, r4, #0
	bl	sub_08031F44
	b	.L0802B7F8
.L0802B7F4:
	movs	r0, #0
	strb	r0, [r1]
.L0802B7F8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080321C0
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_0802B7BC, .-sub_0802B7BC

@ ============================================================
@ func_0802B808   stan 0x0802BA74   ours 0x0802B808 (rom 0x02B808)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B808
	.type func_0802B808, %function
func_0802B808:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r0, #0x34
	ldrb	r0, [r0]
	cmp	r0, #4
	bls	.L0802B820
	b	sub_0802B9CC
.L0802B820:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0802B830
	.word	0x0802B844
	.word	0x0802B84E
	.word	0x0802B964
	.word	0x0802B984
	.word	0x0802B9B0
	.word	0x31541C39
	.word	0x70082000
	.word	0x1C39E0BE
	.word	0x68483138
	.word	0x188068CA
	.word	0x68886048
	.word	0x1880690A
	.word	0x69886088
	.word	0x18804A04
	.word	0x694A6188
	.word	0x468A1812
	.word	0xDD032A00
	.word	0xE005614A
	.size func_0802B808, .-func_0802B808

@ ============================================================
@ sub_0802B878   no stan match   ours 0x0802B878 (rom 0x02B878)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802B878
	.type sub_0802B878, %function
sub_0802B878:
	push	{r1, r2, r4, r6, lr}
	.word	0x46532000
	.word	0x61986158
	.word	0x8CB82100
	.word	0xD1002800
	.word	0x29002101
	.word	0xE09BD100
	.word	0x30341C38
	.word	0x70012100
	.word	0x5E3B200A
	.word	0x5EB9220E
	.word	0x1C38468C
	.word	0x78003020
	.word	0xD00C2801
	.word	0xDC022801
	.word	0xD0052800
	.word	0x2802E00E
	.word	0x2803D009
	.word	0xE009D009
	.word	0x44842014
	.word	0x2114E006
	.word	0x448C4249
	.word	0x3B14E002
	.word	0x3314E000
	.word	0x466D88B9
	.word	0x46904A1F
	.word	0x40014640
	.word	0x4C1E882A
	.word	0x40101C20
	.word	0x80284308
	.word	0x0C19041B
	.word	0x4691223F
	.word	0x00894011
	.word	0x2203786E
	.word	0x40301C10
	.word	0x70684308
	.word	0x46400D9B
	.word	0x88694003
	.word	0x40081C20
	.word	0x80684318
	.word	0x04194663
	.word	0x464B0C08
	.word	0x00804018
	.word	0x401A78EB
	.word	0x70EA4302
	.word	0x46400D89
	.word	0x88A84001
	.word	0x430C4004
	.word	0x683880AC
	.word	0x31BC6801
	.word	0x32561C3A
	.word	0x680B8812
	.word	0xF0A74669
	.word	0x2100FBC1
	.word	0x70114652
	.word	0x30591C38
	.word	0xE0377001
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x8CB82100
	.word	0xD1002800
	.word	0x29002101
	.word	0x1C38D02C
	.word	0x21003034
	.word	0x30047001
	.word	0x30217001
	.word	0xE0237001
	.word	0x8CB82100
	.word	0xD1002800
	.word	0x29002101
	.word	0x1C38D01C
	.word	0x21003038
	.word	0x035222A8
	.word	0x60816041
	.word	0x38046142
	.word	0x1C397001
	.word	0x20013159
	.word	0xE00D7008
	.word	0x31351C39
	.word	0x38017808
	.word	0x06007008
	.word	0x2A000E02
	.word	0x1C38D104
	.word	0x70023034
	.word	0x70023004
	.word	0xBC38B002
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.size sub_0802B878, .-sub_0802B878

@ ============================================================
@ func_0802B9DC   stan 0x0802BC48   ours 0x0802B9DC (rom 0x02B9DC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802B9DC
	.type func_0802B9DC, %function
func_0802B9DC:
	push	{lr}
	adds	r2, r0, #0
	movs	r1, #0xc9
	lsls	r1, r1, #1
	adds	r0, #0x34
	ldrb	r0, [r0]
	cmp	r0, #4
	bhi	.L0802BA30
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0802B9FC
	.word	0x0802BA10
	.word	0x0802BA22
	.word	0x0802BA22
	.word	0x0802BA28
	.word	0x0802BA2E
	.word	0x30591C10
	.word	0x21A97800
	.word	0x28000049
	.word	0x3140D108
	.word	0x21CFE006
	.word	0xE0030049
	.word	0x004921A3
	.word	0x2142E000
.L0802BA30:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_0802B9DC, .-func_0802B9DC

@ ============================================================
@ sub_0802BA38   no stan match   ours 0x0802BA38 (rom 0x02BA38)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802BA38
	.type sub_0802BA38, %function
sub_0802BA38:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r3, r1, #0
	adds	r0, #0x38
	movs	r7, #0
	movs	r1, #1
	mov	r8, r1
	mov	r1, r8
	strb	r1, [r0]
	strb	r7, [r0, #1]
	ldr	r1, [pc, #0x8c]
	movs	r2, #0x88
	lsls	r2, r2, #0xd
	str	r1, [r0, #4]
	str	r7, [r0, #8]
	str	r2, [r0, #0x14]
	ldr	r5, [r6, #0x10]
	cmp	r5, #0
	beq	.L0802BAA4
	mov	r0, sp
	adds	r1, r3, #0
	bl	sub_0800DB0C
	mov	r0, sp
	bl	sub_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	mov	r1, r8
	strb	r1, [r0]
	adds	r0, #2
	strb	r7, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	strh	r4, [r0]
.L0802BAA4:
	adds	r1, r6, #0
	adds	r1, #0x34
	movs	r0, #4
	strb	r0, [r1]
	adds	r1, #1
	movs	r0, #0x14
	strb	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x58
	mov	r1, r8
	strb	r1, [r0]
	adds	r0, r6, #0
	bl	func_0802B9DC
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	sub_08031F44
	adds	r0, r6, #0
	adds	r0, #0x54
	mov	r1, r8
	strb	r1, [r0]
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFF80000
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x04091C05
	.word	0x46B10C0E
	.word	0x0E130612
	.word	0x21003056
	.word	0x22004688
	.word	0x381E8006
	.word	0x70072701
	.word	0x70414641
	.word	0x034921A8
	.word	0x60826042
	.word	0x692C6141
	.word	0xD0202C00
	.word	0xD10A2B00
	.word	0x68006820
	.word	0x6E496801
	.word	0xFACEF0A7
	.word	0x1C201C01
	.word	0x1C3230B4
	.word	0x6820E009
	.word	0x68016800
	.word	0xF0A76E89
	.word	0x1C01FAC3
	.word	0x30B41C20
	.word	0xF032464A
	.word	0x1C20FD23
	.word	0x700730C8
	.word	0x46413002
	.word	0x30017001
	.word	0x1C287007
	.word	0x24003034
	.word	0x70012103
	.word	0x78033814
	.word	0xD01C2B01
	.word	0xDC022B01
	.word	0xD0212B00
	.word	0x2B02E029
	.word	0x2B03D002
	.word	0xE024D00A
	.word	0x30381C28
	.word	0x22C04902
	.word	0x60410312
	.word	0xE01B6084
	.word	0xFFF60000
	.word	0x30381C28
	.word	0x030921A0
	.word	0x031222C0
	.word	0x60846041
	.word	0x1C28E010
	.word	0x49023038
	.word	0x031222C0
	.word	0xE0086044
	.word	0xFFF60000
	.word	0x30381C28
	.word	0x030921A0
	.word	0x031222C0
	.word	0x60816043
	.word	0x1C286142
	.word	0x24013058
	.word	0x1C287004
	.word	0xFF00F7FF
	.word	0x04091C01
	.word	0x1C280C09
	.word	0xF9AEF006
	.word	0x30541C28
	.word	0xBC187004
	.word	0x46A14698
	.word	0xBC01BCF0
	.word	0x00004700
	.size sub_0802BA38, .-sub_0802BA38

@ ============================================================
@ func_0802BBFC   stan 0x0802BE68   ours 0x0802BBFC (rom 0x02BBFC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802BBFC
	.type func_0802BBFC, %function
func_0802BBFC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	cmp	r2, #1
	beq	.L0802BC44
	cmp	r2, #1
	bgt	.L0802BC12
	cmp	r2, #0
	beq	.L0802BC54
	b	.L0802BC60
.L0802BC12:
	cmp	r2, #2
	beq	.L0802BC1C
	cmp	r2, #3
	beq	.L0802BC30
	b	.L0802BC60
.L0802BC1C:
	adds	r0, r5, #0
	adds	r0, #0x38
	ldr	r1, [pc, #8]
	movs	r2, #0
	str	r1, [r0, #0xc]
	str	r2, [r0, #0x10]
	b	.L0802BC5E
	.word	0x55560000
	.byte	0xFE
	.byte	0xFF
.L0802BC30:
	adds	r0, r5, #0
	adds	r0, #0x38
	ldr	r1, [pc, #8]
	movs	r2, #0
	str	r1, [r0, #0xc]
	str	r2, [r0, #0x10]
	b	.L0802BC5E
	.word	0xAAAA0000
	.byte	0x01
	.byte	0x00
.L0802BC44:
	adds	r0, r5, #0
	adds	r0, #0x38
	movs	r2, #0
	ldr	r1, [pc, #4]
	b	.L0802BC5A
	.word	0x55560000
	.byte	0xFE
	.byte	0xFF
.L0802BC54:
	adds	r0, r5, #0
	adds	r0, #0x38
	ldr	r1, [pc, #0x30]
.L0802BC5A:
	str	r2, [r0, #0xc]
	str	r1, [r0, #0x10]
.L0802BC5E:
	str	r2, [r0, #0x18]
.L0802BC60:
	adds	r0, r5, #0
	adds	r0, #0x34
	movs	r4, #1
	strb	r4, [r0]
	adds	r0, #0x24
	strb	r4, [r0]
	adds	r0, r5, #0
	bl	func_0802B9DC
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r5, #0
	bl	sub_08031F44
	adds	r0, r5, #0
	adds	r0, #0x54
	strb	r4, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0001AAAA
	.size func_0802BBFC, .-func_0802BBFC

@ ============================================================
@ func_0802BC90   stan 0x0802BEFC   ours 0x0802BC90 (rom 0x02BC90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802BC90
	.type func_0802BC90, %function
func_0802BC90:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x34
	movs	r0, #2
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x58
	movs	r5, #1
	strb	r5, [r0]
	adds	r0, r4, #0
	bl	func_0802B9DC
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r4, #0
	bl	sub_08031F44
	adds	r4, #0x54
	strb	r5, [r4]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0802BC90, .-func_0802BC90

@ ============================================================
@ func_0802BCC0   stan 0x0802BF2C   ours 0x0802BCC0 (rom 0x02BCC0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802BCC0
	.type func_0802BCC0, %function
func_0802BCC0:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x14
	mov	r8, r0
	adds	r4, r1, #0
	ldr	r3, [pc, #0x58]
	movs	r0, #3
	str	r0, [sp]
	movs	r5, #1
	str	r5, [sp, #4]
	movs	r6, #0
	str	r6, [sp, #8]
	str	r6, [sp, #0xc]
	add	r0, sp, #0x10
	strb	r5, [r0]
	mov	r0, r8
	movs	r2, #6
	bl	func_080322F4
	ldr	r0, [pc, #0x40]
	mov	r1, r8
	str	r0, [r1, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r4]
	mov	r0, r8
	adds	r0, #0x8c
	movs	r2, #2
	str	r2, [sp]
	str	r5, [sp, #4]
	add	r2, sp, #8
	strb	r6, [r2]
	movs	r2, #0
	bl	func_080A4438
	mov	r1, r8
	adds	r1, #0xcc
	ldr	r0, [pc, #0x18]
	strh	r0, [r1]
	mov	r0, r8
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080F0A84
	.word	0x080E5A84
	.word	0x0000FFFF
	.size func_0802BCC0, .-func_0802BCC0

@ ============================================================
@ func_0802BD34   stan 0x0802BFA0   ours 0x0802BD34 (rom 0x02BD34)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802BD34
	.type func_0802BD34, %function
func_0802BD34:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080323A0
	ldr	r0, [r4]
	adds	r0, #0x38
	movs	r1, #0
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0802BD4A
	movs	r1, #1
.L0802BD4A:
	cmp	r1, #0
	beq	.L0802BD72
	adds	r1, r4, #0
	adds	r1, #0xcb
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0802BD6E
	adds	r0, r4, #0
	adds	r0, #0xb4
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0802BD72
	adds	r1, r4, #0
	adds	r1, #0xc8
	movs	r0, #1
	b	.L0802BD70
.L0802BD6E:
	movs	r0, #0
.L0802BD70:
	strb	r0, [r1]
.L0802BD72:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0802BD34, .-func_0802BD34

@ ============================================================
@ func_0802BD78   stan 0x0802BFE4   ours 0x0802BD78 (rom 0x02BD78)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802BD78
	.type func_0802BD78, %function
func_0802BD78:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	adds	r6, r0, #0
	mov	r8, r1
	ldr	r4, [r6]
	ldrh	r0, [r4, #4]
	str	r0, [sp, #0x44]
	ldr	r1, [r4]
	mov	sb, r1
	adds	r0, r6, #0
	adds	r0, #0x44
	ldrb	r0, [r0]
	str	r0, [sp, #0x48]
	ldr	r2, [r4, #8]
	str	r2, [sp, #0x68]
	asrs	r1, r2, #0x10
	ldr	r0, [r4, #0xc]
	str	r0, [sp, #0x4c]
	asrs	r2, r0, #0x10
	add	r5, sp, #0x34
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r3, [r3, #8]
	str	r0, [sp, #0x34]
	str	r3, [r5, #4]
	ldr	r0, [sp, #0x44]
	bl	func_08032694
	str	r0, [sp, #0x50]
	adds	r0, r6, #0
	adds	r0, #0x8b
	add	r7, sp, #0x50
	ldrb	r7, [r7]
	strb	r7, [r0]
	adds	r4, #0x38
	mov	sl, r4
	movs	r1, #0
	ldrb	r0, [r4]
	cmp	r0, #1
	bne	.L0802BDD2
	movs	r1, #1
.L0802BDD2:
	cmp	r1, #0
	bne	.L0802BDD8
	b	.L0802BF20
.L0802BDD8:
	mov	r1, sl
	ldr	r0, [r1, #4]
	ldr	r2, [sp, #0x68]
	adds	r0, r2, r0
	asrs	r0, r0, #0x10
	mov	r3, r8
	movs	r7, #0xc
	ldrsh	r1, [r3, r7]
	subs	r0, r0, r1
	str	r0, [sp, #0x54]
	mov	r1, sl
	ldr	r0, [r1, #8]
	ldr	r2, [sp, #0x4c]
	adds	r4, r2, r0
	asrs	r1, r4, #0x10
	movs	r7, #0xe
	ldrsh	r0, [r3, r7]
	subs	r7, r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r1
	str	r0, [sp, #0x58]
	movs	r1, #0
	mov	r2, sl
	ldrb	r0, [r2, #1]
	cmp	r0, #1
	bne	.L0802BE10
	movs	r1, #1
.L0802BE10:
	cmp	r1, #0
	beq	.L0802BE30
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [r0, #0x58]
	mov	r0, sb
	bl	sub_080D30C8
	mov	r2, r8
	ldr	r1, [r2, #8]
	movs	r2, #0
	str	r2, [sp]
	ldr	r2, [sp, #0x54]
	adds	r3, r7, #0
	bl	func_0803ABEC
.L0802BE30:
	mov	r3, sl
	ldr	r0, [r3, #0x14]
	subs	r0, r4, r0
	asrs	r0, r0, #0x10
	mov	r7, r8
	movs	r2, #0xe
	ldrsh	r1, [r7, r2]
	subs	r0, r0, r1
	str	r0, [sp, #0x5c]
	ldr	r3, [sp, #0x44]
	cmp	r3, #8
	bgt	.L0802BE54
	movs	r0, #1
	ldr	r7, [sp, #0x50]
	cmp	r7, #1
	beq	.L0802BE56
	movs	r0, #2
	b	.L0802BE56
.L0802BE54:
	movs	r0, #1
.L0802BE56:
	adds	r5, r6, #0
	adds	r5, #0x8c
	mov	r1, sp
	adds	r1, #0x34
	str	r1, [sp, #0x60]
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	adds	r0, r6, #0
	adds	r0, #0xb4
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	adds	r0, #4
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	sub_080D30D0
	add	r7, sp, #0x14
	ldr	r2, [sp, #0x60]
	ldr	r2, [r2, #4]
	mov	ip, r2
	ldr	r2, [r5]
	adds	r0, r6, #0
	adds	r0, #0x90
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0802BEC8
	ldrh	r0, [r5, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x9c
	ldr	r3, [sp, #0x58]
	str	r3, [sp]
	adds	r3, r7, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, ip
	ldr	r1, [sp, #0x54]
	ldr	r2, [sp, #0x5c]
	adds	r3, r4, #0
	ldr	r4, [pc, #4]
	bl	sub_080D30D4
	b	.L0802BECA
	.word	0x030004DC
.L0802BEC8:
	movs	r0, #0
.L0802BECA:
	cmp	r0, #0
	beq	.L0802BF20
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	str	r0, [sp, #0x64]
	cmp	r1, #0
	beq	.L0802BF20
	ldr	r0, [sp, #0x60]
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802BF00
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0802BF1A
.L0802BF00:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0802BF1A
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0802BF1A:
	movs	r0, #0
	ldr	r1, [sp, #0x64]
	strb	r0, [r1]
.L0802BF20:
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_08032424
	ldr	r2, [sp, #0x48]
	cmp	r2, #0
	beq	.L0802BF90
	movs	r1, #0
	mov	r3, sl
	ldrb	r0, [r3]
	cmp	r0, #1
	bne	.L0802BF3A
	movs	r1, #1
.L0802BF3A:
	cmp	r1, #0
	bne	.L0802BF90
	adds	r5, r6, #0
	adds	r5, #0xcc
	ldrh	r1, [r5]
	ldr	r0, [pc, #0x58]
	cmp	r1, r0
	beq	.L0802BF90
	mov	r7, sb
	ldr	r0, [r7]
	ldr	r1, [r0, #0x64]
	mov	r0, sb
	bl	sub_080D30C8
	adds	r4, r0, #0
	ldrh	r2, [r5]
	ldr	r5, [r4]
	add	r0, sp, #0x3c
	ldr	r3, [r5, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x3c]
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r5, #0x10]
	adds	r1, r4, #0
	bl	sub_080D30D0
	ldr	r0, [r7]
	ldr	r2, [r0, #0x48]
	mov	r0, sb
	movs	r1, #2
	bl	sub_080D30CC
	adds	r2, r0, #0
	ldr	r0, [r7]
	ldr	r1, [sp, #0x24]
	ldr	r4, [r0, #0x54]
	mov	r0, sb
	movs	r3, #1
	bl	sub_080D30D4
.L0802BF90:
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000FFFF
	.size func_0802BD78, .-func_0802BD78

@ ============================================================
@ func_0802BFA4   stan 0x0802C210   ours 0x0802BFA4 (rom 0x02BFA4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802BFA4
	.type func_0802BFA4, %function
func_0802BFA4:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x5c
	bl	sub_080005D4
	adds	r1, r4, #0
	bl	func_0802B754
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0802BFA4, .-func_0802BFA4

@ ============================================================
@ sub_0802BFBC   no stan match   ours 0x0802BFBC (rom 0x02BFBC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802BFBC
	.type sub_0802BFBC, %function
sub_0802BFBC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	strh	r4, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_0802BFBC, .-sub_0802BFBC

@ ============================================================
@ sub_0802BFF8   no stan match   ours 0x0802BFF8 (rom 0x02BFF8)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802BFF8
	.type sub_0802BFF8, %function
sub_0802BFF8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_0802BFF8, .-sub_0802BFF8

@ ============================================================
@ sub_0802C030   no stan match   ours 0x0802C030 (rom 0x02C030)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802C030
	.type sub_0802C030, %function
sub_0802C030:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x78003054
	.word	0x00004770
	.word	0x00004770
	.size sub_0802C030, .-sub_0802C030

@ ============================================================
@ func_0802C074   stan 0x0802C2E0   ours 0x0802C074 (rom 0x02C074)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802C074
	.type func_0802C074, %function
func_0802C074:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	mov	r8, r0
	mov	r1, r8
	adds	r1, #0x3c
	movs	r0, #9
	strb	r0, [r1]
	movs	r5, #0
	mov	r0, r8
	adds	r0, #0x3f
	ldrb	r0, [r0]
	cmp	r0, #0xd
	bls	.L0802C092
	b	.L0802C5D4
.L0802C092:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0802C0A0
	.word	0x0802C150
	.word	0x0802C150
	.word	0x0802C1D4
	.word	0x0802C150
	.word	0x0802C150
	.word	0x0802C0D8
	.word	0x0802C278
	.word	0x0802C2E8
	.word	0x0802C338
	.word	0x0802C382
	.word	0x0802C416
	.word	0x0802C468
	.word	0x0802C4FE
	.word	0x0802C544
	.word	0x21A24640
	.word	0xF7FE2201
	.word	0x4642F8B9
	.word	0x24003288
	.word	0x03402080
	.word	0x60946054
	.word	0x46406150
	.word	0x78033020
	.word	0xD0192B01
	.word	0xDC022B01
	.word	0xD01F2B00
	.word	0x2B02E024
	.word	0x2B03D002
	.word	0xE01FD008
	.word	0x21A04802
	.word	0x60D00289
	.word	0xE0186114
	.word	0xFFFE4925
	.word	0x21A04802
	.word	0x60D00289
	.word	0xE0106114
	.word	0x0001B6DB
	.word	0x21A04802
	.word	0x60D40289
	.word	0x0000E008
	.word	0xFFFE4925
	.word	0xE02D6832
	.word	0x21A04820
	.word	0x60D30289
	.word	0x61916110
	.word	0x46454A1E
	.word	0x46443540
	.word	0x7821343F
	.word	0x1A4000C8
	.word	0x18407829
	.word	0x188000C0
	.word	0x46408801
	.word	0x80013044
	.word	0x68104642
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0A66809
	.word	0x6806FFA3
	.word	0x42BE6847
	.word	0x6830D008
	.word	0xFDA4F7DC
	.word	0x28000600
	.word	0x3604D0D4
	.word	0xD1F642BE
	.word	0x68021F38
	.word	0x78214E0A
	.word	0x1A4000C8
	.word	0x18407829
	.word	0x198000C0
	.word	0x1C108841
	.word	0xFCDEF7DC
	.word	0xF7F94640
	.word	0x0600FA8D
	.word	0xD0412800
	.word	0x0000E04C
	.word	0x0001B6DB
	.word	0x080F0880
	.word	0xE0276832
	.word	0x46454A21
	.word	0x46443540
	.word	0x7821343F
	.word	0x1A4000C8
	.word	0x18407829
	.word	0x188000C0
	.word	0x46408801
	.word	0x80013044
	.word	0x68104642
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0A66809
	.word	0x6806FF61
	.word	0x42BE6847
	.word	0x6830D008
	.word	0xFD62F7DC
	.word	0x28000600
	.word	0x3604D0DA
	.word	0xD1F642BE
	.word	0x68021F38
	.word	0x78214E0D
	.word	0x1A4000C8
	.word	0x18407829
	.word	0x198000C0
	.word	0x1C108841
	.word	0xFC9CF7DC
	.word	0xF7F94640
	.word	0x0600FA4B
	.word	0xD10B2800
	.word	0x00C87821
	.word	0x782D1A40
	.word	0x00C01940
	.word	0x25041980
	.word	0xE1BB5745
	.word	0x080F0880
	.word	0x00C87821
	.word	0x782D1A40
	.word	0x00C01940
	.word	0x25051980
	.word	0xE1AF5745
	.word	0xE01E6820
	.word	0x31444641
	.word	0x004020D7
	.word	0x46428008
	.word	0x68016810
	.word	0x005222A6
	.word	0x68091889
	.word	0xFF1AF0A6
	.word	0x68456804
	.word	0x36B24646
	.word	0xD00842AC
	.word	0xF7DC6820
	.word	0x0600FD19
	.word	0xD0E32800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x219D6800
	.word	0xFC5CF7DC
	.word	0x68014808
	.word	0x46406842
	.word	0xFB7CF7FE
	.word	0x21007833
	.word	0x382B1C18
	.word	0xD800281A
	.word	0x29002101
	.word	0xE164D000
	.word	0x0000E16E
	.word	0x080F09E4
	.word	0xE01E6820
	.word	0x31444641
	.word	0x004020DF
	.word	0x46428008
	.word	0x68016810
	.word	0x005222A6
	.word	0x68091889
	.word	0xFEE2F0A6
	.word	0x68456804
	.word	0x36B24646
	.word	0xD00842AC
	.word	0xF7DC6820
	.word	0x0600FCE1
	.word	0xD0E32800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x219D6800
	.word	0xFC24F7DC
	.word	0xE7C64800
	.word	0x080F09EC
	.word	0xE01C6820
	.word	0x31444641
	.word	0x004020DD
	.word	0x46428008
	.word	0x68016810
	.word	0x005222A6
	.word	0x68091889
	.word	0xFEBAF0A6
	.word	0x68456804
	.word	0xD00842AC
	.word	0xF7DC6820
	.word	0x0600FCBB
	.word	0xD0E52800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x21946800
	.word	0xFBFEF7DC
	.word	0x426D2502
	.word	0x6820E12A
	.word	0x4641E01E
	.word	0x20D53144
	.word	0x80080040
	.word	0x68084641
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0A66809
	.word	0x6804FE95
	.word	0x46466845
	.word	0x42AC36B2
	.word	0x6820D008
	.word	0xFC94F7DC
	.word	0x28000600
	.word	0x3404D0E3
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7DC2193
	.word	0x480CFBD7
	.word	0x68426801
	.word	0xF7FE4640
	.word	0x7833FAF7
	.word	0x1C182100
	.word	0x281A382B
	.word	0x2101D800
	.word	0xD00B2900
	.word	0x68084641
	.word	0x6C0A6801
	.word	0xF0A61C19
	.word	0x1C01FE6D
	.word	0x0000E003
	.word	0x080F09F4
	.word	0x29002100
	.word	0x6948D0BA
	.word	0x68023088
	.word	0x213C1C08
	.word	0xFE5EF0A6
	.word	0x6820E7B2
	.word	0x4641E01E
	.word	0x20DB3144
	.word	0x80080040
	.word	0x68104642
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0A66809
	.word	0x6804FE4B
	.word	0x46466845
	.word	0x42AC36B2
	.word	0x6820D008
	.word	0xFC4AF7DC
	.word	0x28000600
	.word	0x3404D0E3
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7DC219F
	.word	0x4801FB8D
	.word	0x0000E72F
	.word	0x080F09FC
	.word	0xE01E6820
	.word	0x31444641
	.word	0x004020D9
	.word	0x46428008
	.word	0x68016810
	.word	0x005222A6
	.word	0x68091889
	.word	0xFE22F0A6
	.word	0x68456804
	.word	0x36B24646
	.word	0xD00842AC
	.word	0xF7DC6820
	.word	0x0600FC21
	.word	0xD0E32800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x21A06800
	.word	0xFB64F7DC
	.word	0x6801480B
	.word	0x46406842
	.word	0xFA84F7FE
	.word	0x21007833
	.word	0x382B1C18
	.word	0xD800281A
	.word	0x29002101
	.word	0x4641D00A
	.word	0x68016808
	.word	0x1C196C0A
	.word	0xFDFAF0A6
	.word	0xE0021C01
	.word	0x080F0A04
	.word	0x29002100
	.word	0x6948D006
	.word	0x68023088
	.word	0x213C1C08
	.word	0xFDECF0A6
	.word	0x426D2508
	.word	0x6820E06C
	.word	0x4641E01C
	.word	0x20D33144
	.word	0x80080040
	.word	0x68104642
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0A66809
	.word	0x6804FDD7
	.word	0x42AC6845
	.word	0x6820D008
	.word	0xFBD8F7DC
	.word	0x28000600
	.word	0x3404D0E5
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7DC219E
	.word	0xE047FB1B
	.word	0xE01E6820
	.word	0x31444641
	.word	0x004020D1
	.word	0x46418008
	.word	0x68016808
	.word	0x005222A6
	.word	0x68091889
	.word	0xFDB4F0A6
	.word	0x68456804
	.word	0x36B24646
	.word	0xD00842AC
	.word	0xF7DC6820
	.word	0x0600FBB3
	.word	0xD0E32800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x219D6800
	.word	0xFAF6F7DC
	.word	0x6801480B
	.word	0x46406842
	.word	0xFA16F7FE
	.word	0x21007833
	.word	0x382B1C18
	.word	0xD800281A
	.word	0x29002101
	.word	0x4641D00A
	.word	0x68016808
	.word	0x1C196C0A
	.word	0xFD8CF0A6
	.word	0xE0021C01
	.word	0x080F0A0C
	.word	0x29002100
	.word	0x6948D006
	.word	0x68023088
	.word	0x213C1C08
	.word	0xFD7EF0A6
	.word	0x426D2504
.L0802C5D4:
	mov	r2, r8
	ldr	r4, [r2, #0x14]
	mov	r0, r8
	bl	func_080258A4
	adds	r2, r0, #0
	ldr	r3, [r4, #0x64]
	mov	r0, r8
	adds	r1, r5, #0
	bl	sub_080D30D0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802C074, .-func_0802C074

@ ============================================================
@ func_0802C5F4   stan 0x0802C860   ours 0x0802C5F4 (rom 0x02C5F4)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802C5F4
	.type func_0802C5F4, %function
func_0802C5F4:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0xa
	strb	r0, [r1]
	adds	r1, #1
	movs	r0, #0x14
	strb	r0, [r1]
	adds	r0, r6, #0
	bl	func_0802A2A4
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802C638
.L0802C626:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802C67C
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802C626
.L0802C638:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802C63C:
	movs	r1, #0xbc
	bl	func_08008B74
	ldr	r4, [r6, #0x38]
	adds	r0, r4, #0
	adds	r0, #0x5c
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	sub_0800DB10
	cmp	r0, #0x4d
	bne	.L0802C680
	ldr	r4, [r6, #0x14]
	movs	r5, #2
	rsbs	r5, r5, #0
	adds	r0, r6, #0
	bl	func_080258A4
	adds	r2, r0, #0
	ldr	r3, [r4, #0x64]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	sub_080D30D0
	b	.L0802C694
.L0802C67C:
	ldr	r0, [r4]
	b	.L0802C63C
.L0802C680:
	ldr	r4, [r6, #0x14]
	adds	r0, r6, #0
	bl	func_080258A4
	adds	r2, r0, #0
	ldr	r3, [r4, #0x64]
	adds	r0, r6, #0
	movs	r1, #0
	bl	sub_080D30D0
.L0802C694:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0802C5F4, .-func_0802C5F4

@ ============================================================
@ func_0802C69C   stan 0x0802C908   ours 0x0802C69C (rom 0x02C69C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802C69C
	.type func_0802C69C, %function
func_0802C69C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r3, r4, #0
	adds	r3, #0x41
	ldrb	r0, [r3]
	cmp	r0, #0
	beq	.L0802C712
	adds	r2, r4, #0
	adds	r2, #0x40
	ldrb	r1, [r2]
	subs	r0, #1
	cmp	r1, r0
	bge	.L0802C712
	adds	r1, r4, #0
	adds	r1, #0x42
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #0x14
	bne	.L0802C712
	movs	r0, #0
	strb	r0, [r1]
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #5
	bne	.L0802C712
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802C708
.L0802C6F2:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802C702
	ldr	r0, [r4]
	b	.L0802C70C
.L0802C702:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802C6F2
.L0802C708:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802C70C:
	movs	r1, #0xb8
	bl	func_08008B74
.L0802C712:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0802C69C, .-func_0802C69C

@ ============================================================
@ func_0802C718   stan 0x0802C984   ours 0x0802C718 (rom 0x02C718)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802C718
	.type func_0802C718, %function
func_0802C718:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r0, #0x40
	movs	r1, #0
	strb	r1, [r0]
	adds	r0, #2
	strb	r1, [r0]
	ldr	r0, [r6, #0x38]
	adds	r0, #0x5c
	bl	sub_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802C73E
	adds	r1, r6, #0
	adds	r1, #0x3f
	movs	r0, #0xf
	b	.L0802CB56
.L0802C73E:
	ldr	r4, [r6, #0x38]
	adds	r0, r4, #0
	adds	r0, #0x5c
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	sub_0800DB10
	cmp	r0, #0x50
	bls	.L0802C760
	b	.L0802CA1E
.L0802C760:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0802C770
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8B4
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8BC
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8C4
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8CC
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C8D4
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9CE
	.word	0x0802C9D6
	.word	0x0802C9DE
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9E6
	.word	0x0802C9EE
	.word	0x0802C9F6
	.word	0x0802C9FE
	.word	0x0802CA06
	.word	0x0802CA0E
	.word	0x0802CA16
	.word	0x0802CA16
	.word	0x0802CA16
	.word	0x0802CA16
	.word	0x0802CA16
	.word	0x0802CA16
	.word	0x313F1C31
	.word	0xE0B32000
	.word	0x313F1C31
	.word	0xE0AF2003
	.word	0x313F1C31
	.word	0xE0AB2001
	.word	0x313F1C31
	.word	0xE0A72004
	.word	0x5E35200A
	.word	0x5E74210E
	.word	0x30201C30
	.word	0x1C017800
	.word	0xD0092801
	.word	0xDC022801
	.word	0xD0072800
	.word	0x2902E00B
	.word	0x2903D006
	.word	0xE006D006
	.word	0xE0043C10
	.word	0xE0023410
	.word	0xE0003D10
	.word	0x88B23510
	.word	0x68396837
	.word	0x6B4B4668
	.word	0xF0A61C39
	.word	0x4669FBDB
	.word	0x10E310ED
	.word	0x89089A00
	.word	0xD0102A00
	.word	0xD80E4285
	.word	0x428B8949
	.word	0x9901D80B
	.word	0x19404358
	.word	0xD0012900
	.word	0x78001808
	.word	0x18100080
	.word	0x6820E002
	.word	0x2000E030
	.word	0xD0312800
	.word	0x07806800
	.word	0xDA2D2800
	.word	0x313C1C31
	.word	0x7008201B
	.word	0x200F3103
	.word	0x69747008
	.word	0x426D2502
	.word	0xF7F81C30
	.word	0x1C02FF99
	.word	0x1C306E63
	.word	0xF0A61C29
	.word	0x6838FBA9
	.word	0x004921A6
	.word	0x68011840
	.word	0xF0A61C38
	.word	0x6804FB9D
	.word	0x42AC6845
	.word	0x6820D008
	.word	0xF99EF7DC
	.word	0x28000600
	.word	0x3404D0D1
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7DC2192
	.word	0xE0D1F8E1
	.word	0xF7E16BB0
	.word	0x2800FFB9
	.word	0x1C31D003
	.word	0x2002313F
	.word	0x1C31E02E
	.word	0x200F313F
	.word	0x1C31E0C3
	.word	0x2005313F
	.word	0x1C31E026
	.word	0x2006313F
	.word	0x1C31E022
	.word	0x2007313F
	.word	0x1C31E01E
	.word	0x2008313F
	.word	0x1C31E01A
	.word	0x2009313F
	.word	0x1C31E016
	.word	0x200A313F
	.word	0x1C31E012
	.word	0x200B313F
	.word	0x1C31E00E
	.word	0x200C313F
	.word	0x1C31E00A
	.word	0x200D313F
	.word	0x1C31E006
	.word	0x200E313F
	.byte	0x02
	.byte	0xE0
.L0802CA1E:
	adds	r1, r6, #0
	adds	r1, #0x3f
	movs	r0, #0xf
	strb	r0, [r1]
	ldr	r4, [r6, #0x38]
	adds	r0, r4, #0
	adds	r0, #0x5c
	bl	sub_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	sub_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0xd
	strb	r1, [r0]
	bl	sub_0800DB10
	cmp	r0, #0x2f
	bls	.L0802CA4A
	b	.L0802CB50
.L0802CA4A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0802CA58
	.word	0x0802CB18
	.word	0x0802CB20
	.word	0x0802CB28
	.word	0x0802CB30
	.word	0x0802CB38
	.word	0x0802CB40
	.word	0x0802CB40
	.word	0x0802CB48
	.word	0x0802CB18
	.word	0x0802CB20
	.word	0x0802CB28
	.word	0x0802CB30
	.word	0x0802CB38
	.word	0x0802CB40
	.word	0x0802CB40
	.word	0x0802CB48
	.word	0x0802CB18
	.word	0x0802CB20
	.word	0x0802CB28
	.word	0x0802CB30
	.word	0x0802CB38
	.word	0x0802CB40
	.word	0x0802CB40
	.word	0x0802CB48
	.word	0x0802CB18
	.word	0x0802CB20
	.word	0x0802CB28
	.word	0x0802CB30
	.word	0x0802CB38
	.word	0x0802CB40
	.word	0x0802CB40
	.word	0x0802CB48
	.word	0x0802CB18
	.word	0x0802CB20
	.word	0x0802CB28
	.word	0x0802CB30
	.word	0x0802CB38
	.word	0x0802CB40
	.word	0x0802CB40
	.word	0x0802CB48
	.word	0x0802CB18
	.word	0x0802CB20
	.word	0x0802CB28
	.word	0x0802CB30
	.word	0x0802CB38
	.word	0x0802CB40
	.word	0x0802CB40
	.word	0x0802CB48
	.word	0x31411C31
	.word	0xE01A2001
	.word	0x31411C31
	.word	0xE0162002
	.word	0x31411C31
	.word	0xE0122003
	.word	0x31411C31
	.word	0xE00E2004
	.word	0x31411C31
	.word	0xE00A2005
	.word	0x31411C31
	.word	0xE0062006
	.word	0x31411C31
	.word	0xE0022007
.L0802CB50:
	adds	r1, r6, #0
	adds	r1, #0x41
	movs	r0, #0
.L0802CB56:
	strb	r0, [r1]
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802C718, .-func_0802C718

@ ============================================================
@ func_0802CB60   stan 0x0802CDCC   ours 0x0802CB60 (rom 0x02CB60)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802CB60
	.type func_0802CB60, %function
func_0802CB60:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x80
	adds	r7, r0, #0
	adds	r1, r7, #0
	adds	r1, #0xb3
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0802CBB6
	subs	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802CBA8
	movs	r4, #0x2b
.L0802CB84:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L0802CBA0
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L0802CBA0:
	adds	r4, #1
	cmp	r4, #0x45
	bls	.L0802CB84
	b	.L0802CBC4
.L0802CBA8:
	adds	r1, r7, #0
	adds	r1, #0xb4
	ldrb	r0, [r1]
	cmp	r0, #0x59
	bhi	.L0802CBC4
	adds	r0, #1
	b	.L0802CBC2
.L0802CBB6:
	adds	r1, r7, #0
	adds	r1, #0xb4
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0802CBC4
	subs	r0, #1
.L0802CBC2:
	strb	r0, [r1]
.L0802CBC4:
	ldr	r0, [r7]
	str	r0, [sp, #0x54]
	ldrh	r1, [r7, #4]
	str	r1, [sp, #0x58]
	ldr	r0, [r7, #0x18]
	cmp	r0, #0
	bne	.L0802CBDA
	ldr	r1, [r7, #0x1c]
	cmp	r1, #0
	bne	.L0802CBDA
	b	.L0802CD7E
.L0802CBDA:
	adds	r0, r7, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	cmp	r0, #0x2c
	bne	.L0802CBE6
	b	.L0802CD7E
.L0802CBE6:
	cmp	r0, #0x35
	bne	.L0802CBEC
	b	.L0802CD7E
.L0802CBEC:
	ldr	r1, [r7, #0x14]
	add	r0, sp, #0xc
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0xc]
	ldr	r1, [sp, #0x10]
	str	r0, [sp, #0x14]
	str	r1, [sp, #0x18]
	add	r2, sp, #0x14
	mov	sb, r2
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r7, #0
	bl	sub_080D30C8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x5c]
	adds	r0, r7, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	str	r0, [sp, #0x60]
	adds	r0, r7, #0
	adds	r0, #0xb4
	ldrb	r0, [r0]
	str	r0, [sp, #0x64]
	movs	r4, #0x1a
	ldrsh	r3, [r7, r4]
	movs	r5, #0x1e
	ldrsh	r4, [r7, r5]
	mov	r6, sb
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	movs	r5, #2
	ldrsh	r2, [r6, r5]
	movs	r1, #4
	ldrsh	r5, [r6, r1]
	movs	r1, #6
	ldrsh	r6, [r6, r1]
	mov	r8, r6
	add	r1, sp, #0x1c
	adds	r0, r3, r0
	strh	r0, [r1]
	adds	r2, r4, r2
	strh	r2, [r1, #2]
	adds	r3, r3, r5
	strh	r3, [r1, #4]
	add	r4, r8
	strh	r4, [r1, #6]
	ldr	r0, [sp, #0x1c]
	ldr	r1, [sp, #0x20]
	str	r0, [sp, #0x24]
	str	r1, [sp, #0x28]
	add	r2, sp, #0x24
	mov	sl, r2
	adds	r0, r7, #0
	adds	r0, #0x3e
	ldrb	r0, [r0]
	cmp	r0, #2
	beq	.L0802CC7C
	movs	r3, #0x3c
	str	r3, [sp, #0x68]
	ldr	r4, [pc, #4]
	str	r4, [sp, #0x6c]
	b	.L0802CC84
	.word	0x06E80000
	.byte	0x0F
	.byte	0x08
.L0802CC7C:
	movs	r5, #0x15
	str	r5, [sp, #0x68]
	ldr	r6, [pc, #0x120]
	str	r6, [sp, #0x6c]
.L0802CC84:
	movs	r0, #0
	str	r0, [sp, #0x70]
	ldr	r1, [sp, #0x68]
	cmp	r0, r1
	bhs	.L0802CD7E
	add	r2, sp, #0x34
	mov	r8, r2
.L0802CC92:
	ldr	r3, [sp, #0x70]
	lsls	r0, r3, #2
	ldr	r4, [sp, #0x6c]
	adds	r0, r0, r4
	ldr	r0, [r0]
	str	r0, [sp, #0x74]
	ldr	r5, [sp, #0x54]
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	ldr	r1, [sp, #0x74]
	bl	sub_080D30CC
	adds	r3, r0, #0
	str	r3, [sp, #0x78]
	cmp	r3, #0
	beq	.L0802CD72
	ldrh	r0, [r3, #4]
	ldr	r6, [sp, #0x58]
	cmp	r0, r6
	bne	.L0802CD72
	ldr	r1, [r3, #0x14]
	add	r0, sp, #0x2c
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x2c]
	ldr	r1, [sp, #0x30]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	mov	r0, r8
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	mov	ip, r0
	mov	r2, sb
	movs	r3, #4
	ldrsh	r1, [r2, r3]
	subs	r1, r0, r1
	movs	r4, #0
	ldrsh	r0, [r2, r4]
	mov	r5, r8
	movs	r6, #4
	ldrsh	r4, [r5, r6]
	subs	r0, r0, r4
	ands	r1, r0
	movs	r2, #2
	ldrsh	r0, [r5, r2]
	str	r0, [sp, #0x7c]
	mov	r3, sb
	movs	r5, #6
	ldrsh	r0, [r3, r5]
	ldr	r6, [sp, #0x7c]
	subs	r0, r6, r0
	ands	r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	mov	r5, r8
	movs	r6, #6
	ldrsh	r3, [r5, r6]
	subs	r0, r0, r3
	ands	r1, r0
	lsrs	r2, r1, #0x1f
	cmp	r2, #0
	bne	.L0802CD72
	mov	r0, sl
	movs	r5, #4
	ldrsh	r1, [r0, r5]
	mov	r6, ip
	subs	r1, r6, r1
	movs	r5, #0
	ldrsh	r0, [r0, r5]
	subs	r0, r0, r4
	ands	r1, r0
	mov	r6, sl
	movs	r4, #6
	ldrsh	r0, [r6, r4]
	ldr	r5, [sp, #0x7c]
	subs	r0, r5, r0
	ands	r1, r0
	movs	r4, #2
	ldrsh	r0, [r6, r4]
	subs	r0, r0, r3
	ands	r1, r0
	cmp	r1, #0
	bge	.L0802CD72
	str	r2, [r7, #0x18]
	str	r2, [r7, #0x1c]
	ldr	r5, [sp, #0x5c]
	cmp	r5, #0
	beq	.L0802CD72
	movs	r1, #0
	ldr	r0, [sp, #0x74]
	subs	r0, #0x2b
	cmp	r0, #0x1a
	bhi	.L0802CD54
	movs	r1, #1
.L0802CD54:
	cmp	r1, #0
	beq	.L0802CD72
	ldr	r6, [sp, #0x78]
	ldr	r0, [r6, #0x14]
	adds	r0, #0x84
	ldr	r3, [r0]
	adds	r0, r6, #0
	ldr	r1, [sp, #0x60]
	ldr	r2, [sp, #0x64]
	bl	sub_080D30D0
	adds	r1, r7, #0
	adds	r1, #0xb3
	movs	r0, #8
	strb	r0, [r1]
.L0802CD72:
	ldr	r0, [sp, #0x70]
	adds	r0, #1
	str	r0, [sp, #0x70]
	ldr	r1, [sp, #0x68]
	cmp	r0, r1
	blo	.L0802CC92
.L0802CD7E:
	ldr	r0, [r7, #0x18]
	ldr	r1, [r7, #0x1c]
	cmp	r0, #0
	bne	.L0802CD8C
	cmp	r1, #0
	bne	.L0802CD8C
	b	.L0802CEDC
.L0802CD8C:
	ldr	r5, [r7, #8]
	ldr	r6, [r7, #0xc]
	adds	r0, r0, r5
	mov	r8, r0
	adds	r1, r1, r6
	mov	sb, r1
	cmp	r0, #0
	bge	.L0802CDA8
	movs	r2, #0
	mov	r8, r2
	b	.L0802CDBE
	.word	0x07D80000
	.byte	0x0F
	.byte	0x08
.L0802CDA8:
	ldr	r3, [sp, #0x54]
	ldr	r0, [r3]
	ldr	r2, [r0, #0x2c]
	adds	r0, r3, #0
	ldr	r1, [sp, #0x58]
	bl	sub_080D30CC
	lsls	r0, r0, #0x10
	cmp	r8, r0
	ble	.L0802CDBE
	mov	r8, r0
.L0802CDBE:
	mov	r4, sb
	cmp	r4, #0
	bge	.L0802CDC8
	movs	r0, #0
	b	.L0802CDDC
.L0802CDC8:
	ldr	r1, [sp, #0x54]
	ldr	r0, [r1]
	ldr	r2, [r0, #0x30]
	adds	r0, r1, #0
	ldr	r1, [sp, #0x58]
	bl	sub_080D30CC
	lsls	r0, r0, #0x10
	cmp	sb, r0
	ble	.L0802CDDE
.L0802CDDC:
	mov	sb, r0
.L0802CDDE:
	adds	r0, r7, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	subs	r0, #0x2c
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	cmp	r0, #1
	bls	.L0802CE6E
	ldr	r4, [sp, #0x54]
	ldr	r1, [r4]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	adds	r1, r4, #0
	ldr	r2, [sp, #0x58]
	bl	sub_080D30D0
	ldr	r1, [r7, #0x14]
	add	r0, sp, #0x3c
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	sub_080D30CC
	ldr	r0, [sp, #0x3c]
	ldr	r1, [sp, #0x40]
	str	r0, [sp, #0x44]
	str	r1, [sp, #0x48]
	add	r4, sp, #0x44
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_080ABAA8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802CE2C
	mov	r5, r8
	str	r5, [r7, #8]
	mov	r6, sb
	str	r6, [r7, #0xc]
	b	.L0802CEB6
.L0802CE2C:
	mov	r0, r8
	asrs	r1, r0, #0x10
	asrs	r0, r5, #0x10
	subs	r5, r1, r0
	mov	r2, sb
	asrs	r1, r2, #0x10
	asrs	r0, r6, #0x10
	subs	r6, r1, r0
	movs	r3, #0
	ldrsh	r0, [r4, r3]
	movs	r1, #2
	ldrsh	r2, [r4, r1]
	movs	r1, #4
	ldrsh	r3, [r4, r1]
	movs	r1, #6
	ldrsh	r4, [r4, r1]
	add	r1, sp, #0x4c
	adds	r0, r5, r0
	strh	r0, [r1]
	adds	r2, r6, r2
	strh	r2, [r1, #2]
	adds	r3, r5, r3
	strh	r3, [r1, #4]
	adds	r4, r6, r4
	strh	r4, [r1, #6]
	mov	r0, sp
	bl	func_080ABAA8
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802CE78
.L0802CE6E:
	mov	r2, r8
	str	r2, [r7, #8]
	mov	r3, sb
	str	r3, [r7, #0xc]
	b	.L0802CEB6
.L0802CE78:
	cmp	r5, #0
	ble	.L0802CE88
	adds	r0, r7, #0
	movs	r1, #3
	adds	r2, r5, #0
	bl	func_08025100
	b	.L0802CEB6
.L0802CE88:
	cmp	r5, #0
	bge	.L0802CE98
	rsbs	r2, r5, #0
	adds	r0, r7, #0
	movs	r1, #2
	bl	func_08025100
	b	.L0802CEB6
.L0802CE98:
	cmp	r6, #0
	ble	.L0802CEA8
	adds	r0, r7, #0
	movs	r1, #0
	adds	r2, r6, #0
	bl	func_08025100
	b	.L0802CEB6
.L0802CEA8:
	cmp	r6, #0
	bge	.L0802CEB6
	rsbs	r2, r6, #0
	adds	r0, r7, #0
	movs	r1, #1
	bl	func_08025100
.L0802CEB6:
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r7, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802CEDC
	ldr	r4, [sp, #0x54]
	ldr	r0, [r4]
	ldr	r2, [r0, #0x40]
	adds	r0, r4, #0
	movs	r1, #0x2c
	bl	sub_080D30CC
	ldr	r1, [r7, #8]
	str	r1, [r0, #8]
	ldr	r1, [r7, #0xc]
	str	r1, [r0, #0xc]
.L0802CEDC:
	add	sp, #0x80
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802CB60, .-func_0802CB60

@ ============================================================
@ func_0802CEEC   stan 0x0802D158   ours 0x0802CEEC (rom 0x02CEEC)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802CEEC
	.type func_0802CEEC, %function
func_0802CEEC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	movs	r6, #0xc9
	lsls	r6, r6, #1
	adds	r0, #0x7c
	ldr	r1, [pc, #0x14]
	strh	r1, [r0]
	subs	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0x39
	bls	.L0802CF06
	b	.L0802D324
.L0802CF06:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000FFFF
	.word	0x0802CF18
	.word	0x0802D000
	.word	0x0802D0DA
	.word	0x0802D074
	.word	0x0802D0DA
	.word	0x0802D0C4
	.word	0x0802D0DA
	.word	0x0802D1FA
	.word	0x0802D206
	.word	0x0802D316
	.word	0x0802D112
	.word	0x0802D2FA
	.word	0x0802D0F8
	.word	0x0802D0F8
	.word	0x0802D0F2
	.word	0x0802D0F8
	.word	0x0802D0FE
	.word	0x0802D102
	.word	0x0802D2E8
	.word	0x0802D2F4
	.word	0x0802D106
	.word	0x0802D10C
	.word	0x0802D2FA
	.word	0x0802D1EE
	.word	0x0802D1F4
	.word	0x0802D200
	.word	0x0802D160
	.word	0x0802D160
	.word	0x0802D132
	.word	0x0802D150
	.word	0x0802D150
	.word	0x0802D190
	.word	0x0802D1AA
	.word	0x0802D1C6
	.word	0x0802D2E8
	.word	0x0802D250
	.word	0x0802D26C
	.word	0x0802D284
	.word	0x0802D28A
	.word	0x0802D290
	.word	0x0802D294
	.word	0x0802D298
	.word	0x0802D29E
	.word	0x0802D2A4
	.word	0x0802D2A4
	.word	0x0802D2AA
	.word	0x0802D2C0
	.word	0x0802D2E4
	.word	0x0802D2FA
	.word	0x0802D2EE
	.word	0x0802D2E8
	.word	0x0802D2EE
	.word	0x0802D2F4
	.word	0x0802D2FA
	.word	0x0802D2FE
	.word	0x0802D2E8
	.word	0x0802D2E8
	.word	0x0802D2EE
	.word	0x0802D2EE
	.word	0x30546BA8
	.word	0xF8B4F7E2
	.word	0x28000600
	.word	0x1C28D111
	.word	0x7800303E
	.word	0xD1002801
	.word	0x2801E17A
	.word	0x2800DC03
	.word	0xE164D100
	.word	0x2802E17E
	.word	0xE17BD000
	.word	0x007626A7
	.word	0x1C28E178
	.word	0x7800303E
	.word	0xD0082801
	.word	0xDC032801
	.word	0xD1002800
	.word	0xE16DE08C
	.word	0xD0092802
	.word	0x1C28E16A
	.word	0x780030B3
	.word	0x00492199
	.word	0xD1092800
	.word	0xE0073194
	.word	0x30B31C28
	.word	0x21997800
	.word	0x28000049
	.word	0x312CD100
	.word	0xE1571C0E
	.word	0x30546BA8
	.word	0xF87AF7E2
	.word	0x28000600
	.word	0xE134D100
	.word	0x303F1C28
	.word	0x2B057803
	.word	0x2B00DC68
	.word	0x4A0BDB66
	.word	0x31401C29
	.word	0x1AC000D8
	.word	0x18407809
	.word	0x18800040
	.word	0x6BAC8806
	.word	0x305C1C20
	.word	0xFDA0F7E0
	.word	0x1C201C01
	.word	0xFA3CF7E1
	.word	0x70084669
	.word	0xE0904668
	.word	0x080F082C
	.word	0x30546BA8
	.word	0xF852F7E2
	.word	0x26C90600
	.word	0x28000076
	.word	0xE125D000
	.word	0x6BA8E109
	.word	0xF7E23054
	.word	0x0600F847
	.word	0x007626C9
	.word	0xD0002800
	.word	0x3E40E11A
	.word	0x269BE118
	.word	0xE1150076
	.word	0x007626CF
	.word	0x264EE112
	.word	0x2646E110
	.word	0x269FE10E
	.word	0xE10B0076
	.word	0x007626A1
	.word	0x1C28E108
	.word	0x88063044
	.word	0x1C206BAC
	.word	0xF7E0305C
	.word	0x1C01FD67
	.word	0xF7E11C20
	.word	0x1C01FA03
	.word	0x30014668
	.word	0x26F5E056
	.word	0x6BAC0076
	.word	0x305C1C20
	.word	0xFD58F7E0
	.word	0x1C201C01
	.word	0xF9F4F7E1
	.word	0x46681C01
	.word	0xE0473002
	.word	0x324E1C2A
	.word	0x314F1C29
	.word	0x780B7810
	.word	0xD1024298
	.word	0x007626C9
	.word	0x7808E0DE
	.word	0x1A407811
	.word	0x007626C1
	.word	0xD1002801
	.word	0x6BAC3604
	.word	0x305C1C20
	.word	0xFD38F7E0
	.word	0x1C201C01
	.word	0xF9D4F7E1
	.word	0x46681C01
	.word	0xE0273003
	.word	0x6BAC2676
	.word	0x305C1C20
	.word	0xFD2AF7E0
	.word	0x1C201C01
	.word	0xF9C6F7E1
	.word	0xA8011C01
	.word	0x266EE01A
	.word	0x1C206BAC
	.word	0xF7E0305C
	.word	0x1C01FD1D
	.word	0xF7E11C20
	.word	0x1C01F9B9
	.word	0x30054668
	.word	0x2672E00C
	.word	0x1C206BAC
	.word	0xF7E0305C
	.word	0x1C01FD0F
	.word	0xF7E11C20
	.word	0x1C01F9AB
	.word	0x30064668
	.word	0xF7E07001
	.word	0x1C29FCAD
	.word	0x8008317C
	.word	0x26FDE09A
	.word	0xE0970076
	.word	0x007626CB
	.word	0x2689E094
	.word	0xE0910076
	.word	0x0076268B
	.word	0x6828E08E
	.word	0x6C0A6801
	.word	0xF0A5212C
	.word	0x1C02FF5D
	.word	0x303E1C28
	.word	0x28017800
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE07DD003
	.word	0xD00B2802
	.word	0x26EAE07A
	.word	0xE04E4900
	.word	0x0000077A
	.word	0x490126EE
	.word	0x0000E049
	.word	0x0000077E
	.word	0x490126E6
	.word	0x0000E043
	.word	0x00000782
	.word	0x007626AD
	.word	0x68016828
	.word	0x212C6C0A
	.word	0xFF36F0A5
	.word	0x49011C02
	.word	0x0000E035
	.word	0x0000077A
	.word	0x6828269A
	.word	0x6C0A6801
	.word	0xF0A5212C
	.word	0x1C02FF29
	.word	0xE0284900
	.word	0x0000077A
	.word	0x00762683
	.word	0x2681E04C
	.word	0xE0490076
	.word	0xE04726FE
	.word	0xE04526FA
	.word	0x00762691
	.word	0x268FE042
	.word	0xE03F0076
	.word	0x0076268D
	.word	0x6BA8E03C
	.word	0xF7E13054
	.word	0x0600FF5F
	.word	0x007626A5
	.word	0xD0332800
	.word	0xE0313E40
	.word	0x682826E2
	.word	0x6C0A6801
	.word	0xF0A5212C
	.word	0x1C02FEFF
	.word	0x8C504903
	.word	0xD0254288
	.word	0xF0041C10
	.word	0xE021FE33
	.word	0x00000792
	.word	0xE01D263E
	.word	0x007626A3
	.word	0x26A9E01A
	.word	0xE0170076
	.word	0x0076269D
	.word	0x2642E014
	.word	0x6BA8E012
	.word	0xF7E13054
	.word	0x0600FF35
	.word	0x007626E3
	.word	0xD1092800
	.word	0x007626AB
	.word	0x1C28E006
	.word	0x7800303D
	.word	0x280026F6
	.word	0x26F2D000
.L0802D324:
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0802CEEC, .-func_0802CEEC

@ ============================================================
@ func_0802D330   stan 0x0802D59C   ours 0x0802D330 (rom 0x02D330)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802D330
	.type func_0802D330, %function
func_0802D330:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x20
	adds	r6, r0, #0
	movs	r2, #0
	str	r2, [sp, #0x1c]
	mov	r8, r2
	cmp	r1, #0
	beq	.L0802D350
	ldrh	r0, [r1]
	str	r0, [sp, #0x1c]
	ldrh	r1, [r1, #4]
	mov	r8, r1
.L0802D350:
	adds	r0, r6, #0
	adds	r0, #0x3e
	strb	r2, [r0]
	adds	r1, r6, #0
	adds	r1, #0xc3
	ldrb	r2, [r1]
	adds	r7, r0, #0
	mov	sl, r1
	movs	r0, #0x20
	adds	r0, r0, r6
	mov	sb, r0
	cmp	r2, #0
	beq	.L0802D36C
	b	.L0802D4B0
.L0802D36C:
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802D378
	b	.L0802D4B0
.L0802D378:
	mov	r0, sp
	adds	r1, r6, #0
	bl	sub_0801FC28
	mov	r2, sb
	ldrb	r0, [r2]
	cmp	r0, #1
	beq	.L0802D39C
	cmp	r0, #1
	bgt	.L0802D392
	cmp	r0, #0
	beq	.L0802D3C0
	b	.L0802D422
.L0802D392:
	cmp	r0, #2
	beq	.L0802D404
	cmp	r0, #3
	beq	.L0802D40E
	b	.L0802D422
.L0802D39C:
	mov	r3, sp
	mov	r0, sp
	ldrb	r4, [r0, #3]
	lsrs	r2, r4, #2
	ldrh	r1, [r0, #4]
	ldr	r5, [pc, #0x10]
	ands	r1, r5
	lsls	r1, r1, #6
	orrs	r1, r2
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #8]
	adds	r1, r1, r0
	b	.L0802D3DA
	.word	0x03FF0000
	.word	0x00000000
	.byte	0xF0
	.byte	0xFF
.L0802D3C0:
	mov	r3, sp
	mov	r0, sp
	ldrb	r4, [r0, #3]
	lsrs	r2, r4, #2
	ldrh	r1, [r0, #4]
	ldr	r5, [pc, #0x30]
	ands	r1, r5
	lsls	r1, r1, #6
	orrs	r1, r2
	lsls	r1, r1, #0x10
	movs	r2, #0x80
	lsls	r2, r2, #0xd
	adds	r1, r1, r2
.L0802D3DA:
	lsrs	r2, r1, #0x10
	movs	r0, #0x3f
	ands	r2, r0
	lsls	r2, r2, #2
	movs	r0, #3
	ands	r0, r4
	orrs	r0, r2
	strb	r0, [r3, #3]
	lsrs	r1, r1, #0x16
	ands	r1, r5
	ldrh	r2, [r3, #4]
	ldr	r0, [pc, #0xc]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3, #4]
	b	.L0802D422
	.word	0x03FF0000
	.word	0xFC000000
	.byte	0xFF
	.byte	0xFF
.L0802D404:
	ldr	r0, [sp]
	lsls	r1, r0, #6
	asrs	r1, r1, #0x10
	subs	r1, #0x10
	b	.L0802D416
.L0802D40E:
	ldr	r0, [sp]
	lsls	r1, r0, #6
	asrs	r1, r1, #0x10
	adds	r1, #0x10
.L0802D416:
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #6
	ldr	r2, [pc, #0x58]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp]
.L0802D422:
	ldrh	r2, [r6, #4]
	ldr	r1, [r6]
	add	r4, sp, #8
	ldr	r3, [r1]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x34]
	bl	sub_080D30D0
	ldr	r0, [sp]
	lsls	r0, r0, #6
	asrs	r5, r0, #0x13
	mov	r0, sp
	ldrb	r2, [r0, #3]
	lsrs	r2, r2, #2
	ldrh	r0, [r0, #4]
	ldr	r1, [pc, #0x34]
	ands	r0, r1
	lsls	r0, r0, #6
	orrs	r0, r2
	lsls	r0, r0, #0x10
	asrs	r3, r0, #0x13
	ldr	r2, [sp, #8]
	ldrh	r0, [r4, #8]
	cmp	r2, #0
	beq	.L0802D47C
	cmp	r5, r0
	bhi	.L0802D47C
	ldrh	r1, [r4, #0xa]
	cmp	r3, r1
	bhi	.L0802D47C
	ldr	r1, [r4, #4]
	muls	r0, r3, r0
	adds	r0, r0, r5
	cmp	r1, #0
	beq	.L0802D46C
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L0802D46C:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	adds	r2, r0, #0
	b	.L0802D47E
	.word	0xFC0003FF
	.word	0x000003FF
.L0802D47C:
	movs	r2, #0
.L0802D47E:
	cmp	r2, #0
	beq	.L0802D4B0
	ldrh	r1, [r2, #2]
	ldr	r0, [pc, #0x24]
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802D4B0
	ldr	r0, [r6]
	ldr	r3, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r3, r3, r1
	ldr	r2, [r2]
	lsrs	r2, r2, #0x11
	add	r1, sp, #0x14
	movs	r4, #0
	str	r2, [sp, #0x14]
	str	r4, [r1, #4]
	ldr	r3, [r3]
	movs	r2, #0
	bl	sub_080D30D0
	b	.L0802D5C6
	.word	0x0000FFFE
.L0802D4B0:
	movs	r3, #0
	movs	r5, #0
	mov	r2, sb
	ldrb	r4, [r2]
	mov	r1, sl
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0802D4CA
	movs	r0, #3
	mov	r2, r8
	ands	r2, r0
	cmp	r2, #0
	beq	.L0802D4D4
.L0802D4CA:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x23
	strb	r0, [r1]
	b	.L0802D58C
.L0802D4D4:
	ldr	r1, [sp, #0x1c]
	lsls	r2, r1, #0x19
	lsrs	r2, r2, #0x1f
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1f
	orrs	r2, r0
	lsls	r0, r1, #0x1a
	lsrs	r0, r0, #0x1f
	orrs	r0, r2
	lsls	r2, r1, #0x1b
	lsrs	r2, r2, #0x1f
	orrs	r2, r0
	lsls	r1, r1, #0x17
	lsrs	r1, r1, #0x1f
	orrs	r1, r2
	cmp	r1, #0
	beq	.L0802D58C
	add	r1, sp, #0x1c
	ldrb	r2, [r1]
	movs	r0, #0x20
	ands	r0, r2
	cmp	r0, #0
	beq	.L0802D506
	movs	r4, #2
	b	.L0802D528
.L0802D506:
	movs	r0, #0x10
	ands	r0, r2
	cmp	r0, #0
	beq	.L0802D512
	movs	r4, #3
	b	.L0802D528
.L0802D512:
	movs	r0, #0x40
	ands	r0, r2
	cmp	r0, #0
	beq	.L0802D51E
	movs	r4, #1
	b	.L0802D528
.L0802D51E:
	movs	r0, #0x80
	ands	r0, r2
	cmp	r0, #0
	beq	.L0802D528
	movs	r4, #0
.L0802D528:
	cmp	r4, #1
	beq	.L0802D548
	cmp	r4, #1
	bgt	.L0802D536
	cmp	r4, #0
	beq	.L0802D54C
	b	.L0802D54E
.L0802D536:
	cmp	r4, #2
	beq	.L0802D540
	cmp	r4, #3
	beq	.L0802D544
	b	.L0802D54E
.L0802D540:
	movs	r3, #0xfe
	b	.L0802D54E
.L0802D544:
	movs	r3, #2
	b	.L0802D54E
.L0802D548:
	movs	r5, #0xfe
	b	.L0802D54E
.L0802D54C:
	movs	r5, #2
.L0802D54E:
	ldr	r0, [r6, #0x34]
	ldr	r2, [pc, #0x18]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L0802D570
	ldrb	r1, [r1, #1]
	movs	r2, #1
	adds	r0, r2, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802D58A
	b	.L0802D57C
	.word	0x22100000
	.byte	0x00
	.byte	0x00
.L0802D570:
	ldrb	r1, [r1, #1]
	movs	r2, #1
	adds	r0, r2, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802D58A
.L0802D57C:
	movs	r0, #2
	strb	r0, [r7]
	lsls	r0, r3, #0x19
	lsrs	r3, r0, #0x18
	lsls	r0, r5, #0x19
	lsrs	r5, r0, #0x18
	b	.L0802D58C
.L0802D58A:
	strb	r2, [r7]
.L0802D58C:
	lsls	r0, r3, #0x18
	asrs	r0, r0, #8
	str	r0, [r6, #0x18]
	lsls	r0, r5, #0x18
	asrs	r0, r0, #8
	str	r0, [r6, #0x1c]
	mov	r1, sb
	ldrb	r0, [r1]
	cmp	r0, r4
	beq	.L0802D5A8
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_08031F2C
.L0802D5A8:
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2c
	bl	sub_080D30CC
	adds	r1, r0, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r4
	beq	.L0802D5C6
	adds	r0, r1, #0
	adds	r1, r4, #0
	bl	sub_08031F2C
.L0802D5C6:
	add	sp, #0x20
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802D330, .-func_0802D330

@ ============================================================
@ func_0802D5D8   stan 0x0802D844   ours 0x0802D5D8 (rom 0x02D5D8)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802D5D8
	.type func_0802D5D8, %function
func_0802D5D8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	movs	r5, #0
	cmp	r1, #0
	beq	.L0802D5E4
	ldrh	r5, [r1, #4]
.L0802D5E4:
	adds	r0, r4, #0
	adds	r0, #0xc3
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0802D5F6
	ldr	r0, [pc, #0x30]
	ands	r0, r5
	cmp	r0, #0
	beq	.L0802D676
.L0802D5F6:
	adds	r0, r4, #0
	bl	sub_0803215C
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r0, #0x18
	strb	r0, [r1]
	movs	r0, #0x20
	ands	r0, r5
	cmp	r0, #0
	beq	.L0802D624
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #2
	beq	.L0802D676
	adds	r0, r4, #0
	movs	r1, #2
	bl	sub_08031F2C
	b	.L0802D676
	.word	0x000003F3
.L0802D624:
	movs	r0, #0x10
	ands	r0, r5
	cmp	r0, #0
	beq	.L0802D640
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #3
	beq	.L0802D676
	adds	r0, r4, #0
	movs	r1, #3
	bl	sub_08031F2C
	b	.L0802D676
.L0802D640:
	movs	r0, #0x40
	ands	r0, r5
	cmp	r0, #0
	beq	.L0802D65C
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L0802D676
	adds	r0, r4, #0
	movs	r1, #1
	bl	sub_08031F2C
	b	.L0802D676
.L0802D65C:
	movs	r0, #0x80
	ands	r5, r0
	cmp	r5, #0
	beq	.L0802D676
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802D676
	adds	r0, r4, #0
	movs	r1, #0
	bl	sub_08031F2C
.L0802D676:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0802D5D8, .-func_0802D5D8

@ ============================================================
@ func_0802D67C   stan 0x0802D8E8   ours 0x0802D67C (rom 0x02D67C)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802D67C
	.type func_0802D67C, %function
func_0802D67C:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	movs	r3, #0
	str	r3, [sp, #8]
	movs	r4, #0
	cmp	r1, #0
	beq	.L0802D694
	ldrh	r3, [r1]
	ldrh	r0, [r1, #4]
	str	r0, [sp, #8]
	ldrh	r4, [r1, #8]
.L0802D694:
	adds	r0, r5, #0
	adds	r0, #0xc3
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802D6A8
	adds	r1, r5, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	b	.L0802D738
.L0802D6A8:
	lsls	r0, r3, #0x1e
	lsrs	r2, r0, #0x1f
	lsls	r0, r3, #0x16
	lsrs	r0, r0, #0x1f
	orrs	r2, r0
	cmp	r2, #0
	beq	.L0802D732
	lsls	r1, r4, #0x19
	lsrs	r1, r1, #0x1f
	lsls	r0, r4, #0x1a
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	beq	.L0802D6CE
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_080257D4
	b	.L0802D738
.L0802D6CE:
	lsls	r2, r4, #0x18
	lsrs	r2, r2, #0x1f
	lsls	r0, r4, #0x1b
	lsrs	r0, r0, #0x1f
	orrs	r2, r0
	ldr	r1, [sp, #8]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1f
	orrs	r0, r2
	lsls	r1, r1, #0x16
	lsrs	r4, r1, #0x1f
	orrs	r4, r0
	cmp	r4, #0
	beq	.L0802D6F4
	adds	r0, r5, #0
	movs	r1, #0
	bl	func_080257D4
	b	.L0802D738
.L0802D6F4:
	add	r1, sp, #8
	ldrb	r0, [r1]
	movs	r3, #1
	adds	r2, r3, #0
	ands	r2, r0
	cmp	r2, #0
	beq	.L0802D728
	ldr	r0, [r5]
	ldr	r2, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r2, r2, r1
	ldr	r1, [pc, #0x14]
	str	r1, [sp]
	str	r4, [sp, #4]
	ldr	r3, [r2]
	mov	r1, sp
	movs	r2, #0
	bl	sub_080D30D0
	adds	r0, r5, #0
	adds	r0, #0x3c
	strb	r4, [r0]
	b	.L0802D738
	.word	0x000003CE
.L0802D728:
	ldrb	r1, [r1, #1]
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802D738
.L0802D732:
	adds	r0, r5, #0
	adds	r0, #0x3c
	strb	r2, [r0]
.L0802D738:
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0802D67C, .-func_0802D67C

@ ============================================================
@ func_0802D740   stan 0x0802D9AC   ours 0x0802D740 (rom 0x02D740)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802D740
	.type func_0802D740, %function
func_0802D740:
	push	{r4, r5, r6, lr}
	sub	sp, #0x1c
	adds	r6, r0, #0
	movs	r2, #0
	str	r2, [sp, #0x14]
	str	r2, [sp, #0x18]
	movs	r3, #0
	cmp	r1, #0
	beq	.L0802D75C
	ldrh	r0, [r1]
	str	r0, [sp, #0x14]
	ldrh	r0, [r1, #4]
	str	r0, [sp, #0x18]
	ldrh	r3, [r1, #8]
.L0802D75C:
	adds	r0, r6, #0
	adds	r0, #0xc3
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802D76E
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r2, [r0]
	b	.L0802D97A
.L0802D76E:
	ldr	r0, [sp, #0x14]
	lsls	r1, r0, #0x1f
	lsrs	r1, r1, #0x1f
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	bne	.L0802D780
	b	.L0802D974
.L0802D780:
	lsls	r1, r3, #0x19
	lsrs	r1, r1, #0x1f
	lsls	r0, r3, #0x1a
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	beq	.L0802D7B0
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802D7A6
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_08025564
	b	.L0802D97A
.L0802D7A6:
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_080255CC
	b	.L0802D97A
.L0802D7B0:
	lsls	r2, r3, #0x18
	lsrs	r2, r2, #0x1f
	lsls	r0, r3, #0x1b
	lsrs	r0, r0, #0x1f
	orrs	r2, r0
	ldr	r1, [sp, #0x18]
	lsls	r0, r1, #0x1f
	lsrs	r0, r0, #0x1f
	orrs	r0, r2
	lsls	r1, r1, #0x16
	lsrs	r4, r1, #0x1f
	orrs	r4, r0
	cmp	r4, #0
	beq	.L0802D7EE
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802D7E4
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_08025564
	b	.L0802D97A
.L0802D7E4:
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_080255CC
	b	.L0802D97A
.L0802D7EE:
	add	r2, sp, #0x18
	ldrb	r1, [r2]
	movs	r5, #2
	adds	r0, r5, #0
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r3, r0, #0x18
	cmp	r3, #0
	bne	.L0802D802
	b	.L0802D962
.L0802D802:
	add	r3, sp, #0x14
	ldrh	r2, [r3]
	ldr	r1, [pc, #0x18]
	adds	r0, r1, #0
	ands	r0, r2
	cmp	r0, r1
	bne	.L0802D828
	ldr	r0, [r6]
	ldr	r3, [r0]
	subs	r1, #0xc1
	adds	r3, r3, r1
	add	r1, sp, #4
	ldr	r2, [pc, #8]
	str	r2, [sp, #4]
	b	.L0802D842
	.word	0x00000201
	.word	0x000003CE
.L0802D828:
	ldrb	r1, [r3]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802D85C
	ldr	r0, [r6]
	ldr	r3, [r0]
	movs	r2, #0xa0
	lsls	r2, r2, #1
	adds	r3, r3, r2
	add	r1, sp, #0xc
	ldr	r2, [pc, #0x14]
	str	r2, [sp, #0xc]
.L0802D842:
	str	r4, [r1, #4]
	ldr	r3, [r3]
	movs	r2, #0
	bl	sub_080D30D0
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r4, [r0]
	b	.L0802D97A
	.word	0x000003CE
.L0802D858:
	ldr	r0, [r4]
	b	.L0802D8F6
.L0802D85C:
	ldrb	r1, [r3, #1]
	adds	r0, r5, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802D868
	b	.L0802D97A
.L0802D868:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802D958
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802D94E
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F1E4
	cmp	r0, #0
	bne	.L0802D94E
	ldr	r1, [r6, #0x38]
	adds	r1, #0x54
	mov	r0, sp
	bl	sub_0800F1EC
	ldr	r5, [r6, #0x14]
	mov	r0, sp
	bl	sub_0800DCE8
	adds	r4, r0, #0
	mov	r0, sp
	bl	sub_0800DD1C
	adds	r2, r0, #0
	ldr	r3, [r5, #0x64]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_080D30D0
	mov	r0, sp
	bl	sub_0800DD8C
	cmp	r0, #0
	bne	.L0802D902
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0xf
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802D8F2
.L0802D8E0:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802D858
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802D8E0
.L0802D8F2:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802D8F6:
	movs	r1, #0x65
	bl	func_08008B74
	b	.L0802D93E
.L0802D8FE:
	ldr	r0, [r4]
	b	.L0802D938
.L0802D902:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x10
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802D934
.L0802D922:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802D8FE
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802D922
.L0802D934:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802D938:
	movs	r1, #0x66
	bl	func_08008B74
.L0802D93E:
	adds	r0, r6, #0
	bl	func_0802A56C
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	b	.L0802D97A
.L0802D94E:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	b	.L0802D97A
.L0802D958:
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_080257D4
	b	.L0802D97A
.L0802D962:
	ldrb	r1, [r2, #1]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802D97A
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r3, [r0]
	b	.L0802D97A
.L0802D974:
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r1, [r0]
.L0802D97A:
	add	sp, #0x1c
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0802D740, .-func_0802D740

@ ============================================================
@ func_0802D984   stan 0x0802DBF0   ours 0x0802D984 (rom 0x02D984)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802D984
	.type func_0802D984, %function
func_0802D984:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	movs	r2, #0
	str	r2, [sp, #4]
	str	r2, [sp, #8]
	cmp	r1, #0
	beq	.L0802D99C
	ldrh	r0, [r1]
	str	r0, [sp, #4]
	ldrh	r0, [r1, #4]
	str	r0, [sp, #8]
.L0802D99C:
	adds	r0, r6, #0
	adds	r0, #0xc3
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802D9A8
	b	.L0802DBBA
.L0802D9A8:
	add	r0, sp, #4
	ldrb	r1, [r0, #1]
	movs	r5, #2
	adds	r0, r5, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802D9B8
	b	.L0802DBC6
.L0802D9B8:
	ldr	r2, [sp, #8]
	lsls	r1, r2, #0x19
	lsrs	r1, r1, #0x1f
	lsls	r0, r2, #0x1a
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	beq	.L0802DA18
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
	cmp	r1, #0
	bne	.L0802D9DA
	b	.L0802DC1A
.L0802D9DA:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x16
	strb	r0, [r1]
	adds	r1, #0x3d
	movs	r0, #1
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	bne	.L0802DA02
	b	.L0802DC0E
.L0802DA02:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802DA10
	b	.L0802DBC2
.L0802DA10:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DA02
	b	.L0802DC0E
.L0802DA18:
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x1f
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	beq	.L0802DA76
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
	cmp	r1, #0
	bne	.L0802DA38
	b	.L0802DC1A
.L0802DA38:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x16
	strb	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x79
	strb	r5, [r0]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	bne	.L0802DA60
	b	.L0802DC0E
.L0802DA60:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802DA6E
	b	.L0802DBC2
.L0802DA6E:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DA60
	b	.L0802DC0E
.L0802DA76:
	add	r3, sp, #8
	ldrb	r1, [r3]
	movs	r4, #1
	adds	r0, r4, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DAA6
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DA9C
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_080255CC
	b	.L0802DC20
.L0802DA9C:
	adds	r0, r6, #0
	movs	r1, #1
	bl	func_08025564
	b	.L0802DC20
.L0802DAA6:
	adds	r0, r5, #0
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	beq	.L0802DBB0
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DACE
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_080257D4
	b	.L0802DC20
.L0802DACA:
	ldr	r0, [r4]
	b	.L0802DB4E
.L0802DACE:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802DBA6
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F1E4
	cmp	r0, #0
	bne	.L0802DBA6
	ldr	r1, [r6, #0x38]
	adds	r1, #0x54
	mov	r0, sp
	bl	sub_0800F1EC
	ldr	r5, [r6, #0x14]
	mov	r0, sp
	bl	sub_0800DCE8
	adds	r4, r0, #0
	mov	r0, sp
	bl	sub_0800DD1C
	adds	r2, r0, #0
	ldr	r3, [r5, #0x64]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_080D30D0
	mov	r0, sp
	bl	sub_0800DD8C
	cmp	r0, #0
	bne	.L0802DB5A
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0xf
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802DB4A
.L0802DB38:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DACA
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DB38
.L0802DB4A:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802DB4E:
	movs	r1, #0x65
	bl	func_08008B74
	b	.L0802DB96
.L0802DB56:
	ldr	r0, [r4]
	b	.L0802DB90
.L0802DB5A:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x10
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802DB8C
.L0802DB7A:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DB56
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DB7A
.L0802DB8C:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802DB90:
	movs	r1, #0x66
	bl	func_08008B74
.L0802DB96:
	adds	r0, r6, #0
	bl	func_0802A56C
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	b	.L0802DC20
.L0802DBA6:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	b	.L0802DC20
.L0802DBB0:
	ldrb	r1, [r3, #1]
	adds	r0, r4, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DC20
.L0802DBBA:
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r2, [r0]
	b	.L0802DC20
.L0802DBC2:
	ldr	r0, [r4]
	b	.L0802DC12
.L0802DBC6:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r1, r0, #0x18
	cmp	r1, #0
	beq	.L0802DC1A
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x16
	strb	r0, [r1]
	adds	r1, #0x3d
	movs	r0, #3
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802DC0E
.L0802DBFC:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DBC2
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DBFC
.L0802DC0E:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802DC12:
	movs	r1, #0x67
	bl	func_08008B74
	b	.L0802DC20
.L0802DC1A:
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r1, [r0]
.L0802DC20:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0802D984, .-func_0802D984

@ ============================================================
@ func_0802DC28   stan 0x0802DE94   ours 0x0802DC28 (rom 0x02DC28)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802DC28
	.type func_0802DC28, %function
func_0802DC28:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	movs	r2, #0
	str	r2, [sp, #4]
	cmp	r1, #0
	beq	.L0802DC3C
	ldrh	r2, [r1]
	ldrh	r0, [r1, #4]
	str	r0, [sp, #4]
.L0802DC3C:
	adds	r0, r6, #0
	adds	r0, #0xc3
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0802DC48
	b	.L0802DE42
.L0802DC48:
	movs	r5, #2
	ands	r2, r5
	lsls	r0, r2, #0x18
	lsrs	r4, r0, #0x18
	cmp	r4, #0
	bne	.L0802DC56
	b	.L0802DE4C
.L0802DC56:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DC6A
	adds	r0, r6, #0
	bl	func_0802C69C
.L0802DC6A:
	ldr	r2, [sp, #4]
	lsls	r1, r2, #0x19
	lsrs	r1, r1, #0x1f
	lsls	r0, r2, #0x18
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	lsls	r0, r2, #0x1a
	lsrs	r0, r0, #0x1f
	orrs	r0, r1
	lsls	r2, r2, #0x1b
	lsrs	r2, r2, #0x1f
	orrs	r2, r0
	cmp	r2, #0
	beq	.L0802DD04
	add	r0, sp, #4
	ldrb	r1, [r0]
	movs	r0, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DCA8
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #2
	bne	.L0802DC9E
	b	.L0802DE86
.L0802DC9E:
	adds	r0, r6, #0
	movs	r1, #2
	bl	sub_08031F2C
	b	.L0802DE86
.L0802DCA8:
	movs	r0, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DCC6
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #3
	bne	.L0802DCBC
	b	.L0802DE86
.L0802DCBC:
	adds	r0, r6, #0
	movs	r1, #3
	bl	sub_08031F2C
	b	.L0802DE86
.L0802DCC6:
	movs	r0, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DCE4
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #1
	bne	.L0802DCDA
	b	.L0802DE86
.L0802DCDA:
	adds	r0, r6, #0
	movs	r1, #1
	bl	sub_08031F2C
	b	.L0802DE86
.L0802DCE4:
	movs	r0, #0x80
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802DCEE
	b	.L0802DE86
.L0802DCEE:
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0802DCFA
	b	.L0802DE86
.L0802DCFA:
	adds	r0, r6, #0
	movs	r1, #0
	bl	sub_08031F2C
	b	.L0802DE86
.L0802DD04:
	add	r1, sp, #4
	ldrb	r3, [r1, #1]
	movs	r0, #1
	adds	r4, r0, #0
	ands	r4, r3
	cmp	r4, #0
	beq	.L0802DD1A
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r2, [r0]
	b	.L0802DE86
.L0802DD1A:
	ldrb	r1, [r1]
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DD44
	ldr	r0, [r6]
	ldr	r3, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r3, r3, r1
	add	r1, sp, #8
	ldr	r2, [pc, #0x10]
	str	r2, [sp, #8]
	str	r4, [r1, #4]
	ldr	r3, [r3]
	movs	r2, #0
	bl	sub_080D30D0
	b	.L0802DE6C
	.word	0x03CE0000
	.byte	0x00
	.byte	0x00
.L0802DD44:
	adds	r0, r5, #0
	ands	r0, r3
	cmp	r0, #0
	bne	.L0802DD4E
	b	.L0802DE86
.L0802DD4E:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DD6A
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_080257D4
	b	.L0802DE86
.L0802DD66:
	ldr	r0, [r4]
	b	.L0802DDEA
.L0802DD6A:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802DE42
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F1E4
	cmp	r0, #0
	bne	.L0802DE42
	ldr	r1, [r6, #0x38]
	adds	r1, #0x54
	mov	r0, sp
	bl	sub_0800F1EC
	ldr	r5, [r6, #0x14]
	mov	r0, sp
	bl	sub_0800DCE8
	adds	r4, r0, #0
	mov	r0, sp
	bl	sub_0800DD1C
	adds	r2, r0, #0
	ldr	r3, [r5, #0x64]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	sub_080D30D0
	mov	r0, sp
	bl	sub_0800DD8C
	cmp	r0, #0
	bne	.L0802DDF6
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0xf
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802DDE6
.L0802DDD4:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DD66
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DDD4
.L0802DDE6:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802DDEA:
	movs	r1, #0x65
	bl	func_08008B74
	b	.L0802DE32
.L0802DDF2:
	ldr	r0, [r4]
	b	.L0802DE2C
.L0802DDF6:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0x10
	strb	r0, [r1]
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802DE28
.L0802DE16:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802DDF2
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802DE16
.L0802DE28:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802DE2C:
	movs	r1, #0x66
	bl	func_08008B74
.L0802DE32:
	adds	r0, r6, #0
	bl	func_0802A56C
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	b	.L0802DE86
.L0802DE42:
	adds	r1, r6, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	b	.L0802DE86
.L0802DE4C:
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802DE62
	adds	r0, r6, #0
	bl	func_08025634
	b	.L0802DE86
.L0802DE62:
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r0, [r0]
	cmp	r0, #0xf
	bne	.L0802DE74
.L0802DE6C:
	adds	r0, r6, #0
	adds	r0, #0x3c
	strb	r4, [r0]
	b	.L0802DE86
.L0802DE74:
	cmp	r0, #0xe
	bne	.L0802DE80
	adds	r0, r6, #0
	bl	func_0802C5F4
	b	.L0802DE86
.L0802DE80:
	adds	r0, r6, #0
	bl	func_0802C074
.L0802DE86:
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0802DC28, .-func_0802DC28

@ ============================================================
@ func_0802DE90   stan 0x0802E0FC   ours 0x0802DE90 (rom 0x02DE90)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802DE90
	.type func_0802DE90, %function
func_0802DE90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x84
	adds	r7, r0, #0
	movs	r2, #0
	str	r2, [sp, #0x28]
	cmp	r1, #0
	beq	.L0802DEAC
	ldrh	r2, [r1]
	ldrh	r0, [r1, #4]
	str	r0, [sp, #0x28]
.L0802DEAC:
	adds	r0, r7, #0
	adds	r0, #0xc3
	ldrb	r4, [r0]
	cmp	r4, #0
	beq	.L0802DEC2
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r0, #0
	strb	r0, [r1]
	bl	.L0802E97A
.L0802DEC2:
	movs	r5, #1
	adds	r0, r5, #0
	ands	r0, r2
	cmp	r0, #0
	beq	.L0802DF4E
	add	r2, sp, #0x28
	ldrb	r1, [r2]
	movs	r3, #2
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802DF04
	ldr	r0, [r7]
	ldr	r3, [r0]
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r3, r3, r1
	add	r1, sp, #0x20
	ldr	r2, [pc, #0x18]
	str	r2, [sp, #0x20]
	str	r4, [r1, #4]
	ldr	r3, [r3]
	movs	r2, #0
	bl	sub_080D30D0
	adds	r0, r7, #0
	adds	r0, #0x3c
	strb	r4, [r0]
	bl	.L0802E97A
	movs	r0, r0
	.word	0x000003CE
.L0802DF04:
	ldrb	r1, [r2, #1]
	adds	r0, r3, #0
	ands	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r2, r0, #0x18
	cmp	r2, #0
	beq	.L0802DF38
	ldr	r0, [r7, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802DF2C
	adds	r0, r7, #0
	movs	r1, #1
	bl	func_08025564
	bl	.L0802E97A
.L0802DF2C:
	adds	r0, r7, #0
	movs	r1, #0
	bl	func_080255CC
	bl	.L0802E97A
.L0802DF38:
	adds	r0, r5, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802DF44
	bl	.L0802E97A
.L0802DF44:
	adds	r0, r7, #0
	adds	r0, #0x3c
	strb	r2, [r0]
	bl	.L0802E97A
.L0802DF4E:
	adds	r5, r7, #0
	adds	r5, #0x3c
	strb	r0, [r5]
	ldr	r2, [r7]
	mov	sb, r2
	mov	r0, sp
	adds	r1, r7, #0
	bl	sub_0801FC28
	mov	r3, sp
	str	r3, [sp, #0x68]
	adds	r4, r7, #0
	adds	r4, #0x20
	ldrb	r2, [r4]
	add	r0, sp, #0x2c
	adds	r1, r7, #0
	bl	func_0802A92C
	ldr	r0, [sp, #0x2c]
	ldr	r1, [sp, #0x30]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	add	r2, sp, #0x34
	mov	r1, sb
	ldr	r0, [r1]
	movs	r3, #0x9a
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r3, [r0]
	mov	r0, sb
	mov	r1, sp
	bl	sub_080D30D0
	adds	r6, r0, #0
	movs	r0, #0
	str	r0, [sp, #0x6c]
	movs	r1, #0
	str	r1, [sp, #0x70]
	adds	r0, r6, #0
	subs	r0, #0x2b
	str	r5, [sp, #0x7c]
	str	r4, [sp, #0x78]
	cmp	r0, #0x39
	bls	.L0802DFA8
	b	.L0802E526
.L0802DFA8:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0802DFB8
	.word	0x0802E2AA
	.word	0x0802E0A0
	.word	0x0802E526
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3A0
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E3EE
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E2F0
	.word	0x0802E4D4
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E414
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E526
	.word	0x0802E54E
	.word	0x30146B78
	.word	0xFDCEF7DB
	.word	0xFACEF06D
	.word	0xD0002801
	.word	0x6BB8E0F8
	.word	0xF7E13054
	.word	0x0600F85B
	.word	0xD1002800
	.word	0x88BAE0AB
	.word	0x4698AB02
	.word	0x6829464D
	.word	0x6B4B4640
	.word	0xF0A44649
	.word	0x200AFFFD
	.word	0x210E5E3D
	.word	0xA90F5E7C
	.word	0x80081FE8
	.word	0x38091C20
	.word	0x1DE88048
	.word	0x1D608088
	.word	0x980F80C8
	.word	0x90119910
	.word	0xAE119112
	.word	0x1C314640
	.word	0xFCD2F07D
	.word	0x46922201
	.word	0x40584653
	.word	0x28000600
	.word	0xA813D120
	.word	0x1C324641
	.word	0xF9CEF7F6
	.word	0x90149813
	.word	0x2200A914
	.word	0x182D5E88
	.word	0x5EC82302
	.word	0xA9151824
	.word	0x80081FE8
	.word	0x38091C20
	.word	0x1DE88048
	.word	0x1D608088
	.word	0x464080C8
	.word	0xFCB0F07D
	.word	0x40484651
	.word	0x28000600
	.word	0xE1FCD100
	.word	0x0424042E
	.word	0x464A46A0
	.word	0x6C026810
	.word	0x212C4648
	.word	0xFFB2F0A4
	.word	0xF7F31C04
	.word	0x60A6FD83
	.word	0x60E34643
	.word	0x61A52500
	.word	0x991E61E5
	.word	0x28017808
	.word	0x2801D009
	.word	0x2800DC02
	.word	0xE02BD00F
	.word	0xD0162802
	.word	0xD01E2803
	.word	0x1C20E026
	.word	0x78003020
	.word	0xD0212803
	.word	0x21031C20
	.word	0xFEC2F003
	.word	0x1C20E01C
	.word	0x78003020
	.word	0xD0172802
	.word	0x21021C20
	.word	0xFEB8F003
	.word	0x1C20E012
	.word	0x78003020
	.word	0xD00D2801
	.word	0x21011C20
	.word	0xFEAEF003
	.word	0x1C20E008
	.word	0x78003020
	.word	0xD0032800
	.word	0x21001C20
	.word	0xFEA4F003
	.word	0x1C3D68B8
	.word	0x1A3035B8
	.word	0xF0A22118
	.word	0x6028FA47
	.word	0x1C3C68F8
	.word	0x464234BC
	.word	0x21181A10
	.word	0xFA3EF0A2
	.word	0x68286020
	.word	0x682061B8
	.word	0x230161F8
	.word	0x2022931C
	.word	0x70289D1F
	.word	0x1C38E199
	.word	0xFF1CF7F7
	.word	0x7020AC17
	.word	0xF7DF1C20
	.word	0x2800FFA7
	.word	0xE18ED100
	.word	0x6828683D
	.word	0x004921AE
	.word	0x68021840
	.word	0x1C211C28
	.word	0xFF44F0A4
	.word	0x9A1F200E
	.word	0x23017010
	.word	0x6828931C
	.word	0x1C286C02
	.word	0xF0A4212C
	.word	0x1C04FF39
	.word	0xD00B2C00
	.word	0x30886960
	.word	0x1C206802
	.word	0xF0A4213C
	.word	0x1C20FF2F
	.word	0x22002105
	.word	0xFF50F003
	.word	0x21A66828
	.word	0x18400049
	.word	0x1C286801
	.word	0xFF20F0A4
	.word	0x68456804
	.word	0xD07C42AC
	.word	0xF7DA6820
	.word	0x0600FD21
	.word	0xD03A2800
	.word	0x42AC3404
	.word	0xE072D1F6
	.word	0x921B2209
	.word	0x6BB8E151
	.word	0xF7E03054
	.word	0x0600FF5F
	.word	0xD1002800
	.word	0x683CE149
	.word	0x6C026820
	.word	0x1C311C20
	.word	0xFF02F0A4
	.word	0x29001C01
	.word	0x6948D006
	.word	0x68023088
	.word	0x213C1C08
	.word	0xFEF8F0A4
	.word	0x6BC26820
	.word	0x1C311C20
	.word	0xFEF2F0A4
	.word	0xF7F71C38
	.word	0xE344FC6F
	.word	0x30546BB8
	.word	0xFF3CF7E0
	.word	0x28000600
	.word	0x6838D00B
	.word	0x6BCA6801
	.word	0xF0A41C31
	.word	0x1C38FEE1
	.word	0xFD24F7F7
	.word	0x6820E333
	.word	0x1C38E03B
	.word	0xFE9EF7F7
	.word	0x345D466C
	.word	0x1C207020
	.word	0xFF28F7DF
	.word	0xD1002800
	.word	0x6838E10F
	.word	0x6C0A6801
	.word	0xF0A4214A
	.word	0x1C05FEC9
	.word	0xF7E169A8
	.word	0x2100FE37
	.word	0xD100281E
	.word	0x29002101
	.word	0x1C28D123
	.word	0xF0091C21
	.word	0x200EFC79
	.word	0x70189B1F
	.word	0x951C2501
	.word	0x68016838
	.word	0x005222A6
	.word	0x68091889
	.word	0xFEACF0A4
	.word	0x68456804
	.word	0xD00842AC
	.word	0xF7DA6820
	.word	0x0600FCAD
	.word	0xD0C62800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x216E6800
	.word	0xFBF0F7DA
	.word	0x4B01E0DB
	.word	0xE0D8931B
	.word	0x000003CD
	.word	0x30546BB8
	.word	0xFEE4F7E0
	.word	0x28000600
	.word	0xE0CED100
	.word	0x6820683C
	.word	0x1C206C02
	.word	0xF0A41C31
	.word	0x1C01FE87
	.word	0xD0062900
	.word	0x30886948
	.word	0x1C086802
	.word	0xF0A4213C
	.word	0x6820FE7D
	.word	0x1C206BC2
	.word	0xF0A41C31
	.word	0x1C31FE77
	.word	0x0609392E
	.word	0x1C380E09
	.word	0xFC52F7F7
	.word	0x1C31E2C5
	.word	0x1C383936
	.word	0x700130B1
	.word	0x25BE6B78
	.word	0x194000ED
	.word	0xFFD6F7DE
	.word	0x911B210D
	.word	0xD1002800
	.word	0x2208E09F
	.word	0xE09C921B
	.word	0x30546BB8
	.word	0xFEAAF7E0
	.word	0x28000600
	.word	0xE094D100
	.word	0x3C4C1C34
	.word	0x23826B78
	.word	0x18C000DB
	.word	0xF7DE1C21
	.word	0x2800F925
	.word	0xE088D100
	.word	0x07407980
	.word	0x250F0F40
	.word	0x280546A8
	.word	0x0080D822
	.word	0x18404901
	.word	0x46876800
	.word	0x0802E458
	.word	0x0802E470
	.word	0x0802E474
	.word	0x0802E47A
	.word	0x0802E480
	.word	0x0802E486
	.word	0x0802E48C
	.word	0xE00C200F
	.word	0x46882110
	.word	0x2211E00A
	.word	0xE0074690
	.word	0x46982312
	.word	0x2513E004
	.word	0xE00146A8
	.word	0x46802014
	.word	0x68016838
	.word	0x1C316BCA
	.word	0xFE18F0A4
	.word	0x21826B78
	.word	0x184000C9
	.word	0xF7DE1C21
	.word	0xAD02FA77
	.word	0x1C20AC03
	.word	0xF7DF4641
	.word	0x7821FBE9
	.word	0x300D4668
	.word	0x02007800
	.word	0x46694308
	.word	0x7809310E
	.word	0x43010409
	.word	0xF7E01C28
	.word	0xE022FD89
	.word	0x30546BB8
	.word	0xFE4AF7E0
	.word	0x28000600
	.word	0x6838D035
	.word	0x6C0A6801
	.word	0xF0A4214B
	.word	0xF009FDEF
	.word	0x0600FCD5
	.word	0xD12A2800
	.word	0x68016838
	.word	0x1C316BCA
	.word	0xFDE4F0A4
	.word	0x466CAD02
	.word	0x1C20345E
	.word	0xF7DF2135
	.word	0x7821FD0F
	.word	0xF7E01C28
	.word	0x1C38FD83
	.word	0x22001C29
	.word	0xFCE0F7F7
	.byte	0x29
	.byte	0xE2
.L0802E526:
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r2, #0x96
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r2, [r1]
	adds	r1, r6, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L0802E54E
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x34]
	adds	r0, r2, #0
	bl	sub_080D30C8
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	str	r0, [sp, #0x6c]
.L0802E54E:
	ldr	r3, [sp, #0x70]
	cmp	r3, #0
	beq	.L0802E556
	b	.L0802E97A
.L0802E556:
	ldr	r5, [sp, #0x6c]
	cmp	r5, #0
	beq	.L0802E55E
	b	.L0802E69A
.L0802E55E:
	add	r4, sp, #8
	adds	r0, r4, #0
	ldr	r1, [sp, #0x68]
	movs	r2, #6
	bl	memcpy
	ldr	r1, [sp, #0x78]
	ldrb	r0, [r1]
	adds	r1, r0, #0
	cmp	r0, #1
	beq	.L0802E588
	cmp	r0, #1
	bgt	.L0802E57E
	cmp	r0, #0
	beq	.L0802E5D0
	b	.L0802E62E
.L0802E57E:
	cmp	r1, #2
	beq	.L0802E610
	cmp	r1, #3
	beq	.L0802E61A
	b	.L0802E62E
.L0802E588:
	mov	r2, sp
	ldrb	r3, [r2, #0xb]
	lsrs	r0, r3, #2
	ldrh	r1, [r2, #0xc]
	ldr	r4, [pc, #0x30]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	ldr	r5, [pc, #0x2c]
	adds	r1, r1, r5
	lsrs	r2, r1, #0x10
	movs	r0, #0x3f
	ands	r2, r0
	lsls	r2, r2, #2
	movs	r0, #3
	ands	r0, r3
	orrs	r0, r2
	mov	r2, sp
	strb	r0, [r2, #0xb]
	lsrs	r1, r1, #0x16
	ands	r1, r4
	ldrh	r2, [r2, #0xc]
	ldr	r0, [pc, #0x14]
	ands	r0, r2
	orrs	r0, r1
	mov	r3, sp
	strh	r0, [r3, #0xc]
	b	.L0802E62E
	.word	0x03FF0000
	.word	0x00000000
	.word	0xFC00FFF0
	.byte	0xFF
	.byte	0xFF
.L0802E5D0:
	mov	r5, sp
	ldrb	r3, [r5, #0xb]
	lsrs	r0, r3, #2
	ldrh	r1, [r5, #0xc]
	ldr	r4, [pc, #0x2c]
	ands	r1, r4
	lsls	r1, r1, #6
	orrs	r1, r0
	lsls	r1, r1, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #0xd
	adds	r1, r1, r0
	lsrs	r2, r1, #0x10
	movs	r0, #0x3f
	ands	r2, r0
	lsls	r2, r2, #2
	movs	r0, #3
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r5, #0xb]
	lsrs	r1, r1, #0x16
	ands	r1, r4
	ldrh	r2, [r5, #0xc]
	ldr	r0, [pc, #0xc]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5, #0xc]
	b	.L0802E62E
	.word	0x000003FF
	.word	0xFFFFFC00
.L0802E610:
	ldr	r0, [sp, #8]
	lsls	r1, r0, #6
	asrs	r1, r1, #0x10
	subs	r1, #0x10
	b	.L0802E622
.L0802E61A:
	ldr	r0, [sp, #8]
	lsls	r1, r0, #6
	asrs	r1, r1, #0x10
	adds	r1, #0x10
.L0802E622:
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #6
	ldr	r2, [pc, #0x58]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp, #8]
.L0802E62E:
	ldrh	r2, [r7, #4]
	ldr	r1, [r7]
	add	r4, sp, #0x14
	ldr	r3, [r1]
	adds	r0, r4, #0
	ldr	r3, [r3, #0x34]
	bl	sub_080D30D0
	ldr	r0, [sp, #8]
	lsls	r0, r0, #6
	asrs	r5, r0, #0x13
	mov	r1, sp
	ldrb	r2, [r1, #0xb]
	lsrs	r2, r2, #2
	ldrh	r0, [r1, #0xc]
	ldr	r1, [pc, #0x34]
	ands	r0, r1
	lsls	r0, r0, #6
	orrs	r0, r2
	lsls	r0, r0, #0x10
	asrs	r3, r0, #0x13
	ldr	r2, [sp, #0x14]
	ldrh	r0, [r4, #8]
	cmp	r2, #0
	beq	.L0802E688
	cmp	r5, r0
	bhi	.L0802E688
	ldrh	r1, [r4, #0xa]
	cmp	r3, r1
	bhi	.L0802E688
	ldr	r1, [r4, #4]
	muls	r0, r3, r0
	adds	r0, r0, r5
	cmp	r1, #0
	beq	.L0802E678
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L0802E678:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L0802E68A
	.word	0x03FF0000
	.word	0x03FFFC00
	.byte	0x00
	.byte	0x00
.L0802E688:
	movs	r0, #0
.L0802E68A:
	cmp	r0, #0
	beq	.L0802E694
	ldr	r0, [r0]
	lsrs	r0, r0, #0x11
	str	r0, [sp, #0x6c]
.L0802E694:
	ldr	r2, [sp, #0x6c]
	cmp	r2, #0
	beq	.L0802E6BC
.L0802E69A:
	ldr	r0, [r7]
	ldr	r2, [r0]
	movs	r3, #0xa0
	lsls	r3, r3, #1
	adds	r2, r2, r3
	add	r1, sp, #0x60
	movs	r4, #0
	ldr	r5, [sp, #0x6c]
	str	r5, [sp, #0x60]
	str	r4, [r1, #4]
	ldr	r3, [r2]
	movs	r2, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x7c]
	strb	r4, [r0]
	b	.L0802E97A
.L0802E6BC:
	ldr	r0, [r7, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	lsrs	r5, r0, #0x18
	cmp	r5, #0
	beq	.L0802E6CE
	b	.L0802E8A8
.L0802E6CE:
	adds	r0, r7, #0
	bl	func_0802A574
	cmp	r0, #1
	beq	.L0802E77C
	cmp	r0, #1
	bgt	.L0802E6E2
	cmp	r0, #0
	beq	.L0802E6F0
	b	.L0802E97A
.L0802E6E2:
	cmp	r0, #2
	bne	.L0802E6E8
	b	.L0802E97A
.L0802E6E8:
	cmp	r0, #3
	bne	.L0802E6EE
	b	.L0802E81A
.L0802E6EE:
	b	.L0802E97A
.L0802E6F0:
	movs	r0, #0xb
	ldr	r1, [sp, #0x7c]
	strb	r0, [r1]
	adds	r1, r7, #0
	adds	r1, #0x88
	movs	r0, #0xa8
	lsls	r0, r0, #0xd
	str	r5, [r1, #4]
	str	r5, [r1, #8]
	str	r0, [r1, #0x14]
	ldr	r2, [sp, #0x78]
	ldrb	r4, [r2]
	cmp	r4, #1
	beq	.L0802E738
	cmp	r4, #1
	bgt	.L0802E716
	cmp	r4, #0
	beq	.L0802E740
	b	.L0802E748
.L0802E716:
	cmp	r4, #2
	beq	.L0802E720
	cmp	r4, #3
	beq	.L0802E72C
	b	.L0802E748
.L0802E720:
	ldr	r0, [pc, #4]
	str	r0, [r1, #0xc]
	str	r5, [r1, #0x10]
	b	.L0802E746
	.word	0xFFFE5556
.L0802E72C:
	ldr	r0, [pc, #4]
	str	r0, [r1, #0xc]
	str	r5, [r1, #0x10]
	b	.L0802E746
	.word	0x0001AAAA
.L0802E738:
	ldr	r0, [pc, #0]
	b	.L0802E742
	.word	0xFFFE5556
.L0802E740:
	ldr	r0, [pc, #0x34]
.L0802E742:
	str	r5, [r1, #0xc]
	str	r0, [r1, #0x10]
.L0802E746:
	str	r5, [r1, #0x18]
.L0802E748:
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	bne	.L0802E762
	b	.L0802E896
.L0802E762:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802E816
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802E762
	b	.L0802E896
	.word	0xAAAA0000
	.byte	0x01
	.byte	0x00
.L0802E77C:
	movs	r0, #0xd
	ldr	r1, [sp, #0x7c]
	strb	r0, [r1]
	ldr	r2, [sp, #0x78]
	ldrb	r4, [r2]
	cmp	r4, #1
	beq	.L0802E7C6
	cmp	r4, #1
	bgt	.L0802E794
	cmp	r4, #0
	beq	.L0802E7D8
	b	.L0802E7EA
.L0802E794:
	cmp	r4, #2
	beq	.L0802E79E
	cmp	r4, #3
	beq	.L0802E7B4
	b	.L0802E7EA
.L0802E79E:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L0802E7E8
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L0802E7B4:
	adds	r0, r7, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r5, [r0, #8]
	b	.L0802E7E8
.L0802E7C6:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r5, [r0, #4]
	b	.L0802E7E6
	.word	0xFFF60000
.L0802E7D8:
	adds	r0, r7, #0
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r4, [r0, #4]
.L0802E7E6:
	str	r1, [r0, #8]
.L0802E7E8:
	str	r2, [r0, #0x14]
.L0802E7EA:
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802E896
.L0802E802:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802E816
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802E802
	b	.L0802E896
.L0802E816:
	ldr	r0, [r4]
	b	.L0802E89A
.L0802E81A:
	movs	r0, #0xc
	ldr	r5, [sp, #0x7c]
	strb	r0, [r5]
	adds	r0, r7, #0
	bl	func_0802A56C
	ldr	r0, [r7, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	ldr	r4, [r7, #0x34]
	ldr	r0, [pc, #0x70]
	adds	r4, r4, r0
	add	r0, sp, #8
	adds	r1, r7, #0
	bl	sub_0801FC28
	adds	r0, r4, #0
	add	r1, sp, #8
	movs	r2, #6
	bl	memcpy
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x38]
	movs	r1, #0x4b
	bl	sub_080D30CC
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4b
	bl	sub_080D30CC
	cmp	r0, #0
	bne	.L0802E864
	b	.L0802E97A
.L0802E864:
	ldr	r2, [sp, #0x78]
	ldrb	r1, [r2]
	bl	func_08037E80
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802E896
.L0802E884:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802E816
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802E884
.L0802E896:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802E89A:
	movs	r1, #0x6c
	bl	func_08008B74
	b	.L0802E97A
	.word	0x1CCC0000
	.byte	0x00
	.byte	0x00
.L0802E8A8:
	movs	r0, #0xa
	ldrsh	r5, [r7, r0]
	movs	r2, #0xe
	ldrsh	r1, [r7, r2]
	mov	sl, r1
	ldr	r3, [sp, #0x78]
	ldrb	r4, [r3]
	cmp	r4, #1
	beq	.L0802E8CE
	cmp	r4, #1
	bgt	.L0802E8C4
	cmp	r4, #0
	beq	.L0802E8D6
	b	.L0802E8E2
.L0802E8C4:
	cmp	r4, #2
	beq	.L0802E8DC
	cmp	r4, #3
	beq	.L0802E8E0
	b	.L0802E8E2
.L0802E8CE:
	movs	r0, #0x10
	rsbs	r0, r0, #0
	add	sl, r0
	b	.L0802E8E2
.L0802E8D6:
	movs	r1, #0x10
	add	sl, r1
	b	.L0802E8E2
.L0802E8DC:
	subs	r5, #0x10
	b	.L0802E8E2
.L0802E8E0:
	adds	r5, #0x10
.L0802E8E2:
	add	r0, sp, #8
	bl	sub_0800EFCC
	ldr	r0, [r7]
	ldr	r2, [r0]
	adds	r2, #0xe0
	str	r2, [sp, #0x74]
	ldrh	r3, [r7, #4]
	add	r1, sp, #0xc
	ldr	r2, [pc, #0x94]
	mov	sb, r2
	mov	r2, sb
	ands	r3, r2
	ldrh	r4, [r1]
	ldr	r6, [pc, #0x90]
	adds	r2, r6, #0
	ands	r2, r4
	orrs	r2, r3
	strh	r2, [r1]
	lsls	r5, r5, #0x10
	lsrs	r3, r5, #0x10
	movs	r2, #0x3f
	mov	ip, r2
	ands	r3, r2
	lsls	r3, r3, #2
	str	r3, [sp, #0x80]
	ldrb	r3, [r1, #1]
	mov	r8, r3
	movs	r4, #3
	adds	r2, r4, #0
	mov	r3, r8
	ands	r2, r3
	ldr	r3, [sp, #0x80]
	orrs	r2, r3
	strb	r2, [r1, #1]
	lsrs	r5, r5, #0x16
	mov	r2, sb
	ands	r5, r2
	ldrh	r3, [r1, #2]
	adds	r2, r6, #0
	ands	r2, r3
	orrs	r2, r5
	strh	r2, [r1, #2]
	mov	r5, sl
	lsls	r3, r5, #0x10
	lsrs	r2, r3, #0x10
	mov	r5, ip
	ands	r2, r5
	lsls	r2, r2, #2
	ldrb	r5, [r1, #3]
	ands	r4, r5
	orrs	r4, r2
	strb	r4, [r1, #3]
	lsrs	r3, r3, #0x16
	mov	r2, sb
	ands	r3, r2
	ldrh	r2, [r1, #4]
	ands	r6, r2
	orrs	r6, r3
	strh	r6, [r1, #4]
	ldr	r5, [sp, #0x74]
	ldr	r3, [r5]
	add	r2, sp, #8
	bl	sub_080D30D0
	add	r0, sp, #8
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802E97A
	adds	r0, r7, #0
	add	r1, sp, #8
	movs	r2, #0
	bl	func_08025EE4
.L0802E97A:
	add	sp, #0x84
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.size func_0802DE90, .-func_0802DE90

@ ============================================================
@ func_0802E994   stan 0x0802EC00   ours 0x0802E994 (rom 0x02E994)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802E994
	.type func_0802E994, %function
func_0802E994:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	mov	sb, r1
	adds	r0, #0xc0
	movs	r2, #0
	strb	r2, [r0]
	subs	r0, #0x46
	strb	r2, [r0]
	adds	r3, r7, #0
	adds	r3, #0xc3
	ldrb	r1, [r3]
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L0802E9D4
	subs	r0, #0x3e
	strb	r1, [r0]
	adds	r1, r7, #0
	adds	r1, #0xa6
	movs	r0, #0
	strh	r2, [r1]
	strb	r0, [r3]
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x6c]
	adds	r0, r7, #0
	bl	sub_080D30C8
	b	.L0802EE70
.L0802E9D4:
	adds	r0, r7, #0
	bl	func_0802AC38
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802E9EE
	adds	r0, r7, #0
	adds	r0, #0x3c
	movs	r1, #0x35
	strb	r1, [r0]
	adds	r0, #0x6a
	strh	r4, [r0]
	b	.L0802EE70
.L0802E9EE:
	ldr	r0, [r7, #0x38]
	adds	r4, r0, #0
	adds	r4, #0x54
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802EA02
	b	.L0802EB36
.L0802EA02:
	adds	r0, r4, #0
	bl	sub_0800F1E4
	cmp	r0, #5
	beq	.L0802EA0E
	b	.L0802EB36
.L0802EA0E:
	adds	r0, r4, #0
	bl	sub_0800F340
	adds	r1, r0, #0
	ldr	r0, [pc, #0x1c]
	cmp	r1, r0
	beq	.L0802EB0C
	cmp	r1, r0
	bgt	.L0802EA4C
	cmp	r1, #0x6b
	beq	.L0802EB0C
	cmp	r1, #0x6b
	bgt	.L0802EA38
	cmp	r1, #0xb
	beq	.L0802EB0C
	cmp	r1, #0x62
	beq	.L0802EB0C
	b	.L0802EB36
	.word	0x01550000
	.byte	0x00
	.byte	0x00
.L0802EA38:
	cmp	r1, #0xf7
	beq	.L0802EB0C
	cmp	r1, #0xf7
	bgt	.L0802EA46
	cmp	r1, #0xd6
	beq	.L0802EB16
	b	.L0802EB36
.L0802EA46:
	movs	r0, #0x91
	lsls	r0, r0, #1
	b	.L0802EA86
.L0802EA4C:
	movs	r0, #0xc6
	lsls	r0, r0, #1
	cmp	r1, r0
	beq	.L0802EB0C
	cmp	r1, r0
	bgt	.L0802EA70
	subs	r0, #0x25
	cmp	r1, r0
	beq	.L0802EB16
	cmp	r1, r0
	bgt	.L0802EA6A
	subs	r0, #8
	cmp	r1, r0
	beq	.L0802EA94
	b	.L0802EB36
.L0802EA6A:
	movs	r0, #0xc0
	lsls	r0, r0, #1
	b	.L0802EA7E
.L0802EA70:
	movs	r0, #0xd3
	lsls	r0, r0, #1
	cmp	r1, r0
	beq	.L0802EB0C
	cmp	r1, r0
	bgt	.L0802EA84
	subs	r0, #0x15
.L0802EA7E:
	cmp	r1, r0
	beq	.L0802EB0C
	b	.L0802EB36
.L0802EA84:
	ldr	r0, [pc, #4]
.L0802EA86:
	cmp	r1, r0
	beq	.L0802EB16
	b	.L0802EB36
	.word	0x000001CD
.L0802EA90:
	ldr	r0, [r4]
	b	.L0802EAD8
.L0802EA94:
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	movs	r3, #0x3c
	adds	r3, r3, r7
	mov	sb, r3
	adds	r6, r7, #0
	adds	r6, #0xa6
	movs	r0, #0x88
	adds	r0, r0, r7
	mov	r8, r0
	movs	r1, #0x3d
	adds	r1, r1, r7
	mov	sl, r1
	cmp	r4, r5
	beq	.L0802EAD4
.L0802EAC2:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802EA90
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802EAC2
.L0802EAD4:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802EAD8:
	movs	r1, #0xb6
	bl	func_08008B74
	ldr	r0, [r7, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	ldr	r0, [pc, #0x20]
	movs	r2, #0
	movs	r1, #0x88
	lsls	r1, r1, #0xd
	mov	r3, r8
	str	r0, [r3, #4]
	str	r2, [r3, #8]
	str	r1, [r3, #0x14]
	movs	r0, #0x2f
	mov	r1, sb
	strb	r0, [r1]
	strh	r2, [r6]
	movs	r0, #0x78
	mov	r2, sl
	strb	r0, [r2]
	b	.L0802EE70
	.word	0x00000000
	.byte	0xF8
	.byte	0xFF
.L0802EB0C:
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r2, #0
	movs	r0, #0x38
	b	.L0802EB1E
.L0802EB16:
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r2, #0
	movs	r0, #0x39
.L0802EB1E:
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0xa6
	strh	r2, [r0]
	adds	r1, #1
	movs	r0, #0x1e
	strb	r0, [r1]
	ldr	r0, [r7, #0x38]
	adds	r0, #0x54
	bl	sub_0800F370
	b	.L0802EE70
.L0802EB36:
	adds	r0, r7, #0
	adds	r0, #0x3e
	ldrb	r5, [r0]
	mov	r8, r0
	cmp	r5, #0
	bne	.L0802EB70
	adds	r0, r4, #0
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802EB70
	adds	r0, r7, #0
	adds	r0, #0xa6
	ldrh	r2, [r0]
	movs	r1, #0x96
	lsls	r1, r1, #2
	adds	r6, r0, #0
	cmp	r2, r1
	bls	.L0802EB6A
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r0, #0x17
	strb	r0, [r1]
	strh	r5, [r6]
	b	.L0802EE70
.L0802EB6A:
	adds	r0, r2, #1
	strh	r0, [r6]
	b	.L0802EB7A
.L0802EB70:
	adds	r1, r7, #0
	adds	r1, #0xa6
	movs	r0, #0
	strh	r0, [r1]
	adds	r6, r1, #0
.L0802EB7A:
	mov	r3, r8
	ldrb	r1, [r3]
	cmp	r1, #0
	bne	.L0802EB8A
	adds	r0, r7, #0
	adds	r0, #0xc4
	strb	r1, [r0]
	b	.L0802EB9C
.L0802EB8A:
	cmp	r1, #0
	blt	.L0802EB9C
	cmp	r1, #2
	bgt	.L0802EB9C
	adds	r1, r7, #0
	adds	r1, #0xc4
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
.L0802EB9C:
	movs	r2, #0
	str	r2, [sp, #0x10]
	str	r2, [sp, #0xc]
	mov	r0, sb
	cmp	r0, #0
	beq	.L0802EBB2
	ldrh	r0, [r0]
	str	r0, [sp, #0x10]
	mov	r1, sb
	ldrh	r0, [r1, #4]
	str	r0, [sp, #0xc]
.L0802EBB2:
	mov	r3, r8
	strb	r2, [r3]
	add	r4, sp, #0xc
	ldrb	r3, [r4]
	movs	r5, #1
	adds	r1, r5, #0
	ands	r1, r3
	cmp	r1, #0
	beq	.L0802EBCE
	adds	r0, r7, #0
	adds	r0, #0x3c
	strb	r5, [r0]
	strh	r2, [r6]
	b	.L0802ED36
.L0802EBCE:
	movs	r2, #2
	adds	r0, r2, #0
	ands	r0, r3
	lsls	r0, r0, #0x18
	lsrs	r3, r0, #0x18
	cmp	r3, #0
	beq	.L0802EBFC
	adds	r0, r7, #0
	adds	r0, #0x3c
	strb	r2, [r0]
	strh	r1, [r6]
	ldr	r0, [r7, #0x38]
	adds	r0, #0x54
	bl	sub_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0802EBF4
	b	.L0802ED36
.L0802EBF4:
	adds	r0, r7, #0
	bl	func_0802C718
	b	.L0802ED36
.L0802EBFC:
	ldrb	r1, [r4, #1]
	adds	r0, r2, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802EC12
	adds	r1, r7, #0
	adds	r1, #0x3c
	movs	r0, #3
	strb	r0, [r1]
	strh	r3, [r6]
	b	.L0802ED36
.L0802EC12:
	ldr	r1, [sp, #0x10]
	lsls	r2, r1, #0x19
	lsrs	r2, r2, #0x1f
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1f
	orrs	r2, r0
	lsls	r0, r1, #0x1a
	lsrs	r0, r0, #0x1f
	orrs	r0, r2
	lsls	r2, r1, #0x1b
	lsrs	r2, r2, #0x1f
	orrs	r2, r0
	lsls	r1, r1, #0x17
	lsrs	r1, r1, #0x1f
	orrs	r1, r2
	cmp	r1, #0
	bne	.L0802EC36
	b	.L0802ED36
.L0802EC36:
	adds	r2, r7, #0
	adds	r2, #0x20
	ldrb	r5, [r2]
	adds	r4, r5, #0
	add	r1, sp, #0x10
	ldrb	r3, [r1]
	movs	r0, #0x20
	ands	r0, r3
	adds	r6, r2, #0
	mov	sb, r1
	cmp	r0, #0
	beq	.L0802EC52
	movs	r5, #2
	b	.L0802EC74
.L0802EC52:
	movs	r0, #0x10
	ands	r0, r3
	cmp	r0, #0
	beq	.L0802EC5E
	movs	r5, #3
	b	.L0802EC74
.L0802EC5E:
	movs	r0, #0x40
	ands	r0, r3
	cmp	r0, #0
	beq	.L0802EC6A
	movs	r5, #1
	b	.L0802EC74
.L0802EC6A:
	movs	r0, #0x80
	ands	r0, r3
	cmp	r0, #0
	beq	.L0802EC74
	movs	r5, #0
.L0802EC74:
	cmp	r5, r4
	beq	.L0802ECA4
	adds	r1, r7, #0
	adds	r1, #0xb3
	movs	r0, #0
	strb	r0, [r1]
	movs	r4, #0x2b
.L0802EC82:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r4, #0
	bl	sub_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L0802EC9E
	ldr	r0, [r2, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r2, #0
	bl	sub_080D30C8
.L0802EC9E:
	adds	r4, #1
	cmp	r4, #0x45
	bls	.L0802EC82
.L0802ECA4:
	ldrb	r0, [r6]
	cmp	r0, r5
	beq	.L0802ECB2
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	sub_08031F2C
.L0802ECB2:
	ldrb	r2, [r6]
	cmp	r2, #1
	beq	.L0802ECD6
	cmp	r2, #1
	bgt	.L0802ECC2
	cmp	r2, #0
	beq	.L0802ECDC
	b	.L0802ECCA
.L0802ECC2:
	cmp	r2, #2
	beq	.L0802ECCA
	cmp	r2, #3
	beq	.L0802ECD0
.L0802ECCA:
	movs	r2, #0xff
	movs	r4, #0
	b	.L0802ECE0
.L0802ECD0:
	movs	r2, #1
	movs	r4, #0
	b	.L0802ECE0
.L0802ECD6:
	movs	r2, #0
	movs	r4, #0xff
	b	.L0802ECE0
.L0802ECDC:
	movs	r2, #0
	movs	r4, #1
.L0802ECE0:
	ldr	r0, [r7, #0x34]
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L0802ED04
	mov	r3, sb
	ldrb	r1, [r3, #1]
	movs	r3, #1
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	beq	.L0802ED26
	b	.L0802ED12
	.word	0x22100000
	.byte	0x00
	.byte	0x00
.L0802ED04:
	mov	r3, sb
	ldrb	r1, [r3, #1]
	movs	r3, #1
	adds	r0, r3, #0
	ands	r0, r1
	cmp	r0, #0
	bne	.L0802ED26
.L0802ED12:
	movs	r0, #2
	mov	r1, r8
	strb	r0, [r1]
	lsls	r0, r2, #0x19
	lsrs	r2, r0, #0x18
	lsls	r0, r4, #0x19
	lsrs	r4, r0, #0x18
	b	.L0802ED2A
.L0802ED22:
	ldr	r0, [r4]
	b	.L0802EDC2
.L0802ED26:
	mov	r0, r8
	strb	r3, [r0]
.L0802ED2A:
	lsls	r0, r2, #0x18
	asrs	r0, r0, #8
	str	r0, [r7, #0x18]
	lsls	r0, r4, #0x18
	asrs	r0, r0, #8
	str	r0, [r7, #0x1c]
.L0802ED36:
	ldr	r1, [pc, #0x94]
	mov	r0, sp
	movs	r2, #3
	bl	memcpy
	mov	r1, r8
	ldrb	r0, [r1]
	add	r0, sp, r0
	ldrb	r1, [r0]
	cmp	r1, #0
	beq	.L0802EE42
	adds	r2, r7, #0
	adds	r2, #0xc4
	ldrb	r0, [r2]
	cmp	r0, r1
	blo	.L0802EE42
	movs	r0, #0
	strb	r0, [r2]
	ldr	r6, [r7]
	ldr	r4, [r6]
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r4, r4, r2
	add	r5, sp, #4
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	sub_0801FC28
	ldr	r2, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	sub_080D30CC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802EE0E
	ldr	r0, [r7, #0x10]
	cmp	r0, #0
	beq	.L0802ED88
	bl	func_0802B200
.L0802ED88:
	ldr	r0, [r7, #0x34]
	adds	r0, #0x10
	bl	sub_0800E304
	cmp	r0, #3
	beq	.L0802EDD4
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802EDBE
.L0802EDAC:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802ED22
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802EDAC
.L0802EDBE:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802EDC2:
	movs	r1, #0xd0
	bl	func_08008B74
	b	.L0802EE42
	.word	0x09DF0000
	.byte	0x0F
	.byte	0x08
.L0802EDD0:
	ldr	r0, [r4]
	b	.L0802EE02
.L0802EDD4:
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802EDFE
.L0802EDEC:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802EDD0
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802EDEC
.L0802EDFE:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802EE02:
	movs	r1, #0xd1
	bl	func_08008B74
	b	.L0802EE42
.L0802EE0A:
	ldr	r0, [r4]
	b	.L0802EE3C
.L0802EE0E:
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r3, #0xa6
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0802EE38
.L0802EE26:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0802EE0A
	adds	r4, #4
	cmp	r4, r5
	bne	.L0802EE26
.L0802EE38:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0802EE3C:
	movs	r1, #0xd0
	bl	func_08008B74
.L0802EE42:
	movs	r1, #0
	ldrh	r0, [r7, #0x24]
	cmp	r0, #0
	bne	.L0802EE4C
	movs	r1, #1
.L0802EE4C:
	cmp	r1, #0
	beq	.L0802EE70
	mov	r1, r8
	ldrb	r0, [r1]
	cmp	r0, #1
	bne	.L0802EE60
	adds	r0, r7, #0
	bl	func_0802AB14
	b	.L0802EE70
.L0802EE60:
	cmp	r0, #2
	bne	.L0802EE70
	adds	r0, r7, #0
	bl	func_0802AB14
	adds	r0, r7, #0
	bl	func_0802AB14
.L0802EE70:
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0802E994, .-func_0802E994

@ ============================================================
@ func_0802EE80   stan 0x0802F0EC   ours 0x0802EE80 (rom 0x02EE80)
@ ============================================================
	.thumb
	.thumb_func
	.global func_0802EE80
	.type func_0802EE80, %function
func_0802EE80:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18c
	mov	sl, r0
	adds	r4, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	movs	r3, #0
	str	r3, [r0, #0x18]
	str	r3, [r0, #0x1c]
	mov	r1, sl
	adds	r1, #0xc5
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0802EEAA
	subs	r0, #1
	strb	r0, [r1]
	movs	r4, #0
.L0802EEAA:
	mov	r1, sl
	adds	r1, #0xc1
	strb	r3, [r1]
	mov	r0, sl
	adds	r0, #0x3c
	ldrb	r3, [r0]
	adds	r5, r1, #0
	str	r0, [sp, #0x13c]
	cmp	r3, #0x39
	bls	.L0802EEC2
	bl	sub_08031CA2
.L0802EEC2:
	lsls	r0, r3, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0802EED0
	.word	0x0802EFB8
	.word	0x0802EFCC
	.word	0x0802EFD8
	.word	0x0802EFE4
	.word	0x0802EFF8
	.word	0x0802F004
	.word	0x0802F010
	.word	0x0802F02A
	.word	0x0802F036
	.word	0x0802F9A8
	.word	0x0802F7C4
	.word	0x0802F618
	.word	0x0802F12A
	.word	0x0802F15C
	.word	0x0802F0C6
	.word	0x08031826
	.word	0x08031826
	.word	0x080317F8
	.word	0x080316CA
	.word	0x080316E4
	.word	0x0803173A
	.word	0x0803161A
	.word	0x08031634
	.word	0x08031750
	.word	0x08031826
	.word	0x08030FD2
	.word	0x0803145A
	.word	0x0803142C
	.word	0x0803127A
	.word	0x08031416
	.word	0x08030BE4
	.word	0x08030C76
	.word	0x08030CEE
	.word	0x08030F88
	.word	0x08031774
	.word	0x080317CC
	.word	0x0803183C
	.word	0x0803183C
	.word	0x0803183C
	.word	0x0803183C
	.word	0x0803183C
	.word	0x0803183C
	.word	0x08031854
	.word	0x08031CA2
	.word	0x08031916
	.word	0x08031890
	.word	0x080319F8
	.word	0x08031A18
	.word	0x08031A4A
	.word	0x08031AA0
	.word	0x08031ABE
	.word	0x08031B14
	.word	0x08031C1E
	.word	0x08031C42
	.word	0x08031B2E
	.word	0x08031BA4
	.word	0x08031B4C
	.word	0x08031BC8
	.word	0x1C214650
	.word	0xFCEAF7FF
	.word	0x9A4F2100
	.word	0x28007810
	.word	0xE02AD12C
	.word	0x1C214650
	.word	0xFF5EF7FE
	.word	0xFE65F002
	.word	0x1C214650
	.word	0xFE24F7FE
	.word	0xFE5FF002
	.word	0x1C214650
	.word	0xFCCCF7FE
	.word	0x9B4F2100
	.word	0x28037818
	.word	0xE014D116
	.word	0x1C214650
	.word	0xFBA0F7FE
	.word	0xFE4FF002
	.word	0x1C214650
	.word	0xFB38F7FE
	.word	0xFE49F002
	.word	0x1C214650
	.word	0xFAE0F7FE
	.word	0x9C4F2100
	.word	0x28067820
	.word	0x2101D100
	.word	0xF0027029
	.word	0x4650FE3C
	.word	0xF7FE1C21
	.word	0xF002F97F
	.word	0x4655FE36
	.word	0x782835C3
	.word	0xD0192800
	.word	0xD115282A
	.word	0x68304656
	.word	0x27A06802
	.word	0x19D2007F
	.word	0x4B06A90C
	.word	0x930C2400
	.word	0x6813604C
	.word	0xF0A42202
	.word	0x702CF837
	.word	0x6EC16970
	.word	0xFDE7F002
	.word	0x000002B6
	.word	0x70282000
	.word	0xD0102C00
	.word	0x21018920
	.word	0x28004008
	.word	0x4651D00B
	.word	0x68026808
	.word	0x005B23A0
	.word	0xA90E18D2
	.word	0x24002356
	.word	0xF000930E
	.word	0x4651FC7B
	.word	0x7808313D
	.word	0xD0012800
	.word	0x70083801
	.word	0xD1012A00
	.word	0xFDF9F002
	.word	0x69604654
	.word	0x42522201
	.word	0x46506E43
	.word	0xF0A42101
	.word	0xF002F807
	.word	0x2100FDEE
	.word	0x8CA84655
	.word	0xD1002800
	.word	0x29002101
	.word	0xF002D101
	.word	0x2000FDE4
	.word	0x70309E4F
	.word	0x6BB84657
	.word	0x34541C04
	.word	0xF7E01C20
	.word	0x0600F841
	.word	0xD0012800
	.word	0xFD0AF002
	.word	0xF7E01C20
	.word	0x2801F873
	.word	0x1C20D10C
	.word	0xF898F7E0
	.word	0xA8101C01
	.word	0xF7DE7001
	.word	0x2835FF11
	.word	0x6BB8D102
	.word	0xFDF8F7DF
	.word	0x6B884651
	.word	0xF7E03054
	.word	0xF002F925
	.word	0x2100FCF1
	.word	0x8C904652
	.word	0xD1002800
	.word	0x29002101
	.word	0xF002D101
	.word	0x2200FDB2
	.word	0x701A9B4F
	.word	0x31A84651
	.word	0x60082001
	.word	0x30B04650
	.word	0x31047002
	.word	0x60082035
	.word	0xFDA3F002
	.word	0x46542100
	.word	0x28008CA0
	.word	0x2101D100
	.word	0xD1012900
	.word	0xFD99F002
	.word	0x9D4F2000
	.word	0x46567028
	.word	0x1C046BB0
	.word	0x200A3454
	.word	0x220E5E37
	.word	0x913B5EB1
	.word	0x30204650
	.word	0x28017800
	.word	0x2801D009
	.word	0x2800DC02
	.word	0xE00FD009
	.word	0xD00A2802
	.word	0xD00A2803
	.word	0x9B3BE00A
	.word	0x933B3B10
	.word	0x9D3BE006
	.word	0x953B3510
	.word	0x3F10E002
	.word	0x3710E000
	.word	0xF7E01C20
	.word	0x2805F811
	.word	0xF002D901
	.word	0x0080FCA1
	.word	0x18404901
	.word	0x46876800
	.word	0x0802F1D8
	.word	0x08031B0C
	.word	0x0802F1F0
	.word	0x0802F294
	.word	0x0802F3DC
	.word	0x0802F57A
	.word	0x08031B0C
	.word	0xF7E01C20
	.word	0x466EF821
	.word	0x964A3641
	.word	0x46517030
	.word	0x30546B88
	.word	0xF8B4F7E0
	.word	0x68104652
	.word	0x31E46801
	.word	0x8892913C
	.word	0x4B1D466E
	.word	0x464C4699
	.word	0x88334022
	.word	0x1C294D1B
	.word	0x43114019
	.word	0x043C8031
	.word	0x273F0C22
	.word	0x466146BC
	.word	0x0092400A
	.word	0x46987873
	.word	0x1C192303
	.word	0x40394647
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x04229C3B
	.word	0x46670C11
	.word	0x00894039
	.word	0x402378F4
	.word	0x70F3430B
	.word	0x46490D92
	.word	0x88B1400A
	.word	0x4315400D
	.word	0x9A3C80B5
	.word	0x46696813
	.word	0xF0A39A4A
	.word	0xF002FF25
	.word	0x0000FC41
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x6B984653
	.word	0xF7E03054
	.word	0x4654F869
	.word	0x4D366B60
	.word	0x953D1945
	.word	0x466D88A1
	.word	0x46B04E34
	.word	0x40014640
	.word	0x4C33882A
	.word	0x40101C20
	.word	0x80284308
	.word	0x0C19043B
	.word	0x4691223F
	.word	0x00894011
	.word	0x2203786E
	.word	0x40301C10
	.word	0x70684308
	.word	0x46460D9B
	.word	0x88694033
	.word	0x40081C20
	.word	0x80684318
	.word	0x04399F3B
	.word	0x464B0C08
	.word	0x00804018
	.word	0x401A78EB
	.word	0x70EA4302
	.word	0x40310D89
	.word	0x400488A8
	.word	0x80AC430C
	.word	0x2500AC02
	.word	0x46691C20
	.word	0xF0A32206
	.word	0x71A5FF1B
	.word	0x1C21983D
	.word	0xFC1EF06B
	.word	0xF06B983D
	.word	0x2101FCA5
	.word	0x06004048
	.word	0x2E000E06
	.word	0x983DD006
	.word	0xFCC8F06B
	.word	0x2101983D
	.word	0xFCD0F06B
	.word	0x68254654
	.word	0x6B826828
	.word	0x212B1C28
	.word	0xFEBEF0A3
	.word	0x6C026828
	.word	0x212B1C28
	.word	0xFEB8F0A3
	.word	0x2C001C04
	.word	0xF002D101
	.word	0x4657FBD3
	.word	0x6A816978
	.word	0xF0A34650
	.word	0x0600FEAB
	.word	0xD0092800
	.word	0x0000E0AD
	.word	0x00001C70
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0xE0246820
	.word	0x30886960
	.word	0x1C206802
	.word	0xF0A3213C
	.word	0x2E00FE99
	.word	0x1C20D004
	.word	0x22002101
	.word	0xFEB8F002
	.word	0x21A66828
	.word	0x18400049
	.word	0x1C286801
	.word	0xFE88F0A3
	.word	0x68456804
	.word	0xD00842AC
	.word	0xF7D96820
	.word	0x0600FC89
	.word	0xD0DD2800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x21D26800
	.word	0xFB96F002
	.word	0xF7DF1C20
	.word	0x903FFFA1
	.word	0x6B504652
	.word	0x00DB2382
	.word	0x993F18C0
	.word	0xFA40F7DD
	.word	0x4654903E
	.word	0x30546BA0
	.word	0xFFB8F7DF
	.word	0xA90288A2
	.word	0x46A84D37
	.word	0x40324646
	.word	0x4D36880B
	.word	0x40181C28
	.word	0x80084310
	.word	0x0C22043C
	.word	0x46B9273F
	.word	0x40024648
	.word	0x784E0092
	.word	0x1C182303
	.word	0x43104030
	.word	0x0DA47048
	.word	0x40144642
	.word	0x1C28884A
	.word	0x43204010
	.word	0x9C3B8048
	.word	0x0C100422
	.word	0x4030464E
	.word	0x78CC0080
	.word	0x43034023
	.word	0x0D9270CB
	.word	0x403A4647
	.word	0x40058888
	.word	0x808D4315
	.word	0x2400466D
	.word	0x22064668
	.word	0xFE6EF0A3
	.word	0x983E71AC
	.word	0xF06B4669
	.word	0x983EFB71
	.word	0xFBF8F06B
	.word	0x40482101
	.word	0x0E060600
	.word	0xD0062E00
	.word	0xF06B983E
	.word	0x983EFC1B
	.word	0xF06B2101
	.word	0x4650FC23
	.word	0x9C3F6805
	.word	0x6828342E
	.word	0x1C286B82
	.word	0xF0A31C21
	.word	0x6828FE0F
	.word	0x1C286C02
	.word	0xF0A31C21
	.word	0x1C04FE09
	.word	0xD1012C00
	.word	0xFB24F002
	.word	0x69484651
	.word	0x46506A81
	.word	0xFDFCF0A3
	.word	0x28000600
	.word	0x6960D00A
	.word	0x1C206A01
	.word	0xFDF4F0A3
	.word	0xFB14F002
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x30886960
	.word	0x1C206802
	.word	0xF0A3213C
	.word	0x983EFDE9
	.word	0xFD22F06B
	.word	0x28000600
	.word	0x1C20D002
	.word	0xE0072107
	.word	0xF06B983E
	.word	0x0600FD15
	.word	0xD0082800
	.word	0x21061C20
	.word	0xF0022200
	.word	0xF002FDFB
	.word	0x6824FAF3
	.word	0x2E00E01D
	.word	0x1C20D004
	.word	0x22002101
	.word	0xFDF0F002
	.word	0x22A66828
	.word	0x18800052
	.word	0x1C286801
	.word	0xFDC0F0A3
	.word	0x68456804
	.word	0xD00842AC
	.word	0xF7D96820
	.word	0x0600FBC1
	.word	0xD0E42800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x983E6804
	.word	0xF8BCF06C
	.word	0x280121A5
	.word	0x21CCD100
	.word	0xF0021C20
	.word	0x4653FAC7
	.word	0x30546B98
	.word	0xFEF6F7DF
	.word	0x6B604654
	.word	0x016D25E5
	.word	0x88A21940
	.word	0x491F466E
	.word	0x464B4689
	.word	0x8833401A
	.word	0x1C294D1D
	.word	0x43114019
	.word	0x043C8031
	.word	0x273F0C22
	.word	0x466146BC
	.word	0x0092400A
	.word	0x46987873
	.word	0x1C192303
	.word	0x40394647
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x04229C3B
	.word	0x46670C11
	.word	0x00894039
	.word	0x402378F4
	.word	0x70F3430B
	.word	0x46490D92
	.word	0x88B1400A
	.word	0x4315400D
	.word	0x466980B5
	.word	0xFCFCF7E0
	.word	0x68104652
	.word	0x6B8A6801
	.word	0xF0A3214A
	.word	0xF002FD61
	.word	0x0000FA7F
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x32884652
	.word	0x68D16850
	.word	0x60501840
	.word	0x69116890
	.word	0x60901840
	.word	0x4B046990
	.word	0x619018C0
	.word	0x18096951
	.word	0xDD032900
	.word	0xE0046151
	.size func_0802EE80, .-func_0802EE80

@ ============================================================
@ sub_0802F640   no stan match   ours 0x0802F640 (rom 0x02F640)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802F640
	.type sub_0802F640, %function
sub_0802F640:
	push	{r1, r2, r4, r6, lr}
	.word	0x61502000
	.word	0x21006190
	.word	0x8CA04654
	.word	0xD1002800
	.word	0x29002101
	.word	0xF002D101
	.word	0x2000FB22
	.word	0x70289D4F
	.word	0x6BB14656
	.word	0x46683154
	.word	0xFE02F7DF
	.word	0x30546BB0
	.word	0xFDB6F7DF
	.word	0x34A84654
	.word	0x6BB06020
	.word	0xF7DF3054
	.word	0x4651FE71
	.word	0x700831B0
	.word	0x1C256820
	.word	0xD0022800
	.word	0xD00F2801
	.word	0x4657E01C
	.word	0x31546BB9
	.word	0x1C20AC01
	.word	0xFDA2F7DF
	.word	0xF7DE1C20
	.word	0x4651FAF3
	.word	0x600831AC
	.word	0xE00E1C27
	.word	0x6B884651
	.word	0xF7DF3054
	.word	0x1C01FDBB
	.word	0x30424668
	.word	0xF7DE7001
	.word	0x4651FC33
	.word	0x600831AC
	.word	0x4652AF01
	.word	0x30546B90
	.word	0xFE48F7DF
	.word	0x28016828
	.word	0x4650D108
	.word	0x680030AC
	.word	0xD1032835
	.word	0x6B984653
	.word	0xFB0AF7DF
	.word	0xF7FA4650
	.word	0x4654FF37
	.word	0x5F63250A
	.word	0x5E26200E
	.word	0x465046B1
	.word	0x78003020
	.word	0x28011C01
	.word	0x2801D00C
	.word	0x2800DC02
	.word	0xE00ED005
	.word	0xD0092902
	.word	0xD0092903
	.word	0x2114E009
	.word	0xE0064489
	.word	0x42522214
	.word	0xE0024491
	.word	0xE0003B14
	.word	0x46543314
	.word	0x4D1E88A1
	.word	0x40311C2E
	.word	0x4C1D883A
	.word	0x40101C20
	.word	0x80384308
	.word	0x0C19041B
	.word	0x4680203F
	.word	0x00894001
	.word	0x2203787D
	.word	0x40281C10
	.word	0x70784308
	.word	0x40330D9B
	.word	0x1C208879
	.word	0x43184008
	.word	0x464B8078
	.word	0x0C080419
	.word	0x40284645
	.word	0x78FB0080
	.word	0x4302401A
	.word	0x0D8970FA
	.word	0x88B84031
	.word	0x430C4004
	.word	0x465680BC
	.word	0x68016830
	.word	0x005222AC
	.word	0x680B1889
	.word	0x466A1C39
	.word	0xFC90F0A3
	.word	0x31C54651
	.word	0xF0027008
	.word	0x0000FA74
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x313D4651
	.word	0x38017808
	.word	0x06007008
	.word	0x2D000E05
	.word	0xF002D001
	.word	0x9B4FFA64
	.word	0x313D701D
	.word	0x70082001
	.word	0xF7FA4650
	.word	0x4656FEC1
	.word	0x1C206BB4
	.word	0xF7DE305C
	.word	0x1C01F9FD
	.word	0xF7DE1C20
	.word	0x1C01FE99
	.word	0x30434668
	.word	0xF7DE7001
	.word	0x284CF983
	.word	0xF002D101
	.word	0x284CF8B8
	.word	0x284BDC03
	.word	0xF002D01A
	.word	0x284DFA42
	.word	0xF002D001
	.word	0x4657FA3E
	.word	0xF7DE6BB8
	.word	0x2864FE57
	.word	0xF002D101
	.word	0x6838FA36
	.word	0x21A06803
	.word	0x185B0049
	.word	0x4A02A911
	.word	0x604D9211
	.word	0xE0A3681B
	.word	0x000003DF
	.word	0x46514668
	.word	0xF9E8F7F0
	.word	0x34204654
	.word	0xA8137822
	.word	0xF7FB4651
	.word	0x9813F863
	.word	0x90159914
	.word	0xAA159116
	.word	0x68184653
	.word	0x269A6801
	.word	0x19890076
	.word	0x4669680B
	.word	0xFC26F0A3
	.word	0x1E581C03
	.word	0xD8212829
	.word	0x68384657
	.word	0x22966801
	.word	0x18890052
	.word	0x1C19680A
	.word	0xFC16F0A3
	.word	0x2A001C02
	.word	0xF002D101
	.word	0x6950F9FC
	.word	0x1C106B41
	.word	0xFC0AF0A3
	.word	0x2B001C03
	.word	0xF002D101
	.word	0x6838F9F2
	.word	0x24A06802
	.word	0x19120064
	.word	0x9317A917
	.word	0xE060604D
	.word	0x28017820
	.word	0x2801D009
	.word	0x2800DC02
	.word	0xE046D016
	.word	0xD0352802
	.word	0xD0382803
	.word	0x466BE041
	.word	0x78C44668
	.word	0x888108A2
	.word	0x40294D03
	.word	0x43110189
	.word	0x4E020409
	.word	0xE0101989
	.word	0x000003FF
	.word	0xFFF00000
	.word	0x4668466B
	.word	0x08A278C4
	.word	0x4D0C8881
	.word	0x01894029
	.word	0x04094311
	.word	0x037F2780
	.word	0x0C0A19C9
	.word	0x4002203F
	.word	0x20030092
	.word	0x43104020
	.word	0x0D8970D8
	.word	0x889A4029
	.word	0x40104803
	.word	0x80984308
	.word	0x0000E013
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x01819800
	.word	0x39101409
	.word	0x9800E003
	.word	0x14090181
	.word	0x04093110
	.word	0x4A0E0989
	.word	0x430A4002
	.word	0x46689200
	.word	0xFB36F074
	.word	0xD0012802
	.word	0xF993F002
	.word	0x68084651
	.word	0x23A06802
	.word	0x18D2005B
	.word	0x4B06A919
	.word	0x93192400
	.size sub_0802F640, .-sub_0802F640

@ ============================================================
@ sub_0802F990   stan 0x0802FBFC   ours 0x0802F990 (rom 0x02F990)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0802F990
	.type sub_0802F990, %function
sub_0802F990:
	str	r4, [r1, #4]
	ldr	r3, [r2]
	movs	r2, #0
	bl	sub_080D30D0
	bl	sub_08031CA2
	movs	r0, r0
	lsls	r7, r7, #0xf
	.word	0x0000034F
	.word	0x46542100
	.word	0x28008CA0
	.word	0x2101D100
	.word	0x2B001C0B
	.word	0xF001D101
	.word	0x4651F8F0
	.word	0x20003178
	.word	0x23007008
	.word	0x88AA4655
	.word	0x2A339158
	.word	0x4815DD03
	.word	0xDC004282
	.word	0x1C1E2301
	.word	0x303F4650
	.word	0x1C077801
	.word	0xDB332900
	.word	0xDD032901
	.word	0xDC2F2904
	.word	0xDB2D2903
	.word	0x6801480D
	.word	0x46506842
	.word	0xFFE0F7FA
	.word	0x30B24650
	.word	0x21007803
	.word	0x382B1C18
	.word	0xD800281A
	.word	0x29002101
	.word	0x4651D00C
	.word	0x68016808
	.word	0x1C196C0A
	.word	0xFB54F0A3
	.word	0xE0041C04
	.word	0x00000233
	.word	0x080F09D0
	.word	0x2C002400
	.word	0x6960D00C
	.word	0x1C206C41
	.word	0xFB44F0A3
	.word	0x28000600
	.word	0x6960D004
	.word	0x1C206E41
	.word	0xFB3CF0A3
	.word	0x6B944652
	.word	0x305C1C20
	.word	0xF8CAF7DE
	.word	0x1C201C01
	.word	0xFD66F7DE
	.word	0xA81B1C01
	.word	0xF7DE7001
	.word	0x2815F851
	.word	0x282DD002
	.word	0xE05AD030
	.word	0x6B584653
	.word	0x01A424D2
	.word	0x21151900
	.word	0xFA32F06C
	.word	0x28000600
	.word	0x4650D04F
	.word	0x466C6B85
	.word	0x1C20346D
	.word	0xF7DE2116
	.word	0x7821F837
	.word	0x22014668
	.word	0xF88CF7DE
	.word	0x1C28355C
	.word	0x22024669
	.word	0xFB4CF0A3
	.word	0x68084651
	.word	0x23A06802
	.word	0x18D2005B
	.word	0x4B04A91C
	.word	0x931C2400
	.word	0x6813604C
	.word	0xF0A32200
	.word	0xE02CFAFF
	.word	0x000003DE
	.word	0x6B604654
	.word	0x01AD25D2
	.word	0x212D1940
	.word	0xFA02F06C
	.word	0x28000600
	.word	0x6BA5D01F
	.word	0x1C20AC1E
	.word	0xF7DE212E
	.word	0x7821F809
	.word	0x22014668
	.word	0xF85EF7DE
	.word	0x1C28355C
	.word	0x22024669
	.word	0xFB1EF0A3
	.word	0x68084651
	.word	0x23A06802
	.word	0x18D2005B
	.word	0x4B09A91F
	.word	0x931F2400
	.word	0x6813604C
	.word	0xF0A32200
	.word	0x7838FAD1
	.word	0xD901280D
	.word	0xFF6CF001
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x000003DE
	.word	0x0802FB4C
	.word	0x0802FB84
	.word	0x0802FC5E
	.word	0x0802FD7C
	.word	0x0802FE76
	.word	0x0802FFF4
	.word	0x08030320
	.word	0x08030784
	.word	0x0803083A
	.word	0x080305A0
	.word	0x0803096A
	.word	0x080309BE
	.word	0x08030A9C
	.word	0x08030B68
	.word	0x080308EE
	.word	0x46544808
	.word	0x465164A0
	.word	0x2001314E
	.word	0x46507008
	.word	0x78003040
	.word	0xD85D2806
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x080F0A90
	.word	0x0802FBB0
	.word	0x0802FBCC
	.word	0x0802FBE0
	.word	0x0802FBF4
	.word	0x0802FC08
	.word	0x0802FC1C
	.word	0x0802FC30
	.word	0x0802FC44
	.word	0x304C4650
	.word	0x70012103
	.word	0x70013001
	.word	0x314F4651
	.word	0xE03A2001
	.word	0x314C4651
	.word	0x70082002
	.word	0x20043101
	.word	0x31027008
	.word	0xE0302001
	.word	0x314C4651
	.word	0x70082000
	.word	0x20053101
	.word	0x31027008
	.word	0xE0262001
	.word	0x314C4651
	.word	0x70082000
	.word	0x20083101
	.word	0x31027008
	.word	0xE01C2001
	.word	0x314C4651
	.word	0x70082000
	.word	0x20183101
	.word	0x31027008
	.word	0xE0122002
	.word	0x314C4651
	.word	0x70082000
	.word	0x20503101
	.word	0x31027008
	.word	0xE0082003
	.word	0x314C4651
	.word	0x70082000
	.word	0x20E03101
	.word	0x31027008
	.word	0x70082004
	.word	0xF001201C
	.word	0x4650FDCA
	.word	0x78013040
	.word	0x29049050
	.word	0x4656D90C
	.word	0x68036830
	.word	0x88B133F0
	.word	0x783A9F50
	.word	0xF0A3681B
	.word	0x9958FA29
	.word	0xE05C7008
	.word	0x230A4652
	.word	0x250E5ED4
	.word	0x46505F57
	.word	0x78003020
	.word	0xD0092801
	.word	0xDC022801
	.word	0xD0072800
	.word	0x2802E00B
	.word	0x2803D006
	.word	0xE006D006
	.word	0xE0043F10
	.word	0xE0023710
	.word	0xE0003C10
	.word	0x46563410
	.word	0x68016830
	.word	0x914031D0
	.word	0x466E88B2
	.word	0x46894929
	.word	0x401A464B
	.word	0x4D288833
	.word	0x40191C29
	.word	0x80314311
	.word	0x0C220424
	.word	0x468C213F
	.word	0x0092400A
	.word	0x78729261
	.word	0x23034690
	.word	0x46421C19
	.word	0x9A614011
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x0C11043A
	.word	0x40214664
	.word	0x78F40089
	.word	0x430B4023
	.word	0x0D9270F3
	.word	0x403A464F
	.word	0x400D88B1
	.word	0x80B54315
	.word	0x780A9950
	.word	0x68239C40
	.word	0xF0A34669
	.word	0x9D58F9CB
	.word	0x46567028
	.word	0x4F0D6B70
	.word	0x780019C0
	.word	0xD10D2800
	.word	0x21026BB0
	.word	0xFEDCF7DE
	.word	0x99581C02
	.word	0x21327808
	.word	0xD0002800
	.word	0x1C102164
	.word	0xF900F7DF
	.word	0xF0012000
	.word	0x0000FF98
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
	.word	0x314A4651
	.word	0x70082000
	.word	0x70083101
	.word	0x30404650
	.word	0x28067800
	.word	0x0080D86E
	.word	0x18404901
	.word	0x46876800
	.word	0x0802FDA0
	.word	0x0802FDBC
	.word	0x0802FDCE
	.word	0x0802FDEC
	.word	0x0802FE06
	.word	0x0802FE22
	.word	0x0802FE3C
	.word	0x0802FE56
	.word	0x30484650
	.word	0x21012200
	.word	0x30017001
	.word	0x30037002
	.word	0x4650E025
	.word	0x21013048
	.word	0x46527001
	.word	0x20FF3249
	.word	0x46507010
	.word	0x7001304C
	.word	0x314D4651
	.word	0xE0402003
	.word	0x31484651
	.word	0x70082001
	.word	0x20FF3101
	.word	0x31037008
	.word	0x70082002
	.word	0x20033101
	.word	0x4651E033
	.word	0x20013148
	.word	0x31017008
	.word	0x700820FF
	.word	0x304C4650
	.word	0x70012103
	.word	0x70013001
	.word	0x4651E026
	.word	0x20013148
	.word	0x31017008
	.word	0x700820FE
	.word	0x20033103
	.word	0x31017008
	.word	0xE0182005
	.word	0x31484651
	.word	0x70082001
	.word	0x20FA3101
	.word	0x31037008
	.word	0x70082006
	.word	0x200D3101
	.word	0x4651E00B
	.word	0x20013148
	.word	0x31017008
	.word	0x700820F6
	.word	0x200C3103
	.word	0x31017008
	.word	0x70082015
	.word	0xF001201A
	.word	0x2E00FED1
	.word	0x4655D070
	.word	0x5FAC260A
	.word	0x5E2F200E
	.word	0x30204650
	.word	0x1C017800
	.word	0xD0092801
	.word	0xDC022801
	.word	0xD0072800
	.word	0x2902E00B
	.word	0x2903D006
	.word	0xE006D006
	.word	0xE0043F10
	.word	0xE0023710
	.word	0xE0003C10
	.word	0x46513410
	.word	0x68016808
	.word	0x914131C8
	.word	0x889A4653
	.word	0x4D23466E
	.word	0x464946A9
	.word	0x8833400A
	.word	0x1C294D21
	.word	0x43114019
	.word	0x04248031
	.word	0x233F0C22
	.word	0x401A469C
	.word	0x92610092
	.word	0x46887871
	.word	0x1C192303
	.word	0x40114642
	.word	0x43119A61
	.word	0x0DA47071
	.word	0x400C4649
	.word	0x1C298872
	.word	0x43214011
	.word	0x043A8071
	.word	0x46640C11
	.word	0x00894021
	.word	0x402378F4
	.word	0x70F3430B
	.word	0x464F0D92
	.word	0x88B1403A
	.word	0x4315400D
	.word	0xAC2180B5
	.word	0x680B9941
	.word	0x1C224669
	.word	0xF8CEF0A3
	.word	0x70109A58
	.word	0x6B584653
	.word	0x19404D06
	.word	0x28007800
	.word	0xE0CBD000
	.word	0x21006B98
	.word	0x0000E0BC
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
	.word	0x30484650
	.word	0x30087006
	.word	0x80062400
	.word	0x70043002
	.word	0x68384657
	.word	0x31F46801
	.word	0xF0A36809
	.word	0x490CF8A7
	.word	0x32404652
	.word	0x18407810
	.word	0x46517800
	.word	0x70083149
	.word	0x28047810
	.word	0x4650D80E
	.word	0x7004304A
	.word	0x70043001
	.word	0x21013001
	.word	0x30017001
	.word	0x30017004
	.word	0xE0207004
	.word	0x080F09D8
	.word	0xD80E2805
	.word	0x304A4650
	.word	0x46517004
	.word	0x2001314B
	.word	0x31017008
	.word	0x31017008
	.word	0x46507008
	.word	0x7004304E
	.word	0x2806E00D
	.word	0x4651D80B
	.word	0x2001314A
	.word	0x31017008
	.word	0x31017008
	.word	0x31017008
	.word	0x31017008
	.word	0x20197008
	.word	0xFD0FF001
	.word	0xD1002E00
	.word	0x4652E07E
	.word	0x5ED4230A
	.word	0x5F57250E
	.word	0x30204650
	.word	0x1C017800
	.word	0xD0092801
	.word	0xDC022801
	.word	0xD0072800
	.word	0x2902E00B
	.word	0x2903D006
	.word	0xE006D006
	.word	0xE0043F10
	.word	0xE0023710
	.word	0xE0003C10
	.word	0x46563410
	.word	0x68016830
	.word	0x914231CC
	.word	0x466E88B2
	.word	0x4689492A
	.word	0x401A464B
	.word	0x4D298833
	.word	0x40191C29
	.word	0x80314311
	.word	0x0C220424
	.word	0x468C213F
	.word	0x0092400A
	.word	0x78729261
	.word	0x23034690
	.word	0x46421C19
	.word	0x9A614011
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x0C11043A
	.word	0x40214664
	.word	0x78F40089
	.word	0x430B4023
	.word	0x0D9270F3
	.word	0x403A464F
	.word	0x400D88B1
	.word	0x80B54315
	.word	0x9942AC22
	.word	0x4669680B
	.word	0xF0A31C22
	.word	0x9A58F80F
	.word	0x46537010
	.word	0x4D0E6B58
	.word	0x78001940
	.word	0xD10D2800
	.word	0x21036B98
	.word	0xFD20F7DE
	.word	0x9E581C02
	.word	0x21327830
	.word	0xD0002800
	.word	0x1C102164
	.word	0xFF44F7DE
	.word	0x46506821
	.word	0xFC08F7F5
	.word	0xFDDBF001
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
	.word	0x30404650
	.word	0x90507801
	.word	0xD1082906
	.word	0x68384657
	.word	0x33EC6803
	.word	0x9C5088B9
	.word	0x681B7822
	.word	0x2905E0EE
	.word	0xE091D000
	.word	0x46562100
	.word	0x964E3620
	.word	0x46B8AF23
	.word	0x46C1466F
	.word	0x1F0A2000
	.word	0x3101924B
	.word	0x9243914C
	.word	0x46433001
	.word	0x9C436018
	.word	0x606C464D
	.word	0x78319E4E
	.word	0x2901904D
	.word	0x2901D00E
	.word	0x2900DC02
	.word	0xE017D003
	.word	0xD0102902
	.word	0x4640E014
	.word	0x9A436801
	.word	0x601A464B
	.word	0xE00D6059
	.word	0x68214644
	.word	0x42689D4B
	.word	0x6030464E
	.word	0x60704248
	.word	0x4641E004
	.word	0x42406808
	.word	0x6010464A
	.word	0x68184653
	.word	0x36C46806
	.word	0x889C46B4
	.word	0x5F59250A
	.word	0x68334646
	.word	0x260E4655
	.word	0x464E5FAA
	.word	0x011B6875
	.word	0x012D185B
	.word	0x492218AD
	.word	0x883A400C
	.word	0x40114921
	.word	0x80394321
	.word	0x0C1A041B
	.word	0x4022243F
	.word	0x787C0092
	.word	0x40212103
	.word	0x70794311
	.word	0x4E190D9B
	.word	0x887A4033
	.word	0x40114918
	.word	0x80794319
	.word	0x0C2A042D
	.word	0x400A213F
	.word	0x78FB0092
	.word	0x40192103
	.word	0x70F94311
	.word	0x40350DAD
	.word	0x491088BA
	.word	0x43294011
	.word	0x9B5080B9
	.word	0x4664781A
	.word	0x46696823
	.word	0xFF60F0A2
	.word	0x78299D58
	.word	0x430A424A
	.word	0x0E000600
	.word	0x43014241
	.word	0x0FC94311
	.word	0x984D7029
	.word	0xDD852808
	.word	0x2908994C
	.word	0xE77BDC00
	.word	0x0000E062
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x270A4656
	.word	0x200E5FF4
	.word	0x46505E37
	.word	0x78003020
	.word	0xD0092801
	.word	0xDC022801
	.word	0xD0072800
	.word	0x2802E00B
	.word	0x2803D006
	.word	0xE006D006
	.word	0xE0043F10
	.word	0xE0023710
	.word	0xE0003C10
	.word	0x46513410
	.word	0x68016808
	.word	0x914431C4
	.word	0x889A4653
	.word	0x4D23466E
	.word	0x464946A9
	.word	0x8833400A
	.word	0x1C294D21
	.word	0x43114019
	.word	0x04248031
	.word	0x233F0C22
	.word	0x401A469C
	.word	0x92610092
	.word	0x46887871
	.word	0x1C192303
	.word	0x40114642
	.word	0x43119A61
	.word	0x0DA47071
	.word	0x400C4649
	.word	0x1C298872
	.word	0x43214011
	.word	0x043A8071
	.word	0x46640C11
	.word	0x00894021
	.word	0x402378F4
	.word	0x70F3430B
	.word	0x464F0D92
	.word	0x88B1403A
	.word	0x4315400D
	.word	0x995080B5
	.word	0x9C44780A
	.word	0x46696823
	.word	0xFEECF0A2
	.word	0x70289D58
	.word	0x6B704656
	.word	0x19C04F06
	.word	0x28007800
	.word	0xE52DD000
	.word	0x21036BB0
	.word	0x0000E51E
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
	.word	0x32884652
	.word	0x68D16850
	.word	0x60501840
	.word	0x69116890
	.word	0x60901840
	.word	0x4B046990
	.word	0x619018C0
	.word	0x18096951
	.word	0xDD032900
	.word	0xE0046151
	.word	0xFFFFC7D7
	.word	0x61502000
	.word	0x46546190
	.word	0x944588A4
	.word	0x260A4655
	.word	0x46A85FAD
	.word	0x200E4657
	.word	0x46505E3E
	.word	0x78003020
	.word	0x28011C01
	.word	0x2801D00B
	.word	0x2800DC02
	.word	0xE00ED005
	.word	0xD0062902
	.word	0xD0082903
	.word	0x3630E009
	.word	0x3E30E007
	.word	0x2130E005
	.word	0x44884249
	.word	0x2230E001
	.word	0x46534490
	.word	0x4699681B
	.word	0x46686819
	.word	0x46496B4B
	.word	0xF0A29A45
	.word	0x4669FE91
	.word	0x10EC4645
	.word	0x9A0010F3
	.word	0x2A008908
	.word	0x4284D010
	.word	0x8949D80E
	.word	0xD80B428B
	.word	0x43589901
	.word	0x29001900
	.word	0x1808D001
	.word	0x00807800
	.word	0xE0021810
	.word	0xE0316820
	.word	0x28002000
	.word	0xE0C1D100
	.word	0x07806800
	.word	0xDB002800
	.word	0x464FE0BC
	.word	0x21A66838
	.word	0x18400049
	.word	0x46486801
	.word	0xFE62F0A2
	.word	0x68456804
	.word	0x32544652
	.word	0xAF049256
	.word	0x041B4643
	.word	0x0436935B
	.word	0x466E965C
	.word	0x96593694
	.word	0x4680A806
	.word	0x31604651
	.word	0x42AC9157
	.word	0x6820D008
	.word	0xFC52F7D8
	.word	0x28000600
	.word	0x3404D0D0
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7D8216D
	.word	0x2600FB95
	.word	0x80169A56
	.word	0x1C1C4B3C
	.word	0x40259D45
	.word	0x4B3B8839
	.word	0x40081C18
	.word	0x80384328
	.word	0x0C01985B
	.word	0x4029253F
	.word	0x787A0089
	.word	0x40102003
	.word	0x70784308
	.word	0x0D919A5B
	.word	0x887A4021
	.word	0x40101C18
	.word	0x80784308
	.word	0x0C01985C
	.word	0x00894029
	.word	0x200378FA
	.word	0x43084010
	.word	0x995C70F8
	.word	0x40200D88
	.word	0x400B88B9
	.word	0x80BB4303
	.word	0x6810464A
	.word	0x005B23A2
	.word	0x680118C0
	.word	0xF0A24648
	.word	0x1C02FE07
	.word	0x9859320A
	.word	0xF0731C39
	.word	0xA825FA01
	.word	0x68006841
	.word	0x65A04654
	.word	0x481E65E1
	.word	0x46459006
	.word	0xA80880AE
	.word	0xFD76F7DE
	.word	0x736E732E
	.word	0x6128203B
	.word	0x9957752E
	.word	0xC88C4640
	.word	0xC870C18C
	.word	0x4657C170
	.word	0x28006DF8
	.word	0x6B78D12C
	.word	0x18404913
	.word	0x24037800
	.word	0x2C004004
	.word	0xF0A0D124
	.word	0x1100FA45
	.word	0x400821FF
	.word	0xDC1D2801
	.word	0x681A464B
	.word	0x006D25A0
	.word	0xA9271952
	.word	0x6008480A
	.word	0x6813604C
	.word	0x22004648
	.word	0xFDCCF0A2
	.word	0x9E4F2700
	.word	0xF0017037
	.word	0x0000FAE5
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x080F06E0
	.word	0x0000218B
	.word	0x00000331
	.word	0x994F201E
	.word	0x46507008
	.word	0x220021A0
	.word	0xFE76F7F9
	.word	0xFB9BF001
	.word	0x480BAC04
	.word	0x25009004
	.word	0x80A02000
	.word	0xF7DEA806
	.word	0x7325FD27
	.word	0x203B7365
	.word	0x75256120
	.word	0x30604650
	.word	0xC02CCC2C
	.word	0xC0C2CCC2
	.word	0x9A4F2020
	.word	0xE3A17010
	.word	0x080F06E0
	.word	0x6B9C4653
	.word	0x305C1C20
	.word	0xFB22F7DD
	.word	0x1C201C01
	.word	0xFFBEF7DD
	.word	0xA8291C01
	.word	0xF7DD7001
	.word	0x2844FAA9
	.word	0x2000D16C
	.word	0x34A5466C
	.word	0x466F945A
	.word	0x46A92500
	.word	0x965E0106
	.word	0x905D3001
	.word	0x6B844650
	.word	0x305C1C20
	.word	0xFB06F7DD
	.word	0x1C201C01
	.word	0xFFA2F7DD
	.word	0x7008995A
	.word	0x30A54668
	.word	0xFA8CF7DD
	.word	0xFEBCF7F3
	.word	0x46531C02
	.word	0x68046818
	.word	0x25DC46A0
	.word	0x889D44A8
	.word	0x5F99260A
	.word	0x5F1E240E
	.word	0x011C464B
	.word	0x3C101864
	.word	0x198E995E
	.word	0x4B1C3E10
	.word	0x883B401D
	.word	0x4019491B
	.word	0x80394329
	.word	0x0C230424
	.word	0x402B253F
	.word	0x787D009B
	.word	0x40292103
	.word	0x70794319
	.word	0x49130DA4
	.word	0x887B400C
	.word	0x40194912
	.word	0x80794321
	.word	0x0C330436
	.word	0x4023243F
	.word	0x78FC009B
	.word	0x40212103
	.word	0x70F94319
	.word	0x4D0A0DB6
	.word	0x88BB402E
	.word	0x40194909
	.word	0x80B94331
	.word	0x68334646
	.word	0xF0A24669
	.word	0x2001FD27
	.word	0x46494481
	.word	0xDDA52902
	.word	0x2802985D
	.word	0xE06ADD9C
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x6B944652
	.word	0x305C1C20
	.word	0xFAA4F7DD
	.word	0x1C201C01
	.word	0xFF40F7DD
	.word	0x46681C01
	.word	0x700130A6
	.word	0xFA2AF7DD
	.word	0xFE5AF7F3
	.word	0x20009046
	.word	0x4B2D466F
	.word	0x24004699
	.word	0x010546A0
	.word	0x30019560
	.word	0x4656905F
	.word	0x68066830
	.word	0x465136DC
	.word	0x220A888C
	.word	0x46535E89
	.word	0x5E9D220E
	.word	0x01134642
	.word	0x3B10185B
	.word	0x194D9960
	.word	0x464A3D10
	.word	0x883A4014
	.word	0x4011491F
	.word	0x80394321
	.word	0x0C1A041B
	.word	0x4022243F
	.word	0x787C0092
	.word	0x40212103
	.word	0x70794311
	.word	0x46490D9B
	.word	0x887A400B
	.word	0x40114916
	.word	0x80794319
	.word	0x0C2A042D
	.word	0x401A233F
	.word	0x78FB0092
	.word	0x40192103
	.word	0x70F94311
	.word	0x464C0DAD
	.word	0x88BA4025
	.word	0x4011490D
	.word	0x80B94329
	.word	0x46696833
	.word	0xF0A29A46
	.word	0x2501FCBB
	.word	0x464644A8
	.word	0xDDB82E02
	.word	0x2802985F
	.word	0x4657DDAF
	.word	0x305C6BB8
	.word	0xF7DD2101
	.word	0xF001FA7B
	.word	0x0000F94B
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x46902203
	.word	0x31B24651
	.word	0x2200780B
	.word	0x382B1C18
	.word	0x281A1C0C
	.word	0x2201D800
	.word	0xD0082A00
	.word	0x68284655
	.word	0x6C0A6801
	.word	0xF0A21C19
	.word	0x1C05FC8F
	.word	0x2500E000
	.word	0xD0272D00
	.word	0x6C816968
	.word	0xF0A21C28
	.word	0x0600FC83
	.word	0xD01F2800
	.word	0x6B704656
	.word	0x00FF27BE
	.word	0xF7DC19C0
	.word	0x1C06FC6D
	.word	0xDB152E00
	.word	0x1C047820
	.word	0x2C0F3C36
	.word	0x6968D810
	.word	0x1C286E81
	.word	0xFC6CF0A2
	.word	0x6B484651
	.word	0x1C3119C0
	.word	0xF7DD1C22
	.word	0x4650F823
	.word	0x700430B1
	.word	0x46902201
	.word	0x68184653
	.word	0x24A06802
	.word	0x19120064
	.word	0x2400A92A
	.word	0x600D4645
	.word	0x6813604C
	.word	0xF0A22200
	.word	0x4656FC55
	.word	0x305C6BB0
	.word	0xF7DD2101
	.word	0x9F4FFA1D
	.word	0xF001703C
	.word	0x2003FA34
	.word	0x46514680
	.word	0x780B31B2
	.word	0x1C182200
	.word	0x1C0C382B
	.word	0xD800281A
	.word	0x2A002201
	.word	0x4651D008
	.word	0x68016808
	.word	0x1C196C0A
	.word	0xFC34F0A2
	.word	0xE0001C05
	.word	0x2D002500
	.word	0x6968D027
	.word	0x1C286CC1
	.word	0xFC28F0A2
	.word	0x28000600
	.word	0x4652D01F
	.word	0x27BE6B50
	.word	0x19C000FF
	.word	0xFC12F7DC
	.word	0x2E001C06
	.word	0x7820DB15
	.word	0x3C361C04
	.word	0xD8102C0F
	.word	0x6EC16968
	.word	0xF0A21C28
	.word	0x4653FC11
	.word	0x19C06B58
	.word	0x1C221C31
	.word	0xFFC8F7DC
	.word	0x30B14650
	.word	0x24017004
	.word	0x465546A0
	.word	0x68026828
	.word	0x007626A0
	.word	0xA92C1992
	.word	0x46472400
	.word	0x604C600F
	.word	0x22006813
	.word	0xFBFAF0A2
	.word	0x305C6BA8
	.word	0xF7DD2101
	.word	0x984FF9C3
	.word	0xF0017004
	.word	0x2503F9DA
	.word	0x30B24650
	.word	0x21007803
	.word	0x382B1C18
	.word	0xD800281A
	.word	0x29002101
	.word	0x4651D008
	.word	0x68016808
	.word	0x1C196C0A
	.word	0xFBDCF0A2
	.word	0xE0001C04
	.word	0x2C002400
	.word	0x6960D00D
	.word	0x1C206DC1
	.word	0xFBD0F0A2
	.word	0x28000600
	.word	0x6960D005
	.word	0x1C206FC1
	.word	0xFBC8F0A2
	.word	0x46522502
	.word	0x68026810
	.word	0x005B23A0
	.word	0xA92E18D2
	.word	0x600D2400
	.word	0x6813604C
	.word	0xF0A22200
	.word	0x4655FBBD
	.word	0x305C6BA8
	.word	0xF7DD2101
	.word	0x9E4FF985
	.word	0xF0017034
	.word	0x4650F99C
	.word	0x780330B2
	.word	0x1C182100
	.word	0x281A382B
	.word	0x2101D800
	.word	0xD0082900
	.word	0x68384657
	.word	0x6C0A6801
	.word	0xF0A21C19
	.word	0x1C04FB9F
	.word	0x2400E000
	.word	0xD1012C00
	.word	0xF83AF001
	.word	0x6D016960
	.word	0xF0A21C20
	.word	0x0600FB91
	.word	0xD1012800
	.word	0xF830F001
	.word	0x6F016960
	.word	0xF0A21C20
	.word	0xF001FB87
	.word	0x4650F829
	.word	0x780330B2
	.word	0x1C182100
	.word	0x281A382B
	.word	0x2101D800
	.word	0xD0082900
	.word	0x68104652
	.word	0x6C0A6801
	.word	0xF0A21C19
	.word	0x1C04FB75
	.word	0x2400E000
	.word	0xD0482C00
	.word	0x6D416960
	.word	0xF0A21C20
	.word	0x0600FB69
	.word	0xD0402800
	.word	0x6F416960
	.word	0xF0A21C20
	.word	0x211CFB61
	.word	0xD81E2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08030A1C
	.word	0x08030A34
	.word	0x08030A38
	.word	0x08030A3C
	.word	0x08030A40
	.word	0x08030A44
	.word	0x08030A48
	.word	0xE008211C
	.word	0xE006211D
	.word	0xE004211E
	.word	0xE002211F
	.word	0xE0002120
	.word	0x46532121
	.word	0xAC01695D
	.word	0xF7DD1C20
	.word	0x7821F919
	.word	0x30054668
	.word	0x02007800
	.word	0x46694308
	.word	0x78093106
	.word	0x43010409
	.word	0xF7DE4668
	.word	0x6DEBFAB9
	.word	0x46694650
	.word	0xF0A22200
	.word	0x4654FB29
	.word	0x4D056B60
	.word	0xF7DE1940
	.word	0x0600FB73
	.word	0xD1012800
	.word	0xF907F001
	.word	0xF847F001
	.word	0x00001C2C
	.word	0x30B24650
	.word	0x21007803
	.word	0x382B1C18
	.word	0xD800281A
	.word	0x29002101
	.word	0x4657D008
	.word	0x68016838
	.word	0x1C196C0A
	.word	0xFB06F0A2
	.word	0xE0001C04
	.word	0x2C002400
	.word	0x6960D03D
	.word	0x1C206D81
	.word	0xFAFAF0A2
	.word	0x28000600
	.word	0x6960D035
	.word	0x1C206F81
	.word	0xFAF2F0A2
	.word	0x28052105
	.word	0x0080D81D
	.word	0x18404901
	.word	0x46876800
	.word	0x08030AF8
	.word	0x08030B10
	.word	0x08030B14
	.word	0x08030B18
	.word	0x08030B1C
	.word	0x08030B20
	.word	0x08030B24
	.word	0xE0082105
	.word	0xE0062106
	.word	0xE0042107
	.word	0xE0022108
	.word	0xE0002109
	.word	0x4650210A
	.word	0xAC306945
	.word	0xF7DD1C20
	.word	0x7821F9FF
	.word	0xF7DE4668
	.word	0x6DEBFA73
	.word	0x46694650
	.word	0xF0A22200
	.word	0x4651FAC5
	.word	0x4A066B48
	.word	0xF7DE1880
	.word	0x0600FB0F
	.word	0xD1012800
	.word	0xF8A3F001
	.word	0xF0012000
	.word	0x0000F85B
	.word	0x00001C2C
	.word	0x46514668
	.word	0xF85CF7EF
	.word	0x242B466D
	.word	0x68304656
	.word	0x6C0A6801
	.word	0xF0A21C21
	.word	0x1C01FAA5
	.word	0xD0052900
	.word	0x6BC26948
	.word	0x1C291C08
	.word	0xFA9CF0A2
	.word	0x2C453401
	.word	0xF000D9EC
	.size sub_0802F990, .-sub_0802F990

@ ============================================================
@ sub_08030B9E   stan 0x08030E0A   ours 0x08030B9E (rom 0x030B9E)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08030B9E
	.type sub_08030B9E, %function
sub_08030B9E:
	mov	r0, sl
	adds	r0, #0x3f
	ldrb	r0, [r0]
	cmp	r0, #5
	beq	.L08030BAC
	bl	sub_08031CA2
.L08030BAC:
	mov	r2, sl
	adds	r2, #0x88
	ldr	r0, [r2, #4]
	ldr	r1, [r2, #0xc]
	adds	r0, r0, r1
	str	r0, [r2, #4]
	ldr	r0, [r2, #8]
	ldr	r1, [r2, #0x10]
	adds	r0, r0, r1
	str	r0, [r2, #8]
	ldr	r0, [r2, #0x18]
	ldr	r4, [pc, #0x14]
	adds	r0, r0, r4
	str	r0, [r2, #0x18]
	ldr	r1, [r2, #0x14]
	adds	r1, r1, r0
	cmp	r1, #0
	ble	.L08030BDC
	str	r1, [r2, #0x14]
	bl	sub_08031CA2
	movs	r0, r0
	.word	0xFFFFC7D7
.L08030BDC:
	str	r3, [r2, #0x14]
	str	r3, [r2, #0x18]
	bl	sub_08031CA2
	mov	r0, sl
	adds	r0, #0xc3
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08030CDA
	cmp	r4, #0
	beq	.L08030C04
	ldrh	r0, [r4, #4]
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L08030C04
	movs	r0, #0x20
	ldr	r6, [sp, #0x13c]
	strb	r0, [r6]
	b	.L08030CE0
.L08030C04:
	mov	r2, sl
	adds	r2, #0x58
	ldrh	r0, [r2]
	cmp	r0, #0
	bne	.L08030C12
	bl	sub_08031CA2
.L08030C12:
	mov	r1, sl
	adds	r1, #0x54
	ldrh	r0, [r1]
	adds	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldrh	r2, [r2]
	cmp	r0, r2
	beq	.L08030C2A
	bl	sub_08031CA2
.L08030C2A:
	movs	r0, #0
	strh	r0, [r1]
	mov	r0, sl
	adds	r0, #0x40
	ldrb	r0, [r0]
	movs	r4, #0x1e
	cmp	r0, #6
	bne	.L08030C3C
	movs	r4, #0x3c
.L08030C3C:
	bl	sub_080D099C
	asrs	r0, r0, #2
	movs	r1, #0x64
	bl	sub_080D0688
	cmp	r0, r4
	ble	.L08030C50
	bl	sub_08031CA2
.L08030C50:
	movs	r0, #0x1f
	ldr	r7, [sp, #0x13c]
	strb	r0, [r7]
	mov	r0, sl
	movs	r1, #0xa1
	movs	r2, #0
	bl	func_0802A254
	mov	r0, sl
	movs	r1, #2
	movs	r2, #0
	bl	sub_08032118
	mov	r1, sl
	adds	r1, #0x78
	movs	r0, #1
	strb	r0, [r1]
	bl	sub_08031CA2
	mov	r2, sl
	adds	r2, #0x54
	ldrh	r0, [r2]
	adds	r0, #1
	strh	r0, [r2]
	mov	r1, sl
	adds	r1, #0x5a
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldrh	r1, [r1]
	cmp	r0, r1
	bne	.L08030CA2
	movs	r0, #0
	strh	r0, [r2]
	movs	r0, #0x1e
	ldr	r1, [sp, #0x13c]
	strb	r0, [r1]
	mov	r0, sl
	movs	r1, #0xa0
	movs	r2, #0
	bl	func_0802A254
.L08030CA2:
	cmp	r4, #0
	bne	.L08030CAA
	bl	sub_08031CA2
.L08030CAA:
	ldrh	r0, [r4, #4]
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L08030CB8
	bl	sub_08031CA2
.L08030CB8:
	mov	r2, sl
	ldr	r1, [r2, #0x5c]
	mov	r0, sl
	adds	r0, #0x40
	ldrb	r2, [r0]
	mov	r4, sl
	ldr	r3, [r4, #0x34]
	mov	r0, sp
	bl	func_080A3984
	mov	r1, sl
	adds	r1, #0x60
	mov	r0, sp
	ldm	r0!, {r5, r6, r7}
	stm	r1!, {r5, r6, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
.L08030CDA:
	movs	r0, #0x20
	ldr	r5, [sp, #0x13c]
	strb	r0, [r5]
.L08030CE0:
	mov	r0, sl
	movs	r1, #0xa2
	movs	r2, #1
	bl	func_0802A254
	bl	sub_08031CA2
	movs	r1, #0
	mov	r6, sl
	ldrh	r0, [r6, #0x24]
	cmp	r0, #0
	bne	.L08030CFA
	movs	r1, #1
.L08030CFA:
	cmp	r1, #0
	bne	.L08030D02
	bl	sub_08031CA2
.L08030D02:
	mov	r0, sl
	bl	func_0802A56C
	mov	r7, sl
	ldr	r0, [r7, #0x34]
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08030D34
	ldr	r0, [r7, #0x38]
	movs	r1, #5
	bl	sub_0800EB0C
	adds	r2, r0, #0
	mov	r0, sl
	adds	r0, #0x78
	ldrb	r0, [r0]
	movs	r1, #0x32
	cmp	r0, #0
	beq	.L08030D2E
	movs	r1, #0x64
.L08030D2E:
	adds	r0, r2, #0
	bl	sub_0800EF68
.L08030D34:
	mov	r0, sl
	adds	r0, #0x60
	ldrb	r0, [r0, #0xc]
	cmp	r0, #0
	bne	.L08030D4C
	mov	r0, sl
	adds	r0, #0x68
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08030D54
.L08030D4C:
	movs	r0, #1
	b	.L08030D56
	.word	0x000034C4
.L08030D54:
	movs	r0, #0
.L08030D56:
	cmp	r0, #0
	bne	.L08030D5E
	bl	sub_08031B9E
.L08030D5E:
	mov	r0, sl
	adds	r0, #0x6c
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08030D74
	mov	r2, sl
	ldr	r0, [r2, #0x14]
	adds	r0, #0x80
	ldr	r1, [r0]
	bl	sub_08031C3A
.L08030D74:
	mov	r0, sl
	adds	r0, #0x6d
	ldrb	r4, [r0]
	cmp	r4, #0
	bne	.L08030D80
	b	.L08030EB4
.L08030D80:
	mov	r3, sl
	ldr	r0, [r3, #0x70]
	subs	r0, #0x35
	cmp	r0, #5
	bhi	.L08030DB0
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08030D98
	.word	0x08030DB0
	.word	0x08030DC4
	.word	0x08030DD2
	.word	0x08030DE4
	.word	0x08030DF4
	.word	0x08030E02
.L08030DB0:
	mov	r4, sl
	ldr	r0, [r4, #0x38]
	adds	r0, #0x54
	ldr	r1, [pc, #8]
	bl	sub_0800F4F0
	b	.L08030E0E
	.word	0x01030000
	.word	0x46550000
	.word	0x30546BA8
	.word	0xF7DE2107
	.word	0xE01DFB90
	.word	0x6BB04656
	.word	0x49013054
	.word	0xFB89F7DE
	.word	0x0141E016
	.word	0x46570000
	.word	0x30546BB8
	.word	0x00492185
	.word	0xFB7FF7DE
	.word	0x4651E00C
	.word	0x30546B88
	.word	0xF7DE2169
	.word	0xE005FB78
	.word	0x6B904652
	.word	0x21FF3054
	.word	0xFB71F7DE
.L08030E0E:
	mov	r0, sl
	bl	func_0802A31C
	movs	r4, #0
	movs	r0, #0x21
	ldr	r3, [sp, #0x13c]
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x20
	ldrb	r3, [r0]
	cmp	r3, #1
	beq	.L08030E62
	cmp	r3, #1
	bgt	.L08030E30
	cmp	r3, #0
	beq	.L08030E74
	b	.L08030E86
.L08030E30:
	cmp	r3, #2
	beq	.L08030E3A
	cmp	r3, #3
	beq	.L08030E50
	b	.L08030E86
.L08030E3A:
	mov	r0, sl
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	b	.L08030E84
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08030E50:
	mov	r0, sl
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	b	.L08030E84
.L08030E62:
	mov	r0, sl
	adds	r0, #0x88
	ldr	r1, [pc, #8]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r4, [r0, #4]
	b	.L08030E82
	.word	0xFFF60000
.L08030E74:
	mov	r0, sl
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r3, [r0, #4]
.L08030E82:
	str	r1, [r0, #8]
.L08030E84:
	str	r2, [r0, #0x14]
.L08030E86:
	mov	r4, sl
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r5, #0xa6
	lsls	r5, r5, #1
	adds	r1, r1, r5
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08030F72
.L08030EA0:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08030F30
	adds	r4, #4
	cmp	r4, r5
	bne	.L08030EA0
	b	.L08030F72
.L08030EB4:
	mov	r0, sl
	adds	r0, #0x68
	bl	sub_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08030F80
	mov	r6, sl
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	ldr	r1, [r6, #0x68]
	str	r1, [sp]
	bl	sub_0800F3F8
	mov	r0, sl
	bl	func_0802A31C
	movs	r0, #0x21
	ldr	r7, [sp, #0x13c]
	strb	r0, [r7]
	mov	r0, sl
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L08030F22
	cmp	r0, #1
	bgt	.L08030EF0
	cmp	r0, #0
	beq	.L08030F34
	b	.L08030F46
.L08030EF0:
	cmp	r0, #2
	beq	.L08030EFA
	cmp	r0, #3
	beq	.L08030F10
	b	.L08030F46
.L08030EFA:
	mov	r0, sl
	adds	r0, #0x88
	ldr	r1, [pc, #0xc]
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	b	.L08030F44
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08030F10:
	mov	r0, sl
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r1, [r0, #4]
	str	r4, [r0, #8]
	b	.L08030F44
.L08030F22:
	mov	r0, sl
	adds	r0, #0x88
	ldr	r1, [pc, #4]
	b	.L08030F3C
	.word	0x00000000
	.byte	0xF6
	.byte	0xFF
.L08030F30:
	ldr	r0, [r4]
	b	.L08030F76
.L08030F34:
	mov	r0, sl
	adds	r0, #0x88
	movs	r1, #0xa0
	lsls	r1, r1, #0xc
.L08030F3C:
	movs	r2, #0xc0
	lsls	r2, r2, #0xc
	str	r4, [r0, #4]
	str	r1, [r0, #8]
.L08030F44:
	str	r2, [r0, #0x14]
.L08030F46:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	sub_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L08030F72
.L08030F60:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08030F30
	adds	r4, #4
	cmp	r4, r5
	bne	.L08030F60
.L08030F72:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L08030F76:
	movs	r1, #0x6a
	bl	func_08008B74
	bl	sub_08031CA2
.L08030F80:
	ldr	r3, [sp, #0x13c]
	strb	r4, [r3]
	bl	sub_08031CA2
	movs	r1, #0
	mov	r5, sl
	ldrh	r0, [r5, #0x24]
	cmp	r0, #0
	bne	.L08030F94
	movs	r1, #1
.L08030F94:
	cmp	r1, #0
	bne	.L08030F9C
	bl	sub_08031CA2
.L08030F9C:
	mov	r6, sl
	ldr	r0, [r6]
	ldr	r2, [r0]
	movs	r7, #0xa0
	lsls	r7, r7, #1
	adds	r2, r2, r7
	add	r1, sp, #0xc4
	movs	r3, #0xf4
	lsls	r3, r3, #2
	movs	r4, #0
	str	r3, [r1]
	str	r4, [r1, #4]
	ldr	r3, [r2]
	movs	r2, #0
	bl	sub_080D30D0
	ldr	r0, [sp, #0x13c]
	strb	r4, [r0]
	mov	r0, sl
	adds	r0, #0x88
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	str	r4, [r0, #4]
	str	r4, [r0, #8]
	str	r1, [r0, #0x14]
	bl	sub_08031CA2
	mov	r1, sl
	ldr	r1, [r1]
	str	r1, [sp, #0x11c]
	movs	r2, #0
	str	r2, [sp, #0x120]
	mov	r3, sl
	adds	r3, #0x4a
	str	r3, [sp, #0x14c]
	mov	r4, sl
	adds	r4, #0x48
	str	r4, [sp, #0x144]
	mov	r5, sl
	adds	r5, #0x49
	str	r5, [sp, #0x148]
.L08030FEE:
	ldr	r6, [sp, #0x14c]
	ldr	r7, [sp, #0x120]
	adds	r0, r6, r7
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08030FFC
	b	.L080311E2
.L08030FFC:
	ldr	r1, [sp, #0x144]
	ldrb	r0, [r1]
	adds	r3, r0, #1
	add	r1, sp, #0xcc
	str	r3, [r1]
	adds	r2, r7, #0
	subs	r2, #2
	str	r2, [r1, #4]
	mov	r0, sl
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r4, r1, #0
	cmp	r0, #1
	beq	.L08031030
	cmp	r0, #1
	bgt	.L08031022
	cmp	r0, #0
	beq	.L08031028
	b	.L0803103E
.L08031022:
	cmp	r0, #2
	beq	.L0803103A
	b	.L0803103E
.L08031028:
	ldr	r0, [r4]
	str	r2, [r4]
	str	r0, [r4, #4]
	b	.L0803103E
.L08031030:
	rsbs	r0, r2, #0
	str	r0, [r4]
	rsbs	r0, r3, #0
	str	r0, [r4, #4]
	b	.L0803103E
.L0803103A:
	rsbs	r0, r3, #0
	str	r0, [r4]
.L0803103E:
	mov	r3, sl
	ldrh	r2, [r3, #4]
	movs	r5, #0xa
	ldrsh	r1, [r3, r5]
	ldr	r4, [r4]
	movs	r6, #0xe
	ldrsh	r3, [r3, r6]
	add	r0, sp, #0xcc
	ldr	r6, [r0, #4]
	mov	sb, sp
	lsls	r4, r4, #4
	adds	r4, r4, r1
	lsls	r6, r6, #4
	adds	r6, r6, r3
	ldr	r7, [pc, #0xc4]
	mov	ip, r7
	adds	r1, r2, #0
	mov	r0, ip
	ands	r1, r0
	mov	r5, sb
	ldrh	r3, [r5]
	ldr	r7, [pc, #0xb8]
	mov	r8, r7
	mov	r0, r8
	ands	r0, r3
	orrs	r0, r1
	strh	r0, [r5]
	lsls	r4, r4, #0x10
	lsrs	r1, r4, #0x10
	movs	r7, #0x3f
	ands	r1, r7
	lsls	r1, r1, #2
	ldrb	r5, [r5, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r5
	orrs	r0, r1
	mov	r1, sb
	strb	r0, [r1, #1]
	lsrs	r4, r4, #0x16
	mov	r5, ip
	ands	r4, r5
	ldrh	r1, [r1, #2]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r4
	mov	r1, sb
	strh	r0, [r1, #2]
	lsls	r6, r6, #0x10
	lsrs	r0, r6, #0x10
	ands	r0, r7
	lsls	r0, r0, #2
	ldrb	r1, [r1, #3]
	ands	r3, r1
	orrs	r3, r0
	mov	r4, sb
	strb	r3, [r4, #3]
	lsrs	r6, r6, #0x16
	ands	r6, r5
	ldrh	r0, [r4, #4]
	mov	r5, r8
	ands	r5, r0
	orrs	r5, r6
	strh	r5, [r4, #4]
	add	r4, sp, #8
	ldr	r6, [sp, #0x11c]
	ldr	r1, [r6]
	adds	r0, r4, #0
	ldr	r3, [r1, #0x34]
	adds	r1, r6, #0
	bl	sub_080D30D0
	ldr	r0, [sp]
	lsls	r0, r0, #6
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080310DA
	adds	r0, #7
.L080310DA:
	asrs	r5, r0, #3
	mov	r0, sp
	ldrb	r2, [r0, #3]
	lsrs	r2, r2, #2
	ldrh	r0, [r0, #4]
	ldr	r1, [pc, #0x38]
	ands	r0, r1
	lsls	r0, r0, #6
	orrs	r0, r2
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080310F6
	adds	r0, #7
.L080310F6:
	asrs	r3, r0, #3
	ldr	r2, [sp, #8]
	ldrh	r0, [r4, #8]
	cmp	r2, #0
	beq	.L08031128
	cmp	r5, r0
	bhi	.L08031128
	ldrh	r7, [r4, #0xa]
	cmp	r3, r7
	bhi	.L08031128
	ldr	r1, [r4, #4]
	muls	r0, r3, r0
	adds	r0, r0, r5
	cmp	r1, #0
	beq	.L08031118
	adds	r0, r1, r0
	ldrb	r0, [r0]
.L08031118:
	lsls	r0, r0, #2
	adds	r0, r2, r0
	b	.L0803112A
	.word	0x03FF0000
	.word	0xFC000000
	.byte	0xFF
	.byte	0xFF
.L08031128:
	movs	r0, #0
.L0803112A:
	cmp	r0, #0
	beq	.L080311E2
	ldr	r1, [r0]
	lsls	r0, r1, #0x1f
	cmp	r0, #0
	bne	.L0803113C
	lsls	r0, r1, #0x1e
	cmp	r0, #0
	bge	.L08031148
.L0803113C:
	ldr	r0, [sp, #0x14c]
	ldr	r2, [sp, #0x120]
	adds	r1, r0, r2
	movs	r0, #0
	strb	r0, [r1]
	b	.L080311E2
.L08031148:
	ldr	r3, [sp, #0x11c]
	ldr	r0, [r3]
	adds	r0, #0xc0
	ldr	r2, [r0]
	adds	r0, r3, #0
	mov	r1, sp
	bl	sub_080D30CC
	adds	r4, r0, #0
	cmp	r4, #4
	bne	.L08031170
	mov	r5, sl
	ldr	r0, [r5, #0x34]
	adds	r0, #0x14
	bl	sub_08009B68
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08031170
	movs	r4, #1
.L08031170:
	cmp	r4, #4
	bhi	.L080311CA
	lsls	r0, r4, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08031184
	.word	0x080311CA
	.word	0x080311CA
	.word	0x08031198
	.word	0x080311CA
	.word	0x080311B8
	.word	0xFC00F09F
	.word	0x46521C01
	.word	0x29003250
	.word	0x300FDA00
	.word	0x01001100
	.word	0x30051A08
	.word	0x19808816
	.word	0xE0088010
	.word	0x6B784657
	.word	0xF7D83014
	.word	0x4651FEE3
	.word	0x20013152
	.byte	0x08
	.byte	0x70
.L080311CA:
	movs	r3, #0
	mov	r2, sl
	adds	r2, #0x78
	ldrb	r1, [r2]
	cmp	r4, #0
	beq	.L080311DA
	movs	r0, #1
	orrs	r1, r0
.L080311DA:
	cmp	r1, #0
	beq	.L080311E0
	movs	r3, #1
.L080311E0:
	strb	r3, [r2]
.L080311E2:
	ldr	r0, [sp, #0x120]
	adds	r0, #1
	str	r0, [sp, #0x120]
	cmp	r0, #4
	bhi	.L080311EE
	b	.L08030FEE
.L080311EE:
	ldr	r1, [sp, #0x144]
	ldrb	r0, [r1]
	adds	r0, #1
	strb	r0, [r1]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r2, [sp, #0x148]
	ldrb	r2, [r2]
	cmp	r0, r2
	beq	.L08031206
	bl	sub_08031CA2
.L08031206:
	mov	r3, sl
	ldr	r0, [r3, #0x34]
	ldr	r4, [pc, #0x40]
	adds	r0, r0, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08031232
	ldr	r0, [r3, #0x38]
	movs	r1, #0
	bl	sub_0800EB0C
	adds	r2, r0, #0
	mov	r0, sl
	adds	r0, #0x78
	ldrb	r0, [r0]
	movs	r1, #0x32
	cmp	r0, #0
	beq	.L0803122C
	movs	r1, #0x64
.L0803122C:
	adds	r0, r2, #0
	bl	sub_0800EF68
.L08031232:
	mov	r0, sl
	adds	r0, #0x52
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08031250
	mov	r5, sl
	ldr	r0, [r5, #0x14]
	adds	r0, #0x80
	ldr	r1, [r0]
	mov	r0, sl
	bl	sub_080D30C8
	b	.L08031268
	.word	0x000034C4
.L08031250:
	mov	r1, sl
	adds	r1, #0x50
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L08031264
	adds	r1, r0, #0
	mov	r0, sl
	bl	func_080274B0
	b	.L08031268
.L08031264:
	ldr	r6, [sp, #0x13c]
	strb	r0, [r6]
.L08031268:
	ldr	r7, [sp, #0x11c]
	ldr	r0, [r7]
	adds	r0, #0xf8
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	sub_080D30C8
	bl	sub_08031CA2
	mov	r3, sl
	adds	r3, #0x4e
	mov	r0, sl
	adds	r0, #0x4f
	ldrb	r2, [r3]
	ldrb	r0, [r0]
	cmp	r2, r0
	beq	.L0803129E
	movs	r1, #0
	mov	r4, sl
	ldrh	r0, [r4, #0x24]
	cmp	r0, #0
	bne	.L08031296
	movs	r1, #1
.L08031296:
	cmp	r1, #0
	beq	.L0803129E
	adds	r0, r2, #1
	strb	r0, [r3]
.L0803129E:
	mov	r5, sl
	ldr	r6, [r5, #0x48]
	adds	r5, r6, #0
	adds	r5, #0xe1
	mov	r4, sl
	adds	r4, #0x4c
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080DBE30
	str	r4, [sp, #0x154]
	cmp	r0, r5
	beq	.L080313AC
	subs	r5, r0, r6
	adds	r0, r5, #0
	movs	r1, #0xf
	bl	__umodsi3
	subs	r6, r0, #7
	add	r4, sp, #0xd4
	str	r6, [r4]
	adds	r0, r5, #0
	movs	r1, #0xf
	bl	__udivsi3
	subs	r1, r0, #7
	str	r1, [r4, #4]
	mov	r0, sl
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L080312F8
	cmp	r0, #1
	bgt	.L080312EA
	cmp	r0, #0
	beq	.L080312F0
	b	.L08031306
.L080312EA:
	cmp	r0, #2
	beq	.L08031302
	b	.L08031306
.L080312F0:
	ldr	r0, [r4]
	str	r1, [r4]
	str	r0, [r4, #4]
	b	.L08031306
.L080312F8:
	rsbs	r0, r1, #0
	str	r0, [r4]
	rsbs	r0, r6, #0
	str	r0, [r4, #4]
	b	.L08031306
.L08031302:
	rsbs	r0, r6, #0
	str	r0, [r4]
.L08031306:
	mov	r6, sl
	ldrh	r2, [r6, #4]
	movs	r7, #0xa
	ldrsh	r1, [r6, r7]
	ldr	r3, [r4]
	movs	r0, #0xe
	ldrsh	r5, [r6, r0]
	add	r0, sp, #0xd4
	ldr	r4, [r0, #4]
	mov	r6, sp
	lsls	r3, r3, #4
	adds	r3, r3, r1
	lsls	r4, r4, #4
	adds	r4, r4, r5
	ldr	r1, [pc, #0xdc]
	mov	sb, r1
	mov	r5, sb
	ands	r2, r5
	ldrh	r1, [r6]
	ldr	r5, [pc, #0xd4]
	adds	r0, r5, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r6]
	lsls	r3, r3, #0x10
	lsrs	r1, r3, #0x10
	movs	r7, #0x3f
	mov	ip, r7
	mov	r0, ip
	ands	r1, r0
	lsls	r1, r1, #2
	ldrb	r2, [r6, #1]
	mov	r8, r2
	movs	r2, #3
	adds	r0, r2, #0
	mov	r7, r8
	ands	r0, r7
	orrs	r0, r1
	strb	r0, [r6, #1]
	lsrs	r3, r3, #0x16
	mov	r0, sb
	ands	r3, r0
	ldrh	r1, [r6, #2]
	adds	r0, r5, #0
	ands	r0, r1
	orrs	r0, r3
	strh	r0, [r6, #2]
	lsls	r4, r4, #0x10
	lsrs	r0, r4, #0x10
	mov	r1, ip
	ands	r0, r1
	lsls	r0, r0, #2
	ldrb	r1, [r6, #3]
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r6, #3]
	lsrs	r4, r4, #0x16
	mov	r2, sb
	ands	r4, r2
	ldrh	r0, [r6, #4]
	ands	r5, r0
	orrs	r5, r4
	strh	r5, [r6, #4]
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [r0]
	adds	r1, #0xd4
	ldr	r2, [r1]
	mov	r1, sp
	bl	sub_080D30CC
	mov	r3, sl
	adds	r3, #0x78
	ldrb	r1, [r3]
	rsbs	r2, r1, #0
	orrs	r2, r1
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	rsbs	r1, r0, #0
	orrs	r1, r0
	orrs	r1, r2
	lsrs	r1, r1, #0x1f
	strb	r1, [r3]
.L080313AC:
	mov	r0, sl
	adds	r0, #0x4d
	ldr	r4, [sp, #0x154]
	ldrb	r1, [r4]
	ldrb	r0, [r0]
	cmp	r0, r1
	bhi	.L0803140C
	mov	r5, sl
	ldr	r0, [r5, #0x34]
	ldr	r6, [pc, #0x48]
	adds	r0, r0, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080313E6
	ldr	r0, [r5, #0x38]
	movs	r1, #1
	bl	sub_0800EB0C
	adds	r2, r0, #0
	mov	r0, sl
	adds	r0, #0x78
	ldrb	r0, [r0]
	movs	r1, #0x32
	cmp	r0, #0
	beq	.L080313E0
	movs	r1, #0x64
.L080313E0:
	adds	r0, r2, #0
	bl	sub_0800EF68
.L080313E6:
	movs	r1, #0
	mov	r7, sl
	ldrh	r0, [r7, #0x24]
	cmp	r0, #0
	bne	.L080313F2
	movs	r1, #1
.L080313F2:
	cmp	r1, #0
	beq	.L080313F8
	b	sub_08031A10
.L080313F8:
	movs	r0, #0x1d
	bl	sub_08031C9E
	movs	r0, r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
.L0803140C:
	adds	r0, r1, #1
	ldr	r3, [sp, #0x154]
	strb	r0, [r3]
	bl	sub_08031CA2
	movs	r1, #0
	mov	r4, sl
	ldrh	r0, [r4, #0x24]
	cmp	r0, #0
	bne	.L08031422
	movs	r1, #1
.L08031422:
	cmp	r1, #0
	bne	.L0803142A
	bl	sub_08031CA2
.L0803142A:
	b	sub_080317F0
	.word	0x46562100
	.word	0x28008CB0
	.word	0x2101D100
	.word	0xD1012900
	.word	0xFC31F000
	.word	0x9F4F2000
	.word	0x46507038
	.word	0xF9E6F7F9
	.word	0x46521C01
	.word	0xF7DD6B90
	.word	0xF000FC63
	.word	0x4653FC24
	.word	0xF7DD6B98
	.word	0x2800FA65
	.word	0x4654D11A
	.word	0x4D0B6B60
	.word	0x78001940
	.word	0xD0002800
	.word	0x6BA0E357
	.word	0xF7DD2104
	.word	0x1C02FB47
	.word	0x30784650
	.word	0x21327800
	.word	0xD0002800
	.word	0x1C102164
	.word	0xFD6AF7DD
	.word	0x0000E347
	.word	0x000034C4
	.word	0x30484650
	.word	0x334A4653
	.word	0x06007800
	.word	0x781F1600
	.word	0xA93719C6
	.word	0x4650600E
	.word	0x46523049
	.word	0x7800324B
	.word	0x16000600
	.word	0x19057814
	.word	0x4650604D
	.word	0x78003020
	.word	0x92549353
	.word	0xD00B2801
	.word	0xDC022801
	.word	0xD0032800
	.word	0x2802E00D
	.word	0xE00AD009
	.word	0x600D6808
	.word	0xE0066048
	.word	0x60084268
	.word	0x60484270
	.word	0x4270E001
	.word	0x46556008
	.word	0x68026828
	.word	0x924932D8
	.word	0x260A88AB
	.word	0x680C5FAA
	.word	0x5FEE270E
	.word	0x684DA937
	.word	0x012446E8
	.word	0x012D18A4
	.word	0x956219AD
	.word	0x1C0F4939
	.word	0x4645403B
	.word	0x4E38882A
	.word	0x40111C31
	.word	0x80294319
	.word	0x0C220424
	.word	0x468C213F
	.word	0x0092400A
	.word	0x4699786B
	.word	0x1C192303
	.word	0x4029464D
	.word	0x46424311
	.word	0x0DA47051
	.word	0x8852403C
	.word	0x40111C31
	.word	0x46444321
	.word	0x99628061
	.word	0x0C29040D
	.word	0x40114662
	.word	0x78E20089
	.word	0x430B4013
	.word	0x0DAD70E3
	.word	0x88A1403D
	.word	0x432E400E
	.word	0x9B4980A6
	.word	0x4669681A
	.word	0xFDA0F0A1
	.word	0x34784654
	.word	0x424A7821
	.word	0x0600430A
	.word	0x42410E00
	.word	0x43114301
	.word	0x70210FC9
	.word	0x6BA84655
	.word	0xF7DD2101
	.word	0x9954FBC3
	.word	0x30017808
	.word	0x22FF7008
	.word	0x314D4651
	.word	0x0E000600
	.word	0x42887809
	.word	0xE36CD000
	.word	0x78309E53
	.word	0x70303001
	.word	0x314C4651
	.word	0x78094010
	.word	0xD11B4288
	.word	0x4F0C6B68
	.word	0x780019C0
	.word	0xD0002800
	.word	0x6BA8E212
	.word	0xF7DD2104
	.word	0x1C02FA8D
	.word	0x21327820
	.word	0xD0002800
	.word	0x1C102164
	.word	0xFCB2F7DD
	.word	0x0000E204
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
	.word	0x9A542000
	.word	0x4651E342
	.word	0x7808313D
	.word	0x70083801
	.word	0x28000600
	.word	0xE33AD000
	.word	0x9B4F2005
	.word	0xE26B7018
	.word	0x46542100
	.word	0x28008CA0
	.word	0x2101D100
	.word	0xD1002900
	.word	0x4656E32D
	.word	0xAC026835
	.word	0x46511C20
	.word	0xFC58F000
	.word	0x1C214668
	.word	0xF0A12206
	.word	0x4652FD77
	.word	0x78113279
	.word	0x40082001
	.word	0x28001C14
	.word	0x6828D00A
	.word	0x1C286C02
	.word	0xF0A1212B
	.word	0x2800FD29
	.word	0x4669D002
	.word	0xFDAAF7EF
	.word	0x20027821
	.word	0x28004008
	.word	0x6828D00A
	.word	0x1C286C02
	.word	0xF0A1212C
	.word	0x2800FD19
	.word	0x4669D002
	.word	0xFC70F7F0
	.word	0x68282401
	.word	0x1C286C02
	.word	0xF0A11C21
	.word	0x2800FD0D
	.word	0x4669D002
	.word	0xF890F004
	.word	0x2C233401
	.size sub_08030B9E, .-sub_08030B9E

@ ============================================================
@ sub_080316C2   stan 0x0803192E   ours 0x080316C2 (rom 0x0316C2)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080316C2
	.type sub_080316C2, %function
sub_080316C2:
	movs	r0, #0
	ldr	r7, [sp, #0x13c]
	strb	r0, [r7]
	b	sub_08031CA2
	.word	0x8C904652
	.word	0xD1002800
	.word	0x29002101
	.word	0xE2E2D100
	.word	0xE29B2004
	.word	0xE0266820
	.word	0x46542100
	.word	0x28008CA0
	.word	0x2101D100
	.word	0xD1002900
	.word	0x4650E2D5
	.word	0xFE10F7F8
	.word	0x9D4F2014
	.word	0x46567028
	.word	0x68016830
	.word	0x007F27A6
	.word	0x680919C9
	.word	0xFCDAF0A1
	.word	0x68456804
	.word	0xD00842AC
	.word	0xF7D76820
	.word	0x0600FADB
	.word	0xD0DB2800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x216B6800
	.word	0xFA1EF7D7
	.word	0x2100E2B3
	.word	0x8C904652
	.word	0xD1002800
	.word	0x29002101
	.word	0xE2AAD100
	.word	0xE2632004
	.word	0x46542100
	.word	0x28008CA0
	.word	0x2101D100
	.word	0xD1002900
	.word	0x2006E29F
	.word	0x70289D4F
	.word	0x21084650
	.word	0xF0002201
	.word	0xE296FCD3
	.word	0x46562100
	.word	0x28008CB0
	.word	0x2101D100
	.word	0xD0192900
	.word	0x68384657
	.word	0x6C0A6801
	.word	0xF0A1212C
	.word	0x6881FC9D
	.word	0x68C160B9
	.word	0x210060F9
	.word	0x61F961B9
	.word	0x78013020
	.word	0x30204650
	.word	0x42887800
	.word	0x4650D002
	.word	0xFBBCF000
	.word	0xE12C2007
	.word	0x30B84650
	.word	0x46526800
	.word	0x46506190
	.word	0x680030BC
	.word	0xE26A61D0
	.word	0x46532100
	.word	0x28008C98
	.word	0x2101D100
	.word	0xD1002900
	.word	0x4654E261
	.word	0x68016820
	.word	0x212C6C0A
	.word	0xFC70F0A1
	.word	0xFA70F7F0
	.size sub_080316C2, .-sub_080316C2

@ ============================================================
@ sub_080317F2   stan 0x08031A5E   ours 0x080317F2 (rom 0x0317F2)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080317F2
	.type sub_080317F2, %function
sub_080317F2:
	ldr	r5, [sp, #0x13c]
	strb	r0, [r5]
	b	sub_08031CA2
	.word	0x46562100
	.word	0x28008CB0
	.word	0x2101D100
	.word	0xD1002900
	.word	0x2000E24B
	.word	0x70389F4F
	.word	0x31884651
	.word	0x035222A8
	.word	0x60886048
	.word	0x4650614A
	.word	0xFAE2F7F9
	.word	0x2100E23D
	.word	0x8C904652
	.word	0xD1002800
	.word	0x29002101
	.word	0xE234D100
	.word	0xE1ED2000
	.word	0x46542100
	.word	0x28008CA0
	.word	0x2101D100
	.word	0xD1002900
	.word	0x4655E229
	.word	0xE1F16968
	.word	0x46562100
	.word	0x28008CB0
	.word	0x2101D100
	.word	0xD1002900
	.word	0x2400E21D
	.word	0x9F4F202B
	.word	0x46517038
	.word	0x68036808
	.word	0x005222A0
	.word	0xA939189B
	.word	0x600A4A03
	.word	0x681B604C
	.word	0xF0A12202
	.word	0xE20AFC23
	.word	0x000002B6
	.word	0x46532100
	.word	0x28008C98
	.word	0x2101D100
	.word	0xD0232900
	.word	0x21072000
	.word	0x70219C4F
	.word	0x313E4651
	.word	0x46507008
	.word	0x78003020
	.word	0xDB642800
	.word	0xDD0B2801
	.word	0xDC602803
	.word	0x68A94655
	.word	0x30844650
	.word	0x5F802600
	.word	0x1A400400
	.word	0xE05661A8
	.word	0x68F94657
	.word	0x30844650
	.word	0x5E802200
	.word	0x1A400400
	.word	0xE04C61F8
	.word	0x30204650
	.word	0x28007800
	.word	0xE1D6DA00
	.word	0xDD082801
	.word	0xDD002803
	.word	0x4650E1D1
	.word	0x68003080
	.word	0x61984653
	.word	0x4650E1CB
	.word	0x68003080
	.word	0x61E04654
	.word	0x2100E1C5
	.word	0x8CA84655
	.word	0xD1002800
	.word	0x29002101
	.word	0x2000D031
	.word	0x70309E4F
	.word	0x313E4651
	.word	0x46507008
	.word	0x78003020
	.word	0xDB162800
	.word	0xDD0B2801
	.word	0xDC122803
	.word	0x68B94657
	.word	0x30844650
	.word	0x5E802200
	.word	0x1A400400
	.word	0xE00861B8
	.word	0x68D94653
	.word	0x30844650
	.word	0x5F002400
	.word	0x1A400400
	.word	0x465361D8
	.word	0x21003388
	.word	0x28017818
	.word	0x2101D100
	.word	0xD0022900
	.word	0x035222A8
	.word	0x4650615A
	.word	0xF8C6F7F9
	.word	0x4655E18B
	.word	0x2B108CAB
	.word	0x4650D812
	.word	0x78003020
	.word	0xDB0D2800
	.word	0xDD062801
	.word	0xDC092803
	.word	0x30804650
	.word	0x61A86800
	.word	0x4650E004
	.word	0x68003080
	.word	0x61F04656
	.word	0x30884650
	.word	0x78012200
	.word	0x29011C04
	.word	0x2201D100
	.word	0xD1002A00
	.word	0x6962E169
	.word	0x2B0C1C10
	.word	0x2B0CD009
	.word	0x2B04D802
	.word	0xE006D002
	.word	0xD1042B10
	.word	0x035222E8
	.word	0x2284E001
	.word	0x42820392
	.word	0xE156D100
	.word	0xE1546162
	.word	0x46572100
	.word	0x28008CB8
	.word	0x2101D100
	.word	0xD1002900
	.word	0x4650E14B
	.word	0xFC86F7F8
	.word	0x994F2000
	.word	0xE1447008
	.word	0x313D4651
	.word	0x38017808
	.word	0x06007008
	.word	0x2A000E02
	.word	0xE13AD000
	.word	0x9B4F2030
	.word	0x201E7018
	.word	0x46507008
	.word	0x21A83088
	.word	0x60420349
	.word	0x61416082
	.word	0x6820E12D
	.word	0x4651E026
	.word	0x7808313D
	.word	0x70083801
	.word	0x28000600
	.word	0xE122D000
	.word	0x9C4F200F
	.word	0x46507020
	.word	0xFD82F7F8
	.word	0x68284655
	.word	0x26A66801
	.word	0x19890076
	.word	0xF0A16809
	.word	0x6804FB27
	.word	0x42AC6845
	.word	0x6820D008
	.word	0xF928F7D7
	.word	0x28000600
	.word	0x3404D0DB
	.word	0xD1F642AC
	.word	0x68001F28
	.word	0xF7D72165
	.word	0xE100F86B
	.word	0x46572100
	.word	0x28008CB8
	.word	0x2101D100
	.word	0xD1002900
	.word	0x2032E0F7
	.word	0x7008994F
	.word	0x6820E07F
	.word	0x4651E023
	.word	0x7808313D
	.word	0x70083801
	.word	0x28000600
	.word	0xE0E8D000
	.word	0x9A4F2033
	.word	0x46537010
	.word	0x68016818
	.word	0x006424A6
	.word	0x68091909
	.word	0xFAF0F0A1
	.word	0x68456804
	.word	0xD00842AC
	.word	0xF7D76820
	.word	0x0600F8F1
	.word	0xD0DE2800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x216B6800
	.size sub_080317F2, .-sub_080317F2

@ ============================================================
@ sub_08031B08   stan 0x08031D74   ours 0x08031B08 (rom 0x031B08)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031B08
	.type sub_08031B08, %function
sub_08031B08:
	bl	func_08008B74
	mov	r0, sl
	bl	func_0802A56C
	b	sub_08031CA2
	.word	0x46552100
	.word	0x28008CA8
	.word	0x2101D100
	.word	0xD1002900
	.word	0x2000E0BD
	.word	0x70309E4F
	.word	0x2100E0B9
	.word	0x8CB84657
	.word	0xD1002800
	.word	0x29002101
	.word	0xE0B0D100
	.word	0x994F2038
	.word	0xE0387008
	.word	0xE0226828
	.word	0x313D4651
	.word	0x38017808
	.word	0x06007008
	.word	0xD0002800
	.word	0x4652E0A1
	.word	0x68016810
	.word	0x005B23A6
	.word	0x680918C9
	.word	0xFAACF0A1
	.word	0x68466805
	.word	0x34884654
	.word	0xD00842B5
	.word	0xF7D76828
	.word	0x0600F8AB
	.word	0xD0DF2800
	.word	0x42B53504
	.word	0x1F30D1F6
	.word	0x21656800
	.word	0xFFEEF7D6
	.word	0x70202000
	.size sub_08031B08, .-sub_08031B08

@ ============================================================
@ sub_08031B9E   stan 0x08031E0A   ours 0x08031B9E (rom 0x031B9E)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031B9E
	.type sub_08031B9E, %function
sub_08031B9E:
	ldr	r4, [sp, #0x13c]
	strb	r0, [r4]
	b	.L08031CA2
	.word	0x46552100
	.word	0x28008CA8
	.word	0x2101D100
	.word	0xD0762900
	.word	0x9E4F2039
	.word	0x46517030
	.word	0x201E313D
	.word	0xE06E7008
	.word	0xE0216828
	.word	0x313D4651
	.word	0x38017808
	.word	0x06007008
	.word	0xD1642800
	.word	0x68384657
	.word	0x22A66801
	.word	0x18890052
	.word	0xF0A16809
	.word	0x6805FA6F
	.word	0x46546846
	.word	0x42B53488
	.word	0x6828D008
	.word	0xF86EF7D7
	.word	0x28000600
	.word	0x3504D0E0
	.word	0xD1F642B5
	.word	0x68001F30
	.word	0xF7D62166
	.word	0x2000FFB1
	.word	0x20107020
	.word	0x70189B4F
	.word	0x4651E041
	.word	0x7808313D
	.word	0x70083801
	.word	0x28000600
	.word	0x4650D139
	.word	0xF8DAF7F9
	.word	0x69604654
	.word	0x46506F01
	.word	0xFA44F0A1
	.word	0x4650E02F
	.word	0xFFF8F7F8
	.word	0x0E000600
	.word	0xD0262800
	.word	0x30204650
	.word	0x1C017800
	.word	0xD00F2801
	.word	0xDC022801
	.word	0xD0052800
	.word	0x2902E01D
	.word	0x2903D014
	.word	0xE018D00B
	.word	0x46554801
	.word	0xE01461E8
	.word	0xFFFF0000
	.word	0x02402080
	.word	0x61F04656
	.word	0x4802E00D
	.word	0x61B84657
	.word	0x0000E009
	.word	0xFFFF0000
	.word	0x02402080
	.word	0x61884651
	.word	0x9A4FE001
	.byte	0x10
	.byte	0x70
.L08031CA2:
	add	sp, #0x18c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x18404902
	.word	0x70012101
	.word	0x00004770
	.word	0x00000281
	.size sub_08031B9E, .-sub_08031B9E

@ ============================================================
@ sub_08031CC4   no stan match   ours 0x08031CC4 (rom 0x031CC4)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031CC4
	.type sub_08031CC4, %function
sub_08031CC4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_08031CC4, .-sub_08031CC4

@ ============================================================
@ sub_08031CFC   no stan match   ours 0x08031CFC (rom 0x031CFC)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031CFC
	.type sub_08031CFC, %function
sub_08031CFC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	sub_080D30C8
	adds	r1, r0, #0
	adds	r0, r5, #0
	adds	r0, #0xb4
	adds	r2, r4, #0
	bl	func_0805E594
	adds	r0, r5, #0
	adds	r0, #0xc8
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size sub_08031CFC, .-sub_08031CFC

@ ============================================================
@ sub_08031D34   no stan match   ours 0x08031D34 (rom 0x031D34)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031D34
	.type sub_08031D34, %function
sub_08031D34:
	push	{lr}
	adds	r2, r0, #0
	adds	r0, #0xb2
	ldrb	r3, [r0]
	movs	r1, #0
	adds	r0, r3, #0
	subs	r0, #0x2b
	cmp	r0, #0x1a
	bhi	.L08031D48
	movs	r1, #1
.L08031D48:
	cmp	r1, #0
	bne	.L08031D50
	movs	r0, #0
	b	.L08031D5C
.L08031D50:
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r3, #0
	bl	sub_080D30CC
.L08031D5C:
	pop	{r1}
	bx	r1
	.word	0x2000B500
	.word	0x291A392B
	.word	0x2001D800
	.word	0x4708BC02
	.word	0x2A01B500
	.word	0x2A01D00C
	.word	0x2A00DC02
	.word	0xE011D003
	.word	0xD00C2A02
	.word	0x680AE00E
	.word	0x60086848
	.word	0xE009604A
	.word	0x6848680A
	.word	0x60084240
	.word	0x60484250
	.word	0x6808E002
	.word	0x60084240
	.word	0x4700BC01
	.word	0x47703088
	.word	0x780030C2
	.word	0x00004770
	.word	0x700130C2
	.word	0x00004770
	.word	0x47703060
	.word	0x780030C1
	.word	0x00004770
	.word	0x780030B0
	.word	0x00004770
	.word	0x680030AC
	.word	0x00004770
	.word	0x680030A8
	.word	0x00004770
	.word	0x780030B1
	.word	0x00004770
	.word	0x7800307A
	.word	0x00004770
	.size sub_08031D34, .-sub_08031D34

@ ============================================================
@ func_08031DF0   stan 0x0803205C   ours 0x08031DF0 (rom 0x031DF0)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08031DF0
	.type func_08031DF0, %function
func_08031DF0:
	push	{lr}
	movs	r1, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	cmp	r0, #7
	beq	.L08031E00
	cmp	r0, #0x2d
	bne	.L08031E02
.L08031E00:
	movs	r1, #1
.L08031E02:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x780030C0
	.word	0x00004770
	.word	0x80031FCB
	.word	0x3B091C13
	.word	0x31078043
	.word	0x32058081
	.word	0x477080C2
	.size func_08031DF0, .-func_08031DF0

@ ============================================================
@ func_08031E24   stan 0x08032090   ours 0x08031E24 (rom 0x031E24)
@ ============================================================
	.thumb
	.thumb_func
	.global func_08031E24
	.type func_08031E24, %function
func_08031E24:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r2, r1, #0
	ldr	r1, [r4]
	mov	r0, sp
	ldr	r3, [r1, #0xc]
	adds	r1, r4, #0
	bl	sub_080D30D0
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	str	r0, [sp, #8]
	str	r1, [sp, #0xc]
	add	r2, sp, #8
	movs	r4, #0
	movs	r3, #0
	ldr	r0, [sp, #8]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08031E50
	ldrh	r1, [r2, #4]
.L08031E50:
	adds	r2, r1, #0
	cmp	r4, r2
	bhs	.L08031E64
	adds	r1, r0, #0
.L08031E58:
	ldrh	r0, [r1, #2]
	adds	r4, r4, r0
	adds	r1, #4
	adds	r3, #1
	cmp	r3, r2
	blo	.L08031E58
.L08031E64:
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08031E24, .-func_08031E24

@ ============================================================
@ sub_08031E70   no stan match   ours 0x08031E70 (rom 0x031E70)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031E70
	.type sub_08031E70, %function
sub_08031E70:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r7, [sp, #0x14]
	bl	sub_0801FB0C
	ldr	r0, [pc, #0x2c]
	str	r0, [r4, #0x14]
	movs	r0, #0
	str	r0, [r4, #0x18]
	str	r0, [r4, #0x1c]
	ldrb	r1, [r5, #6]
	adds	r0, r4, #0
	adds	r0, #0x20
	strb	r1, [r0]
	adds	r0, #1
	strb	r6, [r0]
	adds	r0, #7
	bl	sub_08032094
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	sub_08031F44
	adds	r0, r4, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5CB8
	.word	0x1C06B570
	.word	0x88211C0C
	.word	0x0D890589
	.word	0x08807860
	.word	0x4D0F8862
	.word	0x0192402A
	.word	0x04124302
	.word	0x78E01412
	.word	0x88A30880
	.word	0x019B402B
	.word	0x041B4303
	.word	0x1C30141B
	.word	0xFE94F7ED
	.word	0x1C3079A1
	.word	0x78003020
	.word	0xD0024288
	.word	0xF0001C30
	.word	0x2000F81B
	.word	0xBC7062B0
	.word	0x4700BC01
	.word	0x000003FF
	.size sub_08031E70, .-sub_08031E70

@ ============================================================
@ sub_08031F04   no stan match   ours 0x08031F04 (rom 0x031F04)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031F04
	.type sub_08031F04, %function
sub_08031F04:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	mov	r0, sp
	bl	sub_0801FC28
	adds	r5, #0x20
	ldrb	r5, [r5]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #6
	bl	memcpy
	strb	r5, [r4, #6]
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x1C02B500
	.word	0x70113220
	.word	0x78128C41
	.word	0xF0001889
	.word	0xBC01F80F
	.word	0x00004700
	.size sub_08031F04, .-sub_08031F04

@ ============================================================
@ sub_08031F44   no stan match   ours 0x08031F44 (rom 0x031F44)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031F44
	.type sub_08031F44, %function
sub_08031F44:
	push	{lr}
	strh	r1, [r0, #0x22]
	ldrh	r1, [r0, #0x22]
	adds	r2, r0, #0
	adds	r2, #0x20
	ldrb	r2, [r2]
	adds	r1, r1, r2
	bl	sub_08031F5C
	pop	{r0}
	bx	r0
	.size sub_08031F44, .-sub_08031F44

@ ============================================================
@ sub_08031F5C   no stan match   ours 0x08031F5C (rom 0x031F5C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08031F5C
	.type sub_08031F5C, %function
sub_08031F5C:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r4, [r5, #0x10]
	cmp	r4, #0
	beq	.L08031F82
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
.L08031F82:
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	sub_080D30C8
	adds	r1, r6, #0
	bl	func_08031E24
	strh	r0, [r5, #0x24]
	strh	r0, [r5, #0x26]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB08AB4E0
	.word	0x69A91C05
	.word	0xD1022900
	.word	0x280069E8
	.word	0x682ED065
	.word	0x468188A8
	.word	0x68EA68AC
	.word	0x19094692
	.word	0x69E84688
	.word	0x29001817
	.word	0x2000DA01
	.word	0x6830E008
	.word	0x1C306AC2
	.word	0xF0A14649
	.word	0x0400F877
	.word	0xDD004580
	.word	0x2F004680
	.word	0x2700DA01
	.word	0x6830E009
	.word	0x1C306B02
	.word	0xF0A14649
	.word	0x0400F869
	.word	0xDD004287
	.word	0x46421C07
	.word	0x14201411
	.word	0x91091A09
	.word	0x46521439
	.word	0x1A091410
	.word	0x6969468A
	.word	0x68CAA803
	.word	0xF0A11C29
	.word	0x9803F855
	.word	0x90059904
	.word	0xAC059106
	.word	0x46686831
	.word	0x1C316B4B
	.word	0xF0A1464A
	.word	0x4668F84B
	.word	0xF0791C21
	.word	0x0600FD33
	.word	0xD1192800
	.word	0x5FA02600
	.word	0x5E622102
	.word	0x5FA32604
	.word	0x5E642106
	.word	0x9E09A907
	.word	0x80081830
	.word	0x804A4452
	.word	0x808B18F3
	.word	0x80CC4454
	.word	0xF0794668
	.word	0x2101FD1B
	.word	0x06004048
	.word	0xD0022800
	.word	0x60A84640
	.word	0xB00A60EF
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x60012100
	.word	0x00004770
	.size sub_08031F5C, .-sub_08031F5C

@ ============================================================
@ sub_0803209C   no stan match   ours 0x0803209C (rom 0x03209C)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_0803209C
	.type sub_0803209C, %function
sub_0803209C:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xa
	ldrsh	r1, [r3, r0]
	lsls	r0, r1, #0x10
	str	r0, [r3, #8]
	cmp	r2, #0
	beq	.L080320C6
	cmp	r4, r1
	beq	.L080320C6
	cmp	r2, #0
	bge	.L080320B8
	rsbs	r2, r2, #0
.L080320B8:
	str	r2, [r3, #0x28]
	movs	r1, #0
	strh	r4, [r3, #0x2c]
	adds	r0, r3, #0
	adds	r0, #0x2e
	strb	r1, [r0]
	b	.L080320CA
.L080320C6:
	movs	r0, #0
	str	r0, [r3, #0x28]
.L080320CA:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x1C03B510
	.word	0x200E1C0C
	.word	0x04085E19
	.word	0x2A0060D8
	.word	0x428CD00B
	.word	0x2A00D009
	.word	0x4252DA00
	.word	0x859C629A
	.word	0x312E1C19
	.word	0x70082001
	.word	0x2000E001
	.word	0xBC106298
	.word	0x4700BC01
	.word	0x2100B500
	.word	0x28006A80
	.word	0x2101D100
	.word	0xBC021C08
	.word	0x00004708
	.size sub_0803209C, .-sub_0803209C

@ ============================================================
@ sub_08032118   no stan match   ours 0x08032118 (rom 0x032118)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_08032118
	.type sub_08032118, %function
sub_08032118:
	push	{r4, r5, lr}
	lsls	r2, r2, #0x18
	lsrs	r5, r2, #0x18
	ldr	r4, [r0, #0x10]
	cmp	r4, #0
	beq	.L08032156
	adds	r0, r4, #0
	adds	r0, #0x70
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x84
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	movs	r3, #1
	cmp	r5, #0
	beq	.L08032146
	movs	r3, #2
.L08032146:
	adds	r2, r4, #0
	adds	r2, #0x8a
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2]
.L08032156:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x6902B500
	.word	0xD0052A00
	.word	0x7811328A
	.word	0x42402004
	.word	0x70104008
	.word	0x4700BC01
	.word	0x6900B500
	.word	0xD0012800
	.word	0x70013088
	.word	0x4700BC01
	.word	0x6902B500
	.word	0xD0062A00
	.word	0x008B328A
	.word	0x20037811
	.word	0x43184008
	.word	0xBC017010
	.word	0x00004700
	.size sub_08032118, .-sub_08032118

@ ============================================================
@ sub_080321A0   no stan match   ours 0x080321A0 (rom 0x0321A0)
@ ============================================================
	.thumb
	.thumb_func
	.global sub_080321A0
	.type sub_080321A0, %function
sub_080321A0:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	subs	r1, r3, #4
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #5
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.size sub_080321A0, .-sub_080321A0
