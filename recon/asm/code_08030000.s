@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08030000 - 0x08040000
@  file offset: 0x030000 - 0x040000
@  functions : 364
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_08030B9E  @ ROM 0x030B9E  (2190 bytes, 918 ins)  [Stan: sub_08030E0A @ 08030E0A]
@   refs: 0x08030D98, 0x08031184
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08030B9E
	.type func_08030B9E, %function
func_08030B9E:
	mov	r0, sl
	adds	r0, #0x3f
	ldrb	r0, [r0]
	cmp	r0, #5
	beq	.L08030BAC
	bl	func_08031CA2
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
	bl	func_08031CA2
	movs	r0, r0
	.word	0xFFFFC7D7
.L08030BDC:
	str	r3, [r2, #0x14]
	str	r3, [r2, #0x18]
	bl	func_08031CA2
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
	bl	func_08031CA2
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
	bl	func_08031CA2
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
	bl	func_080D099C
	asrs	r0, r0, #2
	movs	r1, #0x64
	bl	func_080D0688
	cmp	r0, r4
	ble	.L08030C50
	bl	func_08031CA2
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
	bl	func_08032118
	mov	r1, sl
	adds	r1, #0x78
	movs	r0, #1
	strb	r0, [r1]
	bl	func_08031CA2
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
	bl	func_08031CA2
.L08030CAA:
	ldrh	r0, [r4, #4]
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L08030CB8
	bl	func_08031CA2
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
	bl	func_08031CA2
	movs	r1, #0
	mov	r6, sl
	ldrh	r0, [r6, #0x24]
	cmp	r0, #0
	bne	.L08030CFA
	movs	r1, #1
.L08030CFA:
	cmp	r1, #0
	bne	.L08030D02
	bl	func_08031CA2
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
	bl	func_0800EB0C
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
	bl	func_0800EF68
.L08030D34:
	mov	r0, sl
	adds	r0, #0x60
	ldrb	r0, [r0, #0xc]
	cmp	r0, #0
	bne	.L08030D4C
	mov	r0, sl
	adds	r0, #0x68
	bl	func_0800F04C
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
	bl	func_08031B9E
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
	bl	func_08031C3A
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
	bl	func_0800F4F0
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
	bl	func_080D30C8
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
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08030F80
	mov	r6, sl
	ldr	r0, [r6, #0x38]
	adds	r0, #0x54
	ldr	r1, [r6, #0x68]
	str	r1, [sp]
	bl	func_0800F3F8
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
	bl	func_080D30C8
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
	bl	func_08031CA2
.L08030F80:
	ldr	r3, [sp, #0x13c]
	strb	r4, [r3]
	bl	func_08031CA2
	movs	r1, #0
	mov	r5, sl
	ldrh	r0, [r5, #0x24]
	cmp	r0, #0
	bne	.L08030F94
	movs	r1, #1
.L08030F94:
	cmp	r1, #0
	bne	.L08030F9C
	bl	func_08031CA2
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
	bl	func_080D30D0
	ldr	r0, [sp, #0x13c]
	strb	r4, [r0]
	mov	r0, sl
	adds	r0, #0x88
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	str	r4, [r0, #4]
	str	r4, [r0, #8]
	str	r1, [r0, #0x14]
	bl	func_08031CA2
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
	bl	func_080D30D0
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
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #4
	bne	.L08031170
	mov	r5, sl
	ldr	r0, [r5, #0x34]
	adds	r0, #0x14
	bl	func_08009B68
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
	bl	func_08031CA2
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
	bl	func_0800EB0C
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
	bl	func_0800EF68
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
	bl	func_080D30C8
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
	bl	func_080D30C8
	bl	func_08031CA2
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
	bl	func_080D0706
	subs	r6, r0, #7
	add	r4, sp, #0xd4
	str	r6, [r4]
	adds	r0, r5, #0
	movs	r1, #0xf
	bl	func_080D0692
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
	bl	func_080D30CC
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
	bl	func_0800EB0C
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
	bl	func_0800EF68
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
	b	func_08031A10
.L080313F8:
	movs	r0, #0x1d
	bl	func_08031C9E
	movs	r0, r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x000034C4
.L0803140C:
	adds	r0, r1, #1
	ldr	r3, [sp, #0x154]
	strb	r0, [r3]
	bl	func_08031CA2
	movs	r1, #0
	mov	r4, sl
	ldrh	r0, [r4, #0x24]
	cmp	r0, #0
	bne	.L08031422
	movs	r1, #1
.L08031422:
	cmp	r1, #0
	bne	.L0803142A
	bl	func_08031CA2
.L0803142A:
	b	func_080317F0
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
	.size func_08030B9E, .-func_08030B9E

@ ------------------------------------------------------------
@ func_080316C2  @ ROM 0x0316C2  (8 bytes, 4 ins)  [Stan: sub_0803192E @ 0803192E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080316C2
	.type func_080316C2, %function
func_080316C2:
	movs	r0, #0
	ldr	r7, [sp, #0x13c]
	strb	r0, [r7]
	b	func_08031CA2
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
	.size func_080316C2, .-func_080316C2

@ ------------------------------------------------------------
@ func_080317F2  @ ROM 0x0317F2  (6 bytes, 3 ins)  [Stan: sub_08031A5E @ 08031A5E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080317F2
	.type func_080317F2, %function
func_080317F2:
	ldr	r5, [sp, #0x13c]
	strb	r0, [r5]
	b	func_08031CA2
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
	.size func_080317F2, .-func_080317F2

@ ------------------------------------------------------------
@ func_08031B08  @ ROM 0x031B08  (12 bytes, 4 ins)  [Stan: sub_08031D74 @ 08031D74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031B08
	.type func_08031B08, %function
func_08031B08:
	bl	func_08008B74
	mov	r0, sl
	bl	func_0802A56C
	b	func_08031CA2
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
	.size func_08031B08, .-func_08031B08

@ ------------------------------------------------------------
@ func_08031B9E  @ ROM 0x031B9E  (276 bytes, 11 ins)  [Stan: sub_08031E0A @ 08031E0A]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031B9E
	.type func_08031B9E, %function
func_08031B9E:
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
	.size func_08031B9E, .-func_08031B9E

@ ------------------------------------------------------------
@ func_08031CC4  @ ROM 0x031CC4  (54 bytes, 25 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031CC4
	.type func_08031CC4, %function
func_08031CC4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	func_080D30C8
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
	.size func_08031CC4, .-func_08031CC4

@ ------------------------------------------------------------
@ func_08031CFC  @ ROM 0x031CFC  (54 bytes, 25 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031CFC
	.type func_08031CFC, %function
func_08031CFC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r5]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	func_080D30C8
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
	.size func_08031CFC, .-func_08031CFC

@ ------------------------------------------------------------
@ func_08031D34  @ ROM 0x031D34  (44 bytes, 21 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031D34
	.type func_08031D34, %function
func_08031D34:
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
	bl	func_080D30CC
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
	.size func_08031D34, .-func_08031D34

@ ------------------------------------------------------------
@ func_08031DF0  @ ROM 0x031DF0  (24 bytes, 12 ins)  [Stan: func_0803205C @ 0803205C]
@ ------------------------------------------------------------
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

@ ------------------------------------------------------------
@ func_08031E24  @ ROM 0x031E24  (74 bytes, 36 ins)  [Stan: func_08032090 @ 08032090]
@ ------------------------------------------------------------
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
	bl	func_080D30D0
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

@ ------------------------------------------------------------
@ func_08031E70  @ ROM 0x031E70  (58 bytes, 26 ins)
@   refs: 0x080E5CB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031E70
	.type func_08031E70, %function
func_08031E70:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r5, r2, #0
	adds	r6, r3, #0
	ldr	r7, [sp, #0x14]
	bl	func_0801FB0C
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
	bl	func_08032094
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_08031F44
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
	.size func_08031E70, .-func_08031E70

@ ------------------------------------------------------------
@ func_08031F04  @ ROM 0x031F04  (40 bytes, 18 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031F04
	.type func_08031F04, %function
func_08031F04:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	mov	r0, sp
	bl	func_0801FC28
	adds	r5, #0x20
	ldrb	r5, [r5]
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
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
	.size func_08031F04, .-func_08031F04

@ ------------------------------------------------------------
@ func_08031F44  @ ROM 0x031F44  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031F44
	.type func_08031F44, %function
func_08031F44:
	push	{lr}
	strh	r1, [r0, #0x22]
	ldrh	r1, [r0, #0x22]
	adds	r2, r0, #0
	adds	r2, #0x20
	ldrb	r2, [r2]
	adds	r1, r1, r2
	bl	func_08031F5C
	pop	{r0}
	bx	r0
	.size func_08031F44, .-func_08031F44

@ ------------------------------------------------------------
@ func_08031F5C  @ ROM 0x031F5C  (64 bytes, 29 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08031F5C
	.type func_08031F5C, %function
func_08031F5C:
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
	bl	func_080D30C8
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
	.size func_08031F5C, .-func_08031F5C

@ ------------------------------------------------------------
@ func_0803209C  @ ROM 0x03209C  (52 bytes, 26 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803209C
	.type func_0803209C, %function
func_0803209C:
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
	.size func_0803209C, .-func_0803209C

@ ------------------------------------------------------------
@ func_08032118  @ ROM 0x032118  (68 bytes, 33 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032118
	.type func_08032118, %function
func_08032118:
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
	.size func_08032118, .-func_08032118

@ ------------------------------------------------------------
@ func_080321A0  @ ROM 0x0321A0  (32 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080321A0
	.type func_080321A0, %function
func_080321A0:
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
	.size func_080321A0, .-func_080321A0

@ ------------------------------------------------------------
@ func_080321C0  @ ROM 0x0321C0  (140 bytes, 69 ins)  [Stan: func_0803242C @ 0803242C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080321C0
	.type func_080321C0, %function
func_080321C0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r3, r0, #0
	mov	r8, r1
	ldrh	r0, [r3, #0x24]
	cmp	r0, #0
	beq	.L080321D4
	subs	r0, #1
	b	.L080321D6
.L080321D4:
	ldrh	r0, [r3, #0x26]
.L080321D6:
	strh	r0, [r3, #0x24]
	ldr	r4, [r3, #0x28]
	cmp	r4, #0
	beq	.L0803223A
	movs	r2, #0
	adds	r0, r3, #0
	adds	r0, #0x2e
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080321EC
	movs	r2, #1
.L080321EC:
	mov	ip, r2
	cmp	r2, #0
	beq	.L080321F6
	ldr	r2, [r3, #8]
	b	.L080321F8
.L080321F6:
	ldr	r2, [r3, #0xc]
.L080321F8:
	asrs	r5, r2, #0x10
	movs	r0, #0x2c
	ldrsh	r6, [r3, r0]
	subs	r0, r6, r5
	adds	r7, r0, #0
	cmp	r0, #0
	bne	.L0803220A
	str	r0, [r3, #0x28]
	b	.L0803223A
.L0803220A:
	adds	r1, r2, r4
	cmp	r0, #0
	bgt	.L08032212
	subs	r1, r2, r4
.L08032212:
	adds	r2, r1, #0
	asrs	r0, r2, #0x10
	cmp	r0, r5
	beq	.L0803222E
	subs	r0, r6, r0
	cmp	r7, #0
	ble	.L08032226
	cmp	r0, #0
	ble	.L0803222A
	b	.L0803222E
.L08032226:
	cmp	r0, #0
	blt	.L0803222E
.L0803222A:
	movs	r0, #0
	str	r0, [r3, #0x28]
.L0803222E:
	mov	r0, ip
	cmp	r0, #0
	beq	.L08032238
	str	r2, [r3, #8]
	b	.L0803223A
.L08032238:
	str	r2, [r3, #0xc]
.L0803223A:
	adds	r0, r3, #0
	mov	r1, r8
	bl	func_0801FBF4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47702000
	.size func_080321C0, .-func_080321C0

@ ------------------------------------------------------------
@ func_08032250  @ ROM 0x032250  (158 bytes, 75 ins)  [Stan: func_080324BC @ 080324BC]
@   refs: 0x080E5CF4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032250
	.type func_08032250, %function
func_08032250:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	mov	sb, r3
	add	r0, sp, #0x34
	ldrb	r0, [r0]
	mov	r8, r0
	str	r4, [r7]
	ldr	r0, [pc, #0x84]
	str	r0, [r7, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	func_080D30C8
	adds	r1, r0, #0
	ldrh	r2, [r4, #0x22]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r2, r0
	ldr	r3, [r4]
	adds	r0, r7, #0
	adds	r0, #8
	str	r5, [sp]
	mov	r5, sb
	str	r5, [sp, #4]
	add	r5, sp, #8
	mov	r6, r8
	strb	r6, [r5]
	bl	func_080A4438
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x6c]
	bl	func_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r4]
	adds	r0, r7, #0
	adds	r0, #0x48
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0xe
	str	r2, [sp, #4]
	movs	r2, #0
	strb	r2, [r5]
	movs	r2, #0
	bl	func_080A4438
	adds	r0, r7, #0
	adds	r0, #0x88
	movs	r1, #0
	add	r2, sp, #0x28
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	ldr	r3, [sp, #0x2c]
	lsls	r6, r3, #2
	strb	r6, [r0]
	adds	r0, #1
	add	r5, sp, #0x30
	ldrb	r5, [r5]
	strb	r5, [r0]
	adds	r0, r7, #0
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5CF4
	.size func_08032250, .-func_08032250

@ ------------------------------------------------------------
@ func_080322F4  @ ROM 0x0322F4  (166 bytes, 79 ins)  [Stan: func_08032560 @ 08032560]
@   refs: 0x080E5CF4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080322F4
	.type func_080322F4, %function
func_080322F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	mov	sb, r3
	ldr	r6, [sp, #0x30]
	add	r0, sp, #0x40
	ldrb	r0, [r0]
	mov	r8, r0
	str	r5, [r7]
	ldr	r0, [pc, #0x88]
	str	r0, [r7, #4]
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	func_080D30C8
	adds	r1, r0, #0
	ldrh	r2, [r5, #0x22]
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r2, r0
	ldr	r3, [r5]
	adds	r0, r7, #0
	adds	r0, #8
	str	r4, [sp]
	mov	r4, sb
	str	r4, [sp, #4]
	str	r6, [sp, #8]
	add	r4, sp, #0xc
	mov	r6, r8
	strb	r6, [r4]
	bl	func_080A43D8
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x6c]
	bl	func_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r5]
	adds	r0, r7, #0
	adds	r0, #0x48
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0xe
	str	r2, [sp, #4]
	add	r4, sp, #8
	movs	r2, #0
	strb	r2, [r4]
	movs	r2, #0
	bl	func_080A4438
	adds	r0, r7, #0
	adds	r0, #0x88
	movs	r1, #0
	add	r2, sp, #0x34
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	adds	r0, #1
	ldr	r3, [sp, #0x38]
	lsls	r3, r3, #2
	str	r3, [sp, #0x10]
	strb	r3, [r0]
	adds	r0, #1
	add	r6, sp, #0x3c
	ldrb	r6, [r6]
	strb	r6, [r0]
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E5CF4
	.size func_080322F4, .-func_080322F4

@ ------------------------------------------------------------
@ func_080323A0  @ ROM 0x0323A0  (132 bytes, 64 ins)  [Stan: func_0803260C @ 0803260C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080323A0
	.type func_080323A0, %function
func_080323A0:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080323C4
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080323C8
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L080323C6
.L080323C4:
	movs	r0, #0
.L080323C6:
	strb	r0, [r1]
.L080323C8:
	adds	r1, r4, #0
	adds	r1, #0x8a
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r5, r0, #0x1e
	adds	r6, r1, #0
	cmp	r5, #0
	beq	.L0803241E
	movs	r7, #0
	subs	r1, #3
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080323FE
	adds	r0, r4, #0
	adds	r0, #0x70
	bl	func_0805E634
	adds	r2, r0, #0
	lsls	r0, r2, #0x1e
	cmp	r0, #0
	bge	.L080323FA
	adds	r1, r4, #0
	adds	r1, #0x84
	movs	r0, #1
	strb	r0, [r1]
.L080323FA:
	adds	r0, r2, #0
	b	.L08032404
.L080323FE:
	movs	r0, #0
	strb	r0, [r1]
	movs	r0, #2
.L08032404:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L08032410
	cmp	r5, #2
	beq	.L08032410
	movs	r7, #1
.L08032410:
	cmp	r7, #0
	beq	.L0803241E
	ldrb	r1, [r6]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r6]
.L0803241E:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080323A0, .-func_080323A0

@ ------------------------------------------------------------
@ func_08032424  @ ROM 0x032424  (624 bytes, 294 ins)  [Stan: func_08032690 @ 08032690]
@   refs: 0x080F0B88
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032424
	.type func_08032424, %function
func_08032424:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r6, r0, #0
	mov	sl, r1
	ldr	r0, [r6]
	mov	r8, r0
	ldr	r1, [r0]
	str	r1, [sp, #0x3c]
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	mov	r3, sl
	movs	r4, #0xc
	ldrsh	r0, [r3, r4]
	subs	r1, r1, r0
	str	r1, [sp, #0x40]
	mov	r0, r8
	movs	r2, #0xe
	ldrsh	r1, [r0, r2]
	movs	r4, #0xe
	ldrsh	r0, [r3, r4]
	subs	r0, r1, r0
	str	r0, [sp, #0x44]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r1
	str	r0, [sp, #0x48]
	add	r2, sp, #0x34
	ldr	r0, [r3]
	ldr	r1, [r3, #8]
	str	r0, [sp, #0x34]
	str	r1, [r2, #4]
	adds	r0, r6, #0
	adds	r0, #0x8a
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #0
	beq	.L08032556
	cmp	r0, #0
	blt	.L08032556
	cmp	r0, #2
	bgt	.L08032556
	mov	r0, r8
	adds	r0, #0x20
	ldrb	r0, [r0]
	lsrs	r1, r1, #2
	lsls	r1, r1, #4
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x68]
	adds	r0, r0, r2
	adds	r1, r1, r0
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	movs	r3, #2
	ldrsh	r1, [r1, r3]
	adds	r5, r6, #0
	adds	r5, #0x48
	ldr	r4, [sp, #0x40]
	adds	r0, r4, r0
	str	r0, [sp, #0x4c]
	ldr	r0, [sp, #0x44]
	adds	r0, r0, r1
	mov	sb, r0
	adds	r0, r6, #0
	adds	r0, #0x70
	ldr	r1, [r6, #0x70]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x74]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x14
	ldr	r3, [sp, #0x38]
	ldr	r2, [r6, #0x48]
	ldr	r1, [r6, #0x50]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08032500
	ldrh	r0, [r5, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x58
	ldr	r4, [sp, #0x48]
	str	r4, [sp]
	adds	r4, r7, #0
	str	r4, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r1, [sp, #0x4c]
	mov	r2, sb
	movs	r3, #0x55
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L08032502
	.word	0x080F0B88
	.word	0x030004DC
.L08032500:
	movs	r0, #0
.L08032502:
	cmp	r0, #0
	beq	.L08032556
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L08032556
	ldr	r1, [sp, #0x34]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08032536
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08032550
.L08032536:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08032550
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08032550:
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
.L08032556:
	adds	r0, r6, #0
	adds	r0, #0x8b
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L08032580
	cmp	r0, #1
	ble	.L08032568
	cmp	r0, #2
	beq	.L08032584
.L08032568:
	mov	r0, r8
	adds	r0, #0x21
	ldrb	r0, [r0]
	movs	r1, #3
	ands	r0, r1
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	b	.L08032586
.L08032580:
	movs	r4, #0x19
	b	.L08032586
.L08032584:
	movs	r4, #0x1a
.L08032586:
	adds	r5, r6, #0
	adds	r5, #8
	add	r2, sp, #0x34
	mov	r8, r2
	ldr	r1, [r6, #0x30]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0x3c]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x34]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x14
	mov	r3, r8
	ldr	r3, [r3, #4]
	mov	sb, r3
	ldr	r2, [r6, #8]
	ldr	r1, [r6, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080325E0
	ldrh	r0, [r5, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x18
	ldr	r3, [sp, #0x48]
	str	r3, [sp]
	adds	r3, r7, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, sb
	ldr	r1, [sp, #0x40]
	ldr	r2, [sp, #0x44]
	adds	r3, r4, #0
	ldr	r4, [pc, #4]
	bl	func_080D30D4
	b	.L080325E2
	.word	0x030004DC
.L080325E0:
	movs	r0, #0
.L080325E2:
	cmp	r0, #0
	beq	.L08032638
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L08032638
	mov	r4, r8
	ldr	r1, [r4]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08032618
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08032632
.L08032618:
	adds	r4, r5, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08032632
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08032632:
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
.L08032638:
	adds	r0, r6, #0
	adds	r0, #0x88
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L0803265A
	cmp	r0, #1
	bgt	.L0803264C
	cmp	r0, #0
	beq	.L08032656
	b	.L0803265A
.L0803264C:
	cmp	r0, #2
	beq	.L0803265E
	cmp	r0, #3
	bne	.L0803265A
	b	.L08032684
.L08032656:
	movs	r4, #0
	b	.L08032660
.L0803265A:
	movs	r4, #1
	b	.L08032660
.L0803265E:
	movs	r4, #2
.L08032660:
	ldr	r2, [sp, #0x3c]
	ldr	r0, [r2]
	ldr	r1, [r0, #0x58]
	adds	r0, r2, #0
	bl	func_080D30C8
	mov	r3, sl
	ldr	r1, [r3, #8]
	adds	r2, r6, #0
	adds	r2, #0x89
	movs	r3, #0
	ldrsb	r3, [r2, r3]
	ldr	r2, [sp, #0x44]
	adds	r3, r2, r3
	str	r4, [sp]
	ldr	r2, [sp, #0x40]
	bl	func_0803ABEC
.L08032684:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08032424, .-func_08032424

@ ------------------------------------------------------------
@ func_08032694  @ ROM 0x032694  (50 bytes, 20 ins)  [Stan: func_08032900 @ 08032900]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032694
	.type func_08032694, %function
func_08032694:
	push	{lr}
	cmp	r0, #2
	bne	.L080326C0
	ldr	r0, [pc, #0x18]
	adds	r1, r1, r0
	ldr	r0, [pc, #0x18]
	cmp	r1, r0
	bhi	.L080326BC
	cmp	r2, #0xaf
	ble	.L080326BC
	subs	r0, #0x60
	cmp	r2, r0
	bgt	.L080326BC
	movs	r0, #1
	b	.L080326C2
	.word	0xFEF00000
	.word	0x02AFFFFF
	.byte	0x00
	.byte	0x00
.L080326BC:
	movs	r0, #2
	b	.L080326C2
.L080326C0:
	movs	r0, #0
.L080326C2:
	pop	{r1}
	bx	r1
	.size func_08032694, .-func_08032694

@ ------------------------------------------------------------
@ func_080326C8  @ ROM 0x0326C8  (36 bytes, 17 ins)  [Stan: func_08032934 @ 08032934]
@   refs: 0x080E5C68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080326C8
	.type func_080326C8, %function
func_080326C8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r4, r2, #0
	ldrh	r0, [r4, #8]
	str	r0, [sp]
	adds	r0, r5, #0
	movs	r3, #2
	bl	func_08031E70
	ldr	r0, [pc, #0xc]
	str	r0, [r5, #0x14]
	str	r4, [r5, #0x30]
	adds	r0, r5, #0
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E5C68
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684811
	.word	0x46686B2C
	.word	0xF7FF1C29
	.word	0x4668FBFF
	.word	0xC406C806
	.word	0x6B288C69
	.word	0x480C8101
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFCD2F0A0
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7CD1C28
	.word	0xB002FF69
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E5C68
	.word	0x080E5690
	.word	0x1C04B510
	.word	0xF7CD208C
	.word	0x1C21FF41
	.word	0xF81EF000
	.word	0xBC02BC10
	.word	0x00004708
	.word	0x89406B00
	.word	0x00004770
	.word	0x81416B00
	.word	0x00004770
	.size func_080326C8, .-func_080326C8

@ ------------------------------------------------------------
@ func_08032770  @ ROM 0x032770  (34 bytes, 17 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032770
	.type func_08032770, %function
func_08032770:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #7
	strh	r1, [r0]
	adds	r1, r3, #0
	subs	r1, #0xa
	strh	r1, [r0, #2]
	adds	r2, #7
	strh	r2, [r0, #4]
	adds	r3, #4
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.size func_08032770, .-func_08032770

@ ------------------------------------------------------------
@ func_08032794  @ ROM 0x032794  (44 bytes, 21 ins)  [Stan: func_08032A00 @ 08032A00]
@   refs: 0x080E5CA4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032794
	.type func_08032794, %function
func_08032794:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #1
	str	r0, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	add	r2, sp, #0xc
	strb	r0, [r2]
	adds	r0, r4, #0
	movs	r2, #6
	movs	r3, #0x20
	bl	func_08032250
	ldr	r0, [pc, #0xc]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E5CA4
	.size func_08032794, .-func_08032794

@ ------------------------------------------------------------
@ func_080327C4  @ ROM 0x0327C4  (38 bytes, 18 ins)  [Stan: func_08032A30 @ 08032A30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080327C4
	.type func_080327C4, %function
func_080327C4:
	push	{lr}
	adds	r1, r0, #0
	ldrh	r0, [r1, #0x24]
	cmp	r0, #0
	beq	.L080327D2
	subs	r0, #1
	b	.L080327D4
.L080327D2:
	ldrh	r0, [r1, #0x26]
.L080327D4:
	strh	r0, [r1, #0x24]
	ldr	r2, [r1, #0x10]
	cmp	r2, #0
	beq	.L080327E6
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080327E6:
	pop	{r0}
	bx	r0
	.size func_080327C4, .-func_080327C4

@ ------------------------------------------------------------
@ func_080327EC  @ ROM 0x0327EC  (12 bytes, 5 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080327EC
	.type func_080327EC, %function
func_080327EC:
	push	{lr}
	adds	r0, #0x30
	bl	func_0805E5D8
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x22003130
	.word	0x280089C8
	.word	0x2010D004
	.word	0x42485E09
	.word	0x0FC24308
	.word	0xBC021C10
	.word	0x00004708
	.word	0x78003044
	.word	0x00004770
	.word	0x7001308B
	.word	0x00004770
	.word	0x70013089
	.word	0x00004770
	.word	0x70013088
	.word	0x00004770
	.word	0x7802308A
	.word	0x42492104
	.word	0x70014011
	.word	0x00004770
	.size func_080327EC, .-func_080327EC

@ ------------------------------------------------------------
@ func_08032848  @ ROM 0x032848  (62 bytes, 30 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032848
	.type func_08032848, %function
func_08032848:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	lsls	r4, r2, #0x18
	lsrs	r4, r4, #0x18
	adds	r0, #0x70
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x84
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
	adds	r0, #1
	strb	r1, [r0]
	movs	r3, #1
	cmp	r4, #0
	beq	.L08032870
	movs	r3, #2
.L08032870:
	adds	r2, r5, #0
	adds	r2, #0x8a
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0089308A
	.word	0x22037803
	.word	0x430A401A
	.word	0x47707002
	.size func_08032848, .-func_08032848

@ ------------------------------------------------------------
@ func_08032898  @ ROM 0x032898  (34 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032898
	.type func_08032898, %function
func_08032898:
	push	{r4, lr}
	adds	r4, r0, #0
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
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x47708C80
	.size func_08032898, .-func_08032898

@ ------------------------------------------------------------
@ func_080328C0  @ ROM 0x0328C0  (18 bytes, 9 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080328C0
	.type func_080328C0, %function
func_080328C0:
	push	{lr}
	movs	r1, #0
	ldrh	r0, [r0, #0x24]
	cmp	r0, #0
	bne	.L080328CC
	movs	r1, #1
.L080328CC:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size func_080328C0, .-func_080328C0

@ ------------------------------------------------------------
@ func_080328D8  @ ROM 0x0328D8  (20 bytes, 9 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080328D8
	.type func_080328D8, %function
func_080328D8:
	push	{lr}
	adds	r2, r0, #0
	ldrh	r0, [r2, #0x22]
	cmp	r0, r1
	beq	.L080328E8
	adds	r0, r2, #0
	bl	func_08031F44
.L080328E8:
	pop	{r0}
	bx	r0
	.word	0x47708C40
	.word	0x30208C41
	.word	0x18097800
	.word	0x47701C08
	.size func_080328D8, .-func_080328D8

@ ------------------------------------------------------------
@ func_080328FC  @ ROM 0x0328FC  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080328FC
	.type func_080328FC, %function
func_080328FC:
	push	{lr}
	adds	r2, r0, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L0803290E
	adds	r0, r2, #0
	bl	func_08031F2C
.L0803290E:
	pop	{r0}
	bx	r0
	.word	0x78003020
	.word	0x00004770
	.word	0x5E81220E
	.word	0x02002080
	.word	0x47701A40
	.word	0x70013021
	.word	0x00004770
	.word	0x78003021
	.word	0x00004770
	.word	0x477061C1
	.word	0x477069C0
	.word	0x47706181
	.word	0x47706980
	.size func_080328FC, .-func_080328FC

@ ------------------------------------------------------------
@ func_08032948  @ ROM 0x032948  (1344 bytes, 640 ins)  [Stan: func_08032BB4 @ 08032BB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032948
	.type func_08032948, %function
func_08032948:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	mov	sl, r2
	str	r3, [sp, #0x30]
	mov	r2, sp
	ldrb	r1, [r2]
	movs	r4, #0x10
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r1
	strb	r0, [r2]
	movs	r0, #0
	str	r0, [sp, #0x34]
	ldr	r1, [sp, #0x30]
	cmp	r1, #0x25
	beq	.L08032976
	b	.L08032BB0
.L08032976:
	ldr	r2, [sp, #0x2c]
	ldr	r3, [pc, #0x48]
	adds	r7, r2, r3
	adds	r0, r7, #0
	bl	func_0800CE4C
	cmp	r0, #0
	bne	.L08032988
	b	.L08032BB0
.L08032988:
	movs	r6, #0
	str	r6, [sp, #0x38]
	adds	r0, r7, #0
	bl	func_0800CE7C
	mov	sb, r0
	ldr	r0, [sp, #0x34]
	cmp	r0, sb
	bhs	.L08032A3A
	add	r1, sp, #0x14
	mov	r8, r1
.L0803299E:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0800D194
	mvns	r0, r0
	lsrs	r4, r0, #0x1f
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0800CEB4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080329C8
	cmp	r4, #0
	bne	.L08032A34
	ldr	r2, [sp, #0x38]
	adds	r2, #1
	str	r2, [sp, #0x38]
	b	.L08032A34
	.word	0x000005DC
.L080329C8:
	cmp	r4, #0
	beq	.L08032A34
	add	r0, sp, #0x10
	adds	r1, r7, #0
	adds	r2, r6, #0
	bl	func_0800D0A0
	ldr	r0, [sp, #0x10]
	str	r0, [sp, #0x14]
	mov	r3, r8
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	ldr	r2, [sp, #0x68]
	subs	r1, r1, r2
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r0, r3
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r5, r1, r0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032A0A
	ldr	r0, [sp, #0x34]
	cmp	r5, r0
	bhs	.L08032A34
.L08032A0A:
	add	r4, sp, #8
	ldrb	r1, [r4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #5
	orrs	r0, r1
	strb	r0, [r4]
	strb	r6, [r4, #1]
	ldr	r0, [sp, #0x70]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032A34
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	str	r5, [sp, #0x34]
.L08032A34:
	adds	r6, #1
	cmp	r6, sb
	blo	.L0803299E
.L08032A3A:
	movs	r6, #0
	mov	sb, r6
	ldr	r1, [sp, #0x2c]
	ldr	r2, [pc, #0x80]
	adds	r0, r1, r2
	bl	func_0800CE54
	adds	r6, r0, #0
	movs	r5, #0
	cmp	sb, r6
	bhs	.L08032A9A
.L08032A50:
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	func_0800CF40
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08032A94
	mov	r3, sl
	ldr	r0, [r3]
	adds	r1, r5, #0
	adds	r1, #0x36
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08032A94
	ldrh	r0, [r0, #4]
	cmp	r0, #0x25
	bne	.L08032A94
	adds	r0, r4, #0
	bl	func_0809AF34
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032A94
	adds	r0, r4, #0
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032A94
	movs	r0, #1
	add	sb, r0
.L08032A94:
	adds	r5, #1
	cmp	r5, r6
	blo	.L08032A50
.L08032A9A:
	mov	r1, sb
	cmp	r1, #0
	bne	.L08032AA2
	b	.L08032BB0
.L08032AA2:
	str	r6, [sp, #0x3c]
	movs	r2, #0
	mov	r8, r2
	movs	r4, #0
	cmp	r8, r6
	bhs	.L08032AE2
.L08032AAE:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0800CE88
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08032AC8
	ldr	r3, [sp, #0x38]
	adds	r3, #1
	str	r3, [sp, #0x38]
	b	.L08032ADA
	.word	0x000005DC
.L08032AC8:
	cmp	r4, #0xf
	bhi	.L08032ADA
	movs	r1, #0x1f
	ands	r1, r4
	movs	r0, #1
	lsls	r0, r1
	mov	r6, r8
	orrs	r6, r0
	mov	r8, r6
.L08032ADA:
	adds	r4, #1
	ldr	r0, [sp, #0x3c]
	cmp	r4, r0
	blo	.L08032AAE
.L08032AE2:
	ldr	r1, [sp, #0x38]
	cmp	sb, r1
	bls	.L08032BB0
	movs	r3, #0
	movs	r4, #0x1f
	movs	r5, #1
	ldr	r2, [sp, #0x70]
.L08032AF0:
	ldrb	r0, [r2]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #4
	bne	.L08032B12
	ldr	r6, [sp, #0x38]
	adds	r6, #1
	str	r6, [sp, #0x38]
	ldrb	r1, [r2, #1]
	cmp	r1, #0xf
	bhi	.L08032B12
	ands	r1, r4
	adds	r0, r5, #0
	lsls	r0, r1
	mov	r1, r8
	bics	r1, r0
	mov	r8, r1
.L08032B12:
	adds	r2, #8
	adds	r3, #1
	cmp	r3, #6
	bls	.L08032AF0
	ldr	r2, [sp, #0x38]
	cmp	sb, r2
	bls	.L08032BB0
	movs	r4, #0
	ldr	r3, [sp, #0x3c]
	cmp	r4, r3
	bhs	.L08032BB0
	mov	r6, sp
	adds	r6, #0x1c
	str	r6, [sp, #0x44]
	add	r5, sp, #8
	movs	r0, #0x10
	rsbs	r0, r0, #0
	mov	sb, r0
.L08032B36:
	movs	r0, #0
	cmp	r4, #0xf
	bhi	.L08032B4E
	movs	r0, #0x1f
	ands	r0, r4
	movs	r1, #1
	lsls	r1, r0
	mov	r2, r8
	ands	r1, r2
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08032B4E:
	cmp	r0, #0
	beq	.L08032BA8
	add	r0, sp, #0x18
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_0800D054
	ldr	r0, [sp, #0x18]
	str	r0, [sp, #0x1c]
	ldr	r3, [sp, #0x44]
	movs	r6, #0
	ldrsh	r1, [r3, r6]
	ldr	r0, [sp, #0x68]
	subs	r1, r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r0, r3
	adds	r6, r1, #0
	muls	r6, r1, r6
	adds	r1, r6, #0
	adds	r2, r0, #0
	muls	r2, r0, r2
	adds	r0, r2, #0
	adds	r2, r1, r0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032B90
	ldr	r3, [sp, #0x34]
	cmp	r2, r3
	bhs	.L08032BA8
.L08032B90:
	ldrb	r1, [r5]
	mov	r0, sb
	ands	r0, r1
	movs	r1, #4
	orrs	r0, r1
	strb	r0, [r5]
	strb	r4, [r5, #1]
	mov	r1, sp
	adds	r0, r5, #0
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	str	r2, [sp, #0x34]
.L08032BA8:
	adds	r4, #1
	ldr	r6, [sp, #0x3c]
	cmp	r4, r6
	blo	.L08032B36
.L08032BB0:
	ldr	r0, [sp, #0x30]
	cmp	r0, #0x11
	beq	.L08032BB8
	b	.L08032D20
.L08032BB8:
	ldr	r1, [sp, #0x2c]
	movs	r2, #0xff
	lsls	r2, r2, #2
	adds	r7, r1, r2
	adds	r0, r7, #0
	bl	func_0800C548
	cmp	r0, #0
	bne	.L08032BCC
	b	.L08032D20
.L08032BCC:
	adds	r0, r7, #0
	bl	func_0800C550
	adds	r6, r0, #0
	movs	r3, #0
	mov	sb, r3
	movs	r5, #0
	cmp	sb, r6
	bhs	.L08032C1C
.L08032BDE:
	adds	r0, r7, #0
	adds	r1, r5, #0
	bl	func_0800C5AC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08032C16
	mov	r1, sl
	ldr	r0, [r1]
	adds	r1, r5, #0
	adds	r1, #0x2e
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08032C16
	ldrh	r0, [r0, #4]
	cmp	r0, #0x11
	bne	.L08032C16
	adds	r0, r4, #0
	bl	func_0809AF34
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032C16
	movs	r2, #1
	add	sb, r2
.L08032C16:
	adds	r5, #1
	cmp	r5, r6
	blo	.L08032BDE
.L08032C1C:
	mov	r3, sb
	cmp	r3, #0
	beq	.L08032D20
	str	r6, [sp, #0x40]
	movs	r5, #0
	mov	r8, r5
	movs	r4, #0
	cmp	r8, r6
	bhs	.L08032C5A
.L08032C2E:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0800C578
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08032C40
	adds	r5, #1
	b	.L08032C52
.L08032C40:
	cmp	r4, #7
	bhi	.L08032C52
	movs	r1, #0x1f
	ands	r1, r4
	movs	r0, #1
	lsls	r0, r1
	mov	r6, r8
	orrs	r6, r0
	mov	r8, r6
.L08032C52:
	adds	r4, #1
	ldr	r0, [sp, #0x40]
	cmp	r4, r0
	blo	.L08032C2E
.L08032C5A:
	cmp	sb, r5
	bls	.L08032D20
	movs	r3, #0
	movs	r4, #0x1f
	movs	r6, #1
	ldr	r2, [sp, #0x70]
.L08032C66:
	ldrb	r0, [r2]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #3
	bne	.L08032C84
	adds	r5, #1
	ldrb	r1, [r2, #1]
	cmp	r1, #7
	bhi	.L08032C84
	ands	r1, r4
	adds	r0, r6, #0
	lsls	r0, r1
	mov	r1, r8
	bics	r1, r0
	mov	r8, r1
.L08032C84:
	adds	r2, #8
	adds	r3, #1
	cmp	r3, #6
	bls	.L08032C66
	cmp	sb, r5
	bls	.L08032D20
	movs	r4, #0
	ldr	r2, [sp, #0x40]
	cmp	r4, r2
	bhs	.L08032D20
	mov	r3, sp
	adds	r3, #0x24
	str	r3, [sp, #0x44]
	add	r5, sp, #8
	movs	r6, #0x10
	rsbs	r6, r6, #0
	mov	sb, r6
.L08032CA6:
	movs	r0, #0
	cmp	r4, #7
	bhi	.L08032CBE
	movs	r0, #0x1f
	ands	r0, r4
	movs	r1, #1
	lsls	r1, r0
	mov	r0, r8
	ands	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
.L08032CBE:
	cmp	r0, #0
	beq	.L08032D18
	add	r0, sp, #0x20
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_0800C6D0
	ldr	r0, [sp, #0x20]
	str	r0, [sp, #0x24]
	ldr	r2, [sp, #0x44]
	movs	r3, #0
	ldrsh	r1, [r2, r3]
	ldr	r6, [sp, #0x68]
	subs	r1, r1, r6
	movs	r3, #2
	ldrsh	r0, [r2, r3]
	ldr	r6, [sp, #0x6c]
	subs	r0, r0, r6
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r2, r1, r0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032D00
	ldr	r6, [sp, #0x34]
	cmp	r2, r6
	bhs	.L08032D18
.L08032D00:
	ldrb	r1, [r5]
	mov	r0, sb
	ands	r0, r1
	movs	r1, #3
	orrs	r0, r1
	strb	r0, [r5]
	strb	r4, [r5, #1]
	mov	r1, sp
	adds	r0, r5, #0
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	str	r2, [sp, #0x34]
.L08032D18:
	adds	r4, #1
	ldr	r0, [sp, #0x40]
	cmp	r4, r0
	blo	.L08032CA6
.L08032D20:
	movs	r6, #0x36
	movs	r7, #0x10
	rsbs	r7, r7, #0
.L08032D26:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	adds	r1, r6, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08032DCE
	ldrh	r0, [r4, #4]
	ldr	r2, [sp, #0x30]
	cmp	r0, r2
	bne	.L08032DCE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x50]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032D72
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x54]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032D72
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x58]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08032DCE
.L08032D72:
	movs	r3, #0xa
	ldrsh	r1, [r4, r3]
	ldr	r0, [sp, #0x68]
	subs	r1, r1, r0
	movs	r2, #0xe
	ldrsh	r0, [r4, r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r0, r3
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	adds	r5, r1, #0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032DA2
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	bhs	.L08032DCE
.L08032DA2:
	add	r4, sp, #8
	ldrb	r1, [r4]
	adds	r0, r7, #0
	ands	r0, r1
	movs	r1, #6
	orrs	r0, r1
	strb	r0, [r4]
	adds	r0, r6, #0
	subs	r0, #0x36
	strb	r0, [r4, #1]
	ldr	r0, [sp, #0x70]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032DCE
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	str	r5, [sp, #0x34]
.L08032DCE:
	adds	r6, #1
	cmp	r6, #0x45
	bls	.L08032D26
	movs	r4, #0x2e
.L08032DD6:
	mov	r6, sl
	ldr	r0, [r6]
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r4, #1
	cmp	r4, #0x35
	bls	.L08032DD6
	movs	r5, #0x4c
	movs	r7, #0x10
	rsbs	r7, r7, #0
.L08032DF0:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r2, [r0, #0x44]
	mov	r0, sl
	adds	r1, r5, #0
	bl	func_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L08032E68
	ldrh	r0, [r2, #4]
	ldr	r3, [sp, #0x30]
	cmp	r0, r3
	bne	.L08032E68
	movs	r6, #0xa
	ldrsh	r1, [r2, r6]
	ldr	r0, [sp, #0x68]
	subs	r1, r1, r0
	movs	r3, #0xe
	ldrsh	r0, [r2, r3]
	ldr	r6, [sp, #0x6c]
	subs	r0, r0, r6
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	adds	r6, r1, #0
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032E3C
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	bhs	.L08032E68
.L08032E3C:
	add	r4, sp, #8
	ldrb	r1, [r4]
	adds	r0, r7, #0
	ands	r0, r1
	movs	r1, #8
	orrs	r0, r1
	strb	r0, [r4]
	adds	r0, r5, #0
	subs	r0, #0x4c
	strb	r0, [r4, #1]
	ldr	r0, [sp, #0x70]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032E68
	mov	r1, sp
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	str	r6, [sp, #0x34]
.L08032E68:
	adds	r5, #1
	cmp	r5, #0x53
	bls	.L08032DF0
	ldr	r1, [sp, #0x28]
	mov	r0, sp
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	ldr	r0, [sp, #0x28]
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08032948, .-func_08032948

@ ------------------------------------------------------------
@ func_08032E88  @ ROM 0x032E88  (1168 bytes, 554 ins)  [Stan: func_080330F4 @ 080330F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08032E88
	.type func_08032E88, %function
func_08032E88:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	str	r0, [sp, #0x44]
	adds	r5, r1, #0
	adds	r7, r2, #0
	adds	r4, r3, #0
	ldr	r3, [sp, #0x8c]
	add	r2, sp, #0xc
	ldrb	r1, [r2]
	movs	r6, #0x10
	rsbs	r6, r6, #0
	adds	r0, r6, #0
	ands	r0, r1
	strb	r0, [r2]
	ldrb	r1, [r4, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r4, #2]
	ldr	r2, [pc, #0x30]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	str	r0, [sp, #0x48]
	ldrb	r1, [r4, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r4, #4]
	ands	r0, r2
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	mov	sl, r0
	cmp	r3, #1
	bne	.L08032ED8
	b	.L0803301A
.L08032ED8:
	cmp	r3, #1
	bgt	.L08032EE8
	cmp	r3, #0
	beq	.L08032EF0
	b	.L080332FE
	.word	0x03FF0000
	.byte	0x00
	.byte	0x00
.L08032EE8:
	cmp	r3, #2
	bne	.L08032EEE
	b	.L080330D0
.L08032EEE:
	b	.L080332FE
.L08032EF0:
	movs	r0, #0
	str	r0, [sp, #0x4c]
	mov	sb, r0
	ldr	r1, [pc, #0x90]
	adds	r1, r5, r1
	str	r1, [sp, #0x50]
	mov	r2, sp
	adds	r2, #0x20
	str	r2, [sp, #0x54]
.L08032F02:
	movs	r7, #0
	mov	r3, sb
	lsls	r3, r3, #1
	str	r3, [sp, #0x64]
	mov	r4, sb
	adds	r4, #1
	str	r4, [sp, #0x60]
	ldr	r6, [sp, #0x48]
	rsbs	r0, r6, #0
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r6, r0, r1
.L08032F1A:
	ldr	r0, [sp, #0x64]
	adds	r0, #0x17
	lsls	r0, r0, #3
	mov	r2, sl
	subs	r0, r0, r2
	adds	r1, r6, #0
	muls	r1, r6, r1
	adds	r3, r0, #0
	muls	r3, r0, r3
	adds	r0, r3, #0
	adds	r1, r1, r0
	mov	r8, r1
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08032F42
	ldr	r4, [sp, #0x4c]
	cmp	r8, r4
	bhs	.L08033006
.L08032F42:
	movs	r0, #0x2b
	mov	r1, sb
	muls	r1, r0, r1
	adds	r0, r1, #0
	adds	r0, r7, r0
	lsls	r0, r0, #2
	ldr	r2, [sp, #0x50]
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #0x14
	lsrs	r0, r0, #0x1c
	cmp	r0, #5
	bne	.L08032F82
	str	r1, [sp, #0x1c]
	add	r0, sp, #0x14
	add	r1, sp, #0x1c
	bl	func_0800A4AC
	add	r5, sp, #0x14
	adds	r0, r5, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08032F82
	adds	r0, r5, #0
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L08032F8C
	cmp	r0, #1
	beq	.L08032FB4
.L08032F82:
	movs	r1, #0
	b	.L08032FD2
	.word	0x09C80000
	.byte	0x00
	.byte	0x00
.L08032F8C:
	add	r0, sp, #0x18
	adds	r1, r5, #0
	bl	func_0800F084
	add	r0, sp, #0x18
	ldrb	r1, [r0]
	adds	r0, #1
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x1a
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	ldr	r0, [sp, #0x54]
	bl	func_0800E0DC
	ldr	r0, [sp, #0x54]
	b	.L08032FC8
.L08032FB4:
	mov	r4, sp
	adds	r4, #0x21
	adds	r0, r5, #0
	bl	func_0800F0C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800E128
	adds	r0, r4, #0
.L08032FC8:
	bl	func_0800E178
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r1, r1, #0x1f
.L08032FD2:
	cmp	r1, #0
	beq	.L08033006
	add	r4, sp, #0x14
	ldrb	r1, [r4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #2
	orrs	r0, r1
	strb	r0, [r4]
	strb	r7, [r4, #1]
	mov	r3, sb
	strb	r3, [r4, #2]
	ldr	r0, [sp, #0x90]
	adds	r1, r4, #0
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08033006
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	mov	r3, r8
	str	r3, [sp, #0x4c]
.L08033006:
	adds	r6, #0x10
	adds	r7, #1
	cmp	r7, #0x2a
	bls	.L08032F1A
	ldr	r4, [sp, #0x60]
	mov	sb, r4
	cmp	r4, #0x18
	bhi	.L08033018
	b	.L08032F02
.L08033018:
	b	.L080332FE
.L0803301A:
	movs	r0, #0
	str	r0, [sp, #0x58]
	movs	r7, #0
	ldr	r1, [pc, #0xa8]
	adds	r1, r1, r5
	mov	sb, r1
.L08033026:
	movs	r6, #0
	adds	r2, r7, #1
	mov	r8, r2
	ldr	r3, [sp, #0x48]
	rsbs	r0, r3, #0
	movs	r4, #0x8c
	lsls	r4, r4, #1
	adds	r5, r0, r4
.L08033036:
	movs	r0, #0x2b
	muls	r0, r7, r0
	adds	r0, r6, r0
	lsls	r0, r0, #2
	add	r0, sb
	ldr	r1, [r0]
	lsls	r0, r1, #0x14
	lsrs	r2, r0, #0x1c
	movs	r3, #0
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L08033062
	subs	r0, r2, #1
	cmp	r0, #3
	bhi	.L08033062
	lsls	r0, r1, #0x18
	lsrs	r0, r0, #0x1a
	movs	r1, #0x14
	eors	r0, r1
	rsbs	r0, r0, #0
	lsrs	r3, r0, #0x1f
.L08033062:
	cmp	r3, #0
	beq	.L080330BC
	lsls	r0, r7, #4
	adds	r0, #0xb8
	mov	r1, sl
	subs	r0, r0, r1
	adds	r1, r5, #0
	muls	r1, r5, r1
	adds	r2, r0, #0
	muls	r2, r0, r2
	adds	r0, r2, #0
	adds	r1, r1, r0
	adds	r2, r1, #0
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L0803308C
	ldr	r3, [sp, #0x58]
	cmp	r1, r3
	bhs	.L080330BC
.L0803308C:
	add	r4, sp, #0x14
	ldrb	r1, [r4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r4]
	strb	r6, [r4, #1]
	strb	r7, [r4, #2]
	ldr	r0, [sp, #0x90]
	adds	r1, r4, #0
	str	r2, [sp, #0x68]
	bl	func_0809E3A0
	lsls	r0, r0, #0x18
	ldr	r2, [sp, #0x68]
	cmp	r0, #0
	bne	.L080330BC
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	str	r2, [sp, #0x58]
.L080330BC:
	adds	r5, #0x10
	adds	r6, #1
	cmp	r6, #0x2a
	bls	.L08033036
	mov	r7, r8
	cmp	r7, #0x18
	bls	.L08033026
	b	.L080332FE
	.word	0x000009C8
.L080330D0:
	add	r0, sp, #0x24
	bl	func_08009AE4
	ldr	r0, [sp, #0x24]
	str	r0, [sp, #0x28]
	add	r6, sp, #0x28
	mov	r8, r6
	add	r0, sp, #0x2c
	bl	func_08009AF0
	ldr	r0, [sp, #0x2c]
	str	r0, [sp, #0x30]
	add	r6, sp, #0x30
	add	r0, sp, #0x34
	bl	func_0800CE38
	ldr	r0, [sp, #0x34]
	str	r0, [sp, #0x38]
	mov	r0, sp
	adds	r0, #0x38
	str	r0, [sp, #0x5c]
	add	r0, sp, #0x3c
	bl	func_0800C534
	ldr	r0, [sp, #0x3c]
	str	r0, [sp, #0x40]
	add	r1, sp, #0x40
	mov	sb, r1
	ldrh	r0, [r4]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r0, #0x11
	bne	.L08033114
	b	.L0803327E
.L08033114:
	cmp	r0, #0x11
	bgt	.L0803311E
	cmp	r0, #2
	beq	.L08033124
	b	.L080332FE
.L0803311E:
	cmp	r0, #0x25
	beq	.L080331FA
	b	.L080332FE
.L08033124:
	ldr	r2, [sp, #0x48]
	str	r2, [sp]
	mov	r3, sl
	str	r3, [sp, #4]
	ldr	r4, [sp, #0x90]
	str	r4, [sp, #8]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #2
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L08033152
	b	.L080332FE
.L08033152:
	mov	r1, r8
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	ldr	r1, [sp, #0x48]
	subs	r3, r0, r1
	mov	r2, r8
	movs	r1, #2
	ldrsh	r0, [r2, r1]
	mov	r2, sl
	subs	r1, r0, r2
	adds	r2, r3, #0
	muls	r2, r3, r2
	adds	r0, r1, #0
	muls	r0, r1, r0
	adds	r2, r2, r0
	movs	r3, #0
	ldrsh	r0, [r6, r3]
	ldr	r1, [sp, #0x48]
	subs	r3, r0, r1
	movs	r1, #2
	ldrsh	r0, [r6, r1]
	mov	r6, sl
	subs	r1, r0, r6
	adds	r0, r3, #0
	muls	r0, r3, r0
	adds	r3, r1, #0
	muls	r3, r1, r3
	adds	r1, r3, #0
	adds	r0, r0, r1
	cmp	r2, r0
	bhi	.L080331AC
	ldr	r6, [sp, #0x5c]
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	str	r0, [sp]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	str	r0, [sp, #4]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	b	.L08033240
.L080331AC:
	mov	r6, sb
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	str	r0, [sp]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	str	r0, [sp, #4]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x11
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L080331DE
	b	.L080332FE
.L080331DE:
	ldr	r3, [sp, #0x5c]
	movs	r6, #0
	ldrsh	r0, [r3, r6]
	str	r0, [sp]
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	str	r0, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	b	.L08033270
.L080331FA:
	ldr	r6, [sp, #0x48]
	str	r6, [sp]
	mov	r0, sl
	str	r0, [sp, #4]
	ldr	r1, [sp, #0x90]
	str	r1, [sp, #8]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	mov	r6, r8
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	str	r0, [sp]
	movs	r2, #2
	ldrsh	r0, [r6, r2]
	str	r0, [sp, #4]
	ldr	r3, [sp, #0x90]
	str	r3, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #2
.L08033240:
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	mov	r3, sb
	movs	r6, #0
	ldrsh	r0, [r3, r6]
	str	r0, [sp]
	movs	r1, #2
	ldrsh	r0, [r3, r1]
	str	r0, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x11
.L08033270:
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	b	.L080332FE
.L0803327E:
	ldr	r0, [sp, #0x48]
	str	r0, [sp]
	mov	r1, sl
	str	r1, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x11
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	movs	r3, #0
	ldrsh	r0, [r6, r3]
	str	r0, [sp]
	movs	r1, #2
	ldrsh	r0, [r6, r1]
	str	r0, [sp, #4]
	ldr	r2, [sp, #0x90]
	str	r2, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #2
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	add	r0, sp, #0xc
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L080332FE
	ldr	r1, [sp, #0x5c]
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	str	r0, [sp]
	movs	r3, #2
	ldrsh	r0, [r1, r3]
	str	r0, [sp, #4]
	ldr	r6, [sp, #0x90]
	str	r6, [sp, #8]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r7, #0
	movs	r3, #0x25
	bl	func_08032948
	add	r1, sp, #0xc
	adds	r0, r4, #0
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
.L080332FE:
	ldr	r1, [sp, #0x44]
	add	r0, sp, #0xc
	ldm	r0!, {r4, r6}
	stm	r1!, {r4, r6}
	ldr	r0, [sp, #0x44]
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08032E88, .-func_08032E88

@ ------------------------------------------------------------
@ func_08033318  @ ROM 0x033318  (510 bytes, 22 ins)  [Stan: func_08033584 @ 08033584]
@   refs: 0x0803333C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033318
	.type func_08033318, %function
func_08033318:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r3, r2, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bhi	.L080333DC
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0803333C
	.word	0x080333DC
	.word	0x08033360
	.word	0x0803339C
	.word	0x08033438
	.word	0x08033454
	.word	0x08033474
	.word	0x0803349C
	.word	0x080334E8
	.word	0x080334F8
	.word	0x480D78A2
	.word	0x202B1829
	.word	0x78644350
	.word	0x00801900
	.word	0x68091809
	.word	0x0F020508
	.word	0x07882300
	.word	0x28010F80
	.word	0x1E50D108
	.word	0xD8052803
	.word	0x0E800608
	.word	0x40482114
	.word	0x0FC34240
	.word	0xE0BA1C18
	.word	0x000009C8
	.word	0x481078A2
	.word	0x202B1829
	.word	0x78644350
	.word	0x00801900
	.word	0x68091809
	.word	0x0F000508
	.word	0xD1112805
	.word	0xA9029102
	.word	0xF7D74668
	.word	0x4668F875
	.word	0xFE42F7DB
	.word	0x28000600
	.word	0x4668D106
	.word	0xFE54F7DB
	.word	0xD0052800
	.word	0xD01D2801
.L080333DC:
	movs	r0, #0
	b	.L0803350E
	.word	0x000009C8
	.word	0xA801AC03
	.word	0xF7DB4669
	.word	0xA801FE4B
	.word	0x30017801
	.word	0x02007800
	.word	0x46694308
	.word	0x78093106
	.word	0x43010409
	.word	0xF7DA1C20
	.word	0x1C20FE69
	.word	0xFEB4F7DA
	.word	0x43014241
	.word	0xE07A0FC8
	.word	0x340D466C
	.word	0xF7DB4668
	.word	0x1C01FE53
	.word	0xF7DA1C20
	.word	0x1C20FE7F
	.word	0xFEA4F7DA
	.word	0x43014241
	.word	0xE06A0FC8
	.word	0x20FF2600
	.word	0x182D0080
	.word	0xF7D91C28
	.word	0x2800F881
	.word	0x7861D024
	.word	0xF7D91C28
	.word	0xE01BF893
	.word	0x48062600
	.word	0x1C28182D
	.word	0xFCF6F7D9
	.word	0xD0172800
	.word	0x1C287861
	.word	0xFD0EF7D9
	.word	0x0000E00E
	.word	0x000005DC
	.word	0x48082600
	.word	0x1C28182D
	.word	0xFCE6F7D9
	.word	0xD0072800
	.word	0x1C287861
	.word	0xFD14F7D9
	.word	0x28000600
	.word	0x2601D100
	.word	0xE03A1C30
	.word	0x000005DC
	.word	0x31367861
	.word	0x6C426818
	.word	0xF09F1C18
	.word	0x1C04FE11
	.word	0x2C002500
	.word	0x6960D018
	.word	0x1C206D01
	.word	0xFE06F09F
	.word	0x28000600
	.word	0x6960D10F
	.word	0x1C206D41
	.word	0xFDFEF09F
	.word	0x28000600
	.word	0x6960D107
	.word	0x1C206D81
	.word	0xFDF6F09F
	.word	0x28000600
	.word	0x2501D000
	.word	0xE0121C28
	.word	0x312E7861
	.word	0x6C426818
	.word	0xF09F1C18
	.word	0xE771FDEB
	.word	0x314C7861
	.word	0x6C426818
	.word	0xF09F1C18
	.word	0x1C01FDE3
	.word	0x43084248
	.byte	0xC0
	.byte	0x0F
.L0803350E:
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_08033318, .-func_08033318

@ ------------------------------------------------------------
@ func_08033518  @ ROM 0x033518  (124 bytes, 20 ins)  [Stan: func_08033784 @ 08033784]
@   refs: 0x08033538
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033518
	.type func_08033518, %function
func_08033518:
	push	{r4, lr}
	adds	r3, r0, #0
	adds	r4, r2, #0
	ldrb	r0, [r3]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bhi	.L08033586
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x08033538
	.word	0x08033586
	.word	0x0803355C
	.word	0x0803355C
	.word	0x08033560
	.word	0x08033564
	.word	0x08033564
	.word	0x08033568
	.word	0x0803356E
	.word	0x08033574
	.word	0xE0162002
	.word	0xE0142011
	.word	0xE0122025
	.word	0x31367859
	.word	0x7859E004
	.word	0xE001312E
	.word	0x314C7859
	.word	0x6C426820
	.word	0xF09F1C20
	.word	0x2800FDA5
	.byte	0x02
	.byte	0xD1
.L08033586:
	movs	r0, #0x8d
	lsls	r0, r0, #2
	b	.L0803358E
	.byte	0x80
	.byte	0x88
.L0803358E:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08033518, .-func_08033518

@ ------------------------------------------------------------
@ func_08033594  @ ROM 0x033594  (46 bytes, 22 ins)  [Stan: func_08033800 @ 08033800]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033594
	.type func_08033594, %function
func_08033594:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r1, #0
	adds	r1, r2, #0
	ldr	r2, [r0]
	ldr	r2, [r2, #0x44]
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080335B6
	movs	r2, #0xa
	ldrsh	r0, [r1, r2]
	movs	r2, #0xe
	ldrsh	r1, [r1, r2]
	strh	r0, [r4]
	b	.L080335B8
.L080335B6:
	strh	r1, [r4]
.L080335B8:
	strh	r1, [r4, #2]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08033594, .-func_08033594

@ ------------------------------------------------------------
@ func_080335C4  @ ROM 0x0335C4  (192 bytes, 22 ins)  [Stan: func_08033830 @ 08033830]
@   refs: 0x080335E4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080335C4
	.type func_080335C4, %function
func_080335C4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bhi	.L08033608
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080335E4
	.word	0x08033608
	.word	0x08033610
	.word	0x08033610
	.word	0x08033626
	.word	0x08033636
	.word	0x08033648
	.word	0x0803365C
	.word	0x08033662
	.word	0x08033670
.L08033608:
	movs	r0, #0
	strh	r0, [r5]
	strh	r0, [r5, #2]
	b	.L0803367C
	.word	0x78A17860
	.word	0x228C0100
	.word	0x18800052
	.word	0x31B80109
	.word	0x80698028
	.word	0x20FFE02A
	.word	0x18110080
	.word	0x1C287862
	.word	0xF84EF7D9
	.word	0x4803E022
	.word	0x78621811
	.word	0xF7D91C28
	.word	0xE01BFD09
	.word	0x000005DC
	.word	0x18114803
	.word	0x1C287862
	.word	0xFD26F7D9
	.word	0x0000E012
	.word	0x000005DC
	.word	0x32367862
	.word	0x7862E001
	.word	0x1C28322E
	.word	0xF7FF1C19
	.word	0xE005FF93
	.word	0x324C7862
	.word	0x1C191C28
	.word	0xFF8CF7FF
.L0803367C:
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080335C4, .-func_080335C4

@ ------------------------------------------------------------
@ func_08033684  @ ROM 0x033684  (34 bytes, 16 ins)  [Stan: func_080338F0 @ 080338F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033684
	.type func_08033684, %function
func_08033684:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x80
	lsls	r0, r0, #2
	bl	func_080AB1C0
	movs	r1, #0
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r4, r2
	cmp	r0, r4
	bhs	.L0803369E
	movs	r1, #1
.L0803369E:
	adds	r0, r1, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08033684, .-func_08033684

@ ------------------------------------------------------------
@ func_080336A8  @ ROM 0x0336A8  (20 bytes, 10 ins)  [Stan: func_08033914 @ 08033914]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080336A8
	.type func_080336A8, %function
func_080336A8:
	movs	r1, #0xc0
	lsls	r1, r1, #9
	adds	r0, #1
	muls	r0, r1, r0
	lsrs	r0, r0, #8
	movs	r1, #0x80
	lsls	r1, r1, #8
	adds	r0, r0, r1
	bx	lr
	movs	r0, r0
	.size func_080336A8, .-func_080336A8

@ ------------------------------------------------------------
@ func_080336BC  @ ROM 0x0336BC  (260 bytes, 76 ins)  [Stan: func_08033928 @ 08033928]
@   refs: 0x08033748, 0x080E5D08, 0x080F0CFC, 0x080F0D42
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080336BC
	.type func_080336BC, %function
func_080336BC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	adds	r4, r3, #0
	ldr	r1, [pc, #0x68]
	lsls	r0, r6, #2
	adds	r0, r0, r1
	ldr	r2, [r0]
	add	r0, sp, #4
	adds	r1, r4, #0
	bl	func_0809FDF0
	ldr	r1, [pc, #0x5c]
	lsls	r0, r6, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	str	r0, [sp]
	adds	r0, r7, #0
	adds	r1, r5, #0
	add	r2, sp, #4
	movs	r3, #2
	bl	func_08031E70
	ldr	r0, [pc, #0x4c]
	str	r0, [r7, #0x14]
	adds	r0, r7, #0
	adds	r0, #0x30
	movs	r5, #0
	strb	r6, [r0]
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_080A03D4
	str	r0, [r7, #0x34]
	movs	r0, #0x87
	lsls	r0, r0, #3
	adds	r4, r4, r0
	str	r4, [r7, #0x38]
	ldr	r0, [sp, #0x2c]
	str	r0, [r7, #0x3c]
	adds	r0, r7, #0
	adds	r0, #0x41
	strb	r5, [r0]
	adds	r0, #1
	strb	r5, [r0]
	movs	r0, #0x80
	lsls	r0, r0, #8
	mov	r8, r0
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0x1c]
	cmp	r0, #5
	bhi	.L0803379C
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080F0CFC
	.word	0x080F0D42
	.word	0x080E5D08
	.word	0x08033748
	.word	0x0803376C
	.word	0x0803379A
	.word	0x08033764
	.word	0x08033780
	.word	0x08033760
	.word	0x0803379A
	.word	0xE01B2504
	.word	0x30226B78
	.word	0xE0177805
	.word	0x1C20AC03
	.word	0xF06A1C31
	.word	0x1C38FD63
	.word	0xF7FE1C21
	.word	0xE00DFB99
	.word	0x6B7C2501
	.word	0xF06A1C20
	.word	0x1C01FC85
	.word	0xF06A1C20
	.word	0xF7FFFC89
	.word	0x4680FF89
	.word	0x2501E000
.L0803379C:
	mvns	r1, r5
	adds	r0, r7, #0
	adds	r0, #0x40
	strb	r1, [r0]
	subs	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r7, #0
	adds	r1, r5, #0
	mov	r3, r8
	bl	func_08033F14
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684810
	.word	0x46686B6C
	.word	0xF7FE1C29
	.word	0x1C20FB97
	.word	0xF06A4669
	.word	0x480CFAE1
	.word	0x69296168
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFC6CF09F
	.word	0x40302001
	.word	0xD0022800
	.word	0xF7CC1C28
	.word	0xB002FF03
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x080E5D08
	.word	0x080E5690
	.word	0x1C04B530
	.word	0xF7CC20D4
	.word	0x1C21FEDB
	.word	0xFFC2F000
	.word	0x21011C05
	.word	0x34404249
	.word	0x28027820
	.word	0x2803D002
	.word	0xE002D002
	.word	0xE0022108
	.word	0x29002105
	.word	0x1C28DB15
	.word	0xF02A3070
	.word	0x1C28FEAD
	.word	0x22003084
	.word	0x70012101
	.word	0x70023002
	.word	0x70013001
	.word	0x338A1C2B
	.word	0x78192202
	.word	0x42402004
	.word	0x43104008
	.word	0x1C287018
	.word	0xBC02BC30
	.word	0x00004708
	.size func_080336BC, .-func_080336BC

@ ------------------------------------------------------------
@ func_08033878  @ ROM 0x033878  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033878
	.type func_08033878, %function
func_08033878:
	push	{lr}
	movs	r1, #0
	strb	r1, [r0, #6]
	adds	r2, r0, #0
	adds	r2, #0x42
	movs	r1, #1
	strb	r1, [r2]
	bl	func_08033910
	pop	{r0}
	bx	r0
	.word	0x30304903
	.word	0x00407800
	.word	0x88001840
	.word	0x00004770
	.word	0x080F0D34
	.word	0x1C04B510
	.word	0xF984F7EC
	.word	0xF06A6B60
	.word	0xBC10FAB1
	.word	0x4700BC01
	.size func_08033878, .-func_08033878

@ ------------------------------------------------------------
@ func_080338B8  @ ROM 0x0338B8  (88 bytes, 41 ins)  [Stan: func_08033B24 @ 08033B24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080338B8
	.type func_080338B8, %function
func_080338B8:
	push	{r4, r5, r6, lr}
	sub	sp, #0x18
	adds	r6, r0, #0
	adds	r0, #0x30
	ldrb	r0, [r0]
	ldr	r1, [r6, #0x38]
	lsls	r0, r0, #3
	adds	r1, r1, r0
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	beq	.L080338D4
	movs	r0, #0
	b	.L08033908
.L080338D4:
	ldr	r5, [r6]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0801FC28
	ldr	r0, [r6, #0x34]
	bl	func_0809E094
	ldr	r1, [r6, #0x3c]
	str	r0, [sp]
	ldr	r0, [r6, #0x38]
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_08032E88
	add	r0, sp, #8
	movs	r1, #0
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L08033906
	movs	r1, #1
.L08033906:
	adds	r0, r1, #0
.L08033908:
	add	sp, #0x18
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080338B8, .-func_080338B8

@ ------------------------------------------------------------
@ func_08033910  @ ROM 0x033910  (8 bytes, 4 ins)  [Stan: func_08033B7C @ 08033B7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033910
	.type func_08033910, %function
func_08033910:
	adds	r0, #0x41
	movs	r1, #0
	strb	r1, [r0]
	bx	lr
	.size func_08033910, .-func_08033910

@ ------------------------------------------------------------
@ func_08033918  @ ROM 0x033918  (16 bytes, 7 ins)  [Stan: func_08033B84 @ 08033B84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033918
	.type func_08033918, %function
func_08033918:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08033924
	bl	func_08034990
.L08033924:
	pop	{r0}
	bx	r0
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB0ABB4E0
	.word	0x1C0A1C07
	.word	0x46806B78
	.word	0x468A6839
	.word	0x280569C0
	.word	0x0080D812
	.word	0x18404901
	.word	0x46876800
	.word	0x08033954
	.word	0x0803396C
	.word	0x080339F8
	.word	0x08033A28
	.word	0x08033B90
	.word	0x08033DE8
	.word	0x08033E0C
	.word	0x28007910
	.word	0xE297D100
	.word	0xF06A4640
	.word	0x2803FB8D
	.word	0xE291D100
	.word	0xF06A4640
	.word	0x2800FB8B
	.word	0xE28BD100
	.word	0x68104652
	.word	0x005B23A2
	.word	0x680118C0
	.word	0xF09F4650
	.word	0x1C02FB95
	.word	0x201F7A91
	.word	0x28064008
	.word	0xE27BD000
	.word	0x05408950
	.word	0x1C390E80
	.word	0x78093130
	.word	0x42883101
	.word	0xE271D000
	.word	0x38036810
	.word	0xD9132801
	.word	0x005222B4
	.word	0x425B2308
	.word	0x21021C38
	.word	0xF91AF7EC
	.word	0x4640A912
	.word	0xFC14F06A
	.word	0x021B2380
	.word	0x21011C38
	.word	0xF0002200
	.word	0xE259FA93
	.word	0xF06A4640
	.word	0xE255FBCF
	.word	0x280288B8
	.word	0x22B4D00E
	.word	0x23080052
	.word	0x1C38425B
	.word	0xF7EC2102
	.word	0x2380F8FF
	.word	0x1C38021B
	.word	0x22002101
	.word	0xFA7CF000
	.word	0x5F38240E
	.word	0xDC002877
	.word	0xE1E9E23E
	.word	0x35204645
	.word	0x46469525
	.word	0x28008C30
	.word	0xE0A7D000
	.word	0xF0001C38
	.word	0x0600FE4B
	.word	0xD0002800
	.word	0x78E8E22E
	.word	0xD0042800
	.word	0x70E83801
	.word	0x28000600
	.word	0x1C38D106
	.word	0xFACCF000
	.word	0x28000600
	.word	0xE21FD000
	.word	0x1C284D0F
	.word	0xF0772105
	.word	0x0084FBFB
	.word	0x26001964
	.word	0x70889925
	.word	0x78A0253C
	.word	0xF0774368
	.word	0x7861FB9F
	.word	0x18094369
	.word	0x80119A25
	.word	0xA81388BC
	.word	0x80468006
	.word	0x2C114681
	.word	0x2C11D025
	.word	0x2C02DC04
	.word	0xE02CD005
	.word	0x080F0C9C
	.word	0xD00F2C25
	.word	0x2048E027
	.word	0xFB86F077
	.word	0x464B3080
	.word	0x20488018
	.word	0xFB80F077
	.word	0x006D2594
	.word	0x464E1940
	.word	0xE0188070
	.word	0xF0772068
	.word	0x3048FB77
	.word	0x80084649
	.word	0xF0772030
	.word	0x3060FB71
	.word	0x8050464A
	.word	0x2040E00B
	.word	0xFB6AF077
	.word	0x464B3090
	.word	0x20308018
	.word	0xFB64F077
	.word	0x464D3070
	.word	0x1C388068
	.word	0x78003020
	.word	0x46564680
	.word	0xA8026831
	.word	0x46516B4B
	.word	0xF09F1C22
	.word	0x6979FADD
	.word	0x68CAA814
	.word	0xF09F1C39
	.word	0x9814FAD5
	.word	0x90299915
	.word	0xAC05912A
	.word	0x468A2120
	.word	0x21212500
	.word	0x20219105
	.word	0x60604240
	.word	0x60E160A0
	.word	0xA802A90A
	.word	0xC14CC84C
	.word	0x992A9829
	.word	0x910E900D
	.word	0x62A14651
	.word	0x632562E5
	.word	0x5EB8220A
	.word	0x5EF9230E
	.word	0x2600464D
	.word	0xAB135FAA
	.word	0x5F5B2502
	.word	0x46469400
	.word	0xF0779601
	.word	0x1C02FD81
	.word	0x78819825
	.word	0x021B2380
	.word	0xF0001C38
	.word	0xE18DF9C7
	.word	0x46413801
	.word	0xE1898408
	.word	0x32204642
	.word	0x1C3C9226
	.word	0x78203430
	.word	0x00C06BB9
	.word	0x46891809
	.word	0x46486BF9
	.word	0xF7FF4652
	.word	0x1C06FCB5
	.word	0x200A88BD
	.word	0x93275E3B
	.word	0x5EB9220E
	.word	0xA8169128
	.word	0x80418003
	.word	0xD10842AE
	.word	0xA8176BFA
	.word	0x46534649
	.word	0xFCF8F7FF
	.word	0x90169817
	.word	0x2D11E027
	.word	0x2D11D01D
	.word	0x2D02DC02
	.word	0xE01ED003
	.word	0xD0102D25
	.word	0x2E11E01B
	.word	0x2E25D007
	.word	0xA818D117
	.word	0xFF74F7D5
	.word	0x90169818
	.word	0xA819E013
	.word	0xFF74F7D5
	.word	0x90169819
	.word	0xA81AE00D
	.word	0xF912F7D9
	.word	0x9016981A
	.word	0xA81BE007
	.word	0xFC8AF7D8
	.word	0x9016981B
	.word	0x268DE001
	.word	0x208D00B6
	.word	0x42860080
	.word	0xAB16D077
	.word	0x5E982200
	.word	0x1A409927
	.word	0xDA002800
	.word	0x28074240
	.word	0x235ADC6D
	.word	0x2200446B
	.word	0x99285E98
	.word	0x28001A40
	.word	0x4240DA00
	.word	0xDC622807
	.word	0xF0001C38
	.word	0x0600FD39
	.word	0x29000E01
	.word	0xE11BD000
	.word	0xD11942AE
	.word	0xF0001C38
	.word	0x0600FA45
	.word	0xD1002800
	.word	0x4908E0BE
	.word	0x4008981C
	.word	0x4308213C
	.word	0xA91C901C
	.word	0xF06A4640
	.word	0x1C38FACB
	.word	0x78023020
	.word	0x21041C38
	.word	0x0000E0E3
	.word	0xFFFF0000
	.word	0xA81D2402
	.word	0x80418001
	.word	0x2D114680
	.word	0x2D11D01C
	.word	0x2D02DC02
	.word	0xE01CD003
	.word	0xD0102D25
	.word	0x2E11E019
	.word	0x2E25D007
	.word	0x2425D115
	.word	0xF7D9A81E
	.word	0x981EF8B3
	.word	0x2411E00E
	.word	0xF7D8A81F
	.word	0x981FFC2B
	.word	0xA820E008
	.word	0xFEFEF7D5
	.word	0xE0039820
	.word	0xF7D5A821
	.word	0x9821FEFF
	.word	0x4643901D
	.word	0x5F5A2500
	.word	0x2602A81D
	.word	0x1C385F83
	.word	0xF7EB1C21
	.word	0x1C38FF81
	.word	0x78023020
	.word	0x21001C38
	.word	0xF0002300
	.word	0x2000F8FD
	.word	0x80089926
	.word	0x9A26E0C0
	.word	0x28008810
	.word	0x1C38D15A
	.word	0xFCD2F000
	.word	0x28000600
	.word	0xE0B5D000
	.word	0x6BB87821
	.word	0x184000C9
	.word	0x46526BF9
	.word	0xFAE8F7FF
	.word	0x28000600
	.word	0x4640D056
	.word	0xF9A0F06A
	.word	0x46401C01
	.word	0xF9A4F06A
	.word	0xFCA4F7FF
	.word	0xAC161C06
	.word	0x5EE12300
	.word	0x22021C25
	.word	0x9B285EA8
	.word	0x9C271AC0
	.word	0x29001B09
	.word	0x4249DA00
	.word	0xDA002800
	.word	0x18084240
	.word	0x18400FC1
	.word	0x04001040
	.word	0xF09C1C31
	.word	0xAB23FC77
	.word	0x22B46018
	.word	0x6002A822
	.word	0x428A6819
	.word	0x1C18D900
	.word	0xF0776800
	.word	0x9926FA0B
	.word	0x1C388008
	.word	0x78043020
	.word	0xF077A802
	.word	0xA816FB5D
	.word	0x5EC22300
	.word	0x5E6B2102
	.word	0x9500AD02
	.word	0x98279401
	.word	0xF0779928
	.word	0x1C02FC53
	.word	0x21011C38
	.word	0xF0001C33
	.word	0xE061F89B
	.word	0x9E263801
	.word	0xE05D8030
	.word	0x8C084641
	.word	0xD1092800
	.word	0xF0001C38
	.word	0x0600FC6F
	.word	0xD1532800
	.word	0xF0001C38
	.word	0xE04FF935
	.word	0x46423801
	.word	0xE04B8410
	.word	0x5EF9230A
	.word	0x004020B4
	.word	0xD12A4281
	.word	0x280069F8
	.word	0x2380DB07
	.word	0x1C38021B
	.word	0x22012101
	.word	0xF874F000
	.word	0x240EE03A
	.word	0x20085F39
	.word	0x42814240
	.word	0x4640DC34
	.word	0xF9AAF06A
	.word	0x4640A924
	.word	0xF9DCF06A
	.word	0x30301C38
	.word	0xA8027801
	.word	0xF9F4F06A
	.word	0xA9021C38
	.word	0xF82AF7FE
	.word	0x30201C38
	.word	0x1C387802
	.word	0x23002100
	.word	0xF854F000
	.word	0x69BAE01A
	.word	0x48052300
	.word	0xDC004281
	.word	0x1C182301
	.word	0xD0052800
	.word	0xDD052A00
	.word	0x0000E00E
	.word	0x00000167
	.word	0xDB092A00
	.word	0x28002202
	.word	0x2203D000
	.word	0x021B2380
	.word	0x21011C38
	.word	0xF838F000
	.word	0x34421C3C
	.word	0x28007820
	.word	0x1C38D00E
	.word	0x78013040
	.word	0xF0001C38
	.word	0x1C01F891
	.word	0x42888C78
	.word	0x1C38D002
	.word	0xF83EF7FE
	.word	0x70202000
	.word	0x290069F9
	.word	0x68F8D002
	.word	0x60F81840
	.word	0x290069B9
	.word	0x68B8D002
	.word	0x60B81840
	.word	0x28008CB8
	.word	0x3801D001
	.word	0x8CF8E000
	.word	0x693C84B8
	.word	0xD0042C00
	.word	0x68C16860
	.word	0xF09F1C20
	.word	0xB02BF8E3
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.size func_08033918, .-func_08033918

@ ------------------------------------------------------------
@ func_08033F14  @ ROM 0x033F14  (198 bytes, 94 ins)  [Stan: func_08034180 @ 08034180]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033F14
	.type func_08033F14, %function
func_08033F14:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r7, r1, #0
	adds	r5, r2, #0
	adds	r6, r3, #0
	bl	func_08033FDC
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08033F30
	adds	r0, r4, #0
	bl	func_08031F44
.L08033F30:
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r5
	beq	.L08033F42
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08031F2C
.L08033F42:
	adds	r0, r4, #0
	adds	r0, #0x42
	movs	r1, #0
	strb	r1, [r0]
	cmp	r7, #1
	beq	.L08033F64
	cmp	r7, #1
	bgt	.L08033F58
	cmp	r7, #0
	beq	.L08033F5C
	b	.L08033F9E
.L08033F58:
	cmp	r7, #4
	bgt	.L08033F9E
.L08033F5C:
	movs	r0, #0
	str	r0, [r4, #0x18]
	str	r0, [r4, #0x1c]
	b	.L08033F9E
.L08033F64:
	adds	r0, r6, #0
	cmp	r6, #0
	bge	.L08033F6C
	rsbs	r0, r6, #0
.L08033F6C:
	adds	r6, r0, #0
	cmp	r5, #1
	beq	.L08033F8C
	cmp	r5, #1
	bgt	.L08033F7C
	cmp	r5, #0
	beq	.L08033F86
	b	.L08033F9E
.L08033F7C:
	cmp	r5, #2
	beq	.L08033F94
	cmp	r5, #3
	beq	.L08033F9A
	b	.L08033F9E
.L08033F86:
	str	r6, [r4, #0x1c]
	str	r1, [r4, #0x18]
	b	.L08033F9E
.L08033F8C:
	rsbs	r0, r6, #0
	str	r0, [r4, #0x1c]
	str	r1, [r4, #0x18]
	b	.L08033F9E
.L08033F94:
	rsbs	r0, r6, #0
	str	r0, [r4, #0x18]
	b	.L08033F9C
.L08033F9A:
	str	r6, [r4, #0x18]
.L08033F9C:
	str	r1, [r4, #0x1c]
.L08033F9E:
	adds	r0, r4, #0
	adds	r0, #0x40
	adds	r5, r0, #0
	ldrb	r0, [r5]
	cmp	r7, r0
	beq	.L08033FD2
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r7, #2
	beq	.L08033FB8
	cmp	r7, #3
	beq	.L08033FBC
	b	.L08033FBE
.L08033FB8:
	movs	r1, #8
	b	.L08033FC2
.L08033FBC:
	movs	r1, #5
.L08033FBE:
	cmp	r1, #0
	blt	.L08033FCC
.L08033FC2:
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_08032118
	b	.L08033FD2
.L08033FCC:
	adds	r0, r4, #0
	bl	func_0803215C
.L08033FD2:
	strb	r7, [r5]
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08033F14, .-func_08033F14

@ ------------------------------------------------------------
@ func_08033FDC  @ ROM 0x033FDC  (20 bytes, 10 ins)  [Stan: func_08034248 @ 08034248]
@   refs: 0x080F0CB0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033FDC
	.type func_08033FDC, %function
func_08033FDC:
	ldr	r3, [pc, #0x10]
	adds	r0, #0x30
	ldrb	r2, [r0]
	lsls	r0, r2, #2
	adds	r0, r0, r2
	adds	r0, r0, r1
	lsls	r0, r0, #1
	adds	r0, r0, r3
	ldrh	r0, [r0]
	bx	lr
	.word	0x080F0CB0
	.size func_08033FDC, .-func_08033FDC

@ ------------------------------------------------------------
@ func_08033FF4  @ ROM 0x033FF4  (114 bytes, 52 ins)  [Stan: func_08034260 @ 08034260]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08033FF4
	.type func_08033FF4, %function
func_08033FF4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x1c
	adds	r6, r0, #0
	adds	r7, r6, #0
	adds	r7, #0x41
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L08034008
	movs	r0, #0
	b	.L0803405E
.L08034008:
	ldr	r5, [r6]
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0801FC28
	ldr	r0, [r6, #0x34]
	bl	func_0809E094
	ldr	r1, [r6, #0x3c]
	str	r0, [sp]
	ldr	r0, [r6, #0x38]
	str	r0, [sp, #4]
	add	r0, sp, #8
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_08032E88
	add	r0, sp, #8
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bne	.L0803403E
	movs	r0, #1
	strb	r0, [r7]
	movs	r0, #0
	b	.L0803405E
.L0803403E:
	ldr	r0, [r6, #0x38]
	adds	r1, r6, #0
	adds	r1, #0x30
	ldrb	r1, [r1]
	add	r2, sp, #8
	bl	func_0809E3C0
	ldr	r1, [pc, #0x18]
	ldr	r0, [sp, #0x18]
	ands	r0, r1
	str	r0, [sp, #0x18]
	ldr	r0, [r6, #0x34]
	add	r1, sp, #0x18
	bl	func_0809E21C
	movs	r0, #1
.L0803405E:
	add	sp, #0x1c
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFF0000
	.size func_08033FF4, .-func_08033FF4

@ ------------------------------------------------------------
@ func_0803406C  @ ROM 0x03406C  (134 bytes, 58 ins)  [Stan: func_080342D8 @ 080342D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803406C
	.type func_0803406C, %function
func_0803406C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r0, [r5, #0x34]
	bl	func_0809DD74
	bl	func_08033684
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803408E
	adds	r0, r5, #0
	bl	func_08033FF4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080340EA
.L0803408E:
	movs	r0, #0xb4
	bl	func_080AB1C0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x58]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x54]
	ands	r1, r0
	str	r1, [sp]
	ldr	r4, [r5, #0x34]
	adds	r0, r4, #0
	bl	func_0809E094
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0809E0A4
	adds	r1, r0, #0
	movs	r0, #0x80
	lsls	r0, r0, #1
	subs	r0, r0, r1
	bl	func_080AB1C0
	lsrs	r0, r0, #6
	adds	r0, #2
	lsls	r0, r0, #0x18
	ldr	r2, [pc, #0x30]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp]
	ldr	r0, [r5, #0x34]
	mov	r1, sp
	bl	func_0809E210
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r2, [r0]
	adds	r0, r5, #0
	movs	r1, #0
	movs	r3, #0
	bl	func_08033F14
.L080340EA:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
	.size func_0803406C, .-func_0803406C

@ ------------------------------------------------------------
@ func_08034100  @ ROM 0x034100  (1486 bytes, 106 ins)  [Stan: func_0803436C @ 0803436C]
@   refs: 0x080341CC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08034100
	.type func_08034100, %function
func_08034100:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	str	r0, [sp, #0x24]
	ldr	r0, [r0]
	str	r0, [sp, #0x28]
	ldr	r3, [sp, #0x24]
	adds	r3, #0x30
	ldrb	r1, [r3]
	ldr	r2, [sp, #0x24]
	ldr	r0, [r2, #0x38]
	lsls	r1, r1, #3
	mov	r2, sp
	adds	r1, r0, r1
	ldm	r1!, {r4, r5}
	stm	r2!, {r4, r5}
	ldrb	r1, [r3]
	bl	func_0809E3CC
	ldr	r0, [sp, #0x24]
	ldr	r1, [r0, #0x3c]
	mov	r0, sp
	ldr	r2, [sp, #0x28]
	bl	func_08033318
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08034140
	b	.L0803468E
.L08034140:
	ldr	r1, [sp, #0x24]
	ldr	r5, [r1, #0x10]
	cmp	r5, #0
	beq	.L080341AE
	ldr	r2, [r1, #0x3c]
	add	r4, sp, #0x18
	adds	r0, r4, #0
	mov	r1, sp
	ldr	r3, [sp, #0x28]
	bl	func_080335C4
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #4
	beq	.L08034178
	cmp	r0, #4
	bgt	.L0803416C
	cmp	r0, #3
	beq	.L08034172
	b	.L08034198
.L0803416C:
	cmp	r0, #5
	beq	.L08034192
	b	.L08034198
.L08034172:
	ldrh	r0, [r4, #2]
	subs	r0, #0x18
	b	.L08034196
.L08034178:
	movs	r0, #2
	ldrsh	r2, [r4, r0]
	mov	r0, sp
	ldrb	r0, [r0, #1]
	movs	r1, #7
	ands	r0, r1
	adds	r1, r2, #0
	adds	r1, #0x18
	cmp	r0, #3
	bhi	.L0803418E
	subs	r1, #0x38
.L0803418E:
	strh	r1, [r4, #2]
	b	.L08034198
.L08034192:
	ldrh	r0, [r4, #2]
	subs	r0, #0x28
.L08034196:
	strh	r0, [r4, #2]
.L08034198:
	ldr	r0, [sp, #0x24]
	adds	r0, #0x30
	ldrb	r1, [r0]
	movs	r0, #0
	ldrsh	r2, [r4, r0]
	add	r0, sp, #0x18
	movs	r4, #2
	ldrsh	r3, [r0, r4]
	adds	r0, r5, #0
	bl	func_08034990
.L080341AE:
	mov	r0, sp
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	cmp	r0, #8
	bls	.L080341BC
	b	.L0803468E
.L080341BC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080341CC
	.word	0x0803468E
	.word	0x080341F0
	.word	0x08034278
	.word	0x0803437E
	.word	0x080343AA
	.word	0x080343D8
	.word	0x08034414
	.word	0x08034580
	.word	0x080345C8
	.word	0x682D9D0A
	.word	0x20D846A9
	.word	0x99094481
	.word	0x5E8E220A
	.word	0x5F4C250E
	.word	0xAC0246A0
	.word	0x88212202
	.word	0x1C184B19
	.word	0x43104008
	.word	0x04368020
	.word	0x203F0C31
	.word	0x40014682
	.word	0x78650089
	.word	0x1C102203
	.word	0x43084028
	.word	0x0DB67060
	.word	0x1C188861
	.word	0x43304008
	.word	0x46418060
	.word	0x46880409
	.word	0x46550C08
	.word	0x00804028
	.word	0x400A78E1
	.word	0x70E24302
	.word	0x0D804640
	.word	0x88A04680
	.word	0x46414003
	.word	0x80A3430B
	.word	0x682A464D
	.word	0x1C21980A
	.word	0xFF30F09E
	.word	0x46A02601
	.word	0x0000E20F
	.word	0xFFFFFC00
	.word	0x4681A802
	.word	0xFEA6F7DA
	.word	0x6809990A
	.word	0x22E04688
	.word	0x9C094490
	.word	0x5E25200A
	.word	0x5E66210E
	.word	0x2202AF04
	.word	0x4B1E8839
	.word	0x40081C18
	.word	0x80384310
	.word	0x0C29042D
	.word	0x4692223F
	.word	0x00894011
	.word	0x2203787C
	.word	0x40201C10
	.word	0x70784308
	.word	0x88790DAD
	.word	0x40081C18
	.word	0x80784328
	.word	0x0C300436
	.word	0x40204654
	.word	0x78F90080
	.word	0x4302400A
	.word	0x0DB670FA
	.word	0x400388B8
	.word	0x80BB4333
	.word	0x682B4645
	.word	0x1C39980A
	.word	0xF09E464A
	.word	0x4648FEEF
	.word	0xFEAAF7DA
	.word	0x46C80600
	.word	0xD0002800
	.word	0x4640E1C5
	.word	0xFEBAF7DA
	.word	0xD0052800
	.word	0xD0212801
	.word	0x0000E1BD
	.word	0xFFFFFC00
	.word	0x6804980A
	.word	0x004921AE
	.word	0xAD071864
	.word	0x46411C38
	.word	0xFEACF7DA
	.word	0x46687839
	.word	0x78003011
	.word	0x43080200
	.word	0x31124669
	.word	0x04097809
	.word	0x1C284301
	.word	0xFECAF7D9
	.word	0x980A6822
	.word	0xF09E1C29
	.word	0xE012FEBD
	.word	0x68149A0A
	.word	0x006D25AE
	.word	0x466D1964
	.word	0x4640351D
	.word	0xFEB0F7DA
	.word	0x1C281C01
	.word	0xFEDCF7D9
	.word	0x980A6822
	.word	0xF09E1C29
	.word	0x2600FEA9
	.word	0x9909E189
	.word	0x24FF6BC8
	.word	0x190000A4
	.word	0xF7D82101
	.word	0x9A09FA15
	.word	0x19006BD0
	.word	0x78494669
	.word	0xFA2CF7D8
	.word	0x68209C0A
	.word	0x466930A0
	.word	0x68027849
	.word	0x9909E02B
	.word	0x4C096BC8
	.word	0x21011900
	.word	0xFF54F7D8
	.word	0x6BD09A09
	.word	0x46691900
	.word	0xF7D87849
	.word	0x9C0AFF6B
	.word	0x309C6820
	.word	0x78494669
	.word	0xE0166802
	.word	0x000005DC
	.word	0x6BC89909
	.word	0x19004C0C
	.word	0xF7D82101
	.word	0x9A09FF3D
	.word	0x19006BD0
	.word	0x78494669
	.word	0xFF90F7D8
	.word	0x68229C0A
	.word	0x4668329C
	.word	0x31107841
	.word	0x1C206812
	.word	0xFE62F09E
	.word	0xAD022602
	.word	0xE14046A8
	.word	0x000005DC
	.word	0x78414668
	.word	0x9A0A3136
	.word	0x6C026810
	.word	0xF09E980A
	.word	0x1C07FE53
	.word	0xD1002F00
	.word	0x6978E12F
	.word	0x1C386D01
	.word	0xFE48F09E
	.word	0x28000600
	.word	0x6978D004
	.word	0x1C386F01
	.word	0xFE40F09E
	.word	0x6D416978
	.word	0xF09E1C38
	.word	0x0600FE3B
	.word	0x46A0AC02
	.word	0xD0452800
	.word	0x6F416978
	.word	0xF09E1C38
	.word	0x211CFE31
	.word	0xD81E2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x0803447C
	.word	0x08034494
	.word	0x08034498
	.word	0x0803449C
	.word	0x080344A0
	.word	0x080344A4
	.word	0x080344A8
	.word	0xE008211C
	.word	0xE006211D
	.word	0xE004211E
	.word	0xE002211F
	.word	0xE0002120
	.word	0x9D0A2121
	.word	0x20AE682C
	.word	0x18240040
	.word	0x361E466E
	.word	0x1C28AD02
	.word	0xFBE4F7D9
	.word	0x46687829
	.word	0x78003009
	.word	0x43080200
	.word	0x310A4669
	.word	0x04097809
	.word	0x1C304301
	.word	0xFE00F7D9
	.word	0x980A6822
	.word	0xF09E1C31
	.word	0x46A8FDF3
	.word	0x6D816978
	.word	0xF09E1C38
	.word	0x0600FDEB
	.word	0xD03A2800
	.word	0x6F816978
	.word	0xF09E1C38
	.word	0x2105FDE3
	.word	0xD81E2805
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08034518
	.word	0x08034530
	.word	0x08034534
	.word	0x08034538
	.word	0x0803453C
	.word	0x08034540
	.word	0x08034544
	.word	0xE0082105
	.word	0xE0062106
	.word	0xE0042107
	.word	0xE0022108
	.word	0xE0002109
	.word	0x9A0A210A
	.word	0x24AE6815
	.word	0x192D0064
	.word	0x361F466E
	.word	0x1C20AC08
	.word	0xFCEAF7D9
	.word	0x1C307821
	.word	0xFDE2F7D9
	.word	0x980A682A
	.word	0xF09E1C31
	.word	0x6978FDAF
	.word	0x68023088
	.word	0x213C1C38
	.word	0xFDA8F09E
	.word	0xE0882602
	.word	0x78414668
	.word	0x9D0A312E
	.word	0x6C026828
	.word	0xF09E1C28
	.word	0x1C04FD9D
	.word	0xD07A2C00
	.word	0x6D016960
	.word	0xF09E1C20
	.word	0x0600FD93
	.word	0xD0042800
	.word	0x6F016960
	.word	0xF09E1C20
	.word	0x6960FD8B
	.word	0x68023088
	.word	0x213C1C20
	.word	0xFD86F09E
	.word	0xA8022602
	.word	0xE0644680
	.word	0x78414668
	.word	0x344C1C0C
	.word	0x6BD09A09
	.word	0x00AD25FF
	.word	0xF7D81940
	.word	0x2800F851
	.word	0x7980D055
	.word	0x0F400740
	.word	0x2805270F
	.word	0x0080D81D
	.word	0x18404901
	.word	0x46876800
	.word	0x080345FC
	.word	0x08034614
	.word	0x08034618
	.word	0x0803461C
	.word	0x08034620
	.word	0x08034624
	.word	0x08034628
	.word	0xE008270F
	.word	0xE0062710
	.word	0xE0042711
	.word	0xE0022712
	.word	0xE0002713
	.word	0x99092714
	.word	0x68016808
	.word	0x1C216BCA
	.word	0xFD4AF09E
	.word	0x6BD09A09
	.word	0x00A424FF
	.word	0x46691900
	.word	0xF7D87849
	.word	0x9D0AF9A7
	.word	0x20AE682C
	.word	0x18240040
	.word	0x3621466E
	.word	0x1C28AD02
	.word	0xF7D91C39
	.word	0x7829FB13
	.word	0x30094668
	.word	0x02007800
	.word	0x46694308
	.word	0x7809310A
	.word	0x43010409
	.word	0xF7D91C30
	.word	0x6822FD2F
	.word	0x1C31980A
	.word	0xFD22F09E
	.word	0x46A82602
	.byte	0x01
	.byte	0xE0
.L0803468E:
	movs	r0, #0
	b	.L080346BE
	.word	0x4640490F
	.word	0xF09E2203
	.word	0x2E03FD58
	.word	0x20C8D00D
	.word	0xFD8DF076
	.word	0x19914642
	.word	0x42887809
	.word	0x9C09D205
	.word	0x1C316B60
	.word	0xF0692201
	.word	0x2001FD0C
.L080346BE:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0CF6
	.size func_08034100, .-func_08034100

@ ------------------------------------------------------------
@ func_080346D4  @ ROM 0x0346D4  (210 bytes, 91 ins)  [Stan: func_08034940 @ 08034940]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080346D4
	.type func_080346D4, %function
func_080346D4:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldrh	r2, [r0, #0xa]
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bls	.L08034710
	subs	r0, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	lsls	r0, r2, #0x15
	lsrs	r0, r0, #0x1a
	adds	r1, r1, r0
	adds	r0, r5, #0
	adds	r0, #0x30
	ldrb	r0, [r0]
	ldr	r2, [pc, #0x30]
	adds	r0, r0, r2
	cmp	r1, r0
	blo	.L0803479C
.L08034710:
	ldrh	r0, [r5, #4]
	cmp	r0, #0x11
	beq	.L08034740
	cmp	r0, #0x11
	ble	.L08034758
	cmp	r0, #0x25
	bne	.L08034758
	mov	r4, sp
	mov	r0, sp
	bl	func_08009AE4
	mov	r0, sp
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	movs	r0, #2
	ldrsh	r3, [r4, r0]
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0801FC0C
	b	.L08034758
	.word	0x03850000
	.byte	0x00
	.byte	0x00
.L08034740:
	add	r4, sp, #4
	adds	r0, r4, #0
	bl	func_08009AF0
	movs	r1, #0
	ldrsh	r2, [r4, r1]
	movs	r0, #2
	ldrsh	r3, [r4, r0]
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_0801FC0C
.L08034758:
	ldr	r0, [r5, #0x38]
	adds	r1, r5, #0
	adds	r1, #0x30
	ldrb	r1, [r1]
	bl	func_0809E3CC
	ldr	r0, [r5, #0x34]
	add	r1, sp, #8
	bl	func_0809E234
	movs	r2, #0xa
	ldrsh	r1, [r5, r2]
	movs	r0, #0xb4
	lsls	r0, r0, #1
	cmp	r1, r0
	bne	.L0803477C
	movs	r2, #1
	b	.L08034786
.L0803477C:
	ldr	r0, [pc, #0x18]
	movs	r2, #2
	cmp	r1, r0
	bgt	.L08034786
	movs	r2, #3
.L08034786:
	movs	r3, #0x80
	lsls	r3, r3, #8
	adds	r0, r5, #0
	movs	r1, #1
	bl	func_08033F14
	movs	r0, #1
	b	.L0803479E
	.word	0x01670000
	.byte	0x00
	.byte	0x00
.L0803479C:
	movs	r0, #0
.L0803479E:
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080346D4, .-func_080346D4

@ ------------------------------------------------------------
@ func_080347A8  @ ROM 0x0347A8  (128 bytes, 61 ins)  [Stan: func_08034A14 @ 08034A14]
@   refs: 0x080E5D44, 0x080F0D18, 0x080F0D50
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080347A8
	.type func_080347A8, %function
func_080347A8:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #0x10
	mov	r8, r0
	adds	r4, r1, #0
	ldr	r0, [pc, #0x70]
	mov	sb, r0
	adds	r5, r4, #0
	adds	r5, #0x30
	ldrb	r0, [r5]
	lsls	r0, r0, #2
	add	r0, sb
	ldr	r3, [r0]
	movs	r6, #0
	str	r6, [sp]
	movs	r0, #4
	str	r0, [sp, #4]
	str	r6, [sp, #8]
	add	r0, sp, #0xc
	strb	r6, [r0]
	mov	r0, r8
	movs	r2, #3
	bl	func_08032250
	ldr	r0, [pc, #0x4c]
	mov	r1, r8
	str	r0, [r1, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x68]
	bl	func_080D30C8
	adds	r1, r0, #0
	ldr	r2, [pc, #0x40]
	ldrb	r5, [r5]
	lsls	r0, r5, #1
	adds	r0, r0, r2
	ldrh	r2, [r0]
	ldr	r3, [r4]
	lsls	r5, r5, #2
	add	r5, sb
	mov	r0, r8
	adds	r0, #0x8c
	movs	r4, #2
	str	r4, [sp]
	ldr	r4, [r5]
	str	r4, [sp, #4]
	add	r4, sp, #8
	strb	r6, [r4]
	bl	func_080A4438
	mov	r0, r8
	adds	r0, #0xd0
	strh	r6, [r0]
	mov	r0, r8
	add	sp, #0x10
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080F0D18
	.word	0x080E5D44
	.word	0x080F0D50
	.word	0x1C04B510
	.word	0xFDB2F7FD
	.word	0x30D01C20
	.word	0x28008800
	.word	0x1C21D016
	.word	0x780831CB
	.word	0xD10A2800
	.word	0x30B41C20
	.word	0xFEEEF029
	.word	0x28000780
	.word	0x1C21DA05
	.word	0x200131C8
	.word	0x2000E000
	.word	0x1C217008
	.word	0x880831D0
	.word	0x80083801
	.word	0xBC01BC10
	.word	0x00004700
	.size func_080347A8, .-func_080347A8

@ ------------------------------------------------------------
@ func_0803487C  @ ROM 0x03487C  (274 bytes, 128 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803487C
	.type func_0803487C, %function
func_0803487C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08032424
	adds	r0, r5, #0
	adds	r0, #0xd0
	ldrh	r0, [r0]
	cmp	r0, #0
	beq	.L0803497E
	add	r3, sp, #0x34
	ldr	r0, [r4]
	ldr	r1, [r4, #8]
	str	r0, [sp, #0x34]
	str	r1, [r3, #4]
	adds	r0, r5, #0
	adds	r0, #0xcc
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	adds	r0, #2
	movs	r6, #0
	ldrsh	r2, [r0, r6]
	movs	r6, #0xc
	ldrsh	r0, [r4, r6]
	subs	r1, r1, r0
	mov	sb, r1
	movs	r1, #0xe
	ldrsh	r0, [r4, r1]
	subs	r0, r2, r0
	mov	r8, r0
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r4, r0, r2
	adds	r6, r5, #0
	adds	r6, #0x8c
	mov	sl, r3
	adds	r0, r5, #0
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
	bl	func_080D30D0
	add	r7, sp, #0x14
	mov	r2, sl
	ldr	r3, [r2, #4]
	ldr	r2, [r6]
	adds	r0, r5, #0
	adds	r0, #0x90
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08034928
	ldrh	r0, [r6, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x9c
	str	r4, [sp]
	adds	r4, r7, #0
	str	r4, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	mov	r2, r8
	movs	r3, #0x55
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L0803492A
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08034928:
	movs	r0, #0
.L0803492A:
	cmp	r0, #0
	beq	.L0803497E
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	beq	.L0803497E
	mov	r0, sl
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08034960
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0803497A
.L08034960:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0803497A
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0803497A:
	movs	r0, #0
	strb	r0, [r5]
.L0803497E:
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803487C, .-func_0803487C

@ ------------------------------------------------------------
@ func_08034990  @ ROM 0x034990  (64 bytes, 31 ins)  [Stan: func_08034BFC @ 08034BFC]
@   refs: 0x080F0D50
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08034990
	.type func_08034990, %function
func_08034990:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r2, #0
	adds	r5, r3, #0
	ldr	r0, [pc, #0x34]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r1, [r1]
	adds	r0, r6, #0
	adds	r0, #0xb4
	bl	func_0805E5A4
	adds	r0, r6, #0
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
	adds	r0, #2
	strh	r5, [r0]
	adds	r1, r6, #0
	adds	r1, #0xd0
	movs	r0, #0x3c
	strh	r0, [r1]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080F0D50
	.word	0x78003030
	.word	0x00004770
	.word	0x47706900
	.size func_08034990, .-func_08034990

@ ------------------------------------------------------------
@ func_080349E0  @ ROM 0x0349E0  (24 bytes, 11 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080349E0
	.type func_080349E0, %function
func_080349E0:
	push	{r4, lr}
	adds	r4, r1, #0
	adds	r3, r2, #0
	adds	r1, r0, #0
	adds	r1, #0x30
	ldrb	r1, [r1]
	adds	r2, r4, #0
	bl	func_08033918
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080349E0, .-func_080349E0

@ ------------------------------------------------------------
@ func_080349F8  @ ROM 0x0349F8  (134 bytes, 62 ins)  [Stan: func_08034C64 @ 08034C64]
@   refs: 0x080F221C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080349F8
	.type func_080349F8, %function
func_080349F8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r1, #0
	ldr	r4, [pc, #0x70]
	ldr	r1, [r4]
	bl	func_080D30C8
	ldr	r1, [r4, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r5, [r0]
	cmp	r5, #0
	beq	.L08034A74
	ldrh	r1, [r6]
	lsls	r0, r1, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08034A20
	adds	r2, #0x18
.L08034A20:
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #2
	lsls	r1, r1, #0x15
	lsrs	r1, r1, #0x1a
	adds	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r4, [r5, #4]
	ldrh	r1, [r5]
	lsls	r1, r1, #3
	adds	r1, r4, r1
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r4, #0
	add	r2, sp, #4
	movs	r3, #0
	bl	func_080D7684
	subs	r0, r0, r4
	asrs	r0, r0, #3
	subs	r0, #1
	ldrh	r1, [r5]
	cmp	r0, r1
	bhs	.L08034A74
	ldr	r1, [r5, #4]
	lsls	r0, r0, #3
	adds	r0, r0, r1
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq	.L08034A74
	ldrh	r1, [r0, #0xa]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	movs	r0, #0x1d
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	b	.L08034A76
	.word	0x221C0000
	.byte	0x0F
	.byte	0x08
.L08034A74:
	movs	r0, #0
.L08034A76:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080349F8, .-func_080349F8

@ ------------------------------------------------------------
@ func_08034A80  @ ROM 0x034A80  (196 bytes, 87 ins)
@   refs: 0x080E6618
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08034A80
	.type func_08034A80, %function
func_08034A80:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	adds	r7, r3, #0
	add	r0, sp, #4
	adds	r1, r5, #0
	bl	func_0809DD64
	ldrh	r1, [r5, #0x12]
	ldr	r0, [pc, #8]
	cmp	r1, r0
	beq	.L08034AA4
	adds	r0, r1, #0
	b	.L08034AA6
	.word	0x0000FFFF
.L08034AA4:
	ldr	r0, [sp, #0x24]
.L08034AA6:
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r6, #0
	add	r2, sp, #4
	movs	r3, #2
	bl	func_08031E70
	ldr	r0, [pc, #0x68]
	str	r0, [r4, #0x14]
	str	r5, [r4, #0x30]
	str	r7, [r4, #0x34]
	ldr	r0, [sp, #0x20]
	str	r0, [r4, #0x38]
	ldrb	r0, [r5, #0xc]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	adds	r1, r4, #0
	adds	r1, #0x3c
	movs	r2, #0
	strb	r0, [r1]
	ldrh	r0, [r5, #0xc]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x1b
	adds	r1, #1
	strb	r0, [r1]
	ldrb	r0, [r5, #0xd]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x3f
	strb	r2, [r0]
	ldr	r0, [r5, #0xc]
	lsls	r0, r0, #7
	lsrs	r0, r0, #0x16
	adds	r1, #2
	strh	r0, [r1]
	adds	r1, #2
	ldr	r0, [sp, #0x2c]
	strh	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0x44
	mov	r1, sp
	ldrh	r1, [r1, #0x24]
	strh	r1, [r0]
	adds	r1, r4, #0
	adds	r1, #0x46
	ldr	r0, [sp, #0x28]
	strh	r0, [r1]
	ldr	r0, [r4, #0x30]
	ldrh	r1, [r0, #0x12]
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bne	.L08034B28
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_08034C94
	b	.L08034B3A
	.word	0x66180000
	.word	0xFFFF080E
	.byte	0x00
	.byte	0x00
.L08034B28:
	movs	r0, #1
	strb	r0, [r4, #6]
	ldrh	r1, [r5, #0x12]
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08034B3A
	adds	r0, r4, #0
	bl	func_08031F44
.L08034B3A:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xB082B570
	.word	0x1C0E1C05
	.word	0x61684808
	.word	0x46686B2C
	.word	0xF7FD1C29
	.word	0x1C20F9D5
	.word	0xF0694669
	.word	0x79A8F91F
	.word	0xD0052800
	.word	0x6B288C69
	.word	0xE0048241
	.word	0x080E6618
	.word	0x48256B29
	.word	0x6BA88248
	.word	0xD02F2800
	.word	0x1C286B2B
	.word	0x7801303C
	.word	0x4021241F
	.word	0x20207B1A
	.word	0x40104240
	.word	0x73184308
	.word	0x1C286B2B
	.word	0x7801303D
	.word	0x4001201F
	.word	0x899A0149
	.word	0x40104819
	.word	0x81984308
	.word	0x1C286B2B
	.word	0x7801303E
	.word	0x00894021
	.word	0x207D7B5A
	.word	0x40104240
	.word	0x73584308
	.word	0x1C286B2B
	.word	0x88023040
	.word	0x40024810
	.word	0x68D803D2
	.word	0x4008490F
	.word	0x60D84310
	.word	0x6168480E
	.word	0x29006929
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF09E2103
	.word	0x2001FA6B
	.word	0x28004030
	.word	0x1C28D002
	.word	0xFD02F7CB
	.word	0xBC70B002
	.word	0x4700BC01
	.word	0x0000FFFF
	.word	0xFFFFFC1F
	.word	0x000003FF
	.word	0xFE007FFF
	.word	0x080E5690
	.word	0x1C04B510
	.word	0xFFC6F7EA
	.word	0xF0696B20
	.word	0xBC10F8F3
	.word	0x4700BC01
	.word	0x2100B500
	.word	0x69417181
	.word	0x21016BCA
	.word	0xFA44F09E
	.word	0x4700BC01
	.word	0x1C04B510
	.word	0xFA62F000
	.word	0x28008CA0
	.word	0x3801D001
	.word	0x8CE0E000
	.word	0x692284A0
	.word	0xD0042A00
	.word	0x68C16850
	.word	0xF09E1C10
	.word	0xBC10FA2D
	.word	0x4700BC01
	.word	0x1C02B500
	.word	0x8A086B11
	.word	0xD1022800
	.word	0x30421C10
	.word	0xBC028800
	.word	0x00004708
	.word	0x82016B00
	.word	0x00004770
	.size func_08034A80, .-func_08034A80

@ ------------------------------------------------------------
@ func_08034C94  @ ROM 0x034C94  (1152 bytes, 558 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08034C94
	.type func_08034C94, %function
func_08034C94:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r6, r0, #0
	str	r1, [sp, #0x14]
	cmp	r1, #0
	bgt	.L08034CAA
	b	.L08035104
.L08034CAA:
	ldr	r1, [r6, #0x38]
	movs	r0, #0x3c
	adds	r0, r0, r6
	mov	r8, r0
	adds	r2, r6, #0
	adds	r2, #0x3d
	str	r2, [sp, #0x30]
	cmp	r1, #0
	bne	.L08034CBE
	b	.L080350A6
.L08034CBE:
	ldr	r3, [sp, #0x14]
	cmp	r3, #2
	ble	.L08034CD0
	ldr	r0, [r6, #0x34]
	ldr	r1, [r1]
	bl	func_080D30C8
	mov	r4, r8
	strb	r0, [r4]
.L08034CD0:
	ldr	r0, [r6, #0x38]
	mov	r2, r8
	ldrb	r1, [r2]
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r7, [r1]
	cmp	r7, #0
	bne	.L08034CE4
	b	.L080350A6
.L08034CE4:
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r3, #0xa2
	lsls	r3, r3, #1
	adds	r1, r1, r3
	ldr	r1, [r1]
	bl	func_080D30C8
	ldrh	r3, [r0, #0xa]
	lsls	r0, r3, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08034D02
	adds	r2, #0x18
.L08034D02:
	lsls	r1, r2, #4
	subs	r1, r1, r2
	lsls	r1, r1, #2
	lsls	r0, r3, #0x15
	lsrs	r0, r0, #0x1a
	adds	r1, r1, r0
	mov	sl, r1
	ldr	r4, [sp, #0x14]
	cmp	r4, #2
	ble	.L08034D3E
	str	r1, [sp, #0xc]
	ldr	r4, [r7, #4]
	ldrh	r1, [r7]
	lsls	r1, r1, #3
	adds	r1, r4, r1
	add	r2, sp, #0xc
	movs	r5, #0
	str	r5, [sp]
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_080D7684
	subs	r0, r0, r4
	asrs	r0, r0, #3
	subs	r0, #1
	ldr	r1, [sp, #0x30]
	strb	r0, [r1]
	adds	r0, r6, #0
	adds	r0, #0x3e
	strb	r5, [r0]
.L08034D3E:
	ldr	r2, [sp, #0x30]
	ldrb	r1, [r2]
	ldrh	r3, [r7]
	cmp	r1, r3
	blo	.L08034D4A
	b	.L080350A6
.L08034D4A:
	lsls	r1, r1, #3
	ldr	r0, [r7, #4]
	adds	r3, r0, r1
	ldr	r4, [r3, #4]
	str	r4, [sp, #0x18]
	cmp	r4, #0
	bne	.L08034D5A
	b	.L080350A6
.L08034D5A:
	movs	r0, #0
	str	r0, [sp, #0x1c]
	ldr	r4, [r4]
	cmp	r4, #0
	bne	.L08034D66
	b	.L08035024
.L08034D66:
	ldr	r2, [sp, #0x18]
	ldrh	r1, [r2, #4]
	cmp	r1, #0
	bne	.L08034D70
	b	.L08035024
.L08034D70:
	adds	r0, r6, #0
	adds	r0, #0x3e
	ldrb	r2, [r0]
	mov	sb, r0
	cmp	r2, r1
	blo	.L08034D7E
	b	.L080350A6
.L08034D7E:
	ldr	r0, [sp, #0x18]
	movs	r1, #6
	ldrsh	r7, [r0, r1]
	movs	r1, #8
	ldrsh	r0, [r0, r1]
	mov	r8, r0
	ldr	r1, [sp, #0x18]
	ldrb	r0, [r1, #0xb]
	lsls	r1, r0, #0x1c
	lsrs	r5, r1, #0x1e
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L08034D9A
	b	.L08034F18
.L08034D9A:
	str	r4, [sp, #0x20]
	ldrh	r0, [r3]
	movs	r1, #0
	cmp	sl, r0
	blo	.L08034DA8
	mov	r2, sl
	subs	r1, r2, r0
.L08034DA8:
	str	r1, [sp, #0x10]
	ldr	r3, [sp, #0x14]
	cmp	r3, #2
	ble	.L08034DDC
	ldr	r0, [sp, #0x18]
	ldrh	r1, [r0, #4]
	lsls	r1, r1, #3
	adds	r1, r4, r1
	add	r2, sp, #0x10
	ldr	r3, [sp, #0x1c]
	str	r3, [sp]
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_080DC120
	subs	r0, r0, r4
	asrs	r0, r0, #3
	mov	r4, sb
	strb	r0, [r4]
	ldr	r0, [sp, #0x18]
	ldrh	r1, [r0, #4]
	ldrb	r0, [r4]
	cmp	r0, r1
	blo	.L08034DDC
	subs	r0, r1, #1
	strb	r0, [r4]
.L08034DDC:
	mov	r1, sb
	ldrb	r0, [r1]
	lsls	r0, r0, #3
	ldr	r2, [sp, #0x20]
	adds	r4, r2, r0
	movs	r3, #0
	str	r3, [sp, #0x24]
	adds	r0, r6, #0
	adds	r0, #0x20
	str	r0, [sp, #0x2c]
	cmp	r2, r4
	beq	.L08034E28
.L08034DF4:
	ldrh	r1, [r2]
	str	r1, [sp, #0x24]
	movs	r3, #2
	ldrsh	r1, [r2, r3]
	ldrb	r0, [r2, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L08034E14
	cmp	r7, r1
	beq	.L08034E22
	movs	r5, #3
	cmp	r7, r1
	ble	.L08034E10
	movs	r5, #2
.L08034E10:
	adds	r7, r1, #0
	b	.L08034E22
.L08034E14:
	cmp	r8, r1
	beq	.L08034E22
	movs	r5, #0
	cmp	r8, r1
	ble	.L08034E20
	movs	r5, #1
.L08034E20:
	mov	r8, r1
.L08034E22:
	adds	r2, #8
	cmp	r2, r4
	bne	.L08034DF4
.L08034E28:
	movs	r1, #0
	ldrb	r0, [r4, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L08034E34
	movs	r1, #1
.L08034E34:
	mov	sb, r1
	movs	r1, #2
	ldrsh	r0, [r4, r1]
	mov	r3, r8
	subs	r2, r0, r3
	mov	r1, sb
	cmp	r1, #0
	beq	.L08034E46
	subs	r2, r0, r7
.L08034E46:
	str	r2, [sp, #0x28]
	cmp	r2, #0
	beq	.L08034EA2
	ldrh	r0, [r4]
	ldr	r3, [sp, #0x24]
	subs	r0, r0, r3
	movs	r1, #0x19
	adds	r3, r0, #0
	muls	r3, r1, r3
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r1, [r0]
	mov	sl, r0
	cmp	r1, #0
	bne	.L08034E6E
	lsls	r0, r2, #0x10
	adds	r1, r3, #0
	bl	func_080D0680
	b	.L08034E70
.L08034E6E:
	movs	r0, #0
.L08034E70:
	mov	r2, sb
	cmp	r2, #0
	beq	.L08034E86
	movs	r5, #3
	ldr	r3, [sp, #0x28]
	cmp	r3, #0
	bge	.L08034E80
	movs	r5, #2
.L08034E80:
	str	r0, [r6, #0x18]
	movs	r0, #0
	b	.L08034E8E
.L08034E86:
	ldr	r1, [sp, #0x28]
	lsrs	r5, r1, #0x1f
	mov	r2, sb
	str	r2, [r6, #0x18]
.L08034E8E:
	str	r0, [r6, #0x1c]
	movs	r3, #0
	str	r3, [sp, #0x1c]
	mov	r1, sl
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08034EA6
	movs	r2, #1
	str	r2, [sp, #0x1c]
	b	.L08034EA6
.L08034EA2:
	str	r2, [r6, #0x18]
	str	r2, [r6, #0x1c]
.L08034EA6:
	ldr	r3, [sp, #0x14]
	cmp	r3, #2
	ble	.L08034EFC
	adds	r1, r6, #0
	adds	r1, #0x40
	movs	r0, #0
	strh	r0, [r1]
	mov	r0, sb
	cmp	r0, #0
	beq	.L08034EDA
	ldr	r0, [sp, #0x10]
	ldrh	r1, [r4]
	cmp	r0, r1
	bhs	.L08034ED4
	ldr	r1, [r6, #0x18]
	ldr	r2, [sp, #0x24]
	subs	r0, r0, r2
	movs	r3, #0x19
	muls	r0, r3, r0
	muls	r0, r1, r0
	asrs	r0, r0, #0x10
	adds	r7, r7, r0
	b	.L08034FFA
.L08034ED4:
	movs	r0, #2
	ldrsh	r7, [r4, r0]
	b	.L08034FFA
.L08034EDA:
	ldr	r0, [sp, #0x10]
	ldrh	r1, [r4]
	cmp	r0, r1
	bhs	.L08034EF4
	ldr	r1, [r6, #0x1c]
	ldr	r2, [sp, #0x24]
	subs	r0, r0, r2
	movs	r3, #0x19
	muls	r0, r3, r0
	muls	r0, r1, r0
	asrs	r0, r0, #0x10
	add	r8, r0
	b	.L08034FFA
.L08034EF4:
	movs	r1, #2
	ldrsh	r0, [r4, r1]
	mov	r8, r0
	b	.L08034FFA
.L08034EFC:
	ldr	r2, [sp, #0x14]
	cmp	r2, #1
	bgt	.L08034F04
	b	.L08035012
.L08034F04:
	ldr	r0, [sp, #0x10]
	ldr	r3, [sp, #0x24]
	subs	r0, r0, r3
	movs	r4, #0x19
	adds	r1, r0, #0
	muls	r1, r4, r1
	adds	r0, r6, #0
	adds	r0, #0x40
	strh	r1, [r0]
	b	.L08034FFA
.L08034F18:
	lsls	r0, r2, #3
	adds	r3, r4, r0
	adds	r1, r4, #0
	movs	r0, #0x40
	adds	r0, r0, r6
	mov	sb, r0
	adds	r2, r6, #0
	adds	r2, #0x20
	str	r2, [sp, #0x2c]
	cmp	r1, r3
	beq	.L08034F50
.L08034F2E:
	movs	r4, #0
	ldrsh	r2, [r1, r4]
	ldrb	r0, [r1, #6]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	blt	.L08034F42
	cmp	r7, r2
	beq	.L08034F48
	adds	r7, r2, #0
	b	.L08034F48
.L08034F42:
	cmp	r8, r2
	beq	.L08034F48
	mov	r8, r2
.L08034F48:
	ldrh	r0, [r1, #4]
	adds	r1, #8
	cmp	r1, r3
	bne	.L08034F2E
.L08034F50:
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	ble	.L08034F5C
	movs	r0, #0
	mov	r1, sb
	strh	r0, [r1]
.L08034F5C:
	movs	r1, #0
	ldrb	r0, [r3, #6]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	blt	.L08034F68
	movs	r1, #1
.L08034F68:
	adds	r5, r1, #0
	movs	r2, #0
	ldrsh	r0, [r3, r2]
	mov	r1, r8
	subs	r4, r0, r1
	cmp	r5, #0
	beq	.L08034F78
	subs	r4, r0, r7
.L08034F78:
	mov	r2, sb
	ldrh	r0, [r2]
	cmp	r0, #0
	bne	.L08034FDE
	cmp	r4, #0
	beq	.L08034FDE
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r1, [r0]
	movs	r2, #0
	mov	sl, r0
	cmp	r1, #0
	bne	.L08034F96
	movs	r2, #0x80
	lsls	r2, r2, #8
.L08034F96:
	ldrh	r0, [r3, #2]
	cmp	r0, #0
	beq	.L08034F9E
	muls	r2, r0, r2
.L08034F9E:
	cmp	r5, #0
	beq	.L08034FB8
	cmp	r4, #0
	bge	.L08034FAE
	movs	r5, #2
	rsbs	r0, r2, #0
	str	r0, [r6, #0x18]
	b	.L08034FB2
.L08034FAE:
	movs	r5, #3
	str	r2, [r6, #0x18]
.L08034FB2:
	movs	r0, #0
	str	r0, [r6, #0x1c]
	b	.L08034FCC
.L08034FB8:
	cmp	r4, #0
	bge	.L08034FC4
	movs	r5, #1
	rsbs	r0, r2, #0
	str	r0, [r6, #0x1c]
	b	.L08034FC8
.L08034FC4:
	movs	r5, #0
	str	r2, [r6, #0x1c]
.L08034FC8:
	movs	r0, #0
	str	r0, [r6, #0x18]
.L08034FCC:
	movs	r3, #0
	str	r3, [sp, #0x1c]
	mov	r4, sl
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08034FFA
	movs	r0, #1
	str	r0, [sp, #0x1c]
	b	.L08034FFA
.L08034FDE:
	cmp	r5, #0
	beq	.L08034FE8
	movs	r1, #0
	ldrsh	r7, [r3, r1]
	b	.L08034FEE
.L08034FE8:
	movs	r4, #0
	ldrsh	r2, [r3, r4]
	mov	r8, r2
.L08034FEE:
	movs	r0, #0
	str	r0, [r6, #0x18]
	str	r0, [r6, #0x1c]
	ldrb	r0, [r3, #6]
	lsls	r0, r0, #0x1e
	lsrs	r5, r0, #0x1e
.L08034FFA:
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	ble	.L08035012
	ldr	r2, [sp, #0x18]
	ldrh	r1, [r2, #0xa]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	adds	r0, r6, #0
	adds	r2, r7, #0
	mov	r3, r8
	bl	func_0801FC0C
.L08035012:
	ldr	r3, [sp, #0x2c]
	ldrb	r0, [r3]
	cmp	r0, r5
	beq	.L0803505E
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_08031F2C
	b	.L0803505E
.L08035024:
	ldr	r4, [sp, #0x14]
	cmp	r4, #1
	ble	.L08035040
	ldr	r0, [sp, #0x18]
	ldrh	r1, [r0, #0xa]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	movs	r3, #6
	ldrsh	r2, [r0, r3]
	movs	r4, #8
	ldrsh	r3, [r0, r4]
	adds	r0, r6, #0
	bl	func_0801FC0C
.L08035040:
	ldr	r1, [sp, #0x18]
	ldrb	r0, [r1, #0xb]
	lsls	r0, r0, #0x1c
	lsrs	r1, r0, #0x1e
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L08035058
	adds	r0, r6, #0
	bl	func_08031F2C
.L08035058:
	movs	r0, #0
	str	r0, [r6, #0x18]
	str	r0, [r6, #0x1c]
.L0803505E:
	ldr	r2, [sp, #0x14]
	cmp	r2, #1
	ble	.L08035076
	ldr	r4, [r6, #0x30]
	add	r0, sp, #4
	adds	r1, r6, #0
	bl	func_08031F04
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0809DDA0
.L08035076:
	ldr	r3, [sp, #0x1c]
	cmp	r3, #0
	beq	.L0803508C
	ldr	r0, [r6, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r6, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08035092
.L0803508C:
	adds	r0, r6, #0
	adds	r0, #0x44
	b	.L08035096
.L08035092:
	adds	r0, r6, #0
	adds	r0, #0x46
.L08035096:
	ldrh	r1, [r0]
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L08035104
	adds	r0, r6, #0
	bl	func_08031F44
	b	.L08035104
.L080350A6:
	ldr	r4, [sp, #0x14]
	cmp	r4, #1
	ble	.L080350C8
	adds	r0, r6, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	func_0801FCCC
	ldr	r4, [r6, #0x30]
	add	r0, sp, #4
	adds	r1, r6, #0
	bl	func_08031F04
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0809DDA0
.L080350C8:
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080350DA
	adds	r0, r6, #0
	movs	r1, #0
	bl	func_08031F2C
.L080350DA:
	movs	r4, #0
	str	r4, [r6, #0x18]
	str	r4, [r6, #0x1c]
	adds	r0, r6, #0
	adds	r0, #0x44
	ldrh	r1, [r0]
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L080350F2
	adds	r0, r6, #0
	bl	func_08031F44
.L080350F2:
	mov	r0, r8
	strb	r4, [r0]
	ldr	r1, [sp, #0x30]
	strb	r4, [r1]
	adds	r0, r6, #0
	adds	r0, #0x3e
	strb	r4, [r0]
	adds	r0, #2
	strh	r4, [r0]
.L08035104:
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08034C94, .-func_08034C94

@ ------------------------------------------------------------
@ func_08035114  @ ROM 0x035114  (1416 bytes, 696 ins)  [Stan: func_08035380 @ 08035380]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035114
	.type func_08035114, %function
func_08035114:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xbc
	adds	r6, r0, #0
	ldr	r5, [r6]
	ldr	r1, [r6, #0x38]
	cmp	r1, #0
	bne	.L0803512C
	b	.L0803568C
.L0803512C:
	adds	r0, #0x3c
	ldrb	r0, [r0]
	ldr	r1, [r1, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #0x70]
	cmp	r0, #0
	bne	.L08035140
	b	.L0803568C
.L08035140:
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r1, [r0]
	str	r0, [sp, #0xb0]
	ldr	r0, [sp, #0x70]
	ldrh	r0, [r0]
	cmp	r1, r0
	blo	.L08035152
	b	.L0803568C
.L08035152:
	lsls	r1, r1, #3
	ldr	r2, [sp, #0x70]
	ldr	r0, [r2, #4]
	adds	r7, r0, r1
	ldr	r3, [r7, #4]
	str	r3, [sp, #0x74]
	cmp	r3, #0
	bne	.L08035164
	b	.L0803568C
.L08035164:
	ldr	r0, [r5]
	movs	r4, #0xa2
	lsls	r4, r4, #1
	adds	r0, r0, r4
	ldr	r1, [r0]
	adds	r0, r5, #0
	bl	func_080D30C8
	ldrh	r3, [r0, #0xa]
	lsls	r0, r3, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08035182
	adds	r2, #0x18
.L08035182:
	lsls	r1, r2, #4
	subs	r1, r1, r2
	lsls	r1, r1, #2
	lsls	r0, r3, #0x15
	lsrs	r0, r0, #0x1a
	adds	r1, r1, r0
	movs	r0, #0
	str	r0, [sp, #0x78]
	ldr	r2, [sp, #0x74]
	ldr	r3, [r2]
	cmp	r3, #0
	bne	.L0803519C
	b	.L08035654
.L0803519C:
	ldrh	r4, [r2, #4]
	cmp	r4, #0
	bne	.L080351A4
	b	.L08035654
.L080351A4:
	adds	r0, r6, #0
	adds	r0, #0x3e
	ldrb	r2, [r0]
	str	r0, [sp, #0xb4]
	cmp	r2, r4
	blo	.L080351B2
	b	.L0803568C
.L080351B2:
	ldr	r4, [sp, #0x74]
	ldrb	r0, [r4, #0xb]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L080351BE
	b	.L080353CC
.L080351BE:
	lsls	r0, r2, #3
	adds	r3, r3, r0
	str	r3, [sp, #0x7c]
	movs	r1, #0
	ldrb	r0, [r3, #4]
	lsls	r0, r0, #0x1f
	cmp	r0, #0
	bne	.L080351D0
	movs	r1, #1
.L080351D0:
	mov	r8, r1
	ldr	r0, [r6, #8]
	str	r0, [sp]
	ldr	r0, [r6, #0xc]
	str	r0, [sp, #8]
	ldr	r0, [r6, #0x18]
	str	r0, [sp, #4]
	ldr	r0, [r6, #0x1c]
	str	r0, [sp, #0xc]
	cmp	r1, #0
	beq	.L080351F0
	mov	sl, sp
	mov	r7, sp
	adds	r7, #4
	str	r7, [sp, #0x80]
	b	.L080351FA
.L080351F0:
	add	r0, sp, #8
	mov	sl, r0
	mov	r1, sp
	adds	r1, #0xc
	str	r1, [sp, #0x80]
.L080351FA:
	mov	r2, sl
	ldr	r1, [r2]
	asrs	r3, r1, #0x10
	str	r3, [sp, #0x84]
	ldr	r4, [sp, #0x80]
	ldr	r0, [r4]
	adds	r1, r1, r0
	str	r1, [sp, #0x88]
	asrs	r7, r1, #0x10
	str	r7, [sp, #0x8c]
	subs	r7, r7, r3
	movs	r3, #0
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrh	r2, [r0]
	ldr	r1, [pc, #0x24]
	str	r0, [sp, #0xb8]
	cmp	r2, r1
	blt	.L08035222
	movs	r3, #1
.L08035222:
	movs	r0, #1
	str	r0, [sp, #0x90]
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r2, [r0]
	adds	r1, r0, #0
	cmp	r2, #0
	beq	.L08035252
	movs	r4, #0
	str	r4, [sp, #0x90]
	cmp	r3, #0
	beq	.L08035244
	strb	r4, [r1]
	b	.L08035248
	.word	0x02EE0000
	.byte	0x00
	.byte	0x00
.L08035244:
	subs	r0, r2, #1
	strb	r0, [r1]
.L08035248:
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08035252
	movs	r1, #1
	str	r1, [sp, #0x78]
.L08035252:
	cmp	r3, #0
	bne	.L08035334
	cmp	r7, #0
	beq	.L08035334
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08035334
	ldrh	r0, [r4, #4]
	ldrh	r2, [r6, #4]
	cmp	r0, r2
	bne	.L08035334
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x10
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	func_080D30CC
	ldr	r0, [sp, #0x10]
	ldr	r1, [sp, #0x14]
	str	r0, [sp, #0x18]
	str	r1, [sp, #0x1c]
	add	r5, sp, #0x18
	ldr	r1, [r4, #0x14]
	add	r0, sp, #0x20
	ldr	r2, [r1, #0xc]
	adds	r1, r4, #0
	bl	func_080D30CC
	ldr	r0, [sp, #0x20]
	ldr	r1, [sp, #0x24]
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	add	r4, sp, #0x28
	mov	r3, r8
	cmp	r3, #0
	beq	.L080352AC
	adds	r2, r7, #0
	movs	r7, #0
	b	.L080352AE
.L080352AC:
	movs	r2, #0
.L080352AE:
	mov	sb, r7
	movs	r1, #0
	ldrsh	r0, [r5, r1]
	mov	ip, r0
	movs	r3, #4
	ldrsh	r1, [r4, r3]
	subs	r1, r0, r1
	movs	r7, #0
	ldrsh	r0, [r4, r7]
	movs	r7, #4
	ldrsh	r3, [r5, r7]
	mov	r8, r3
	subs	r0, r0, r3
	ands	r1, r0
	movs	r0, #2
	ldrsh	r7, [r5, r0]
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	subs	r0, r7, r0
	ands	r1, r0
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	movs	r3, #6
	ldrsh	r5, [r5, r3]
	subs	r0, r0, r5
	ands	r1, r0
	cmp	r1, #0
	blt	.L08035334
	add	r3, sp, #0x30
	mov	r1, ip
	adds	r0, r2, r1
	strh	r0, [r3]
	mov	r1, sb
	adds	r0, r1, r7
	strh	r0, [r3, #2]
	mov	r7, r8
	adds	r0, r2, r7
	strh	r0, [r3, #4]
	adds	r0, r1, r5
	strh	r0, [r3, #6]
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	movs	r2, #4
	ldrsh	r0, [r4, r2]
	subs	r1, r1, r0
	movs	r5, #0
	ldrsh	r0, [r4, r5]
	movs	r7, #4
	ldrsh	r2, [r3, r7]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	movs	r5, #6
	ldrsh	r2, [r4, r5]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r7, #2
	ldrsh	r0, [r4, r7]
	movs	r4, #6
	ldrsh	r2, [r3, r4]
	subs	r0, r0, r2
	ands	r1, r0
	cmp	r1, #0
	bge	.L08035334
	movs	r5, #0
	str	r5, [sp, #0x90]
.L08035334:
	ldr	r7, [sp, #0x90]
	cmp	r7, #0
	beq	.L080353C2
	ldr	r1, [sp, #0x7c]
	movs	r2, #2
	ldrsh	r0, [r1, r2]
	ldr	r3, [sp, #0x84]
	cmp	r3, r0
	beq	.L08035364
	ldr	r4, [sp, #0x8c]
	cmp	r4, r0
	beq	.L08035364
	movs	r1, #0
	cmp	r0, r3
	bge	.L08035354
	movs	r1, #1
.L08035354:
	ldr	r5, [sp, #0x8c]
	cmp	r0, r5
	bge	.L08035360
	cmp	r1, #0
	beq	.L08035364
	b	.L080353AA
.L08035360:
	cmp	r1, #0
	beq	.L080353AA
.L08035364:
	lsls	r0, r0, #0x10
	mov	r7, sl
	str	r0, [r7]
	movs	r1, #0
	ldr	r0, [sp, #0x80]
	str	r1, [r0]
	ldr	r2, [sp, #0xb4]
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r3, [sp, #0x74]
	ldrh	r3, [r3, #4]
	cmp	r0, r3
	bhs	.L0803538A
	movs	r4, #1
	str	r4, [sp, #0x78]
	b	.L080353B0
.L0803538A:
	ldr	r5, [sp, #0xb0]
	ldrb	r0, [r5]
	adds	r0, #1
	ldr	r7, [sp, #0x70]
	ldrh	r7, [r7]
	cmp	r0, r7
	blt	.L0803539A
	b	.L0803568C
.L0803539A:
	ldr	r0, [sp, #0xb4]
	strb	r1, [r0]
	ldrb	r0, [r5]
	adds	r0, #1
	strb	r0, [r5]
	movs	r1, #2
	str	r1, [sp, #0x78]
	b	.L080353B0
.L080353AA:
	ldr	r2, [sp, #0x88]
	mov	r3, sl
	str	r2, [r3]
.L080353B0:
	ldr	r0, [sp]
	str	r0, [r6, #8]
	ldr	r0, [sp, #8]
	str	r0, [r6, #0xc]
	ldr	r0, [sp, #4]
	str	r0, [r6, #0x18]
	ldr	r0, [sp, #0xc]
	str	r0, [r6, #0x1c]
	b	.L0803567A
.L080353C2:
	ldr	r4, [sp, #0xb8]
	ldrh	r0, [r4]
	adds	r0, #1
	strh	r0, [r4]
	b	.L0803567A
.L080353CC:
	lsls	r0, r2, #3
	adds	r3, r3, r0
	str	r3, [sp, #0x94]
	movs	r2, #0
	ldrb	r0, [r3, #6]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	blt	.L080353DE
	movs	r2, #1
.L080353DE:
	mov	r8, r2
	movs	r2, #0
	ldr	r3, [sp, #0xb0]
	ldrb	r0, [r3]
	adds	r0, #1
	ldr	r4, [sp, #0x70]
	ldrh	r4, [r4]
	cmp	r0, r4
	bge	.L080353F8
	ldrh	r7, [r7, #8]
	cmp	r1, r7
	blo	.L080353F8
	movs	r2, #1
.L080353F8:
	mov	sl, r2
	cmp	r2, #0
	beq	.L08035416
	ldrh	r4, [r6, #4]
	ldr	r0, [r5]
	ldr	r1, [r0, #0x14]
	adds	r0, r5, #0
	bl	func_080D30C8
	cmp	r4, r0
	beq	.L08035416
	movs	r0, #0
	ldr	r5, [sp, #0xb4]
	strb	r0, [r5]
	b	.L08035640
.L08035416:
	adds	r1, r6, #0
	adds	r1, #0x40
	ldrh	r0, [r1]
	str	r1, [sp, #0xb8]
	cmp	r0, #0
	beq	.L08035424
	b	.L08035608
.L08035424:
	ldr	r0, [r6, #8]
	str	r0, [sp, #0x38]
	ldr	r0, [r6, #0xc]
	str	r0, [sp, #0x40]
	ldr	r0, [r6, #0x18]
	str	r0, [sp, #0x3c]
	ldr	r0, [r6, #0x1c]
	str	r0, [sp, #0x44]
	mov	r1, r8
	cmp	r1, #0
	beq	.L08035448
	mov	r2, sp
	adds	r2, #0x38
	str	r2, [sp, #0x98]
	mov	r3, sp
	adds	r3, #0x3c
	str	r3, [sp, #0x9c]
	b	.L08035454
.L08035448:
	mov	r4, sp
	adds	r4, #0x40
	str	r4, [sp, #0x98]
	mov	r7, sp
	adds	r7, #0x44
	str	r7, [sp, #0x9c]
.L08035454:
	ldr	r1, [sp, #0x98]
	ldr	r0, [r1]
	asrs	r2, r0, #0x10
	str	r2, [sp, #0xa0]
	ldr	r3, [sp, #0x9c]
	ldr	r1, [r3]
	adds	r0, r0, r1
	str	r0, [sp, #0xa4]
	asrs	r4, r0, #0x10
	str	r4, [sp, #0xa8]
	subs	r7, r4, r2
	movs	r0, #1
	str	r0, [sp, #0xac]
	adds	r0, r6, #0
	adds	r0, #0x3f
	ldrb	r2, [r0]
	adds	r1, r0, #0
	cmp	r2, #0
	beq	.L08035496
	movs	r3, #0
	str	r3, [sp, #0xac]
	mov	r4, sl
	cmp	r4, #0
	beq	.L08035488
	strb	r3, [r1]
	b	.L0803548C
.L08035488:
	subs	r0, r2, #1
	strb	r0, [r1]
.L0803548C:
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08035496
	movs	r1, #1
	str	r1, [sp, #0x78]
.L08035496:
	mov	r2, sl
	cmp	r2, #0
	bne	.L0803557C
	cmp	r7, #0
	beq	.L0803557C
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L0803557C
	ldrh	r0, [r4, #4]
	ldrh	r3, [r6, #4]
	cmp	r0, r3
	bne	.L0803557C
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x48
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	func_080D30CC
	ldr	r0, [sp, #0x48]
	ldr	r1, [sp, #0x4c]
	str	r0, [sp, #0x50]
	str	r1, [sp, #0x54]
	add	r5, sp, #0x50
	ldr	r1, [r4, #0x14]
	add	r0, sp, #0x58
	ldr	r2, [r1, #0xc]
	adds	r1, r4, #0
	bl	func_080D30CC
	ldr	r0, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	str	r0, [sp, #0x60]
	str	r1, [sp, #0x64]
	add	r4, sp, #0x60
	mov	r0, r8
	cmp	r0, #0
	beq	.L080354F4
	adds	r2, r7, #0
	movs	r1, #0
	mov	sb, r1
	b	.L080354F8
.L080354F4:
	movs	r2, #0
	mov	sb, r7
.L080354F8:
	movs	r7, #0
	ldrsh	r3, [r5, r7]
	mov	r8, r3
	movs	r0, #4
	ldrsh	r1, [r4, r0]
	subs	r1, r3, r1
	movs	r3, #0
	ldrsh	r0, [r4, r3]
	movs	r3, #4
	ldrsh	r7, [r5, r3]
	mov	ip, r7
	subs	r0, r0, r7
	ands	r1, r0
	movs	r0, #2
	ldrsh	r7, [r5, r0]
	movs	r3, #6
	ldrsh	r0, [r4, r3]
	subs	r0, r7, r0
	ands	r1, r0
	movs	r3, #2
	ldrsh	r0, [r4, r3]
	movs	r3, #6
	ldrsh	r5, [r5, r3]
	subs	r0, r0, r5
	ands	r1, r0
	cmp	r1, #0
	blt	.L0803557C
	add	r3, sp, #0x68
	mov	r1, r8
	adds	r0, r2, r1
	strh	r0, [r3]
	mov	r1, sb
	adds	r0, r1, r7
	strh	r0, [r3, #2]
	mov	r7, ip
	adds	r0, r2, r7
	strh	r0, [r3, #4]
	adds	r0, r1, r5
	strh	r0, [r3, #6]
	movs	r0, #0
	ldrsh	r1, [r3, r0]
	movs	r2, #4
	ldrsh	r0, [r4, r2]
	subs	r1, r1, r0
	movs	r5, #0
	ldrsh	r0, [r4, r5]
	movs	r7, #4
	ldrsh	r2, [r3, r7]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r2, #2
	ldrsh	r0, [r3, r2]
	movs	r5, #6
	ldrsh	r2, [r4, r5]
	subs	r0, r0, r2
	ands	r1, r0
	movs	r7, #2
	ldrsh	r0, [r4, r7]
	movs	r4, #6
	ldrsh	r2, [r3, r4]
	subs	r0, r0, r2
	ands	r1, r0
	cmp	r1, #0
	bge	.L0803557C
	movs	r5, #0
	str	r5, [sp, #0xac]
.L0803557C:
	ldr	r7, [sp, #0xac]
	cmp	r7, #0
	beq	.L0803567A
	ldr	r0, [sp, #0x94]
	movs	r1, #0
	ldrsh	r2, [r0, r1]
	ldr	r3, [sp, #0xa8]
	cmp	r3, r2
	beq	.L0803559A
	ldr	r4, [sp, #0xa0]
	subs	r0, r2, r4
	subs	r1, r2, r3
	eors	r0, r1
	cmp	r0, #0
	bge	.L080355F0
.L0803559A:
	lsls	r0, r2, #0x10
	ldr	r5, [sp, #0x98]
	str	r0, [r5]
	movs	r1, #0
	ldr	r7, [sp, #0x9c]
	str	r1, [r7]
	mov	r0, sl
	cmp	r0, #0
	bne	.L080355B4
	ldr	r2, [sp, #0x94]
	ldrh	r0, [r2, #4]
	cmp	r0, #0
	bne	.L080355E4
.L080355B4:
	ldr	r3, [sp, #0xb4]
	ldrb	r0, [r3]
	adds	r0, #1
	strb	r0, [r3]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r4, [sp, #0x74]
	ldrh	r4, [r4, #4]
	cmp	r0, r4
	blo	.L080355DE
	strb	r1, [r3]
	mov	r5, sl
	cmp	r5, #0
	beq	.L080355D8
	ldr	r7, [sp, #0xb0]
	ldrb	r0, [r7]
	adds	r0, #1
	strb	r0, [r7]
.L080355D8:
	movs	r0, #2
	str	r0, [sp, #0x78]
	b	.L080355F6
.L080355DE:
	movs	r1, #1
	str	r1, [sp, #0x78]
	b	.L080355F6
.L080355E4:
	movs	r0, #1
	ldr	r2, [sp, #0xb8]
	strh	r0, [r2]
	movs	r3, #1
	str	r3, [sp, #0x78]
	b	.L080355F6
.L080355F0:
	ldr	r4, [sp, #0xa4]
	ldr	r5, [sp, #0x98]
	str	r4, [r5]
.L080355F6:
	ldr	r0, [sp, #0x38]
	str	r0, [r6, #8]
	ldr	r0, [sp, #0x40]
	str	r0, [r6, #0xc]
	ldr	r0, [sp, #0x3c]
	str	r0, [r6, #0x18]
	ldr	r0, [sp, #0x44]
	str	r0, [r6, #0x1c]
	b	.L0803567A
.L08035608:
	mov	r7, sl
	cmp	r7, #0
	bne	.L0803561E
	adds	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [sp, #0x94]
	ldrh	r2, [r2, #4]
	cmp	r0, r2
	bls	.L0803567A
.L0803561E:
	movs	r0, #0
	strh	r0, [r1]
	ldr	r3, [sp, #0xb4]
	ldrb	r0, [r3]
	adds	r0, #1
	strb	r0, [r3]
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r4, [sp, #0x74]
	ldrh	r4, [r4, #4]
	cmp	r0, r4
	blo	.L0803564E
	movs	r0, #0
	strb	r0, [r3]
	mov	r5, sl
	cmp	r5, #0
	beq	.L08035648
.L08035640:
	ldr	r7, [sp, #0xb0]
	ldrb	r0, [r7]
	adds	r0, #1
	strb	r0, [r7]
.L08035648:
	movs	r0, #2
	str	r0, [sp, #0x78]
	b	.L08035680
.L0803564E:
	movs	r1, #1
	str	r1, [sp, #0x78]
	b	.L08035680
.L08035654:
	ldr	r2, [sp, #0xb0]
	ldrb	r0, [r2]
	adds	r0, #1
	ldr	r3, [sp, #0x70]
	ldrh	r3, [r3]
	cmp	r0, r3
	bge	.L0803567A
	ldrh	r7, [r7, #8]
	cmp	r1, r7
	blo	.L0803567A
	adds	r1, r6, #0
	adds	r1, #0x3e
	movs	r0, #0
	strb	r0, [r1]
	ldrb	r0, [r2]
	adds	r0, #1
	strb	r0, [r2]
	movs	r4, #2
	str	r4, [sp, #0x78]
.L0803567A:
	ldr	r5, [sp, #0x78]
	cmp	r5, #0
	ble	.L0803568C
.L08035680:
	ldr	r0, [r6, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r6, #0
	ldr	r1, [sp, #0x78]
	bl	func_080D30CC
.L0803568C:
	add	sp, #0xbc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08035114, .-func_08035114

@ ------------------------------------------------------------
@ func_0803569C  @ ROM 0x03569C  (56 bytes, 26 ins)  [Stan: func_08035908 @ 08035908]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803569C
	.type func_0803569C, %function
func_0803569C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, #0x44
	ldrh	r6, [r0]
	cmp	r5, r6
	beq	.L080356CE
	strh	r5, [r0]
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080356CE
	ldrh	r0, [r4, #0x22]
	cmp	r0, r6
	bne	.L080356CE
	cmp	r0, r5
	beq	.L080356CE
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08031F44
.L080356CE:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803569C, .-func_0803569C

@ ------------------------------------------------------------
@ func_080356D4  @ ROM 0x0356D4  (56 bytes, 26 ins)  [Stan: func_08035940 @ 08035940]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080356D4
	.type func_080356D4, %function
func_080356D4:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, #0x46
	ldrh	r6, [r0]
	cmp	r5, r6
	beq	.L08035706
	strh	r5, [r0]
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08035706
	ldrh	r0, [r4, #0x22]
	cmp	r0, r6
	bne	.L08035706
	cmp	r0, r5
	beq	.L08035706
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_08031F44
.L08035706:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080356D4, .-func_080356D4

@ ------------------------------------------------------------
@ func_0803570C  @ ROM 0x03570C  (206 bytes, 98 ins)  [Stan: func_08035978 @ 08035978]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803570C
	.type func_0803570C, %function
func_0803570C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080357CE
	ldr	r1, [r4, #0x38]
	cmp	r1, #0
	beq	.L080357CE
	adds	r0, r4, #0
	adds	r0, #0x3c
	ldrb	r0, [r0]
	ldr	r1, [r1, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r6, [r0]
	cmp	r6, #0
	beq	.L080357CE
	adds	r0, r4, #0
	adds	r0, #0x3d
	ldrb	r1, [r0]
	mov	r8, r0
	ldrh	r0, [r6]
	cmp	r1, r0
	bhs	.L080357CE
	lsls	r1, r1, #3
	ldr	r0, [r6, #4]
	adds	r7, r0, r1
	ldr	r5, [r7, #4]
	cmp	r5, #0
	beq	.L080357CE
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldrh	r1, [r0, #0xa]
	lsls	r0, r1, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r2, r0, #6
	cmp	r2, #0
	bge	.L08035774
	adds	r2, #0x18
.L08035774:
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #2
	lsls	r1, r1, #0x15
	lsrs	r1, r1, #0x1a
	adds	r1, r0, r1
	ldr	r0, [r5]
	cmp	r0, #0
	beq	.L080357B4
	ldrh	r2, [r5, #4]
	cmp	r2, #0
	beq	.L080357B4
	adds	r0, r4, #0
	adds	r0, #0x3e
	ldrb	r0, [r0]
	cmp	r0, r2
	bhs	.L080357CE
	ldrb	r0, [r5, #0xb]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	blt	.L080357B4
	movs	r2, #0
	adds	r0, r4, #0
	adds	r0, #0x40
	ldrh	r1, [r0]
	ldr	r0, [pc, #8]
	cmp	r1, r0
	blt	.L080357CA
	b	.L080357C8
	.word	0x02EE0000
	.byte	0x00
	.byte	0x00
.L080357B4:
	movs	r2, #0
	mov	r3, r8
	ldrb	r0, [r3]
	adds	r0, #1
	ldrh	r6, [r6]
	cmp	r0, r6
	bge	.L080357CA
	ldrh	r7, [r7, #8]
	cmp	r1, r7
	blo	.L080357CA
.L080357C8:
	movs	r2, #1
.L080357CA:
	adds	r0, r2, #0
	b	.L080357D0
.L080357CE:
	movs	r0, #0
.L080357D0:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803570C, .-func_0803570C

@ ------------------------------------------------------------
@ func_080357DC  @ ROM 0x0357DC  (148 bytes, 70 ins)  [Stan: func_08035A48 @ 08035A48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080357DC
	.type func_080357DC, %function
func_080357DC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldrh	r1, [r4, #4]
	ldrh	r0, [r3]
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	cmp	r1, r0
	bne	.L0803586A
	movs	r0, #0xa
	ldrsh	r2, [r4, r0]
	ldrb	r1, [r3, #1]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #2]
	ldr	r5, [pc, #0x74]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	subs	r0, r0, r2
	cmp	r0, #0
	bge	.L0803580C
	rsbs	r0, r0, #0
.L0803580C:
	cmp	r0, #0x97
	bgt	.L0803586A
	movs	r0, #0xe
	ldrsh	r2, [r4, r0]
	ldrb	r1, [r3, #3]
	lsrs	r1, r1, #2
	ldrh	r0, [r3, #4]
	ands	r0, r5
	lsls	r0, r0, #6
	orrs	r0, r1
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	subs	r0, r0, r2
	cmp	r0, #0
	bge	.L0803582C
	rsbs	r0, r0, #0
.L0803582C:
	cmp	r0, #0x6f
	bgt	.L0803586A
	adds	r0, r4, #0
	bl	func_0803570C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803586A
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x28]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803586A
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	func_08032118
	adds	r1, r4, #0
	adds	r1, #0x3f
	movs	r0, #0x78
	strb	r0, [r1]
	ldr	r0, [r4, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r4, #0
	movs	r1, #1
	bl	func_080D30CC
.L0803586A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.size func_080357DC, .-func_080357DC

@ ------------------------------------------------------------
@ func_08035874  @ ROM 0x035874  (28 bytes, 14 ins)  [Stan: func_08035AE0 @ 08035AE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035874
	.type func_08035874, %function
func_08035874:
	push	{lr}
	adds	r1, r0, #0
	movs	r2, #0
	ldrh	r0, [r1, #4]
	cmp	r0, #0x1d
	bne	.L0803588A
	movs	r3, #0xe
	ldrsh	r0, [r1, r3]
	cmp	r0, #0x37
	bgt	.L0803588A
	movs	r2, #1
.L0803588A:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.size func_08035874, .-func_08035874

@ ------------------------------------------------------------
@ func_08035890  @ ROM 0x035890  (42 bytes, 20 ins)  [Stan: func_08035AFC @ 08035AFC]
@   refs: 0x080E65D8, 0x080F2068
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035890
	.type func_08035890, %function
func_08035890:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2068
	.word	0x0000025F
	.word	0x000003E2
	.word	0x080E65D8
	.size func_08035890, .-func_08035890

@ ------------------------------------------------------------
@ func_080358CC  @ ROM 0x0358CC  (44 bytes, 20 ins)  [Stan: func_08035B38 @ 08035B38]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080358CC
	.type func_080358CC, %function
func_080358CC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080358CC, .-func_080358CC

@ ------------------------------------------------------------
@ func_080358F8  @ ROM 0x0358F8  (44 bytes, 21 ins)  [Stan: func_08035B64 @ 08035B64]
@   refs: 0x080E6598, 0x080F12DC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080358F8
	.type func_080358F8, %function
func_080358F8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xf8
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F12DC
	.word	0x00000213
	.word	0x080E6598
	.size func_080358F8, .-func_080358F8

@ ------------------------------------------------------------
@ func_08035930  @ ROM 0x035930  (44 bytes, 20 ins)  [Stan: func_08035B9C @ 08035B9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035930
	.type func_08035930, %function
func_08035930:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035930, .-func_08035930

@ ------------------------------------------------------------
@ func_0803595C  @ ROM 0x03595C  (42 bytes, 20 ins)  [Stan: func_08035BC8 @ 08035BC8]
@   refs: 0x080E6558, 0x080F181C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803595C
	.type func_0803595C, %function
func_0803595C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F181C
	.word	0x0000022F
	.word	0x000003E1
	.word	0x080E6558
	.size func_0803595C, .-func_0803595C

@ ------------------------------------------------------------
@ func_08035998  @ ROM 0x035998  (170 bytes, 66 ins)  [Stan: func_08035C04 @ 08035C04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035998
	.type func_08035998, %function
func_08035998:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_0809FEC8
	cmp	r0, #3
	bne	.L08035A28
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08035A28
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080359D6
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080359F0
.L080359D6:
	ldr	r7, [pc, #0x14]
	b	.L08035A28
	.word	0x022F0000
	.word	0x02330000
	.word	0x1CD40000
	.word	0x216B0000
	.word	0x023F0000
	.byte	0x00
	.byte	0x00
.L080359F0:
	adds	r0, r6, #0
	bl	func_0809FDBC
	cmp	r0, #0
	beq	.L08035A28
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L08035A28
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_080349F8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08035A28
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08035A28:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0803569C
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080356D4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000247
	.word	0x0000024B
	.size func_08035998, .-func_08035998

@ ------------------------------------------------------------
@ func_08035A4C  @ ROM 0x035A4C  (26 bytes, 11 ins)  [Stan: func_08035CB8 @ 08035CB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035A4C
	.type func_08035A4C, %function
func_08035A4C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L08035A60
	adds	r0, r5, #0
	bl	func_08035998
.L08035A60:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08035A4C, .-func_08035A4C

@ ------------------------------------------------------------
@ func_08035A68  @ ROM 0x035A68  (48 bytes, 21 ins)  [Stan: func_08035CD4 @ 08035CD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035A68
	.type func_08035A68, %function
func_08035A68:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08035998
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035A68, .-func_08035A68

@ ------------------------------------------------------------
@ func_08035A98  @ ROM 0x035A98  (42 bytes, 20 ins)  [Stan: func_08035D04 @ 08035D04]
@   refs: 0x080E6518, 0x080F7ED4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035A98
	.type func_08035A98, %function
func_08035A98:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F7ED4
	.word	0x000009EF
	.word	0x00000406
	.word	0x080E6518
	.size func_08035A98, .-func_08035A98

@ ------------------------------------------------------------
@ func_08035AD4  @ ROM 0x035AD4  (46 bytes, 21 ins)  [Stan: func_08035D40 @ 08035D40]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035AD4
	.type func_08035AD4, %function
func_08035AD4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #3
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035AD4, .-func_08035AD4

@ ------------------------------------------------------------
@ func_08035B04  @ ROM 0x035B04  (42 bytes, 20 ins)  [Stan: func_08035D70 @ 08035D70]
@   refs: 0x080E64D8, 0x080F7A18
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035B04
	.type func_08035B04, %function
func_08035B04:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F7A18
	.word	0x000009E7
	.word	0x00000405
	.word	0x080E64D8
	.size func_08035B04, .-func_08035B04

@ ------------------------------------------------------------
@ func_08035B40  @ ROM 0x035B40  (44 bytes, 20 ins)  [Stan: func_08035DAC @ 08035DAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035B40
	.type func_08035B40, %function
func_08035B40:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035B40, .-func_08035B40

@ ------------------------------------------------------------
@ func_08035B6C  @ ROM 0x035B6C  (42 bytes, 20 ins)  [Stan: func_08035DD8 @ 08035DD8]
@   refs: 0x080E6498, 0x080F7058
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035B6C
	.type func_08035B6C, %function
func_08035B6C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F7058
	.word	0x000009A1
	.word	0x00000403
	.word	0x080E6498
	.size func_08035B6C, .-func_08035B6C

@ ------------------------------------------------------------
@ func_08035BA8  @ ROM 0x035BA8  (44 bytes, 20 ins)  [Stan: func_08035E14 @ 08035E14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035BA8
	.type func_08035BA8, %function
func_08035BA8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035BA8, .-func_08035BA8

@ ------------------------------------------------------------
@ func_08035BD4  @ ROM 0x035BD4  (42 bytes, 20 ins)  [Stan: func_08035E40 @ 08035E40]
@   refs: 0x080E6458, 0x080F6AF0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035BD4
	.type func_08035BD4, %function
func_08035BD4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F6AF0
	.word	0x00000989
	.word	0x00000402
	.word	0x080E6458
	.size func_08035BD4, .-func_08035BD4

@ ------------------------------------------------------------
@ func_08035C10  @ ROM 0x035C10  (46 bytes, 21 ins)  [Stan: func_08035E7C @ 08035E7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035C10
	.type func_08035C10, %function
func_08035C10:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035C10, .-func_08035C10

@ ------------------------------------------------------------
@ func_08035C40  @ ROM 0x035C40  (46 bytes, 22 ins)  [Stan: func_08035EAC @ 08035EAC]
@   refs: 0x080E6418, 0x080F5BCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035C40
	.type func_08035C40, %function
func_08035C40:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x28]
	str	r0, [sp]
	movs	r0, #0x8c
	lsls	r0, r0, #4
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xff
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5BCC
	.word	0x080E6418
	.size func_08035C40, .-func_08035C40

@ ------------------------------------------------------------
@ func_08035C78  @ ROM 0x035C78  (44 bytes, 20 ins)  [Stan: func_08035EE4 @ 08035EE4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035C78
	.type func_08035C78, %function
func_08035C78:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035C78, .-func_08035C78

@ ------------------------------------------------------------
@ func_08035CA4  @ ROM 0x035CA4  (44 bytes, 21 ins)  [Stan: func_08035F10 @ 08035F10]
@   refs: 0x080E63D8, 0x080F5F20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035CA4
	.type func_08035CA4, %function
func_08035CA4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	movs	r0, #0x8d
	lsls	r0, r0, #4
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x18]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5F20
	.word	0x000003FD
	.word	0x080E63D8
	.size func_08035CA4, .-func_08035CA4

@ ------------------------------------------------------------
@ func_08035CDC  @ ROM 0x035CDC  (44 bytes, 20 ins)  [Stan: func_08035F48 @ 08035F48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035CDC
	.type func_08035CDC, %function
func_08035CDC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035CDC, .-func_08035CDC

@ ------------------------------------------------------------
@ func_08035D08  @ ROM 0x035D08  (42 bytes, 20 ins)  [Stan: func_08035F74 @ 08035F74]
@   refs: 0x080E6398, 0x080F421C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035D08
	.type func_08035D08, %function
func_08035D08:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F421C
	.word	0x0000080B
	.word	0x000003F5
	.word	0x080E6398
	.size func_08035D08, .-func_08035D08

@ ------------------------------------------------------------
@ func_08035D44  @ ROM 0x035D44  (46 bytes, 21 ins)  [Stan: func_08035FB0 @ 08035FB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035D44
	.type func_08035D44, %function
func_08035D44:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035D44, .-func_08035D44

@ ------------------------------------------------------------
@ func_08035D74  @ ROM 0x035D74  (42 bytes, 20 ins)  [Stan: func_08035FE0 @ 08035FE0]
@   refs: 0x080E6358, 0x080F4D9C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035D74
	.type func_08035D74, %function
func_08035D74:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F4D9C
	.word	0x0000084B
	.word	0x000003F7
	.word	0x080E6358
	.size func_08035D74, .-func_08035D74

@ ------------------------------------------------------------
@ func_08035DB0  @ ROM 0x035DB0  (44 bytes, 20 ins)  [Stan: func_0803601C @ 0803601C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035DB0
	.type func_08035DB0, %function
func_08035DB0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035DB0, .-func_08035DB0

@ ------------------------------------------------------------
@ func_08035DDC  @ ROM 0x035DDC  (42 bytes, 20 ins)  [Stan: func_08036048 @ 08036048]
@   refs: 0x080E6318, 0x080F45D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035DDC
	.type func_08035DDC, %function
func_08035DDC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F45D0
	.word	0x00000813
	.word	0x000003F6
	.word	0x080E6318
	.size func_08035DDC, .-func_08035DDC

@ ------------------------------------------------------------
@ func_08035E18  @ ROM 0x035E18  (170 bytes, 66 ins)  [Stan: func_08036084 @ 08036084]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035E18
	.type func_08035E18, %function
func_08035E18:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_0809FEC8
	cmp	r0, #0xc
	bne	.L08035EA8
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08035EA8
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08035E56
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L08035E70
.L08035E56:
	ldr	r7, [pc, #0x14]
	b	.L08035EA8
	.word	0x08130000
	.word	0x08170000
	.word	0x1CD40000
	.word	0x216C0000
	.word	0x08270000
	.byte	0x00
	.byte	0x00
.L08035E70:
	adds	r0, r6, #0
	bl	func_0809FDBC
	cmp	r0, #0
	beq	.L08035EA8
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L08035EA8
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_080349F8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08035EA8
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08035EA8:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0803569C
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080356D4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000082F
	.word	0x00000833
	.size func_08035E18, .-func_08035E18

@ ------------------------------------------------------------
@ func_08035ECC  @ ROM 0x035ECC  (26 bytes, 11 ins)  [Stan: func_08036138 @ 08036138]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035ECC
	.type func_08035ECC, %function
func_08035ECC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L08035EE0
	adds	r0, r5, #0
	bl	func_08035E18
.L08035EE0:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08035ECC, .-func_08035ECC

@ ------------------------------------------------------------
@ func_08035EE8  @ ROM 0x035EE8  (48 bytes, 21 ins)  [Stan: func_08036154 @ 08036154]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035EE8
	.type func_08035EE8, %function
func_08035EE8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08035E18
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035EE8, .-func_08035EE8

@ ------------------------------------------------------------
@ func_08035F18  @ ROM 0x035F18  (42 bytes, 20 ins)  [Stan: func_08036184 @ 08036184]
@   refs: 0x080E62D8, 0x080F5228
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035F18
	.type func_08035F18, %function
func_08035F18:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5228
	.word	0x0000085F
	.word	0x000003F9
	.word	0x080E62D8
	.size func_08035F18, .-func_08035F18

@ ------------------------------------------------------------
@ func_08035F54  @ ROM 0x035F54  (44 bytes, 20 ins)  [Stan: func_080361C0 @ 080361C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035F54
	.type func_08035F54, %function
func_08035F54:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035F54, .-func_08035F54

@ ------------------------------------------------------------
@ func_08035F80  @ ROM 0x035F80  (42 bytes, 20 ins)  [Stan: func_080361EC @ 080361EC]
@   refs: 0x080E6298, 0x080F63A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035F80
	.type func_08035F80, %function
func_08035F80:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F63A8
	.word	0x000008E4
	.word	0x000003FF
	.word	0x080E6298
	.size func_08035F80, .-func_08035F80

@ ------------------------------------------------------------
@ func_08035FBC  @ ROM 0x035FBC  (46 bytes, 21 ins)  [Stan: func_08036228 @ 08036228]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035FBC
	.type func_08035FBC, %function
func_08035FBC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08035FBC, .-func_08035FBC

@ ------------------------------------------------------------
@ func_08035FEC  @ ROM 0x035FEC  (40 bytes, 19 ins)  [Stan: func_08036258 @ 08036258]
@   refs: 0x080E6258, 0x080F2C14
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08035FEC
	.type func_08035FEC, %function
func_08035FEC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x20]
	str	r0, [sp]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2C14
	.word	0x00000685
	.word	0x000003EE
	.word	0x080E6258
	.size func_08035FEC, .-func_08035FEC

@ ------------------------------------------------------------
@ func_08036024  @ ROM 0x036024  (46 bytes, 21 ins)  [Stan: func_08036290 @ 08036290]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036024
	.type func_08036024, %function
func_08036024:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036024, .-func_08036024

@ ------------------------------------------------------------
@ func_08036054  @ ROM 0x036054  (42 bytes, 20 ins)  [Stan: func_080362C0 @ 080362C0]
@   refs: 0x080E6218, 0x080F5A58
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036054
	.type func_08036054, %function
func_08036054:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F5A58
	.word	0x000008B8
	.word	0x000003FB
	.word	0x080E6218
	.size func_08036054, .-func_08036054

@ ------------------------------------------------------------
@ func_08036090  @ ROM 0x036090  (44 bytes, 20 ins)  [Stan: func_080362FC @ 080362FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036090
	.type func_08036090, %function
func_08036090:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036090, .-func_08036090

@ ------------------------------------------------------------
@ func_080360BC  @ ROM 0x0360BC  (42 bytes, 20 ins)  [Stan: func_08036328 @ 08036328]
@   refs: 0x080E61D8, 0x080F2C64
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080360BC
	.type func_080360BC, %function
func_080360BC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2C64
	.word	0x00000689
	.word	0x000003EF
	.word	0x080E61D8
	.size func_080360BC, .-func_080360BC

@ ------------------------------------------------------------
@ func_080360F8  @ ROM 0x0360F8  (44 bytes, 20 ins)  [Stan: func_08036364 @ 08036364]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080360F8
	.type func_080360F8, %function
func_080360F8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080360F8, .-func_080360F8

@ ------------------------------------------------------------
@ func_08036124  @ ROM 0x036124  (42 bytes, 20 ins)  [Stan: func_08036390 @ 08036390]
@   refs: 0x080E6198, 0x080F3834
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036124
	.type func_08036124, %function
func_08036124:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F3834
	.word	0x000006C5
	.word	0x000003F1
	.word	0x080E6198
	.size func_08036124, .-func_08036124

@ ------------------------------------------------------------
@ func_08036160  @ ROM 0x036160  (44 bytes, 20 ins)  [Stan: func_080363CC @ 080363CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036160
	.type func_08036160, %function
func_08036160:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036160, .-func_08036160

@ ------------------------------------------------------------
@ func_0803618C  @ ROM 0x03618C  (44 bytes, 21 ins)  [Stan: func_080363F8 @ 080363F8]
@   refs: 0x080E6158, 0x080F2E40
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803618C
	.type func_0803618C, %function
func_0803618C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xfc
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2E40
	.word	0x00000691
	.word	0x080E6158
	.size func_0803618C, .-func_0803618C

@ ------------------------------------------------------------
@ func_080361C4  @ ROM 0x0361C4  (170 bytes, 66 ins)  [Stan: func_08036430 @ 08036430]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080361C4
	.type func_080361C4, %function
func_080361C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_0809FEC8
	cmp	r0, #0x13
	bne	.L08036254
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08036254
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08036202
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803621C
.L08036202:
	ldr	r7, [pc, #0x14]
	b	.L08036254
	.word	0x06910000
	.word	0x06950000
	.word	0x1CD40000
	.word	0x216C0000
	.word	0x06A10000
	.byte	0x00
	.byte	0x00
.L0803621C:
	adds	r0, r6, #0
	bl	func_0809FDBC
	cmp	r0, #0
	beq	.L08036254
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L08036254
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_080349F8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036254
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08036254:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0803569C
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080356D4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000006AD
	.word	0x000006B1
	.size func_080361C4, .-func_080361C4

@ ------------------------------------------------------------
@ func_08036278  @ ROM 0x036278  (26 bytes, 11 ins)  [Stan: func_080364E4 @ 080364E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036278
	.type func_08036278, %function
func_08036278:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L0803628C
	adds	r0, r5, #0
	bl	func_080361C4
.L0803628C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036278, .-func_08036278

@ ------------------------------------------------------------
@ func_08036294  @ ROM 0x036294  (48 bytes, 21 ins)  [Stan: func_08036500 @ 08036500]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036294
	.type func_08036294, %function
func_08036294:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_080361C4
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036294, .-func_08036294

@ ------------------------------------------------------------
@ func_080362C4  @ ROM 0x0362C4  (44 bytes, 21 ins)  [Stan: func_08036530 @ 08036530]
@   refs: 0x080E6118, 0x080F286C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080362C4
	.type func_080362C4, %function
func_080362C4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	movs	r0, #0xc8
	lsls	r0, r0, #2
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	adds	r0, #0xc2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F286C
	.word	0x080E6118
	.size func_080362C4, .-func_080362C4

@ ------------------------------------------------------------
@ func_080362F8  @ ROM 0x0362F8  (44 bytes, 20 ins)  [Stan: func_08036564 @ 08036564]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080362F8
	.type func_080362F8, %function
func_080362F8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080362F8, .-func_080362F8

@ ------------------------------------------------------------
@ func_08036324  @ ROM 0x036324  (42 bytes, 20 ins)  [Stan: func_08036590 @ 08036590]
@   refs: 0x080E60D8, 0x080F55F0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036324
	.type func_08036324, %function
func_08036324:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F55F0
	.word	0x00000884
	.word	0x000003FA
	.word	0x080E60D8
	.size func_08036324, .-func_08036324

@ ------------------------------------------------------------
@ func_08036360  @ ROM 0x036360  (170 bytes, 66 ins)  [Stan: func_080365CC @ 080365CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036360
	.type func_08036360, %function
func_08036360:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x38]
	ldr	r0, [pc, #0x3c]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x38]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_0809FEC8
	cmp	r0, #0x15
	bne	.L080363F0
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L080363F0
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803639E
	ldr	r2, [pc, #0x1c]
	adds	r0, r5, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L080363B8
.L0803639E:
	ldr	r7, [pc, #0x14]
	b	.L080363F0
	.word	0x08840000
	.word	0x08880000
	.word	0x1CD40000
	.word	0x216C0000
	.word	0x089C0000
	.byte	0x00
	.byte	0x00
.L080363B8:
	adds	r0, r6, #0
	bl	func_0809FDBC
	cmp	r0, #0
	beq	.L080363F0
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L080363F0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_080349F8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080363F0
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L080363F0:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0803569C
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080356D4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00000894
	.word	0x00000898
	.size func_08036360, .-func_08036360

@ ------------------------------------------------------------
@ func_08036414  @ ROM 0x036414  (26 bytes, 11 ins)  [Stan: func_08036680 @ 08036680]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036414
	.type func_08036414, %function
func_08036414:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L08036428
	adds	r0, r5, #0
	bl	func_08036360
.L08036428:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036414, .-func_08036414

@ ------------------------------------------------------------
@ func_08036430  @ ROM 0x036430  (48 bytes, 21 ins)  [Stan: func_0803669C @ 0803669C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036430
	.type func_08036430, %function
func_08036430:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036360
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036430, .-func_08036430

@ ------------------------------------------------------------
@ func_08036460  @ ROM 0x036460  (44 bytes, 21 ins)  [Stan: func_080366CC @ 080366CC]
@   refs: 0x080E6098, 0x080F6644
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036460
	.type func_08036460, %function
func_08036460:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0x80
	lsls	r0, r0, #3
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F6644
	.word	0x000008EC
	.word	0x080E6098
	.size func_08036460, .-func_08036460

@ ------------------------------------------------------------
@ func_08036498  @ ROM 0x036498  (44 bytes, 20 ins)  [Stan: func_08036704 @ 08036704]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036498
	.type func_08036498, %function
func_08036498:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036498, .-func_08036498

@ ------------------------------------------------------------
@ func_080364C4  @ ROM 0x0364C4  (44 bytes, 21 ins)  [Stan: func_08036730 @ 08036730]
@   refs: 0x080E6058, 0x080F2354
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080364C4
	.type func_080364C4, %function
func_080364C4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xf9
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F2354
	.word	0x0000027B
	.word	0x080E6058
	.size func_080364C4, .-func_080364C4

@ ------------------------------------------------------------
@ func_080364FC  @ ROM 0x0364FC  (54 bytes, 25 ins)  [Stan: func_08036768 @ 08036768]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080364FC
	.type func_080364FC, %function
func_080364FC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x30]
	movs	r5, #2
	ldr	r0, [r4, #0x34]
	ldr	r2, [pc, #0x30]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L08036518
	adds	r1, #0x18
	movs	r5, #1
.L08036518:
	adds	r0, r4, #0
	bl	func_0803569C
	adds	r0, r4, #0
	ldr	r1, [pc, #0x18]
	bl	func_080356D4
	adds	r0, r4, #0
	adds	r0, #0x21
	strb	r5, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x0000027B
	.word	0x00002181
	.word	0x0000027F
	.size func_080364FC, .-func_080364FC

@ ------------------------------------------------------------
@ func_08036540  @ ROM 0x036540  (26 bytes, 11 ins)  [Stan: func_080367AC @ 080367AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036540
	.type func_08036540, %function
func_08036540:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L08036554
	adds	r0, r5, #0
	bl	func_080364FC
.L08036554:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036540, .-func_08036540

@ ------------------------------------------------------------
@ func_0803655C  @ ROM 0x03655C  (48 bytes, 21 ins)  [Stan: func_080367C8 @ 080367C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803655C
	.type func_0803655C, %function
func_0803655C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_080364FC
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803655C, .-func_0803655C

@ ------------------------------------------------------------
@ func_0803658C  @ ROM 0x03658C  (42 bytes, 20 ins)  [Stan: func_080367F8 @ 080367F8]
@   refs: 0x080E6018, 0x080F3B4C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803658C
	.type func_0803658C, %function
func_0803658C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F3B4C
	.word	0x000007B2
	.word	0x000003F2
	.word	0x080E6018
	.size func_0803658C, .-func_0803658C

@ ------------------------------------------------------------
@ func_080365C8  @ ROM 0x0365C8  (44 bytes, 20 ins)  [Stan: func_08036834 @ 08036834]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080365C8
	.type func_080365C8, %function
func_080365C8:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080365C8, .-func_080365C8

@ ------------------------------------------------------------
@ func_080365F4  @ ROM 0x0365F4  (44 bytes, 21 ins)  [Stan: func_08036860 @ 08036860]
@   refs: 0x080E5FD8, 0x080F41D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080365F4
	.type func_080365F4, %function
func_080365F4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xfd
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F41D0
	.word	0x000007F2
	.word	0x080E5FD8
	.size func_080365F4, .-func_080365F4

@ ------------------------------------------------------------
@ func_0803662C  @ ROM 0x03662C  (44 bytes, 20 ins)  [Stan: func_08036898 @ 08036898]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803662C
	.type func_0803662C, %function
func_0803662C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803662C, .-func_0803662C

@ ------------------------------------------------------------
@ func_08036658  @ ROM 0x036658  (42 bytes, 20 ins)  [Stan: func_080368C4 @ 080368C4]
@   refs: 0x080E5F98, 0x080F3C38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036658
	.type func_08036658, %function
func_08036658:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F3C38
	.word	0x000007BE
	.word	0x000003F3
	.word	0x080E5F98
	.size func_08036658, .-func_08036658

@ ------------------------------------------------------------
@ func_08036694  @ ROM 0x036694  (186 bytes, 72 ins)  [Stan: func_08036900 @ 08036900]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036694
	.type func_08036694, %function
func_08036694:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r4, r0, #0
	ldr	r7, [pc, #0x44]
	ldr	r0, [pc, #0x48]
	mov	r8, r0
	ldr	r5, [r4, #0x34]
	ldr	r1, [pc, #0x44]
	adds	r6, r5, r1
	adds	r0, r6, #0
	bl	func_0809FEC8
	cmp	r0, #0x19
	bne	.L08036734
	ldrh	r0, [r4, #4]
	cmp	r0, #0x1d
	bne	.L08036734
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080366DE
	ldr	r2, [pc, #0x28]
	adds	r0, r5, r2
	ldrb	r2, [r0]
	lsrs	r2, r2, #7
	ldr	r1, [pc, #0x24]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	cmp	r0, #1
	bne	.L080366FC
.L080366DE:
	ldr	r7, [pc, #0x18]
	b	.L08036734
	.word	0x07BE0000
	.word	0x07C20000
	.word	0x1CD40000
	.word	0x216B0000
	.word	0x216C0000
	.word	0x07D20000
	.byte	0x00
	.byte	0x00
.L080366FC:
	adds	r0, r6, #0
	bl	func_0809FDBC
	cmp	r0, #0
	beq	.L08036734
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L08036734
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r1, #0xa
	adds	r0, r5, #0
	bl	func_080349F8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036734
	ldr	r7, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	mov	r8, r0
.L08036734:
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_0803569C
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_080356D4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000007CA
	.word	0x000007CE
	.size func_08036694, .-func_08036694

@ ------------------------------------------------------------
@ func_08036758  @ ROM 0x036758  (26 bytes, 11 ins)  [Stan: func_080369C4 @ 080369C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036758
	.type func_08036758, %function
func_08036758:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L0803676C
	adds	r0, r5, #0
	bl	func_08036694
.L0803676C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036758, .-func_08036758

@ ------------------------------------------------------------
@ func_08036774  @ ROM 0x036774  (48 bytes, 21 ins)  [Stan: func_080369E0 @ 080369E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036774
	.type func_08036774, %function
func_08036774:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036694
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036774, .-func_08036774

@ ------------------------------------------------------------
@ func_080367A4  @ ROM 0x0367A4  (42 bytes, 20 ins)  [Stan: func_08036A10 @ 08036A10]
@   refs: 0x080E5F58, 0x080F6854
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080367A4
	.type func_080367A4, %function
func_080367A4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F6854
	.word	0x00000902
	.word	0x00000401
	.word	0x080E5F58
	.size func_080367A4, .-func_080367A4

@ ------------------------------------------------------------
@ func_080367E0  @ ROM 0x0367E0  (44 bytes, 20 ins)  [Stan: func_08036A4C @ 08036A4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080367E0
	.type func_080367E0, %function
func_080367E0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080367E0, .-func_080367E0

@ ------------------------------------------------------------
@ func_0803680C  @ ROM 0x03680C  (42 bytes, 20 ins)  [Stan: func_08036A78 @ 08036A78]
@   refs: 0x080E5F18, 0x080F739C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803680C
	.type func_0803680C, %function
func_0803680C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F739C
	.word	0x000009D3
	.word	0x00000404
	.word	0x080E5F18
	.size func_0803680C, .-func_0803680C

@ ------------------------------------------------------------
@ func_08036848  @ ROM 0x036848  (68 bytes, 27 ins)  [Stan: func_08036AB4 @ 08036AB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036848
	.type func_08036848, %function
func_08036848:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r1, [pc, #0x14]
	ldr	r5, [pc, #0x18]
	ldrh	r0, [r4, #4]
	adds	r2, r0, #0
	cmp	r0, #0x11
	beq	.L08036874
	cmp	r0, #0x11
	bgt	.L0803686C
	cmp	r0, #7
	beq	.L08036874
	b	.L08036878
	.word	0x09D30000
	.word	0x09D70000
	.byte	0x00
	.byte	0x00
.L0803686C:
	cmp	r2, #0x1d
	beq	.L08036874
	cmp	r2, #0x25
	bne	.L08036878
.L08036874:
	ldr	r1, [pc, #0x14]
	ldr	r5, [pc, #0x18]
.L08036878:
	adds	r0, r4, #0
	bl	func_0803569C
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080356D4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000009DF
	.word	0x000009E3
	.size func_08036848, .-func_08036848

@ ------------------------------------------------------------
@ func_08036894  @ ROM 0x036894  (26 bytes, 11 ins)  [Stan: func_08036B00 @ 08036B00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036894
	.type func_08036894, %function
func_08036894:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L080368A8
	adds	r0, r5, #0
	bl	func_08036848
.L080368A8:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036894, .-func_08036894

@ ------------------------------------------------------------
@ func_080368B0  @ ROM 0x0368B0  (48 bytes, 21 ins)  [Stan: func_08036B1C @ 08036B1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080368B0
	.type func_080368B0, %function
func_080368B0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	bl	func_08036848
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #5
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080368B0, .-func_080368B0

@ ------------------------------------------------------------
@ func_080368E0  @ ROM 0x0368E0  (44 bytes, 21 ins)  [Stan: func_08036B4C @ 08036B4C]
@   refs: 0x080E5ED8, 0x080F261C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080368E0
	.type func_080368E0, %function
func_080368E0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	movs	r0, #0xc6
	lsls	r0, r0, #2
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	adds	r0, #0xc9
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F261C
	.word	0x080E5ED8
	.size func_080368E0, .-func_080368E0

@ ------------------------------------------------------------
@ func_08036914  @ ROM 0x036914  (46 bytes, 21 ins)  [Stan: func_08036B80 @ 08036B80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036914
	.type func_08036914, %function
func_08036914:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036914, .-func_08036914

@ ------------------------------------------------------------
@ func_08036944  @ ROM 0x036944  (70 bytes, 33 ins)  [Stan: func_08036BB0 @ 08036BB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036944
	.type func_08036944, %function
func_08036944:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	movs	r0, #0xa
	ldrsh	r5, [r4, r0]
	movs	r2, #0xe
	ldrsh	r6, [r4, r2]
	adds	r0, r4, #0
	bl	func_08034C48
	ldrh	r0, [r4, #4]
	cmp	r0, #2
	bne	.L08036984
	cmp	r5, #0xf4
	bne	.L08036964
	cmp	r6, #0xab
	beq	.L08036984
.L08036964:
	movs	r1, #0xa
	ldrsh	r0, [r4, r1]
	movs	r2, #0xe
	ldrsh	r1, [r4, r2]
	cmp	r0, #0xf4
	bne	.L08036984
	cmp	r1, #0xab
	bne	.L08036984
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0x8a
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
.L08036984:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08036944, .-func_08036944

@ ------------------------------------------------------------
@ func_0803698C  @ ROM 0x03698C  (78 bytes, 37 ins)  [Stan: func_08036BF8 @ 08036BF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803698C
	.type func_0803698C, %function
func_0803698C:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xa
	ldrsh	r6, [r5, r0]
	movs	r1, #0xe
	ldrsh	r7, [r5, r1]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L080369D4
	ldrh	r0, [r5, #4]
	cmp	r0, #2
	bne	.L080369D4
	cmp	r6, #0xf4
	bne	.L080369B4
	cmp	r7, #0xab
	beq	.L080369D4
.L080369B4:
	movs	r2, #0xa
	ldrsh	r0, [r5, r2]
	movs	r2, #0xe
	ldrsh	r1, [r5, r2]
	cmp	r0, #0xf4
	bne	.L080369D4
	cmp	r1, #0xab
	bne	.L080369D4
	ldr	r0, [r5]
	ldr	r1, [r0]
	movs	r2, #0x8a
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
.L080369D4:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803698C, .-func_0803698C

@ ------------------------------------------------------------
@ func_080369DC  @ ROM 0x0369DC  (44 bytes, 21 ins)  [Stan: func_08036C48 @ 08036C48]
@   refs: 0x080E5E98, 0x080F51D8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080369DC
	.type func_080369DC, %function
func_080369DC:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	movs	r0, #0xfe
	lsls	r0, r0, #2
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F51D8
	.word	0x00000857
	.word	0x080E5E98
	.size func_080369DC, .-func_080369DC

@ ------------------------------------------------------------
@ func_08036A14  @ ROM 0x036A14  (44 bytes, 20 ins)  [Stan: func_08036C80 @ 08036C80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036A14
	.type func_08036A14, %function
func_08036A14:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036A14, .-func_08036A14

@ ------------------------------------------------------------
@ func_08036A40  @ ROM 0x036A40  (40 bytes, 19 ins)  [Stan: func_08036CAC @ 08036CAC]
@   refs: 0x080E5E58
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036A40
	.type func_08036A40, %function
func_08036A40:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	movs	r4, #0
	str	r4, [sp]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	str	r4, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00000679
	.word	0x080E5E58
	.size func_08036A40, .-func_08036A40

@ ------------------------------------------------------------
@ func_08036A70  @ ROM 0x036A70  (46 bytes, 21 ins)  [Stan: func_08036CDC @ 08036CDC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036A70
	.type func_08036A70, %function
func_08036A70:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #2
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036A70, .-func_08036A70

@ ------------------------------------------------------------
@ func_08036AA0  @ ROM 0x036AA0  (40 bytes, 19 ins)  [Stan: func_08036D0C @ 08036D0C]
@   refs: 0x080E5E18
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036AA0
	.type func_08036AA0, %function
func_08036AA0:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	movs	r4, #0
	str	r4, [sp]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	str	r4, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00000669
	.word	0x080E5E18
	.size func_08036AA0, .-func_08036AA0

@ ------------------------------------------------------------
@ func_08036AD0  @ ROM 0x036AD0  (44 bytes, 20 ins)  [Stan: func_08036D3C @ 08036D3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036AD0
	.type func_08036AD0, %function
func_08036AD0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036AD0, .-func_08036AD0

@ ------------------------------------------------------------
@ func_08036AFC  @ ROM 0x036AFC  (38 bytes, 18 ins)  [Stan: func_08036D68 @ 08036D68]
@   refs: 0x080E5DD8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036AFC
	.type func_08036AFC, %function
func_08036AFC:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	movs	r4, #0
	str	r4, [sp]
	ldr	r0, [pc, #0x1c]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r4, [sp, #0xc]
	adds	r0, r5, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x10]
	str	r0, [r5, #0x14]
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x000007FE
	.word	0x080E5DD8
	.size func_08036AFC, .-func_08036AFC

@ ------------------------------------------------------------
@ func_08036B2C  @ ROM 0x036B2C  (44 bytes, 20 ins)  [Stan: func_08036D98 @ 08036D98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036B2C
	.type func_08036B2C, %function
func_08036B2C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	add	r2, sp, #0xc
	strb	r1, [r2]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036B2C, .-func_08036B2C

@ ------------------------------------------------------------
@ func_08036B58  @ ROM 0x036B58  (42 bytes, 20 ins)  [Stan: func_08036DC4 @ 08036DC4]
@   refs: 0x080E5D98, 0x080F636C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036B58
	.type func_08036B58, %function
func_08036B58:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x24]
	str	r0, [sp]
	ldr	r0, [pc, #0x24]
	str	r0, [sp, #4]
	adds	r0, #4
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F636C
	.word	0x000008D8
	.word	0x000003FE
	.word	0x080E5D98
	.word	0xB084B510
	.word	0x208C1C04
	.word	0xFD1AF7C9
	.word	0x91002101
	.word	0x91012100
	.word	0xAA039102
	.word	0x1C217011
	.word	0x231B2204
	.word	0xFB4CF7FB
	.word	0xBC10B004
	.word	0x4708BC02
	.size func_08036B58, .-func_08036B58

@ ------------------------------------------------------------
@ func_08036BC0  @ ROM 0x036BC0  (50 bytes, 24 ins)  [Stan: func_08036E2C @ 08036E2C]
@   refs: 0x080E5D58, 0x080F221C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036BC0
	.type func_08036BC0, %function
func_08036BC0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [sp]
	ldr	r0, [pc, #0x2c]
	str	r0, [sp, #4]
	adds	r0, #8
	str	r0, [sp, #8]
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_08034A80
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #0x14]
	adds	r1, r4, #0
	adds	r1, #0x48
	movs	r0, #0
	strh	r0, [r1]
	adds	r0, r4, #0
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F221C
	.word	0x00000267
	.word	0x000003E3
	.word	0x080E5D58
	.size func_08036BC0, .-func_08036BC0

@ ------------------------------------------------------------
@ func_08036C04  @ ROM 0x036C04  (118 bytes, 44 ins)  [Stan: func_08036E70 @ 08036E70]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036C04
	.type func_08036C04, %function
func_08036C04:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	bl	func_0809FDBC
	adds	r6, r0, #0
	cmp	r0, #0
	beq	.L08036C74
	ldr	r5, [pc, #0x1c]
	ldr	r7, [pc, #0x20]
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L08036C40
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036C64
	movs	r5, #0xc
	b	.L08036C64
	.word	0x00001CD4
	.word	0x00000267
	.word	0x0000026F
.L08036C40:
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036C54
	ldr	r5, [pc, #0]
	b	.L08036C64
	.word	0x00000277
.L08036C54:
	adds	r0, r6, #0
	bl	func_0809E518
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08036C64
	ldr	r5, [pc, #0x18]
	ldr	r7, [pc, #0x1c]
.L08036C64:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0803569C
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_080356D4
.L08036C74:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x0000026B
	.word	0x00000273
	.size func_08036C04, .-func_08036C04

@ ------------------------------------------------------------
@ func_08036C84  @ ROM 0x036C84  (26 bytes, 11 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036C84
	.type func_08036C84, %function
func_08036C84:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_08034C94
	cmp	r4, #1
	ble	.L08036C98
	adds	r0, r5, #0
	bl	func_08036C04
.L08036C98:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036C84, .-func_08036C84

@ ------------------------------------------------------------
@ func_08036CA0  @ ROM 0x036CA0  (90 bytes, 37 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036CA0
	.type func_08036CA0, %function
func_08036CA0:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	ldr	r0, [r5, #0x34]
	ldr	r1, [pc, #0x40]
	adds	r0, r0, r1
	bl	func_0809FDBC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08036CF0
	adds	r0, r5, #0
	bl	func_08036C04
	adds	r0, r4, #0
	bl	func_0809E518
	lsls	r0, r0, #0x18
	movs	r4, #1
	cmp	r0, #0
	beq	.L08036CCC
	movs	r4, #4
.L08036CCC:
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r5, #0
	movs	r2, #4
	movs	r3, #0x1b
	bl	func_08032250
	b	.L08036CF2
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L08036CF0:
	movs	r0, #0
.L08036CF2:
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08036CA0, .-func_08036CA0

@ ------------------------------------------------------------
@ func_08036CFC  @ ROM 0x036CFC  (154 bytes, 64 ins)
@   refs: 0x080F0D74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036CFC
	.type func_08036CFC, %function
func_08036CFC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r6, r1, #0
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L08036D86
	ldr	r0, [r4, #0x34]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_0809FDBC
	cmp	r0, #0
	beq	.L08036D86
	bl	func_0809E510
	cmp	r0, #0x3b
	bhi	.L08036D86
	adds	r0, r4, #0
	bl	func_08035874
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036D86
	adds	r0, r4, #0
	adds	r0, #0x48
	ldrh	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	beq	.L08036D40
	subs	r0, r1, #1
	b	.L08036D84
	.word	0x00001CD4
.L08036D40:
	mov	r1, sp
	ldr	r0, [pc, #0x18]
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldr	r0, [r0]
	str	r0, [r1]
	bl	func_080D099C
	movs	r1, #0x64
	bl	func_080D0688
	movs	r3, #0
	mov	r2, sp
	b	.L08036D66
	.word	0x080F0D74
.L08036D60:
	subs	r0, r0, r1
	adds	r2, #4
	adds	r3, #1
.L08036D66:
	cmp	r3, #3
	bhi	.L08036D78
	ldrb	r1, [r2]
	cmp	r0, r1
	bhs	.L08036D60
	ldrh	r1, [r2, #2]
	adds	r0, r4, #0
	bl	func_0803569C
.L08036D78:
	bl	func_080D099C
	movs	r1, #0x78
	bl	func_080D0688
	adds	r0, #0x78
.L08036D84:
	strh	r0, [r5]
.L08036D86:
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_08034C48
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47706B40
	.size func_08036CFC, .-func_08036CFC

@ ------------------------------------------------------------
@ func_08036D9C  @ ROM 0x036D9C  (58 bytes, 28 ins)  [Stan: func_08037008 @ 08037008]
@   refs: 0x080E6768
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036D9C
	.type func_08036D9C, %function
func_08036D9C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r5, r2, #0
	ldr	r6, [sp, #0x14]
	str	r3, [sp]
	movs	r3, #2
	bl	func_08031E70
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	str	r5, [r4, #0x30]
	adds	r1, r4, #0
	adds	r1, #0x34
	movs	r0, #0
	strh	r0, [r4, #0x34]
	strh	r0, [r1, #2]
	strh	r0, [r1, #4]
	strh	r0, [r1, #6]
	strh	r6, [r4, #0x3c]
	strh	r0, [r4, #0x3e]
	adds	r1, #0xc
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6768
	.size func_08036D9C, .-func_08036D9C

@ ------------------------------------------------------------
@ func_08036DDC  @ ROM 0x036DDC  (72 bytes, 33 ins)  [Stan: func_08037048 @ 08037048]
@   refs: 0x080E5690, 0x080E6768
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036DDC
	.type func_08036DDC, %function
func_08036DDC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x3c]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x30]
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_08031F04
	mov	r0, sp
	ldm	r0!, {r1, r2}
	stm	r4!, {r1, r2}
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08036E0E
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08036E0E:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08036E1C
	adds	r0, r5, #0
	bl	func_08000608
.L08036E1C:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E6768
	.word	0x080E5690
	.size func_08036DDC, .-func_08036DDC

@ ------------------------------------------------------------
@ func_08036E2C  @ ROM 0x036E2C  (62 bytes, 31 ins)  [Stan: func_08037098 @ 08037098]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036E2C
	.type func_08036E2C, %function
func_08036E2C:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	movs	r4, #0
	movs	r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	adds	r2, r0, #0
	cmp	r0, #1
	beq	.L08036E56
	cmp	r0, #1
	bgt	.L08036E48
	cmp	r0, #0
	beq	.L08036E52
	b	.L08036E60
.L08036E48:
	cmp	r2, #2
	beq	.L08036E5A
	cmp	r2, #3
	beq	.L08036E5E
	b	.L08036E60
.L08036E52:
	adds	r5, r1, #0
	b	.L08036E60
.L08036E56:
	rsbs	r5, r1, #0
	b	.L08036E60
.L08036E5A:
	rsbs	r4, r1, #0
	b	.L08036E60
.L08036E5E:
	adds	r4, r1, #0
.L08036E60:
	str	r4, [r3, #0x18]
	str	r5, [r3, #0x1c]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08036E2C, .-func_08036E2C

@ ------------------------------------------------------------
@ func_08036E6C  @ ROM 0x036E6C  (62 bytes, 30 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036E6C
	.type func_08036E6C, %function
func_08036E6C:
	push	{r4, lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08036EA2
	movs	r4, #0
	adds	r2, r0, #0
	adds	r2, #0x30
	movs	r1, #0
	ldrh	r0, [r2, #0xe]
	cmp	r0, #0
	beq	.L08036E8C
	movs	r0, #0x10
	ldrsh	r1, [r2, r0]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r1, r0, #0x1f
.L08036E8C:
	cmp	r1, #0
	beq	.L08036E9C
	adds	r0, r2, #0
	bl	func_0805E5D8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08036E9E
.L08036E9C:
	movs	r4, #1
.L08036E9E:
	adds	r0, r4, #0
	b	.L08036EA4
.L08036EA2:
	movs	r0, #1
.L08036EA4:
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08036E6C, .-func_08036E6C

@ ------------------------------------------------------------
@ func_08036EAC  @ ROM 0x036EAC  (300 bytes, 142 ins)  [Stan: func_08037118 @ 08037118]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036EAC
	.type func_08036EAC, %function
func_08036EAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r7, r0, #0
	adds	r4, r1, #0
	ldr	r1, [r7, #8]
	ldr	r2, [r7, #0xc]
	ldr	r0, [r7, #0x18]
	adds	r0, r0, r1
	mov	sb, r0
	ldr	r0, [r7, #0x1c]
	adds	r0, r0, r2
	mov	r8, r0
	asrs	r1, r1, #0x10
	str	r1, [sp]
	asrs	r6, r2, #0x10
	asrs	r0, r0, #0x10
	subs	r5, r0, r6
	mov	r1, sb
	asrs	r0, r1, #0x10
	ldr	r1, [sp]
	subs	r1, r0, r1
	mov	sl, r1
	cmp	r5, #0
	ble	.L08036F16
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036EF6
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L08036EF8
.L08036EF6:
	adds	r0, r1, #0
.L08036EF8:
	cmp	r5, r0
	ble	.L08036F16
	ldr	r1, [r4]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036F0E
	adds	r0, r4, #0
	bl	func_080AB294
	ldr	r0, [r4]
	b	.L08036F10
.L08036F0E:
	adds	r0, r1, #0
.L08036F10:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	r8, r0
.L08036F16:
	cmp	r5, #0
	bge	.L08036F4C
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F2C
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L08036F2E
.L08036F2C:
	adds	r0, r1, #0
.L08036F2E:
	cmp	r5, r0
	bge	.L08036F4C
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F44
	adds	r0, r4, #0
	bl	func_080AB308
	ldr	r0, [r4, #4]
	b	.L08036F46
.L08036F44:
	adds	r0, r1, #0
.L08036F46:
	adds	r0, r6, r0
	lsls	r0, r0, #0x10
	mov	r8, r0
.L08036F4C:
	mov	r0, sl
	cmp	r0, #0
	bge	.L08036F86
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F64
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L08036F66
.L08036F64:
	adds	r0, r1, #0
.L08036F66:
	cmp	sl, r0
	bge	.L08036F86
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #0x28]
	cmn	r1, r0
	bge	.L08036F7C
	adds	r0, r4, #0
	bl	func_080AB380
	ldr	r0, [r4, #8]
	b	.L08036F7E
.L08036F7C:
	adds	r0, r1, #0
.L08036F7E:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L08036F86:
	mov	r0, sl
	cmp	r0, #0
	ble	.L08036FC0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036F9E
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L08036FA0
.L08036F9E:
	adds	r0, r1, #0
.L08036FA0:
	cmp	sl, r0
	ble	.L08036FC0
	ldr	r1, [r4, #0xc]
	ldr	r0, [r4, #0x28]
	cmp	r1, r0
	ble	.L08036FB6
	adds	r0, r4, #0
	bl	func_080AB3FC
	ldr	r0, [r4, #0xc]
	b	.L08036FB8
.L08036FB6:
	adds	r0, r1, #0
.L08036FB8:
	ldr	r1, [sp]
	adds	r0, r1, r0
	lsls	r0, r0, #0x10
	mov	sb, r0
.L08036FC0:
	mov	r0, sb
	str	r0, [r7, #8]
	mov	r1, r8
	str	r1, [r7, #0xc]
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08036EAC, .-func_08036EAC

@ ------------------------------------------------------------
@ func_08036FD8  @ ROM 0x036FD8  (40 bytes, 20 ins)  [Stan: func_08037244 @ 08037244]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08036FD8
	.type func_08036FD8, %function
func_08036FD8:
	ldr	r2, [r1, #4]
	ldr	r1, [r1]
	str	r1, [r0, #0x34]
	str	r2, [r0, #0x38]
	bx	lr
	movs	r0, r0
	sub	sp, #8
	mov	r3, sp
	movs	r1, #0
	mov	r2, sp
	strh	r1, [r2]
	strh	r1, [r3, #2]
	strh	r1, [r3, #4]
	strh	r1, [r3, #6]
	ldr	r1, [sp]
	ldr	r2, [sp, #4]
	str	r1, [r0, #0x34]
	str	r2, [r0, #0x38]
	add	sp, #8
	bx	lr
	.size func_08036FD8, .-func_08036FD8

@ ------------------------------------------------------------
@ func_08037000  @ ROM 0x037000  (450 bytes, 208 ins)  [Stan: func_0803726C @ 0803726C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037000
	.type func_08037000, %function
func_08037000:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x60
	adds	r7, r0, #0
	ldr	r4, [r7]
	ldrh	r0, [r7, #4]
	mov	r8, r0
	ldr	r0, [r4]
	ldr	r1, [r0, #0x14]
	adds	r0, r4, #0
	bl	func_080D30C8
	cmp	r0, r8
	beq	.L08037022
	b	.L08037196
.L08037022:
	ldr	r1, [r4]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080D30D0
	ldr	r1, [r7, #0x14]
	add	r0, sp, #0x40
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	func_080D30CC
	ldr	r1, [sp, #0x40]
	ldr	r2, [sp, #0x44]
	str	r1, [sp, #0x58]
	str	r2, [sp, #0x5c]
	add	r4, sp, #0xc
	movs	r2, #0x20
	mov	sb, r2
	movs	r5, #0
	movs	r1, #0x21
	str	r1, [sp, #0xc]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	str	r1, [r4, #0xc]
	add	r1, sp, #0x20
	mov	r0, sp
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [sp, #0x58]
	ldr	r1, [sp, #0x5c]
	str	r0, [sp, #0x2c]
	str	r1, [sp, #0x30]
	mov	r1, sb
	str	r1, [r4, #0x28]
	str	r5, [r4, #0x2c]
	str	r5, [r4, #0x30]
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	adds	r3, r0, #0
	mov	sb, r4
	cmp	r3, #0
	beq	.L080370A4
	ldrh	r0, [r3, #4]
	cmp	r0, r8
	bne	.L080370A4
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x48
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	mov	r0, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080370A4:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L080370D4
	ldrh	r0, [r3, #4]
	cmp	r0, r8
	bne	.L080370D4
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x50
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	mov	r0, sb
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080370D4:
	adds	r2, r7, #0
	adds	r2, #0x34
	movs	r3, #4
	ldrsh	r0, [r2, r3]
	movs	r6, #0x34
	ldrsh	r1, [r7, r6]
	subs	r0, r0, r1
	cmp	r0, #0
	ble	.L080370FE
	movs	r1, #6
	ldrsh	r0, [r2, r1]
	movs	r3, #2
	ldrsh	r1, [r2, r3]
	subs	r0, r0, r1
	cmp	r0, #0
	ble	.L080370FE
	mov	r0, sb
	adds	r1, r2, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080370FE:
	ldrh	r4, [r7, #0x3e]
	cmp	r4, #0
	beq	.L08037180
	ldr	r5, [r7, #0x18]
	ldr	r6, [r7, #0x1c]
	cmp	r5, #0
	bge	.L08037124
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L0803711E
	add	r0, sp, #0xc
	bl	func_080AB380
	ldr	r0, [sp, #0x14]
	b	.L08037120
.L0803711E:
	adds	r0, r1, #0
.L08037120:
	cmp	r0, #0
	bge	.L08037178
.L08037124:
	cmp	r5, #0
	ble	.L08037140
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L0803713A
	add	r0, sp, #0xc
	bl	func_080AB3FC
	ldr	r0, [sp, #0x18]
	b	.L0803713C
.L0803713A:
	adds	r0, r1, #0
.L0803713C:
	cmp	r0, #0
	ble	.L08037178
.L08037140:
	cmp	r6, #0
	bge	.L0803715C
	ldr	r1, [sp, #0x10]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L08037156
	add	r0, sp, #0xc
	bl	func_080AB308
	ldr	r0, [sp, #0x10]
	b	.L08037158
.L08037156:
	adds	r0, r1, #0
.L08037158:
	cmp	r0, #0
	bge	.L08037178
.L0803715C:
	cmp	r6, #0
	ble	.L0803717C
	ldr	r1, [sp, #0xc]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L08037172
	add	r0, sp, #0xc
	bl	func_080AB294
	ldr	r0, [sp, #0xc]
	b	.L08037174
.L08037172:
	adds	r0, r1, #0
.L08037174:
	cmp	r0, #0
	bgt	.L0803717C
.L08037178:
	movs	r4, #0
	b	.L0803718C
.L0803717C:
	subs	r4, #1
	b	.L0803718C
.L08037180:
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x40]
	adds	r0, r7, #0
	bl	func_080D30C8
	adds	r4, r0, #0
.L0803718C:
	strh	r4, [r7, #0x3e]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_08036EAC
.L08037196:
	ldrh	r0, [r7, #0x24]
	cmp	r0, #0
	beq	.L080371A0
	subs	r0, #1
	b	.L080371A2
.L080371A0:
	ldrh	r0, [r7, #0x26]
.L080371A2:
	strh	r0, [r7, #0x24]
	ldr	r2, [r7, #0x10]
	cmp	r2, #0
	beq	.L080371B4
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080371B4:
	add	sp, #0x60
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47708F80
	.size func_08037000, .-func_08037000

@ ------------------------------------------------------------
@ func_080371C8  @ ROM 0x0371C8  (38 bytes, 17 ins)  [Stan: func_08037434 @ 08037434]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080371C8
	.type func_080371C8, %function
func_080371C8:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080371DE
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x3c]
	adds	r0, r4, #0
	bl	func_080D30C8
.L080371DE:
	movs	r0, #0
	strh	r0, [r4, #0x3e]
	adds	r0, r4, #0
	bl	func_0801FB54
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080371C8, .-func_080371C8

@ ------------------------------------------------------------
@ func_080371F0  @ ROM 0x0371F0  (20 bytes, 9 ins)  [Stan: func_0803745C @ 0803745C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080371F0
	.type func_080371F0, %function
func_080371F0:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0801FBB4
	adds	r4, #0x40
	movs	r0, #0
	strb	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080371F0, .-func_080371F0

@ ------------------------------------------------------------
@ func_08037204  @ ROM 0x037204  (34 bytes, 17 ins)  [Stan: func_08037470 @ 08037470]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037204
	.type func_08037204, %function
func_08037204:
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
	.size func_08037204, .-func_08037204

@ ------------------------------------------------------------
@ func_08037228  @ ROM 0x037228  (162 bytes, 71 ins)  [Stan: func_08037494 @ 08037494]
@   refs: 0x080F0D98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037228
	.type func_08037228, %function
func_08037228:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r1, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L0803724C
	movs	r1, #1
.L0803724C:
	lsls	r4, r1, #2
	adds	r4, r4, r1
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x78]
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_080AB264
	lsls	r1, r0, #2
	adds	r4, r4, r1
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB1C0
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB1C0
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L0803729C
	cmp	r1, #3
	beq	.L0803729C
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB1DC
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L0803729C
	adds	r0, r6, #0
	bl	func_08031F2C
.L0803729C:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080373BC
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08036E2C
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080373AC
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L080372C2
	adds	r0, r6, #0
	bl	func_08031F44
.L080372C2:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0D98
	.size func_08037228, .-func_08037228

@ ------------------------------------------------------------
@ func_080372D0  @ ROM 0x0372D0  (44 bytes, 20 ins)  [Stan: func_0803753C @ 0803753C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080372D0
	.type func_080372D0, %function
func_080372D0:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #7
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #9
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080372D0, .-func_080372D0

@ ------------------------------------------------------------
@ func_080372FC  @ ROM 0x0372FC  (174 bytes, 80 ins)  [Stan: func_08037568 @ 08037568]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080372FC
	.type func_080372FC, %function
func_080372FC:
	push	{r4, r5, lr}
	mov	r5, r8
	push	{r5}
	sub	sp, #8
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r5, r1, #0
	ldrb	r0, [r1, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r0, #6
	cmp	r0, #9
	bhi	.L08037394
	ldrb	r2, [r1, #8]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	ldrb	r3, [r1, #9]
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	lsls	r3, r3, #0x19
	lsrs	r3, r3, #0x1b
	adds	r2, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r3, r3, r1
	cmp	r3, #6
	bls	.L08037356
	adds	r0, r3, #0
	movs	r1, #7
	bl	func_080D0706
	adds	r3, r0, #0
.L08037356:
	movs	r0, #7
	ands	r3, r0
	cmp	r3, #0
	beq	.L08037394
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L08037394
	adds	r0, r4, #0
	adds	r0, #0x44
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	mov	r0, sp
	bl	func_080A11D8
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080373AC
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L0803739E
	adds	r0, r4, #0
	bl	func_08031F44
	b	.L0803739E
.L08037394:
	adds	r0, r4, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	func_0801FCCC
.L0803739E:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080372FC, .-func_080372FC

@ ------------------------------------------------------------
@ func_080373AC  @ ROM 0x0373AC  (12 bytes, 6 ins)  [Stan: func_08037618 @ 08037618]
@   refs: 0x080F0DC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080373AC
	.type func_080373AC, %function
func_080373AC:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0DC0
	.size func_080373AC, .-func_080373AC

@ ------------------------------------------------------------
@ func_080373BC  @ ROM 0x0373BC  (18 bytes, 9 ins)  [Stan: func_08037628 @ 08037628]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080373BC
	.type func_080373BC, %function
func_080373BC:
	push	{lr}
	cmp	r1, #1
	beq	.L080373C6
	movs	r0, #0
	b	.L080373CA
.L080373C6:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L080373CA:
	pop	{r1}
	bx	r1
	.size func_080373BC, .-func_080373BC

@ ------------------------------------------------------------
@ func_080373D0  @ ROM 0x0373D0  (162 bytes, 71 ins)  [Stan: func_0803763C @ 0803763C]
@   refs: 0x080F0DCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080373D0
	.type func_080373D0, %function
func_080373D0:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r1, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L080373F4
	movs	r1, #1
.L080373F4:
	lsls	r4, r1, #3
	subs	r4, r4, r1
	lsls	r4, r4, #2
	ldr	r0, [pc, #0x78]
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #7
	bl	func_080AB264
	lsls	r1, r0, #2
	adds	r4, r4, r1
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB1C0
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB1C0
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08037444
	cmp	r1, #3
	beq	.L08037444
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB1DC
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L08037444
	adds	r0, r6, #0
	bl	func_08031F2C
.L08037444:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037568
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08036E2C
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037558
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L0803746A
	adds	r0, r6, #0
	bl	func_08031F44
.L0803746A:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0DCC
	.size func_080373D0, .-func_080373D0

@ ------------------------------------------------------------
@ func_08037478  @ ROM 0x037478  (46 bytes, 21 ins)  [Stan: func_080376E4 @ 080376E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037478
	.type func_08037478, %function
func_08037478:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r1, #2
	str	r1, [sp]
	movs	r1, #0xc
	str	r1, [sp, #4]
	movs	r2, #0
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #4
	movs	r3, #0xc
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08037478, .-func_08037478

@ ------------------------------------------------------------
@ func_080374A8  @ ROM 0x0374A8  (174 bytes, 80 ins)  [Stan: func_08037714 @ 08037714]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080374A8
	.type func_080374A8, %function
func_080374A8:
	push	{r4, r5, lr}
	mov	r5, r8
	push	{r5}
	sub	sp, #8
	adds	r4, r0, #0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r5, r1, #0
	ldrb	r0, [r1, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	subs	r0, #6
	cmp	r0, #9
	bhi	.L08037540
	ldrb	r2, [r1, #8]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	ldrb	r3, [r1, #9]
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	lsls	r3, r3, #0x19
	lsrs	r3, r3, #0x1b
	adds	r2, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r3, r3, r1
	cmp	r3, #6
	bls	.L08037502
	adds	r0, r3, #0
	movs	r1, #7
	bl	func_080D0706
	adds	r3, r0, #0
.L08037502:
	movs	r0, #7
	ands	r3, r0
	cmp	r3, #1
	beq	.L08037540
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L08037540
	adds	r0, r4, #0
	adds	r0, #0x44
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1e
	lsrs	r1, r1, #0x1e
	mov	r0, sp
	bl	func_080A12C8
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08037558
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L0803754A
	adds	r0, r4, #0
	bl	func_08031F44
	b	.L0803754A
.L08037540:
	adds	r0, r4, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	func_0801FCCC
.L0803754A:
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080374A8, .-func_080374A8

@ ------------------------------------------------------------
@ func_08037558  @ ROM 0x037558  (12 bytes, 6 ins)  [Stan: func_080377C4 @ 080377C4]
@   refs: 0x080F0E04
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037558
	.type func_08037558, %function
func_08037558:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0E04
	.size func_08037558, .-func_08037558

@ ------------------------------------------------------------
@ func_08037568  @ ROM 0x037568  (18 bytes, 9 ins)  [Stan: func_080377D4 @ 080377D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037568
	.type func_08037568, %function
func_08037568:
	push	{lr}
	cmp	r1, #1
	beq	.L08037572
	movs	r0, #0
	b	.L08037576
.L08037572:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L08037576:
	pop	{r1}
	bx	r1
	.size func_08037568, .-func_08037568

@ ------------------------------------------------------------
@ func_0803757C  @ ROM 0x03757C  (160 bytes, 70 ins)  [Stan: func_080377E8 @ 080377E8]
@   refs: 0x080F0E14
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803757C
	.type func_0803757C, %function
func_0803757C:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r4, #0
	subs	r0, #6
	cmp	r0, #0xe
	bls	.L080375A0
	movs	r4, #1
.L080375A0:
	movs	r0, #0x34
	muls	r4, r0, r4
	ldr	r0, [pc, #0x74]
	adds	r4, r4, r0
	adds	r0, r4, #0
	movs	r1, #0xd
	bl	func_080AB264
	lsls	r1, r0, #2
	adds	r4, r4, r1
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB1C0
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB1C0
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080375EE
	cmp	r1, #3
	beq	.L080375EE
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB1DC
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L080375EE
	adds	r0, r6, #0
	bl	func_08031F2C
.L080375EE:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037690
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08036E2C
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_08037680
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L08037614
	adds	r0, r6, #0
	bl	func_08031F44
.L08037614:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0E14
	.size func_0803757C, .-func_0803757C

@ ------------------------------------------------------------
@ func_08037620  @ ROM 0x037620  (44 bytes, 20 ins)  [Stan: func_0803788C @ 0803788C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037620
	.type func_08037620, %function
func_08037620:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #8
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08037620, .-func_08037620

@ ------------------------------------------------------------
@ func_0803764C  @ ROM 0x03764C  (50 bytes, 21 ins)  [Stan: func_080378B8 @ 080378B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803764C
	.type func_0803764C, %function
func_0803764C:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	mov	r0, sp
	bl	func_080A13C4
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_08037680
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L08037676
	adds	r0, r4, #0
	bl	func_08031F44
.L08037676:
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803764C, .-func_0803764C

@ ------------------------------------------------------------
@ func_08037680  @ ROM 0x037680  (12 bytes, 6 ins)  [Stan: func_080378EC @ 080378EC]
@   refs: 0x080F0E7C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037680
	.type func_08037680, %function
func_08037680:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0E7C
	.size func_08037680, .-func_08037680

@ ------------------------------------------------------------
@ func_08037690  @ ROM 0x037690  (90 bytes, 12 ins)  [Stan: func_080378FC @ 080378FC]
@   refs: 0x080376A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037690
	.type func_08037690, %function
func_08037690:
	push	{lr}
	cmp	r1, #0xc
	bhi	.L080376D8
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080376A4
	.word	0x080376D8
	.word	0x080376DC
	.word	0x080376E2
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376D8
	.word	0x080376E2
	.word	0x080376D8
.L080376D8:
	movs	r0, #0
	b	.L080376E6
	.word	0x02002080
	.word	0x2080E001
	.byte	0x40
	.byte	0x02
.L080376E6:
	pop	{r1}
	bx	r1
	.size func_08037690, .-func_08037690

@ ------------------------------------------------------------
@ func_080376EC  @ ROM 0x0376EC  (122 bytes, 52 ins)  [Stan: func_08037958 @ 08037958]
@   refs: 0x080F0E98
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080376EC
	.type func_080376EC, %function
func_080376EC:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	ldr	r5, [pc, #0x74]
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_080AB264
	lsls	r4, r0, #2
	adds	r4, r4, r5
	adds	r7, r0, #0
	movs	r5, #0x3c
	ldrb	r0, [r4, #2]
	muls	r0, r5, r0
	bl	func_080AB1C0
	ldrb	r1, [r4, #1]
	muls	r1, r5, r1
	adds	r5, r1, r0
	movs	r0, #4
	bl	func_080AB1C0
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L08037738
	cmp	r1, #3
	beq	.L08037738
	adds	r4, r6, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	bl	func_080AB1DC
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L08037738
	adds	r0, r6, #0
	bl	func_08031F2C
.L08037738:
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080377DC
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_08036E2C
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080377CC
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L0803775E
	adds	r0, r6, #0
	bl	func_08031F44
.L0803775E:
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0E98
	.size func_080376EC, .-func_080376EC

@ ------------------------------------------------------------
@ func_0803776C  @ ROM 0x03776C  (44 bytes, 20 ins)  [Stan: func_080379D8 @ 080379D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803776C
	.type func_0803776C, %function
func_0803776C:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #8
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803776C, .-func_0803776C

@ ------------------------------------------------------------
@ func_08037798  @ ROM 0x037798  (50 bytes, 21 ins)  [Stan: func_08037A04 @ 08037A04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037798
	.type func_08037798, %function
func_08037798:
	push	{r4, lr}
	sub	sp, #8
	adds	r4, r0, #0
	mov	r0, sp
	bl	func_080A1424
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_08031EB0
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080377CC
	adds	r1, r0, #0
	ldrh	r0, [r4, #0x22]
	cmp	r0, r1
	beq	.L080377C2
	adds	r0, r4, #0
	bl	func_08031F44
.L080377C2:
	add	sp, #8
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08037798, .-func_08037798

@ ------------------------------------------------------------
@ func_080377CC  @ ROM 0x0377CC  (12 bytes, 6 ins)  [Stan: func_08037A38 @ 08037A38]
@   refs: 0x080F0EA4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080377CC
	.type func_080377CC, %function
func_080377CC:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0EA4
	.size func_080377CC, .-func_080377CC

@ ------------------------------------------------------------
@ func_080377DC  @ ROM 0x0377DC  (18 bytes, 9 ins)  [Stan: func_08037A48 @ 08037A48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080377DC
	.type func_080377DC, %function
func_080377DC:
	push	{lr}
	cmp	r1, #1
	beq	.L080377E6
	movs	r0, #0
	b	.L080377EA
.L080377E6:
	movs	r0, #0x80
	lsls	r0, r0, #8
.L080377EA:
	pop	{r1}
	bx	r1
	.size func_080377DC, .-func_080377DC

@ ------------------------------------------------------------
@ func_080377F0  @ ROM 0x0377F0  (106 bytes, 50 ins)  [Stan: func_08037A5C @ 08037A5C]
@   refs: 0x080E6724
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080377F0
	.type func_080377F0, %function
func_080377F0:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0xc
	adds	r6, r0, #0
	mov	r8, r1
	adds	r4, r2, #0
	movs	r0, #0x48
	bl	func_080005D4
	adds	r5, r0, #0
	movs	r0, #0
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, r8
	ldr	r3, [pc, #0x48]
	bl	func_08036D9C
	ldr	r0, [pc, #0x48]
	str	r0, [r5, #0x14]
	adds	r2, r5, #0
	adds	r2, #0x44
	movs	r0, #3
	ands	r4, r0
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	add	r2, sp, #4
	movs	r1, #0xb0
	lsls	r1, r1, #1
	movs	r3, #0xd8
	adds	r0, r2, #0
	strh	r1, [r0]
	strh	r3, [r2, #2]
	adds	r1, #0x38
	strh	r1, [r2, #4]
	movs	r0, #0xe8
	strh	r0, [r2, #6]
	adds	r0, r5, #0
	adds	r1, r2, #0
	bl	func_08036FD8
	adds	r0, r5, #0
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x0000071C
	.word	0x080E6724
	.size func_080377F0, .-func_080377F0

@ ------------------------------------------------------------
@ func_08037864  @ ROM 0x037864  (114 bytes, 54 ins)  [Stan: func_08037AD0 @ 08037AD0]
@   refs: 0x080E66E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037864
	.type func_08037864, %function
func_08037864:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0xc
	adds	r6, r0, #0
	mov	r8, r1
	adds	r4, r2, #0
	movs	r0, #0x48
	bl	func_080005D4
	adds	r5, r0, #0
	movs	r0, #0xb
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, r8
	movs	r3, #0xab
	lsls	r3, r3, #2
	bl	func_08036D9C
	ldr	r0, [pc, #0x48]
	str	r0, [r5, #0x14]
	adds	r2, r5, #0
	adds	r2, #0x44
	movs	r0, #3
	ands	r4, r0
	ldrb	r1, [r2]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r4
	strb	r0, [r2]
	add	r3, sp, #4
	movs	r1, #0xe6
	lsls	r1, r1, #2
	movs	r2, #0x90
	lsls	r2, r2, #1
	adds	r0, r3, #0
	strh	r1, [r0]
	strh	r2, [r3, #2]
	movs	r0, #0xa4
	lsls	r0, r0, #1
	adds	r1, r1, r0
	strh	r1, [r3, #4]
	adds	r2, #8
	strh	r2, [r3, #6]
	adds	r0, r5, #0
	adds	r1, r3, #0
	bl	func_08036FD8
	adds	r0, r5, #0
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E66E0
	.size func_08037864, .-func_08037864

@ ------------------------------------------------------------
@ func_080378DC  @ ROM 0x0378DC  (46 bytes, 21 ins)  [Stan: func_08037B48 @ 08037B48]
@   refs: 0x080E669C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080378DC
	.type func_080378DC, %function
func_080378DC:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x44
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0xc
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	ldr	r3, [pc, #0x14]
	bl	func_08036D9C
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00000379
	.word	0x080E669C
	.size func_080378DC, .-func_080378DC

@ ------------------------------------------------------------
@ func_08037914  @ ROM 0x037914  (46 bytes, 21 ins)  [Stan: func_08037B80 @ 08037B80]
@   refs: 0x080E6658
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037914
	.type func_08037914, %function
func_08037914:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	movs	r0, #0x44
	bl	func_080005D4
	adds	r4, r0, #0
	movs	r0, #0xa
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	ldr	r3, [pc, #0x14]
	bl	func_08036D9C
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x00000207
	.word	0x080E6658
	.word	0xB081B510
	.word	0x4B061C04
	.word	0x9000200A
	.word	0xF7FF1C20
	.word	0x4804FA1F
	.word	0x1C206160
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x00000207
	.word	0x080E6658
	.word	0xB081B510
	.word	0x4B061C04
	.word	0x9000200C
	.word	0xF7FF1C20
	.word	0x4804FA0B
	.word	0x1C206160
	.word	0xBC10B001
	.word	0x4708BC02
	.word	0x00000379
	.word	0x080E669C
	.word	0xB083B530
	.word	0x1C1C1C05
	.word	0x009B23AB
	.word	0x9000200B
	.word	0xF7FF1C28
	.word	0x4811F9F5
	.word	0x1C2A6168
	.word	0x20033244
	.word	0x78114004
	.word	0x42402004
	.word	0x43204008
	.word	0xAB017010
	.word	0x008921E6
	.word	0x00522290
	.word	0x80011C18
	.word	0x20A4805A
	.word	0x18090040
	.word	0x32088099
	.word	0x1C2880DA
	.word	0xF7FF1C19
	.word	0x1C28FAF5
	.word	0xBC30B003
	.word	0x4708BC02
	.word	0x080E66E0
	.word	0xB083B530
	.word	0x1C1C1C05
	.word	0x20004B12
	.word	0x1C289000
	.word	0xF9C6F7FF
	.word	0x61684810
	.word	0x32441C2A
	.word	0x40042003
	.word	0x20047811
	.word	0x40084240
	.word	0x70104320
	.word	0x21B0AA01
	.word	0x23D80049
	.word	0x80011C10
	.word	0x31388053
	.word	0x20E88091
	.word	0x1C2880D0
	.word	0xF7FF1C11
	.word	0x1C28FAC9
	.word	0xBC30B003
	.word	0x4708BC02
	.word	0x0000071C
	.word	0x080E6724
	.size func_08037914, .-func_08037914

@ ------------------------------------------------------------
@ func_08037A58  @ ROM 0x037A58  (20 bytes, 9 ins)  [Stan: func_08037CC4 @ 08037CC4]
@   refs: 0x080E6884
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037A58
	.type func_08037A58, %function
func_08037A58:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0801FB0C
	ldr	r0, [pc, #8]
	str	r0, [r4, #0x14]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6884
	.word	0x5ECA230A
	.word	0x5EC9230E
	.word	0x31018002
	.word	0x80828041
	.word	0x477080C1
	.size func_08037A58, .-func_08037A58

@ ------------------------------------------------------------
@ func_08037A84  @ ROM 0x037A84  (22 bytes, 9 ins)  [Stan: func_08037CF0 @ 08037CF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037A84
	.type func_08037A84, %function
func_08037A84:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x54
	bl	func_080005D4
	adds	r1, r4, #0
	bl	func_08037A9C
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08037A84, .-func_08037A84

@ ------------------------------------------------------------
@ func_08037A9C  @ ROM 0x037A9C  (96 bytes, 44 ins)  [Stan: func_08037D08 @ 08037D08]
@   refs: 0x080E546C, 0x080E68B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037A9C
	.type func_08037A9C, %function
func_08037A9C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r4, [r7]
	ldr	r0, [pc, #0x54]
	str	r0, [r7, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	func_080D30C8
	adds	r5, r0, #0
	ldr	r1, [r4]
	adds	r4, r7, #0
	adds	r4, #8
	adds	r0, r4, #0
	movs	r2, #2
	movs	r3, #0xa
	bl	func_080A4178
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #0x24]
	adds	r6, r7, #0
	adds	r6, #0x30
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0x7d
	bl	func_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	adds	r1, r7, #0
	adds	r1, #0x50
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E68B8
	.word	0x080E546C
	.word	0x00004770
	.size func_08037A9C, .-func_08037A9C

@ ------------------------------------------------------------
@ func_08037B08  @ ROM 0x037B08  (164 bytes, 76 ins)  [Stan: func_08037D74 @ 08037D74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037B08
	.type func_08037B08, %function
func_08037B08:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	adds	r4, r0, #0
	ldr	r3, [r4]
	movs	r0, #0xa
	ldrsh	r2, [r3, r0]
	movs	r5, #0xc
	ldrsh	r0, [r1, r5]
	subs	r2, r2, r0
	mov	r8, r2
	movs	r0, #0xe
	ldrsh	r2, [r3, r0]
	movs	r3, #0xe
	ldrsh	r0, [r1, r3]
	subs	r0, r2, r0
	mov	ip, r0
	ldr	r0, [r1]
	ldr	r3, [r1, #8]
	str	r0, [sp, #0x14]
	str	r3, [sp, #0x18]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r7, r0, r2
	adds	r5, r4, #0
	adds	r5, #8
	adds	r6, r4, #0
	adds	r6, #0x30
	ldr	r2, [r4, #8]
	ldr	r1, [r4, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08037B74
	ldrh	r0, [r5, #0xc]
	adds	r1, r4, #0
	adds	r1, #0x18
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, r8
	mov	r2, ip
	movs	r3, #0xaa
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L08037B76
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08037B74:
	movs	r0, #0
.L08037B76:
	cmp	r0, #0
	beq	.L08037BA0
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08037BA0
	ldr	r1, [sp, #0x14]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L08037BA0:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08037B08, .-func_08037B08

@ ------------------------------------------------------------
@ func_08037BAC  @ ROM 0x037BAC  (44 bytes, 20 ins)  [Stan: func_08037E18 @ 08037E18]
@   refs: 0x080E683C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037BAC
	.type func_08037BAC, %function
func_08037BAC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_0800FFC0
	adds	r0, r4, #0
	adds	r1, r5, #0
	mov	r2, sp
	bl	func_0801FB0C
	ldr	r0, [pc, #0xc]
	str	r0, [r4, #0x14]
	str	r6, [r4, #0x18]
	adds	r0, r4, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E683C
	.size func_08037BAC, .-func_08037BAC

@ ------------------------------------------------------------
@ func_08037BDC  @ ROM 0x037BDC  (74 bytes, 33 ins)  [Stan: func_08037E48 @ 08037E48]
@   refs: 0x080E5690, 0x080E683C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037BDC
	.type func_08037BDC, %function
func_08037BDC:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x18]
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_0801FC28
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0800FFF4
	ldr	r0, [pc, #0x30]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08037C10
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08037C10:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08037C1E
	adds	r0, r5, #0
	bl	func_08000608
.L08037C1E:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E683C
	.word	0x080E5690
	.size func_08037BDC, .-func_08037BDC

@ ------------------------------------------------------------
@ func_08037C30  @ ROM 0x037C30  (22 bytes, 9 ins)  [Stan: func_08037E9C @ 08037E9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037C30
	.type func_08037C30, %function
func_08037C30:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x58
	bl	func_080005D4
	adds	r1, r4, #0
	bl	func_08037C84
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08037C30, .-func_08037C30

@ ------------------------------------------------------------
@ func_08037C48  @ ROM 0x037C48  (28 bytes, 12 ins)  [Stan: func_08037EB4 @ 08037EB4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037C48
	.type func_08037C48, %function
func_08037C48:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4, #0x18]
	ldrb	r1, [r1]
	bl	func_0800FFD4
	ldr	r0, [r4, #0x10]
	cmp	r0, #0
	beq	.L08037C5E
	bl	func_08037D08
.L08037C5E:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08037C48, .-func_08037C48

@ ------------------------------------------------------------
@ func_08037C64  @ ROM 0x037C64  (32 bytes, 16 ins)  [Stan: func_08037ED0 @ 08037ED0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037C64
	.type func_08037C64, %function
func_08037C64:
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
	.size func_08037C64, .-func_08037C64

@ ------------------------------------------------------------
@ func_08037C84  @ ROM 0x037C84  (104 bytes, 48 ins)  [Stan: func_08037EF0 @ 08037EF0]
@   refs: 0x080E546C, 0x080E6870
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037C84
	.type func_08037C84, %function
func_08037C84:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r4, [r7]
	ldr	r0, [pc, #0x5c]
	str	r0, [r7, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	func_080D30C8
	adds	r5, r0, #0
	ldr	r1, [r4]
	adds	r4, r7, #0
	adds	r4, #8
	adds	r0, r4, #0
	movs	r2, #2
	movs	r3, #8
	bl	func_080A4178
	ldr	r0, [pc, #0x40]
	str	r0, [r4, #0x24]
	adds	r6, r7, #0
	adds	r6, #0x30
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0x35
	bl	func_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	adds	r1, r7, #0
	adds	r1, #0x50
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x54
	strb	r2, [r0]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6870
	.word	0x080E546C
	.size func_08037C84, .-func_08037C84

@ ------------------------------------------------------------
@ func_08037CF4  @ ROM 0x037CF4  (20 bytes, 10 ins)  [Stan: func_08037F60 @ 08037F60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037CF4
	.type func_08037CF4, %function
func_08037CF4:
	push	{lr}
	adds	r1, r0, #0
	adds	r1, #0x54
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L08037D04
	subs	r0, #1
	strb	r0, [r1]
.L08037D04:
	pop	{r0}
	bx	r0
	.size func_08037CF4, .-func_08037CF4

@ ------------------------------------------------------------
@ func_08037D08  @ ROM 0x037D08  (8 bytes, 4 ins)  [Stan: func_08037F74 @ 08037F74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037D08
	.type func_08037D08, %function
func_08037D08:
	adds	r0, #0x54
	movs	r1, #0xa
	strb	r1, [r0]
	bx	lr
	.size func_08037D08, .-func_08037D08

@ ------------------------------------------------------------
@ func_08037D10  @ ROM 0x037D10  (172 bytes, 81 ins)  [Stan: func_08037F7C @ 08037F7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037D10
	.type func_08037D10, %function
func_08037D10:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x1c
	adds	r4, r0, #0
	ldr	r3, [r4]
	movs	r0, #0xa
	ldrsh	r2, [r3, r0]
	movs	r5, #0xc
	ldrsh	r0, [r1, r5]
	subs	r2, r2, r0
	mov	r8, r2
	movs	r0, #0xe
	ldrsh	r3, [r3, r0]
	movs	r2, #0xe
	ldrsh	r0, [r1, r2]
	subs	r2, r3, r0
	ldr	r0, [r1]
	ldr	r1, [r1, #8]
	mov	ip, r1
	str	r0, [sp, #0x14]
	str	r1, [sp, #0x18]
	adds	r0, r4, #0
	adds	r0, #0x54
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08037D48
	subs	r2, #2
.L08037D48:
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r7, r0, r3
	adds	r5, r4, #0
	adds	r5, #8
	adds	r6, r4, #0
	adds	r6, #0x30
	ldr	r3, [r4, #8]
	ldr	r1, [r4, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08037D84
	ldrh	r0, [r5, #0xc]
	adds	r1, r4, #0
	adds	r1, #0x18
	str	r7, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, ip
	mov	r1, r8
	movs	r3, #0xaa
	ldr	r4, [pc, #4]
	bl	func_080D30D4
	b	.L08037D86
	.word	0x030004DC
.L08037D84:
	movs	r0, #0
.L08037D86:
	cmp	r0, #0
	beq	.L08037DB0
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08037DB0
	ldr	r1, [sp, #0x14]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L08037DB0:
	add	sp, #0x1c
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08037D10, .-func_08037D10

@ ------------------------------------------------------------
@ func_08037DBC  @ ROM 0x037DBC  (106 bytes, 49 ins)  [Stan: func_08038028 @ 08038028]
@   refs: 0x080E67F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037DBC
	.type func_08037DBC, %function
func_08037DBC:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r5, r1, #0
	adds	r4, r2, #0
	bl	func_0801FB0C
	ldr	r0, [pc, #0x5c]
	str	r0, [r6, #0x14]
	str	r4, [r6, #0x18]
	movs	r0, #0
	str	r0, [r6, #0x1c]
	adds	r1, r6, #0
	adds	r1, #0x25
	strb	r0, [r1]
	adds	r1, #1
	strb	r0, [r1]
	movs	r0, #0x31
	strh	r0, [r6, #0x28]
	ldr	r0, [r5]
	ldr	r2, [r0, #0x40]
	adds	r0, r5, #0
	movs	r1, #0x2b
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08037E1C
	ldrh	r0, [r4, #4]
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L08037E1C
	adds	r0, r4, #0
	bl	func_080201F4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08037E1C
	ldr	r1, [r4, #8]
	ldr	r2, [r4, #0xc]
	ldrh	r3, [r4, #0x22]
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	str	r0, [sp]
	adds	r0, r6, #0
	bl	func_08038108
.L08037E1C:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E67F4
	.size func_08037DBC, .-func_08037DBC

@ ------------------------------------------------------------
@ func_08037E2C  @ ROM 0x037E2C  (76 bytes, 34 ins)  [Stan: func_08038098 @ 08038098]
@   refs: 0x080E5690, 0x080E67F4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037E2C
	.type func_08037E2C, %function
func_08037E2C:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x18]
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_0801FC28
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L08037E62
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08037E62:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L08037E70
	adds	r0, r5, #0
	bl	func_08000608
.L08037E70:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E67F4
	.word	0x080E5690
	.size func_08037E2C, .-func_08037E2C

@ ------------------------------------------------------------
@ func_08037E80  @ ROM 0x037E80  (36 bytes, 18 ins)  [Stan: func_080380EC @ 080380EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037E80
	.type func_08037E80, %function
func_08037E80:
	adds	r2, r0, #0
	adds	r2, #0x24
	strb	r1, [r2]
	movs	r1, #0xa8
	lsls	r1, r1, #0xd
	str	r1, [r0, #0x1c]
	movs	r1, #0xc0
	lsls	r1, r1, #0xa
	str	r1, [r0, #0x20]
	adds	r0, #0x25
	movs	r1, #1
	strb	r1, [r0]
	bx	lr
	movs	r0, r0
	adds	r0, #0x25
	ldrb	r0, [r0]
	bx	lr
	movs	r0, r0
	.size func_08037E80, .-func_08037E80

@ ------------------------------------------------------------
@ func_08037EA4  @ ROM 0x037EA4  (496 bytes, 219 ins)  [Stan: func_08038110 @ 08038110]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08037EA4
	.type func_08037EA4, %function
func_08037EA4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x44
	adds	r6, r0, #0
	adds	r4, r6, #0
	adds	r4, #0x25
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08037EBA
	b	.L08038088
.L08037EBA:
	ldr	r7, [r6]
	ldrh	r2, [r6, #4]
	ldr	r1, [r7]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	adds	r1, r7, #0
	bl	func_080D30D0
	mov	r8, sp
	ldr	r1, [r6, #0x20]
	ldr	r0, [pc, #0x64]
	adds	r1, r1, r0
	str	r1, [r6, #0x20]
	ldr	r0, [r6, #0x1c]
	adds	r0, r0, r1
	str	r0, [r6, #0x1c]
	cmp	r0, #0
	bgt	.L08037EE0
	b	.L08037FF0
.L08037EE0:
	ldr	r1, [r6, #0x14]
	add	r0, sp, #0x34
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	func_080D30CC
	ldr	r1, [sp, #0x34]
	ldr	r2, [sp, #0x38]
	str	r1, [sp, #0x3c]
	str	r2, [sp, #0x40]
	add	r5, sp, #0xc
	movs	r2, #0x20
	mov	r8, r2
	movs	r1, #0x21
	str	r1, [sp, #0xc]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r5, #4]
	str	r0, [r5, #8]
	str	r1, [r5, #0xc]
	add	r1, sp, #0x1c
	mov	r0, sp
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r3, [sp, #0x3c]
	ldr	r4, [sp, #0x40]
	str	r3, [sp, #0x28]
	str	r4, [sp, #0x2c]
	mov	r4, r8
	str	r4, [r5, #0x24]
	ldr	r4, [r6, #8]
	ldr	r7, [r6, #0xc]
	adds	r0, r6, #0
	adds	r0, #0x24
	ldrb	r0, [r0]
	cmp	r0, #1
	beq	.L08037F42
	cmp	r0, #1
	bgt	.L08037F38
	cmp	r0, #0
	beq	.L08037F68
	b	.L08037FE4
	.word	0xFFFFB85D
.L08037F38:
	cmp	r0, #2
	beq	.L08037FC4
	cmp	r0, #3
	beq	.L08037F98
	b	.L08037FE4
.L08037F42:
	ldr	r1, [sp, #0x10]
	ldr	r0, [sp, #0x30]
	cmn	r1, r0
	bge	.L08037F54
	adds	r0, r5, #0
	bl	func_080AB5FC
	ldr	r0, [sp, #0x10]
	b	.L08037F56
.L08037F54:
	adds	r0, r1, #0
.L08037F56:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #8]
	cmp	r1, r0
	bgt	.L08037F84
	ldr	r5, [pc, #4]
	adds	r7, r7, r5
	b	.L08037FE4
	.word	0xFFFE38E4
.L08037F68:
	ldr	r1, [sp, #0xc]
	ldr	r0, [sp, #0x30]
	cmp	r1, r0
	ble	.L08037F7A
	adds	r0, r5, #0
	bl	func_080AB5D8
	ldr	r0, [sp, #0xc]
	b	.L08037F7C
.L08037F7A:
	adds	r0, r1, #0
.L08037F7C:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #8]
	cmp	r1, r0
	bgt	.L08037F8C
.L08037F84:
	adds	r7, r7, r1
	b	.L08037FE4
	.word	0x0001C71B
.L08037F8C:
	ldr	r0, [pc, #4]
	adds	r7, r7, r0
	b	.L08037FE4
	.word	0xC71C0000
	.byte	0x01
	.byte	0x00
.L08037F98:
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x30]
	cmp	r1, r0
	ble	.L08037FAA
	adds	r0, r5, #0
	bl	func_080AB64C
	ldr	r0, [sp, #0x18]
	b	.L08037FAC
.L08037FAA:
	adds	r0, r1, #0
.L08037FAC:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #0xc]
	cmp	r1, r0
	ble	.L08037FB6
	ldr	r1, [pc, #8]
.L08037FB6:
	adds	r4, r4, r1
	b	.L08037FE4
	.word	0xC71B0000
	.word	0xC71C0001
	.byte	0x01
	.byte	0x00
.L08037FC4:
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x30]
	cmn	r1, r0
	bge	.L08037FD6
	adds	r0, r5, #0
	bl	func_080AB624
	ldr	r0, [sp, #0x14]
	b	.L08037FD8
.L08037FD6:
	adds	r0, r1, #0
.L08037FD8:
	lsls	r1, r0, #0x10
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bgt	.L08037FB6
	ldr	r2, [pc, #8]
	adds	r4, r4, r2
.L08037FE4:
	str	r4, [r6, #8]
	str	r7, [r6, #0xc]
	b	.L08038088
	.word	0x38E40000
	.byte	0xFE
	.byte	0xFF
.L08037FF0:
	movs	r0, #0
	str	r0, [r6, #0x1c]
	strb	r0, [r4]
	add	r4, sp, #0xc
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0801FC28
	ldr	r0, [r6, #0x18]
	adds	r1, r4, #0
	movs	r2, #6
	bl	func_080D314C
	ldr	r0, [r6, #8]
	ldr	r1, [r6, #0xc]
	asrs	r0, r0, #0x13
	mov	ip, r0
	asrs	r3, r1, #0x13
	ldr	r1, [sp]
	mov	r5, r8
	ldrh	r0, [r5, #8]
	cmp	r1, #0
	beq	.L0803803C
	cmp	ip, r0
	bhi	.L0803803C
	ldrh	r2, [r5, #0xa]
	cmp	r3, r2
	bhi	.L0803803C
	ldr	r2, [sp, #4]
	muls	r0, r3, r0
	add	r0, ip
	cmp	r2, #0
	beq	.L08038036
	adds	r0, r2, r0
	ldrb	r0, [r0]
.L08038036:
	lsls	r0, r0, #2
	adds	r0, r1, r0
	b	.L0803803E
.L0803803C:
	movs	r0, #0
.L0803803E:
	cmp	r0, #0
	bne	.L08038056
	ldr	r0, [r7]
	movs	r3, #0x9e
	lsls	r3, r3, #1
	adds	r0, r0, r3
	ldr	r2, [r0]
	adds	r0, r7, #0
	movs	r1, #1
	bl	func_080D30CC
	b	.L08038088
.L08038056:
	ldr	r0, [r0]
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L08038072
	ldr	r0, [r7]
	movs	r4, #0x9e
	lsls	r4, r4, #1
	adds	r0, r0, r4
	ldr	r2, [r0]
	adds	r0, r7, #0
	movs	r1, #0
	bl	func_080D30CC
	b	.L08038088
.L08038072:
	ldr	r0, [r6]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x2b
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L08038088
	adds	r1, r4, #0
	bl	func_080212B0
.L08038088:
	add	sp, #0x44
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08037EA4, .-func_08037EA4

@ ------------------------------------------------------------
@ func_08038094  @ ROM 0x038094  (32 bytes, 14 ins)  [Stan: func_08038300 @ 08038300]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038094
	.type func_08038094, %function
func_08038094:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r2, [r4, #0x10]
	cmp	r2, #0
	beq	.L080380A8
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080380A8:
	adds	r0, r4, #0
	bl	func_08037EA4
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08038094, .-func_08038094

@ ------------------------------------------------------------
@ func_080380B4  @ ROM 0x0380B4  (20 bytes, 8 ins)  [Stan: func_08038320 @ 08038320]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080380B4
	.type func_080380B4, %function
func_080380B4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0801FBF4
	adds	r0, r4, #0
	bl	func_08037EA4
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080380B4, .-func_080380B4

@ ------------------------------------------------------------
@ func_080380C8  @ ROM 0x0380C8  (22 bytes, 9 ins)  [Stan: func_08038334 @ 08038334]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080380C8
	.type func_080380C8, %function
func_080380C8:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x48
	bl	func_080005D4
	adds	r1, r4, #0
	bl	func_080382D0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080380C8, .-func_080380C8

@ ------------------------------------------------------------
@ func_080380E0  @ ROM 0x0380E0  (32 bytes, 16 ins)  [Stan: func_0803834C @ 0803834C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080380E0
	.type func_080380E0, %function
func_080380E0:
	push	{r4, lr}
	movs	r3, #0xa
	ldrsh	r2, [r1, r3]
	movs	r4, #0xe
	ldrsh	r3, [r1, r4]
	subs	r1, r2, #4
	strh	r1, [r0]
	subs	r1, r3, #4
	strh	r1, [r0, #2]
	adds	r2, #4
	strh	r2, [r0, #4]
	adds	r3, #4
	strh	r3, [r0, #6]
	pop	{r4}
	pop	{r2}
	bx	r2
	.word	0x5E40211E
	.word	0x00004770
	.size func_080380E0, .-func_080380E0

@ ------------------------------------------------------------
@ func_08038108  @ ROM 0x038108  (34 bytes, 16 ins)  [Stan: func_08038374 @ 08038374]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038108
	.type func_08038108, %function
func_08038108:
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #0x10]
	movs	r4, #0x26
	adds	r4, r4, r0
	mov	ip, r4
	movs	r4, #1
	mov	r6, ip
	strb	r4, [r6]
	str	r1, [r0, #8]
	str	r2, [r0, #0xc]
	adds	r1, r3, #0
	adds	r2, r5, #0
	bl	func_0803812C
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08038108, .-func_08038108

@ ------------------------------------------------------------
@ func_0803812C  @ ROM 0x03812C  (356 bytes, 38 ins)  [Stan: func_08038398 @ 08038398]
@   refs: 0x08038150
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803812C
	.type func_0803812C, %function
func_0803812C:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	movs	r3, #0x15
	ldr	r4, [pc, #0x14]
	adds	r0, r1, r4
	cmp	r0, #0x3d
	bls	.L0803813C
	b	.L0803825E
.L0803813C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0xFFFFFCC8
	.word	0x08038150
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038248
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803824C
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038250
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038254
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x08038258
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825E
	.word	0x0803825C
	.word	0xE0082319
	.word	0xE006231D
	.word	0xE0042321
	.word	0xE0022325
	.word	0xE0002329
	.byte	0x2D
	.byte	0x23
.L0803825E:
	adds	r1, r3, r2
	adds	r6, r1, #0
	ldrh	r0, [r5, #0x28]
	cmp	r1, r0
	beq	.L0803828A
	ldr	r4, [r5, #0x10]
	cmp	r4, #0
	beq	.L08038288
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
.L08038288:
	strh	r6, [r5, #0x28]
.L0803828A:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803812C, .-func_0803812C

@ ------------------------------------------------------------
@ func_08038290  @ ROM 0x038290  (62 bytes, 30 ins)  [Stan: func_080384FC @ 080384FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038290
	.type func_08038290, %function
func_08038290:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldrh	r0, [r5, #0x28]
	cmp	r0, #0x31
	beq	.L080382C0
	ldr	r4, [r5, #0x10]
	cmp	r4, #0
	beq	.L080382BC
	adds	r0, r4, #0
	adds	r0, #0x30
	movs	r1, #0x31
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
.L080382BC:
	movs	r0, #0x31
	strh	r0, [r5, #0x28]
.L080382C0:
	adds	r1, r5, #0
	adds	r1, #0x26
	movs	r0, #0
	strb	r0, [r1]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_08038290, .-func_08038290

@ ------------------------------------------------------------
@ func_080382D0  @ ROM 0x0382D0  (62 bytes, 29 ins)  [Stan: func_0803853C @ 0803853C]
@   refs: 0x080E6828
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080382D0
	.type func_080382D0, %function
func_080382D0:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r4, r1, #0
	str	r4, [r6]
	ldr	r0, [pc, #0x34]
	str	r0, [r6, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x64]
	bl	func_080D30C8
	adds	r1, r0, #0
	ldr	r3, [r4]
	adds	r0, r6, #0
	adds	r0, #8
	ldrh	r2, [r4, #0x28]
	movs	r4, #2
	str	r4, [sp]
	movs	r4, #7
	str	r4, [sp, #4]
	add	r5, sp, #8
	movs	r4, #0
	strb	r4, [r5]
	bl	func_080A4438
	adds	r0, r6, #0
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6828
	.size func_080382D0, .-func_080382D0

@ ------------------------------------------------------------
@ func_08038314  @ ROM 0x038314  (46 bytes, 22 ins)  [Stan: func_08038580 @ 08038580]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038314
	.type func_08038314, %function
func_08038314:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L08038338
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0803833C
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L0803833A
.L08038338:
	movs	r0, #0
.L0803833A:
	strb	r0, [r1]
.L0803833C:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_08038314, .-func_08038314

@ ------------------------------------------------------------
@ func_08038344  @ ROM 0x038344  (400 bytes, 185 ins)  [Stan: func_080385B0 @ 080385B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038344
	.type func_08038344, %function
func_08038344:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r5, r0, #0
	mov	sl, r1
	ldr	r0, [r5]
	mov	sb, r0
	movs	r1, #0xa
	ldrsh	r6, [r0, r1]
	mov	r2, sl
	movs	r3, #0xc
	ldrsh	r0, [r2, r3]
	subs	r0, r6, r0
	str	r0, [sp, #0x3c]
	mov	r0, sb
	movs	r1, #0xe
	ldrsh	r4, [r0, r1]
	movs	r3, #0xe
	ldrsh	r0, [r2, r3]
	subs	r0, r4, r0
	str	r0, [sp, #0x40]
	mov	r0, sb
	adds	r0, #0x26
	ldrb	r0, [r0]
	str	r0, [sp, #0x44]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r4
	mov	r8, r0
	ldr	r0, [sp, #0x44]
	cmp	r0, #0
	beq	.L08038390
	movs	r1, #1
	rsbs	r1, r1, #0
	add	r8, r1
.L08038390:
	add	r0, sp, #0x34
	mov	r2, sl
	ldr	r1, [r2]
	ldr	r2, [r2, #8]
	str	r1, [sp, #0x34]
	str	r2, [r0, #4]
	ldr	r3, [sp, #0x40]
	str	r3, [sp, #0x48]
	movs	r7, #2
	ldr	r0, [sp, #0x44]
	cmp	r0, #0
	bne	.L080383DA
	mov	r0, sb
	bl	func_08038100
	ldr	r1, [sp, #0x40]
	subs	r1, r1, r0
	str	r1, [sp, #0x48]
	cmp	r0, #0xf
	ble	.L080383DA
	mov	r2, sb
	ldrh	r0, [r2, #4]
	cmp	r0, #8
	bgt	.L080383D8
	cmp	r0, #2
	bne	.L080383DA
	ldr	r3, [pc, #0x78]
	adds	r1, r6, r3
	ldr	r0, [pc, #0x78]
	cmp	r1, r0
	bhi	.L080383DA
	cmp	r4, #0xaf
	ble	.L080383DA
	subs	r0, #0x60
	cmp	r4, r0
	bgt	.L080383DA
.L080383D8:
	movs	r7, #1
.L080383DA:
	adds	r6, r5, #0
	adds	r6, #8
	mov	r0, sp
	adds	r0, #0x34
	str	r0, [sp, #0x4c]
	adds	r0, r7, #0
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	ldr	r1, [r5, #0x30]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x3c]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x34]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x14
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1, #4]
	ldr	r2, [r5, #8]
	ldr	r1, [r5, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803844C
	ldrh	r0, [r6, #0xc]
	adds	r1, r5, #0
	adds	r1, #0x18
	mov	r5, r8
	str	r5, [sp]
	adds	r5, r7, #0
	str	r5, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	adds	r0, r3, #0
	ldr	r1, [sp, #0x3c]
	ldr	r2, [sp, #0x48]
	adds	r3, r4, #0
	ldr	r4, [pc, #0x10]
	bl	func_080D30D4
	b	.L0803844E
	.word	0xFEF00000
	.word	0x02AFFFFF
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L0803844C:
	movs	r0, #0
.L0803844E:
	cmp	r0, #0
	beq	.L080384A2
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r5, r0, #0
	cmp	r1, #0
	beq	.L080384A2
	ldr	r0, [sp, #0x4c]
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08038484
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L0803849E
.L08038484:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L0803849E
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L0803849E:
	movs	r0, #0
	strb	r0, [r5]
.L080384A2:
	ldr	r1, [sp, #0x44]
	cmp	r1, #0
	bne	.L080384C4
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x58]
	bl	func_080D30C8
	mov	r3, sl
	ldr	r1, [r3, #8]
	ldr	r5, [sp, #0x44]
	str	r5, [sp]
	ldr	r2, [sp, #0x3c]
	ldr	r3, [sp, #0x40]
	bl	func_0803ABEC
.L080384C4:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08038344, .-func_08038344

@ ------------------------------------------------------------
@ func_080384D4  @ ROM 0x0384D4  (86 bytes, 42 ins)  [Stan: func_08038740 @ 08038740]
@   refs: 0x080E67C0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080384D4
	.type func_080384D4, %function
func_080384D4:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r2
	mov	r2, sp
	movs	r5, #8
	ldrh	r3, [r2]
	ldr	r4, [pc, #0x44]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r5
	strh	r0, [r2]
	ldrb	r5, [r2, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r5
	strb	r0, [r2, #1]
	ldrh	r5, [r2, #2]
	adds	r0, r4, #0
	ands	r0, r5
	strh	r0, [r2, #2]
	ldrb	r0, [r2, #3]
	ands	r3, r0
	strb	r3, [r2, #3]
	ldrh	r0, [r2, #4]
	ands	r4, r0
	strh	r4, [r2, #4]
	adds	r0, r6, #0
	bl	func_0801FB0C
	ldr	r0, [pc, #0x18]
	str	r0, [r6, #0x14]
	mov	r0, r8
	str	r0, [r6, #0x18]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x080E67C0
	.size func_080384D4, .-func_080384D4

@ ------------------------------------------------------------
@ func_08038534  @ ROM 0x038534  (22 bytes, 9 ins)  [Stan: func_080387A0 @ 080387A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038534
	.type func_08038534, %function
func_08038534:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0x18
	bl	func_080005D4
	adds	r1, r4, #0
	bl	func_080385B4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08038534, .-func_08038534

@ ------------------------------------------------------------
@ func_0803854C  @ ROM 0x03854C  (16 bytes, 7 ins)  [Stan: func_080387B8 @ 080387B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803854C
	.type func_0803854C, %function
func_0803854C:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08038558
	bl	func_08038B84
.L08038558:
	pop	{r0}
	bx	r0
	.size func_0803854C, .-func_0803854C

@ ------------------------------------------------------------
@ func_0803855C  @ ROM 0x03855C  (16 bytes, 7 ins)  [Stan: func_080387C8 @ 080387C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803855C
	.type func_0803855C, %function
func_0803855C:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L08038568
	bl	func_08038C24
.L08038568:
	pop	{r0}
	bx	r0
	.size func_0803855C, .-func_0803855C

@ ------------------------------------------------------------
@ func_0803856C  @ ROM 0x03856C  (20 bytes, 9 ins)  [Stan: func_080387D8 @ 080387D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803856C
	.type func_0803856C, %function
func_0803856C:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	bne	.L08038578
	movs	r0, #1
	b	.L0803857C
.L08038578:
	bl	func_08038C34
.L0803857C:
	pop	{r1}
	bx	r1
	.size func_0803856C, .-func_0803856C

@ ------------------------------------------------------------
@ func_08038580  @ ROM 0x038580  (16 bytes, 7 ins)  [Stan: func_080387EC @ 080387EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038580
	.type func_08038580, %function
func_08038580:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L0803858C
	bl	func_08038C4C
.L0803858C:
	pop	{r0}
	bx	r0
	.size func_08038580, .-func_08038580

@ ------------------------------------------------------------
@ func_08038590  @ ROM 0x038590  (16 bytes, 7 ins)  [Stan: func_080387FC @ 080387FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038590
	.type func_08038590, %function
func_08038590:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	beq	.L0803859C
	bl	func_08038C74
.L0803859C:
	pop	{r0}
	bx	r0
	.size func_08038590, .-func_08038590

@ ------------------------------------------------------------
@ func_080385A0  @ ROM 0x0385A0  (20 bytes, 9 ins)  [Stan: func_0803880C @ 0803880C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080385A0
	.type func_080385A0, %function
func_080385A0:
	push	{lr}
	ldr	r0, [r0, #0x10]
	cmp	r0, #0
	bne	.L080385AC
	movs	r0, #0
	b	.L080385B0
.L080385AC:
	bl	func_08038E64
.L080385B0:
	pop	{r1}
	bx	r1
	.size func_080385A0, .-func_080385A0

@ ------------------------------------------------------------
@ func_080385B4  @ ROM 0x0385B4  (264 bytes, 118 ins)  [Stan: func_08038820 @ 08038820]
@   refs: 0x080E546C, 0x080E67AC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080385B4
	.type func_080385B4, %function
func_080385B4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	mov	sb, r1
	str	r1, [r7]
	ldr	r0, [pc, #0x68]
	str	r0, [r7, #4]
	ldr	r0, [r1, #0x18]
	adds	r0, #0x54
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	mov	sl, r0
	cmp	r0, #1
	bne	.L08038638
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r6, r0, #0
	mov	r0, sb
	ldr	r4, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x74]
	adds	r0, r4, #0
	bl	func_080D30C8
	adds	r5, r0, #0
	adds	r0, r6, #0
	adds	r1, r4, #0
	movs	r2, #6
	movs	r3, #0x1b
	bl	func_080A4178
	ldr	r0, [pc, #0x34]
	str	r0, [r6, #0x24]
	movs	r1, #0x28
	adds	r1, r1, r6
	mov	r8, r1
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	adds	r0, r6, #0
	adds	r0, #0x48
	mov	r5, sl
	strb	r5, [r0]
	b	.L0803863A
	.word	0x67AC0000
	.word	0x546C080E
	.byte	0x0E
	.byte	0x08
.L08038638:
	movs	r6, #0
.L0803863A:
	str	r6, [r7, #8]
	movs	r0, #0
	str	r0, [r7, #0xc]
	str	r0, [r7, #0x10]
	adds	r4, r7, #0
	adds	r4, #0x14
	str	r0, [r7, #0x14]
	movs	r0, #0xca
	lsls	r0, r0, #1
	bl	func_080005D4
	adds	r3, r0, #0
	ldr	r0, [r7]
	ldr	r1, [r0]
	movs	r2, #0
	mov	r5, sb
	ldr	r0, [r5, #0x18]
	adds	r0, #0x5d
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803866A
	movs	r2, #1
.L0803866A:
	adds	r0, r3, #0
	bl	func_080DC330
	mov	sb, r4
	mov	r8, r0
	ldr	r6, [r7, #0x14]
	cmp	r8, r6
	beq	.L080386A4
	cmp	r6, #0
	beq	.L080386A4
	ldr	r1, [r6]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L0803869E
.L08038690:
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r4, #0x50
	cmp	r4, r5
	bne	.L08038690
.L0803869E:
	adds	r0, r6, #0
	bl	func_08000608
.L080386A4:
	mov	r0, r8
	mov	r1, sb
	str	r0, [r1]
	adds	r0, r7, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080385B4, .-func_080385B4

@ ------------------------------------------------------------
@ func_080386BC  @ ROM 0x0386BC  (326 bytes, 156 ins)  [Stan: func_08038928 @ 08038928]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080386BC
	.type func_080386BC, %function
func_080386BC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	ldr	r0, [r0, #0x14]
	cmp	r0, #0
	beq	.L0803871E
	adds	r6, r0, #0
	movs	r7, #0
	ldr	r0, [r6]
	cmp	r7, r0
	bhs	.L0803871E
	adds	r4, r6, #0
	adds	r4, #0x40
	adds	r5, r6, #0
	adds	r5, #0x2c
.L080386E0:
	ldrb	r0, [r4, #3]
	cmp	r0, #0
	bne	.L080386F8
	adds	r0, r5, #0
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080386FC
	movs	r0, #1
	strb	r0, [r4]
	b	.L080386FC
.L080386F8:
	movs	r0, #0
	strb	r0, [r4, #3]
.L080386FC:
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #0xc]
	subs	r1, r1, r0
	str	r1, [r4, #4]
	ldrb	r0, [r4, #0x10]
	lsls	r0, r0, #0x10
	cmn	r1, r0
	bge	.L08038712
	movs	r0, #0xf0
	lsls	r0, r0, #0x11
	str	r0, [r4, #4]
.L08038712:
	adds	r4, #0x50
	adds	r5, #0x50
	adds	r7, #1
	ldr	r0, [r6]
	cmp	r7, r0
	blo	.L080386E0
.L0803871E:
	mov	r0, r8
	ldr	r1, [r0, #0xc]
	cmp	r1, #0
	beq	.L08038746
	adds	r3, r1, #0
	adds	r3, #0x50
	ldrb	r0, [r3]
	cmp	r0, #0
	beq	.L08038746
	ldr	r0, [r1, #0x4c]
	ldr	r2, [pc, #0x54]
	adds	r0, r0, r2
	str	r0, [r1, #0x4c]
	movs	r2, #0xa8
	lsls	r2, r2, #0x10
	cmp	r0, r2
	bgt	.L08038746
	str	r2, [r1, #0x4c]
	movs	r0, #0
	strb	r0, [r3]
.L08038746:
	mov	r1, r8
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	beq	.L080387F4
	movs	r2, #0
	movs	r7, #0
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r5, r0, r1
	adds	r4, r0, #0
	adds	r4, #0x2c
	adds	r6, r0, #0
	adds	r6, #0x43
.L08038760:
	ldrb	r1, [r5]
	cmp	r1, #0
	bne	.L0803879C
	ldrb	r0, [r4, #0x17]
	cmp	r0, #0
	bne	.L0803878C
	adds	r0, r4, #0
	str	r2, [sp]
	bl	func_0805E634
	adds	r1, r0, #0
	lsls	r0, r1, #0x1e
	ldr	r2, [sp]
	cmp	r0, #0
	bge	.L08038782
	movs	r0, #1
	strb	r0, [r4, #0x14]
.L08038782:
	adds	r0, r1, #0
	b	.L08038790
	.word	0x80000000
	.byte	0xFF
	.byte	0xFF
.L0803878C:
	strb	r1, [r6]
	movs	r0, #2
.L08038790:
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803879E
	movs	r0, #1
	strb	r0, [r5]
	b	.L0803879E
.L0803879C:
	adds	r2, #1
.L0803879E:
	adds	r5, #1
	adds	r4, #0x40
	adds	r6, #0x40
	adds	r7, #1
	cmp	r7, #4
	bls	.L08038760
	movs	r0, #0
	cmp	r2, #5
	bne	.L080387B2
	movs	r0, #1
.L080387B2:
	cmp	r0, #0
	beq	.L080387F4
	mov	r7, r8
	adds	r7, #0x10
	movs	r2, #0
	mov	sb, r2
	mov	r0, r8
	ldr	r6, [r0, #0x10]
	cmp	sb, r6
	beq	.L080387F0
	cmp	r6, #0
	beq	.L080387F0
	ldr	r0, [r6]
	lsls	r0, r0, #6
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L080387EA
.L080387D8:
	ldr	r0, [r4, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080D30CC
	adds	r4, #0x40
	cmp	r4, r5
	bne	.L080387D8
.L080387EA:
	adds	r0, r6, #0
	bl	func_08000608
.L080387F0:
	mov	r1, sb
	str	r1, [r7]
.L080387F4:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080386BC, .-func_080386BC

@ ------------------------------------------------------------
@ func_08038804  @ ROM 0x038804  (896 bytes, 418 ins)  [Stan: func_08038A70 @ 08038A70]
@   refs: 0x080F0EBE
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038804
	.type func_08038804, %function
func_08038804:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x8c
	str	r0, [sp, #0x5c]
	movs	r2, #0xc
	ldrsh	r0, [r1, r2]
	str	r0, [sp, #0x60]
	movs	r2, #0xe
	ldrsh	r0, [r1, r2]
	str	r0, [sp, #0x64]
	ldr	r0, [r1]
	ldr	r1, [r1, #8]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1, #0x14]
	cmp	r0, #0
	bne	.L08038830
	b	.L08038936
.L08038830:
	str	r0, [sp, #0x68]
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x6c]
	str	r1, [sp, #0x70]
	movs	r1, #0
	str	r1, [sp, #0x74]
	ldr	r2, [sp, #0x68]
	ldr	r0, [r2]
	cmp	r1, r0
	bhs	.L08038936
	adds	r5, r2, #0
	adds	r5, #0x40
	adds	r2, #0x14
	str	r2, [sp, #0x88]
	ldr	r6, [sp, #0x68]
	adds	r6, #4
.L08038852:
	ldr	r0, [sp, #0x6c]
	ldr	r1, [sp, #0x70]
	str	r0, [sp, #0x3c]
	str	r1, [sp, #0x40]
	ldrb	r0, [r5, #0x11]
	cmp	r0, #0
	beq	.L0803891A
	movs	r1, #6
	ldrsh	r0, [r5, r1]
	ldr	r2, [sp, #0x60]
	subs	r2, r0, r2
	mov	sb, r2
	movs	r1, #8
	ldrsh	r0, [r5, r1]
	ldr	r2, [sp, #0x64]
	subs	r4, r0, r2
	ldr	r0, [pc, #0x50]
	mov	sl, r0
	add	r1, sp, #0x3c
	mov	r8, r1
	ldr	r1, [r6, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x14
	mov	r2, r8
	ldr	r3, [r2, #4]
	ldr	r2, [r6]
	ldr	r1, [r6, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L080388CC
	ldrh	r0, [r6, #0xc]
	mov	r1, sl
	str	r1, [sp]
	adds	r1, r7, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r2, [sp, #0x88]
	str	r2, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	adds	r2, r4, #0
	movs	r3, #0xff
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L080388CE
	.word	0x00007FFF
	.word	0x030004DC
.L080388CC:
	movs	r0, #0
.L080388CE:
	cmp	r0, #0
	beq	.L08038916
	ldrb	r0, [r5]
	adds	r4, r5, #0
	cmp	r0, #0
	beq	.L08038916
	mov	r0, r8
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080388FC
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08038912
.L080388FC:
	ldrb	r0, [r5, #2]
	cmp	r0, #0
	bne	.L08038912
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r5, #2]
.L08038912:
	movs	r0, #0
	strb	r0, [r4]
.L08038916:
	movs	r0, #0
	b	.L0803891C
.L0803891A:
	movs	r0, #1
.L0803891C:
	strb	r0, [r5, #0x11]
	adds	r5, #0x50
	ldr	r1, [sp, #0x88]
	adds	r1, #0x50
	str	r1, [sp, #0x88]
	adds	r6, #0x50
	ldr	r2, [sp, #0x74]
	adds	r2, #1
	str	r2, [sp, #0x74]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	cmp	r2, r0
	blo	.L08038852
.L08038936:
	ldr	r2, [sp, #0x5c]
	ldr	r0, [r2, #8]
	cmp	r0, #0
	beq	.L080389C4
	adds	r5, r0, #0
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x44]
	str	r1, [sp, #0x48]
	movs	r0, #0x96
	lsls	r0, r0, #1
	ldr	r1, [sp, #0x60]
	subs	r1, r0, r1
	mov	sb, r1
	movs	r0, #0x64
	ldr	r2, [sp, #0x64]
	subs	r2, r0, r2
	mov	r8, r2
	add	r7, sp, #0x44
	adds	r6, r5, #0
	adds	r6, #0x28
	ldr	r4, [r7, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08038998
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #8
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, sb
	mov	r2, r8
	movs	r3, #0xff
	ldr	r4, [pc, #4]
	bl	func_080D30D4
	b	.L0803899A
	.word	0x030004DC
.L08038998:
	movs	r0, #0
.L0803899A:
	cmp	r0, #0
	beq	.L080389C4
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L080389C4
	ldr	r1, [r7]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L080389C4:
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1, #0xc]
	cmp	r0, #0
	beq	.L08038A5C
	adds	r5, r0, #0
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x4c]
	str	r1, [sp, #0x50]
	adds	r0, r5, #0
	adds	r0, #0x51
	ldrb	r0, [r0]
	lsls	r0, r0, #3
	ldr	r1, [sp, #0x60]
	subs	r1, #0xf0
	subs	r0, r0, r1
	mov	sb, r0
	ldr	r0, [r5, #0x4c]
	asrs	r0, r0, #0x10
	ldr	r2, [sp, #0x64]
	subs	r2, r0, r2
	mov	r8, r2
	add	r7, sp, #0x4c
	adds	r6, r5, #0
	adds	r6, #0x28
	ldr	r4, [r7, #4]
	adds	r0, r5, #0
	ldm	r0!, {r3}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08038A30
	ldrh	r1, [r5, #0xc]
	adds	r2, r5, #0
	adds	r2, #0x10
	movs	r0, #0x80
	lsls	r0, r0, #8
	str	r0, [sp]
	str	r6, [sp, #4]
	str	r3, [sp, #8]
	str	r1, [sp, #0xc]
	str	r2, [sp, #0x10]
	adds	r0, r4, #0
	mov	r1, sb
	mov	r2, r8
	movs	r3, #0xff
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L08038A32
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08038A30:
	movs	r0, #0
.L08038A32:
	cmp	r0, #0
	beq	.L08038A5C
	adds	r4, r5, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08038A5C
	ldr	r1, [r7]
	adds	r2, r6, #0
	adds	r2, #8
	adds	r0, r5, #0
	bl	func_080A4244
	adds	r1, r6, #0
	adds	r1, #0x10
	adds	r0, r5, #0
	movs	r2, #0
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L08038A5C:
	ldr	r1, [sp, #0x5c]
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	bne	.L08038A66
	b	.L08038B74
.L08038A66:
	str	r0, [sp, #0x78]
	ldr	r0, [sp, #0x34]
	ldr	r1, [sp, #0x38]
	str	r0, [sp, #0x54]
	str	r1, [sp, #0x58]
	movs	r2, #0
	str	r2, [sp, #0x7c]
	ldr	r0, [sp, #0x78]
	adds	r0, #0x14
	str	r0, [sp, #0x80]
	ldr	r1, [pc, #0x80]
	str	r1, [sp, #0x84]
	ldr	r5, [sp, #0x78]
	adds	r5, #4
.L08038A82:
	ldr	r2, [sp, #0x78]
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r0, r2, r1
	ldr	r2, [sp, #0x7c]
	adds	r0, r0, r2
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08038B5C
	ldr	r1, [sp, #0x84]
	ldrh	r0, [r1]
	ldr	r2, [sp, #0x60]
	subs	r2, r0, r2
	mov	sb, r2
	ldrh	r0, [r1, #2]
	ldr	r1, [sp, #0x64]
	subs	r4, r0, r1
	adds	r6, r5, #0
	movs	r2, #0x80
	lsls	r2, r2, #8
	mov	sl, r2
	add	r0, sp, #0x54
	mov	r8, r0
	ldr	r1, [r5, #0x28]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0x34]
	lsls	r2, r2, #2
	ldr	r0, [r5, #0x2c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x14
	mov	r1, r8
	ldr	r3, [r1, #4]
	ldr	r2, [r5]
	ldr	r1, [r5, #8]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08038B04
	ldrh	r0, [r5, #0xc]
	mov	r1, sl
	str	r1, [sp]
	adds	r1, r7, #0
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r2, [sp, #0x80]
	str	r2, [sp, #0x10]
	adds	r0, r3, #0
	mov	r1, sb
	adds	r2, r4, #0
	movs	r3, #0xff
	ldr	r4, [pc, #0xc]
	bl	func_080D30D4
	b	.L08038B06
	.word	0x0EBE0000
	.word	0x04DC080F
	.byte	0x00
	.byte	0x03
.L08038B04:
	movs	r0, #0
.L08038B06:
	cmp	r0, #0
	beq	.L08038B5C
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	sb, r0
	cmp	r1, #0
	beq	.L08038B5C
	mov	r0, r8
	ldr	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08038B3C
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08038B56
.L08038B3C:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08038B56
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08038B56:
	movs	r0, #0
	mov	r1, sb
	strb	r0, [r1]
.L08038B5C:
	ldr	r2, [sp, #0x80]
	adds	r2, #0x40
	str	r2, [sp, #0x80]
	ldr	r0, [sp, #0x84]
	adds	r0, #4
	str	r0, [sp, #0x84]
	adds	r5, #0x40
	ldr	r1, [sp, #0x7c]
	adds	r1, #1
	str	r1, [sp, #0x7c]
	cmp	r1, #4
	bls	.L08038A82
.L08038B74:
	add	sp, #0x8c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08038804, .-func_08038804

@ ------------------------------------------------------------
@ func_08038B84  @ ROM 0x038B84  (156 bytes, 71 ins)  [Stan: func_08038DF0 @ 08038DF0]
@   refs: 0x080E546C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038B84
	.type func_08038B84, %function
func_08038B84:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	mov	r8, r0
	movs	r0, #0x54
	bl	func_080005D4
	adds	r7, r0, #0
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r4, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x70]
	adds	r0, r4, #0
	bl	func_080D30C8
	adds	r5, r0, #0
	adds	r0, r7, #0
	adds	r1, r4, #0
	movs	r2, #6
	movs	r3, #0x1b
	bl	func_080A4178
	ldr	r0, [pc, #0x68]
	str	r0, [r7, #0x24]
	adds	r6, r7, #0
	adds	r6, #0x28
	ldr	r4, [r5]
	mov	r0, sp
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [sp]
	ldrh	r2, [r0]
	adds	r0, r6, #0
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	adds	r1, r7, #0
	adds	r1, #0x48
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #0x90
	lsls	r0, r0, #0x11
	str	r0, [r7, #0x4c]
	adds	r0, r7, #0
	adds	r0, #0x50
	strb	r2, [r0]
	adds	r0, #1
	strb	r2, [r0]
	mov	r5, r8
	adds	r5, #0xc
	adds	r6, r7, #0
	mov	r0, r8
	ldr	r4, [r0, #0xc]
	cmp	r6, r4
	beq	.L08038C12
	cmp	r4, #0
	beq	.L08038C12
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r4, #0
	bl	func_08000608
.L08038C12:
	str	r6, [r5]
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E546C
	.size func_08038B84, .-func_08038B84

@ ------------------------------------------------------------
@ func_08038C24  @ ROM 0x038C24  (16 bytes, 8 ins)  [Stan: func_08038E90 @ 08038E90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038C24
	.type func_08038C24, %function
func_08038C24:
	ldr	r0, [r0, #0xc]
	movs	r1, #0x90
	lsls	r1, r1, #0x11
	str	r1, [r0, #0x4c]
	adds	r0, #0x50
	movs	r1, #1
	strb	r1, [r0]
	bx	lr
	.size func_08038C24, .-func_08038C24

@ ------------------------------------------------------------
@ func_08038C34  @ ROM 0x038C34  (22 bytes, 11 ins)  [Stan: func_08038EA0 @ 08038EA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038C34
	.type func_08038C34, %function
func_08038C34:
	push	{lr}
	ldr	r0, [r0, #0xc]
	movs	r1, #0
	adds	r0, #0x50
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L08038C44
	movs	r1, #1
.L08038C44:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_08038C34, .-func_08038C34

@ ------------------------------------------------------------
@ func_08038C4C  @ ROM 0x038C4C  (40 bytes, 18 ins)  [Stan: func_08038EB8 @ 08038EB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038C4C
	.type func_08038C4C, %function
func_08038C4C:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r5, #0xc
	movs	r6, #0
	ldr	r4, [r0, #0xc]
	cmp	r6, r4
	beq	.L08038C6C
	cmp	r4, #0
	beq	.L08038C6C
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r4, #0
	bl	func_08000608
.L08038C6C:
	str	r6, [r5]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_08038C4C, .-func_08038C4C

@ ------------------------------------------------------------
@ func_08038C74  @ ROM 0x038C74  (52 bytes, 25 ins)  [Stan: func_08038EE0 @ 08038EE0]
@   refs: 0x08038CAC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038C74
	.type func_08038C74, %function
func_08038C74:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x4c
	mov	sb, r0
	movs	r0, #0xa6
	lsls	r0, r0, #1
	bl	func_080005D4
	mov	r2, sb
	ldr	r1, [r2]
	adds	r5, r0, #0
	ldr	r6, [r1]
	movs	r0, #0
	str	r0, [r5]
	mov	sl, r0
	add	r3, sp, #8
	mov	r8, r3
	mov	r7, sl
	lsls	r0, r7, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08038CAC
	.word	0x08038CC0
	.word	0x08038CE0
	.word	0x08038CE0
	.word	0x08038D70
	.word	0x08038D70
	.word	0x6F816830
	.word	0xF09A1C30
	.word	0x1C01F9FF
	.word	0x90002004
	.word	0x9001201C
	.word	0x46422000
	.word	0xA8037010
	.word	0xE00E2202
	.word	0x6F816830
	.word	0xF09A1C30
	.word	0x1C01F9EF
	.word	0x90002004
	.word	0x9001201C
	.word	0x46422000
	.word	0xA8037010
	.word	0x1C332201
	.word	0xFB9AF06B
	.word	0x28046828
	.word	0x0180D82A
	.word	0x182C3004
	.word	0xD0222C00
	.word	0xA9031C20
	.word	0xF96CF0A3
	.word	0x62604813
	.word	0x31281C21
	.word	0xC88CA80D
	.word	0xC888C18C
	.word	0xA812C188
	.word	0x1C207801
	.word	0x7001303C
	.word	0x30494668
	.word	0x1C217800
	.word	0x7008313D
	.word	0x304A4668
	.word	0x31017800
	.word	0x46687008
	.word	0x7801304B
	.word	0x303F1C20
	.word	0x68287001
	.word	0x60283001
	.word	0x2102A803
	.word	0xFA42F06B
	.word	0x0000E046
	.word	0x080E5C5C
	.word	0x6F816830
	.word	0xF09A1C30
	.word	0x1C01F9A7
	.word	0x90002004
	.word	0x9001201C
	.word	0x46422000
	.word	0xA8037010
	.word	0x1C332200
	.word	0xFB52F06B
	.word	0x28046828
	.word	0x0180D82A
	.word	0x182C3004
	.word	0xD0222C00
	.word	0xA9031C20
	.word	0xF924F0A3
	.word	0x6260482C
	.word	0x31281C21
	.word	0xC88CA80D
	.word	0xC888C18C
	.word	0xA812C188
	.word	0x1C207801
	.word	0x7001303C
	.word	0x30494668
	.word	0x1C217800
	.word	0x7008313D
	.word	0x304A4668
	.word	0x31017800
	.word	0x46687008
	.word	0x7801304B
	.word	0x303F1C20
	.word	0x68287001
	.word	0x60283001
	.word	0x2102A803
	.word	0xF9FAF06B
	.word	0x004921A2
	.word	0x44501868
	.word	0x70012100
	.word	0x44922201
	.word	0x2B044653
	.word	0xE745D800
	.word	0x444F2710
	.word	0x1C2F46B8
	.word	0x69064648
	.word	0xD01442B7
	.word	0xD0122E00
	.word	0x01806830
	.word	0x18353004
	.word	0x42AC1D34
	.word	0x6A60D008
	.word	0x1C206882
	.word	0xF09A2102
	.word	0x3440F947
	.word	0xD1F642AC
	.word	0xF7C71C30
	.word	0x4641FBDF
	.word	0xB013600F
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x080E5C5C
	.size func_08038C74, .-func_08038C74

@ ------------------------------------------------------------
@ func_08038E64  @ ROM 0x038E64  (12 bytes, 6 ins)  [Stan: func_080390D0 @ 080390D0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038E64
	.type func_08038E64, %function
func_08038E64:
	ldr	r1, [r0, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	bx	lr
	movs	r0, r0
	.size func_08038E64, .-func_08038E64

@ ------------------------------------------------------------
@ func_08038E70  @ ROM 0x038E70  (34 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038E70
	.type func_08038E70, %function
func_08038E70:
	push	{r4, lr}
	adds	r4, r0, #0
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
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x78003026
	.word	0x00004770
	.word	0x80031FCB
	.word	0x80431F13
	.word	0x80813107
	.word	0x80C23205
	.word	0x00004770
	.size func_08038E70, .-func_08038E70

@ ------------------------------------------------------------
@ func_08038EB0  @ ROM 0x038EB0  (22 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038EB0
	.type func_08038EB0, %function
func_08038EB0:
	push	{lr}
	ldr	r0, [r0, #0x18]
	bl	func_0800FFB0
	movs	r1, #0
	cmp	r0, #0x1e
	bne	.L08038EC0
	movs	r1, #1
.L08038EC0:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_08038EB0, .-func_08038EB0

@ ------------------------------------------------------------
@ func_08038EC8  @ ROM 0x038EC8  (138 bytes, 67 ins)  [Stan: func_08039134 @ 08039134]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038EC8
	.type func_08038EC8, %function
func_08038EC8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	str	r1, [sp]
	mov	sl, r2
	mov	sb, r3
	movs	r7, #0x64
	movs	r0, #0
	mov	r8, r0
	movs	r5, #0x2e
.L08038EE4:
	ldr	r0, [r6]
	ldr	r2, [r0, #0x40]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08038F3A
	ldrh	r0, [r4, #4]
	ldr	r1, [sp]
	cmp	r0, r1
	bne	.L08038F3A
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x60]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08038F3A
	movs	r2, #0xa
	ldrsh	r1, [r4, r2]
	mov	r0, sl
	subs	r1, r1, r0
	movs	r2, #0xe
	ldrsh	r0, [r4, r2]
	mov	r2, sb
	subs	r0, r0, r2
	adds	r2, r1, #0
	muls	r2, r1, r2
	adds	r1, r2, #0
	adds	r2, r0, #0
	muls	r2, r0, r2
	adds	r0, r2, #0
	adds	r0, r1, r0
	adds	r1, r0, #0
	cmp	r7, #0x64
	beq	.L08038F36
	cmp	r8, r0
	ble	.L08038F3A
.L08038F36:
	adds	r7, r5, #0
	mov	r8, r1
.L08038F3A:
	adds	r5, #1
	cmp	r5, #0x45
	ble	.L08038EE4
	adds	r0, r7, #0
	add	sp, #4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08038EC8, .-func_08038EC8

@ ------------------------------------------------------------
@ func_08038F54  @ ROM 0x038F54  (58 bytes, 24 ins)  [Stan: func_080391C0 @ 080391C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038F54
	.type func_08038F54, %function
func_08038F54:
	push	{lr}
	adds	r2, r0, #0
	cmp	r1, #0x38
	bgt	.L08038F68
	ldr	r0, [pc, #0x20]
	cmp	r2, r0
	ble	.L08038F68
	adds	r0, #0x21
	cmp	r2, r0
	ble	.L08038F7A
.L08038F68:
	ldr	r0, [pc, #0x18]
	cmp	r1, r0
	ble	.L08038F88
	cmp	r2, #0xf7
	ble	.L08038F88
	movs	r0, #0x8c
	lsls	r0, r0, #1
	cmp	r2, r0
	bgt	.L08038F88
.L08038F7A:
	movs	r0, #1
	b	.L08038F8A
	.word	0x01430000
	.word	0x027F0000
	.byte	0x00
	.byte	0x00
.L08038F88:
	movs	r0, #0
.L08038F8A:
	pop	{r1}
	bx	r1
	.word	0x00004770
	.word	0x47702000
	.size func_08038F54, .-func_08038F54

@ ------------------------------------------------------------
@ func_08038F98  @ ROM 0x038F98  (264 bytes, 125 ins)  [Stan: func_08039204 @ 08039204]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08038F98
	.type func_08038F98, %function
func_08038F98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r5, r1, #0
	str	r2, [sp, #0x10]
	ldr	r0, [r5, #0x34]
	mov	r8, r0
	mov	r1, r8
	adds	r1, #0x10
	str	r1, [sp, #0x14]
	mov	r2, r8
	ldrh	r4, [r2, #0x10]
	cmp	r4, #0
	beq	.L08038FBC
	subs	r4, #1
.L08038FBC:
	ldrh	r3, [r5, #4]
	mov	ip, r3
	movs	r1, #0xa
	ldrsh	r0, [r5, r1]
	mov	sb, r0
	movs	r2, #0xe
	ldrsh	r7, [r5, r2]
	movs	r0, #0xb0
	lsls	r0, r0, #1
	cmp	r7, r0
	ble	.L08038FDE
	add	r3, sp, #8
	movs	r1, #0x84
	lsls	r1, r1, #1
	movs	r2, #0xb4
	lsls	r2, r2, #2
	b	.L08038FE8
.L08038FDE:
	add	r3, sp, #8
	movs	r1, #0xaa
	lsls	r1, r1, #1
	movs	r2, #0x10
	rsbs	r2, r2, #0
.L08038FE8:
	adds	r0, r3, #0
	strh	r1, [r0]
	strh	r2, [r3, #2]
	add	r1, sp, #8
	adds	r0, r1, #0
	movs	r2, #0
	ldrsh	r3, [r0, r2]
	mov	sl, r3
	movs	r3, #2
	ldrsh	r6, [r1, r3]
	mov	r0, ip
	cmp	r0, #2
	bne	.L0803907E
	mov	r1, sl
	mov	r2, sb
	subs	r0, r1, r2
	cmp	r0, #0
	bge	.L0803900E
	rsbs	r0, r0, #0
.L0803900E:
	cmp	r0, #0xf
	bgt	.L0803901E
	subs	r0, r6, r7
	cmp	r0, #0
	bge	.L0803901A
	rsbs	r0, r0, #0
.L0803901A:
	cmp	r0, #0xf
	ble	.L0803907E
.L0803901E:
	cmp	r4, #0
	bne	.L08039078
	mov	r0, sb
	adds	r1, r7, #0
	bl	func_08038F54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803904A
	movs	r1, #0
	cmp	r7, r6
	blt	.L08039038
	movs	r1, #1
.L08039038:
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L08039070
	adds	r0, r5, #0
	bl	func_08031F2C
	b	.L08039070
.L0803904A:
	adds	r4, r5, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	ldr	r3, [sp, #0x10]
	str	r3, [sp]
	str	r0, [sp, #4]
	mov	r0, sb
	adds	r1, r7, #0
	mov	r2, sl
	adds	r3, r6, #0
	bl	func_080AB678
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L08039070
	adds	r0, r5, #0
	bl	func_08031F2C
.L08039070:
	movs	r0, #0x1e
	bl	func_080AB1C0
	adds	r4, r0, #1
.L08039078:
	ldr	r0, [sp, #0x14]
	strh	r4, [r0]
	b	.L08039090
.L0803907E:
	adds	r0, r5, #0
	movs	r1, #0x8d
	lsls	r1, r1, #2
	bl	func_0801FCCC
	add	r1, sp, #0xc
	mov	r0, r8
	bl	func_0809BAD0
.L08039090:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x47702001
	.size func_08038F98, .-func_08038F98

@ ------------------------------------------------------------
@ func_080390A4  @ ROM 0x0390A4  (584 bytes, 255 ins)  [Stan: func_08039310 @ 08039310]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080390A4
	.type func_080390A4, %function
func_080390A4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	adds	r5, r1, #0
	str	r2, [sp, #0x1c]
	ldr	r0, [r5, #0x34]
	str	r0, [sp, #0x20]
	adds	r0, #0x10
	mov	r8, r0
	ldr	r3, [r5]
	ldrb	r1, [r0, #6]
	str	r1, [sp, #0x24]
	ldr	r2, [sp, #0x20]
	ldrh	r6, [r2, #0x10]
	cmp	r6, #0
	beq	.L080390D8
	subs	r6, #1
	cmp	r6, #0
	bne	.L080390D8
	cmp	r1, #0
	beq	.L080390D8
	subs	r1, #1
	str	r1, [sp, #0x24]
.L080390D8:
	ldr	r0, [r3]
	mov	r2, r8
	ldrb	r1, [r2, #7]
	ldr	r2, [r0, #0x40]
	adds	r0, r3, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	bne	.L080390EE
	b	.L0803921C
.L080390EE:
	ldrh	r0, [r4, #4]
	ldrh	r3, [r5, #4]
	cmp	r0, r3
	beq	.L080390F8
	b	.L0803921C
.L080390F8:
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x60]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803910A
	b	.L0803921C
.L0803910A:
	movs	r0, #0xa
	ldrsh	r2, [r5, r0]
	movs	r1, #0xe
	ldrsh	r7, [r5, r1]
	movs	r0, #0xa
	ldrsh	r3, [r4, r0]
	mov	sl, r3
	movs	r3, #0xe
	ldrsh	r1, [r4, r3]
	mov	sb, r1
	ldr	r0, [sp, #0x24]
	cmp	r0, #0
	beq	.L080391D8
	mov	r1, sl
	subs	r0, r1, r2
	cmp	r0, #0
	bge	.L0803912E
	rsbs	r0, r0, #0
.L0803912E:
	cmp	r0, #0xf
	bgt	.L08039140
	mov	r3, sb
	subs	r0, r3, r7
	cmp	r0, #0
	bge	.L0803913C
	rsbs	r0, r0, #0
.L0803913C:
	cmp	r0, #0xf
	ble	.L080391D8
.L08039140:
	cmp	r6, #0
	beq	.L08039168
	mov	r1, r8
	movs	r3, #2
	ldrsh	r0, [r1, r3]
	subs	r0, r0, r2
	cmp	r0, #0
	bge	.L08039152
	rsbs	r0, r0, #0
.L08039152:
	cmp	r0, #0xf
	bgt	.L080391CC
	mov	r1, r8
	movs	r3, #4
	ldrsh	r0, [r1, r3]
	subs	r0, r0, r7
	cmp	r0, #0
	bge	.L08039164
	rsbs	r0, r0, #0
.L08039164:
	cmp	r0, #0xf
	bgt	.L080391CC
.L08039168:
	adds	r0, r2, #0
	adds	r1, r7, #0
	str	r2, [sp, #0x28]
	bl	func_08038F54
	lsls	r0, r0, #0x18
	ldr	r2, [sp, #0x28]
	cmp	r0, #0
	beq	.L08039194
	movs	r1, #0
	cmp	r7, sb
	blt	.L08039182
	movs	r1, #1
.L08039182:
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	cmp	r0, r1
	beq	.L080391BA
	adds	r0, r5, #0
	bl	func_08031F2C
	b	.L080391BA
.L08039194:
	adds	r4, r5, #0
	adds	r4, #0x20
	ldrb	r0, [r4]
	ldr	r6, [sp, #0x1c]
	str	r6, [sp]
	str	r0, [sp, #4]
	adds	r0, r2, #0
	adds	r1, r7, #0
	mov	r2, sl
	mov	r3, sb
	bl	func_080AB678
	adds	r1, r0, #0
	ldrb	r0, [r4]
	cmp	r0, r1
	beq	.L080391BA
	adds	r0, r5, #0
	bl	func_08031F2C
.L080391BA:
	movs	r0, #0x1e
	bl	func_080AB1C0
	adds	r6, r0, #1
	mov	r1, sl
	mov	r0, r8
	strh	r1, [r0, #2]
	mov	r2, sb
	strh	r2, [r0, #4]
.L080391CC:
	add	r3, sp, #0x24
	ldrb	r0, [r3]
	mov	r3, r8
	strb	r0, [r3, #6]
	strh	r6, [r3]
	b	.L080392DC
.L080391D8:
	ldr	r1, [pc, #0x34]
	ldr	r0, [sp, #8]
	ands	r0, r1
	movs	r1, #0x24
	orrs	r0, r1
	ldr	r1, [pc, #0x30]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #9
	orrs	r0, r1
	str	r0, [sp, #8]
	mov	r6, r8
	ldrb	r1, [r6, #7]
	lsls	r1, r1, #0x18
	ldr	r2, [pc, #0x20]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #8]
	ldr	r0, [sp, #0x20]
	add	r1, sp, #8
	bl	func_0809BAF4
	adds	r0, r5, #0
	movs	r1, #0xab
	bl	func_0801FE58
	b	.L080392DC
	.word	0x00000000
	.word	0xFFFFFFFF
	.word	0xFFFFFF00
	.byte	0xFF
	.byte	0x00
.L0803921C:
	ldr	r4, [r5, #0x34]
	movs	r6, #0x64
	adds	r0, r4, #0
	bl	func_0809BA98
	cmp	r0, #0
	beq	.L0803923E
	ldr	r0, [r5]
	ldrh	r1, [r5, #4]
	movs	r3, #0xa
	ldrsh	r2, [r5, r3]
	movs	r6, #0xe
	ldrsh	r3, [r5, r6]
	bl	func_08038EC8
	adds	r6, r0, #0
	b	.L08039246
.L0803923E:
	adds	r0, r5, #0
	movs	r1, #0xaa
	bl	func_0801FE58
.L08039246:
	cmp	r6, #0x64
	beq	.L080392C8
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, #0x45
	bhi	.L08039290
	ldr	r1, [pc, #0x2c]
	ldr	r0, [sp, #0xc]
	ands	r0, r1
	str	r0, [sp, #0xc]
	movs	r0, #8
	bl	func_080AB1C0
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r3, [pc, #0x1c]
	add	r1, sp, #0xc
	ldr	r2, [r1, #4]
	ands	r2, r3
	orrs	r2, r0
	lsls	r3, r6, #0x18
	ldr	r0, [pc, #0x14]
	ands	r2, r0
	orrs	r2, r3
	str	r2, [r1, #4]
	adds	r0, r4, #0
	bl	func_0809BAE4
	b	.L080392DC
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L08039290:
	movs	r0, #0x3c
	bl	func_080AB1C0
	adds	r0, #0x78
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #0x14]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	lsls	r2, r6, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0x14]
	add	r1, sp, #0x14
	adds	r0, r4, #0
	bl	func_0809BAF4
	b	.L080392DC
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L080392C8:
	ldr	r1, [pc, #0x20]
	ldr	r0, [sp, #0x18]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	str	r0, [sp, #0x18]
	add	r1, sp, #0x18
	adds	r0, r4, #0
	bl	func_0809BAD8
.L080392DC:
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.size func_080390A4, .-func_080390A4

@ ------------------------------------------------------------
@ func_080392F0  @ ROM 0x0392F0  (408 bytes, 173 ins)  [Stan: func_0803955C @ 0803955C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080392F0
	.type func_080392F0, %function
func_080392F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
	adds	r5, r1, #0
	ldr	r0, [r5, #0x34]
	mov	r8, r0
	mov	r6, r8
	adds	r6, #0x10
	mov	r1, r8
	ldrh	r4, [r1, #0x10]
	cmp	r4, #0
	beq	.L08039316
	subs	r4, #1
	cmp	r4, #0
	beq	.L08039316
	b	.L08039476
.L08039316:
	ldrb	r0, [r6, #2]
	cmp	r0, #0
	bne	.L0803931E
	b	.L08039468
.L0803931E:
	ldr	r4, [r5]
	ldrh	r7, [r5, #4]
	movs	r3, #0xa
	ldrsh	r2, [r5, r3]
	mov	sb, r2
	movs	r1, #0xe
	ldrsh	r0, [r5, r1]
	mov	sl, r0
	adds	r0, r4, #0
	adds	r1, r7, #0
	mov	r3, sl
	bl	func_08038EC8
	adds	r1, r0, #0
	cmp	r1, #0x64
	bne	.L08039340
	ldrb	r1, [r6, #3]
.L08039340:
	ldr	r0, [r4]
	ldr	r2, [r0, #0x40]
	adds	r0, r4, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	cmp	r4, #0
	beq	.L08039396
	ldrh	r0, [r4, #4]
	cmp	r0, r7
	bne	.L08039396
	ldr	r0, [r4, #0x14]
	ldr	r1, [r0, #0x60]
	adds	r0, r4, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08039396
	movs	r2, #0xa
	ldrsh	r0, [r4, r2]
	movs	r3, #0xe
	ldrsh	r1, [r4, r3]
	mov	r6, sb
	subs	r0, r0, r6
	cmp	r0, #0
	bge	.L08039378
	rsbs	r0, r0, #0
.L08039378:
	cmp	r0, #0xf
	bgt	.L08039396
	mov	r0, sl
	subs	r3, r1, r0
	cmp	r3, #0
	bge	.L08039386
	rsbs	r3, r3, #0
.L08039386:
	cmp	r3, #0xf
	bgt	.L08039396
	ldr	r0, [r4, #0x14]
	adds	r0, #0x80
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	func_080D30C8
.L08039396:
	mov	r0, r8
	movs	r1, #4
	bl	func_0809BAA0
	ldr	r4, [r5, #0x34]
	movs	r6, #0x64
	adds	r0, r4, #0
	bl	func_0809BA98
	cmp	r0, #0
	beq	.L080393C0
	ldr	r0, [r5]
	ldrh	r1, [r5, #4]
	movs	r3, #0xa
	ldrsh	r2, [r5, r3]
	movs	r6, #0xe
	ldrsh	r3, [r5, r6]
	bl	func_08038EC8
	adds	r6, r0, #0
	b	.L080393C8
.L080393C0:
	adds	r0, r5, #0
	movs	r1, #0xaa
	bl	func_0801FE58
.L080393C8:
	cmp	r6, #0x64
	beq	.L0803944C
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, #0x45
	bhi	.L08039414
	ldr	r1, [pc, #0x30]
	ldr	r0, [sp]
	ands	r0, r1
	str	r0, [sp]
	movs	r0, #8
	bl	func_080AB1C0
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r2, [pc, #0x20]
	ldr	r1, [sp, #4]
	ands	r1, r2
	orrs	r1, r0
	lsls	r2, r6, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #4]
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809BAE4
	b	.L08039478
	.word	0x00000000
	.word	0xFFFFFFFF
	.word	0xFFFFFF00
	.byte	0xFF
	.byte	0x00
.L08039414:
	movs	r0, #0x3c
	bl	func_080AB1C0
	adds	r0, #0x78
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #8]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	lsls	r2, r6, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #8]
	add	r1, sp, #8
	adds	r0, r4, #0
	bl	func_0809BAF4
	b	.L08039478
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L0803944C:
	ldr	r1, [pc, #0x14]
	ldr	r0, [sp, #0xc]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	str	r0, [sp, #0xc]
	add	r1, sp, #0xc
	adds	r0, r4, #0
	bl	func_0809BAD8
	b	.L08039478
	.word	0x00000000
	.byte	0xFF
	.byte	0xFF
.L08039468:
	movs	r4, #0x24
	movs	r0, #1
	strb	r0, [r6, #2]
	adds	r0, r5, #0
	movs	r1, #0xab
	bl	func_0801FE58
.L08039476:
	strh	r4, [r6]
.L08039478:
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080392F0, .-func_080392F0

@ ------------------------------------------------------------
@ func_08039488  @ ROM 0x039488  (20 bytes, 10 ins)  [Stan: func_080396F4 @ 080396F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039488
	.type func_08039488, %function
func_08039488:
	push	{lr}
	ldr	r0, [r1, #0x34]
	ldrb	r0, [r0, #0x12]
	movs	r1, #0
	cmp	r0, #0
	beq	.L08039496
	movs	r1, #3
.L08039496:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_08039488, .-func_08039488

@ ------------------------------------------------------------
@ func_0803949C  @ ROM 0x03949C  (404 bytes, 176 ins)  [Stan: func_08039708 @ 08039708]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803949C
	.type func_0803949C, %function
func_0803949C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r6, r1, #0
	mov	sl, r2
	ldr	r0, [r6, #0x34]
	movs	r1, #0x10
	adds	r1, r1, r0
	mov	sb, r1
	ldr	r3, [r6]
	ldrh	r2, [r0, #0x10]
	mov	r8, r2
	cmp	r2, #0
	beq	.L080394C4
	movs	r4, #1
	rsbs	r4, r4, #0
	add	r8, r4
.L080394C4:
	ldr	r1, [r0, #0x10]
	lsls	r0, r1, #9
	lsrs	r7, r0, #0x19
	cmp	r7, #0
	beq	.L080394D0
	subs	r7, #1
.L080394D0:
	mov	r5, sb
	ldrb	r4, [r5, #3]
	cmp	r4, #0
	beq	.L080394DA
	subs	r4, #1
.L080394DA:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0803955A
	ldr	r2, [r3]
	lsls	r0, r1, #8
	movs	r1, #0
	cmp	r0, #0
	bge	.L080394EC
	movs	r1, #0x2b
.L080394EC:
	ldr	r2, [r2, #0x40]
	adds	r0, r3, #0
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L0803955A
	ldrh	r0, [r3, #4]
	ldrh	r1, [r6, #4]
	cmp	r0, r1
	bne	.L0803955A
	cmp	r4, #0
	bne	.L08039540
	movs	r2, #0xa
	ldrsh	r0, [r6, r2]
	movs	r4, #0xe
	ldrsh	r1, [r6, r4]
	movs	r5, #0xa
	ldrsh	r2, [r3, r5]
	movs	r4, #0xe
	ldrsh	r3, [r3, r4]
	adds	r5, r6, #0
	adds	r5, #0x20
	ldrb	r4, [r5]
	mov	ip, r4
	mov	r4, sl
	str	r4, [sp]
	mov	r4, ip
	str	r4, [sp, #4]
	bl	func_080AB890
	adds	r1, r0, #0
	ldrb	r0, [r5]
	cmp	r0, r1
	beq	.L08039538
	adds	r0, r6, #0
	bl	func_08031F2C
.L08039538:
	movs	r0, #0x1e
	bl	func_080AB1C0
	adds	r4, r0, #1
.L08039540:
	mov	r0, r8
	mov	r5, sb
	strh	r0, [r5]
	movs	r0, #0x7f
	ands	r7, r0
	ldrb	r1, [r5, #2]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r7
	strb	r0, [r5, #2]
	strb	r4, [r5, #3]
	b	.L08039620
.L0803955A:
	adds	r0, r6, #0
	bl	func_0803215C
	ldr	r4, [r6, #0x34]
	movs	r5, #0x64
	adds	r0, r4, #0
	bl	func_0809BA98
	cmp	r0, #0
	beq	.L08039582
	ldr	r0, [r6]
	ldrh	r1, [r6, #4]
	movs	r3, #0xa
	ldrsh	r2, [r6, r3]
	movs	r5, #0xe
	ldrsh	r3, [r6, r5]
	bl	func_08038EC8
	adds	r5, r0, #0
	b	.L0803958A
.L08039582:
	adds	r0, r6, #0
	movs	r1, #0xaa
	bl	func_0801FE58
.L0803958A:
	cmp	r5, #0x64
	beq	.L0803960C
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, #0x45
	bhi	.L080395D4
	ldr	r1, [pc, #0x2c]
	ldr	r0, [sp, #8]
	ands	r0, r1
	str	r0, [sp, #8]
	movs	r0, #8
	bl	func_080AB1C0
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #0xc]
	ands	r1, r2
	orrs	r1, r0
	lsls	r2, r5, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0xc]
	adds	r0, r4, #0
	add	r1, sp, #8
	bl	func_0809BAE4
	b	.L08039620
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L080395D4:
	movs	r0, #0x3c
	bl	func_080AB1C0
	adds	r0, #0x78
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [sp, #0x10]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	lsls	r2, r5, #0x18
	ldr	r0, [pc, #0x18]
	ands	r1, r0
	orrs	r1, r2
	str	r1, [sp, #0x10]
	add	r1, sp, #0x10
	adds	r0, r4, #0
	bl	func_0809BAF4
	b	.L08039620
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L0803960C:
	ldr	r1, [pc, #0x20]
	ldr	r0, [sp, #0x14]
	ands	r0, r1
	movs	r1, #0xb4
	orrs	r0, r1
	str	r0, [sp, #0x14]
	add	r1, sp, #0x14
	adds	r0, r4, #0
	bl	func_0809BAD8
.L08039620:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0x47702002
	.size func_0803949C, .-func_0803949C

@ ------------------------------------------------------------
@ func_08039638  @ ROM 0x039638  (256 bytes, 111 ins)  [Stan: func_080398A4 @ 080398A4]
@   refs: 0x080E68CC, 0x080E68DC, 0x080E68EC, 0x080E68FC, 0x080E690C, 0x080E691C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039638
	.type func_08039638, %function
func_08039638:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_0809AB4C
	ldr	r3, [pc, #0xec]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, sp
	bl	func_0801FDCC
	ldr	r0, [pc, #0xe4]
	str	r0, [r6, #0x14]
	str	r5, [r6, #0x34]
	adds	r1, r6, #0
	adds	r1, #0x38
	movs	r0, #4
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L08039668:
	stm	r1!, {r3}
	subs	r0, #1
	cmp	r0, r2
	bne	.L08039668
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0xc4]
	str	r0, [r4]
	ldr	r0, [r6, #0x38]
	cmp	r4, r0
	beq	.L08039686
	bl	func_08000608
.L08039686:
	str	r4, [r6, #0x38]
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0xb0]
	str	r0, [r4]
	ldr	r0, [r6, #0x3c]
	cmp	r4, r0
	beq	.L0803969E
	bl	func_08000608
.L0803969E:
	str	r4, [r6, #0x3c]
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x9c]
	str	r0, [r4]
	ldr	r0, [r6, #0x40]
	cmp	r4, r0
	beq	.L080396B6
	bl	func_08000608
.L080396B6:
	str	r4, [r6, #0x40]
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x88]
	str	r0, [r4]
	ldr	r0, [r6, #0x44]
	cmp	r4, r0
	beq	.L080396CE
	bl	func_08000608
.L080396CE:
	str	r4, [r6, #0x44]
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	ldr	r0, [pc, #0x74]
	str	r0, [r4]
	ldr	r0, [r6, #0x48]
	cmp	r4, r0
	beq	.L080396E6
	bl	func_08000608
.L080396E6:
	str	r4, [r6, #0x48]
	ldr	r0, [r6, #0x34]
	ldr	r0, [r0, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r6
	ldr	r0, [r0, #0x38]
	ldr	r1, [r0]
	ldr	r2, [r1, #0xc]
	adds	r1, r6, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08039AF0
	adds	r1, r0, #0
	adds	r0, r6, #0
	bl	func_0801FE14
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_08039AE0
	adds	r1, r0, #0
	ldrh	r0, [r6, #0x22]
	cmp	r0, r1
	beq	.L08039724
	adds	r0, r6, #0
	bl	func_08031F44
.L08039724:
	str	r4, [r6, #0x4c]
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	str	r0, [r6, #0x50]
	adds	r0, r6, #0
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x000009C7
	.word	0x080E691C
	.word	0x080E690C
	.word	0x080E68FC
	.word	0x080E68EC
	.word	0x080E68DC
	.word	0x080E68CC
	.size func_08039638, .-func_08039638

@ ------------------------------------------------------------
@ func_08039754  @ ROM 0x039754  (104 bytes, 47 ins)  [Stan: func_080399C0 @ 080399C0]
@   refs: 0x080E5690, 0x080E691C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039754
	.type func_08039754, %function
func_08039754:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r7, r1, #0
	ldr	r0, [pc, #0x5c]
	str	r0, [r5, #0x14]
	ldr	r4, [r5, #0x34]
	mov	r0, sp
	adds	r1, r5, #0
	bl	func_08031F04
	adds	r0, r4, #0
	mov	r1, sp
	bl	func_0809AB5C
	adds	r0, r5, #0
	adds	r0, #0x38
	cmp	r0, #0
	beq	.L08039790
	adds	r4, r5, #0
	adds	r4, #0x4c
	cmp	r0, r4
	beq	.L08039790
	adds	r6, r0, #0
.L08039784:
	subs	r4, #4
	ldr	r0, [r4]
	bl	func_08000608
	cmp	r6, r4
	bne	.L08039784
.L08039790:
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x14]
	ldr	r1, [r5, #0x10]
	cmp	r1, #0
	beq	.L080397A6
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080397A6:
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080397B4
	adds	r0, r5, #0
	bl	func_08000608
.L080397B4:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E691C
	.word	0x080E5690
	.size func_08039754, .-func_08039754

@ ------------------------------------------------------------
@ func_080397C4  @ ROM 0x0397C4  (44 bytes, 20 ins)  [Stan: func_08039A30 @ 08039A30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080397C4
	.type func_080397C4, %function
func_080397C4:
	push	{r4, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	movs	r0, #0x8c
	bl	func_080005D4
	movs	r2, #0
	str	r2, [sp]
	movs	r1, #8
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	add	r1, sp, #0xc
	strb	r2, [r1]
	adds	r1, r4, #0
	movs	r2, #2
	movs	r3, #0x1b
	bl	func_08032250
	add	sp, #0x10
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size func_080397C4, .-func_080397C4

@ ------------------------------------------------------------
@ func_080397F4  @ ROM 0x0397F4  (748 bytes, 338 ins)  [Stan: func_08039A60 @ 08039A60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080397F4
	.type func_080397F4, %function
func_080397F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	adds	r7, r0, #0
	ldr	r0, [r7]
	mov	sl, r0
	ldrb	r0, [r1, #4]
	cmp	r0, #0
	bne	.L0803980E
	b	.L08039940
.L0803980E:
	ldrh	r0, [r7, #4]
	cmp	r0, #2
	bne	.L08039816
	b	.L08039940
.L08039816:
	mov	r1, sl
	ldr	r0, [r1]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r0, r2
	ldr	r1, [r0]
	mov	r0, sl
	bl	func_080D30C8
	adds	r2, r0, #0
	ldrh	r1, [r2, #0xa]
	ldr	r0, [pc, #0x24]
	ands	r0, r1
	cmp	r0, #0x14
	beq	.L08039836
	b	.L08039940
.L08039836:
	ldr	r0, [r2]
	cmp	r0, #0
	beq	.L0803983E
	b	.L08039940
.L0803983E:
	movs	r0, #2
	bl	func_080AB1C0
	cmp	r0, #0
	beq	.L08039858
	add	r0, sp, #0x44
	movs	r1, #0x84
	lsls	r1, r1, #1
	movs	r2, #0xb4
	lsls	r2, r2, #2
	b	.L08039862
	.word	0x000007FF
.L08039858:
	add	r0, sp, #0x44
	movs	r1, #0xaa
	lsls	r1, r1, #1
	movs	r2, #0x10
	rsbs	r2, r2, #0
.L08039862:
	strh	r1, [r0]
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x44]
	str	r0, [sp, #0x48]
	add	r4, sp, #0x48
	movs	r3, #0
	ldrsh	r2, [r4, r3]
	movs	r6, #2
	ldrsh	r3, [r4, r6]
	mov	r0, sl
	movs	r1, #2
	bl	func_08038EC8
	str	r0, [sp, #0x6c]
	cmp	r0, #0x64
	beq	.L08039940
	movs	r0, #0x64
	bl	func_080AB1C0
	cmp	r0, #0xe
	bhi	.L08039940
	movs	r0, #0
	ldrsh	r6, [r4, r0]
	movs	r2, #2
	ldrsh	r1, [r4, r2]
	mov	r8, r1
	mov	r3, sp
	movs	r2, #2
	ldrh	r1, [r3]
	ldr	r4, [pc, #0x20c]
	adds	r0, r4, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r3]
	lsls	r6, r6, #0x10
	lsrs	r1, r6, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r1, r0
	lsls	r1, r1, #2
	ldrb	r5, [r3, #1]
	movs	r2, #3
	adds	r0, r2, #0
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r3, #1]
	lsrs	r6, r6, #0x16
	ldrh	r1, [r3, #2]
	adds	r0, r4, #0
	ands	r0, r1
	orrs	r0, r6
	strh	r0, [r3, #2]
	mov	r1, r8
	lsls	r1, r1, #0x10
	mov	r8, r1
	lsrs	r0, r1, #0x10
	mov	r6, sb
	ands	r0, r6
	lsls	r0, r0, #2
	ldrb	r1, [r3, #3]
	ands	r2, r1
	orrs	r2, r0
	strb	r2, [r3, #3]
	mov	r0, r8
	lsrs	r0, r0, #0x16
	mov	r8, r0
	ldrh	r0, [r3, #4]
	ands	r4, r0
	mov	r1, r8
	orrs	r4, r1
	strh	r4, [r3, #4]
	add	r4, sp, #8
	movs	r5, #1
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r5, [r4, #6]
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08031EB0
	ldr	r1, [pc, #0x1a4]
	ldr	r0, [sp, #0x4c]
	ands	r0, r1
	str	r0, [sp, #0x4c]
	movs	r0, #8
	bl	func_080AB1C0
	adds	r0, #3
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #8
	ldr	r3, [pc, #0x194]
	add	r1, sp, #0x4c
	ldr	r2, [r1, #4]
	ands	r2, r3
	orrs	r2, r0
	ldr	r6, [sp, #0x6c]
	lsls	r3, r6, #0x18
	ldr	r0, [pc, #0x18c]
	ands	r2, r0
	orrs	r2, r3
	str	r2, [r1, #4]
	ldr	r0, [r7, #0x34]
	bl	func_0809BAE4
	adds	r0, r7, #0
	movs	r1, #0xab
	bl	func_0801FE58
.L08039940:
	ldrh	r5, [r7, #4]
	movs	r0, #0x8d
	lsls	r0, r0, #2
	cmp	r5, r0
	bne	.L0803994C
	b	.L08039A9A
.L0803994C:
	mov	r0, sl
	ldr	r1, [r0]
	mov	r0, sp
	ldr	r3, [r1, #0x34]
	mov	r1, sl
	adds	r2, r5, #0
	bl	func_080D30D0
	ldr	r1, [r7, #0x14]
	add	r0, sp, #0x54
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	func_080D30CC
	add	r4, sp, #0x10
	movs	r1, #0x20
	mov	r8, r1
	movs	r2, #0
	mov	sb, r2
	movs	r1, #0x21
	str	r1, [sp, #0x10]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	str	r1, [r4, #0xc]
	add	r1, sp, #0x24
	mov	r0, sp
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldr	r0, [sp, #0x54]
	ldr	r1, [sp, #0x58]
	str	r0, [sp, #0x30]
	str	r1, [sp, #0x34]
	mov	r3, r8
	str	r3, [r4, #0x28]
	mov	r6, sb
	str	r6, [r4, #0x2c]
	str	r6, [r4, #0x30]
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	adds	r3, r0, #0
	mov	r8, r4
	cmp	r3, #0
	beq	.L080399CC
	ldrh	r0, [r3, #4]
	cmp	r0, r5
	bne	.L080399CC
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x5c
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	mov	r0, r8
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080399CC:
	ldr	r0, [r7]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0x4a
	bl	func_080D30CC
	adds	r3, r0, #0
	cmp	r3, #0
	beq	.L080399FC
	ldrh	r0, [r3, #4]
	cmp	r0, r5
	bne	.L080399FC
	ldr	r1, [r3, #0x14]
	add	r4, sp, #0x64
	adds	r0, r4, #0
	ldr	r2, [r1, #0xc]
	adds	r1, r3, #0
	bl	func_080D30CC
	mov	r0, r8
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080AB4C8
.L080399FC:
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	ldr	r0, [r0, #0x38]
	ldr	r1, [r0]
	ldr	r3, [r1, #8]
	adds	r1, r7, #0
	mov	r2, r8
	bl	func_080D30D0
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	ldr	r0, [r0, #0x38]
	ldr	r1, [r0]
	ldr	r2, [r1, #0xc]
	adds	r1, r7, #0
	bl	func_080D30CC
	adds	r4, r0, #0
	adds	r0, r7, #0
	adds	r0, #0x20
	ldrb	r5, [r0]
	ldr	r1, [r7, #0x4c]
	adds	r6, r0, #0
	cmp	r4, r1
	bne	.L08039A3C
	ldr	r0, [r7, #0x50]
	cmp	r5, r0
	beq	.L08039A4C
.L08039A3C:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08039AF0
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_0801FE14
.L08039A4C:
	ldr	r0, [r7, #0x4c]
	cmp	r4, r0
	beq	.L08039A68
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_08039AE0
	adds	r1, r0, #0
	ldrh	r0, [r7, #0x22]
	cmp	r0, r1
	beq	.L08039A68
	adds	r0, r7, #0
	bl	func_08031F44
.L08039A68:
	str	r4, [r7, #0x4c]
	str	r5, [r7, #0x50]
	mov	r4, r8
	ldr	r0, [r7, #0x34]
	ldr	r0, [r0, #0xc]
	ldrb	r1, [r6]
	subs	r0, #1
	cmp	r0, #1
	bhi	.L08039A92
	cmp	r1, #1
	bhi	.L08039A92
	movs	r1, #0xa
	ldrsh	r0, [r7, r1]
	movs	r2, #0xe
	ldrsh	r1, [r7, r2]
	bl	func_08038F54
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08039A92
	movs	r4, #0
.L08039A92:
	adds	r0, r7, #0
	adds	r1, r4, #0
	bl	func_0801FF04
.L08039A9A:
	adds	r1, r7, #0
	adds	r1, #0x30
	movs	r0, #0
	strb	r0, [r1]
	ldrh	r0, [r7, #0x24]
	cmp	r0, #0
	beq	.L08039ABC
	subs	r0, #1
	b	.L08039ABE
	.word	0xFFFFFC00
	.word	0xFFFF0000
	.word	0xFF00FFFF
	.word	0x00FFFFFF
.L08039ABC:
	ldrh	r0, [r7, #0x26]
.L08039ABE:
	strh	r0, [r7, #0x24]
	ldr	r2, [r7, #0x10]
	cmp	r2, #0
	beq	.L08039AD0
	ldr	r0, [r2, #4]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L08039AD0:
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080397F4, .-func_080397F4

@ ------------------------------------------------------------
@ func_08039AE0  @ ROM 0x039AE0  (12 bytes, 6 ins)  [Stan: func_08039D4C @ 08039D4C]
@   refs: 0x080F0F0E
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039AE0
	.type func_08039AE0, %function
func_08039AE0:
	ldr	r0, [pc, #8]
	lsls	r1, r1, #1
	adds	r1, r1, r0
	ldrh	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x080F0F0E
	.size func_08039AE0, .-func_08039AE0

@ ------------------------------------------------------------
@ func_08039AF0  @ ROM 0x039AF0  (58 bytes, 11 ins)  [Stan: func_08039D5C @ 08039D5C]
@   refs: 0x08039B04
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039AF0
	.type func_08039AF0, %function
func_08039AF0:
	push	{lr}
	cmp	r1, #4
	bhi	.L08039B24
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08039B04
	.word	0x08039B24
	.word	0x08039B18
	.word	0x08039B1E
	.word	0x08039B24
	.word	0x08039B24
	.word	0x02002080
	.word	0x2080E003
	.word	0xE0000240
.L08039B24:
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_08039AF0, .-func_08039AF0

@ ------------------------------------------------------------
@ func_08039B2C  @ ROM 0x039B2C  (16 bytes, 8 ins)  [Stan: func_08039D98 @ 08039D98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039B2C
	.type func_08039B2C, %function
func_08039B2C:
	ldr	r0, [r0, #0x34]
	ldr	r1, [r0, #0xc]
	movs	r0, #4
	eors	r1, r0
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	bx	lr
	.size func_08039B2C, .-func_08039B2C

@ ------------------------------------------------------------
@ func_08039B3C  @ ROM 0x039B3C  (96 bytes, 43 ins)  [Stan: func_08039DA8 @ 08039DA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039B3C
	.type func_08039B3C, %function
func_08039B3C:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	ldr	r0, [r0, #0xc]
	cmp	r0, #1
	beq	.L08039B94
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x44]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x40]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	ldr	r0, [pc, #0x38]
	ands	r1, r0
	ldr	r0, [pc, #0x38]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	func_0809BB00
	ldr	r0, [r4, #0x34]
	movs	r1, #0xf
	bl	func_0809BAA0
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	func_08032118
	adds	r0, r4, #0
	movs	r1, #0xaa
	bl	func_0801FE58
.L08039B94:
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0xFF7FFFFF
	.word	0x00FFFFFF
	.size func_08039B3C, .-func_08039B3C

@ ------------------------------------------------------------
@ func_08039BAC  @ ROM 0x039BAC  (98 bytes, 44 ins)  [Stan: func_08039E18 @ 08039E18]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039BAC
	.type func_08039BAC, %function
func_08039BAC:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	ldr	r0, [r4, #0x34]
	ldr	r0, [r0, #0xc]
	cmp	r0, #1
	beq	.L08039C06
	movs	r0, #0x78
	bl	func_080AB1C0
	adds	r0, #0xf0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	ldr	r2, [pc, #0x48]
	ldr	r1, [sp]
	ands	r1, r2
	orrs	r1, r0
	ldr	r0, [pc, #0x44]
	ands	r1, r0
	movs	r0, #0xf0
	lsls	r0, r0, #0xe
	orrs	r1, r0
	movs	r0, #0x80
	lsls	r0, r0, #0x10
	orrs	r1, r0
	ldr	r0, [pc, #0x38]
	ands	r1, r0
	str	r1, [sp]
	ldr	r0, [r4, #0x34]
	mov	r1, sp
	bl	func_0809BB00
	ldr	r0, [r4, #0x34]
	movs	r1, #4
	bl	func_0809BAA0
	adds	r0, r4, #0
	movs	r1, #2
	movs	r2, #0
	bl	func_08032118
	adds	r0, r4, #0
	movs	r1, #0xaa
	bl	func_0801FE58
.L08039C06:
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0xFFFF0000
	.word	0xFF80FFFF
	.word	0x00FFFFFF
	.word	0x47702002
	.word	0x68C96B41
	.word	0x18090089
	.word	0x47706B88
	.size func_08039BAC, .-func_08039BAC

@ ------------------------------------------------------------
@ func_08039C2C  @ ROM 0x039C2C  (184 bytes, 78 ins)  [Stan: func_08039E98 @ 08039E98]
@   refs: 0x080E546C, 0x080E6AFC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039C2C
	.type func_08039C2C, %function
func_08039C2C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	mov	sb, r3
	ldr	r0, [pc, #0x84]
	str	r0, [r7, #0x4c]
	str	r6, [r7]
	movs	r4, #0
	strh	r5, [r7, #4]
	ldr	r0, [r6]
	ldr	r1, [r0, #0x68]
	adds	r0, r6, #0
	bl	func_080D30C8
	adds	r1, r0, #0
	adds	r0, r7, #0
	adds	r0, #8
	movs	r2, #3
	str	r2, [sp]
	movs	r2, #0x1b
	str	r2, [sp, #4]
	add	r2, sp, #8
	strb	r4, [r2]
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080A4438
	mov	r0, sb
	cmp	r0, #1
	bne	.L08039CD0
	movs	r0, #0x4c
	bl	func_080005D4
	adds	r5, r0, #0
	ldr	r0, [r6]
	ldr	r1, [r0, #0x68]
	adds	r0, r6, #0
	bl	func_080D30C8
	adds	r4, r0, #0
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #2
	movs	r3, #0xf
	bl	func_080A4178
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #0x24]
	movs	r1, #0x28
	adds	r1, r1, r5
	mov	r8, r1
	ldr	r6, [r4]
	add	r0, sp, #0xc
	ldr	r3, [r6, #0xc]
	adds	r1, r4, #0
	ldr	r2, [pc, #0x24]
	bl	func_080D30D0
	ldr	r0, [sp, #0xc]
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r6, #0x10]
	adds	r1, r4, #0
	bl	func_080D30D0
	adds	r0, r5, #0
	adds	r0, #0x48
	mov	r1, sb
	strb	r1, [r0]
	b	.L08039CD2
	.word	0x6AFC0000
	.word	0x546C080E
	.word	0x091A080E
	.byte	0x00
	.byte	0x00
.L08039CD0:
	movs	r5, #0
.L08039CD2:
	str	r5, [r7, #0x48]
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08039C2C, .-func_08039C2C

@ ------------------------------------------------------------
@ func_08039CE4  @ ROM 0x039CE4  (58 bytes, 26 ins)  [Stan: func_08039F50 @ 08039F50]
@   refs: 0x080E6AFC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039CE4
	.type func_08039CE4, %function
func_08039CE4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4, #0x4c]
	ldr	r1, [r4, #0x48]
	cmp	r1, #0
	beq	.L08039D00
	ldr	r0, [r1, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08039D00:
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L08039D18
	adds	r0, r4, #0
	bl	func_08000608
.L08039D18:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6AFC
	.size func_08039CE4, .-func_08039CE4

@ ------------------------------------------------------------
@ func_08039D24  @ ROM 0x039D24  (436 bytes, 203 ins)  [Stan: func_08039F90 @ 08039F90]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039D24
	.type func_08039D24, %function
func_08039D24:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	mov	sl, r0
	adds	r4, r1, #0
	mov	sb, r2
	mov	r8, r3
	ldr	r5, [sp, #0x68]
	ldr	r6, [sp, #0x6c]
	ldr	r7, [sp, #0x70]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x18]
	adds	r0, r4, #0
	bl	func_080D30C8
	subs	r5, r5, r0
	str	r5, [sp, #0x3c]
	ldr	r0, [r4]
	ldr	r1, [r0, #0x1c]
	adds	r0, r4, #0
	bl	func_080D30C8
	subs	r0, r6, r0
	str	r0, [sp, #0x40]
	movs	r0, #0x80
	lsls	r0, r0, #8
	subs	r0, r0, r6
	str	r0, [sp, #0x44]
	add	r0, sp, #0x34
	mov	r1, r8
	str	r1, [sp, #0x34]
	mov	r3, sb
	str	r3, [r0, #4]
	adds	r5, r7, #0
	mov	sb, r0
	cmp	r5, #0
	bge	.L08039D76
	rsbs	r7, r5, #0
.L08039D76:
	ldr	r4, [sp, #0x40]
	subs	r4, r4, r7
	mov	r8, r4
	mov	r6, sl
	adds	r6, #8
	movs	r0, #3
	ldr	r7, [sp, #0x74]
	ands	r0, r7
	lsls	r4, r0, #2
	orrs	r4, r0
	lsls	r1, r0, #4
	orrs	r4, r1
	lsls	r0, r0, #6
	orrs	r4, r0
	mov	r0, sl
	ldr	r1, [r0, #0x30]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0x3c]
	lsls	r2, r2, #2
	ldr	r0, [r0, #0x34]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x14
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r7, sp, #0x14
	mov	r1, sb
	ldr	r1, [r1, #4]
	mov	ip, r1
	mov	r3, sl
	ldr	r2, [r3, #8]
	ldr	r1, [r3, #0x10]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08039DE8
	ldrh	r0, [r6, #0xc]
	mov	r1, sl
	adds	r1, #0x18
	ldr	r3, [sp, #0x44]
	str	r3, [sp]
	adds	r3, r7, #0
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, ip
	ldr	r1, [sp, #0x3c]
	mov	r2, r8
	adds	r3, r4, #0
	ldr	r4, [pc, #4]
	bl	func_080D30D4
	b	.L08039DEA
	.word	0x030004DC
.L08039DE8:
	movs	r0, #0
.L08039DEA:
	cmp	r0, #0
	beq	.L08039E3E
	adds	r0, r6, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	mov	r8, r0
	cmp	r1, #0
	beq	.L08039E3E
	ldr	r1, [sp, #0x34]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r0, r6, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08039E1E
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	b	.L08039E38
.L08039E1E:
	adds	r4, r6, #0
	adds	r4, #0x3e
	ldrb	r0, [r4]
	cmp	r0, #0
	bne	.L08039E38
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #1
	strb	r0, [r4]
.L08039E38:
	movs	r0, #0
	mov	r4, r8
	strb	r0, [r4]
.L08039E3E:
	mov	r7, sl
	ldr	r0, [r7, #0x48]
	cmp	r0, #0
	beq	.L08039EC8
	cmp	r5, #0
	blt	.L08039EC8
	adds	r6, r0, #0
	mov	r5, sb
	movs	r0, #3
	ldr	r1, [sp, #0x74]
	ands	r0, r1
	lsls	r3, r0, #2
	orrs	r3, r0
	lsls	r1, r0, #4
	orrs	r3, r1
	lsls	r0, r0, #6
	orrs	r3, r0
	adds	r7, r6, #0
	adds	r7, #0x28
	ldr	r4, [r5, #4]
	mov	r8, r4
	adds	r0, r6, #0
	ldm	r0!, {r2}
	ldr	r1, [r0, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08039E9C
	ldrh	r0, [r6, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x10
	ldr	r4, [sp, #0x44]
	str	r4, [sp]
	str	r7, [sp, #4]
	str	r2, [sp, #8]
	str	r0, [sp, #0xc]
	str	r1, [sp, #0x10]
	mov	r0, r8
	ldr	r1, [sp, #0x3c]
	ldr	r2, [sp, #0x40]
	ldr	r4, [pc, #8]
	bl	func_080D30D4
	b	.L08039E9E
	.word	0x04DC0000
	.byte	0x00
	.byte	0x03
.L08039E9C:
	movs	r0, #0
.L08039E9E:
	cmp	r0, #0
	beq	.L08039EC8
	adds	r4, r6, #0
	adds	r4, #0x48
	ldrb	r0, [r4]
	cmp	r0, #0
	beq	.L08039EC8
	ldr	r1, [r5]
	adds	r2, r7, #0
	adds	r2, #8
	adds	r0, r6, #0
	bl	func_080A4244
	adds	r1, r7, #0
	adds	r1, #0x10
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_080A437C
	movs	r0, #0
	strb	r0, [r4]
.L08039EC8:
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08039D24, .-func_08039D24

@ ------------------------------------------------------------
@ func_08039ED8  @ ROM 0x039ED8  (54 bytes, 26 ins)  [Stan: func_0803A144 @ 0803A144]
@   refs: 0x080F0F22
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039ED8
	.type func_08039ED8, %function
func_08039ED8:
	push	{r4, lr}
	adds	r4, r1, #0
	lsls	r2, r2, #0x18
	lsrs	r0, r2, #0x18
	cmp	r2, #0
	bge	.L08039EEE
	movs	r0, #3
	bl	func_080AB1C0
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
.L08039EEE:
	ldr	r2, [pc, #0x20]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	lsls	r1, r0, #2
	adds	r1, r1, r2
	ldrh	r1, [r1]
	strh	r1, [r4, #4]
	lsls	r1, r0, #1
	adds	r1, #1
	lsls	r1, r1, #1
	adds	r1, r1, r2
	ldrh	r1, [r1]
	strh	r1, [r4, #6]
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F0F22
	.size func_08039ED8, .-func_08039ED8

@ ------------------------------------------------------------
@ func_08039F14  @ ROM 0x039F14  (416 bytes, 199 ins)  [Stan: func_0803A180 @ 0803A180]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08039F14
	.type func_08039F14, %function
func_08039F14:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x48
	mov	r8, r0
	adds	r4, r1, #0
	adds	r5, r2, #0
	movs	r0, #0
	mov	sb, r0
	mov	r2, r8
	ldr	r1, [r2]
	ldr	r2, [r1]
	mov	r0, sp
	ldr	r3, [r2, #0x34]
	movs	r2, #0
	bl	func_080D30D0
	movs	r6, #4
	ldrsh	r1, [r4, r6]
	movs	r7, #6
	ldrsh	r3, [r4, r7]
	add	r2, sp, #0x40
	adds	r0, r1, #0
	subs	r0, #8
	strh	r0, [r2]
	adds	r0, r3, #0
	subs	r0, #8
	strh	r0, [r2, #2]
	adds	r1, #8
	strh	r1, [r2, #4]
	adds	r3, #8
	strh	r3, [r2, #6]
	add	r3, sp, #0xc
	movs	r0, #0x20
	mov	ip, r0
	movs	r1, #0x21
	str	r1, [sp, #0xc]
	subs	r0, #0x41
	str	r0, [r3, #4]
	str	r0, [r3, #8]
	str	r1, [r3, #0xc]
	add	r1, sp, #0x20
	mov	r0, sp
	ldm	r0!, {r2, r6, r7}
	stm	r1!, {r2, r6, r7}
	ldr	r0, [sp, #0x40]
	ldr	r1, [sp, #0x44]
	str	r0, [sp, #0x2c]
	str	r1, [sp, #0x30]
	mov	r0, ip
	str	r0, [r3, #0x28]
	mov	r1, sb
	str	r1, [r3, #0x2c]
	str	r1, [r3, #0x30]
	movs	r0, #0x12
	ldrsb	r0, [r4, r0]
	cmp	r0, #0
	beq	.L0803A03A
	cmp	r0, #1
	bne	.L0803A03A
	ldr	r0, [r4]
	cmp	r0, #1
	beq	.L08039FC8
	cmp	r0, #1
	bgt	.L08039F9E
	cmp	r0, #0
	beq	.L08039FA8
	b	.L0803A036
.L08039F9E:
	cmp	r0, #2
	beq	.L08039FE8
	cmp	r0, #3
	beq	.L0803A008
	b	.L0803A036
.L08039FA8:
	ldr	r1, [sp, #0xc]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L08039FBA
	adds	r0, r3, #0
	bl	func_080AB294
	ldr	r0, [sp, #0xc]
	b	.L08039FBC
.L08039FBA:
	adds	r0, r1, #0
.L08039FBC:
	cmp	r0, #1
	ble	.L0803A036
	ldr	r0, [r4, #0xc]
	adds	r0, r0, r5
	str	r0, [r4, #0xc]
	b	.L0803A03A
.L08039FC8:
	ldr	r1, [sp, #0x10]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L08039FD8
	adds	r0, r3, #0
	bl	func_080AB308
	ldr	r1, [sp, #0x10]
.L08039FD8:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bge	.L0803A036
	ldr	r0, [r4, #0xc]
	subs	r0, r0, r5
	str	r0, [r4, #0xc]
	b	.L0803A03A
.L08039FE8:
	ldr	r1, [sp, #0x14]
	ldr	r0, [sp, #0x34]
	cmn	r1, r0
	bge	.L08039FF8
	adds	r0, r3, #0
	bl	func_080AB380
	ldr	r1, [sp, #0x14]
.L08039FF8:
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bge	.L0803A036
	ldr	r0, [r4, #8]
	subs	r0, r0, r5
	str	r0, [r4, #8]
	b	.L0803A03A
.L0803A008:
	ldr	r1, [sp, #0x18]
	ldr	r0, [sp, #0x34]
	cmp	r1, r0
	ble	.L0803A01A
	adds	r0, r3, #0
	bl	func_080AB3FC
	ldr	r0, [sp, #0x18]
	b	.L0803A01C
.L0803A01A:
	adds	r0, r1, #0
.L0803A01C:
	cmp	r0, #1
	ble	.L0803A036
	ldr	r0, [r4, #8]
	adds	r0, r0, r5
	str	r0, [r4, #8]
	asrs	r0, r0, #0x10
	movs	r1, #0x91
	lsls	r1, r1, #2
	cmp	r0, r1
	ble	.L0803A03A
	movs	r0, #0x91
	lsls	r0, r0, #0x12
	str	r0, [r4, #8]
.L0803A036:
	movs	r0, #0
	strh	r0, [r4, #0x10]
.L0803A03A:
	movs	r2, #0xa
	ldrsh	r0, [r4, r2]
	strh	r0, [r4, #4]
	movs	r6, #0xe
	ldrsh	r0, [r4, r6]
	strh	r0, [r4, #6]
	mov	r1, r8
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0803A066
	mov	r0, r8
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0803A06A
	mov	r1, r8
	adds	r1, #0x44
	movs	r0, #1
	b	.L0803A068
.L0803A066:
	movs	r0, #0
.L0803A068:
	strb	r0, [r1]
.L0803A06A:
	ldrh	r0, [r4, #0x10]
	subs	r0, #1
	strh	r0, [r4, #0x10]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L0803A0A4
	movs	r0, #3
	bl	func_080AB1C0
	lsls	r0, r0, #0x10
	asrs	r1, r0, #0x10
	cmp	r1, #3
	bne	.L0803A08A
	movs	r0, #0
	strb	r0, [r4, #0x12]
	b	.L0803A096
.L0803A08A:
	movs	r0, #1
	strb	r0, [r4, #0x12]
	ldr	r0, [r4]
	bl	func_080AB1DC
	str	r0, [r4]
.L0803A096:
	movs	r0, #0x1f
	bl	func_080AB1C0
	adds	r0, #0x10
	strh	r0, [r4, #0x10]
	movs	r7, #1
	mov	sb, r7
.L0803A0A4:
	mov	r0, sb
	add	sp, #0x48
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08039F14, .-func_08039F14

@ ------------------------------------------------------------
@ func_0803A0B4  @ ROM 0x03A0B4  (16 bytes, 8 ins)  [Stan: func_0803A320 @ 0803A320]
@   refs: 0x080F0F32
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A0B4
	.type func_0803A0B4, %function
func_0803A0B4:
	ldr	r0, [pc, #0xc]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0xf
	adds	r1, r1, r0
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	bx	lr
	movs	r0, r0
	.word	0x080F0F32
	.size func_0803A0B4, .-func_0803A0B4

@ ------------------------------------------------------------
@ func_0803A0C8  @ ROM 0x03A0C8  (24 bytes, 12 ins)  [Stan: func_0803A334 @ 0803A334]
@   refs: 0x080F0F32
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A0C8
	.type func_0803A0C8, %function
func_0803A0C8:
	ldr	r2, [pc, #0x14]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x10
	adds	r1, #0x40
	movs	r0, #0xff
	ands	r1, r0
	lsls	r1, r1, #1
	adds	r1, r1, r2
	movs	r2, #0
	ldrsh	r0, [r1, r2]
	bx	lr
	movs	r0, r0
	.word	0x080F0F32
	.size func_0803A0C8, .-func_0803A0C8

@ ------------------------------------------------------------
@ func_0803A0E4  @ ROM 0x03A0E4  (68 bytes, 31 ins)  [Stan: func_0803A350 @ 0803A350]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A0E4
	.type func_0803A0E4, %function
func_0803A0E4:
	push	{r4, r5, r6, lr}
	adds	r6, r1, #0
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0xa6
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	ldr	r4, [r0]
	ldr	r5, [r0, #4]
	cmp	r4, r5
	beq	.L0803A116
.L0803A100:
	ldr	r0, [r4]
	bl	func_08008CD8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803A110
	ldr	r0, [r4]
	b	.L0803A11A
.L0803A110:
	adds	r4, #4
	cmp	r4, r5
	bne	.L0803A100
.L0803A116:
	subs	r0, r5, #4
	ldr	r0, [r0]
.L0803A11A:
	lsls	r1, r6, #0x10
	lsrs	r1, r1, #0x10
	bl	func_08008B74
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803A0E4, .-func_0803A0E4

@ ------------------------------------------------------------
@ func_0803A128  @ ROM 0x03A128  (1022 bytes, 155 ins)  [Stan: func_0803A394 @ 0803A394]
@   refs: 0x0803A258, 0x080F1132, 0x080F1164
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A128
	.type func_0803A128, %function
func_0803A128:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	adds	r5, r2, #0
	lsls	r3, r3, #0x18
	lsrs	r3, r3, #0x18
	mov	sb, r3
	ldr	r7, [pc, #0x34]
	cmp	r3, #0
	bne	.L0803A148
	ldr	r7, [pc, #0x34]
.L0803A148:
	movs	r0, #4
	mov	sl, r0
	mov	r1, sb
	cmp	r1, #0
	bne	.L0803A156
	movs	r2, #0xa
	mov	sl, r2
.L0803A156:
	movs	r0, #0x63
	bl	func_080AB1C0
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
	movs	r3, #0
	str	r3, [sp]
	movs	r0, #0
	str	r0, [sp, #4]
	mov	ip, r0
	cmp	r5, #1
	beq	.L0803A190
	cmp	r5, #1
	bgt	.L0803A180
	cmp	r5, #0
	beq	.L0803A18A
	b	.L0803A1A0
	.word	0x080F1164
	.word	0x080F1132
.L0803A180:
	cmp	r5, #2
	beq	.L0803A196
	cmp	r5, #3
	beq	.L0803A19C
	b	.L0803A1A0
.L0803A18A:
	movs	r1, #0
	mov	ip, r1
	b	.L0803A1A0
.L0803A190:
	movs	r2, #1
	mov	ip, r2
	b	.L0803A1A0
.L0803A196:
	movs	r3, #2
	mov	ip, r3
	b	.L0803A1A0
.L0803A19C:
	movs	r5, #3
	mov	ip, r5
.L0803A1A0:
	movs	r3, #0
	cmp	r3, sl
	bge	.L0803A1EC
	lsls	r0, r4, #0x10
	asrs	r0, r0, #0x10
	mov	r2, ip
	adds	r1, r7, r2
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L0803A1BC
	str	r3, [sp]
	ldrb	r5, [r7, #4]
	str	r5, [sp, #4]
	b	.L0803A1EC
.L0803A1BC:
	lsls	r0, r3, #2
	adds	r0, r0, r3
	adds	r0, r0, r7
	add	r0, ip
	ldrb	r0, [r0]
	subs	r0, r4, r0
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
	adds	r3, #1
	cmp	r3, sl
	bge	.L0803A1EC
	lsls	r0, r4, #0x10
	asrs	r0, r0, #0x10
	lsls	r1, r3, #2
	adds	r1, r1, r3
	adds	r2, r1, r7
	mov	r5, ip
	adds	r1, r2, r5
	ldrb	r1, [r1]
	cmp	r0, r1
	bge	.L0803A1BC
	str	r3, [sp]
	ldrb	r2, [r2, #4]
	str	r2, [sp, #4]
.L0803A1EC:
	ldr	r0, [sp]
	cmp	r0, #0
	beq	.L0803A1FC
	mov	r1, sb
	cmp	r1, #0
	beq	.L0803A1FC
	adds	r0, #9
	str	r0, [sp]
.L0803A1FC:
	ldr	r2, [sp, #4]
	cmp	r2, #1
	ble	.L0803A20E
	adds	r0, r2, #0
	subs	r0, #1
	bl	func_080AB1C0
	adds	r0, #1
	str	r0, [sp, #4]
.L0803A20E:
	ldr	r3, [sp, #4]
	cmp	r3, #0
	bgt	.L0803A216
	b	.L0803A516
.L0803A216:
	movs	r0, #0xc4
	lsls	r0, r0, #1
	bl	func_080AB1C0
	adds	r5, r0, #0
	adds	r5, #0xb8
	cmp	r5, #0xef
	bgt	.L0803A234
	movs	r0, #0x38
	bl	func_080AB1C0
	movs	r1, #0xf8
	lsls	r1, r1, #1
	adds	r7, r0, r1
	b	.L0803A240
.L0803A234:
	movs	r0, #0x30
	bl	func_080AB1C0
	movs	r2, #0x8a
	lsls	r2, r2, #2
	adds	r7, r0, r2
.L0803A240:
	ldr	r0, [sp]
	subs	r0, #1
	cmp	r0, #0xb
	bls	.L0803A24A
	b	.L0803A50A
.L0803A24A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803A258
	.word	0x0803A288
	.word	0x0803A2F0
	.word	0x0803A30C
	.word	0x0803A32C
	.word	0x0803A34C
	.word	0x0803A39C
	.word	0x0803A404
	.word	0x0803A424
	.word	0x0803A444
	.word	0x0803A464
	.word	0x0803A484
	.word	0x0803A4A4
	.word	0xF7C62064
	.word	0x1C04F9A3
	.word	0x4A154641
	.word	0xF7FF2301
	.word	0x4814FCC9
	.word	0x210064E0
	.word	0x1C226521
	.word	0x23003254
	.word	0x1C258015
	.word	0x802F3556
	.word	0x30601C20
	.word	0x30028001
	.word	0x23007003
	.word	0x04005ED0
	.word	0x210065A0
	.word	0x04005E68
	.word	0x1C3165E0
	.word	0x68B03108
	.word	0xD9002802
	.word	0x0080E119
	.word	0x18083004
	.word	0xD1002800
	.word	0x6004E110
	.word	0x0000E10E
	.word	0x000009B6
	.word	0x080E6AE4
	.word	0xF7C62064
	.word	0x1C04F96F
	.word	0x22104641
	.word	0xF7FF2301
	.word	0x4801FC95
	.word	0x0000E7CA
	.word	0x080E6ACC
	.word	0xF7C62064
	.word	0x1C04F961
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FC87
	.word	0x0000E7BC
	.word	0x000003DB
	.word	0x080E6AB4
	.word	0xF7C62064
	.word	0x1C04F951
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FC77
	.word	0x0000E7AC
	.word	0x00000806
	.word	0x080E6A9C
	.word	0xF7C6206C
	.word	0x1C04F941
	.word	0x4A0F4641
	.word	0xF7FF2301
	.word	0x480EFC67
	.word	0x210064E0
	.word	0x1C226521
	.word	0x23003254
	.word	0x1C258015
	.word	0x802F3556
	.word	0x30601C20
	.word	0x30028001
	.word	0x23007003
	.word	0x04005ED0
	.word	0x220065A0
	.word	0x04005EA8
	.word	0x66A165E0
	.word	0x0000E79B
	.word	0x00000202
	.word	0x080E6A84
	.word	0xF7C62088
	.word	0x1C05F919
	.word	0x22A94641
	.word	0x23010092
	.word	0xFC3EF7FF
	.word	0x64E84813
	.word	0x652C2400
	.word	0x31501C29
	.word	0x22011C28
	.word	0xF7FF4252
	.word	0x1C29FD89
	.word	0x70083178
	.word	0x20FF3101
	.word	0x1C287008
	.word	0x21003060
	.word	0x30028004
	.word	0x380E7001
	.word	0x5EC02300
	.word	0x65A80400
	.word	0x30561C28
	.word	0x5E402100
	.word	0x65E80400
	.word	0x31841C29
	.word	0x700820F8
	.word	0x0000E077
	.word	0x080E6A6C
	.word	0xF7C62064
	.word	0x1C04F8E5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FC0B
	.word	0x0000E740
	.word	0x0000087B
	.word	0x080E6A54
	.word	0xF7C62064
	.word	0x1C04F8D5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBFB
	.word	0x0000E730
	.word	0x0000065C
	.word	0x080E6A3C
	.word	0xF7C62064
	.word	0x1C04F8C5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBEB
	.word	0x0000E720
	.word	0x000008F9
	.word	0x080E6A24
	.word	0xF7C62064
	.word	0x1C04F8B5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBDB
	.word	0x0000E710
	.word	0x000009A9
	.word	0x080E6A0C
	.word	0xF7C62064
	.word	0x1C04F8A5
	.word	0x4A034641
	.word	0xF7FF2301
	.word	0x4802FBCB
	.word	0x0000E700
	.word	0x000008FD
	.word	0x080E69F4
	.word	0xF7C62064
	.word	0x1C05F895
	.word	0x22154641
	.word	0xF7FF2300
	.word	0x481CFBBB
	.word	0x240064E8
	.word	0x1C29652C
	.word	0x1C283150
	.word	0x42522201
	.word	0xFD06F7FF
	.word	0x30601C28
	.word	0x80042100
	.word	0x70013002
	.word	0x2200380E
	.word	0x04005E80
	.word	0x1C2865A8
	.word	0x23003056
	.word	0x04005EC0
	.word	0x1C3165E8
	.word	0x68B03108
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6005D000
	.word	0x300168B0
	.byte	0xB0
	.byte	0x60
.L0803A50A:
	ldr	r5, [sp, #4]
	subs	r5, #1
	str	r5, [sp, #4]
	cmp	r5, #0
	ble	.L0803A516
	b	.L0803A216
.L0803A516:
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E69DC
	.size func_0803A128, .-func_0803A128

@ ------------------------------------------------------------
@ func_0803A52C  @ ROM 0x03A52C  (98 bytes, 47 ins)  [Stan: func_0803A798 @ 0803A798]
@   refs: 0x080E69A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A52C
	.type func_0803A52C, %function
func_0803A52C:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	movs	r0, #0x20
	bl	func_080005D4
	adds	r5, r0, #0
	mov	r1, sp
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x48]
	adds	r0, r3, #0
	ands	r0, r2
	strh	r0, [r1]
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
	adds	r0, r5, #0
	adds	r1, r6, #0
	mov	r2, sp
	bl	func_0801FB0C
	ldr	r0, [pc, #0x1c]
	str	r0, [r5, #0x14]
	mov	r0, r8
	str	r0, [r5, #0x18]
	movs	r0, #1
	strb	r0, [r5, #0x1c]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x080E69A8
	.word	0x21103030
	.word	0x47705E40
	.word	0x82013030
	.word	0x00004770
	.size func_0803A52C, .-func_0803A52C

@ ------------------------------------------------------------
@ func_0803A5A8  @ ROM 0x03A5A8  (12 bytes, 5 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A5A8
	.type func_0803A5A8, %function
func_0803A5A8:
	push	{lr}
	adds	r0, #0x30
	bl	func_0805E5D8
	pop	{r1}
	bx	r1
	.word	0x1C01B500
	.word	0x22003130
	.word	0x280089C8
	.word	0x2010D004
	.word	0x42485E09
	.word	0x0FC24308
	.word	0xBC021C10
	.word	0x00004708
	.size func_0803A5A8, .-func_0803A5A8

@ ------------------------------------------------------------
@ func_0803A5D4  @ ROM 0x03A5D4  (46 bytes, 22 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A5D4
	.type func_0803A5D4, %function
func_0803A5D4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L0803A5F8
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L0803A5FC
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L0803A5FA
.L0803A5F8:
	movs	r0, #0
.L0803A5FA:
	strb	r0, [r1]
.L0803A5FC:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803A5D4, .-func_0803A5D4

@ ------------------------------------------------------------
@ func_0803A604  @ ROM 0x03A604  (46 bytes, 22 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A604
	.type func_0803A604, %function
func_0803A604:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L0803A62C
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
	strh	r5, [r4, #4]
.L0803A62C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x47706800
	.size func_0803A604, .-func_0803A604

@ ------------------------------------------------------------
@ func_0803A638  @ ROM 0x03A638  (650 bytes, 56 ins)  [Stan: func_0803A8A4 @ 0803A8A4]
@   refs: 0x0803A6B0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A638
	.type func_0803A638, %function
func_0803A638:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r6, [sp, #0x10]
	adds	r1, r5, #0
	subs	r1, #0x34
	ldr	r0, [pc, #0x10]
	cmp	r1, r0
	bhi	.L0803A69C
	subs	r0, #0xcc
	cmp	r5, r0
	ble	.L0803A660
	ldr	r0, [pc, #8]
	adds	r4, r5, r0
	movs	r0, #1
	b	.L0803A664
	.word	0x000001FF
	.word	0xFFFFFECC
.L0803A660:
	adds	r4, r1, #0
	movs	r0, #0
.L0803A664:
	cmp	r4, #0
	bne	.L0803A66C
	movs	r0, #0x38
	b	.L0803A8BC
.L0803A66C:
	cmp	r4, #9
	bne	.L0803A678
	cmp	r0, #1
	bne	.L0803A678
	movs	r0, #0x3d
	b	.L0803A8BC
.L0803A678:
	adds	r0, r4, #0
	movs	r1, #5
	bl	func_080D0706
	cmp	r0, #0
	bne	.L0803A688
	movs	r0, #0x39
	b	.L0803A8BC
.L0803A688:
	adds	r0, r4, #0
	movs	r1, #3
	bl	func_080D0706
	cmp	r0, #0
	bne	.L0803A698
	movs	r0, #0x3a
	b	.L0803A8BC
.L0803A698:
	movs	r0, #0x3b
	b	.L0803A8BC
.L0803A69C:
	cmp	r5, #0x33
	bls	.L0803A6A2
	b	.L0803A8BA
.L0803A6A2:
	lsls	r0, r5, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803A6B0
	.word	0x0803A7D0
	.word	0x0803A7B0
	.word	0x0803A780
	.word	0x0803A7BC
	.word	0x0803A7C6
	.word	0x0803A798
	.word	0x0803A78C
	.word	0x0803A7A4
	.word	0x0803A7DA
	.word	0x0803A86A
	.word	0x0803A86E
	.word	0x0803A872
	.word	0x0803A856
	.word	0x0803A84A
	.word	0x0803A88A
	.word	0x0803A83E
	.word	0x0803A842
	.word	0x0803A7E4
	.word	0x0803A892
	.word	0x0803A84E
	.word	0x0803A852
	.word	0x0803A832
	.word	0x0803A836
	.word	0x0803A83A
	.word	0x0803A85A
	.word	0x0803A85E
	.word	0x0803A862
	.word	0x0803A866
	.word	0x0803A88E
	.word	0x0803A808
	.word	0x0803A886
	.word	0x0803A822
	.word	0x0803A826
	.word	0x0803A82A
	.word	0x0803A82E
	.word	0x0803A896
	.word	0x0803A846
	.word	0x0803A7F6
	.word	0x0803A87E
	.word	0x0803A89A
	.word	0x0803A882
	.word	0x0803A876
	.word	0x0803A87A
	.word	0x0803A89E
	.word	0x0803A8B2
	.word	0x0803A8B2
	.word	0x0803A8B2
	.word	0x0803A8B6
	.word	0x0803A8A2
	.word	0x0803A8A6
	.word	0x0803A8AA
	.word	0x0803A8AE
	.word	0x2C032000
	.word	0xE099D000
	.word	0xE0972001
	.word	0x2C032003
	.word	0xE093D100
	.word	0xE0912002
	.word	0x2C032005
	.word	0xE08DD100
	.word	0xE08B2004
	.word	0x2C032007
	.word	0xE087D100
	.word	0xE0852006
	.word	0x2C032009
	.word	0xE081D100
	.word	0xE07F2008
	.word	0x2C03200D
	.word	0x200CD07C
	.word	0x200BE07A
	.word	0xD0772C03
	.word	0xE075200A
	.word	0x2C03200F
	.word	0x200ED072
	.word	0x2011E070
	.word	0xD06D2C03
	.word	0xE06B2010
	.word	0xD0022B00
	.word	0xD0022B01
	.word	0x2024E065
	.word	0x2025E064
	.word	0x2E00E062
	.word	0x2E01D002
	.word	0xE05CD002
	.word	0xE05B2026
	.word	0xE0592027
	.word	0xD0062A01
	.word	0xD3022A01
	.word	0xD0042A02
	.word	0x2029E051
	.word	0x202AE050
	.word	0x202BE04E
	.word	0x2012E04C
	.word	0x2013E04A
	.word	0x2014E048
	.word	0x2015E046
	.word	0x2016E044
	.word	0x2017E042
	.word	0x2018E040
	.word	0x2019E03E
	.word	0x201AE03C
	.word	0x201BE03A
	.word	0x201CE038
	.word	0x201DE036
	.word	0x201EE034
	.word	0x201FE032
	.word	0x2020E030
	.word	0x2021E02E
	.word	0x2022E02C
	.word	0x2023E02A
	.word	0x2028E028
	.word	0x202CE026
	.word	0x202DE024
	.word	0x202EE022
	.word	0x202FE020
	.word	0x2030E01E
	.word	0x2031E01C
	.word	0x2032E01A
	.word	0x2033E018
	.word	0x2034E016
	.word	0x2035E014
	.word	0x2036E012
	.word	0x2037E010
	.word	0x203CE00E
	.word	0x203EE00C
	.word	0x203FE00A
	.word	0x2040E008
	.word	0x2041E006
	.word	0x2010E004
	.word	0x2011E002
	.byte	0x00
	.byte	0xE0
.L0803A8BA:
	movs	r0, #0
.L0803A8BC:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803A638, .-func_0803A638

@ ------------------------------------------------------------
@ func_0803A8C4  @ ROM 0x03A8C4  (322 bytes, 149 ins)  [Stan: func_0803AB30 @ 0803AB30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803A8C4
	.type func_0803A8C4, %function
func_0803A8C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	mov	sb, r0
	mov	sl, r1
	mov	r6, sb
	stm	r6!, {r1}
	movs	r7, #2
	add	r0, sp, #0x20
	mov	r8, r0
	mov	r1, sp
	adds	r1, #0x24
	str	r1, [sp, #0x2c]
	movs	r5, #0
	adds	r4, r6, #0
.L0803A8E8:
	str	r5, [r4]
	strh	r5, [r4, #4]
	str	r5, [r4, #8]
	strh	r5, [r4, #0xc]
	str	r5, [r4, #0x10]
	strh	r5, [r4, #0x14]
	str	r5, [r4, #0x18]
	strh	r5, [r4, #0x1c]
	adds	r0, r6, #0
	adds	r0, #0x20
	bl	func_0800787C
	str	r5, [r4, #0x24]
	adds	r4, #0x2c
	adds	r6, #0x2c
	subs	r7, #1
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r7, r0
	bne	.L0803A8E8
	mov	r6, sb
	adds	r6, #0x88
	movs	r0, #0
	str	r0, [r6]
	mov	r0, sb
	adds	r0, #0x9c
	movs	r4, #1
	strb	r4, [r0]
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r2, [r0, #0x48]
	mov	r0, sl
	movs	r1, #0xf
	bl	func_080D30CC
	mov	r3, r8
	strb	r0, [r3]
	adds	r5, r6, #0
	ldr	r2, [r5]
	cmp	r4, r2
	bls	.L0803A95E
	mov	r0, sb
	adds	r0, #0x8c
	adds	r2, #4
	adds	r2, r5, r2
	ldrb	r1, [r3]
	subs	r2, r2, r0
	bl	func_080D323C
	ldr	r2, [r5]
	adds	r0, r2, #4
	adds	r0, r5, r0
	add	r1, sp, #0x20
	ldrb	r1, [r1]
	subs	r2, r4, r2
	bl	func_080D323C
	str	r4, [r5]
	b	.L0803A97E
.L0803A95E:
	mov	r0, sb
	adds	r0, #0x8c
	mov	r4, sb
	adds	r4, #0x8d
	mov	r2, r8
	ldrb	r1, [r2]
	subs	r2, r4, r0
	bl	func_080D323C
	ldr	r0, [r5]
	adds	r0, #4
	adds	r0, r5, r0
	subs	r0, r0, r4
	ldr	r1, [r6]
	subs	r1, r1, r0
	str	r1, [r6]
.L0803A97E:
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [r0, #0x68]
	mov	r0, sl
	bl	func_080D30C8
	mov	r8, r0
	movs	r7, #0
.L0803A98E:
	movs	r0, #0x2c
	adds	r6, r7, #0
	muls	r6, r0, r6
	add	r6, sb
	adds	r4, r6, #4
	ldr	r0, [pc, #0x6c]
	adds	r2, r7, r0
	mov	r1, r8
	ldr	r5, [r1]
	ldr	r0, [sp, #0x2c]
	ldr	r3, [r5, #0xc]
	bl	func_080D30D0
	ldr	r0, [sp, #0x24]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r5, #0x10]
	mov	r1, r8
	bl	func_080D30D0
	mov	r0, sp
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sp
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	ldm	r0!, {r2, r3}
	stm	r4!, {r2, r3}
	adds	r4, r6, #0
	adds	r4, #0x24
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_08007B5C
	adds	r1, r0, #0
	str	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007D54
	strh	r0, [r6, #0x2c]
	adds	r7, #1
	cmp	r7, #2
	bls	.L0803A98E
	mov	r0, sb
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000091A
	.size func_0803A8C4, .-func_0803A8C4

@ ------------------------------------------------------------
@ func_0803AA0C  @ ROM 0x03AA0C  (96 bytes, 44 ins)  [Stan: func_0803AC78 @ 0803AC78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803AA0C
	.type func_0803AA0C, %function
func_0803AA0C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	mov	r8, r1
	ldr	r0, [r6]
	ldr	r2, [r0]
	adds	r4, r6, #0
	adds	r4, #0x88
	adds	r1, r6, #0
	adds	r1, #0x8c
	ldrb	r1, [r1]
	ldr	r2, [r2, #0x4c]
	bl	func_080D30CC
	adds	r0, r6, #4
	cmp	r0, #0
	beq	.L0803AA52
	adds	r5, r4, #0
	cmp	r0, r5
	beq	.L0803AA52
	adds	r7, r0, #0
.L0803AA38:
	subs	r5, #0x2c
	adds	r4, r5, #0
	adds	r4, #0x20
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	cmp	r7, r5
	bne	.L0803AA38
.L0803AA52:
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803AA62
	adds	r0, r6, #0
	bl	func_08000608
.L0803AA62:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803AA0C, .-func_0803AA0C

@ ------------------------------------------------------------
@ func_0803AA6C  @ ROM 0x03AA6C  (382 bytes, 183 ins)  [Stan: func_0803ACD8 @ 0803ACD8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803AA6C
	.type func_0803AA6C, %function
func_0803AA6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sb, r0
	adds	r5, r1, #0
	movs	r0, #0
	mov	sl, r0
.L0803AA80:
	movs	r0, #0x2c
	mov	r1, sl
	muls	r1, r0, r1
	adds	r0, r1, #0
	adds	r4, r0, #4
	add	r4, sb
	adds	r6, r4, #0
	adds	r6, #8
	ldr	r7, [r4, #8]
	add	r0, sb
	adds	r0, #0x24
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	ldr	r0, [r4, #8]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803AAA8
	ldrh	r3, [r6, #4]
.L0803AAA8:
	lsls	r2, r2, #5
	ldr	r4, [pc, #0x38]
	adds	r2, r2, r4
	mov	r0, sp
	adds	r1, r7, #0
	bl	func_08008F14
	mov	r6, sp
	str	r6, [sp, #0x18]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L0803AAE8
	cmp	r1, #0
	beq	.L0803AAD2
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AAD2:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	movs	r4, #1
	add	sl, r4
	mov	r6, sb
	adds	r6, #0x8c
	str	r6, [sp, #0x1c]
	b	.L0803ABBC
	.word	0x06010000
.L0803AAE8:
	str	r1, [sp, #0x20]
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r1, [r5]
	ldr	r7, [sp, #0x20]
	subs	r0, r7, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L0803AB02
	adds	r0, r2, #0
.L0803AB02:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0803AB22
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L0803AB1E
	mov	r0, r8
	bl	func_080D3378
.L0803AB1E:
	ldr	r1, [r5]
	b	.L0803AB26
.L0803AB22:
	movs	r0, #0
	mov	r8, r0
.L0803AB26:
	adds	r4, r0, #0
	str	r4, [sp, #0x24]
	adds	r2, r1, #0
	adds	r3, r4, #0
	movs	r0, #1
	add	sl, r0
	mov	r1, sb
	adds	r1, #0x8c
	str	r1, [sp, #0x1c]
	ldr	r4, [sp, #0x20]
	cmp	r2, r4
	beq	.L0803AB58
.L0803AB3E:
	cmp	r3, #0
	beq	.L0803AB4E
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AB4E:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r6, [sp, #0x20]
	cmp	r2, r6
	bne	.L0803AB3E
.L0803AB58:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L0803AB74
	cmp	r4, #0
	beq	.L0803AB70
	adds	r0, r4, #0
	ldr	r1, [sp, #0x18]
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AB70:
	adds	r4, #0x10
	b	.L0803AB96
.L0803AB74:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0803AB94
.L0803AB7C:
	cmp	r2, #0
	beq	.L0803AB8C
	adds	r0, r2, #0
	ldr	r1, [sp, #0x18]
	ldm	r1!, {r4, r6, r7}
	stm	r0!, {r4, r6, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AB8C:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0803AB7C
.L0803AB94:
	adds	r4, r2, #0
.L0803AB96:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0803ABA6
.L0803ABA0:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0803ABA0
.L0803ABA6:
	cmp	r1, #0
	beq	.L0803ABB0
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0803ABB0:
	ldr	r0, [sp, #0x24]
	add	r0, r8
	ldr	r1, [sp, #0x24]
	str	r1, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0803ABBC:
	mov	r2, sl
	cmp	r2, #2
	bhi	.L0803ABC4
	b	.L0803AA80
.L0803ABC4:
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r3, [r0]
	mov	r4, sb
	ldr	r1, [r4, #0x14]
	ldr	r6, [sp, #0x1c]
	ldrb	r2, [r6]
	ldr	r4, [r3, #0x54]
	movs	r3, #1
	bl	func_080D30D4
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803AA6C, .-func_0803AA6C

@ ------------------------------------------------------------
@ func_0803ABEC  @ ROM 0x03ABEC  (68 bytes, 33 ins)  [Stan: func_0803AE58 @ 0803AE58]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803ABEC
	.type func_0803ABEC, %function
func_0803ABEC:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #0x14
	ldr	r5, [sp, #0x28]
	movs	r4, #0x2c
	muls	r4, r5, r4
	adds	r4, #4
	adds	r4, r0, r4
	ldrh	r5, [r4, #0x28]
	mov	r8, r5
	movs	r5, #0x80
	lsls	r5, r5, #8
	ldr	r6, [r0]
	adds	r0, #0x88
	str	r5, [sp]
	str	r4, [sp, #4]
	str	r6, [sp, #8]
	mov	r4, r8
	str	r4, [sp, #0xc]
	str	r0, [sp, #0x10]
	adds	r0, r1, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	movs	r3, #0xaa
	ldr	r4, [pc, #0x10]
	bl	func_080D30D4
	add	sp, #0x14
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x030004DC
	.size func_0803ABEC, .-func_0803ABEC

@ ------------------------------------------------------------
@ func_0803AC34  @ ROM 0x03AC34  (520 bytes, 244 ins)  [Stan: func_0803AEA0 @ 0803AEA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803AC34
	.type func_0803AC34, %function
func_0803AC34:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x68
	adds	r6, r0, #0
	mov	sb, r1
	mov	sl, r2
	str	r3, [sp, #0x50]
	str	r1, [r6]
	movs	r1, #0
	str	r1, [r6, #4]
	adds	r5, r6, #0
	adds	r5, #0xd0
	str	r1, [r5]
	adds	r0, #0xe4
	add	r2, sp, #0x50
	ldrb	r2, [r2]
	strb	r2, [r0]
	adds	r2, r6, #0
	adds	r2, #0xe5
	movs	r0, #1
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r0, #0xe6
	strb	r1, [r0]
	adds	r0, #2
	str	r1, [r0]
	mov	r3, sl
	ldr	r1, [r3]
	add	r4, sp, #0x48
	adds	r0, r4, #0
	ldr	r3, [r1, #0xc]
	mov	r1, sl
	movs	r2, #0
	bl	func_080D30D0
	ldr	r0, [sp, #0x48]
	movs	r1, #0
	cmp	r0, #0
	beq	.L0803AC8A
	ldrh	r1, [r4, #4]
.L0803AC8A:
	str	r1, [sp, #0x54]
	movs	r4, #0
	str	r4, [sp, #0x64]
	str	r5, [sp, #0x60]
	cmp	r4, r1
	bhs	.L0803AD32
	add	r7, sp, #0x28
	mov	r8, r7
	add	r5, sp, #0x20
	adds	r0, r6, #4
	str	r0, [sp, #0x58]
.L0803ACA0:
	mov	r1, sl
	ldr	r3, [r1]
	ldr	r2, [sp, #0x64]
	lsls	r1, r2, #2
	ldr	r0, [sp, #0x48]
	adds	r0, r0, r1
	ldrh	r2, [r0]
	mov	r0, r8
	ldr	r3, [r3, #0x10]
	mov	r1, sl
	bl	func_080D30D0
	mov	r1, sp
	mov	r0, r8
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #0
	bl	func_08007B5C
	str	r0, [r5, #4]
	ldr	r1, [r6, #4]
	cmp	r1, #4
	bhi	.L0803AD16
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	ldr	r3, [sp, #0x58]
	adds	r4, r3, r0
	cmp	r4, #0
	beq	.L0803AD10
	adds	r1, r4, #0
	mov	r0, sp
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r3, r7}
	stm	r1!, {r2, r3, r7}
	ldm	r0!, {r2, r7}
	stm	r1!, {r2, r7}
	adds	r4, #0x20
	adds	r0, r4, #0
	bl	func_0800787C
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
.L0803AD10:
	ldr	r0, [r6, #4]
	adds	r0, #1
	str	r0, [r6, #4]
.L0803AD16:
	ldr	r1, [r5, #4]
	adds	r0, r5, #0
	bl	func_08007C30
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r3, [sp, #0x64]
	adds	r3, #1
	str	r3, [sp, #0x64]
	ldr	r4, [sp, #0x54]
	cmp	r3, r4
	blo	.L0803ACA0
.L0803AD32:
	ldr	r7, [sp, #0x50]
	cmp	r7, #0
	beq	.L0803AD3C
	cmp	r7, #1
	beq	.L0803AD40
.L0803AD3C:
	movs	r1, #0x10
	b	.L0803AD42
.L0803AD40:
	movs	r1, #0x11
.L0803AD42:
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r2, [r0, #0x48]
	mov	r0, sb
	bl	func_080D30CC
	adds	r2, r0, #0
	ldr	r1, [sp, #0x60]
	ldr	r0, [r1]
	cmp	r0, #0xf
	bhi	.L0803AD6A
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L0803AD62
	strb	r2, [r0]
.L0803AD62:
	ldr	r3, [sp, #0x60]
	ldr	r0, [r3]
	adds	r0, #1
	str	r0, [r3]
.L0803AD6A:
	movs	r4, #0
	mov	r8, r4
	movs	r2, #0
	mov	r7, sb
	ldr	r3, [r7]
	ldr	r0, [sp, #0x54]
	cmp	r8, r0
	bhs	.L0803AD8A
	ldr	r1, [sp, #0x48]
.L0803AD7C:
	ldrh	r0, [r1, #2]
	add	r8, r0
	adds	r1, #4
	adds	r2, #1
	ldr	r4, [sp, #0x54]
	cmp	r2, r4
	blo	.L0803AD7C
.L0803AD8A:
	ldr	r1, [r3, #0x18]
	mov	r0, sb
	bl	func_080D30C8
	str	r0, [sp, #0x5c]
	mov	r7, sb
	ldr	r0, [r7]
	ldr	r1, [r0, #0x1c]
	mov	r0, sb
	bl	func_080D30C8
	mov	sb, r0
	movs	r0, #0
	str	r0, [sp, #0x64]
	ldr	r1, [sp, #0x88]
	cmp	r0, r1
	bhs	.L0803AE2A
	mov	r5, sp
.L0803ADAE:
	mov	r0, sp
	mov	r1, sl
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	mov	r2, r8
	cmp	r2, #0
	beq	.L0803ADCE
	bl	func_080D099C
	mov	r1, r8
	bl	func_080D0706
	b	.L0803ADD0
.L0803ADCE:
	movs	r0, #0
.L0803ADD0:
	cmp	r0, #0
	beq	.L0803ADE4
	movs	r3, #0x10
	ldrsh	r4, [r5, r3]
	lsls	r0, r0, #8
	strh	r0, [r5, #0x10]
	mov	r0, sp
	bl	func_0805E634
	strh	r4, [r5, #0x10]
.L0803ADE4:
	add	r4, sp, #0x14
	adds	r0, r4, #0
	mov	r1, sp
	ldr	r2, [sp, #0x5c]
	mov	r3, sb
	bl	func_0803B1E8
	adds	r2, r6, #0
	adds	r2, #0xe8
	ldr	r1, [r2]
	cmp	r1, #0x1f
	bhi	.L0803AE1E
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r2, r0
	cmp	r0, #0
	beq	.L0803AE18
	adds	r1, r4, #0
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [sp, #0x2c]
	str	r1, [r0]
.L0803AE18:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L0803AE1E:
	ldr	r4, [sp, #0x64]
	adds	r4, #1
	str	r4, [sp, #0x64]
	ldr	r7, [sp, #0x88]
	cmp	r4, r7
	blo	.L0803ADAE
.L0803AE2A:
	adds	r0, r6, #0
	add	sp, #0x68
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803AC34, .-func_0803AC34

@ ------------------------------------------------------------
@ func_0803AE3C  @ ROM 0x03AE3C  (128 bytes, 60 ins)  [Stan: func_0803B0A8 @ 0803B0A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803AE3C
	.type func_0803AE3C, %function
func_0803AE3C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	ldr	r0, [r7]
	ldr	r2, [r0]
	adds	r1, r7, #0
	adds	r1, #0xd4
	ldrb	r1, [r1]
	ldr	r2, [r2, #0x4c]
	bl	func_080D30CC
	adds	r2, r7, #0
	adds	r2, #0xe8
	ldr	r1, [r2]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r2, r0
	adds	r0, r7, #0
	adds	r0, #0xec
	cmp	r0, r2
	beq	.L0803AE74
.L0803AE6E:
	adds	r0, #0x1c
	cmp	r0, r2
	bne	.L0803AE6E
.L0803AE74:
	adds	r2, r7, #4
	ldr	r1, [r7, #4]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r6, r2, r0
	adds	r5, r2, #4
	cmp	r5, r6
	beq	.L0803AEA2
.L0803AE88:
	adds	r4, r5, #0
	adds	r4, #0x20
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r5, #0x28
	cmp	r5, r6
	bne	.L0803AE88
.L0803AEA2:
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803AEB2
	adds	r0, r7, #0
	bl	func_08000608
.L0803AEB2:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803AE3C, .-func_0803AE3C

@ ------------------------------------------------------------
@ func_0803AEBC  @ ROM 0x03AEBC  (382 bytes, 183 ins)  [Stan: func_0803B128 @ 0803B128]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803AEBC
	.type func_0803AEBC, %function
func_0803AEBC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	str	r0, [sp, #0x18]
	adds	r7, r1, #0
	adds	r2, r0, #0
	adds	r2, #4
	adds	r5, r2, #4
	ldr	r1, [r0, #4]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r2, r2, r0
	str	r2, [sp, #0x1c]
	cmp	r5, r2
	bne	.L0803AEE6
	b	.L0803B014
.L0803AEE6:
	adds	r0, r5, #0
	adds	r0, #8
	ldr	r4, [r5, #8]
	movs	r6, #0
	cmp	r4, #0
	beq	.L0803AEF4
	ldrh	r6, [r0, #4]
.L0803AEF4:
	adds	r0, r5, #0
	adds	r0, #0x28
	str	r0, [sp, #0x20]
	cmp	r6, #0
	bne	.L0803AF00
	b	.L0803B00A
.L0803AF00:
	subs	r0, #8
	ldr	r1, [r0, #4]
	bl	func_08007D54
	adds	r2, r0, #0
	lsls	r2, r2, #5
	ldr	r1, [pc, #0x2c]
	adds	r2, r2, r1
	mov	r0, sp
	adds	r1, r4, #0
	adds	r3, r6, #0
	bl	func_08008F14
	mov	sl, sp
	ldr	r1, [r7, #4]
	ldr	r0, [r7, #0xc]
	cmp	r1, r0
	beq	.L0803AF40
	cmp	r1, #0
	beq	.L0803AF34
	adds	r0, r1, #0
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AF34:
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	b	.L0803B00A
	.word	0x06010000
.L0803AF40:
	str	r1, [sp, #0x24]
	movs	r0, #1
	str	r0, [sp, #0x14]
	ldr	r1, [r7]
	ldr	r6, [sp, #0x24]
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x10]
	add	r2, sp, #0x14
	add	r0, sp, #0x10
	cmp	r4, #1
	bhs	.L0803AF5A
	adds	r0, r2, #0
.L0803AF5A:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0803AF7A
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0803AF76
	mov	r0, sb
	bl	func_080D3378
.L0803AF76:
	ldr	r1, [r7]
	b	.L0803AF7E
.L0803AF7A:
	movs	r0, #0
	mov	sb, r0
.L0803AF7E:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	r3, r8
	adds	r5, #0x28
	str	r5, [sp, #0x20]
	b	.L0803AFA0
.L0803AF8C:
	cmp	r3, #0
	beq	.L0803AF9C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AF9C:
	adds	r2, #0x10
	adds	r3, #0x10
.L0803AFA0:
	ldr	r0, [sp, #0x24]
	cmp	r2, r0
	bne	.L0803AF8C
	adds	r4, r3, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #1
	bne	.L0803AFC2
	cmp	r4, #0
	beq	.L0803AFBE
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AFBE:
	adds	r4, #0x10
	b	.L0803AFE4
.L0803AFC2:
	adds	r3, r0, #0
	adds	r2, r4, #0
	cmp	r3, #0
	beq	.L0803AFE2
.L0803AFCA:
	cmp	r2, #0
	beq	.L0803AFDA
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0803AFDA:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0803AFCA
.L0803AFE2:
	adds	r4, r2, #0
.L0803AFE4:
	ldr	r2, [r7, #4]
	ldr	r1, [r7]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L0803AFF4
.L0803AFEE:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0803AFEE
.L0803AFF4:
	cmp	r1, #0
	beq	.L0803AFFE
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0803AFFE:
	mov	r0, sb
	add	r0, r8
	mov	r6, r8
	str	r6, [r7]
	str	r4, [r7, #4]
	str	r0, [r7, #0xc]
.L0803B00A:
	ldr	r5, [sp, #0x20]
	ldr	r0, [sp, #0x1c]
	cmp	r5, r0
	beq	.L0803B014
	b	.L0803AEE6
.L0803B014:
	ldr	r1, [sp, #0x18]
	ldm	r1!, {r0}
	ldr	r3, [r0]
	ldr	r1, [r1, #0x14]
	ldr	r2, [sp, #0x18]
	adds	r2, #0xd4
	ldrb	r2, [r2]
	ldr	r4, [r3, #0x54]
	movs	r3, #1
	bl	func_080D30D4
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803AEBC, .-func_0803AEBC

@ ------------------------------------------------------------
@ func_0803B03C  @ ROM 0x03B03C  (190 bytes, 88 ins)  [Stan: func_0803B2A8 @ 0803B2A8]
@   refs: 0x080F11A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B03C
	.type func_0803B03C, %function
func_0803B03C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r4, r0, #0
	adds	r0, #0xe4
	ldrb	r2, [r0]
	lsls	r1, r2, #4
	ldr	r0, [pc, #0x18]
	adds	r1, r1, r0
	mov	sl, r1
	movs	r7, #0
	movs	r0, #0
	mov	r8, r0
	cmp	r2, #0
	beq	.L0803B064
	cmp	r2, #1
	beq	.L0803B070
.L0803B064:
	movs	r1, #2
	str	r1, [sp]
	b	.L0803B074
	.word	0x11A80000
	.byte	0x0F
	.byte	0x08
.L0803B070:
	movs	r0, #3
	str	r0, [sp]
.L0803B074:
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x18]
	bl	func_080D30C8
	str	r0, [sp, #4]
	ldr	r0, [r4]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x1c]
	bl	func_080D30C8
	str	r0, [sp, #8]
	adds	r0, r4, #0
	adds	r0, #0xe8
	ldr	r0, [r0]
	mov	sb, r0
	movs	r6, #0
	cmp	r6, sb
	bhs	.L0803B0EA
	adds	r4, #0xec
	lsls	r0, r7, #3
	mov	r1, sl
	adds	r5, r0, r1
.L0803B0A2:
	adds	r0, r4, #0
	bl	func_0805E634
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803B0B8
	adds	r0, r4, #0
	ldr	r1, [sp, #4]
	ldr	r2, [sp, #8]
	bl	func_0803B208
.L0803B0B8:
	movs	r0, #1
	add	r8, r0
	ldr	r1, [sp]
	cmp	r8, r1
	blo	.L0803B0D2
	adds	r5, #8
	adds	r7, #1
	cmp	r7, #1
	bls	.L0803B0CE
	mov	r5, sl
	movs	r7, #0
.L0803B0CE:
	movs	r0, #0
	mov	r8, r0
.L0803B0D2:
	ldr	r0, [r4, #0x14]
	ldr	r1, [r5]
	adds	r0, r0, r1
	str	r0, [r4, #0x14]
	ldr	r0, [r4, #0x18]
	ldr	r1, [r5, #4]
	adds	r0, r0, r1
	str	r0, [r4, #0x18]
	adds	r4, #0x1c
	adds	r6, #1
	cmp	r6, sb
	blo	.L0803B0A2
.L0803B0EA:
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803B03C, .-func_0803B03C

@ ------------------------------------------------------------
@ func_0803B0FC  @ ROM 0x03B0FC  (230 bytes, 111 ins)  [Stan: func_0803B368 @ 0803B368]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B0FC
	.type func_0803B0FC, %function
func_0803B0FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	mov	sb, r0
	str	r1, [sp, #0x14]
	adds	r0, #0xe8
	ldr	r0, [r0]
	lsrs	r3, r0, #1
	mov	r2, sb
	adds	r2, #0xe6
	ldrb	r1, [r2]
	cmp	r1, #0
	beq	.L0803B120
	cmp	r1, #1
	beq	.L0803B128
.L0803B120:
	movs	r4, #0
	mov	sl, r3
	movs	r0, #1
	b	.L0803B12E
.L0803B128:
	adds	r4, r3, #0
	mov	sl, r0
	movs	r0, #0
.L0803B12E:
	strb	r0, [r2]
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x18]
	bl	func_080D30C8
	str	r0, [sp, #0x18]
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x1c]
	bl	func_080D30C8
	str	r0, [sp, #0x1c]
	mov	r8, r4
	cmp	r8, sl
	bhs	.L0803B1D2
	mov	r0, sb
	adds	r0, #4
	str	r0, [sp, #0x20]
	lsls	r0, r4, #3
	subs	r0, r0, r4
	lsls	r0, r0, #2
	adds	r0, #0xf0
	mov	r1, sb
	adds	r7, r0, r1
	adds	r1, #0xd0
	str	r1, [sp, #0x24]
.L0803B168:
	ldrh	r1, [r7, #8]
	lsls	r1, r1, #2
	ldr	r0, [r7]
	adds	r0, r0, r1
	ldrh	r0, [r0]
	movs	r2, #0x12
	ldrsh	r6, [r7, r2]
	ldr	r1, [sp, #0x18]
	subs	r6, r6, r1
	adds	r6, #8
	movs	r2, #0xff
	ands	r6, r2
	subs	r6, #8
	movs	r1, #0x16
	ldrsh	r5, [r7, r1]
	ldr	r2, [sp, #0x1c]
	subs	r5, r5, r2
	adds	r5, #8
	movs	r1, #0xff
	ands	r5, r1
	subs	r5, #8
	lsls	r4, r0, #2
	adds	r4, r4, r0
	lsls	r4, r4, #3
	adds	r4, #4
	ldr	r2, [sp, #0x20]
	adds	r4, r2, r4
	adds	r0, r4, #0
	adds	r0, #0x20
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r2, sb
	ldr	r1, [r2]
	movs	r2, #0
	str	r2, [sp]
	str	r4, [sp, #4]
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	ldr	r0, [sp, #0x24]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x14]
	adds	r1, r6, #0
	adds	r2, r5, #0
	movs	r3, #0x55
	ldr	r4, [pc, #0x20]
	bl	func_080D30D4
	adds	r7, #0x1c
	movs	r1, #1
	add	r8, r1
	cmp	r8, sl
	blo	.L0803B168
.L0803B1D2:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x030004DC
	.size func_0803B0FC, .-func_0803B0FC

@ ------------------------------------------------------------
@ func_0803B1E8  @ ROM 0x03B1E8  (30 bytes, 14 ins)  [Stan: func_0803B454 @ 0803B454]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B1E8
	.type func_0803B1E8, %function
func_0803B1E8:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	ldm	r1!, {r5, r6, r7}
	stm	r0!, {r5, r6, r7}
	ldm	r1!, {r5, r6}
	stm	r0!, {r5, r6}
	adds	r0, r4, #0
	adds	r1, r2, #0
	adds	r2, r3, #0
	bl	func_0803B208
	adds	r0, r4, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803B1E8, .-func_0803B1E8

@ ------------------------------------------------------------
@ func_0803B208  @ ROM 0x03B208  (58 bytes, 24 ins)  [Stan: func_0803B474 @ 0803B474]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B208
	.type func_0803B208, %function
func_0803B208:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	adds	r5, r2, #0
	bl	func_080D099C
	movs	r1, #0xf0
	bl	func_080D0688
	adds	r4, r4, r0
	lsls	r4, r4, #0x10
	str	r4, [r6, #0x14]
	bl	func_080D099C
	movs	r1, #0xa0
	bl	func_080D0688
	adds	r5, r5, r0
	lsls	r5, r5, #0x10
	str	r5, [r6, #0x18]
	bl	func_080D099C
	movs	r1, #0x90
	ands	r1, r0
	adds	r1, #0x60
	strh	r1, [r6, #0x10]
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803B208, .-func_0803B208

@ ------------------------------------------------------------
@ func_0803B244  @ ROM 0x03B244  (40 bytes, 20 ins)  [Stan: func_0803B4B0 @ 0803B4B0]
@   refs: 0x080E6B28
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B244
	.type func_0803B244, %function
func_0803B244:
	push	{r4, lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r2]
	str	r1, [r2, #4]
	adds	r0, r2, #0
	adds	r0, #8
	movs	r1, #3
	movs	r4, #0
	movs	r3, #1
	rsbs	r3, r3, #0
.L0803B25A:
	strb	r4, [r0]
	adds	r0, #0x18
	subs	r1, #1
	cmp	r1, r3
	bne	.L0803B25A
	adds	r0, r2, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6B28
	.word	0xB088B5F0
	.word	0x1C0D1C06
	.word	0x18504904
	.word	0xD900280C
	.word	0x0080E0D7
	.word	0x18404902
	.word	0x46876800
	.word	0xFFFF00DF
	.word	0x0803B294
	.word	0x0803B2C8
	.word	0x0803B304
	.word	0x0803B33C
	.word	0x0803B3BC
	.word	0x0803B3C8
	.word	0x0803B3C8
	.word	0x0803B3C8
	.word	0x0803B3C8
	.word	0x0803B350
	.word	0x0803B364
	.word	0x0803B3E4
	.word	0x0803B3F0
	.word	0x0803B3FC
	.word	0x30146868
	.word	0xFC2CF7CE
	.word	0x28000600
	.word	0x6868D00C
	.word	0x18404903
	.word	0x07407800
	.word	0xDA052800
	.word	0xE08D4D01
	.word	0x000021C8
	.word	0x080F11D4
	.word	0x49036868
	.word	0xF7D31840
	.word	0x1C05F8E3
	.word	0x0000E083
	.word	0x00001BD8
	.word	0x30146868
	.word	0xFBFEF7CE
	.word	0x2800466F
	.word	0xF05FD003
	.word	0x1C05FC8B
	.word	0x4D07E000
	.word	0xF0981C28
	.word	0x1C04F807
	.word	0xD9002C1F
	.word	0x1C38241F
	.word	0x1C221C29
	.word	0xFF0CF097
	.word	0xE0731939
	.word	0x080F11E0
	.word	0x49036868
	.word	0xF05F1840
	.word	0x1C05FC73
	.word	0x0000E05D
	.word	0x00001C70
	.word	0x49036868
	.word	0xF7D31840
	.word	0x1C05F8B5
	.word	0x0000E053
	.word	0x00001BD8
	.word	0x49086868
	.word	0xF0641840
	.word	0x1C07FD27
	.word	0xD00B2F00
	.word	0x49046868
	.word	0xF0641840
	.word	0xF063FD1F
	.word	0x1C05F8C1
	.word	0x0000E03F
	.word	0x00001CD4
	.word	0x1C284D0A
	.word	0xFFCEF097
	.word	0x2C1F1C04
	.word	0x241FD900
	.word	0x1C294668
	.word	0xF0971C22
	.word	0x4669FED3
	.word	0x70071908
	.word	0x70302001
	.word	0xF0971D30
	.word	0xE043FF95
	.word	0x080F11E4
	.word	0x30146868
	.word	0xFB9CF7CE
	.word	0xE01E1C05
	.word	0x00512401
	.word	0x00C91889
	.word	0x48031949
	.word	0x46681809
	.word	0xFF82F097
	.word	0xE0237034
	.word	0xFFE81490
	.word	0x49016868
	.word	0x0000E00B
	.word	0x000021E0
	.word	0x49016868
	.word	0x0000E005
	.word	0x000021F0
	.word	0x21886868
	.word	0x18450189
	.word	0xF0971C28
	.word	0x1C04FF93
	.word	0xD9002C1F
	.word	0x4668241F
	.word	0x1C221C29
	.word	0xFE98F097
	.word	0x19014668
	.word	0x70082000
	.word	0x70302001
	.word	0x46691D30
	.word	0xFF58F097
	.word	0x4669E006
	.word	0x70082000
	.word	0x1D307030
	.word	0xFF50F097
	.word	0xB0081C30
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_0803B244, .-func_0803B244

@ ------------------------------------------------------------
@ func_0803B44C  @ ROM 0x03B44C  (66 bytes, 30 ins)  [Stan: func_0803B6B8 @ 0803B6B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B44C
	.type func_0803B44C, %function
func_0803B44C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	adds	r0, r5, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x14
	bls	.L0803B464
	movs	r4, #0x14
.L0803B464:
	mov	r0, sp
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D314C
	mov	r0, sp
	adds	r1, r0, r4
	movs	r0, #0
	strb	r0, [r1]
	lsls	r0, r6, #1
	adds	r0, r0, r6
	lsls	r0, r0, #3
	adds	r0, r0, r7
	adds	r0, #8
	mov	r1, sp
	bl	func_080D32E0
	add	sp, #0x18
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803B44C, .-func_0803B44C

@ ------------------------------------------------------------
@ func_0803B490  @ ROM 0x03B490  (22 bytes, 11 ins)  [Stan: func_0803B6FC @ 0803B6FC]
@   refs: 0x080E6B88
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B490
	.type func_0803B490, %function
func_0803B490:
	push	{r4, lr}
	ldr	r3, [pc, #0x14]
	str	r3, [r0]
	ldr	r4, [r1]
	movs	r3, #0
	str	r3, [r1]
	str	r4, [r0, #4]
	str	r2, [r0, #8]
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6B88
	.size func_0803B490, .-func_0803B490

@ ------------------------------------------------------------
@ func_0803B4AC  @ ROM 0x03B4AC  (270 bytes, 125 ins)  [Stan: func_0803B718 @ 0803B718]
@   refs: 0x080E4E0C, 0x080E6B48, 0x080E6B54, 0x080E6B68, 0x080E6B78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B4AC
	.type func_0803B4AC, %function
func_0803B4AC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r7, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xe9
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r5, r0, #0
	ldr	r0, [r4, #4]
	movs	r6, #0
	str	r6, [r4, #4]
	str	r0, [sp, #4]
	ldr	r4, [r4, #8]
	ldr	r0, [pc, #0xf0]
	str	r0, [r5]
	ldr	r0, [pc, #0xf0]
	adds	r1, r5, #0
	stm	r1!, {r0}
	adds	r0, r1, #0
	bl	func_0800844C
	adds	r0, r5, #0
	adds	r0, #0xc
	bl	func_0803EB08
	ldr	r0, [pc, #0xe0]
	str	r0, [r5, #8]
	movs	r0, #0xd6
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [pc, #0xdc]
	str	r0, [r1]
	ldr	r0, [pc, #0xdc]
	str	r0, [r5]
	movs	r0, #0xd7
	lsls	r0, r0, #2
	adds	r1, r5, r0
	ldr	r0, [sp, #4]
	str	r6, [sp, #4]
	str	r0, [r1]
	movs	r1, #0xd8
	lsls	r1, r1, #2
	adds	r0, r5, r1
	str	r4, [r0]
	adds	r1, #8
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	movs	r1, #0
	bl	func_08008B5C
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #1
	bl	func_08008B5C
	movs	r1, #0xdf
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_08008B5C
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #3
	bl	func_08008B5C
	movs	r1, #0xe1
	lsls	r1, r1, #2
	adds	r0, r5, r1
	movs	r1, #4
	bl	func_08008B5C
	movs	r1, #0xe2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	str	r6, [r0]
	str	r6, [r0, #4]
	adds	r1, #8
	adds	r0, r5, r1
	str	r6, [r0, #4]
	adds	r1, #8
	adds	r0, r5, r1
	movs	r2, #0
	strh	r6, [r0]
	adds	r1, #4
	adds	r0, r5, r1
	str	r6, [r0]
	movs	r0, #0xe8
	lsls	r0, r0, #2
	adds	r1, r5, r0
	movs	r0, #1
	strb	r0, [r1]
	ldr	r1, [pc, #0x54]
	adds	r0, r5, r1
	strb	r2, [r0]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L0803B592
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0803B592:
	str	r5, [sp]
	mov	r0, sp
	str	r0, [sp, #0xc]
	str	r5, [sp, #0x10]
	str	r6, [r0]
	str	r5, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0803B5B0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0803B5B0:
	adds	r0, r7, #0
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E0C
	.word	0x080E6B78
	.word	0x080E6B48
	.word	0x080E6B54
	.word	0x080E6B68
	.word	0x000003A1
	.size func_0803B4AC, .-func_0803B4AC

@ ------------------------------------------------------------
@ func_0803B5D4  @ ROM 0x03B5D4  (128 bytes, 61 ins)  [Stan: func_0803B840 @ 0803B840]
@   refs: 0x080F97D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B5D4
	.type func_0803B5D4, %function
func_0803B5D4:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	ldrh	r2, [r4, #0x1c]
	lsls	r2, r2, #0x11
	lsrs	r2, r2, #0x16
	adds	r2, #3
	ldr	r1, [pc, #0x70]
	adds	r0, r1, #0
	ands	r2, r0
	ldr	r0, [r4, #0x1c]
	lsls	r0, r0, #0xd
	lsrs	r0, r0, #0x1c
	lsls	r0, r0, #0xc
	orrs	r2, r0
	lsls	r0, r2, #0x10
	orrs	r2, r0
	ldrb	r1, [r4, #0x1c]
	lsls	r1, r1, #0x1b
	lsrs	r1, r1, #0x10
	movs	r5, #0xc0
	lsls	r5, r5, #0x13
	adds	r1, r1, r5
	str	r2, [sp, #0xc]
	add	r0, sp, #0xc
	ldr	r2, [pc, #0x50]
	bl	func_080D2F04
	ldrb	r0, [r4, #0x1c]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x10
	adds	r0, r0, r5
	ldr	r1, [r4, #0xc]
	ldr	r3, [r4, #0x14]
	ldr	r2, [r4, #0x18]
	str	r2, [sp]
	ldrh	r2, [r4, #0x1c]
	lsls	r2, r2, #0x11
	lsrs	r2, r2, #0x16
	str	r2, [sp, #4]
	ldr	r2, [r4, #0x1c]
	lsls	r2, r2, #0xd
	lsrs	r2, r2, #0x1c
	str	r2, [sp, #8]
	movs	r2, #0
	bl	func_080510AC
	ldr	r1, [r4, #0x1c]
	lsls	r1, r1, #0xd
	lsrs	r1, r1, #0x1c
	ldr	r0, [pc, #0x20]
	ldr	r0, [r0]
	lsls	r1, r1, #5
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	adds	r1, r1, r2
	movs	r2, #8
	bl	func_080D2F04
	movs	r0, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x000003FF
	.word	0x010000A0
	.word	0x080F97D4
	.size func_0803B5D4, .-func_0803B5D4

@ ------------------------------------------------------------
@ func_0803B660  @ ROM 0x03B660  (430 bytes, 215 ins)  [Stan: func_0803B8CC @ 0803B8CC]
@   refs: 0x080E4FF4, 0x080E5018, 0x080E6B98, 0x080E6BA8, 0x080F97CC, 0x080F97D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B660
	.type func_0803B660, %function
func_0803B660:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	mov	ip, r0
	ldr	r0, [sp, #0x2c]
	ldr	r5, [sp, #0x30]
	ldr	r4, [sp, #0x34]
	ldr	r6, [sp, #0x38]
	movs	r7, #0
	mov	sb, r7
	mov	r7, ip
	strh	r1, [r7]
	strh	r2, [r7, #2]
	strh	r3, [r7, #4]
	strh	r0, [r7, #6]
	movs	r0, #3
	ands	r5, r0
	ldrb	r0, [r7, #8]
	movs	r1, #4
	rsbs	r1, r1, #0
	mov	r8, r1
	mov	r2, r8
	ands	r2, r0
	orrs	r2, r5
	adds	r0, r4, #0
	movs	r7, #0x1f
	ands	r0, r7
	lsls	r0, r0, #2
	subs	r1, #0x79
	ands	r2, r1
	orrs	r2, r0
	mov	r8, r2
	mov	r0, ip
	strb	r2, [r0, #8]
	lsrs	r1, r4, #3
	movs	r0, #3
	ands	r1, r0
	lsls	r1, r1, #7
	mov	r2, ip
	ldrh	r0, [r2, #8]
	ldr	r3, [pc, #0x158]
	ands	r3, r0
	orrs	r3, r1
	strh	r3, [r2, #8]
	movs	r0, #7
	ands	r4, r0
	lsls	r4, r4, #6
	adds	r4, #0x14
	ldr	r7, [pc, #0x14c]
	str	r7, [sp]
	lsls	r4, r4, #9
	ldr	r5, [r2, #8]
	ldr	r0, [pc, #0x148]
	ands	r5, r0
	orrs	r5, r4
	str	r5, [r2, #8]
	movs	r0, #0xf
	ands	r6, r0
	lsls	r6, r6, #3
	ldrb	r0, [r2, #0xa]
	movs	r1, #0x79
	rsbs	r1, r1, #0
	mov	sl, r1
	mov	r2, sl
	ands	r2, r0
	orrs	r2, r6
	mov	sl, r2
	mov	r6, ip
	strb	r2, [r6, #0xa]
	movs	r0, #0xff
	ldr	r1, [sp, #0x3c]
	ands	r1, r0
	lsls	r1, r1, #7
	ldrh	r2, [r6, #0xa]
	ldr	r0, [pc, #0x120]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r6, #0xa]
	ldrb	r1, [r6, #0xb]
	movs	r0, #0x7f
	ands	r0, r1
	strb	r0, [r6, #0xb]
	ldrb	r1, [r6, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r6, #0xc]
	movs	r7, #0
	strb	r7, [r6, #0xd]
	mov	r2, ip
	adds	r2, #0x10
	mov	r0, sb
	str	r0, [r6, #0x10]
	str	r0, [r2, #4]
	ldr	r0, [pc, #0xfc]
	str	r0, [r2, #8]
	adds	r1, r2, #0
	adds	r1, #0x10
	str	r1, [r2, #0xc]
	mov	r6, sb
	str	r6, [r1, #4]
	ldr	r0, [pc, #0xf0]
	str	r0, [r1, #8]
	mov	r0, ip
	adds	r0, #0x1c
	str	r0, [r2, #0x10]
	str	r1, [r2, #0x14]
	lsls	r3, r3, #0x17
	lsrs	r3, r3, #0x1e
	lsls	r5, r5, #0xd
	lsrs	r7, r5, #0x16
	lsls	r3, r3, #9
	adds	r2, r3, r7
	ldr	r0, [pc, #0xdc]
	ldr	r0, [r0]
	lsrs	r5, r0, #5
	movs	r4, #0
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L0803B758
	movs	r4, #1
.L0803B758:
	mov	r1, ip
	adds	r1, #0x2c
	ldr	r0, [pc, #0xcc]
	ldr	r3, [r0]
	lsls	r2, r2, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	mov	r6, sb
	mov	r0, ip
	str	r6, [r0, #0x2c]
	str	r6, [r1, #4]
	ldr	r0, [pc, #0xbc]
	str	r0, [r1, #8]
	str	r3, [r1, #0xc]
	str	r2, [r1, #0x10]
	strb	r5, [r1, #0x14]
	strb	r4, [r1, #0x15]
	movs	r2, #0
	strb	r2, [r1, #0x16]
	mov	r6, ip
	movs	r1, #0
	ldrsh	r0, [r6, r1]
	cmp	r0, #0
	bge	.L0803B78C
	adds	r0, #7
.L0803B78C:
	asrs	r0, r0, #3
	str	r0, [sp, #4]
	mov	r2, ip
	movs	r0, #2
	ldrsh	r6, [r2, r0]
	cmp	r6, #0
	bge	.L0803B79C
	adds	r6, #7
.L0803B79C:
	asrs	r6, r6, #3
	str	r6, [sp, #8]
	mov	r1, ip
	ldrh	r4, [r1, #4]
	lsrs	r4, r4, #3
	ldrh	r1, [r1, #6]
	lsrs	r1, r1, #3
	mov	r2, r8
	lsls	r3, r2, #0x19
	lsrs	r3, r3, #0x1b
	mov	r6, sl
	lsls	r5, r6, #0x19
	mov	r2, ip
	adds	r2, #0x44
	mov	r0, sb
	mov	r6, ip
	str	r0, [r6, #0x44]
	str	r0, [r2, #4]
	ldr	r0, [pc, #0x70]
	str	r0, [r2, #8]
	ldr	r0, [sp, #4]
	str	r0, [r2, #0xc]
	ldr	r6, [sp, #8]
	str	r6, [r2, #0x10]
	str	r4, [r2, #0x14]
	str	r1, [r2, #0x18]
	movs	r0, #0x1f
	ands	r3, r0
	ldrb	r1, [r2, #0x1c]
	subs	r0, #0x3f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r2, #0x1c]
	ldr	r1, [sp]
	ands	r7, r1
	lsls	r3, r7, #5
	ldrh	r1, [r2, #0x1c]
	ldr	r0, [pc, #0x50]
	ands	r0, r1
	orrs	r0, r3
	strh	r0, [r2, #0x1c]
	lsrs	r5, r5, #0x1c
	lsls	r5, r5, #0xf
	ldr	r0, [r2, #0x1c]
	ldr	r1, [pc, #0x44]
	ands	r0, r1
	orrs	r0, r5
	str	r0, [r2, #0x1c]
	mov	r0, ip
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFE7F
	.word	0x000003FF
	.word	0xFFF801FF
	.word	0xFFFF807F
	.word	0x080E4FF4
	.word	0x080E5018
	.word	0x080F97D0
	.word	0x080F97CC
	.word	0x080E6BA8
	.word	0x080E6B98
	.word	0xFFFF801F
	.word	0xFFF87FFF
	.size func_0803B660, .-func_0803B660

@ ------------------------------------------------------------
@ func_0803B840  @ ROM 0x03B840  (586 bytes, 285 ins)  [Stan: func_0803BAAC @ 0803BAAC]
@   refs: 0x08083F40
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803B840
	.type func_0803B840, %function
func_0803B840:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r7, r0, #0
	mov	sb, r1
	adds	r4, r2, #0
	mov	sl, r3
	ldrb	r2, [r7, #0xb]
	lsrs	r1, r2, #7
	ldrb	r0, [r7, #0xc]
	movs	r3, #0x7f
	ands	r0, r3
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #1
	beq	.L0803B870
	cmp	r0, #1
	ble	.L0803B8AC
	cmp	r0, #2
	beq	.L0803B890
	b	.L0803B8AC
.L0803B870:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #8
	bls	.L0803B88C
	movs	r0, #0x80
	orrs	r0, r2
	strb	r0, [r7, #0xb]
	ldrb	r1, [r7, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r7, #0xc]
	b	.L0803B8AC
.L0803B88C:
	adds	r0, #1
	b	.L0803B8AA
.L0803B890:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #0
	bne	.L0803B8A8
	adds	r0, r3, #0
	ands	r0, r2
	strb	r0, [r7, #0xb]
	ldrb	r1, [r7, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7, #0xc]
	b	.L0803B8AC
.L0803B8A8:
	subs	r0, #1
.L0803B8AA:
	strb	r0, [r7, #0xd]
.L0803B8AC:
	adds	r3, r7, #0
	adds	r3, #0x10
	movs	r2, #0
	adds	r1, r3, #0
	adds	r1, #0x10
	ldr	r0, [r3, #0xc]
	cmp	r0, r1
	bne	.L0803B8BE
	movs	r2, #1
.L0803B8BE:
	cmp	r2, #0
	bne	.L0803B8CE
	ldr	r0, [r4, #8]
	ldr	r2, [r0, #0x1c]
	adds	r0, r4, #0
	adds	r1, r3, #0
	bl	func_080D30CC
.L0803B8CE:
	ldrb	r0, [r7, #0xb]
	lsrs	r0, r0, #7
	ldrb	r1, [r7, #0xc]
	movs	r2, #0x7f
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r0
	cmp	r1, #0
	bne	.L0803B8E2
	b	.L0803BA3C
.L0803B8E2:
	movs	r0, #0
	mov	r8, r0
	ldrb	r4, [r7, #8]
	lsls	r2, r4, #0x1e
	lsrs	r2, r2, #0x1e
	movs	r0, #0x80
	lsls	r0, r0, #1
	lsls	r0, r2
	movs	r3, #0x80
	lsls	r3, r3, #6
	adds	r1, r3, #0
	orrs	r0, r1
	mov	r5, sb
	ldrh	r1, [r5]
	orrs	r0, r1
	strh	r0, [r5]
	lsls	r3, r2, #1
	lsls	r2, r2, #2
	mov	r5, sp
	ldrh	r1, [r7, #8]
	lsls	r1, r1, #0x17
	lsrs	r1, r1, #0x1e
	lsls	r1, r1, #2
	lsls	r0, r4, #0x19
	lsrs	r0, r0, #0x1b
	lsls	r0, r0, #8
	orrs	r1, r0
	movs	r0, #0x40
	orrs	r1, r0
	strh	r1, [r5]
	adds	r3, #8
	add	r3, sb
	strh	r1, [r3]
	mov	r0, sp
	mov	r1, r8
	strh	r1, [r0]
	adds	r0, r2, #0
	adds	r0, #0x10
	add	r0, sb
	strh	r1, [r0]
	mov	r1, sp
	ldrh	r5, [r7, #2]
	rsbs	r0, r5, #0
	strh	r0, [r1]
	adds	r2, #0x12
	add	r2, sb
	strh	r0, [r2]
	ldrb	r6, [r7, #0xd]
	strb	r4, [r1, #4]
	cmp	r6, #8
	bls	.L0803B970
	mov	r3, sp
	ldrh	r0, [r7]
	lsls	r2, r0, #8
	ldrh	r1, [r7, #4]
	adds	r0, r0, r1
	orrs	r2, r0
	strh	r2, [r3]
	mov	r0, sb
	adds	r0, #0x40
	strh	r2, [r0]
	mov	r2, sp
	lsls	r1, r5, #8
	ldrh	r0, [r7, #6]
	adds	r0, r5, r0
	orrs	r1, r0
	strh	r1, [r2]
	mov	r0, sb
	adds	r0, #0x44
	strh	r1, [r0]
	b	.L0803B9D8
.L0803B970:
	ldrh	r4, [r7, #6]
	adds	r0, r4, #0
	muls	r0, r6, r0
	movs	r1, #9
	bl	func_080D0692
	mov	r8, r0
	movs	r2, #2
	ldrsh	r5, [r7, r2]
	adds	r4, r5, r4
	adds	r5, r5, r4
	lsrs	r0, r5, #0x1f
	adds	r5, r5, r0
	asrs	r5, r5, #1
	mov	r3, r8
	lsrs	r0, r3, #0x1f
	add	r0, r8
	asrs	r0, r0, #1
	subs	r5, r5, r0
	ldrh	r4, [r7, #4]
	adds	r0, r4, #0
	muls	r0, r6, r0
	movs	r1, #9
	bl	func_080D0692
	movs	r1, #0
	ldrsh	r2, [r7, r1]
	adds	r4, r2, r4
	adds	r2, r2, r4
	lsrs	r1, r2, #0x1f
	adds	r2, r2, r1
	asrs	r2, r2, #1
	lsrs	r1, r0, #0x1f
	adds	r1, r0, r1
	asrs	r1, r1, #1
	subs	r2, r2, r1
	mov	r3, sp
	lsls	r1, r2, #8
	adds	r2, r2, r0
	orrs	r1, r2
	strh	r1, [r3]
	mov	r0, sb
	adds	r0, #0x40
	strh	r1, [r0]
	mov	r1, sp
	lsls	r0, r5, #8
	add	r5, r8
	orrs	r0, r5
	strh	r0, [r1]
	mov	r1, sb
	adds	r1, #0x44
	strh	r0, [r1]
.L0803B9D8:
	mov	r0, sp
	movs	r1, #0x3f
	strh	r1, [r0]
	mov	r3, sb
	adds	r3, #0x48
	strh	r1, [r3]
	mov	r2, sp
	ldrb	r4, [r2, #4]
	lsls	r0, r4, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r4, #1
	lsls	r4, r0
	bics	r1, r4
	strh	r1, [r2]
	mov	r0, sb
	adds	r0, #0x4a
	strh	r1, [r0]
	ldrh	r0, [r7, #0xa]
	lsls	r0, r0, #0x11
	lsrs	r2, r0, #0x18
	cmp	r2, #2
	bne	.L0803BA14
	ldrh	r0, [r3]
	movs	r1, #0x20
	orrs	r0, r1
	strh	r0, [r3]
	ldr	r0, [pc, #0x28]
	orrs	r4, r0
	mov	r5, sb
	str	r4, [r5, #0x50]
.L0803BA14:
	cmp	r2, #1
	bne	.L0803BA6C
	adds	r3, r7, #0
	adds	r3, #0x2c
	ldr	r1, [r7, #0x2c]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803BA6C
	mov	r1, sl
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	mov	r0, sl
	adds	r1, r3, #0
	bl	func_080D30CC
	b	.L0803BA6C
	.word	0x3F400000
	.byte	0x08
	.byte	0x08
.L0803BA3C:
	ldrb	r0, [r7, #8]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #0x80
	lsls	r1, r1, #1
	lsls	r1, r0
	mov	r2, sb
	ldrh	r0, [r2]
	bics	r0, r1
	strh	r0, [r2]
	adds	r3, r7, #0
	adds	r3, #0x2c
	ldr	r1, [r7, #0x2c]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803BA6C
	mov	r4, sl
	ldr	r0, [r4, #8]
	ldr	r2, [r0, #0x14]
	mov	r0, sl
	adds	r1, r3, #0
	bl	func_080D30CC
.L0803BA6C:
	ldrb	r1, [r7, #0xb]
	lsrs	r1, r1, #7
	ldrb	r0, [r7, #0xc]
	movs	r2, #0x7f
	ands	r0, r2
	lsls	r0, r0, #1
	orrs	r0, r1
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803B840, .-func_0803B840

@ ------------------------------------------------------------
@ func_0803BA8C  @ ROM 0x03BA8C  (102 bytes, 49 ins)  [Stan: func_0803BCF8 @ 0803BCF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BA8C
	.type func_0803BA8C, %function
func_0803BA8C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	ldrb	r0, [r4, #0xb]
	lsrs	r0, r0, #7
	ldrb	r1, [r4, #0xc]
	movs	r2, #0x7f
	ands	r1, r2
	lsls	r5, r1, #1
	orrs	r5, r0
	cmp	r5, #0
	bne	.L0803BAC6
	ldrh	r0, [r4, #0xa]
	lsls	r0, r0, #0x11
	lsrs	r0, r0, #0x18
	adds	r6, r4, #0
	adds	r6, #0x10
	cmp	r0, #1
	beq	.L0803BABA
	adds	r1, r4, #0
	adds	r1, #0x2c
	adds	r0, r6, #0
	bl	func_08009948
.L0803BABA:
	adds	r1, r4, #0
	adds	r1, #0x44
	adds	r0, r6, #0
	bl	func_08009948
	strb	r5, [r4, #0xd]
.L0803BAC6:
	ldrb	r3, [r4, #0xb]
	lsrs	r0, r3, #7
	ldrb	r1, [r4, #0xc]
	movs	r2, #0x7f
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r0
	cmp	r1, #0
	blt	.L0803BAEC
	cmp	r1, #2
	bgt	.L0803BAEC
	movs	r0, #0x80
	orrs	r0, r3
	strb	r0, [r4, #0xb]
	ldrb	r1, [r4, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r4, #0xc]
.L0803BAEC:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0803BA8C, .-func_0803BA8C

@ ------------------------------------------------------------
@ func_0803BAF4  @ ROM 0x03BAF4  (40 bytes, 19 ins)  [Stan: func_0803BD60 @ 0803BD60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BAF4
	.type func_0803BAF4, %function
func_0803BAF4:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0803BA8C
	ldrb	r0, [r4, #0xb]
	movs	r1, #0x80
	orrs	r0, r1
	strb	r0, [r4, #0xb]
	ldrb	r1, [r4, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r4, #0xc]
	movs	r0, #9
	strb	r0, [r4, #0xd]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803BAF4, .-func_0803BAF4

@ ------------------------------------------------------------
@ func_0803BB1C  @ ROM 0x03BB1C  (48 bytes, 24 ins)  [Stan: func_0803BD88 @ 0803BD88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BB1C
	.type func_0803BB1C, %function
func_0803BB1C:
	push	{r4, lr}
	adds	r2, r0, #0
	ldrb	r3, [r2, #0xb]
	lsrs	r1, r3, #7
	ldrb	r0, [r2, #0xc]
	movs	r4, #0x7f
	ands	r0, r4
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #0
	beq	.L0803BB46
	adds	r0, r4, #0
	ands	r0, r3
	strb	r0, [r2, #0xb]
	ldrb	r1, [r2, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	movs	r1, #1
	orrs	r0, r1
	strb	r0, [r2, #0xc]
.L0803BB46:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803BB1C, .-func_0803BB1C

@ ------------------------------------------------------------
@ func_0803BB4C  @ ROM 0x03BB4C  (44 bytes, 22 ins)  [Stan: func_0803BDB8 @ 0803BDB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BB4C
	.type func_0803BB4C, %function
func_0803BB4C:
	push	{r4, lr}
	adds	r2, r0, #0
	ldrb	r3, [r2, #0xb]
	lsrs	r1, r3, #7
	ldrb	r0, [r2, #0xc]
	movs	r4, #0x7f
	ands	r0, r4
	lsls	r0, r0, #1
	orrs	r0, r1
	cmp	r0, #0
	beq	.L0803BB72
	adds	r0, r4, #0
	ands	r0, r3
	strb	r0, [r2, #0xb]
	ldrb	r1, [r2, #0xc]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r2, #0xc]
.L0803BB72:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x80428001
	.word	0x00004770
	.size func_0803BB4C, .-func_0803BB4C

@ ------------------------------------------------------------
@ func_0803BB80  @ ROM 0x03BB80  (16 bytes, 8 ins)  [Stan: func_0803BDEC @ 0803BDEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BB80
	.type func_0803BB80, %function
func_0803BB80:
	ldrh	r3, [r0]
	adds	r3, r3, r1
	strh	r3, [r0]
	ldrh	r1, [r0, #2]
	adds	r1, r1, r2
	strh	r1, [r0, #2]
	bx	lr
	movs	r0, r0
	.size func_0803BB80, .-func_0803BB80

@ ------------------------------------------------------------
@ func_0803BB90  @ ROM 0x03BB90  (80 bytes, 38 ins)  [Stan: func_0803BDFC @ 0803BDFC]
@   refs: 0x080E6BB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BB90
	.type func_0803BB90, %function
func_0803BB90:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	adds	r4, r0, #0
	mov	r8, r1
	mov	sb, r2
	mov	sl, r3
	ldr	r5, [sp, #0x34]
	ldr	r6, [sp, #0x38]
	ldr	r7, [sp, #0x3c]
	ldr	r0, [pc, #0x34]
	str	r0, [r4, #4]
	movs	r0, #0x64
	bl	func_080005D4
	str	r5, [sp]
	str	r6, [sp, #4]
	str	r7, [sp, #8]
	ldr	r1, [sp, #0x40]
	str	r1, [sp, #0xc]
	ldr	r1, [sp, #0x44]
	str	r1, [sp, #0x10]
	mov	r1, r8
	mov	r2, sb
	mov	r3, sl
	bl	func_0803B660
	str	r0, [r4]
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6BB8
	.size func_0803BB90, .-func_0803BB90

@ ------------------------------------------------------------
@ func_0803BBE4  @ ROM 0x03BBE4  (72 bytes, 31 ins)  [Stan: func_0803BE50 @ 0803BE50]
@   refs: 0x080E6BB8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BBE4
	.type func_0803BBE4, %function
func_0803BBE4:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x40]
	str	r0, [r5, #4]
	ldr	r4, [r5]
	cmp	r4, #0
	beq	.L0803BC18
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #2
	bl	func_080098B4
	adds	r0, r4, #0
	adds	r0, #0x2c
	movs	r1, #2
	bl	func_080098B4
	adds	r0, r4, #0
	adds	r0, #0x10
	movs	r1, #2
	bl	func_080098E4
	adds	r0, r4, #0
	bl	func_08000608
.L0803BC18:
	movs	r0, #1
	ands	r0, r6
	cmp	r0, #0
	beq	.L0803BC26
	adds	r0, r5, #0
	bl	func_08000608
.L0803BC26:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E6BB8
	.size func_0803BBE4, .-func_0803BBE4

@ ------------------------------------------------------------
@ func_0803BC30  @ ROM 0x03BC30  (20 bytes, 10 ins)  [Stan: func_0803BE9C @ 0803BE9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC30
	.type func_0803BC30, %function
func_0803BC30:
	ldr	r0, [r0]
	ldrb	r2, [r0, #0xb]
	lsrs	r2, r2, #7
	ldrb	r0, [r0, #0xc]
	movs	r1, #0x7f
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	bx	lr
	movs	r0, r0
	.size func_0803BC30, .-func_0803BC30

@ ------------------------------------------------------------
@ func_0803BC44  @ ROM 0x03BC44  (12 bytes, 5 ins)  [Stan: func_0803BEB0 @ 0803BEB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC44
	.type func_0803BC44, %function
func_0803BC44:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803B840
	pop	{r1}
	bx	r1
	.size func_0803BC44, .-func_0803BC44

@ ------------------------------------------------------------
@ func_0803BC50  @ ROM 0x03BC50  (12 bytes, 5 ins)  [Stan: func_0803BEBC @ 0803BEBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC50
	.type func_0803BC50, %function
func_0803BC50:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BA8C
	pop	{r0}
	bx	r0
	.size func_0803BC50, .-func_0803BC50

@ ------------------------------------------------------------
@ func_0803BC5C  @ ROM 0x03BC5C  (12 bytes, 5 ins)  [Stan: func_0803BEC8 @ 0803BEC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC5C
	.type func_0803BC5C, %function
func_0803BC5C:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BAF4
	pop	{r0}
	bx	r0
	.size func_0803BC5C, .-func_0803BC5C

@ ------------------------------------------------------------
@ func_0803BC68  @ ROM 0x03BC68  (12 bytes, 5 ins)  [Stan: func_0803BED4 @ 0803BED4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC68
	.type func_0803BC68, %function
func_0803BC68:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BB1C
	pop	{r0}
	bx	r0
	.size func_0803BC68, .-func_0803BC68

@ ------------------------------------------------------------
@ func_0803BC74  @ ROM 0x03BC74  (12 bytes, 5 ins)  [Stan: func_0803BEE0 @ 0803BEE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC74
	.type func_0803BC74, %function
func_0803BC74:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BB4C
	pop	{r0}
	bx	r0
	.size func_0803BC74, .-func_0803BC74

@ ------------------------------------------------------------
@ func_0803BC80  @ ROM 0x03BC80  (8 bytes, 4 ins)  [Stan: func_0803BEEC @ 0803BEEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC80
	.type func_0803BC80, %function
func_0803BC80:
	ldr	r0, [r0]
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	bx	lr
	.size func_0803BC80, .-func_0803BC80

@ ------------------------------------------------------------
@ func_0803BC88  @ ROM 0x03BC88  (8 bytes, 4 ins)  [Stan: func_0803BEF4 @ 0803BEF4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC88
	.type func_0803BC88, %function
func_0803BC88:
	ldr	r0, [r0]
	movs	r1, #2
	ldrsh	r0, [r0, r1]
	bx	lr
	.size func_0803BC88, .-func_0803BC88

@ ------------------------------------------------------------
@ func_0803BC90  @ ROM 0x03BC90  (12 bytes, 5 ins)  [Stan: func_0803BEFC @ 0803BEFC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC90
	.type func_0803BC90, %function
func_0803BC90:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BB78
	pop	{r0}
	bx	r0
	.size func_0803BC90, .-func_0803BC90

@ ------------------------------------------------------------
@ func_0803BC9C  @ ROM 0x03BC9C  (12 bytes, 5 ins)  [Stan: func_0803BF08 @ 0803BF08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BC9C
	.type func_0803BC9C, %function
func_0803BC9C:
	push	{lr}
	ldr	r0, [r0]
	bl	func_0803BB80
	pop	{r0}
	bx	r0
	.word	0x9C05B5F0
	.word	0x9E066184
	.word	0x9F089D07
	.word	0x60042400
	.word	0x4C106044
	.word	0x60C16084
	.word	0x61436102
	.word	0x400E211F
	.word	0x21207F02
	.word	0x40114249
	.word	0x77014331
	.word	0x1C114A0A
	.word	0x016D400D
	.word	0x49098B82
	.word	0x43294011
	.word	0x210F8381
	.word	0x03FB400F
	.word	0x4A0669C1
	.word	0x43194011
	.word	0xBCF061C1
	.word	0x4708BC02
	.word	0x080E6B98
	.word	0x000003FF
	.word	0xFFFF801F
	.word	0xFFF87FFF
	.size func_0803BC9C, .-func_0803BC9C

@ ------------------------------------------------------------
@ func_0803BD0C  @ ROM 0x03BD0C  (72 bytes, 33 ins)  [Stan: func_0803BF78 @ 0803BF78]
@   refs: 0x080E6BE4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BD0C
	.type func_0803BD0C, %function
func_0803BD0C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x14
	adds	r4, r0, #0
	ldr	r5, [sp, #0x24]
	ldr	r6, [sp, #0x28]
	movs	r0, #0x18
	str	r0, [sp]
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #0xc]
	str	r5, [sp, #0x10]
	adds	r0, r4, #0
	movs	r1, #0
	movs	r2, #0x88
	movs	r3, #0xf0
	bl	func_0803BB90
	ldr	r0, [pc, #0x24]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x24]
	bl	func_080005D4
	bl	func_080E0234
	str	r0, [r4, #8]
	movs	r0, #0
	strb	r6, [r4, #0xc]
	strb	r0, [r4, #0xd]
	movs	r0, #1
	strb	r0, [r4, #0xe]
	strb	r0, [r4, #0xf]
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E6BE4
	.word	0x0000041C
	.size func_0803BD0C, .-func_0803BD0C

@ ------------------------------------------------------------
@ func_0803BD5C  @ ROM 0x03BD5C  (36 bytes, 16 ins)  [Stan: func_0803BFC8 @ 0803BFC8]
@   refs: 0x080E6BE4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BD5C
	.type func_0803BD5C, %function
func_0803BD5C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #4]
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L0803BD72
	movs	r1, #3
	bl	func_080E03D8
.L0803BD72:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0803BBE4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6BE4
	.word	0xB083B530
	.word	0x9D079C06
	.word	0x95019400
	.word	0x94022400
	.word	0xF812F000
	.word	0xBC30B003
	.word	0x4708BC02
	.size func_0803BD5C, .-func_0803BD5C

@ ------------------------------------------------------------
@ func_0803BDA0  @ ROM 0x03BDA0  (28 bytes, 13 ins)  [Stan: func_0803C00C @ 0803C00C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BDA0
	.type func_0803BDA0, %function
func_0803BDA0:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	ldr	r4, [sp, #0x1c]
	ldr	r5, [sp, #0x20]
	ldr	r6, [sp, #0x24]
	str	r4, [sp]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	bl	func_0803BDBC
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803BDA0, .-func_0803BDA0

@ ------------------------------------------------------------
@ func_0803BDBC  @ ROM 0x03BDBC  (1264 bytes, 587 ins)  [Stan: func_0803C028 @ 0803C028]
@   refs: 0x080F1290
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803BDBC
	.type func_0803BDBC, %function
func_0803BDBC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x74
	adds	r7, r0, #0
	adds	r4, r1, #0
	str	r2, [sp, #0x44]
	adds	r1, r3, #0
	ldr	r3, [sp, #0x98]
	ldr	r5, [sp, #0x9c]
	ldr	r2, [sp, #0x94]
	bl	func_0803BC44
	str	r0, [sp, #0x48]
	cmp	r0, #0
	bge	.L0803BDE2
	b	.L0803C29A
.L0803BDE2:
	cmp	r0, #2
	bgt	.L0803BDE8
	b	.L0803C29A
.L0803BDE8:
	cmp	r0, #3
	beq	.L0803BDEE
	b	.L0803C29A
.L0803BDEE:
	movs	r0, #0
	str	r0, [sp, #0x4c]
	ldrb	r0, [r7, #0xf]
	cmp	r0, #0
	beq	.L0803BE70
	ldrh	r3, [r4, #8]
	adds	r2, r3, #0
	lsls	r1, r2, #0x1a
	lsrs	r1, r1, #0x1f
	lsls	r0, r2, #0x1b
	lsrs	r0, r0, #0x1f
	orrs	r1, r0
	cmp	r1, #0
	beq	.L0803BE5C
	movs	r0, #0x20
	ands	r0, r2
	cmp	r0, #0
	beq	.L0803BE20
	ldrb	r0, [r7, #0xc]
	cmp	r0, #0
	bne	.L0803BE1C
	movs	r0, #6
	b	.L0803BE38
.L0803BE1C:
	subs	r0, #1
	b	.L0803BE38
.L0803BE20:
	movs	r0, #0x10
	ands	r2, r0
	cmp	r2, #0
	beq	.L0803BE3A
	ldrb	r0, [r7, #0xc]
	cmp	r0, #6
	bne	.L0803BE36
	add	r1, sp, #0x4c
	ldrb	r1, [r1]
	strb	r1, [r7, #0xc]
	b	.L0803BE3A
.L0803BE36:
	adds	r0, #1
.L0803BE38:
	strb	r0, [r7, #0xc]
.L0803BE3A:
	cmp	r5, #0
	beq	.L0803BE46
	adds	r0, r5, #0
	movs	r1, #0xcb
	bl	func_08008B74
.L0803BE46:
	ldr	r0, [pc, #0x10]
	ldrb	r1, [r7, #0xc]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r1, [r1]
	str	r1, [sp, #0x4c]
	movs	r0, #0x14
	strb	r0, [r7, #0xe]
	b	.L0803BE70
	.word	0x080F1290
.L0803BE5C:
	movs	r0, #1
	ands	r3, r0
	cmp	r3, #0
	beq	.L0803BE70
	cmp	r5, #0
	beq	.L0803BE70
	adds	r0, r5, #0
	movs	r1, #0xc5
	bl	func_08008B74
.L0803BE70:
	ldrb	r0, [r7, #0xd]
	cmp	r0, #0
	beq	.L0803BED6
	ldr	r4, [r7, #8]
	ldr	r0, [r4, #0x50]
	ldr	r1, [r0, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0x2c]
	lsls	r2, r2, #2
	ldr	r0, [r0, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	ldr	r5, [sp, #0x14]
	adds	r0, r4, #0
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r2, r0, #0
	add	r1, sp, #0x14
	ldr	r0, [sp, #0x14]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803BEAA
	ldrh	r3, [r1, #4]
.L0803BEAA:
	adds	r1, r4, #0
	adds	r1, #0x38
	lsls	r0, r2, #5
	ldr	r2, [pc, #0x3b0]
	adds	r0, r0, r2
	str	r5, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r3, [r1, #0x14]
	ldr	r3, [sp, #0x94]
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r3, #0
	bl	func_080D30CC
	ldr	r1, [pc, #0x3a0]
	ldrb	r0, [r7, #0xc]
	lsls	r0, r0, #2
	adds	r0, r0, r1
	ldr	r0, [r0]
	str	r0, [sp, #0x4c]
	movs	r0, #0
	strb	r0, [r7, #0xd]
.L0803BED6:
	ldrb	r0, [r7, #0xe]
	subs	r0, #1
	strb	r0, [r7, #0xe]
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803BEE6
	movs	r0, #0x28
	strb	r0, [r7, #0xe]
.L0803BEE6:
	ldrb	r0, [r7, #0xe]
	cmp	r0, #0x13
	bhi	.L0803BFE2
	ldr	r0, [r7, #8]
	ldrb	r1, [r7, #0xc]
	lsls	r1, r1, #4
	adds	r1, #0x10
	mov	r8, r1
	ldr	r4, [r0, #0x50]
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r6, r4, #0
	mov	sb, r0
	adds	r5, r6, #0
	adds	r5, #0x20
	adds	r0, r5, #0
	bl	func_0805E634
	adds	r4, r0, #0
	lsls	r4, r4, #0x1e
	lsrs	r4, r4, #0x1f
	ldr	r1, [r6, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	cmp	r4, #0
	beq	.L0803BF62
	ldr	r4, [sp, #0xc]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0xc
	ldr	r0, [sp, #0xc]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803BF46
	ldrh	r3, [r1, #4]
.L0803BF46:
	adds	r1, r6, #0
	adds	r1, #8
	lsls	r0, r2, #5
	ldr	r5, [pc, #0x31c]
	adds	r0, r0, r5
	str	r4, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r3, [r1, #0x14]
	ldr	r2, [sp, #0x94]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x94]
	bl	func_080D30CC
.L0803BF62:
	ldr	r0, [sp, #4]
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [sp, #0x24]
	str	r1, [sp, #0x28]
	ldr	r3, [sp, #0x24]
	lsls	r0, r3, #7
	lsrs	r0, r0, #0x17
	add	r0, r8
	ldr	r1, [pc, #0x2f8]
	ands	r0, r1
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0x2f8]
	ands	r2, r3
	orrs	r2, r0
	str	r2, [sp, #0x24]
	add	r4, sp, #0x24
	ldrb	r0, [r4]
	adds	r0, #0x96
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x2e8]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [sp, #0x24]
	mov	r3, sb
	lsls	r1, r3, #0x10
	lsrs	r1, r1, #0x10
	movs	r0, #0xf
	ands	r1, r0
	lsls	r1, r1, #0xc
	ldr	r2, [pc, #0x2d8]
	ldr	r0, [r4, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r4, #4]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x2c8]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	movs	r0, #0x80
	lsls	r0, r0, #5
	ldr	r1, [sp, #0x24]
	orrs	r1, r0
	str	r1, [sp, #0x24]
	ldr	r5, [sp, #0x44]
	ldrb	r2, [r5]
	cmp	r2, #0x7f
	bhi	.L0803BFE2
	lsls	r0, r2, #3
	adds	r0, #4
	adds	r0, r5, r0
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r5]
.L0803BFE2:
	ldr	r0, [r7, #8]
	mov	sl, r0
	movs	r1, #0
	mov	sb, r1
	mov	r2, sp
	adds	r2, #0x2c
	str	r2, [sp, #0x60]
	ldr	r3, [sp, #0x4c]
	rsbs	r3, r3, #0
	str	r3, [sp, #0x68]
	mov	r4, sp
	adds	r4, #0x3c
	str	r4, [sp, #0x64]
	movs	r5, #0x10
	str	r5, [sp, #0x6c]
.L0803C000:
	mov	r1, sb
	lsls	r0, r1, #2
	add	r0, sl
	ldr	r4, [r0, #0x54]
	mov	r0, sl
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C8
	adds	r6, r4, #0
	mov	r8, r0
	adds	r5, r6, #0
	adds	r5, #0x20
	adds	r0, r5, #0
	bl	func_0805E634
	adds	r4, r0, #0
	lsls	r4, r4, #0x1e
	lsrs	r4, r4, #0x1f
	ldr	r1, [r6, #0x20]
	ldr	r3, [r1]
	ldrh	r2, [r5, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [r6, #0x24]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	cmp	r4, #0
	beq	.L0803C074
	ldr	r4, [sp, #0xc]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	adds	r2, r0, #0
	add	r1, sp, #0xc
	ldr	r0, [sp, #0xc]
	movs	r3, #0
	cmp	r0, #0
	beq	.L0803C058
	ldrh	r3, [r1, #4]
.L0803C058:
	adds	r1, r6, #0
	adds	r1, #8
	lsls	r0, r2, #5
	ldr	r2, [pc, #0x20c]
	adds	r0, r0, r2
	str	r4, [r1, #0xc]
	str	r0, [r1, #0x10]
	str	r3, [r1, #0x14]
	ldr	r3, [sp, #0x94]
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r3, #0
	bl	func_080D30CC
.L0803C074:
	ldr	r0, [sp, #4]
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [sp, #0x2c]
	str	r1, [sp, #0x30]
	ldr	r3, [sp, #0x2c]
	lsls	r0, r3, #7
	lsrs	r0, r0, #0x17
	ldr	r4, [sp, #0x6c]
	adds	r0, r0, r4
	ldr	r1, [pc, #0x1e4]
	ands	r0, r1
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0x1e4]
	ands	r2, r3
	orrs	r2, r0
	str	r2, [sp, #0x2c]
	ldr	r5, [sp, #0x60]
	ldrb	r1, [r5]
	adds	r1, #0x96
	lsls	r1, r1, #0x18
	lsrs	r1, r1, #0x18
	ldr	r0, [pc, #0x1d4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x2c]
	mov	r0, r8
	lsls	r1, r0, #0x10
	lsrs	r1, r1, #0x10
	movs	r2, #0xf
	ands	r1, r2
	lsls	r1, r1, #0xc
	add	r4, sp, #0x2c
	ldr	r0, [r4, #4]
	ldr	r3, [pc, #0x1c0]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r4, #4]
	ldr	r1, [r6, #4]
	adds	r0, r6, #0
	bl	func_08007D54
	lsls	r0, r0, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x1b0]
	ldr	r1, [r4, #4]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r4, #4]
	ldr	r1, [sp, #0x2c]
	movs	r5, #0x80
	lsls	r5, r5, #5
	orrs	r1, r5
	str	r1, [sp, #0x2c]
	ldr	r0, [sp, #0x44]
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C0FA
	lsls	r0, r2, #3
	adds	r0, #4
	ldr	r3, [sp, #0x44]
	adds	r0, r3, r0
	str	r1, [r0]
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	strb	r0, [r3]
.L0803C0FA:
	ldr	r4, [sp, #0x6c]
	adds	r4, #0x10
	str	r4, [sp, #0x6c]
	movs	r5, #1
	add	sb, r5
	mov	r0, sb
	cmp	r0, #6
	bhi	.L0803C10C
	b	.L0803C000
.L0803C10C:
	ldr	r7, [r7, #8]
	mov	r8, r7
	ldr	r1, [sp, #0x4c]
	cmp	r1, #0
	beq	.L0803C144
	add	r0, sp, #0x34
	movs	r4, #0xc
	movs	r5, #2
	strh	r4, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x34]
	mov	r6, r8
	adds	r6, #0x74
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_0804E5C8
	add	r0, sp, #0x38
	strh	r4, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x38]
	ldr	r2, [sp, #0x4c]
	str	r2, [sp]
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E718
.L0803C144:
	mov	r0, r8
	adds	r0, #0x30
	ldr	r1, [r0, #4]
	bl	func_080074C8
	ldr	r3, [sp, #0x68]
	ldr	r4, [sp, #0x4c]
	orrs	r3, r4
	mov	r5, r8
	adds	r5, #0x70
	str	r5, [sp, #0x50]
	lsrs	r1, r3, #0x1f
	str	r1, [sp, #0x54]
	movs	r1, #0
	movs	r2, #0
	str	r1, [sp, #0x3c]
	str	r2, [sp, #0x40]
	ldr	r2, [pc, #0x11c]
	ldr	r1, [sp, #0x3c]
	ands	r1, r2
	movs	r2, #0x80
	lsls	r2, r2, #0x18
	orrs	r1, r2
	ldr	r2, [pc, #0x114]
	ands	r1, r2
	movs	r2, #0x80
	lsls	r2, r2, #7
	orrs	r1, r2
	str	r1, [sp, #0x3c]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r3, [sp, #0x64]
	ldr	r1, [r3, #4]
	ldr	r4, [pc, #0xec]
	ands	r1, r4
	orrs	r1, r0
	str	r1, [r3, #4]
	ldr	r0, [sp, #0x3c]
	ldr	r5, [pc, #0xe0]
	ands	r0, r5
	movs	r1, #0x8e
	orrs	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #5
	orrs	r0, r1
	str	r0, [sp, #0x3c]
	movs	r4, #0
	mov	r2, r8
	adds	r2, #0x74
	str	r2, [sp, #0x58]
.L0803C1AE:
	lsls	r0, r4, #3
	ldr	r3, [sp, #0x50]
	adds	r0, r0, r3
	movs	r5, #0xc1
	lsls	r5, r5, #2
	adds	r0, r0, r5
	ldr	r1, [r0, #4]
	bl	func_08007D54
	mov	r8, r0
	lsls	r0, r4, #5
	mov	sl, r0
	adds	r1, r4, #1
	str	r1, [sp, #0x5c]
	ldr	r2, [sp, #0x54]
	cmp	r2, #0
	beq	.L0803C22C
	movs	r3, #0
	lsls	r2, r4, #1
	lsls	r1, r4, #2
	movs	r4, #0x80
	mov	sb, r4
	adds	r1, r1, r2
	lsls	r1, r1, #3
	ldr	r5, [sp, #0x50]
	movs	r4, #0xca
	lsls	r4, r4, #2
	adds	r0, r5, r4
	adds	r4, r1, r0
	mov	r5, r8
	lsls	r0, r5, #5
	ldr	r5, [pc, #0x7c]
	adds	r7, r0, r5
	lsls	r2, r2, #6
	ldr	r0, [sp, #0x58]
	adds	r6, r2, r0
	ldr	r2, [sp, #0x50]
	movs	r5, #0xc7
	lsls	r5, r5, #2
	adds	r0, r2, r5
	adds	r5, r1, r0
.L0803C200:
	str	r6, [r4]
	str	r7, [r4, #4]
	mov	r0, sb
	str	r0, [r4, #8]
	ldr	r1, [sp, #0x94]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r5, #0
	str	r3, [sp, #0x70]
	bl	func_080D30CC
	adds	r4, #0x18
	adds	r7, #0x80
	movs	r2, #0xc0
	lsls	r2, r2, #1
	adds	r6, r6, r2
	adds	r5, #0x18
	ldr	r3, [sp, #0x70]
	adds	r3, #1
	cmp	r3, #1
	bls	.L0803C200
.L0803C22C:
	mov	r3, r8
	lsls	r1, r3, #0x16
	lsrs	r1, r1, #0x16
	ldr	r2, [pc, #0x4c]
	ldr	r4, [sp, #0x64]
	ldr	r0, [r4, #4]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r4, #4]
	mov	r1, sl
	adds	r1, #0x88
	ldr	r0, [pc, #0x2c]
	ands	r1, r0
	lsls	r1, r1, #0x10
	ldr	r0, [pc, #0x28]
	ldr	r2, [sp, #0x3c]
	ands	r2, r0
	orrs	r2, r1
	str	r2, [sp, #0x3c]
	ldr	r5, [sp, #0x44]
	ldrb	r3, [r5]
	cmp	r3, #0x7f
	bhi	.L0803C294
	lsls	r0, r3, #3
	adds	r0, #4
	adds	r0, r5, r0
	str	r2, [r0]
	b	.L0803C28C
	.word	0x05000200
	.word	0x080F1290
	.word	0x06010000
	.word	0x000001FF
	.word	0xFE00FFFF
	.word	0xFFFFFF00
	.word	0xFFFF0FFF
	.word	0xFFFFFC00
	.word	0x3FFFFFFF
	.word	0xFFFF3FFF
.L0803C28C:
	ldrh	r1, [r4, #4]
	strh	r1, [r0, #4]
	adds	r0, r3, #1
	strb	r0, [r5]
.L0803C294:
	ldr	r4, [sp, #0x5c]
	cmp	r4, #2
	bls	.L0803C1AE
.L0803C29A:
	ldr	r0, [sp, #0x48]
	add	sp, #0x74
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803BDBC, .-func_0803BDBC

@ ------------------------------------------------------------
@ func_0803C2AC  @ ROM 0x03C2AC  (20 bytes, 9 ins)  [Stan: func_0803C518 @ 0803C518]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C2AC
	.type func_0803C2AC, %function
func_0803C2AC:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0803BC50
	movs	r0, #1
	strb	r0, [r4, #0xd]
	strb	r0, [r4, #0xf]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803C2AC, .-func_0803C2AC

@ ------------------------------------------------------------
@ func_0803C2C0  @ ROM 0x03C2C0  (20 bytes, 9 ins)  [Stan: func_0803C52C @ 0803C52C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C2C0
	.type func_0803C2C0, %function
func_0803C2C0:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0803BC5C
	movs	r0, #1
	strb	r0, [r4, #0xd]
	strb	r0, [r4, #0xf]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x47707B00
	.word	0x73C12100
	.word	0x00004770
	.size func_0803C2C0, .-func_0803C2C0

@ ------------------------------------------------------------
@ func_0803C2E0  @ ROM 0x03C2E0  (54 bytes, 25 ins)  [Stan: func_0803C54C @ 0803C54C]
@   refs: 0x080E6C20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C2E0
	.type func_0803C2E0, %function
func_0803C2E0:
	push	{r4, r5, lr}
	sub	sp, #0x14
	adds	r4, r0, #0
	ldr	r5, [sp, #0x20]
	movs	r0, #0x18
	str	r0, [sp]
	str	r1, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #0xc]
	str	r5, [sp, #0x10]
	adds	r0, r4, #0
	movs	r1, #0x80
	movs	r2, #0x88
	movs	r3, #0x70
	bl	func_0803BB90
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	bl	func_0803C344
	adds	r0, r4, #0
	add	sp, #0x14
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E6C20
	.size func_0803C2E0, .-func_0803C2E0

@ ------------------------------------------------------------
@ func_0803C31C  @ ROM 0x03C31C  (34 bytes, 15 ins)  [Stan: func_0803C588 @ 0803C588]
@   refs: 0x080E6C20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C31C
	.type func_0803C31C, %function
func_0803C31C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_0803C564
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0803BBE4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E6C20
	.size func_0803C31C, .-func_0803C31C

@ ------------------------------------------------------------
@ func_0803C344  @ ROM 0x03C344  (524 bytes, 239 ins)  [Stan: func_0803C5B0 @ 0803C5B0]
@   refs: 0x080E6C10, 0x083ED9FC, 0x084E03EC, 0x084E07CC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C344
	.type func_0803C344, %function
func_0803C344:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	str	r0, [sp, #0x20]
	movs	r0, #0xd7
	lsls	r0, r0, #2
	bl	func_080005D4
	adds	r7, r0, #0
	ldr	r1, [pc, #0x1f0]
	bl	func_0805E410
	adds	r0, r7, #0
	adds	r0, #0x30
	ldr	r1, [pc, #0x1ec]
	bl	func_0805E410
	adds	r4, r7, #0
	adds	r4, #0x60
	adds	r0, r4, #0
	bl	func_08007130
	adds	r0, r4, #0
	bl	func_08007374
	str	r0, [r4, #4]
	adds	r0, r7, #0
	adds	r0, #0x68
	movs	r4, #0
	str	r4, [r7, #0x68]
	str	r4, [r0, #4]
	ldr	r1, [pc, #0x1cc]
	mov	r8, r1
	str	r1, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r0, #0x18
	movs	r6, #1
	strb	r6, [r0]
	movs	r2, #0xc2
	lsls	r2, r2, #1
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	sl, r0
	strb	r6, [r0]
	movs	r1, #0xc8
	lsls	r1, r1, #1
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	movs	r0, #0xd4
	lsls	r0, r0, #1
	adds	r0, r7, r0
	str	r0, [sp, #0x24]
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r5, r7, r1
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #3
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r2, #0xac
	lsls	r2, r2, #2
	adds	r2, r2, r7
	mov	sb, r2
	strb	r6, [r2]
	movs	r1, #0xad
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r4, [r0]
	movs	r2, #0xb4
	lsls	r2, r2, #2
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r1, #0xb6
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r6, [r0]
	ldr	r2, [pc, #0x118]
	adds	r0, r7, r2
	strb	r4, [r0]
	movs	r0, #0xbd
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_08007130
	adds	r0, r5, #0
	bl	func_08007374
	str	r0, [r5, #4]
	movs	r1, #0xbf
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	movs	r0, #0xc5
	lsls	r0, r0, #2
	adds	r5, r7, r0
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r1, #0xc7
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r6, [r0]
	movs	r2, #0xce
	lsls	r2, r2, #2
	adds	r5, r7, r2
	adds	r0, r5, #0
	bl	func_0800787C
	adds	r0, r5, #0
	movs	r1, #2
	bl	func_08007B5C
	str	r0, [r5, #4]
	movs	r1, #0xd0
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r4, [r0]
	str	r4, [r0, #4]
	mov	r2, r8
	str	r2, [r0, #8]
	str	r4, [r0, #0xc]
	str	r4, [r0, #0x10]
	str	r4, [r0, #0x14]
	adds	r1, #0x18
	adds	r0, r7, r1
	strb	r6, [r0]
	ldr	r4, [pc, #0x90]
	movs	r2, #0xe8
	lsls	r2, r2, #2
	adds	r1, r4, r2
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sl
	strb	r6, [r0]
	movs	r2, #0xa8
	lsls	r2, r2, #2
	adds	r1, r4, r2
	ldr	r0, [sp, #0x24]
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sb
	strb	r6, [r0]
	movs	r2, #0x98
	lsls	r2, r2, #2
	adds	r1, r4, r2
	subs	r2, #0x98
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sb
	strb	r6, [r0]
	movs	r2, #0xa0
	lsls	r2, r2, #2
	adds	r1, r4, r2
	subs	r2, #0x78
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, sb
	strb	r6, [r0]
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	func_080D323C
	movs	r1, #0xa2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r2, sb
	strb	r6, [r2]
	ldr	r0, [sp, #0x20]
	str	r7, [r0]
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x084E07CC
	.word	0x083ED9FC
	.word	0x080E6C10
	.word	0x000002F1
	.word	0x084E03EC
	.size func_0803C344, .-func_0803C344

@ ------------------------------------------------------------
@ func_0803C564  @ ROM 0x03C564  (38 bytes, 17 ins)  [Stan: func_0803C7A0 @ 0803C7A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C564
	.type func_0803C564, %function
func_0803C564:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0803C576
	movs	r1, #3
	bl	func_080E0510
.L0803C576:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L0803C584
	adds	r0, r4, #0
	bl	func_08000608
.L0803C584:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_0803C564, .-func_0803C564

@ ------------------------------------------------------------
@ func_0803C58C  @ ROM 0x03C58C  (1392 bytes, 652 ins)  [Stan: func_0803C7C8 @ 0803C7C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803C58C
	.type func_0803C58C, %function
func_0803C58C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	sb, r1
	mov	sl, r2
	mov	r8, r3
	ldr	r6, [r0]
	adds	r2, r6, #0
	adds	r2, #0x60
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C5B0
	b	.L0803CAEC
.L0803C5B0:
	adds	r0, r2, #0
	bl	func_080074C8
	str	r0, [sp, #0x58]
	adds	r7, r6, #0
	adds	r7, #0x80
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L0803C5FE
	adds	r4, r6, #0
	adds	r4, #0x68
	ldr	r1, [r6, #0x68]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r5, r0, #0x1f
	cmp	r5, #0
	bne	.L0803C5FE
	mov	r0, sp
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_0805E4D4
	ldr	r2, [sp, #0x10]
	ldr	r1, [sp, #0x58]
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x3a8]
	adds	r0, r0, r1
	movs	r1, #0x20
	str	r2, [r4, #0xc]
	str	r0, [r4, #0x10]
	str	r1, [r4, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r4, #0
	bl	func_080D30CC
	strb	r5, [r7]
.L0803C5FE:
	mov	r0, sb
	adds	r0, #4
	str	r0, [sp, #0x5c]
	mov	r1, sl
	adds	r1, #4
	str	r1, [sp, #0x60]
	adds	r7, r6, #0
	adds	r7, #0x84
	movs	r0, #0xc2
	lsls	r0, r0, #1
	adds	r2, r6, r0
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803C6E6
	adds	r0, r2, #0
	bl	func_08007D54
	mov	sb, r0
	movs	r1, #0xc6
	lsls	r1, r1, #1
	adds	r5, r6, r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.L0803C666
	movs	r2, #0xc8
	lsls	r2, r2, #1
	adds	r3, r6, r2
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r4, r0, #0x1f
	cmp	r4, #0
	bne	.L0803C666
	mov	r1, sb
	lsls	r0, r1, #5
	ldr	r2, [pc, #0x344]
	adds	r0, r0, r2
	movs	r1, #0x80
	lsls	r1, r1, #1
	str	r7, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r1, [sp, #0x8c]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r3, #0
	bl	func_080D30CC
	strb	r4, [r5]
.L0803C666:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x20]
	str	r1, [sp, #0x24]
	movs	r1, #0x80
	lsls	r1, r1, #5
	ldr	r0, [sp, #0x20]
	orrs	r0, r1
	ldr	r1, [pc, #0x31c]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #7
	orrs	r0, r1
	ldr	r1, [pc, #0x314]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #0x18
	orrs	r0, r1
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x308]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [pc, #0x308]
	ldr	r2, [sp, #0x5c]
	ands	r1, r2
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x304]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x20]
	mov	r1, sb
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x2f8]
	add	r3, sp, #0x20
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x58]
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x2e8]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C6E6
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x20]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803C6E6:
	movs	r2, #0xd4
	lsls	r2, r2, #1
	adds	r2, r2, r6
	mov	sb, r2
	ldr	r5, [sp, #0x5c]
	adds	r5, #0x20
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r2, r6, r0
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803C7CA
	adds	r0, r2, #0
	bl	func_08007D54
	mov	sl, r0
	movs	r1, #0xac
	lsls	r1, r1, #2
	adds	r7, r6, r1
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L0803C74C
	movs	r2, #0xad
	lsls	r2, r2, #2
	adds	r3, r6, r2
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r4, r0, #0x1f
	cmp	r4, #0
	bne	.L0803C74C
	mov	r1, sl
	lsls	r0, r1, #5
	ldr	r2, [pc, #0x260]
	adds	r0, r0, r2
	movs	r1, #0x80
	lsls	r1, r1, #1
	mov	r2, sb
	str	r2, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r1, [sp, #0x8c]
	ldr	r0, [r1, #8]
	ldr	r2, [r0, #0x10]
	adds	r0, r1, #0
	adds	r1, r3, #0
	bl	func_080D30CC
	strb	r4, [r7]
.L0803C74C:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x28]
	str	r1, [sp, #0x2c]
	movs	r1, #0x80
	lsls	r1, r1, #5
	ldr	r0, [sp, #0x28]
	orrs	r0, r1
	ldr	r1, [pc, #0x234]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #7
	orrs	r0, r1
	ldr	r1, [pc, #0x230]
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #0x18
	orrs	r0, r1
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x224]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [pc, #0x220]
	ands	r5, r1
	lsls	r2, r5, #0x10
	ldr	r1, [pc, #0x220]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [sp, #0x28]
	mov	r1, sl
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x214]
	add	r3, sp, #0x28
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x58]
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x204]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C7CA
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x28]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803C7CA:
	movs	r0, #0
	movs	r1, #0
	str	r0, [sp, #0x64]
	str	r1, [sp, #0x68]
	movs	r1, #0x80
	lsls	r1, r1, #5
	str	r1, [sp, #0x64]
	movs	r0, #0x80
	lsls	r0, r0, #0x17
	orrs	r1, r0
	str	r1, [sp, #0x64]
	movs	r1, #0xb4
	lsls	r1, r1, #2
	adds	r2, r6, r1
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803C8C6
	adds	r0, r2, #0
	bl	func_08007D54
	mov	sl, r0
	movs	r2, #0xbc
	lsls	r2, r2, #2
	adds	r2, r2, r6
	mov	sb, r2
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L0803C85E
	movs	r0, #0xb6
	lsls	r0, r0, #2
	adds	r5, r6, r0
	ldr	r1, [r5]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r7, r0, #0x1f
	cmp	r7, #0
	bne	.L0803C85E
	movs	r1, #0xb3
	lsls	r1, r1, #2
	adds	r0, r6, r1
	ldrb	r2, [r0]
	ldr	r4, [r6]
	add	r0, sp, #0x30
	ldr	r3, [r4, #0xc]
	adds	r1, r6, #0
	bl	func_080D30D0
	ldr	r0, [sp, #0x30]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r4, #0x10]
	adds	r1, r6, #0
	bl	func_080D30D0
	ldr	r2, [sp, #8]
	mov	r1, sl
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x14c]
	adds	r0, r0, r1
	movs	r1, #0x80
	str	r2, [r5, #0xc]
	str	r0, [r5, #0x10]
	str	r1, [r5, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r5, #0
	bl	func_080D30CC
	mov	r0, sb
	strb	r7, [r0]
.L0803C85E:
	ldr	r1, [sp, #0x64]
	ldr	r2, [sp, #0x68]
	str	r1, [sp, #0x38]
	str	r2, [sp, #0x3c]
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0x12c]
	ldr	r0, [sp, #0x38]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [sp, #0x5c]
	adds	r1, #0x40
	ldr	r2, [pc, #0x124]
	ands	r1, r2
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x124]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x38]
	mov	r1, sl
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x118]
	add	r3, sp, #0x38
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	ldr	r2, [sp, #0x58]
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0x108]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803C8C6
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x38]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803C8C6:
	movs	r2, #0xc5
	lsls	r2, r2, #2
	adds	r3, r6, r2
	ldr	r1, [r3, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C8D8
	b	.L0803CAEC
.L0803C8D8:
	movs	r0, #0xbd
	lsls	r0, r0, #2
	adds	r4, r6, r0
	ldr	r1, [r4, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C8EA
	b	.L0803CAEC
.L0803C8EA:
	ldr	r1, [sp, #0x64]
	ldr	r2, [sp, #0x68]
	str	r1, [sp, #0x48]
	str	r2, [sp, #0x4c]
	ldr	r2, [sp, #0x60]
	lsls	r1, r2, #0x18
	lsrs	r1, r1, #0x18
	ldr	r2, [pc, #0xa0]
	ldr	r0, [sp, #0x48]
	ands	r0, r2
	orrs	r0, r1
	ldr	r1, [sp, #0x5c]
	adds	r1, #0x58
	ldr	r2, [pc, #0x98]
	ands	r1, r2
	lsls	r1, r1, #0x10
	ldr	r2, [pc, #0x98]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #0x48]
	ldr	r1, [pc, #0x9c]
	adds	r0, r6, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0803C91E
	b	.L0803CA36
.L0803C91E:
	ldr	r1, [r3, #4]
	adds	r0, r3, #0
	bl	func_08007D54
	mov	sb, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080074C8
	mov	sl, r0
	movs	r2, #0xcd
	lsls	r2, r2, #2
	adds	r7, r6, r2
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.L0803C9F6
	ldr	r1, [pc, #0x74]
	adds	r0, r6, r1
	ldrh	r2, [r0]
	adds	r5, r6, #0
	adds	r5, #0x30
	ldr	r4, [r6, #0x30]
	add	r0, sp, #0x40
	ldr	r3, [r4, #0xc]
	adds	r1, r5, #0
	bl	func_080D30D0
	ldr	r0, [sp, #0x40]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r4, #0x10]
	adds	r1, r5, #0
	bl	func_080D30D0
	movs	r2, #0xc7
	lsls	r2, r2, #2
	adds	r3, r6, r2
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C9C2
	ldr	r2, [sp, #8]
	mov	r1, sb
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	movs	r1, #0x80
	str	r2, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	b	.L0803C9B8
	.word	0x02000000
	.word	0x00000500
	.word	0x3FFF0601
	.word	0xFFFFFFFF
	.word	0xFF003FFF
	.word	0x01FFFFFF
	.word	0xFFFF0000
	.word	0xFC00FE00
	.word	0x0FFFFFFF
	.word	0x02F1FFFF
	.word	0x02F20000
	.byte	0x00
	.byte	0x00
.L0803C9B8:
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r3, #0
	bl	func_080D30CC
.L0803C9C2:
	movs	r0, #0xbf
	lsls	r0, r0, #2
	adds	r3, r6, r0
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0803C9F2
	ldr	r2, [sp, #0x10]
	mov	r1, sl
	lsls	r0, r1, #5
	ldr	r1, [pc, #0x120]
	adds	r0, r0, r1
	movs	r1, #0x20
	str	r2, [r3, #0xc]
	str	r0, [r3, #0x10]
	str	r1, [r3, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r3, #0
	bl	func_080D30CC
.L0803C9F2:
	movs	r0, #0
	strb	r0, [r7]
.L0803C9F6:
	mov	r1, sb
	lsls	r0, r1, #0x16
	lsrs	r0, r0, #0x16
	ldr	r2, [pc, #0x100]
	add	r3, sp, #0x48
	ldr	r1, [r3, #4]
	ands	r1, r2
	orrs	r1, r0
	mov	r2, sl
	lsls	r0, r2, #0x10
	lsrs	r0, r0, #0x10
	movs	r2, #0xf
	ands	r0, r2
	lsls	r0, r0, #0xc
	ldr	r2, [pc, #0xf0]
	ands	r1, r2
	orrs	r1, r0
	str	r1, [r3, #4]
	mov	r0, r8
	ldrb	r2, [r0]
	cmp	r2, #0x7f
	bhi	.L0803CA36
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x48]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r1, r8
	strb	r0, [r1]
.L0803CA36:
	movs	r0, #0xce
	lsls	r0, r0, #2
	adds	r2, r6, r0
	ldr	r1, [r2, #4]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0803CAEC
	adds	r0, r2, #0
	bl	func_08007D54
	adds	r7, r0, #0
	movs	r1, #0xd6
	lsls	r1, r1, #2
	adds	r1, r1, r6
	mov	sl, r1
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0803CAB0
	movs	r2, #0xd0
	lsls	r2, r2, #2
	adds	r5, r6, r2
	ldr	r1, [r5]
	rsbs	r0, r1, #0
	orrs	r0, r1
	lsrs	r0, r0, #0x1f
	mov	sb, r0
	cmp	r0, #0
	bne	.L0803CAB0
	ldr	r4, [r6]
	add	r0, sp, #0x50
	ldr	r3, [r4, #0xc]
	adds	r1, r6, #0
	movs	r2, #5
	bl	func_080D30D0
	ldr	r0, [sp, #0x50]
	ldrh	r2, [r0]
	mov	r0, sp
	ldr	r3, [r4, #0x10]
	adds	r1, r6, #0
	bl	func_080D30D0
	ldr	r2, [sp, #8]
	lsls	r0, r7, #5
	ldr	r1, [pc, #0x74]
	adds	r0, r0, r1
	movs	r1, #0x80
	str	r2, [r5, #0xc]
	str	r0, [r5, #0x10]
	str	r1, [r5, #0x14]
	ldr	r2, [sp, #0x8c]
	ldr	r0, [r2, #8]
	ldr	r2, [r0, #0x10]
	ldr	r0, [sp, #0x8c]
	adds	r1, r5, #0
	bl	func_080D30CC
	mov	r1, sb
	mov	r0, sl
	strb	r1, [r0]
.L0803CAB0:
	add	r3, sp, #0x48
	ldr	r2, [pc, #0x58]
	adds	r0, r2, #0
	ands	r7, r0
	ldrh	r1, [r3, #4]
	ldr	r0, [pc, #0x44]
	ands	r0, r1
	orrs	r0, r7
	strh	r0, [r3, #4]
	ldr	r0, [sp, #0x58]
	lsls	r2, r0, #4
	ldrb	r1, [r3, #5]
	movs	r0, #0xf
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3, #5]
	mov	r1, r8
	ldrb	r2, [r1]
	cmp	r2, #0x7f
	bhi	.L0803CAEC
	lsls	r0, r2, #3
	adds	r0, #4
	add	r0, r8
	ldr	r1, [sp, #0x48]
	str	r1, [r0]
	ldrh	r1, [r3, #4]
	strh	r1, [r0, #4]
	adds	r0, r2, #1
	mov	r2, r8
	strb	r0, [r2]
.L0803CAEC:
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x05000200
	.word	0xFFFFFC00
	.word	0xFFFF0FFF
	.word	0x06010000
	.word	0x000003FF
	.size func_0803C58C, .-func_0803C58C

@ ------------------------------------------------------------
@ func_0803CB10  @ ROM 0x03CB10  (638 bytes, 285 ins)  [Stan: func_0803CD4C @ 0803CD4C]
@   refs: 0x084E03EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803CB10
	.type func_0803CB10, %function
func_0803CB10:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x28
	str	r1, [sp, #0x20]
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x24]
	ldr	r7, [r0]
	ldrb	r0, [r1, #1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	beq	.L0803CB42
	cmp	r0, #1
	ble	.L0803CB3C
	cmp	r0, #2
	beq	.L0803CB48
	cmp	r0, #3
	beq	.L0803CB4E
.L0803CB3C:
	movs	r5, #0xb
	movs	r6, #0xc
	b	.L0803CB52
.L0803CB42:
	movs	r5, #0xd
	movs	r6, #0xe
	b	.L0803CB52
.L0803CB48:
	movs	r5, #0xf
	movs	r6, #0x10
	b	.L0803CB52
.L0803CB4E:
	movs	r5, #0x11
	movs	r6, #0x12
.L0803CB52:
	adds	r0, r7, #0
	adds	r0, #0x84
	lsls	r1, r5, #5
	ldr	r2, [pc, #0x94]
	mov	sb, r2
	add	r1, sb
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r4, r7, r0
	movs	r1, #1
	mov	r8, r1
	mov	r2, r8
	strb	r2, [r4]
	lsls	r1, r6, #5
	add	r1, sb
	adds	r0, r7, #0
	adds	r0, #0xa4
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	strb	r0, [r4]
	ldr	r1, [sp, #0x20]
	ldrb	r3, [r1, #1]
	lsls	r0, r3, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	adds	r6, r0, #0
	ldrb	r2, [r1]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	lsls	r3, r3, #0x1e
	lsrs	r3, r3, #0x1e
	adds	r2, #6
	lsls	r1, r3, #4
	subs	r1, r1, r3
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r1, r6
	subs	r1, #1
	cmp	r1, #6
	bls	.L0803CBBC
	adds	r0, r1, #0
	movs	r1, #7
	bl	func_080D0706
	adds	r1, r0, #0
.L0803CBBC:
	movs	r0, #7
	ands	r1, r0
	mov	sl, r1
	adds	r0, r6, #0
	movs	r1, #0xa
	bl	func_080D0692
	adds	r5, r0, #0
	adds	r0, r6, #0
	movs	r1, #0xa
	bl	func_080D0706
	adds	r6, r0, #0
	cmp	r5, #0
	ble	.L0803CBF4
	lsls	r1, r5, #5
	add	r1, sb
	adds	r0, r7, #0
	adds	r0, #0xc4
	movs	r2, #0x20
	bl	func_080D314C
	mov	r2, r8
	strb	r2, [r4]
	b	.L0803CC0E
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CBF4:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	func_080D323C
	adds	r0, r7, #0
	adds	r0, #0xc4
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	strb	r0, [r4]
.L0803CC0E:
	lsls	r1, r6, #5
	ldr	r2, [pc, #0x90]
	mov	sb, r2
	add	r1, sb
	adds	r0, r7, #0
	adds	r0, #0xe4
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #1
	mov	r8, r0
	mov	r1, r8
	strb	r1, [r4]
	mov	r1, sl
	adds	r1, #0x15
	lsls	r1, r1, #5
	add	r1, sb
	movs	r2, #0xf4
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r1, r7, r0
	mov	r2, r8
	strb	r2, [r1]
	ldr	r2, [sp, #0x20]
	ldr	r0, [r2]
	lsls	r0, r0, #0xb
	lsrs	r0, r0, #0x1b
	adds	r5, r0, #0
	movs	r0, #0x1e
	mov	sl, r1
	cmp	r5, #0xb
	bhi	.L0803CC5A
	movs	r0, #0x1c
.L0803CC5A:
	lsls	r1, r0, #5
	add	r1, sb
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	strb	r0, [r4]
	cmp	r5, #0xb
	bls	.L0803CC74
	subs	r5, #0xc
.L0803CC74:
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0692
	adds	r6, r0, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0706
	adds	r5, r0, #0
	cmp	r6, #0
	ble	.L0803CCA8
	lsls	r1, r6, #5
	add	r1, sb
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	strb	r0, [r4]
	b	.L0803CCC4
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CCA8:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	func_080D323C
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r0, r7, r1
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r2, r8
	strb	r2, [r4]
.L0803CCC4:
	lsls	r1, r5, #5
	ldr	r0, [pc, #0x98]
	mov	sb, r0
	add	r1, sb
	movs	r2, #0xb2
	lsls	r2, r2, #1
	adds	r0, r7, r2
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #1
	mov	r8, r0
	mov	r1, r8
	strb	r1, [r4]
	ldr	r2, [sp, #0x20]
	ldr	r0, [r2]
	lsls	r0, r0, #5
	lsrs	r0, r0, #0x1a
	movs	r1, #0xa
	bl	func_080D0692
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	lsls	r4, r0, #2
	adds	r4, r4, r0
	lsls	r4, r4, #1
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0692
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0706
	adds	r4, r0, #0
	lsls	r5, r5, #5
	add	r5, sb
	movs	r0, #0x8a
	lsls	r0, r0, #2
	adds	r6, r7, r0
	movs	r1, #0x92
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	mov	r2, sl
	strb	r0, [r2]
	lsls	r4, r4, #5
	add	r4, sb
	movs	r1, #0x9a
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	mov	r2, sl
	strb	r0, [r2]
	ldr	r1, [sp, #0x24]
	cmp	r1, #0
	beq	.L0803CD64
	movs	r1, #0xa0
	lsls	r1, r1, #1
	add	r1, sb
	adds	r0, r6, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	mov	r2, sl
	strb	r0, [r2]
	b	.L0803CD7E
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CD64:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	func_080D323C
	adds	r0, r6, #0
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	mov	r2, r8
	mov	r1, sl
	strb	r2, [r1]
.L0803CD7E:
	add	sp, #0x28
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0803CB10, .-func_0803CB10

@ ------------------------------------------------------------
@ func_0803CD90  @ ROM 0x03CD90  (108 bytes, 52 ins)  [Stan: func_0803D080 @ 0803D080]
@   refs: 0x084E03EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803CD90
	.type func_0803CD90, %function
func_0803CD90:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	ldr	r7, [r0]
	cmp	r1, #1
	beq	.L0803CDAE
	cmp	r1, #1
	ble	.L0803CDA6
	cmp	r1, #2
	beq	.L0803CDB6
	cmp	r1, #3
	beq	.L0803CDBE
.L0803CDA6:
	movs	r0, #0xb
	str	r0, [sp]
	movs	r2, #0xc
	b	.L0803CDC4
.L0803CDAE:
	movs	r0, #0xd
	str	r0, [sp]
	movs	r2, #0xe
	b	.L0803CDC4
.L0803CDB6:
	movs	r0, #0xf
	str	r0, [sp]
	movs	r2, #0x10
	b	.L0803CDC4
.L0803CDBE:
	movs	r0, #0x11
	str	r0, [sp]
	movs	r2, #0x12
.L0803CDC4:
	str	r2, [sp, #4]
	adds	r0, r7, #0
	adds	r0, #0x84
	ldr	r2, [sp]
	lsls	r1, r2, #5
	ldr	r5, [pc, #0x2c]
	adds	r1, r1, r5
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r6, r7, r0
	movs	r4, #1
	strb	r4, [r6]
	ldr	r2, [sp, #4]
	lsls	r1, r2, #5
	adds	r1, r1, r5
	adds	r0, r7, #0
	adds	r0, #0xa4
	movs	r2, #0x20
	bl	func_080D314C
	strb	r4, [r6]
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084E03EC
	.size func_0803CD90, .-func_0803CD90

@ ------------------------------------------------------------
@ func_0803CE00  @ ROM 0x03CE00  (158 bytes, 69 ins)  [Stan: func_0803D0F0 @ 0803D0F0]
@   refs: 0x084E03EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803CE00
	.type func_0803CE00, %function
func_0803CE00:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x20
	adds	r4, r1, #0
	adds	r7, r2, #0
	ldr	r6, [r0]
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0692
	adds	r5, r0, #0
	adds	r0, r4, #0
	movs	r1, #0xa
	bl	func_080D0706
	adds	r4, r0, #0
	cmp	r5, #0
	ble	.L0803CE40
	lsls	r1, r5, #5
	ldr	r0, [pc, #0x14]
	adds	r1, r1, r0
	adds	r0, r6, #0
	adds	r0, #0xc4
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xc6
	lsls	r0, r0, #1
	adds	r1, r6, r0
	b	.L0803CE5C
	.word	0x03EC0000
	.byte	0x4E
	.byte	0x08
.L0803CE40:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	func_080D323C
	adds	r0, r6, #0
	adds	r0, #0xc4
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	movs	r2, #0xc6
	lsls	r2, r2, #1
	adds	r1, r6, r2
.L0803CE5C:
	movs	r0, #1
	strb	r0, [r1]
	lsls	r1, r4, #5
	ldr	r5, [pc, #0x3c]
	adds	r1, r1, r5
	adds	r0, r6, #0
	adds	r0, #0xe4
	movs	r2, #0x20
	bl	func_080D314C
	movs	r1, #0xc6
	lsls	r1, r1, #1
	adds	r0, r6, r1
	movs	r4, #1
	strb	r4, [r0]
	adds	r1, r7, #0
	adds	r1, #0x15
	lsls	r1, r1, #5
	adds	r1, r1, r5
	movs	r2, #0xf4
	lsls	r2, r2, #1
	adds	r0, r6, r2
	movs	r2, #0x20
	bl	func_080D314C
	movs	r1, #0xac
	lsls	r1, r1, #2
	adds	r0, r6, r1
	strb	r4, [r0]
	add	sp, #0x20
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084E03EC
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x1C0CB088
	.word	0x211E6806
	.word	0xD8002C0B
	.word	0x0149211C
	.word	0x46814815
	.word	0x22824449
	.word	0x18B00052
	.word	0xF0962220
	.word	0x21C6F93F
	.word	0x18700049
	.word	0x46902201
	.word	0x70014641
	.word	0x2C0B1C07
	.word	0x3C0CD900
	.word	0x210A1C20
	.word	0xFBD3F093
	.word	0x1C201C05
	.word	0xF093210A
	.word	0x1C04FC08
	.word	0xDD0D2D00
	.word	0x44490169
	.word	0x005222A2
	.word	0x222018B0
	.word	0xF920F096
	.word	0x70384640
	.word	0x0000E010
	.word	0x084E03EC
	.word	0x21004668
	.word	0xF0962220
	.word	0x21A2F98D
	.word	0x18700049
	.word	0x22204669
	.word	0xF90EF096
	.word	0x703A4642
	.word	0x48080161
	.word	0x22B21809
	.word	0x18B00052
	.word	0xF0962220
	.word	0x2001F903
	.word	0xB0087038
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4700BC01
	.word	0x084E03EC
	.size func_0803CE00, .-func_0803CE00

@ ------------------------------------------------------------
@ func_0803CF5C  @ ROM 0x03CF5C  (86 bytes, 38 ins)  [Stan: func_0803D2E8 @ 0803D2E8]
@   refs: 0x084E03EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803CF5C
	.type func_0803CF5C, %function
func_0803CF5C:
	push	{r4, lr}
	sub	sp, #0x20
	lsls	r1, r1, #0x18
	ldr	r4, [r0]
	cmp	r1, #0
	beq	.L0803CF88
	ldr	r1, [pc, #0x18]
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r1, r1, r0
	movs	r2, #0x8a
	lsls	r2, r2, #2
	adds	r0, r4, r2
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r1, r4, r0
	b	.L0803CFA6
	.word	0x084E03EC
.L0803CF88:
	mov	r0, sp
	movs	r1, #0
	movs	r2, #0x20
	bl	func_080D323C
	movs	r1, #0x8a
	lsls	r1, r1, #2
	adds	r0, r4, r1
	mov	r1, sp
	movs	r2, #0x20
	bl	func_080D314C
	movs	r2, #0xac
	lsls	r2, r2, #2
	adds	r1, r4, r2
.L0803CFA6:
	movs	r0, #1
	strb	r0, [r1]
	add	sp, #0x20
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803CF5C, .-func_0803CF5C

@ ------------------------------------------------------------
@ func_0803CFB4  @ ROM 0x03CFB4  (92 bytes, 42 ins)  [Stan: func_0803D340 @ 0803D340]
@   refs: 0x084E03EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803CFB4
	.type func_0803CFB4, %function
func_0803CFB4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r5, r1, #0
	ldr	r7, [r0]
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0692
	adds	r4, r0, #0
	adds	r0, r5, #0
	movs	r1, #0xa
	bl	func_080D0706
	adds	r5, r0, #0
	lsls	r4, r4, #5
	ldr	r0, [pc, #0x38]
	mov	r8, r0
	add	r4, r8
	movs	r1, #0x92
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	movs	r0, #0xac
	lsls	r0, r0, #2
	adds	r6, r7, r0
	movs	r4, #1
	strb	r4, [r6]
	lsls	r5, r5, #5
	add	r5, r8
	movs	r1, #0x9a
	lsls	r1, r1, #2
	adds	r0, r7, r1
	adds	r1, r5, #0
	movs	r2, #0x20
	bl	func_080D314C
	strb	r4, [r6]
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084E03EC
	.size func_0803CFB4, .-func_0803CFB4

@ ------------------------------------------------------------
@ func_0803D014  @ ROM 0x03D014  (98 bytes, 28 ins)  [Stan: func_0803D3A0 @ 0803D3A0]
@   refs: 0x0803D034
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D014
	.type func_0803D014, %function
func_0803D014:
	push	{lr}
	ldr	r2, [r0]
	movs	r3, #0xb3
	lsls	r3, r3, #2
	adds	r0, r2, r3
	ldrb	r0, [r0]
	cmp	r1, #4
	bhi	.L0803D05A
	lsls	r0, r1, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0803D034
	.word	0x0803D048
	.word	0x0803D04C
	.word	0x0803D050
	.word	0x0803D054
	.word	0x0803D058
	.word	0xE0062000
	.word	0xE0042001
	.word	0xE0022002
	.word	0xE0002003
	.byte	0x04
	.byte	0x20
.L0803D05A:
	movs	r3, #0xb3
	lsls	r3, r3, #2
	adds	r1, r2, r3
	ldrb	r3, [r1]
	cmp	r0, r3
	beq	.L0803D072
	strb	r0, [r1]
	movs	r0, #0xbc
	lsls	r0, r0, #2
	adds	r1, r2, r0
	movs	r0, #1
	strb	r0, [r1]
.L0803D072:
	pop	{r0}
	bx	r0
	.size func_0803D014, .-func_0803D014

@ ------------------------------------------------------------
@ func_0803D078  @ ROM 0x03D078  (50 bytes, 25 ins)  [Stan: func_0803D404 @ 0803D404]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D078
	.type func_0803D078, %function
func_0803D078:
	push	{r4, lr}
	adds	r3, r1, #0
	ldr	r2, [r0]
	ldr	r0, [pc, #0x2c]
	adds	r1, r2, r0
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.L0803D092
	ldr	r4, [pc, #0x24]
	adds	r0, r2, r4
	ldrh	r0, [r0]
	cmp	r3, r0
	beq	.L0803D0A4
.L0803D092:
	movs	r0, #1
	strb	r0, [r1]
	ldr	r4, [pc, #0x18]
	adds	r1, r2, r4
	strh	r3, [r1]
	movs	r3, #0xcd
	lsls	r3, r3, #2
	adds	r1, r2, r3
	strb	r0, [r1]
.L0803D0A4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x000002F1
	.word	0x000002F2
	.size func_0803D078, .-func_0803D078

@ ------------------------------------------------------------
@ func_0803D0B4  @ ROM 0x03D0B4  (32 bytes, 16 ins)  [Stan: func_0803D440 @ 0803D440]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D0B4
	.type func_0803D0B4, %function
func_0803D0B4:
	push	{lr}
	ldr	r1, [r0]
	ldr	r0, [pc, #0x18]
	adds	r2, r1, r0
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.L0803D0D0
	movs	r0, #0
	strb	r0, [r2]
	movs	r0, #0xcd
	lsls	r0, r0, #2
	adds	r1, r1, r0
	movs	r0, #1
	strb	r0, [r1]
.L0803D0D0:
	pop	{r0}
	bx	r0
	.word	0x000002F1
	.size func_0803D0B4, .-func_0803D0B4

@ ------------------------------------------------------------
@ func_0803D0D8  @ ROM 0x03D0D8  (12 bytes, 5 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D0D8
	.type func_0803D0D8, %function
func_0803D0D8:
	push	{lr}
	adds	r0, #8
	bl	func_0803D0B4
	pop	{r0}
	bx	r0
	.word	0x3008B500
	.word	0xFFC6F7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFF8EF7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFF58F7FF
	.word	0x4700BC01
	.word	0x0609B500
	.word	0x30080E09
	.word	0xFF24F7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFEC2F7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFE6AF7FF
	.word	0x4700BC01
	.word	0x3008B500
	.word	0xFE2CF7FF
	.word	0x4700BC01
	.word	0x0612B500
	.word	0x30080E12
	.word	0xFCE4F7FF
	.word	0x4700BC01
	.size func_0803D0D8, .-func_0803D0D8

@ ------------------------------------------------------------
@ func_0803D14C  @ ROM 0x03D14C  (82 bytes, 37 ins)  [Stan: func_0803D4D8 @ 0803D4D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D14C
	.type func_0803D14C, %function
func_0803D14C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r8, r1
	adds	r1, r2, #0
	adds	r7, r3, #0
	ldr	r3, [sp, #0x1c]
	adds	r2, r7, #0
	bl	func_0803BC44
	adds	r6, r0, #0
	cmp	r6, #3
	bne	.L0803D190
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #0x1c]
	adds	r0, r5, #0
	bl	func_080D30C8
	adds	r4, r0, #0
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #0x20]
	adds	r0, r5, #0
	bl	func_080D30C8
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r0, #8
	str	r7, [sp]
	adds	r1, r4, #0
	mov	r3, r8
	bl	func_0803C58C
.L0803D190:
	adds	r0, r6, #0
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803D14C, .-func_0803D14C

@ ------------------------------------------------------------
@ func_0803D1A0  @ ROM 0x03D1A0  (278 bytes, 138 ins)  [Stan: func_0803D52C @ 0803D52C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D1A0
	.type func_0803D1A0, %function
func_0803D1A0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldrb	r3, [r5, #1]
	add	r4, sp, #8
	strb	r3, [r4]
	ldrb	r2, [r5]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	lsls	r3, r3, #0x19
	lsrs	r3, r3, #0x1b
	adds	r2, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r3, r3, r1
	mov	r8, r4
	cmp	r3, #6
	bls	.L0803D1E6
	adds	r0, r3, #0
	movs	r1, #7
	bl	func_080D0706
	adds	r3, r0, #0
.L0803D1E6:
	movs	r1, #8
	rsbs	r1, r1, #0
	movs	r0, #7
	ands	r0, r3
	ands	r1, r6
	adds	r6, r1, #0
	orrs	r6, r0
	movs	r3, #0xc8
	str	r3, [sp]
	ldrb	r0, [r5]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #4]
	add	r0, sp, #4
	mov	r2, sp
	cmp	r3, r1
	bls	.L0803D212
	adds	r2, r0, #0
.L0803D212:
	ldr	r4, [r2]
	ldr	r0, [r5]
	lsls	r0, r0, #0xb
	lsrs	r0, r0, #0x1b
	cmp	r0, #5
	bhi	.L0803D286
	mov	r5, r8
	ldrb	r3, [r5]
	lsls	r0, r3, #0x19
	lsrs	r2, r0, #0x1b
	cmp	r2, #0
	bne	.L0803D242
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	movs	r1, #4
	rsbs	r1, r1, #0
	subs	r0, #1
	movs	r2, #3
	ands	r0, r2
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r5]
	movs	r2, #0x1d
	b	.L0803D244
.L0803D242:
	subs	r2, #1
.L0803D244:
	movs	r0, #0x1f
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r1, [r5]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, r8
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #3
	bne	.L0803D26C
	lsls	r0, r1, #0x19
	lsrs	r0, r0, #0x1b
	cmp	r0, #0x1d
	bne	.L0803D26C
	subs	r4, #1
.L0803D26C:
	lsls	r0, r6, #0x1d
	lsrs	r0, r0, #0x1d
	movs	r1, #6
	cmp	r0, #1
	ble	.L0803D278
	subs	r1, r0, #1
.L0803D278:
	movs	r0, #7
	ands	r1, r0
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r6
	adds	r6, r0, #0
	orrs	r6, r1
.L0803D286:
	strb	r4, [r7]
	mov	r1, r8
	ldrb	r0, [r1]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	strb	r0, [r7, #1]
	add	r0, sp, #8
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1b
	adds	r0, #1
	strb	r0, [r7, #2]
	lsls	r0, r6, #0x1d
	lsrs	r0, r0, #0x1d
	strb	r0, [r7, #3]
	adds	r0, r7, #0
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803D1A0, .-func_0803D1A0

@ ------------------------------------------------------------
@ func_0803D2B8  @ ROM 0x03D2B8  (64 bytes, 31 ins)  [Stan: func_0803D644 @ 0803D644]
@   refs: 0x080F12C2
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D2B8
	.type func_0803D2B8, %function
func_0803D2B8:
	push	{r4, lr}
	sub	sp, #8
	lsls	r2, r0, #4
	subs	r2, r2, r0
	lsls	r2, r2, #1
	subs	r2, #1
	adds	r2, r2, r1
	str	r2, [sp, #4]
	ldr	r0, [pc, #0x2c]
	adds	r4, r0, #0
	adds	r4, #0xe
	movs	r1, #0
	str	r1, [sp]
	adds	r1, r4, #0
	add	r2, sp, #4
	movs	r3, #0
	bl	func_080E0620
	adds	r1, r0, #0
	movs	r2, #0
	cmp	r1, r4
	beq	.L0803D2EE
	ldr	r0, [sp, #4]
	ldrb	r1, [r1]
	cmp	r0, r1
	blo	.L0803D2EE
	movs	r2, #1
.L0803D2EE:
	adds	r0, r2, #0
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080F12C2
	.size func_0803D2B8, .-func_0803D2B8

@ ------------------------------------------------------------
@ func_0803D2FC  @ ROM 0x03D2FC  (334 bytes, 161 ins)  [Stan: func_0803D688 @ 0803D688]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D2FC
	.type func_0803D2FC, %function
func_0803D2FC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r4, r1, #0
	adds	r0, r2, #0
	ldr	r1, [r4]
	bl	func_080D30C8
	mov	sl, r0
	movs	r0, #0
	mov	ip, r0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0803D33C
	mov	r2, sl
	lsls	r0, r2, #2
	adds	r0, r0, r1
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L0803D33C
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L0803D33C
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0803D33C
	ldr	r0, [r0, #4]
	mov	ip, r0
.L0803D33C:
	mov	r0, ip
	cmp	r0, #0
	beq	.L0803D3C4
	ldrh	r2, [r0, #0xa]
	lsls	r2, r2, #0x16
	movs	r1, #6
	ldrsh	r6, [r0, r1]
	movs	r1, #8
	ldrsh	r0, [r0, r1]
	mov	r8, r0
	add	r1, sp, #8
	lsrs	r2, r2, #0x16
	ldrh	r3, [r1]
	ldr	r4, [pc, #0x68]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r1]
	lsls	r6, r6, #0x10
	lsrs	r2, r6, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r5, [r1, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r5
	orrs	r0, r2
	strb	r0, [r1, #1]
	lsrs	r6, r6, #0x16
	ldrh	r2, [r1, #2]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r6
	strh	r0, [r1, #2]
	mov	r2, r8
	lsls	r2, r2, #0x10
	mov	r8, r2
	lsrs	r0, r2, #0x10
	mov	r2, sb
	ands	r0, r2
	lsls	r0, r0, #2
	ldrb	r2, [r1, #3]
	ands	r3, r2
	orrs	r3, r0
	strb	r3, [r1, #3]
	mov	r0, r8
	lsrs	r0, r0, #0x16
	mov	r8, r0
	ldrh	r0, [r1, #4]
	ands	r4, r0
	mov	r2, r8
	orrs	r4, r2
	strh	r4, [r1, #4]
	mov	r0, ip
	ldrb	r4, [r0, #0xb]
	lsls	r4, r4, #0x1c
	lsrs	r4, r4, #0x1e
	mov	r5, sp
	mov	r0, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r4, [r5, #6]
	b	.L0803D402
	.word	0xFFFFFC00
.L0803D3C4:
	add	r1, sp, #0x10
	movs	r4, #0x8d
	lsls	r4, r4, #2
	ldrh	r2, [r1]
	ldr	r3, [pc, #0x7c]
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
	mov	r4, sp
	mov	r0, sp
	movs	r2, #6
	bl	func_080D314C
	strb	r5, [r4, #6]
.L0803D402:
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_0809DDA0
	movs	r0, #0x1f
	mov	r1, sl
	ands	r1, r0
	mov	sl, r1
	ldrb	r1, [r7, #0xc]
	movs	r0, #0x20
	rsbs	r0, r0, #0
	ands	r0, r1
	mov	r2, sl
	orrs	r0, r2
	strb	r0, [r7, #0xc]
	ldrh	r1, [r7, #0xc]
	ldr	r0, [pc, #0x2c]
	ands	r0, r1
	strh	r0, [r7, #0xc]
	ldrb	r1, [r7, #0xd]
	movs	r0, #0x7d
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7, #0xd]
	ldr	r0, [r7, #0xc]
	ldr	r1, [pc, #0x1c]
	ands	r0, r1
	str	r0, [r7, #0xc]
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFC00
	.word	0xFFFFFC1F
	.word	0xFE007FFF
	.size func_0803D2FC, .-func_0803D2FC

@ ------------------------------------------------------------
@ func_0803D458  @ ROM 0x03D458  (448 bytes, 191 ins)  [Stan: func_0803D7E4 @ 0803D7E4]
@   refs: 0x080F12DC, 0x080F181C, 0x080F2068, 0x080F221C, 0x080F2354, 0x080F261C, 0x080F286C, 0x080F2C14 ...
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D458
	.type func_0803D458, %function
func_0803D458:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r0, #0x70
	ldr	r1, [pc, #0x1b4]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	adds	r0, #0x84
	ldr	r1, [pc, #0x1ac]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	adds	r0, #0x98
	ldr	r1, [pc, #0x1a4]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r1, [pc, #0x19c]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	adds	r0, #0xc4
	ldr	r1, [pc, #0x194]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	adds	r0, #0xd8
	ldr	r1, [pc, #0x18c]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	adds	r0, #0xf0
	ldr	r1, [pc, #0x184]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x17c]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x8c
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x170]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x96
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x168]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xa0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x15c]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x154]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xb6
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x148]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xc0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x140]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xca
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x134]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xd4
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x12c]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xde
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x120]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xe8
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x118]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x10c]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xfe
	lsls	r1, r1, #1
	adds	r0, r4, r1
	ldr	r1, [pc, #0x104]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xf8]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x8a
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xf0]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x8f
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xe4]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x94
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xdc]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xd0]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0x9f
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xc8]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xa4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xbc]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xb4]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xaf
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xa8]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0xa0]
	adds	r2, r5, #0
	bl	func_0803D2FC
	movs	r1, #0xca
	lsls	r1, r1, #2
	adds	r0, r4, r1
	ldr	r1, [pc, #0x94]
	adds	r2, r5, #0
	bl	func_0803D2FC
	adds	r0, r4, #0
	bl	func_080A043C
	cmp	r0, #0
	beq	.L0803D612
	ldr	r1, [pc, #0x88]
	adds	r2, r5, #0
	bl	func_0803D2FC
.L0803D612:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080F2068
	.word	0x080F12DC
	.word	0x080F181C
	.word	0x080F7ED4
	.word	0x080F7A18
	.word	0x080F7058
	.word	0x080F6AF0
	.word	0x080F5BCC
	.word	0x080F5F20
	.word	0x080F421C
	.word	0x080F4D9C
	.word	0x080F45D0
	.word	0x080F5228
	.word	0x080F63A8
	.word	0x080F2C14
	.word	0x080F5A58
	.word	0x080F2C64
	.word	0x080F3834
	.word	0x080F2E40
	.word	0x080F286C
	.word	0x080F55F0
	.word	0x080F6644
	.word	0x080F2354
	.word	0x080F3B4C
	.word	0x080F3C38
	.word	0x080F6854
	.word	0x080F739C
	.word	0x080F261C
	.word	0x080F51D8
	.word	0x080F636C
	.word	0x080F41D0
	.word	0x080F221C
	.size func_0803D458, .-func_0803D458

@ ------------------------------------------------------------
@ func_0803D698  @ ROM 0x03D698  (88 bytes, 40 ins)  [Stan: func_0803DA24 @ 0803DA24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D698
	.type func_0803D698, %function
func_0803D698:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r0, #0xc
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803D6B4
	movs	r0, #0
	b	.L0803D6E8
	.word	0x000021CA
.L0803D6B4:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D6D4
	movs	r0, #4
	b	.L0803D6E8
.L0803D6D4:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803D6E6
	cmp	r4, #2
	bne	.L0803D6E2
	movs	r0, #3
	b	.L0803D6E8
.L0803D6E2:
	movs	r0, #1
	b	.L0803D6E8
.L0803D6E6:
	movs	r0, #2
.L0803D6E8:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803D698, .-func_0803D698

@ ------------------------------------------------------------
@ func_0803D6F0  @ ROM 0x03D6F0  (486 bytes, 209 ins)  [Stan: func_0803DA7C @ 0803DA7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D6F0
	.type func_0803D6F0, %function
func_0803D6F0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x3c]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803D70A
	b	.L0803D896
.L0803D70A:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r7, [r4, #1]
	ldrb	r0, [r4, #2]
	mov	r8, r0
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_0809FEC8
	adds	r4, r0, #0
	cmp	r4, #3
	bne	.L0803D7DE
	cmp	r7, #2
	bne	.L0803D744
	mov	r0, r8
	cmp	r0, #0xd
	bne	.L0803D744
	movs	r0, #0x16
	b	.L0803D8C8
	.word	0x000021CA
	.word	0x00001CD4
.L0803D744:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803D75C
	movs	r0, #0x17
	b	.L0803D8C8
	.word	0x216B0000
	.byte	0x00
	.byte	0x00
.L0803D75C:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r6, [r0]
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	bl	func_0809FDBC
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803D788
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803D788
	cmp	r0, #4
	bne	.L0803D7AC
.L0803D788:
	cmp	r4, #0
	beq	.L0803D7A0
	cmp	r6, #0
	beq	.L0803D79C
	movs	r0, #0xd
	b	.L0803D8C8
	.word	0x00002148
	.word	0x00001CD4
.L0803D79C:
	movs	r0, #0xc
	b	.L0803D8C8
.L0803D7A0:
	cmp	r6, #0
	beq	.L0803D7A8
	movs	r0, #0xf
	b	.L0803D8C8
.L0803D7A8:
	movs	r0, #0xe
	b	.L0803D8C8
.L0803D7AC:
	cmp	r6, #0
	beq	.L0803D7C2
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803D7C2
	cmp	r4, #0
	beq	.L0803D7BE
	movs	r0, #8
	b	.L0803D8C8
.L0803D7BE:
	movs	r0, #0xb
	b	.L0803D8C8
.L0803D7C2:
	cmp	r4, #0
	beq	.L0803D7D2
	cmp	r6, #0
	beq	.L0803D7CE
	movs	r0, #7
	b	.L0803D8C8
.L0803D7CE:
	movs	r0, #6
	b	.L0803D8C8
.L0803D7D2:
	cmp	r6, #0
	beq	.L0803D7DA
	movs	r0, #0xa
	b	.L0803D8C8
.L0803D7DA:
	movs	r0, #9
	b	.L0803D8C8
.L0803D7DE:
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L0803D812
	cmp	r7, #1
	bne	.L0803D896
	movs	r0, #1
	mov	r1, r8
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D804
	movs	r0, #0x13
	b	.L0803D8C8
	.word	0x00001D6C
.L0803D804:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803D80E
	movs	r0, #0x14
	b	.L0803D8C8
.L0803D80E:
	movs	r0, #0x15
	b	.L0803D8C8
.L0803D812:
	cmp	r7, #2
	bne	.L0803D834
	mov	r0, r8
	cmp	r0, #0x1e
	bne	.L0803D834
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803D834
	movs	r0, #0x11
	b	.L0803D8C8
	.word	0x21A30000
	.byte	0x00
	.byte	0x00
.L0803D834:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	movs	r1, #3
	bl	func_0809FC30
	cmp	r7, #3
	bne	.L0803D878
	mov	r1, r8
	cmp	r1, #0xe
	bne	.L0803D878
	cmp	r4, #0
	bne	.L0803D878
	cmp	r0, #0
	beq	.L0803D878
	bl	func_0809DED0
	ldr	r1, [pc, #0x18]
	cmp	r0, r1
	bls	.L0803D878
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803D878
	movs	r0, #0x12
	b	.L0803D8C8
	.word	0x00001CD4
	.word	0x0000270F
	.word	0x000021A3
.L0803D878:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D88A
	movs	r0, #0x10
	b	.L0803D8C8
.L0803D88A:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803D8A0
.L0803D896:
	movs	r0, #0
	b	.L0803D8C8
	.word	0x215A0000
	.byte	0x00
	.byte	0x00
.L0803D8A0:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803D8BC
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803D8B8
	cmp	r7, #1
	bne	.L0803D8B4
	movs	r0, #5
	b	.L0803D8C8
.L0803D8B4:
	movs	r0, #3
	b	.L0803D8C8
.L0803D8B8:
	movs	r0, #4
	b	.L0803D8C8
.L0803D8BC:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803D8C6
	movs	r0, #2
	b	.L0803D8C8
.L0803D8C6:
	movs	r0, #1
.L0803D8C8:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803D6F0, .-func_0803D6F0

@ ------------------------------------------------------------
@ func_0803D8D8  @ ROM 0x03D8D8  (78 bytes, 35 ins)  [Stan: func_0803DC64 @ 0803DC64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D8D8
	.type func_0803D8D8, %function
func_0803D8D8:
	push	{r4, lr}
	sub	sp, #4
	adds	r2, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r2, r1
	ldrb	r1, [r0]
	movs	r0, #0xc
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803D8F4
	movs	r0, #0
	b	.L0803D91E
	.word	0x000021CA
.L0803D8F4:
	mov	r4, sp
	adds	r1, r2, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803D914
	movs	r0, #3
	b	.L0803D91E
.L0803D914:
	cmp	r4, #0
	beq	.L0803D91C
	movs	r0, #1
	b	.L0803D91E
.L0803D91C:
	movs	r0, #2
.L0803D91E:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803D8D8, .-func_0803D8D8

@ ------------------------------------------------------------
@ func_0803D928  @ ROM 0x03D928  (308 bytes, 66 ins)
@   refs: 0x0803D9AC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803D928
	.type func_0803D928, %function
func_0803D928:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r0, [pc, #0x28]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809FDBC
	cmp	r0, #0
	bne	.L0803D93E
	b	.L0803DA52
.L0803D93E:
	bl	func_0809E510
	cmp	r0, #0x3b
	bls	.L0803D948
	b	.L0803DA4E
.L0803D948:
	adds	r0, r4, #0
	bl	func_0809FEC8
	adds	r6, r0, #0
	cmp	r6, #0x1f
	bne	.L0803D95C
	movs	r0, #3
	b	.L0803DA54
	.word	0x00001CD4
.L0803D95C:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r0, #2
	bne	.L0803D97A
	cmp	r1, #0xd
	bne	.L0803D97A
	movs	r0, #5
	b	.L0803DA54
.L0803D97A:
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DA24
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803DA24
	cmp	r0, #4
	beq	.L0803DA24
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r2, [r0]
	subs	r0, r6, #3
	cmp	r0, #0x1c
	bhi	.L0803DA4A
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00002148
	.word	0x0803D9AC
	.word	0x0803DA28
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA20
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA32
	.word	0x0803DA4A
	.word	0x0803DA40
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA46
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0x0803DA4A
	.word	0xD1122C01
.L0803DA24:
	movs	r0, #2
	b	.L0803DA54
	.word	0xD0FB2A00
	.word	0xD10C2C00
	.word	0x2A00E7F8
	.word	0x2C02D0F6
	.word	0x2C00D0F4
	.word	0xE7F1D105
	.word	0xD1022C03
	.word	0x2A00E7EE
	.byte	0xEC
	.byte	0xD0
.L0803DA4A:
	movs	r0, #1
	b	.L0803DA54
.L0803DA4E:
	movs	r0, #4
	b	.L0803DA54
.L0803DA52:
	movs	r0, #0
.L0803DA54:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803D928, .-func_0803D928

@ ------------------------------------------------------------
@ func_0803DA5C  @ ROM 0x03DA5C  (226 bytes, 99 ins)  [Stan: func_0803DDE8 @ 0803DDE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DA5C
	.type func_0803DA5C, %function
func_0803DA5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x54]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	blt	.L0803DAB6
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	mov	r0, sp
	ldrb	r6, [r0]
	ldrb	r7, [r4, #1]
	ldrb	r0, [r4, #2]
	mov	r8, r0
	ldrb	r4, [r4, #3]
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803DAB6
	subs	r1, #0xc
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	blt	.L0803DAC4
	cmp	r6, #1
	bhi	.L0803DAB6
	cmp	r6, #1
	bne	.L0803DAC4
	cmp	r7, #3
	bne	.L0803DAC4
	mov	r0, r8
	cmp	r0, #0x1c
	bls	.L0803DAC4
.L0803DAB6:
	movs	r0, #0
	b	.L0803DB32
	.word	0x21CA0000
	.word	0x21810000
	.byte	0x00
	.byte	0x00
.L0803DAC4:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803DADC
	movs	r0, #5
	b	.L0803DB32
	.word	0x21810000
	.byte	0x00
	.byte	0x00
.L0803DADC:
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DAEE
	movs	r0, #4
	b	.L0803DB32
.L0803DAEE:
	cmp	r6, #1
	bne	.L0803DB10
	cmp	r7, #2
	bne	.L0803DB10
	mov	r0, r8
	cmp	r0, #0xf
	bne	.L0803DB10
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803DB10
.L0803DB08:
	movs	r0, #2
	b	.L0803DB32
	.word	0x00002175
.L0803DB10:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0xc2
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x82
	lsls	r1, r1, #0xb
	cmp	r0, r1
	bne	.L0803DB30
	cmp	r4, #6
	bne	.L0803DB08
	movs	r0, #3
	b	.L0803DB32
	.word	0x00002174
.L0803DB30:
	movs	r0, #1
.L0803DB32:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803DA5C, .-func_0803DA5C

@ ------------------------------------------------------------
@ func_0803DB40  @ ROM 0x03DB40  (44 bytes, 20 ins)  [Stan: func_0803DECC @ 0803DECC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DB40
	.type func_0803DB40, %function
func_0803DB40:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DB62
	movs	r0, #1
	b	.L0803DB64
.L0803DB62:
	movs	r0, #2
.L0803DB64:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DB40, .-func_0803DB40

@ ------------------------------------------------------------
@ func_0803DB6C  @ ROM 0x03DB6C  (88 bytes, 39 ins)  [Stan: func_0803DEF8 @ 0803DEF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DB6C
	.type func_0803DB6C, %function
func_0803DB6C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803DB88
	movs	r0, #0
	b	.L0803DBBC
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DB88:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DBA8
	movs	r0, #4
	b	.L0803DBBC
.L0803DBA8:
	cmp	r4, #3
	bne	.L0803DBBA
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803DBB6
	movs	r0, #2
	b	.L0803DBBC
.L0803DBB6:
	movs	r0, #3
	b	.L0803DBBC
.L0803DBBA:
	movs	r0, #1
.L0803DBBC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803DB6C, .-func_0803DB6C

@ ------------------------------------------------------------
@ func_0803DBC4  @ ROM 0x03DBC4  (66 bytes, 28 ins)  [Stan: func_0803DF50 @ 0803DF50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DBC4
	.type func_0803DBC4, %function
func_0803DBC4:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldr	r2, [pc, #0x10]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803DBE0
	movs	r0, #0
	b	.L0803DBFE
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DBE0:
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DBFC
	movs	r0, #1
	b	.L0803DBFE
.L0803DBFC:
	movs	r0, #2
.L0803DBFE:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DBC4, .-func_0803DBC4

@ ------------------------------------------------------------
@ func_0803DC08  @ ROM 0x03DC08  (84 bytes, 37 ins)  [Stan: func_0803DF94 @ 0803DF94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DC08
	.type func_0803DC08, %function
func_0803DC08:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldr	r2, [pc, #0x10]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803DC24
	movs	r0, #0
	b	.L0803DC54
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DC24:
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DC42
	movs	r0, #4
	b	.L0803DC54
.L0803DC42:
	cmp	r4, #2
	bne	.L0803DC4A
	movs	r0, #2
	b	.L0803DC54
.L0803DC4A:
	cmp	r4, #0
	beq	.L0803DC52
	movs	r0, #1
	b	.L0803DC54
.L0803DC52:
	movs	r0, #3
.L0803DC54:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803DC08, .-func_0803DC08

@ ------------------------------------------------------------
@ func_0803DC5C  @ ROM 0x03DC5C  (442 bytes, 194 ins)  [Stan: func_0803DFE8 @ 0803DFE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DC5C
	.type func_0803DC5C, %function
func_0803DC5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r0, #0xc
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803DC80
	movs	r0, #0
	b	.L0803DE08
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DC80:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	mov	r8, r0
	ldrb	r7, [r4, #2]
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r1, [pc, #0x1c]
	adds	r4, r5, r1
	adds	r0, r4, #0
	bl	func_0809FEC8
	adds	r6, r0, #0
	cmp	r6, #0x13
	bne	.L0803DD5E
	mov	r0, r8
	cmp	r0, #2
	bne	.L0803DCC0
	cmp	r7, #9
	bne	.L0803DCB8
	movs	r0, #0x15
	b	.L0803DE08
	.word	0x00001CD4
.L0803DCB8:
	cmp	r7, #0xd
	bne	.L0803DCC0
	movs	r0, #0x16
	b	.L0803DE08
.L0803DCC0:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803DCD8
	movs	r0, #0x17
	b	.L0803DE08
	.word	0x216C0000
	.byte	0x00
	.byte	0x00
.L0803DCD8:
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r6, [r0]
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	bl	func_0809FDBC
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DD04
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803DD04
	cmp	r0, #4
	bne	.L0803DD28
.L0803DD04:
	cmp	r4, #0
	beq	.L0803DD1C
	cmp	r6, #0
	beq	.L0803DD18
	movs	r0, #0x12
	b	.L0803DE08
	.word	0x00002148
	.word	0x00001CD4
.L0803DD18:
	movs	r0, #0x11
	b	.L0803DE08
.L0803DD1C:
	cmp	r6, #0
	beq	.L0803DD24
	movs	r0, #0x14
	b	.L0803DE08
.L0803DD24:
	movs	r0, #0x13
	b	.L0803DE08
.L0803DD28:
	cmp	r6, #0
	beq	.L0803DD42
	mov	r0, sb
	cmp	r0, #0
	beq	.L0803DD36
	cmp	r0, #2
	bne	.L0803DD42
.L0803DD36:
	cmp	r4, #0
	beq	.L0803DD3E
	movs	r0, #0xd
	b	.L0803DE08
.L0803DD3E:
	movs	r0, #0x10
	b	.L0803DE08
.L0803DD42:
	cmp	r4, #0
	beq	.L0803DD52
	cmp	r6, #0
	beq	.L0803DD4E
	movs	r0, #0xc
	b	.L0803DE08
.L0803DD4E:
	movs	r0, #0xb
	b	.L0803DE08
.L0803DD52:
	cmp	r6, #0
	beq	.L0803DD5A
	movs	r0, #0xf
	b	.L0803DE08
.L0803DD5A:
	movs	r0, #0xe
	b	.L0803DE08
.L0803DD5E:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L0803DD8E
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DD80
	movs	r0, #0xa
	b	.L0803DE08
	.word	0x00001EB8
.L0803DD80:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803DD8A
	movs	r0, #7
	b	.L0803DE08
.L0803DD8A:
	movs	r0, #6
	b	.L0803DE08
.L0803DD8E:
	adds	r0, r4, #0
	movs	r1, #0x13
	bl	func_0809FC30
	mov	r1, r8
	cmp	r1, #3
	bne	.L0803DDCC
	cmp	r7, #0xe
	bne	.L0803DDCC
	cmp	r6, #0
	bne	.L0803DDCC
	cmp	r0, #0
	beq	.L0803DDCC
	bl	func_0809DED0
	ldr	r1, [pc, #0x14]
	cmp	r0, r1
	bls	.L0803DDCC
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803DDCC
	movs	r0, #9
	b	.L0803DE08
	.word	0x0000270F
	.word	0x000021A4
.L0803DDCC:
	mov	r0, r8
	adds	r1, r7, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DDDE
	movs	r0, #8
	b	.L0803DE08
.L0803DDDE:
	mov	r0, sb
	cmp	r0, #0
	bne	.L0803DDE8
	movs	r0, #3
	b	.L0803DE08
.L0803DDE8:
	mov	r1, sb
	cmp	r1, #2
	bne	.L0803DDFC
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803DDF8
	movs	r0, #4
	b	.L0803DE08
.L0803DDF8:
	movs	r0, #5
	b	.L0803DE08
.L0803DDFC:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803DE06
	movs	r0, #2
	b	.L0803DE08
.L0803DE06:
	movs	r0, #1
.L0803DE08:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803DC5C, .-func_0803DC5C

@ ------------------------------------------------------------
@ func_0803DE18  @ ROM 0x03DE18  (88 bytes, 39 ins)  [Stan: func_0803E1A4 @ 0803E1A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DE18
	.type func_0803DE18, %function
func_0803DE18:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	cmp	r0, #0
	bge	.L0803DE34
	movs	r0, #0
	b	.L0803DE68
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DE34:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DE54
	movs	r0, #4
	b	.L0803DE68
.L0803DE54:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803DE66
	cmp	r4, #2
	bne	.L0803DE62
	movs	r0, #3
	b	.L0803DE68
.L0803DE62:
	movs	r0, #1
	b	.L0803DE68
.L0803DE66:
	movs	r0, #2
.L0803DE68:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803DE18, .-func_0803DE18

@ ------------------------------------------------------------
@ func_0803DE70  @ ROM 0x03DE70  (102 bytes, 42 ins)  [Stan: func_0803E1FC @ 0803E1FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DE70
	.type func_0803DE70, %function
func_0803DE70:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803DE8C
	movs	r0, #0
	b	.L0803DECE
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803DE8C:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r6, [r4, #1]
	ldrb	r4, [r4, #2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803DEAE
	movs	r0, #2
	b	.L0803DECE
.L0803DEAE:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	bl	func_0809FEC8
	cmp	r6, #2
	bne	.L0803DECC
	cmp	r4, #5
	bne	.L0803DECC
	cmp	r0, #0x19
	beq	.L0803DECC
	movs	r0, #3
	b	.L0803DECE
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803DECC:
	movs	r0, #1
.L0803DECE:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803DE70, .-func_0803DE70

@ ------------------------------------------------------------
@ func_0803DED8  @ ROM 0x03DED8  (424 bytes, 184 ins)  [Stan: func_0803E264 @ 0803E264]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803DED8
	.type func_0803DED8, %function
func_0803DED8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803DEF8
	movs	r0, #0
	b	.L0803E072
	.word	0x000021CA
.L0803DEF8:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	mov	r8, r0
	ldrb	r6, [r4, #2]
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_0809FEC8
	adds	r4, r0, #0
	mov	r0, r8
	cmp	r0, #2
	bne	.L0803DF2C
	cmp	r6, #5
	bne	.L0803DF2C
	cmp	r4, #0x19
	beq	.L0803DF30
	movs	r0, #5
	b	.L0803E072
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803DF2C:
	cmp	r4, #0x19
	bne	.L0803DFD8
.L0803DF30:
	mov	r1, r8
	cmp	r1, #2
	bne	.L0803DF46
	cmp	r6, #9
	bne	.L0803DF3E
	movs	r0, #0x10
	b	.L0803E072
.L0803DF3E:
	cmp	r6, #0xd
	bne	.L0803DF46
	movs	r0, #0x11
	b	.L0803E072
.L0803DF46:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	ldrb	r2, [r0]
	lsrs	r2, r2, #7
	adds	r1, #1
	adds	r0, r5, r1
	ldrb	r0, [r0]
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	cmp	r0, #1
	bne	.L0803DF68
	movs	r0, #0x12
	b	.L0803E072
	.word	0x0000216B
.L0803DF68:
	ldr	r1, [pc, #0x38]
	adds	r0, r5, r1
	ldrb	r4, [r0]
	ldr	r1, [pc, #0x38]
	adds	r0, r5, r1
	bl	func_0809FDBC
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r7, r1, #0x1f
	mov	sb, r7
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803DF96
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803DF96
	cmp	r0, #4
	bne	.L0803DFBC
.L0803DF96:
	mov	r0, sb
	cmp	r0, #0
	beq	.L0803DFB0
	cmp	r4, #0
	beq	.L0803DFAC
	movs	r0, #0xd
	b	.L0803E072
	.word	0x00002148
	.word	0x00001CD4
.L0803DFAC:
	movs	r0, #0xc
	b	.L0803E072
.L0803DFB0:
	cmp	r4, #0
	beq	.L0803DFB8
	movs	r0, #0xf
	b	.L0803E072
.L0803DFB8:
	movs	r0, #0xe
	b	.L0803E072
.L0803DFBC:
	cmp	r7, #0
	beq	.L0803DFCC
	cmp	r4, #0
	beq	.L0803DFC8
	movs	r0, #9
	b	.L0803E072
.L0803DFC8:
	movs	r0, #8
	b	.L0803E072
.L0803DFCC:
	cmp	r4, #0
	beq	.L0803DFD4
	movs	r0, #0xb
	b	.L0803E072
.L0803DFD4:
	movs	r0, #0xa
	b	.L0803E072
.L0803DFD8:
	ldr	r1, [pc, #0x20]
	adds	r0, r5, r1
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L0803E004
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E062
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E000
	movs	r0, #3
	b	.L0803E072
	.word	0x00001F38
.L0803E000:
	movs	r0, #4
	b	.L0803E072
.L0803E004:
	ldr	r1, [pc, #0x40]
	adds	r0, r5, r1
	movs	r1, #0x19
	bl	func_0809FC30
	mov	r1, r8
	cmp	r1, #3
	bne	.L0803E054
	cmp	r6, #0xe
	bne	.L0803E054
	cmp	r4, #0
	bne	.L0803E054
	cmp	r0, #0
	beq	.L0803E054
	bl	func_0809DED0
	ldr	r1, [pc, #0x24]
	cmp	r0, r1
	bls	.L0803E054
	ldr	r1, [pc, #0x24]
	adds	r0, r5, r1
	ldrb	r2, [r0]
	lsrs	r2, r2, #7
	adds	r1, #1
	adds	r0, r5, r1
	ldrb	r0, [r0]
	movs	r1, #1
	ands	r0, r1
	lsls	r0, r0, #1
	orrs	r0, r2
	cmp	r0, #2
	beq	.L0803E054
	movs	r0, #7
	b	.L0803E072
	.word	0x00001CD4
	.word	0x0000270F
	.word	0x000021A3
.L0803E054:
	mov	r0, r8
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E066
.L0803E062:
	movs	r0, #6
	b	.L0803E072
.L0803E066:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E070
	movs	r0, #2
	b	.L0803E072
.L0803E070:
	movs	r0, #1
.L0803E072:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803DED8, .-func_0803DED8

@ ------------------------------------------------------------
@ func_0803E080  @ ROM 0x03E080  (58 bytes, 25 ins)  [Stan: func_0803E40C @ 0803E40C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E080
	.type func_0803E080, %function
func_0803E080:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	mov	r5, sp
	adds	r1, r4, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r1, [r5, #3]
	ldr	r0, [pc, #0x14]
	adds	r4, r4, r0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0803E0B0
	cmp	r1, #0
	bne	.L0803E0B0
	movs	r0, #1
	b	.L0803E0B2
	.word	0x21870000
	.byte	0x00
	.byte	0x00
.L0803E0B0:
	movs	r0, #0
.L0803E0B2:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E080, .-func_0803E080

@ ------------------------------------------------------------
@ func_0803E0BC  @ ROM 0x03E0BC  (88 bytes, 39 ins)  [Stan: func_0803E448 @ 0803E448]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E0BC
	.type func_0803E0BC, %function
func_0803E0BC:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E0D8
	movs	r0, #0
	b	.L0803E10C
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E0D8:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E0F8
	movs	r0, #4
	b	.L0803E10C
.L0803E0F8:
	cmp	r4, #1
	bne	.L0803E10A
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E106
	movs	r0, #2
	b	.L0803E10C
.L0803E106:
	movs	r0, #3
	b	.L0803E10C
.L0803E10A:
	movs	r0, #1
.L0803E10C:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E0BC, .-func_0803E0BC

@ ------------------------------------------------------------
@ func_0803E114  @ ROM 0x03E114  (382 bytes, 165 ins)  [Stan: func_0803E4A0 @ 0803E4A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E114
	.type func_0803E114, %function
func_0803E114:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E134
	movs	r0, #0
	b	.L0803E284
	.word	0x000021CA
.L0803E134:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r7, [r4, #1]
	ldrb	r6, [r4, #2]
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r0, [pc, #0x18]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809FEC8
	mov	r8, r0
	cmp	r0, #0xc
	bne	.L0803E1E2
	cmp	r7, #2
	bne	.L0803E170
	cmp	r6, #9
	bne	.L0803E168
	movs	r0, #0x10
	b	.L0803E284
	.word	0x00001CD4
.L0803E168:
	cmp	r6, #0xd
	bne	.L0803E170
	movs	r0, #0x11
	b	.L0803E284
.L0803E170:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803E188
	movs	r0, #0x12
	b	.L0803E284
	.word	0x216C0000
	.byte	0x00
	.byte	0x00
.L0803E188:
	ldr	r1, [pc, #0x30]
	adds	r0, r5, r1
	bl	func_0809FDBC
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	mov	r8, r4
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E1B0
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803E1B0
	cmp	r0, #4
	bne	.L0803E1C4
.L0803E1B0:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0803E1C0
	movs	r0, #0xe
	b	.L0803E284
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803E1C0:
	movs	r0, #0xf
	b	.L0803E284
.L0803E1C4:
	mov	r1, sb
	cmp	r1, #1
	bne	.L0803E1D6
	cmp	r4, #0
	beq	.L0803E1D2
	movs	r0, #0xb
	b	.L0803E284
.L0803E1D2:
	movs	r0, #0xd
	b	.L0803E284
.L0803E1D6:
	cmp	r4, #0
	beq	.L0803E1DE
	movs	r0, #0xa
	b	.L0803E284
.L0803E1DE:
	movs	r0, #0xc
	b	.L0803E284
.L0803E1E2:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L0803E21C
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E204
	movs	r0, #9
	b	.L0803E284
	.word	0x00001E28
.L0803E204:
	mov	r0, sb
	cmp	r0, #4
	bne	.L0803E218
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E214
	movs	r0, #5
	b	.L0803E284
.L0803E214:
	movs	r0, #6
	b	.L0803E284
.L0803E218:
	movs	r0, #4
	b	.L0803E284
.L0803E21C:
	adds	r0, r4, #0
	movs	r1, #0xc
	bl	func_0809FC30
	cmp	r7, #3
	bne	.L0803E25C
	cmp	r6, #0xe
	bne	.L0803E25C
	mov	r1, r8
	cmp	r1, #0
	bne	.L0803E25C
	cmp	r0, #0
	beq	.L0803E25C
	bl	func_0809DED0
	ldr	r1, [pc, #0x18]
	cmp	r0, r1
	bls	.L0803E25C
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1e
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803E25C
	movs	r0, #7
	b	.L0803E284
	.word	0x270F0000
	.word	0x21A50000
	.byte	0x00
	.byte	0x00
.L0803E25C:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E26E
	movs	r0, #8
	b	.L0803E284
.L0803E26E:
	mov	r0, sb
	cmp	r0, #1
	bne	.L0803E282
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E27E
	movs	r0, #2
	b	.L0803E284
.L0803E27E:
	movs	r0, #3
	b	.L0803E284
.L0803E282:
	movs	r0, #1
.L0803E284:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E114, .-func_0803E114

@ ------------------------------------------------------------
@ func_0803E294  @ ROM 0x03E294  (98 bytes, 44 ins)  [Stan: func_0803E620 @ 0803E620]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E294
	.type func_0803E294, %function
func_0803E294:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E2B0
	movs	r0, #0
	b	.L0803E2EE
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E2B0:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E2D0
	movs	r0, #5
	b	.L0803E2EE
.L0803E2D0:
	cmp	r4, #1
	bne	.L0803E2E2
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E2DE
	movs	r0, #3
	b	.L0803E2EE
.L0803E2DE:
	movs	r0, #4
	b	.L0803E2EE
.L0803E2E2:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E2EC
	movs	r0, #2
	b	.L0803E2EE
.L0803E2EC:
	movs	r0, #1
.L0803E2EE:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E294, .-func_0803E294

@ ------------------------------------------------------------
@ func_0803E2F8  @ ROM 0x03E2F8  (102 bytes, 49 ins)  [Stan: func_0803E684 @ 0803E684]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E2F8
	.type func_0803E2F8, %function
func_0803E2F8:
	push	{r4, r5, r6, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	adds	r6, r0, #0
	ldrb	r0, [r4, #2]
	adds	r4, r0, #0
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E324
	movs	r0, #2
	b	.L0803E356
.L0803E324:
	movs	r3, #0xc8
	str	r3, [sp, #4]
	ldrb	r0, [r5, #0x10]
	lsrs	r2, r0, #3
	lsls	r1, r2, #3
	subs	r1, r1, r2
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1d
	adds	r1, r1, r0
	str	r1, [sp, #8]
	add	r2, sp, #8
	add	r0, sp, #4
	cmp	r3, r1
	bls	.L0803E342
	adds	r0, r2, #0
.L0803E342:
	ldr	r0, [r0]
	cmp	r0, #1
	bhi	.L0803E354
	cmp	r6, #0
	bne	.L0803E354
	cmp	r4, #2
	bhi	.L0803E354
	movs	r0, #0
	b	.L0803E356
.L0803E354:
	movs	r0, #1
.L0803E356:
	add	sp, #0xc
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803E2F8, .-func_0803E2F8

@ ------------------------------------------------------------
@ func_0803E360  @ ROM 0x03E360  (148 bytes, 67 ins)  [Stan: func_0803E6EC @ 0803E6EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E360
	.type func_0803E360, %function
func_0803E360:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r2, [r4, #1]
	ldrb	r3, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r2, #3
	bne	.L0803E3B4
	cmp	r3, #2
	bne	.L0803E3B4
	ldr	r1, [pc, #0x24]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0x86
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x80
	lsls	r1, r1, #6
	cmp	r0, r1
	bne	.L0803E3B4
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803E3B0
	movs	r0, #7
	b	.L0803E3EC
	.word	0x21780000
	.word	0x217A0000
	.byte	0x00
	.byte	0x00
.L0803E3B0:
	movs	r0, #0
	b	.L0803E3EC
.L0803E3B4:
	adds	r0, r2, #0
	adds	r1, r3, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E3C6
	movs	r0, #6
	b	.L0803E3EC
.L0803E3C6:
	cmp	r4, #6
	bne	.L0803E3D8
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E3D4
	movs	r0, #2
	b	.L0803E3EC
.L0803E3D4:
	movs	r0, #3
	b	.L0803E3EC
.L0803E3D8:
	cmp	r4, #0
	bne	.L0803E3EA
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E3E6
	movs	r0, #4
	b	.L0803E3EC
.L0803E3E6:
	movs	r0, #5
	b	.L0803E3EC
.L0803E3EA:
	movs	r0, #1
.L0803E3EC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E360, .-func_0803E360

@ ------------------------------------------------------------
@ func_0803E3F4  @ ROM 0x03E3F4  (360 bytes, 155 ins)  [Stan: func_0803E780 @ 0803E780]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E3F4
	.type func_0803E3F4, %function
func_0803E3F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803E414
	movs	r0, #0
	b	.L0803E54E
	.word	0x000021CA
.L0803E414:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r7, [r4, #1]
	ldrb	r6, [r4, #2]
	ldrb	r4, [r4, #3]
	mov	sb, r4
	ldr	r0, [pc, #0x18]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809FEC8
	mov	r8, r0
	cmp	r0, #0x15
	bne	.L0803E4C2
	cmp	r7, #2
	bne	.L0803E450
	cmp	r6, #9
	bne	.L0803E448
	movs	r0, #0xe
	b	.L0803E54E
	.word	0x00001CD4
.L0803E448:
	cmp	r6, #0xd
	bne	.L0803E450
	movs	r0, #0xf
	b	.L0803E54E
.L0803E450:
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1d
	lsrs	r0, r0, #0x1e
	cmp	r0, #1
	bne	.L0803E468
	movs	r0, #0x10
	b	.L0803E54E
	.word	0x216C0000
	.byte	0x00
	.byte	0x00
.L0803E468:
	ldr	r1, [pc, #0x30]
	adds	r0, r5, r1
	bl	func_0809FDBC
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	mov	r8, r4
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E490
	ldr	r0, [r5, #8]
	cmp	r0, #3
	beq	.L0803E490
	cmp	r0, #4
	bne	.L0803E4A4
.L0803E490:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0803E4A0
	movs	r0, #0xc
	b	.L0803E54E
	.word	0x1CD40000
	.byte	0x00
	.byte	0x00
.L0803E4A0:
	movs	r0, #0xd
	b	.L0803E54E
.L0803E4A4:
	mov	r1, sb
	cmp	r1, #3
	bne	.L0803E4B6
	cmp	r4, #0
	beq	.L0803E4B2
	movs	r0, #9
	b	.L0803E54E
.L0803E4B2:
	movs	r0, #0xb
	b	.L0803E54E
.L0803E4B6:
	cmp	r4, #0
	beq	.L0803E4BE
	movs	r0, #8
	b	.L0803E54E
.L0803E4BE:
	movs	r0, #0xa
	b	.L0803E54E
.L0803E4C2:
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_0809DEE4
	cmp	r0, #4
	bls	.L0803E4F2
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E4E4
	movs	r0, #7
	b	.L0803E54E
	.word	0x00001EE4
.L0803E4E4:
	mov	r0, sb
	cmp	r0, #3
	bne	.L0803E4EE
	movs	r0, #4
	b	.L0803E54E
.L0803E4EE:
	movs	r0, #3
	b	.L0803E54E
.L0803E4F2:
	adds	r0, r4, #0
	movs	r1, #0x15
	bl	func_0809FC30
	cmp	r7, #3
	bne	.L0803E530
	cmp	r6, #0xe
	bne	.L0803E530
	mov	r1, r8
	cmp	r1, #0
	bne	.L0803E530
	cmp	r0, #0
	beq	.L0803E530
	bl	func_0809DED0
	ldr	r1, [pc, #0x14]
	cmp	r0, r1
	bls	.L0803E530
	ldr	r1, [pc, #0x14]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803E530
	movs	r0, #6
	b	.L0803E54E
	.word	0x0000270F
	.word	0x000021A4
.L0803E530:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E542
	movs	r0, #5
	b	.L0803E54E
.L0803E542:
	mov	r0, sb
	cmp	r0, #3
	beq	.L0803E54C
	movs	r0, #1
	b	.L0803E54E
.L0803E54C:
	movs	r0, #2
.L0803E54E:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E3F4, .-func_0803E3F4

@ ------------------------------------------------------------
@ func_0803E55C  @ ROM 0x03E55C  (136 bytes, 60 ins)  [Stan: func_0803E8E8 @ 0803E8E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E55C
	.type func_0803E55C, %function
func_0803E55C:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x34]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	blt	.L0803E5BC
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r2, #2
	bne	.L0803E5A0
	cmp	r1, #0x1e
	bne	.L0803E5A0
	ldr	r3, [pc, #0x10]
	adds	r0, r5, r3
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	cmp	r0, #2
	beq	.L0803E5A0
	movs	r0, #5
	b	.L0803E5DC
	.word	0x000021CA
	.word	0x000021A2
.L0803E5A0:
	adds	r0, r2, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E5B0
	movs	r0, #4
	b	.L0803E5DC
.L0803E5B0:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803E5C4
.L0803E5BC:
	movs	r0, #0
	b	.L0803E5DC
	.word	0x0000215A
.L0803E5C4:
	cmp	r4, #1
	beq	.L0803E5CC
	cmp	r4, #3
	bne	.L0803E5D0
.L0803E5CC:
	movs	r0, #3
	b	.L0803E5DC
.L0803E5D0:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E5DA
	movs	r0, #2
	b	.L0803E5DC
.L0803E5DA:
	movs	r0, #1
.L0803E5DC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E55C, .-func_0803E55C

@ ------------------------------------------------------------
@ func_0803E5E4  @ ROM 0x03E5E4  (114 bytes, 51 ins)  [Stan: func_0803E970 @ 0803E970]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E5E4
	.type func_0803E5E4, %function
func_0803E5E4:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	adds	r6, r4, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E60C
	movs	r0, #5
	b	.L0803E64E
.L0803E60C:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803E620
	movs	r0, #0
	b	.L0803E64E
	.word	0x000021CA
.L0803E620:
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0xc2
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x82
	lsls	r1, r1, #0xb
	cmp	r0, r1
	bne	.L0803E644
	cmp	r4, #6
	bne	.L0803E640
	movs	r0, #4
	b	.L0803E64E
	.word	0x00002174
.L0803E640:
	movs	r0, #3
	b	.L0803E64E
.L0803E644:
	cmp	r6, #6
	beq	.L0803E64C
	movs	r0, #1
	b	.L0803E64E
.L0803E64C:
	movs	r0, #2
.L0803E64E:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803E5E4, .-func_0803E5E4

@ ------------------------------------------------------------
@ func_0803E658  @ ROM 0x03E658  (118 bytes, 52 ins)  [Stan: func_0803E9E4 @ 0803E9E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E658
	.type func_0803E658, %function
func_0803E658:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r2, [r4, #3]
	adds	r4, r2, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E680
	movs	r0, #5
	b	.L0803E6C6
.L0803E680:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x19
	cmp	r0, #0
	bge	.L0803E694
	movs	r0, #0
	b	.L0803E6C6
	.word	0x000021CA
.L0803E694:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E6C4
	cmp	r4, #6
	bne	.L0803E6C0
	ldr	r1, [pc, #0x18]
	adds	r0, r5, r1
	ldr	r0, [r0]
	movs	r1, #0xc2
	lsls	r1, r1, #0xb
	ands	r0, r1
	movs	r1, #0x82
	lsls	r1, r1, #0xb
	cmp	r0, r1
	bne	.L0803E6BC
	movs	r0, #4
	b	.L0803E6C6
	.word	0x21740000
	.byte	0x00
	.byte	0x00
.L0803E6BC:
	movs	r0, #3
	b	.L0803E6C6
.L0803E6C0:
	movs	r0, #1
	b	.L0803E6C6
.L0803E6C4:
	movs	r0, #2
.L0803E6C6:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E658, .-func_0803E658

@ ------------------------------------------------------------
@ func_0803E6D0  @ ROM 0x03E6D0  (58 bytes, 25 ins)  [Stan: func_0803EA5C @ 0803EA5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E6D0
	.type func_0803E6D0, %function
func_0803E6D0:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	mov	r5, sp
	adds	r1, r4, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r1, [r5, #3]
	ldr	r0, [pc, #0x14]
	adds	r4, r4, r0
	ldrb	r0, [r4]
	lsls	r0, r0, #0x19
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	bne	.L0803E700
	cmp	r1, #3
	bne	.L0803E700
	movs	r0, #1
	b	.L0803E702
	.word	0x21860000
	.byte	0x00
	.byte	0x00
.L0803E700:
	movs	r0, #0
.L0803E702:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E6D0, .-func_0803E6D0

@ ------------------------------------------------------------
@ func_0803E70C  @ ROM 0x03E70C  (66 bytes, 28 ins)  [Stan: func_0803EA98 @ 0803EA98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E70C
	.type func_0803E70C, %function
func_0803E70C:
	push	{r4, lr}
	sub	sp, #4
	adds	r1, r0, #0
	ldr	r2, [pc, #0x10]
	adds	r0, r1, r2
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	cmp	r0, #0
	bge	.L0803E728
	movs	r0, #0
	b	.L0803E746
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E728:
	mov	r4, sp
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E744
	movs	r0, #1
	b	.L0803E746
.L0803E744:
	movs	r0, #2
.L0803E746:
	add	sp, #4
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_0803E70C, .-func_0803E70C

@ ------------------------------------------------------------
@ func_0803E750  @ ROM 0x03E750  (100 bytes, 46 ins)  [Stan: func_0803EADC @ 0803EADC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E750
	.type func_0803E750, %function
func_0803E750:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r1, [r0]
	movs	r0, #0x7c
	ands	r0, r1
	cmp	r0, #0
	beq	.L0803E76C
	movs	r0, #0
	b	.L0803E7AC
	.word	0x000021CA
.L0803E76C:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r0, #2
	bne	.L0803E78A
	cmp	r1, #3
	bne	.L0803E78A
	movs	r0, #9
	b	.L0803E7AC
.L0803E78A:
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E798
	movs	r0, #8
	b	.L0803E7AC
.L0803E798:
	cmp	r4, #1
	beq	.L0803E7A6
	cmp	r4, #3
	beq	.L0803E7A6
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq	.L0803E7AA
.L0803E7A6:
	movs	r0, #1
	b	.L0803E7AC
.L0803E7AA:
	movs	r0, #2
.L0803E7AC:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E750, .-func_0803E750

@ ------------------------------------------------------------
@ func_0803E7B4  @ ROM 0x03E7B4  (92 bytes, 42 ins)  [Stan: func_0803EB40 @ 0803EB40]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E7B4
	.type func_0803E7B4, %function
func_0803E7B4:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x30]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	blt	.L0803E806
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	cmp	r0, #1
	bne	.L0803E806
	movs	r0, #1
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E7F0
	movs	r0, #4
	b	.L0803E808
	.word	0x000021CA
.L0803E7F0:
	cmp	r4, #0
	bne	.L0803E802
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E7FE
	movs	r0, #2
	b	.L0803E808
.L0803E7FE:
	movs	r0, #3
	b	.L0803E808
.L0803E802:
	movs	r0, #1
	b	.L0803E808
.L0803E806:
	movs	r0, #0
.L0803E808:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803E7B4, .-func_0803E7B4

@ ------------------------------------------------------------
@ func_0803E810  @ ROM 0x03E810  (166 bytes, 74 ins)  [Stan: func_0803EB9C @ 0803EB9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E810
	.type func_0803E810, %function
func_0803E810:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E830
	movs	r0, #0
	b	.L0803E8AA
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E830:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r6, [r4, #1]
	ldrb	r0, [r4, #2]
	mov	r8, r0
	ldrb	r4, [r4, #3]
	ldr	r1, [pc, #0x1c]
	adds	r0, r5, r1
	bl	func_0809DEE4
	adds	r7, r0, #0
	cmp	r7, #4
	bls	.L0803E87E
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E868
	movs	r0, #9
	b	.L0803E8AA
	.word	0x00001E28
.L0803E868:
	cmp	r4, #4
	bne	.L0803E87A
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E876
	movs	r0, #6
	b	.L0803E8AA
.L0803E876:
	movs	r0, #7
	b	.L0803E8AA
.L0803E87A:
	movs	r0, #5
	b	.L0803E8AA
.L0803E87E:
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E890
	movs	r0, #8
	b	.L0803E8AA
.L0803E890:
	cmp	r7, #0
	beq	.L0803E8A8
	cmp	r4, #1
	bne	.L0803E89C
	movs	r0, #3
	b	.L0803E8AA
.L0803E89C:
	cmp	r4, #4
	bne	.L0803E8A4
	movs	r0, #4
	b	.L0803E8AA
.L0803E8A4:
	movs	r0, #2
	b	.L0803E8AA
.L0803E8A8:
	movs	r0, #1
.L0803E8AA:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E810, .-func_0803E810

@ ------------------------------------------------------------
@ func_0803E8B8  @ ROM 0x03E8B8  (124 bytes, 52 ins)  [Stan: func_0803EC44 @ 0803EC44]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E8B8
	.type func_0803E8B8, %function
func_0803E8B8:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1b
	cmp	r0, #0
	bge	.L0803E8D4
	movs	r0, #0
	b	.L0803E92C
	.word	0x21CA0000
	.byte	0x00
	.byte	0x00
.L0803E8D4:
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r6, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E8F4
	movs	r0, #4
	b	.L0803E92C
.L0803E8F4:
	ldr	r0, [pc, #0x1c]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809E710
	cmp	r0, #0
	beq	.L0803E918
	adds	r0, r4, #0
	bl	func_0809E718
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803E918
	movs	r0, #5
	b	.L0803E92C
	.word	0x1DAC0000
	.byte	0x00
	.byte	0x00
.L0803E918:
	cmp	r6, #4
	bne	.L0803E92A
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803E926
	movs	r0, #2
	b	.L0803E92C
.L0803E926:
	movs	r0, #3
	b	.L0803E92C
.L0803E92A:
	movs	r0, #1
.L0803E92C:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803E8B8, .-func_0803E8B8

@ ------------------------------------------------------------
@ func_0803E934  @ ROM 0x03E934  (268 bytes, 66 ins)  [Stan: func_0803ECC0 @ 0803ECC0]
@   refs: 0x0803E9A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803E934
	.type func_0803E934, %function
func_0803E934:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r6, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803E95A
	movs	r0, #5
	b	.L0803EA38
.L0803E95A:
	ldr	r7, [r5, #8]
	ldr	r0, [pc, #0x3c]
	adds	r4, r5, r0
	adds	r0, r4, #0
	bl	func_0809E5A0
	cmp	r0, #0
	beq	.L0803EA18
	adds	r0, r4, #0
	bl	func_0809E5A8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803EA18
	adds	r0, r4, #0
	bl	func_0809E5C4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0803EA18
	subs	r0, r7, #3
	cmp	r0, #1
	bls	.L0803EA18
	adds	r0, r4, #0
	bl	func_0809E5A0
	cmp	r0, #0xd
	bhi	.L0803EA18
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x00001F64
	.word	0x0803E9A4
	.word	0x0803EA18
	.word	0x0803E9DC
	.word	0x0803EA00
	.word	0x0803EA04
	.word	0x0803EA08
	.word	0x0803EA0C
	.word	0x0803EA0C
	.word	0x0803EA0C
	.word	0x0803EA10
	.word	0x0803EA10
	.word	0x0803EA10
	.word	0x0803EA14
	.word	0x0803EA14
	.word	0x0803EA14
	.word	0x004921FA
	.word	0xF7CD1868
	.word	0x2801FA87
	.word	0x2801D006
	.word	0x2802D302
	.word	0xE011D004
	.word	0xE01F2006
	.word	0xE01D2007
	.word	0xE01B200D
	.word	0xE0192008
	.word	0xE0172009
	.word	0xE015200E
	.word	0xE013200A
	.word	0xE011200B
	.word	0xE00F200C
.L0803EA18:
	cmp	r6, #5
	bgt	.L0803EA26
	cmp	r6, #4
	bge	.L0803EA2E
	cmp	r6, #0
	beq	.L0803EA36
	b	.L0803EA2A
.L0803EA26:
	cmp	r6, #6
	beq	.L0803EA32
.L0803EA2A:
	movs	r0, #1
	b	.L0803EA38
.L0803EA2E:
	movs	r0, #2
	b	.L0803EA38
.L0803EA32:
	movs	r0, #3
	b	.L0803EA38
.L0803EA36:
	movs	r0, #4
.L0803EA38:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803E934, .-func_0803E934

@ ------------------------------------------------------------
@ func_0803EA40  @ ROM 0x03EA40  (132 bytes, 59 ins)  [Stan: func_0803EDCC @ 0803EDCC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803EA40
	.type func_0803EA40, %function
func_0803EA40:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r6, [r4, #1]
	ldrb	r0, [r4, #2]
	adds	r7, r0, #0
	ldrb	r4, [r4, #3]
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803EA6C
	movs	r0, #5
	b	.L0803EABC
.L0803EA6C:
	cmp	r6, #2
	bne	.L0803EA8C
	cmp	r7, #0x1e
	bne	.L0803EA8C
	ldr	r1, [pc, #0x10]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1a
	lsrs	r0, r0, #0x1e
	cmp	r0, #2
	beq	.L0803EA8C
	movs	r0, #6
	b	.L0803EABC
	.word	0x21A20000
	.byte	0x00
	.byte	0x00
.L0803EA8C:
	ldr	r1, [pc, #0xc]
	adds	r0, r5, r1
	ldrb	r0, [r0]
	lsls	r0, r0, #0x1c
	cmp	r0, #0
	bge	.L0803EAA0
	movs	r0, #0
	b	.L0803EABC
	.word	0x0000215A
.L0803EAA0:
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803EABA
	cmp	r4, #1
	bne	.L0803EAAE
	movs	r0, #1
	b	.L0803EABC
.L0803EAAE:
	cmp	r4, #3
	bne	.L0803EAB6
	movs	r0, #2
	b	.L0803EABC
.L0803EAB6:
	movs	r0, #3
	b	.L0803EABC
.L0803EABA:
	movs	r0, #4
.L0803EABC:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0803EA40, .-func_0803EA40

@ ------------------------------------------------------------
@ func_0803EAC4  @ ROM 0x03EAC4  (66 bytes, 31 ins)  [Stan: func_0803EE50 @ 0803EE50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803EAC4
	.type func_0803EAC4, %function
func_0803EAC4:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r5, r0, #0
	mov	r4, sp
	adds	r1, r5, #0
	adds	r1, #0x10
	mov	r0, sp
	bl	func_0803D1A0
	ldrb	r0, [r4, #1]
	ldrb	r1, [r4, #2]
	ldrb	r4, [r4, #3]
	bl	func_0803D2B8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0803EAEA
	movs	r0, #4
	b	.L0803EAFE
.L0803EAEA:
	cmp	r4, #1
	bne	.L0803EAFC
	ldr	r0, [r5, #8]
	cmp	r0, #0
	bne	.L0803EAF8
	movs	r0, #2
	b	.L0803EAFE
.L0803EAF8:
	movs	r0, #3
	b	.L0803EAFE
.L0803EAFC:
	movs	r0, #1
.L0803EAFE:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803EAC4, .-func_0803EAC4

@ ------------------------------------------------------------
@ func_0803EB08  @ ROM 0x03EB08  (48 bytes, 23 ins)
@   refs: 0x080E6C50
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803EB08
	.type func_0803EB08, %function
func_0803EB08:
	push	{r4, lr}
	adds	r4, r0, #0
	movs	r0, #0xd3
	lsls	r0, r0, #2
	adds	r1, r4, r0
	ldr	r0, [pc, #0x24]
	str	r0, [r1]
	movs	r2, #0
	str	r2, [r4]
	adds	r0, r4, #0
	adds	r0, #0x24
	movs	r3, #0xda
	lsls	r3, r3, #1
	adds	r1, r4, r3
	str	r2, [r1]
	movs	r1, #0
	movs	r2, #0xc8
	lsls	r2, r2, #1
	bl	func_080D323C
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E6C50
	.word	0x1C03B500
	.word	0x008020D3
	.word	0x4805181A
	.word	0x20016010
	.word	0x28004008
	.word	0x1C18D002
	.word	0xFD58F7C1
	.word	0x4700BC01
	.word	0x080E6C50
	.word	0x4647B5F0
	.word	0xB085B480
	.word	0x29001C05
	.word	0x1C0ED066
	.word	0x220C4668
	.word	0xFAEAF094
	.word	0x9900240C
	.word	0x4281480F
	.word	0x9902D15C
	.word	0x4281480E
	.word	0x9F01D158
	.word	0x60682000
	.word	0xD83542BC
	.word	0x4680A803
	.word	0xA8031931
	.word	0xF0942208
	.word	0x3408FAD5
	.word	0x48079903
	.word	0xD10D4281
	.word	0x60A82000
	.word	0xC9011931
	.word	0x606960E8
	.word	0x0000E01D
	.word	0x46464952
	.word	0x20524353
	.word	0x45444F43
	.word	0x42814806
	.word	0x1930D10C
	.word	0x61296801
	.word	0x18301D20
	.word	0x00896168
	.word	0x61A81840
	.word	0x0000E009
	.word	0x20525453
	.word	0x42814813
	.word	0x1931D103
	.word	0x61E8C901
	.word	0x46416229
	.word	0x18246848
	.word	0xD9CB42BC
	.word	0x28006868
	.word	0x1C28D01A
	.word	0x22DA3024
	.word	0x18A90052
	.word	0x600C2400
	.word	0x3A242100
	.word	0xFB10F094
	.word	0x008921D2
	.word	0x60041868
	.word	0x005222DC
	.word	0x3A2818A8
	.word	0xF0942100
	.word	0x2001FB05
	.word	0xE0026028
	.word	0x504D554A
	.word	0xB0052000
	.word	0x4698BC08
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_0803EB08, .-func_0803EB08

@ ------------------------------------------------------------
@ func_0803EC4C  @ ROM 0x03EC4C  (84 bytes, 25 ins)
@   refs: 0x0803EC78
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803EC4C
	.type func_0803EC4C, %function
func_0803EC4C:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L0803EC98
	cmp	r0, #1
	bne	.L0803EC98
.L0803EC5A:
	adds	r0, r4, #0
	bl	func_0803ED54
	adds	r2, r0, #0
	adds	r0, r2, #3
	cmp	r0, #5
	bhi	.L0803EC94
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0803EC78
	.word	0x0803EC90
	.word	0x0803EC90
	.word	0x0803EC90
	.word	0x0803EC94
	.word	0x0803EC94
	.word	0x0803EC90
	.word	0x60202000
.L0803EC94:
	cmp	r2, #0
	beq	.L0803EC5A
.L0803EC98:
	ldr	r0, [r4]
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x47706800
	.word	0x18406840
	.word	0x207F7801
	.word	0x47704008
	.word	0x18406840
	.word	0x09C07800
	.word	0x00004770
	.size func_0803EC4C, .-func_0803EC4C

@ ------------------------------------------------------------
@ func_0803ECBC  @ ROM 0x03ECBC  (58 bytes, 28 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803ECBC
	.type func_0803ECBC, %function
func_0803ECBC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_0803ECB0
	lsls	r0, r0, #0x18
	ldr	r1, [r5, #4]
	adds	r4, r4, r1
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4, #2]
	lsls	r1, r1, #8
	adds	r2, r2, r1
	ldrb	r1, [r4, #3]
	lsls	r1, r1, #0x10
	adds	r2, r2, r1
	ldrb	r1, [r4, #4]
	lsls	r1, r1, #0x18
	adds	r2, r2, r1
	cmp	r0, #0
	beq	.L0803ECEE
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r2, r2, r0
.L0803ECEE:
	adds	r0, r2, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803ECBC, .-func_0803ECBC

@ ------------------------------------------------------------
@ func_0803ECF8  @ ROM 0x03ECF8  (46 bytes, 22 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803ECF8
	.type func_0803ECF8, %function
func_0803ECF8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_0803ECB0
	lsls	r0, r0, #0x18
	ldr	r1, [r5, #4]
	adds	r4, r4, r1
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4, #2]
	lsls	r1, r1, #8
	adds	r2, r2, r1
	cmp	r0, #0
	beq	.L0803ED1E
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r2, r2, r0
.L0803ED1E:
	adds	r0, r2, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0803ECF8, .-func_0803ECF8

@ ------------------------------------------------------------
@ func_0803ED28  @ ROM 0x03ED28  (40 bytes, 19 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803ED28
	.type func_0803ED28, %function
func_0803ED28:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_0803ECB0
	lsls	r0, r0, #0x18
	ldr	r1, [r5, #4]
	adds	r4, r4, r1
	ldrb	r1, [r4, #1]
	cmp	r0, #0
	beq	.L0803ED48
	movs	r2, #0xd2
	lsls	r2, r2, #2
	adds	r0, r5, r2
	ldr	r0, [r0]
	adds	r1, r1, r0
.L0803ED48:
	adds	r0, r1, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x00004770
	.size func_0803ED28, .-func_0803ED28

@ ------------------------------------------------------------
@ func_0803ED54  @ ROM 0x03ED54  (1790 bytes, 20 ins)
@   refs: 0x0803ED74
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803ED54
	.type func_0803ED54, %function
func_0803ED54:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	ldr	r1, [r5, #8]
	bl	func_0803ECA4
	cmp	r0, #0x24
	bls	.L0803ED66
	b	.L0803F442
.L0803ED66:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803ED74
	.word	0x0803F296
	.word	0x0803EE08
	.word	0x0803EE3E
	.word	0x0803EE78
	.word	0x0803EEAE
	.word	0x0803EEE8
	.word	0x0803EF2A
	.word	0x0803EF66
	.word	0x0803EF92
	.word	0x0803EFBE
	.word	0x0803EFEA
	.word	0x0803F01C
	.word	0x0803F054
	.word	0x0803F08A
	.word	0x0803F0BC
	.word	0x0803F0D2
	.word	0x0803F0E8
	.word	0x0803F0FE
	.word	0x0803F230
	.word	0x0803F11A
	.word	0x0803F14C
	.word	0x0803F17A
	.word	0x0803F19E
	.word	0x0803F1B0
	.word	0x0803F29E
	.word	0x0803F2AA
	.word	0x0803F2D0
	.word	0x0803F2F6
	.word	0x0803F31C
	.word	0x0803F342
	.word	0x0803F368
	.word	0x0803F38E
	.word	0x0803F3AA
	.word	0x0803F3B4
	.word	0x0803F1D8
	.word	0x0803F204
	.word	0x0803F3D6
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6811182A
	.word	0x38040088
	.word	0x68041818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00806810
	.word	0x18183804
	.word	0x00896801
	.word	0x005B23DC
	.word	0x185218EA
	.word	0x60146004
	.word	0x1C2BE22B
	.word	0x24DA3324
	.word	0x19290064
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x68096008
	.word	0x39040089
	.word	0x68081859
	.word	0x23DC0080
	.word	0x18EA005B
	.word	0x68101812
	.word	0x60081900
	.word	0xE20E6010
	.word	0x33241C2B
	.word	0x006424DA
	.word	0x680A1929
	.word	0x38040090
	.word	0x68041818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x00896809
	.word	0x18593904
	.word	0x00806808
	.word	0x005B23DC
	.word	0x181218EA
	.word	0x1B006810
	.word	0x1C2BE7E1
	.word	0x24DA3324
	.word	0x192A0064
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x23DC0089
	.word	0x18EA005B
	.word	0x68111852
	.word	0x60014361
	.word	0xE1D66011
	.word	0x34241C2C
	.word	0x004020DA
	.word	0x681A182B
	.word	0x38040090
	.word	0x68011820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00806818
	.word	0x18263804
	.word	0x29006830
	.word	0xE093D100
	.word	0x22DC0080
	.word	0x18AC0052
	.word	0x68201824
	.word	0xFBAEF091
	.word	0x60206030
	.word	0x1C2CE1B5
	.word	0x20DA3424
	.word	0x182B0040
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x68186018
	.word	0x38040080
	.word	0x68301826
	.word	0xD0732900
	.word	0x22DC0080
	.word	0x18AC0052
	.word	0x68201824
	.word	0xFB92F091
	.word	0x1C2BE7DE
	.word	0x24DA3324
	.word	0x192A0064
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x60011909
	.word	0x1C2BE181
	.word	0x20DA3324
	.word	0x182A0040
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x60011B09
	.word	0x1C2BE16B
	.word	0x21DA3324
	.word	0x186A0049
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x68011818
	.word	0x60014361
	.word	0x1C2BE155
	.word	0x22DA3324
	.word	0x18AC0052
	.word	0x00906822
	.word	0x18183804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x29006020
	.word	0x6824D018
	.word	0x3C0400A4
	.word	0x6820191C
	.word	0xFB34F091
	.word	0xE13C6020
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011818
	.word	0xD0012A00
	.word	0x60201E50
	.word	0xD1022900
	.word	0x42402002
	.word	0x6824E203
	.word	0x3C0400A4
	.word	0x6820191C
	.word	0xFB1CF091
	.word	0xE1206020
	.word	0x34241C2C
	.word	0x004921DA
	.word	0x6811186A
	.word	0x38040088
	.word	0x68031820
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00806810
	.word	0x18213804
	.word	0x68082200
	.word	0xD0022800
	.word	0x43184258
	.word	0x600A0FC2
	.word	0x1C2BE105
	.word	0x24DA3324
	.word	0x192A0064
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68106010
	.word	0x38040080
	.word	0x22001819
	.word	0x28006808
	.word	0x2C00D12F
	.word	0xE02CD0E5
	.word	0x004921DA
	.word	0x68001868
	.word	0x19400080
	.word	0x68013020
	.word	0x60013101
	.word	0x22DAE0E1
	.word	0x18A80052
	.word	0x00806800
	.word	0x30201940
	.word	0x39016801
	.word	0xE0D66001
	.word	0x005B23DA
	.word	0x680018E8
	.word	0x19400080
	.word	0x68013020
	.word	0x60014249
	.word	0x24DAE0CB
	.word	0x19280064
	.word	0x00806800
	.word	0x1C011940
	.word	0x22003120
	.word	0x28006808
	.word	0x2201D1B7
	.word	0x68A9E7B5
	.word	0xF7FF1C28
	.word	0x1C2CFDCD
	.word	0x00803424
	.word	0x20DC1941
	.word	0x18090040
	.word	0x005222DA
	.word	0x681A18AB
	.word	0xD9002A63
	.word	0x0090E17D
	.word	0x68091820
	.word	0x1C506001
	.word	0xE1766018
	.word	0x1C2868A9
	.word	0xFDB4F7FF
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19520092
	.word	0x34040080
	.word	0x18091929
	.word	0x60086A10
	.word	0x28006818
	.word	0xE162D100
	.word	0x60183801
	.word	0x1C2CE15F
	.word	0x20DA3424
	.word	0x182E0040
	.word	0x008A6831
	.word	0x18201F10
	.word	0x29636803
	.word	0xE080D900
	.word	0x600318A0
	.word	0x60301C48
	.word	0x22DAE07B
	.word	0x18A90052
	.word	0x28006808
	.word	0x3801D075
	.word	0xE0726008
	.word	0x1C2868A9
	.word	0xFD82F7FF
	.word	0x1C2B1C04
	.word	0x20DA3324
	.word	0x182A0040
	.word	0x29636811
	.word	0xE136D900
	.word	0x18180088
	.word	0x1C486004
	.word	0xE1306010
	.word	0x1C2868A9
	.word	0xFD8CF7FF
	.word	0x1C2B1C04
	.word	0x21DA3324
	.word	0x186A0049
	.word	0x29636811
	.word	0x0088D804
	.word	0x60041818
	.word	0x60101C48
	.word	0x300368A8
	.word	0xE12160A8
	.word	0x1C2868A9
	.word	0xFD8EF7FF
	.word	0x1C2B1C04
	.word	0x20DA3324
	.word	0x182A0040
	.word	0x29636811
	.word	0x0088D804
	.word	0x60041818
	.word	0x60101C48
	.word	0x300268A8
	.word	0xE10B60A8
	.word	0x34241C2C
	.word	0x004921DA
	.word	0x6819186B
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x00886819
	.word	0x18203804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x42B26018
	.word	0x681ADD06
	.word	0xD8162A63
	.word	0x18200090
	.word	0xE00F2101
	.word	0xDA0742B2
	.word	0x2A63681A
	.word	0x0090D80D
	.word	0x21011820
	.word	0xE0054249
	.word	0x2A63681A
	.word	0x0090D805
	.word	0x21001820
	.word	0x1C506001
	.word	0x68A86018
	.word	0x60A83001
	.word	0x68A9E0D4
	.word	0xF7FF1C28
	.word	0x60A8FD0B
	.word	0x68A9E0CE
	.word	0xF7FF1C28
	.word	0x1C02FD05
	.word	0x300568A8
	.word	0x23DA60A8
	.word	0x18E9005B
	.word	0x00806808
	.word	0x6A001940
	.word	0xDA682800
	.word	0xE06660AA
	.word	0x1C2868A9
	.word	0xFCF2F7FF
	.word	0x68A81C02
	.word	0x60A83005
	.word	0x006424DA
	.word	0x68081929
	.word	0x19400080
	.word	0x28006A00
	.word	0x60AADC55
	.word	0x68A9E053
	.word	0xF7FF1C28
	.word	0x1C02FCDF
	.word	0x300568A8
	.word	0x20DA60A8
	.word	0x18290040
	.word	0x00806808
	.word	0x6A001940
	.word	0xD1422800
	.word	0xE04060AA
	.word	0x1C2868A9
	.word	0xFCCCF7FF
	.word	0x68A81C02
	.word	0x60A83005
	.word	0x005B23DA
	.word	0x680818E9
	.word	0x19400080
	.word	0x28006A00
	.word	0x60AAD02F
	.word	0x68A9E02D
	.word	0xF7FF1C28
	.word	0x1C02FCB9
	.word	0x300568A8
	.word	0x24DA60A8
	.word	0x19290064
	.word	0x00806808
	.word	0x6A001940
	.word	0xDB1C2800
	.word	0xE01A60AA
	.word	0x1C2868A9
	.word	0xFCA6F7FF
	.word	0x68A81C02
	.word	0x60A83005
	.word	0x004020DA
	.word	0x68081829
	.word	0x19400080
	.word	0x28006A00
	.word	0x60AADD09
	.word	0x22DAE007
	.word	0x18A90052
	.word	0x00806808
	.word	0x6A001940
	.word	0x680860A8
	.word	0xD0512800
	.word	0x60083801
	.word	0x68A8E04E
	.word	0x60A83001
	.word	0xE04A2002
	.word	0x1C2868A9
	.word	0xFC80F7FF
	.word	0x68A81C01
	.word	0x60A83005
	.word	0x009B23D3
	.word	0x680018E8
	.word	0x1C286902
	.word	0xFE7CF093
	.word	0x68A9E039
	.word	0xF7FF1C28
	.word	0x6A29FC6F
	.word	0x18400080
	.word	0x180C6800
	.word	0x33081C23
	.word	0x00C06820
	.word	0x18263008
	.word	0x004020DA
	.word	0x6811182A
	.word	0x19400088
	.word	0x90016A00
	.word	0xD0012900
	.word	0x60101E48
	.word	0x90002000
	.word	0x1C311C18
	.word	0x2300AA01
	.word	0xF91CF0A1
	.word	0x42B21C02
	.word	0x6811D006
	.word	0x42819801
	.word	0x6850D102
	.word	0xE00B60A8
	.word	0x28006860
	.word	0x60A8DD01
	.word	0x68A8E006
	.word	0x60A83005
	.byte	0x02
	.byte	0xE0
.L0803F442:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L0803F44A
	.byte	0x00
	.byte	0x20
.L0803F44A:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_0803ED54, .-func_0803ED54

@ ------------------------------------------------------------
@ func_0803F454  @ ROM 0x03F454  (36 bytes, 15 ins)
@   refs: 0x080F9700
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803F454
	.type func_0803F454, %function
func_0803F454:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [r2, #0x10]
	cmp	r1, r0
	bls	.L0803F468
	ldr	r0, [pc, #4]
	b	.L0803F474
	.word	0x97000000
	.byte	0x0F
	.byte	0x08
.L0803F468:
	ldr	r0, [r2, #0x14]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	ldr	r0, [r2, #0x18]
	ldr	r1, [r1]
	adds	r0, r0, r1
.L0803F474:
	pop	{r1}
	bx	r1
	.word	0x1C05B530
	.word	0xF7FF1C0C
	.word	0x20D3FB43
	.word	0x18290080
	.word	0x60084808
	.word	0x008921D4
	.word	0x60041868
	.word	0x009222D5
	.word	0x210018A8
	.word	0x32046001
	.word	0x600118A8
	.word	0xBC301C28
	.word	0x4708BC02
	.word	0x080E6C64
	.word	0x1C06B570
	.word	0x1C151C0C
	.word	0xFB26F7FF
	.word	0x008020D3
	.word	0x48091831
	.word	0x21D46008
	.word	0x18700089
	.word	0x31046004
	.word	0x60051870
	.word	0x008020D6
	.word	0x20001831
	.word	0x1C306008
	.word	0xBC02BC70
	.word	0x00004708
	.word	0x080E6C64
	.word	0x1C04B530
	.word	0x48071C15
	.word	0x18090089
	.word	0x1C206809
	.word	0xFB30F7FF
	.word	0x008020D6
	.word	0x60251824
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x080F8230
	.word	0x009222D5
	.word	0x60011880
	.word	0x00004770
	.word	0x008921D5
	.word	0x21001840
	.word	0x47706001
	.size func_0803F454, .-func_0803F454

@ ------------------------------------------------------------
@ func_0803F52C  @ ROM 0x03F52C  (36 bytes, 18 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803F52C
	.type func_0803F52C, %function
func_0803F52C:
	push	{r4, lr}
	adds	r4, r1, #0
	adds	r1, r0, #0
	adds	r1, #0x24
	movs	r2, #0xda
	lsls	r2, r2, #1
	adds	r3, r0, r2
	ldr	r2, [r3]
	cmp	r2, #0x63
	bhi	.L0803F54A
	lsls	r0, r2, #2
	adds	r0, r1, r0
	str	r4, [r0]
	adds	r0, r2, #1
	str	r0, [r3]
.L0803F54A:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0803F52C, .-func_0803F52C

@ ------------------------------------------------------------
@ func_0803F550  @ ROM 0x03F550  (36 bytes, 17 ins)  [Stan: func_0803F8DC @ 0803F8DC]
@   refs: 0x0803F578
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0803F550
	.type func_0803F550, %function
func_0803F550:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x40
	adds	r5, r0, #0
	movs	r0, #0xa3
	lsls	r0, r0, #1
	cmp	r1, r0
	bls	.L0803F56A
	bl	func_080451E6
.L0803F56A:
	lsls	r0, r1, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0803F578
	.word	0x0803FA94
	.word	0x0803FA9C
	.word	0x0803FAB4
	.word	0x0803FB26
	.word	0x0803FB60
	.word	0x0803FB9A
	.word	0x0803FC7E
	.word	0x0803FC38
	.word	0x0803FCB8
	.word	0x0803FD12
	.word	0x0803FD6A
	.word	0x0803FDC4
	.word	0x0803FE1C
	.word	0x0803FE4A
	.word	0x0803FE90
	.word	0x0803FEBE
	.word	0x0803FF72
	.word	0x0803FEEC
	.word	0x0803FF44
	.word	0x08040E38
	.word	0x08040ED4
	.word	0x0803FBE0
	.word	0x0803FFB8
	.word	0x08040020
	.word	0x08040078
	.word	0x08040090
	.word	0x080400F4
	.word	0x0804010C
	.word	0x08040152
	.word	0x080450F8
	.word	0x0804016A
	.word	0x08040182
	.word	0x0804019A
	.word	0x08040250
	.word	0x080401B2
	.word	0x08040200
	.word	0x08040334
	.word	0x080403F0
	.word	0x080404DC
	.word	0x080405F4
	.word	0x08040684
	.word	0x08040740
	.word	0x0804082C
	.word	0x08040948
	.word	0x080402A0
	.word	0x080402CE
	.word	0x0804031C
	.word	0x08040A90
	.word	0x08040ABE
	.word	0x08040AD6
	.word	0x08040B04
	.word	0x08040B1C
	.word	0x08040B6A
	.word	0x08040BB8
	.word	0x08040C06
	.word	0x08040C30
	.word	0x08040C60
	.word	0x08040CA6
	.word	0x08040CFE
	.word	0x08040D64
	.word	0x08040D80
	.word	0x08040DD8
	.word	0x08040E00
	.word	0x08040F0E
	.word	0x08040FA6
	.word	0x08040FF8
	.word	0x0804104A
	.word	0x080410B0
	.word	0x08041118
	.word	0x08041174
	.word	0x08041188
	.word	0x080411A0
	.word	0x080411F4
	.word	0x08041234
	.word	0x08041286
	.word	0x08040F2C
	.word	0x080412C6
	.word	0x08041304
	.word	0x08041316
	.word	0x08041368
	.word	0x080413B0
	.word	0x080414D4
	.word	0x080414F8
	.word	0x08041530
	.word	0x08041568
	.word	0x080415A4
	.word	0x080415BC
	.word	0x080415E0
	.word	0x08041628
	.word	0x08041670
	.word	0x080450CA
	.word	0x08043F00
	.word	0x08043C52
	.word	0x08043D42
	.word	0x08043D6C
	.word	0x08043D96
	.word	0x08044E62
	.word	0x08044708
	.word	0x08044720
	.word	0x08044738
	.word	0x08044C14
	.word	0x08044C28
	.word	0x08044C3C
	.word	0x08044C50
	.word	0x08044C64
	.word	0x08044C84
	.word	0x08044C9C
	.word	0x08044CB0
	.word	0x0804475C
	.word	0x0804477E
	.word	0x080447A0
	.word	0x08043CC4
	.word	0x08043CEE
	.word	0x08043D18
	.word	0x08043E7A
	.word	0x08043EA8
	.word	0x08043ED0
	.word	0x08043EE8
	.word	0x08044E32
	.word	0x080416B8
	.word	0x08041700
	.word	0x08041748
	.word	0x0804178C
	.word	0x080417D0
	.word	0x08041840
	.word	0x08041884
	.word	0x080418D8
	.word	0x0804192C
	.word	0x08041970
	.word	0x080419AC
	.word	0x080419F4
	.word	0x08041A3C
	.word	0x08041A84
	.word	0x08041AC0
	.word	0x08041B08
	.word	0x08041B4C
	.word	0x08041BA0
	.word	0x08041BF4
	.word	0x08041C3A
	.word	0x08041C68
	.word	0x08041C80
	.word	0x08041CDE
	.word	0x08041CF6
	.word	0x08041D0E
	.word	0x08041D26
	.word	0x08041D3E
	.word	0x08041D56
	.word	0x08041D6E
	.word	0x08041D86
	.word	0x08041D9E
	.word	0x08041CAE
	.word	0x08041CC6
	.word	0x08041DB6
	.word	0x08041DE4
	.word	0x08041DFC
	.word	0x08041E14
	.word	0x08041E2C
	.word	0x08041E44
	.word	0x08041E5C
	.word	0x08041E74
	.word	0x08042164
	.word	0x0804217C
	.word	0x08042194
	.word	0x080431A6
	.word	0x080421AC
	.word	0x080421C4
	.word	0x080421DC
	.word	0x08042210
	.word	0x0804223E
	.word	0x08042256
	.word	0x08041E8C
	.word	0x08041EA4
	.word	0x08041EBC
	.word	0x08041ED4
	.word	0x08041EEC
	.word	0x08041F04
	.word	0x080420AA
	.word	0x080420D2
	.word	0x08042142
	.word	0x080432BC
	.word	0x080432EA
	.word	0x0804338C
	.word	0x080433BA
	.word	0x08041F1C
	.word	0x08041F52
	.word	0x0804340C
	.word	0x0804343A
	.word	0x080447C2
	.word	0x080447E4
	.word	0x08044818
	.word	0x08041F96
	.word	0x08041FEC
	.word	0x0804204C
	.word	0x08044872
	.word	0x08044894
	.word	0x080448C8
	.word	0x08044AB0
	.word	0x08044ABE
	.word	0x080431EC
	.word	0x08044ACC
	.word	0x08044AF6
	.word	0x08042112
	.word	0x0804212A
	.word	0x08042284
	.word	0x080422C8
	.word	0x0804230C
	.word	0x08042364
	.word	0x080423AC
	.word	0x08042414
	.word	0x0804247C
	.word	0x080424B8
	.word	0x080424F2
	.word	0x0804254E
	.word	0x08042520
	.word	0x0804257C
	.word	0x08042594
	.word	0x080425C2
	.word	0x0804261C
	.word	0x08042634
	.word	0x08042668
	.word	0x08042680
	.word	0x080426A8
	.word	0x080426CC
	.word	0x080426F0
	.word	0x08042718
	.word	0x08042748
	.word	0x08042760
	.word	0x0804290C
	.word	0x08042930
	.word	0x08042958
	.word	0x0804298E
	.word	0x080429AC
	.word	0x080429C2
	.word	0x080429E6
	.word	0x08042A08
	.word	0x08042978
	.word	0x08042A26
	.word	0x08042A48
	.word	0x08042A78
	.word	0x0804328C
	.word	0x080432A4
	.word	0x08043470
	.word	0x08043494
	.word	0x080434BC
	.word	0x08043A30
	.word	0x08043AA4
	.word	0x08043ADA
	.word	0x08043B10
	.word	0x08043B3C
	.word	0x08043B68
	.word	0x08043B7E
	.word	0x08044A64
	.word	0x08042064
	.word	0x08042092
	.word	0x08043F46
	.word	0x08043F5E
	.word	0x08043FAA
	.word	0x08044034
	.word	0x0804407A
	.word	0x080440E6
	.word	0x08044100
	.word	0x0804414A
	.word	0x080441D6
	.word	0x0804422E
	.word	0x08044278
	.word	0x080442C2
	.word	0x0804430C
	.word	0x0804418E
	.word	0x08044354
	.word	0x0804439C
	.word	0x0804448A
	.word	0x08044586
	.word	0x080446A8
	.word	0x080446C0
	.word	0x080446D8
	.word	0x080446F0
	.word	0x08044922
	.word	0x08043E20
	.word	0x08043E36
	.word	0x08043E58
	.word	0x080444C4
	.word	0x0804450A
	.word	0x08044538
	.word	0x080449CC
	.word	0x08044A04
	.word	0x08044A24
	.word	0x08044A44
	.word	0x08042AA8
	.word	0x08042DCE
	.word	0x080430CC
	.word	0x080430F8
	.word	0x0804312E
	.word	0x08043154
	.word	0x08043202
	.word	0x08043BA0
	.word	0x08043BF0
	.word	0x08043CAC
	.word	0x08045040
	.word	0x08044F9E
	.word	0x08043DC0
	.word	0x08043DD8
	.word	0x0804499C
	.word	0x08045054
	.word	0x08044BBC
	.word	0x08044BD0
	.word	0x08044BE8
	.word	0x08044BFC
	.word	0x0804510A
	.word	0x08043C66
	.word	0x080449B4
	.word	0x08044B20
	.word	0x08044B54
	.word	0x08044B88
	.word	0x08044CC8
	.word	0x08044D56
	.word	0x08044DAE
	.word	0x08044DEE
	.word	0x08044D80
	.word	0x080451E6
	.word	0x080451E6
	.word	0x080451E6
	.word	0x080451E6
	.word	0x0804513C
	.word	0x080451E6
	.word	0x08045192
	.word	0x0804516E
	.word	0x08041408
	.word	0x004020DA
	.word	0xE0021829
	.word	0x005222DA
	.word	0x680818A9
	.word	0xD1012800
	.word	0xFB9DF005
	.word	0x60083801
	.word	0xFB99F005
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x681118EA
	.word	0x38040088
	.word	0x68001830
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18303804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68146010
	.word	0x380400A0
	.word	0x68011830
	.word	0xD0012C00
	.word	0x60101E60
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFB67F005
	.word	0x96004646
	.word	0xF7D21C3A
	.word	0xF005FA09
	.word	0x1C2EFB60
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006803
	.word	0x1E50D001
	.word	0x21D56020
	.word	0x18680089
	.word	0x29006801
	.word	0xF004D101
	.word	0x1C08FD0E
	.word	0xF7D21C19
	.word	0x1C02FA0D
	.word	0xF93DF005
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682218AC
	.word	0x38040090
	.word	0x68031830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D5
	.word	0x68011868
	.word	0xD1012900
	.word	0xFCF1F004
	.word	0x1C191C08
	.word	0xFA00F7D2
	.word	0xF0051C02
	.word	0x1C2EF920
	.word	0x22DA3624
	.word	0x18AC0052
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFB07F005
	.word	0xF9ECF7D2
	.word	0xFB03F005
	.word	0x37241C2F
	.word	0x006424DA
	.word	0x6831192E
	.word	0x38040088
	.word	0x68031838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00886831
	.word	0x18383804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68346030
	.word	0x380400A0
	.word	0x68011838
	.word	0xD0012C00
	.word	0x60301E60
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFADBF005
	.word	0xFA6CF7D2
	.word	0xFAD7F005
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D56020
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2FAB8
	.word	0xF005F9D5
	.word	0x1C2EFAB4
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006803
	.word	0x1E50D001
	.word	0x21D56020
	.word	0x18680089
	.word	0x29006801
	.word	0xF004D101
	.word	0x1C08FC62
	.word	0xF7D21C19
	.word	0x1C02F999
	.word	0xF891F005
	.word	0x37241C2F
	.word	0x005222DA
	.word	0x683118AE
	.word	0x38040088
	.word	0x68031838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00886831
	.word	0x18383804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68346030
	.word	0x380400A0
	.word	0x68011838
	.word	0xD0012C00
	.word	0x60301E60
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFA6FF005
	.word	0xF7D2041B
	.word	0xF005F99B
	.word	0x1C2FFA6A
	.word	0x20DA3724
	.word	0x182E0040
	.word	0x00886831
	.word	0x18383804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x68316030
	.word	0x38040088
	.word	0x68021838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00A06834
	.word	0x18383804
	.word	0x2C006801
	.word	0x1E60D001
	.word	0x24D56030
	.word	0x192800A4
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2FA42
	.word	0xF005F96F
	.word	0x1C2FFA3E
	.word	0x20DA3724
	.word	0x182E0040
	.word	0x00886831
	.word	0x18383804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x68316030
	.word	0x38040088
	.word	0x68021838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00A06834
	.word	0x18383804
	.word	0x2C006801
	.word	0x1E60D001
	.word	0x24D56030
	.word	0x192800A4
	.word	0x28006800
	.word	0xF005D101
	.word	0x041BFA16
	.word	0xF956F7D2
	.word	0xFA11F005
	.word	0x37241C2F
	.word	0x004020DA
	.word	0x6831182E
	.word	0x38040088
	.word	0x68031838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00886831
	.word	0x18383804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68346030
	.word	0x380400A0
	.word	0x68011838
	.word	0xD0012C00
	.word	0x60301E60
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF9E9F005
	.word	0xF92AF7D2
	.word	0xF9E5F005
	.word	0x007626DA
	.word	0x681A19AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D2FA5E
	.word	0xF001F927
	.word	0x1C2EFA5A
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF9AFF005
	.word	0xF918F7D2
	.word	0xF9ABF005
	.word	0x007626DA
	.word	0x681A19AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2F998
	.word	0xF005F917
	.word	0x24DAF994
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xF981F005
	.word	0xF902F7D2
	.word	0xF97DF005
	.word	0x37241C2F
	.word	0x004020DA
	.word	0x6831182E
	.word	0x38040088
	.word	0x68031838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00886831
	.word	0x18383804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68346030
	.word	0x380400A0
	.word	0x68011838
	.word	0xD0012C00
	.word	0x60301E60
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF955F005
	.word	0xF902F7D2
	.word	0xF951F005
	.word	0x007626DA
	.word	0x681A19AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2F93E
	.word	0xF005F901
	.word	0x1C2EF93A
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF91BF005
	.word	0xF8ECF7D2
	.word	0xF917F005
	.word	0x37241C2F
	.word	0x004020DA
	.word	0x6831182E
	.word	0x38040088
	.word	0x68031838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00886831
	.word	0x18383804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68346030
	.word	0x380400A0
	.word	0x68011838
	.word	0xD0012C00
	.word	0x60301E60
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD0012800
	.word	0xF8D4F7D2
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x18404902
	.word	0xF806F05C
	.word	0xF8E5F005
	.word	0x000034D8
	.word	0x37241C2F
	.word	0x005222DA
	.word	0x683118AE
	.word	0x38040088
	.word	0x68031838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00886831
	.word	0x18383804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68346030
	.word	0x380400A0
	.word	0x68011838
	.word	0xD0012C00
	.word	0x60301E60
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF8BBF005
	.word	0xF8F4F7D2
	.word	0xF8B7F005
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xF93BF001
	.word	0xF8F4F7D2
	.word	0xF937F001
	.word	0x34241C2C
	.word	0x004020DA
	.word	0x6819182B
	.word	0x38040088
	.word	0x68071820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006806
	.word	0x1E50D001
	.word	0x21D56018
	.word	0x18680089
	.word	0x2C006804
	.word	0xF005D101
	.word	0xA803F88C
	.word	0x23002200
	.word	0x00492180
	.word	0x80418001
	.word	0x71828083
	.word	0x720271C2
	.word	0x1C311C20
	.word	0xAB031C3A
	.word	0xF8D6F7D2
	.word	0xF879F005
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xF871F005
	.word	0xF90EF7D2
	.word	0xF86DF005
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682118EC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x24D56020
	.word	0x192800A4
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2F84E
	.word	0xF005F8F3
	.word	0x26D5F84A
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2F842
	.word	0xF005F917
	.word	0x21D5F83E
	.word	0x18680089
	.word	0x28006800
	.word	0xF005D101
	.word	0xF7D2F836
	.word	0xF005F99F
	.word	0x22D5F832
	.word	0x18A80092
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D2F8B6
	.word	0xF001F905
	.word	0x23D5F8B2
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D2F8AA
	.word	0xF001F9BD
	.word	0x24DAF8A6
	.word	0x192A0064
	.word	0x00886811
	.word	0x6A031940
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xF893F001
	.word	0x69281C02
	.word	0xD8064283
	.word	0x00986969
	.word	0x69A91840
	.word	0x18096800
	.word	0x4903E000
	.word	0x22401C10
	.word	0xF9B2F7D2
	.word	0xF881F001
	.word	0x080F9714
	.word	0x004020DA
	.word	0x6811182A
	.word	0x19400088
	.word	0x29006A03
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF001D101
	.word	0x1C02F86C
	.word	0x42836928
	.word	0x6969D806
	.word	0x18400098
	.word	0x680069A9
	.word	0xE0001809
	.word	0x1C104903
	.word	0xF7D22200
	.word	0xF001F98B
	.word	0x0000F85A
	.word	0x080F9714
	.word	0x005B23DA
	.word	0x681118EA
	.word	0x19400088
	.word	0x29006A03
	.word	0x1E48D001
	.word	0x24D56010
	.word	0x192800A4
	.word	0x28006800
	.word	0xF001D101
	.word	0x1C04F844
	.word	0x42836928
	.word	0x6969D806
	.word	0x18400098
	.word	0x680069A9
	.word	0xE0001809
	.word	0x22804903
	.word	0x1C200052
	.word	0xF962F7D2
	.word	0xF831F001
	.word	0x080F9714
	.word	0x007626DA
	.word	0x681A19AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF004D101
	.word	0xF7D2FF90
	.word	0xF004F975
	.word	0x23DAFF8C
	.word	0x18EA005B
	.word	0x00886811
	.word	0x6A031940
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFF79F004
	.word	0x69281C02
	.word	0xD8064283
	.word	0x00986969
	.word	0x69A91840
	.word	0x18096800
	.word	0x4903E000
	.word	0xF7D21C10
	.word	0xF004F96F
	.word	0x0000FF68
	.word	0x080F9714
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFF5DF004
	.word	0xF976F7D2
	.word	0xFF59F004
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6811182A
	.word	0x38040088
	.word	0x68001818
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFFBC
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180E6800
	.word	0x4E05E000
	.word	0xD80942A7
	.word	0x00B86969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A04A05
	.word	0x6969D80A
	.word	0x00984643
	.word	0x69A91840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x24D54B06
	.word	0x192800A4
	.word	0x21006800
	.word	0x91019100
	.word	0xF7D21C31
	.word	0xF000F9A5
	.word	0x0000FF8A
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x007626DA
	.word	0x681119AA
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFF54
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180F6800
	.word	0x4F05E000
	.word	0xD80942A6
	.word	0x00B06969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A04A05
	.word	0x6969D80A
	.word	0x00984643
	.word	0x69A91840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A14B05
	.word	0x6969D80A
	.word	0x00A0464C
	.word	0x69A91840
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x26D54906
	.word	0x19A800B6
	.word	0x91006800
	.word	0x91012100
	.word	0xF7D21C39
	.word	0xF000F92F
	.word	0x0000FF14
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6811182A
	.word	0x38040088
	.word	0x68001818
	.word	0x29004682
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFED4
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180F6800
	.word	0x4F05E000
	.word	0xD80942A6
	.word	0x00B06969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A04A05
	.word	0x6969D80A
	.word	0x00984643
	.word	0x69A91840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A14B05
	.word	0x6969D80A
	.word	0x00B0464E
	.word	0x69A91840
	.word	0x180E6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A24E05
	.word	0x6969D80A
	.word	0x00A04654
	.word	0x69A91840
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x24D54905
	.word	0x192800A4
	.word	0x96006800
	.word	0x1C399101
	.word	0xF8A2F7D2
	.word	0xFE87F000
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x007626DA
	.word	0x681119AA
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFE66
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180B6800
	.word	0x4B05E000
	.word	0xD80942A6
	.word	0x00B06969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x24D54A07
	.word	0x192800A4
	.word	0x21006800
	.word	0x91019100
	.word	0x1C199102
	.word	0xF7D22300
	.word	0xF000F893
	.word	0x0000FE40
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x007626DA
	.word	0x681119AA
	.word	0x38040088
	.word	0x68001818
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFE14
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180E6800
	.word	0x4E05E000
	.word	0xD80942A7
	.word	0x00B86969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A04A05
	.word	0x6969D80A
	.word	0x00984643
	.word	0x69A91840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x24D54B06
	.word	0x192800A4
	.word	0x21006800
	.word	0x91019100
	.word	0x1C319102
	.word	0xF834F7D2
	.word	0xFDE1F000
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x007626DA
	.word	0x681119AA
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFDAC
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180F6800
	.word	0x4F05E000
	.word	0xD80942A6
	.word	0x00B06969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A04A05
	.word	0x6969D80A
	.word	0x00984643
	.word	0x69A91840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A14B05
	.word	0x6969D80A
	.word	0x00A0464C
	.word	0x69A91840
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x26D54906
	.word	0x19A800B6
	.word	0x91006800
	.word	0x91012100
	.word	0x1C399102
	.word	0xFFBEF7D1
	.word	0xFD6BF000
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x004020DA
	.word	0x6811182A
	.word	0x38040088
	.word	0x68001818
	.word	0x29004682
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56010
	.word	0x18680089
	.word	0x28006800
	.word	0xF000D101
	.word	0x692CFD2C
	.word	0xD80642A3
	.word	0x00986969
	.word	0x69A91840
	.word	0x180F6800
	.word	0x4F05E000
	.word	0xD80942A6
	.word	0x00B06969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A04A05
	.word	0x6969D80A
	.word	0x00984643
	.word	0x69A91840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A14B05
	.word	0x6969D80A
	.word	0x00B0464E
	.word	0x69A91840
	.word	0x180E6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A24E05
	.word	0x6969D80A
	.word	0x00A04654
	.word	0x69A91840
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x24D54906
	.word	0x192800A4
	.word	0x96006800
	.word	0x21009101
	.word	0x1C399102
	.word	0xFF30F7D1
	.word	0xFCDDF000
	.word	0x080F9714
	.word	0x33241C2B
	.word	0x007626DA
	.word	0x681119AA
	.word	0x38040088
	.word	0x68001818
	.word	0x29004684
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004682
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001818
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFC95F000
	.word	0x42A3692C
	.word	0x6969D807
	.word	0x18400098
	.word	0x680069A9
	.word	0x46881809
	.word	0x4A05E001
	.word	0x42A64690
	.word	0x6969D808
	.word	0x184000B0
	.word	0x680069A9
	.word	0xE002180A
	.word	0x080F9714
	.word	0x42A74A04
	.word	0x6969D808
	.word	0x184000B8
	.word	0x680069A9
	.word	0xE002180B
	.word	0x080F9714
	.word	0x45A14B05
	.word	0x6969D80A
	.word	0x00B0464E
	.word	0x69A91840
	.word	0x180F6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A24F05
	.word	0x6969D80A
	.word	0x00B04656
	.word	0x69A91840
	.word	0x180E6800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x45A44E05
	.word	0x6969D80A
	.word	0x00A04664
	.word	0x69A91840
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F9714
	.word	0x24D54906
	.word	0x192800A4
	.word	0x97006800
	.word	0x91029601
	.word	0xF7D14641
	.word	0xF000FE8D
	.word	0x0000FC3A
	.word	0x080F9714
	.word	0x007626DA
	.word	0x681A19AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF004D101
	.word	0xF7D1FB98
	.word	0xF004FDBB
	.word	0x23D5FB94
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF004D101
	.word	0xF7D1FB8C
	.word	0xF004FDC5
	.word	0x24DAFB88
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFB75F004
	.word	0xFDB8F7D1
	.word	0xFB71F004
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFB69F004
	.word	0xFE02F7D1
	.word	0xFB65F004
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682118AC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006806
	.word	0x1E58D001
	.word	0x23D56020
	.word	0x18E8009B
	.word	0x29006801
	.word	0xE3D2D100
	.word	0x2001466B
	.word	0x1C087018
	.word	0x23011C31
	.word	0xFE72F7D1
	.word	0x1C2EE3C9
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68061830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x008921D5
	.word	0x68011868
	.word	0xD1002900
	.word	0x466BE3AB
	.word	0x70182001
	.word	0x1C311C08
	.word	0xF7D12300
	.word	0xE3A2FE4B
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682118AC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006806
	.word	0x1E58D001
	.word	0x23D56020
	.word	0x18E8009B
	.word	0x29006801
	.word	0xE384D100
	.word	0x2000466B
	.word	0x1C087018
	.word	0x23001C31
	.word	0xFE24F7D1
	.word	0x24DAE37B
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1002800
	.word	0xF7D1E369
	.word	0xE366FF27
	.word	0x004020DA
	.word	0x681A182B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF004D101
	.word	0x2200FAC8
	.word	0xFEBCF7D1
	.word	0xFAC3F004
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682118EC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x24D56020
	.word	0x192800A4
	.word	0x28006800
	.word	0xF004D101
	.word	0xF7D1FAA4
	.word	0xF004FE69
	.word	0x1C2FFAA0
	.word	0x20DA3724
	.word	0x182E0040
	.word	0x00886831
	.word	0x18383804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x68316030
	.word	0x38040088
	.word	0x68021838
	.word	0xD0012900
	.word	0x60301E48
	.word	0x00A06834
	.word	0x18383804
	.word	0x2C006801
	.word	0x1E60D001
	.word	0x24D56030
	.word	0x192800A4
	.word	0x28006800
	.word	0xF004D101
	.word	0xF7D1FA78
	.word	0xF004FE59
	.word	0x1C2CFA74
	.word	0x26DA3424
	.word	0x19AB0076
	.word	0x00886819
	.word	0x18203804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFA55F004
	.word	0x69281C03
	.word	0xD8064286
	.word	0x00B06969
	.word	0x69A91840
	.word	0x180A6800
	.word	0x4A03E000
	.word	0x1C211C18
	.word	0xFE20F7D1
	.word	0xFA43F004
	.word	0x080F9714
	.word	0xFE1AF08F
	.word	0x48041C04
	.word	0x1C2A4004
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xF9D5F004
	.word	0x00007FFF
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68071830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x00886821
	.word	0x18303804
	.word	0x29006805
	.word	0x1E48D001
	.word	0x42BD6020
	.word	0xF08FDC08
	.word	0x1B79FDF3
	.word	0xF08F3101
	.word	0x1942FC65
	.word	0xF80BF004
	.word	0x2A636822
	.word	0xF004D901
	.word	0x0090FA0C
	.word	0x21001830
	.word	0xFDC9F003
	.word	0x36241C2E
	.word	0x004921DA
	.word	0x6822186C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0xF0041C28
	.word	0x1C02FC9D
	.word	0xFFEDF003
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682118AC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xFFF8F007
	.word	0xF9D7F004
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0x680C18E9
	.word	0x380400A0
	.word	0x68031810
	.word	0x46901C0E
	.word	0xD0012C00
	.word	0x60301E60
	.word	0xD0132B01
	.word	0xDC022B01
	.word	0xD0052B00
	.word	0x2B02E02C
	.word	0x2B03D016
	.word	0xE027D01E
	.word	0x2B636833
	.word	0xF004D901
	.word	0x0098F9B6
	.word	0x21014440
	.word	0xFA7FF002
	.word	0x2B636833
	.word	0xF004D901
	.word	0x0098F9AC
	.word	0x21004440
	.word	0xFA75F002
	.word	0x2B636833
	.word	0xF004D901
	.word	0x0098F9A2
	.word	0x21034440
	.word	0xFA6BF002
	.word	0x2B636833
	.word	0xF004D901
	.word	0x0098F998
	.word	0x21024440
	.word	0xFA61F002
	.word	0x2B636833
	.word	0xF004D901
	.word	0x0098F98E
	.word	0x21014440
	.word	0xFA57F002
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68031830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D5
	.word	0x68011868
	.word	0xD1012900
	.word	0xFB37F003
	.word	0x1C191C08
	.word	0xF87EF7D1
	.word	0xF0031C02
	.word	0x22D4FF66
	.word	0x18A80092
	.word	0x4B046800
	.word	0xF7CE18C0
	.word	0x0600F929
	.word	0xF0040E04
	.word	0x0000F8FB
	.word	0x00001C2C
	.word	0x008921D4
	.word	0x68001868
	.word	0x18844A13
	.word	0xF7CE1C20
	.word	0x0600F919
	.word	0xD1212800
	.word	0xF7CE1C20
	.word	0x1C06F94D
	.word	0xD11B2E01
	.word	0xF7CE1C20
	.word	0x1C01F971
	.word	0x7001A806
	.word	0xF818F7CD
	.word	0x28000600
	.word	0x1C2AD010
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0x2B63680B
	.word	0xF004D901
	.word	0x0098F936
	.word	0x60061810
	.word	0xF8D7F004
	.word	0x00001C2C
	.word	0x31241C29
	.word	0x006424DA
	.word	0x6813192A
	.word	0xD9012B63
	.word	0xF925F004
	.word	0x18080098
	.word	0xF0042100
	.word	0x26D4F8F2
	.word	0x19A800B6
	.word	0x49096800
	.word	0x1C201844
	.word	0xF8DCF7CE
	.word	0x28000600
	.word	0x1C20D10C
	.word	0xF910F7CE
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xF8A9F004
	.word	0x00001C2C
	.word	0x31241C29
	.word	0x006424DA
	.word	0x6813192A
	.word	0xD9012B63
	.word	0xF8FDF004
	.word	0x18080098
	.word	0x42492101
	.word	0xF8C9F004
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x18444909
	.word	0xF7CE1C20
	.word	0x0600F8B3
	.word	0xD10D2800
	.word	0xF7CE1C20
	.word	0x0600F9A9
	.word	0x1C2A0E04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xF87FF004
	.word	0x00001C2C
	.word	0x31241C29
	.word	0x006424DA
	.word	0x6813192A
	.word	0xD9012B63
	.word	0xF8D3F004
	.word	0x18080098
	.word	0xF0042100
	.word	0x26D4F8A0
	.word	0x19A800B6
	.word	0x490E6800
	.word	0x1C201844
	.word	0xF88AF7CE
	.word	0x28000600
	.word	0x1C20D116
	.word	0xF8BEF7CE
	.word	0xD1112800
	.word	0x1C21A803
	.word	0xF8BCF7CE
	.word	0xF7CCA803
	.word	0x1C04FE0D
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00418E9
	.word	0x0000F84E
	.word	0x00001C2C
	.word	0x31241C29
	.word	0x006424DA
	.word	0x6813192A
	.word	0xD9012B63
	.word	0xF8A1F004
	.word	0x18080098
	.word	0x42492101
	.word	0xF86DF004
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x1844490E
	.word	0xF7CE1C20
	.word	0x0600F857
	.word	0xD1172800
	.word	0xF7CE1C20
	.word	0x2801F88B
	.word	0x1C20D112
	.word	0xF8B0F7CE
	.word	0x46681C01
	.word	0x70013019
	.word	0xFF28F7CC
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xF819F004
	.word	0x00001C2C
	.word	0x31241C29
	.word	0x006424DA
	.word	0x6813192A
	.word	0xD9012B63
	.word	0xF86DF004
	.word	0x18080098
	.word	0x42492101
	.word	0xF839F004
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x1844490B
	.word	0xF7CE1C20
	.word	0x0600F823
	.word	0xD1112800
	.word	0xF7CE1C20
	.word	0x2803F857
	.word	0x1C20D10C
	.word	0xF8F2F7CE
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFFEBF003
	.word	0x00001C2C
	.word	0x31241C29
	.word	0x006424DA
	.word	0x6813192A
	.word	0xD9012B63
	.word	0xF83FF004
	.word	0x18080098
	.word	0x42492101
	.word	0xF80BF004
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1002800
	.word	0xF7D2E0BD
	.word	0xE0BAFF9D
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xF827F004
	.word	0xFFA6F7D2
	.word	0xF823F004
	.word	0x005222DA
	.word	0x681A18AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x23D56018
	.word	0x18E8009B
	.word	0x2D006805
	.word	0xE09CD100
	.word	0x1C20AC04
	.word	0xFD5EF7CC
	.word	0x46687821
	.word	0x78003011
	.word	0x43080200
	.word	0x31124669
	.word	0x04097809
	.word	0xA8034301
	.word	0xFEFEF7CD
	.word	0xA9031C28
	.word	0xF7D22200
	.word	0xE084FF23
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D56018
	.word	0x19A800B6
	.word	0x2D006805
	.word	0x466CD073
	.word	0x1C20341A
	.word	0xFE88F7CC
	.word	0xA8037821
	.word	0xFEFCF7CD
	.word	0xA9031C28
	.word	0xF7D22200
	.word	0xE064FF03
	.word	0x004020DA
	.word	0x681A182B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x2D006805
	.word	0xAC04D053
	.word	0xF7CC1C20
	.word	0x7821FD15
	.word	0x30114668
	.word	0x02007800
	.word	0x46694308
	.word	0x78093112
	.word	0x43010409
	.word	0xF7CDA803
	.word	0x1C28FEB5
	.word	0x2201A903
	.word	0xFEDAF7D2
	.word	0x24DAE03B
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680519A8
	.word	0xD02A2D00
	.word	0x341B466C
	.word	0xF7CC1C20
	.word	0x7821FE3F
	.word	0xF7CDA803
	.word	0x1C28FEB3
	.word	0x2201A903
	.word	0xFEBAF7D2
	.word	0x2400E01B
	.word	0x008921D5
	.word	0x68001868
	.word	0xD0032800
	.word	0xFE94F7D2
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0x680B18E9
	.word	0xD8042B63
	.word	0x18100098
	.word	0x1C586004
	.word	0x2C006008
	.word	0xF003D101
	.word	0x2001FF74
	.word	0xFF72F003
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD0F62800
	.word	0xFEC2F7D2
	.word	0x26D4E7F3
	.word	0x19A800B6
	.word	0x49116800
	.word	0x26011844
	.word	0x1C204276
	.word	0xFC74F7CC
	.word	0x28000600
	.word	0x1C20D108
	.word	0xFC5CF7CC
	.word	0xA8071C01
	.word	0xF7CC7001
	.word	0x1C06FBE7
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0x680B18E9
	.word	0xD9012B63
	.word	0xFF47F003
	.word	0x18100098
	.word	0xF0036006
	.word	0x0000FEE8
	.word	0x00001C34
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19844E0E
	.word	0x42762601
	.word	0xF7CC1C20
	.word	0x0600FC4B
	.word	0xD1032800
	.word	0xF7CC1C20
	.word	0x1C06FC4F
	.word	0x32241C2A
	.word	0x004020DA
	.word	0x680B1829
	.word	0xD9012B63
	.word	0xFF23F003
	.word	0x18100098
	.word	0xF0036006
	.word	0x0000FEC4
	.word	0x00001C34
	.word	0x34241C2C
	.word	0x004921DA
	.word	0x6819186B
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x22D46018
	.word	0x18A80092
	.word	0x4B076805
	.word	0x466C18ED
	.word	0x1C20341D
	.word	0xFB8CF7CC
	.word	0xA8037821
	.word	0xF7CC1C32
	.word	0x1C28FBE1
	.word	0x0000E072
	.word	0x00001C34
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19874E01
	.word	0xE0452600
	.word	0x00001BD8
	.word	0xF7CC1C20
	.word	0x1C01FBE7
	.word	0x301E4668
	.word	0xF7CC7001
	.word	0x2805FB71
	.word	0x1C20D037
	.word	0xFBDCF7CC
	.word	0x46681C01
	.word	0x7001301F
	.word	0xFB66F7CC
	.word	0xD02C280D
	.word	0xF7CC1C20
	.word	0x1C01FBD1
	.word	0x7001A808
	.word	0xFB5CF7CC
	.word	0xD0222815
	.word	0xF7CC1C20
	.word	0x1C01FBC7
	.word	0x30214668
	.word	0xF7CC7001
	.word	0x281DFB51
	.word	0x1C20D017
	.word	0xFBBCF7CC
	.word	0x46681C01
	.word	0x70013022
	.word	0xFB46F7CC
	.word	0xD00C2825
	.word	0xF7CC1C20
	.word	0x1C01FBB1
	.word	0x30234668
	.word	0xF7CC7001
	.word	0x282DFB3B
	.word	0xF003D001
	.word	0x3601FEA2
	.word	0xD9012E09
	.word	0xFE9DF003
	.word	0xF7CD1C38
	.word	0x21D4FBBD
	.word	0x18680089
	.word	0x4A056800
	.word	0x1C201884
	.word	0xFBA8F7CC
	.word	0x28000600
	.word	0xF003D0A8
	.word	0x0000FE8C
	.word	0x00001C34
	.word	0x009B23D4
	.word	0x680418E8
	.word	0x19A44E05
	.word	0xF7CCA803
	.word	0x1C20FB61
	.word	0x2202A903
	.word	0xFE2EF091
	.word	0xFE79F003
	.word	0x00001C34
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B03
	.word	0xF8B8F7CE
	.word	0xF0031C02
	.word	0x0000FC58
	.word	0x00001C38
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B03
	.word	0xF8CCF7CE
	.word	0xF0031C02
	.word	0x0000FC3C
	.word	0x00001C38
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF7CE1880
	.word	0x1C04FB97
	.word	0xF7CDA803
	.word	0x9803FD1B
	.word	0xF0036020
	.word	0x0000FE24
	.word	0x00001C38
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x19004C02
	.word	0xF96AF7CE
	.word	0xFDB1F003
	.word	0x00001C38
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A05
	.word	0xF824F7CE
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFDA5F003
	.word	0x00001C38
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D46020
	.word	0x18E8009B
	.word	0x4B036800
	.word	0xF7CE18C0
	.word	0x1C02FBC3
	.word	0xFBDBF003
	.word	0x00001C38
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D46020
	.word	0x18E8009B
	.word	0x4B036800
	.word	0xF7CE18C0
	.word	0x1C02FB65
	.word	0xFBB7F003
	.word	0x00001C38
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D46020
	.word	0x18E8009B
	.word	0x4B036800
	.word	0xF7CE18C0
	.word	0x1C02FBFD
	.word	0xFB93F003
	.word	0x00001C38
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68031830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D4
	.word	0x68001868
	.word	0x2B001C1A
	.word	0x1DDADA00
	.word	0x00D110D2
	.word	0x4B041A59
	.word	0x188018C0
	.word	0x410A7802
	.word	0x40022001
	.word	0xFB6FF003
	.word	0x000021DC
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68031830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D4
	.word	0x68001868
	.word	0x2B001C1A
	.word	0x1DDADA00
	.word	0x00D110D2
	.word	0x4B041A59
	.word	0x188018C0
	.word	0x410A7802
	.word	0x40022001
	.word	0xFB4BF003
	.word	0x000021D4
	.word	0x006424DA
	.word	0x680A1929
	.word	0x19400090
	.word	0x2A006A03
	.word	0x1E50D001
	.word	0x26D46008
	.word	0x19A800B6
	.word	0x1C186802
	.word	0xDA002B00
	.word	0x10C01DD8
	.word	0x1A5900C1
	.word	0x18D24B04
	.word	0x20011812
	.word	0x78114088
	.word	0x70104308
	.word	0xFD2FF003
	.word	0x000021DC
	.word	0x006424DA
	.word	0x6811192A
	.word	0x19400088
	.word	0x29006A03
	.word	0x1E48D001
	.word	0x26D46010
	.word	0x19A800B6
	.word	0x1C196802
	.word	0xDA002B00
	.word	0x10C91DD9
	.word	0x1A1800C8
	.word	0x18D24B04
	.word	0x21011852
	.word	0x78104081
	.word	0x70104388
	.word	0xFD0DF003
	.word	0x000021DC
	.word	0x19642424
	.word	0x20DA46A0
	.word	0x182E0040
	.word	0x00906832
	.word	0x44403804
	.word	0x2A006807
	.word	0x1E50D001
	.word	0x21D46030
	.word	0x18680089
	.word	0x7C456800
	.word	0x18844A0F
	.word	0x18C04B0F
	.word	0xFE62F7CC
	.word	0x7010AA09
	.word	0x1C391C20
	.word	0xF84EF05E
	.word	0x217F2300
	.word	0x402A1C0A
	.word	0x428A4001
	.word	0x2301D100
	.word	0x68311C1A
	.word	0xD9012963
	.word	0xFCDDF003
	.word	0x44400088
	.word	0xF0026002
	.word	0x0000FF35
	.word	0x00001CD4
	.word	0x00001BD8
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B06
	.word	0xFC3EF05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CFAB2
	.word	0x1C02FA7D
	.word	0xFAADF003
	.word	0x00001CD4
	.word	0x31241C29
	.word	0x006424DA
	.word	0x681A192B
	.word	0x38040090
	.word	0x68041808
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18083804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05E1880
	.word	0x2800FC13
	.word	0xF003D101
	.word	0x1C21FC8E
	.word	0xFA6CF05C
	.word	0xFC89F003
	.word	0x00001CD4
	.word	0x31241C29
	.word	0x006424DA
	.word	0x681A192B
	.word	0x38040090
	.word	0x68041808
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18083804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05E1880
	.word	0x2800FBE9
	.word	0xF003D101
	.word	0x1C21FC64
	.word	0xFA56F05C
	.word	0xFC5FF003
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682218EC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B06
	.word	0xFBC8F05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CFA3C
	.word	0x1C02FA09
	.word	0xFA37F003
	.word	0x00001CD4
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05E1880
	.word	0x2800FBA9
	.word	0xF003D101
	.word	0xF05CFC24
	.word	0xF003FA19
	.word	0x0000FC20
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682218EC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B07
	.word	0xFB88F05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CF9FC
	.word	0x0600F9D1
	.word	0xF0030E02
	.word	0x0000F9F6
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B07
	.word	0xFB64F05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CF9D8
	.word	0x0600F9B1
	.word	0xF0030E02
	.word	0x0000F9D2
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B07
	.word	0xFB40F05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CF9B4
	.word	0x0600F991
	.word	0xF0030E02
	.word	0x0000F9AE
	.word	0x00001CD4
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05E1880
	.word	0x2800FB1F
	.word	0xF003D101
	.word	0xF05CFB9A
	.word	0xF003F9A7
	.word	0x0000FB96
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682218EC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B07
	.word	0xFAFEF05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CF972
	.word	0x0600F943
	.word	0xF0030E02
	.word	0x0000F96C
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B06
	.word	0xFBBEF05E
	.word	0x28002200
	.word	0xF003D101
	.word	0xF05CF94E
	.word	0x1C02F9C7
	.word	0xF949F003
	.word	0x00001CD4
	.word	0x31241C29
	.word	0x006424DA
	.word	0x681A192B
	.word	0x38040090
	.word	0x68041808
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18083804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05E1880
	.word	0x2800FB93
	.word	0xF003D101
	.word	0x1C21FB2A
	.word	0xF9B2F05C
	.word	0xFB25F003
	.word	0x00001CD4
	.word	0x31241C29
	.word	0x006424DA
	.word	0x681A192B
	.word	0x38040090
	.word	0x68041808
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18083804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05E1880
	.word	0x2800FB69
	.word	0xF003D101
	.word	0x1C21FB00
	.word	0xF9A0F05C
	.word	0xFAFBF003
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682118EC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x24D56020
	.word	0x192800A4
	.word	0x28006800
	.word	0xF003D101
	.word	0xF7D2FADA
	.word	0xF003FA81
	.word	0x26DAFAD6
	.word	0x19AB0076
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xFAC3F003
	.word	0xFA80F7D2
	.word	0xFABFF003
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFB43F7FF
	.word	0xFF08F7D0
	.word	0xFB3FF7FF
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D56018
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D0FB2C
	.word	0xF7FFFF3B
	.word	0x21D5FB28
	.word	0x18680089
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FB20
	.word	0xF7FFFA27
	.word	0x22D5FB1C
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FB14
	.word	0xF7FFFA65
	.word	0x23D5FB10
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D0FB08
	.word	0xF7FFFF69
	.word	0x24D5FB04
	.word	0x192800A4
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D0FAFC
	.word	0xF7FFFFA7
	.word	0x26D5FAF8
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D0FAF0
	.word	0xF7FFFFE5
	.word	0x21D5FAEC
	.word	0x18680089
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FAE4
	.word	0xF7FFF82B
	.word	0x22D5FAE0
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FAD8
	.word	0xF7FFF869
	.word	0x23D5FAD4
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FACC
	.word	0xF7FFF8A7
	.word	0x24D5FAC8
	.word	0x192800A4
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FAC0
	.word	0xF7FFF8E7
	.word	0x26D5FABC
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FAB4
	.word	0xF7FFF925
	.word	0x21D5FAB0
	.word	0x18680089
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1FAA8
	.word	0xF7FFF963
	.word	0x22DAFAA4
	.word	0x18AB0052
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFA91F7FF
	.word	0xFA2CF7D1
	.word	0xFA8DF7FF
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFA85F7FF
	.word	0xFA72F7D1
	.word	0xFA81F7FF
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFA79F7FF
	.word	0xFAB4F7D1
	.word	0xFA75F7FF
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFA6DF7FF
	.word	0xFAF8F7D1
	.word	0xFA69F7FF
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xFA61F7FF
	.word	0xFB36F7D1
	.word	0xFA5DF7FF
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFA55F7FF
	.word	0xFB74F7D1
	.word	0xFA51F7FF
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFA49F7FF
	.word	0xFBB2F7D1
	.word	0xFA45F7FF
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFA3DF7FF
	.word	0xFBF0F7D1
	.word	0xFA39F7FF
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xF9A5F003
	.word	0xF834F7D2
	.word	0xF9A1F003
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xF999F003
	.word	0xF834F7D2
	.word	0xF995F003
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xF98DF003
	.word	0xF834F7D2
	.word	0xF989F003
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF981F003
	.word	0xF834F7D2
	.word	0xF97DF003
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xF975F003
	.word	0xF834F7D2
	.word	0xF971F003
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xF969F003
	.word	0xF834F7D2
	.word	0xF965F003
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682218AC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x00D22282
	.word	0xF7CA1880
	.word	0x0600FB17
	.word	0xF0020E02
	.word	0x23DAFF44
	.word	0x18E9005B
	.word	0x0090680A
	.word	0x6A041940
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x00C92182
	.word	0x1C211840
	.word	0xFC3CF7CA
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xF92DF003
	.word	0xF7D21C21
	.word	0xF003F80F
	.word	0x1C2EF928
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x290F6020
	.word	0x22D4DD0D
	.word	0x18A80092
	.word	0x23BE6800
	.word	0x18C000DB
	.word	0xF7CA3910
	.word	0x0600FF75
	.word	0xF0020E02
	.word	0x22D4FF04
	.word	0x18A80092
	.word	0x23BE6800
	.word	0x18C000DB
	.word	0xFF52F7CA
	.word	0x0E020600
	.word	0xFEF7F002
	.word	0x006424DA
	.word	0x680A1929
	.word	0x19400090
	.word	0x2A006A04
	.word	0x1E50D001
	.word	0x2C0F6008
	.word	0x26D4DD0B
	.word	0x19A800B6
	.word	0x21BE6800
	.word	0x184000C9
	.word	0x39101C21
	.word	0xF97CF7CB
	.word	0x22D4E009
	.word	0x18A80092
	.word	0x23BE6800
	.word	0x18C000DB
	.word	0xF7CB1C21
	.word	0x26D5F935
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF003D101
	.word	0x1C21F8D2
	.word	0xFFA8F7D1
	.word	0xF8CDF003
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xF8C5F003
	.word	0xFFB4F7D1
	.word	0xF8C1F003
	.word	0x005222DA
	.word	0x681A18AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x23D56018
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF003D101
	.word	0xF7D2F8AE
	.word	0xF003F87F
	.word	0x24D5F8AA
	.word	0x192800A4
	.word	0x28006800
	.word	0xF003D101
	.word	0xF7D2F8A2
	.word	0xF003F881
	.word	0x26D4F89E
	.word	0x19A800B6
	.word	0x21FA6800
	.word	0x18400049
	.word	0xFFD0F7C9
	.word	0xFD4AF7C9
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00318E9
	.word	0x1C2EF82A
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x22D56020
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7D2D002
	.word	0x1C01F811
	.word	0x2A636822
	.word	0xF003D901
	.word	0x0090F86E
	.word	0xF0021830
	.word	0x23D5FC2C
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF003D101
	.word	0xF7D4F862
	.word	0xF003FC25
	.word	0x24D5F85E
	.word	0x192800A4
	.word	0x28006800
	.word	0xF003D101
	.word	0xF7D4F856
	.word	0xF003FC25
	.word	0x2400F852
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD0022800
	.word	0xFFDAF7D1
	.word	0x1C2A1C04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFFE1F002
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xF8C5F7FF
	.word	0xFAC2F7D1
	.word	0xF8C1F7FF
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xF8B9F7FF
	.word	0xFB02F7D1
	.word	0xF8B5F7FF
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xF8ADF7FF
	.word	0xFB44F7D1
	.word	0xF8A9F7FF
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xF8A1F7FF
	.word	0xFC78F7D1
	.word	0xF89DF7FF
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xF895F7FF
	.word	0xFCB6F7D1
	.word	0xF891F7FF
	.word	0x004020DA
	.word	0x680A1829
	.word	0x19400090
	.word	0x2A006A03
	.word	0x1E50D001
	.word	0x21D56008
	.word	0x18680089
	.word	0x28006800
	.word	0xF7FFD101
	.word	0x4259F87E
	.word	0x0FC94319
	.word	0xFCE6F7D1
	.word	0xF877F7FF
	.word	0x005222DA
	.word	0x681A18AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x23D56018
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1F864
	.word	0xF7FFFD31
	.word	0x24D5F860
	.word	0x192800A4
	.word	0x28006800
	.word	0xF7FFD101
	.word	0xF7D1F858
	.word	0xF7FFFD77
	.word	0x26DAF854
	.word	0x19AB0076
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xF841F7FF
	.word	0xFDA6F7D1
	.word	0xF83DF7FF
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682218EC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B06
	.word	0xF85CF05E
	.word	0x28002203
	.word	0xF002D101
	.word	0xF05BFD90
	.word	0x1C02FEEB
	.word	0xFD8BF002
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B06
	.word	0xF83AF05E
	.word	0x28002200
	.word	0xF002D101
	.word	0xF05BFD6E
	.word	0x1C02FECD
	.word	0xFD69F002
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68071830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x22D46020
	.word	0x18A80092
	.word	0x4B076800
	.word	0xF05E18C0
	.word	0x2200F80F
	.word	0xD1012800
	.word	0xFD43F002
	.word	0xF05B1C39
	.word	0x1C02FEA5
	.word	0xFD3DF002
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B07
	.word	0xFFECF05D
	.word	0x28002200
	.word	0xF002D101
	.word	0xF05BFD20
	.word	0x0600FE8D
	.word	0xF0020E02
	.word	0x0000FD1A
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68071830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x22D46020
	.word	0x18A80092
	.word	0x4B0B6800
	.word	0xF05D18C0
	.word	0x2100FFBF
	.word	0xD0052800
	.word	0xF05B1C39
	.word	0x4241FE65
	.word	0x0FC94301
	.word	0x2A636822
	.word	0xF002D901
	.word	0x0090FEF0
	.word	0xF0021830
	.word	0x0000FAAE
	.word	0x00001CD4
	.word	0x34241C2C
	.word	0x007626DA
	.word	0x681919AB
	.word	0x38040088
	.word	0x68071820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006806
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68011820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B06
	.word	0xFF82F05D
	.word	0xD1012800
	.word	0xFEBDF002
	.word	0x1C3A1C31
	.word	0xFE44F05B
	.word	0xFEB7F002
	.word	0x00001CD4
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A066800
	.word	0xF05D1880
	.word	0x2800FF63
	.word	0xF002D101
	.word	0xF05BFE9E
	.word	0xF002FE3B
	.word	0x0000FE9A
	.word	0x00001CD4
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682218EC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x23D52200
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF002D101
	.word	0xF7D3FC7A
	.word	0x0600F8E5
	.word	0xF0020E02
	.word	0x24DAFC74
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFEF3F7FE
	.word	0xF9D4F7D1
	.word	0xFEEFF7FE
	.word	0x004020DA
	.word	0x681A182B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7FED101
	.word	0xF7D1FEDC
	.word	0xF7FEFA61
	.word	0x24DAFED8
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFEC5F7FE
	.word	0xF9F8F7D1
	.word	0xFEC1F7FE
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFEB9F7FE
	.word	0xFE60F7D1
	.word	0xFEB5F7FE
	.word	0x005222DA
	.word	0x681A18AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x23D56018
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF7FED101
	.word	0xF7D1FEA2
	.word	0xF7FEFE93
	.word	0x24DAFE9E
	.word	0x192A0064
	.word	0x00886811
	.word	0x6A031940
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00B626D4
	.word	0x680119A8
	.word	0x180D480D
	.word	0x43184258
	.word	0x23C80FC4
	.word	0x7C08930A
	.word	0x00D108C2
	.word	0x07401A89
	.word	0x18090F40
	.word	0xA80B910B
	.word	0x428BAA0A
	.word	0x1C02D900
	.word	0x1C286812
	.word	0xF0151C21
	.word	0xF002FB07
	.word	0x0000FDE8
	.word	0x00002C1C
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFE69F7FE
	.word	0xFEB0F7D1
	.word	0xFE65F7FE
	.word	0x005222DA
	.word	0x680A18A9
	.word	0x19400090
	.word	0x2A006A03
	.word	0x1E50D001
	.word	0x24D56008
	.word	0x192800A4
	.word	0x28006800
	.word	0xF7FED101
	.word	0x4259FE52
	.word	0x0FC94319
	.word	0xFEE0F7D1
	.word	0xFE4BF7FE
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFE43F7FE
	.word	0xFF28F7D1
	.word	0xFE3FF7FE
	.word	0x008921D4
	.word	0x68011868
	.word	0x18884A05
	.word	0x18C94B05
	.word	0x02C96809
	.word	0xF00F0E09
	.word	0xF002FC93
	.word	0x0000FDA4
	.word	0x00002C4C
	.word	0x00001C9C
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E05
	.word	0xFF22F7CE
	.word	0x1C2A1C04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFD2FF002
	.word	0x00002C74
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A05
	.word	0xFF12F7CE
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFD1DF002
	.word	0x00002C74
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E06
	.word	0xFF02F7CE
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x004020DA
	.word	0xF0021829
	.word	0x0000FD0A
	.word	0x00002C74
	.word	0x004921DA
	.word	0x681A186B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D46018
	.word	0x18A80092
	.word	0x4B036800
	.word	0xF7CE18C0
	.word	0xF002FEF1
	.word	0x0000FD52
	.word	0x00002C74
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E02
	.word	0xFEE6F7CE
	.word	0xFD45F002
	.word	0x00002C74
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A05
	.word	0xFEC8F7CE
	.word	0xD900280F
	.word	0x0080E0BD
	.word	0x18404902
	.word	0x46876800
	.word	0x00002C74
	.word	0x08042788
	.word	0x080427C8
	.word	0x080427DC
	.word	0x080427F0
	.word	0x08042804
	.word	0x08042818
	.word	0x0804282C
	.word	0x08042840
	.word	0x08042854
	.word	0x08042868
	.word	0x0804287C
	.word	0x08042890
	.word	0x080428A4
	.word	0x080428B8
	.word	0x080428CC
	.word	0x080428E0
	.word	0x080428F2
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x006424FA
	.word	0xF7C91900
	.word	0xE08AFD1F
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x004921FA
	.word	0xF7C91840
	.word	0xE080FD0F
	.word	0x009222D4
	.word	0x680018A8
	.word	0x005B23FA
	.word	0xF7C918C0
	.word	0xE076FC7B
	.word	0x00A424D4
	.word	0x68001928
	.word	0x007626FA
	.word	0xF7C91980
	.word	0xE06CFC7F
	.word	0x008921D4
	.word	0x68001868
	.word	0x005222FA
	.word	0xF7C91880
	.word	0xE062FD19
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x006424FA
	.word	0xF7C91900
	.word	0xE058FC8D
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x004921FA
	.word	0xF7C91840
	.word	0xE04EFC75
	.word	0x009222D4
	.word	0x680018A8
	.word	0x005B23FA
	.word	0xF7C918C0
	.word	0xE044FD0F
	.word	0x00A424D4
	.word	0x68001928
	.word	0x007626FA
	.word	0xF7C91980
	.word	0xE03AFD11
	.word	0x008921D4
	.word	0x68001868
	.word	0x005222FA
	.word	0xF7C91880
	.word	0xE030FD13
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x006424FA
	.word	0xF7C91900
	.word	0xE026FD15
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x004921FA
	.word	0xF7C91840
	.word	0xE01CFD17
	.word	0x009222D4
	.word	0x680018A8
	.word	0x005B23FA
	.word	0xF7C918C0
	.word	0xE012FD19
	.word	0x00A424D4
	.word	0x68001928
	.word	0x007626FA
	.word	0xF7C91980
	.word	0xE008FD1B
	.word	0x008921D4
	.word	0x68001868
	.word	0x005222FA
	.word	0xF7C91880
	.word	0x23D4FD1D
	.word	0x18E8009B
	.word	0x4C036800
	.word	0xF7CE1900
	.word	0xF002FE17
	.word	0x0000FC70
	.word	0x00002C74
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x18404905
	.word	0x07807900
	.word	0x1C2A0FC4
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFBFDF002
	.word	0x00001AA8
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E06
	.word	0xFB08F05D
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x004020DA
	.word	0xF0021829
	.word	0x0000FBEA
	.word	0x00001CD4
	.word	0x008921D4
	.word	0x68001868
	.word	0xF7C83054
	.word	0x0600FC03
	.word	0x1C2A0E04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFBD7F002
	.word	0x00A424D4
	.word	0x68001928
	.word	0xF7C83054
	.word	0x0600FBDB
	.word	0xF0020E04
	.word	0x21D4FBC7
	.word	0x18680089
	.word	0xF7CE6800
	.word	0x0600FA57
	.word	0x1C2A0E04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFBBDF002
	.word	0x00A424D4
	.word	0x68001928
	.word	0xF7C83054
	.word	0x0600FBF9
	.word	0xF0020E04
	.word	0x21D4FBAD
	.word	0x18680089
	.word	0x22B26800
	.word	0x18800192
	.word	0xFF18F059
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00218E9
	.word	0x24D4FBA0
	.word	0x192800A4
	.word	0x26B26800
	.word	0x198001B6
	.word	0xFF16F059
	.word	0x1C2A1C04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFB8FF002
	.word	0x008921D4
	.word	0x68001868
	.word	0xFA16F7CE
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00218E9
	.word	0x24D4FB80
	.word	0x192800A4
	.word	0x4E056800
	.word	0x68041980
	.word	0x32241C2A
	.word	0x004020DA
	.word	0xF0021829
	.word	0x0000FB72
	.word	0x00001AA8
	.word	0x004921DA
	.word	0x681A186B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D46018
	.word	0x18A80092
	.word	0x4B036800
	.word	0xF05718C0
	.word	0xF002FDD1
	.word	0x0000FBBA
	.word	0x00001AA8
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x4A036800
	.word	0xF0571880
	.word	0xF002FE2D
	.word	0x0000FBA2
	.word	0x00001AA8
	.word	0x46992364
	.word	0x00B626D4
	.word	0x682019AC
	.word	0x1840490B
	.word	0xFA06F05D
	.word	0x2E001C06
	.word	0xE0B8D000
	.word	0x4A086820
	.word	0xF05B1880
	.word	0x2804FA0B
	.word	0x6820D80C
	.word	0x18C04B04
	.word	0xF9FAF05B
	.word	0x8008A903
	.word	0x0000E006
	.word	0x00001CD4
	.word	0x00001D6C
	.word	0x8006A803
	.word	0x00B626D4
	.word	0x682019AC
	.word	0x18404906
	.word	0xF9F2F05B
	.word	0xD8092804
	.word	0x4A036820
	.word	0xF05B1880
	.word	0xA903F9E1
	.word	0x0000E004
	.word	0x00001E28
	.word	0x2000A903
	.word	0x23D48048
	.word	0x18EC009B
	.word	0x4E066820
	.word	0xF05B1980
	.word	0x2804F9DB
	.word	0x6820D808
	.word	0xF05B1980
	.word	0xA903F9CB
	.word	0x0000E004
	.word	0x00001EB8
	.word	0x2000A903
	.word	0x20D48088
	.word	0x182C0080
	.word	0x49066820
	.word	0xF05B1840
	.word	0x2804F9C5
	.word	0x6820D808
	.word	0x18804A02
	.word	0xF9B4F05B
	.word	0xE003A903
	.word	0x00001EE4
	.word	0x2000A903
	.word	0x23D480C8
	.word	0x18EC009B
	.word	0x4E066820
	.word	0xF05B1980
	.word	0x2804F9AF
	.word	0x6820D808
	.word	0xF05B1980
	.word	0xA903F99F
	.word	0x0000E004
	.word	0x00001F38
	.word	0x2000A903
	.word	0x27018108
	.word	0x4A07427F
	.word	0x20DA2400
	.word	0x182E0040
	.word	0x46A83524
	.word	0x8828AD03
	.word	0xD9054290
	.word	0x1C021C27
	.word	0x0000E012
	.word	0x00007530
	.word	0xD10D4290
	.word	0x42402001
	.word	0xD0084287
	.word	0xF08D920F
	.word	0x1200FEE1
	.word	0x40082101
	.word	0x28009A0F
	.word	0x1C27D100
	.word	0x34013502
	.word	0xDDE22C04
	.word	0xD9002F04
	.word	0x00B8E07F
	.word	0x18404901
	.word	0x46876800
	.word	0x08042C04
	.word	0x08042C18
	.word	0x08042C1E
	.word	0x08042C24
	.word	0x08042C2A
	.word	0x08042C30
	.word	0x46892103
	.word	0x220CE06B
	.word	0xE0684691
	.word	0x46992313
	.word	0x2415E065
	.word	0xE06246A1
	.word	0x46812019
	.word	0x6820E05F
	.word	0x18404908
	.word	0xF944F05D
	.word	0x22DA3803
	.word	0x18AE0052
	.word	0x195B2324
	.word	0x28164698
	.word	0x0080D851
	.word	0x18404902
	.word	0x46876800
	.word	0x00001CD4
	.word	0x08042C64
	.word	0x08042CC0
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CCC
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CD0
	.word	0x08042CF6
	.word	0x08042CDC
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CF6
	.word	0x08042CE8
	.word	0x46A12403
	.word	0x004020DA
	.word	0xE012182E
	.word	0xE00C210C
	.word	0x46992313
	.word	0x006424DA
	.word	0xE00A192E
	.word	0x46B12615
	.word	0x004020DA
	.word	0xE004182E
	.word	0x46892119
	.word	0x005222DA
	.word	0x352418AE
	.word	0x464B46A8
	.word	0xD1012B64
	.word	0x46A12403
	.word	0x38034648
	.word	0xD8352816
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08042D18
	.word	0x08042D98
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042DAA
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042DBC
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D74
	.word	0x08042D86
	.word	0x2B636833
	.word	0xF002D901
	.word	0x0098FA34
	.word	0x21004440
	.word	0x6833E2FD
	.word	0xD9012B63
	.word	0xFA2BF002
	.word	0x44400098
	.word	0xE2F42101
	.word	0x2B636833
	.word	0xF002D901
	.word	0x0098FA22
	.word	0x21024440
	.word	0x6833E2EB
	.word	0xD9012B63
	.word	0xFA19F002
	.word	0x44400098
	.word	0xE2E22103
	.word	0x2B636833
	.word	0xF002D901
	.word	0x0098FA10
	.word	0x21044440
	.word	0x26D4E2D9
	.word	0x19A800B6
	.word	0x480B6807
	.word	0x2605183C
	.word	0xF7CC1C20
	.word	0x0600F9C7
	.word	0xD1042800
	.word	0xF7CC1C20
	.word	0x2800F9FB
	.word	0x4805D00C
	.word	0x21DA6800
	.word	0x18400089
	.word	0x600121AB
	.word	0x0000E155
	.word	0x00001C2C
	.word	0x0300040C
	.word	0x1C21A803
	.word	0xF9ECF7CC
	.word	0x480BAE03
	.word	0x22DA6804
	.word	0x18A40092
	.word	0xF7CA1C30
	.word	0x6020FF37
	.word	0x18F84B07
	.word	0x07007800
	.word	0x24000F47
	.word	0xD9002F04
	.word	0x00B8E10E
	.word	0x18404903
	.word	0x46876800
	.word	0x0300040C
	.word	0x0000219B
	.word	0x08042E50
	.word	0x08042E64
	.word	0x08042EAE
	.word	0x08042FE0
	.word	0x0804300C
	.word	0x08043020
	.word	0xF7CA1C30
	.word	0x285CFF15
	.word	0xE0F5D100
	.word	0xDC0C285C
	.word	0xD100283E
	.word	0x283EE0F0
	.word	0xE0EBDA00
	.word	0xDD00285A
	.word	0x2854E0E8
	.word	0xE0E5DA00
	.word	0x286FE0E6
	.word	0xE0E3D100
	.word	0xDC03286F
	.word	0xD1002864
	.word	0xE0DBE0DE
	.word	0xD1002891
	.word	0x289BE0DA
	.word	0xE0D5D000
	.word	0x1C30E0D6
	.word	0xFEF0F7CA
	.word	0x28443865
	.word	0xE0CDD900
	.word	0x49020080
	.word	0x68001840
	.word	0x00004687
	.word	0x08042ECC
	.word	0x0804305C
	.word	0x08043058
	.word	0x08043058
	.word	0x0804305C
	.word	0x0804305C
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x0804305C
	.word	0x08043058
	.word	0x0804305C
	.word	0x08043058
	.word	0x0804305C
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x0804305C
	.word	0x0804305C
	.word	0x08043058
	.word	0x0804305C
	.word	0x0804305C
	.word	0x0804305C
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x0804305C
	.word	0x08043058
	.word	0x0804305C
	.word	0x0804305C
	.word	0x0804305C
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x0804305C
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x08043058
	.word	0x0804305C
	.word	0x08043058
	.word	0x0804305C
	.word	0xF7CA1C30
	.word	0x287CFE57
	.word	0x287ADC06
	.word	0x2840DA36
	.word	0x2853D034
	.word	0xE02FD032
	.word	0xDC042893
	.word	0xDA2D2892
	.word	0xD02B287E
	.word	0x289EE028
	.word	0xE027D126
	.word	0xF7CA1C30
	.word	0x2883FE41
	.word	0x2886DB20
	.word	0x289FDD20
	.word	0xE01DD11C
	.word	0xF7CA1C30
	.word	0x2879FE37
	.word	0x2876DC0D
	.word	0x284DDA13
	.word	0x284DD011
	.word	0x283FDC02
	.word	0xE00DD00D
	.word	0xD00A2851
	.word	0xD008286D
	.word	0x2881E008
	.word	0x2881D005
	.word	0x28A6DB04
	.word	0x28A3DC02
	.word	0x2401DB00
	.word	0xD0272C00
	.word	0xF7CA1C30
	.word	0x1C04FE43
	.word	0xF7CA1C30
	.word	0x1A24FE59
	.word	0x00B94A03
	.word	0x78001888
	.word	0xDD034284
	.word	0xE0182600
	.word	0x080F9721
	.word	0x18081C50
	.word	0x42847800
	.word	0x2601DD01
	.word	0x1C90E00F
	.word	0x78001808
	.word	0xDD014284
	.word	0xE0082602
	.word	0x18081CD0
	.word	0x78002604
	.word	0xDD024284
	.word	0xE0002603
	.word	0x1C2A2605
	.word	0x24DA3224
	.word	0x19290064
	.word	0x2B63680B
	.word	0xF002D901
	.word	0x0098F892
	.word	0x60061810
	.word	0xF833F002
	.word	0xFC66F08D
	.word	0x20FF1101
	.word	0x22004001
	.word	0x18D04B03
	.word	0x42817800
	.word	0x1C54D804
	.word	0xF81AF002
	.word	0x080F9735
	.word	0x32011A09
	.word	0xD9F22A04
	.word	0xF877F002
	.word	0xFC50F08D
	.word	0x20FF1101
	.word	0x23004001
	.word	0x78104A05
	.word	0xD8094281
	.word	0x1C2A8854
	.word	0x20DA3224
	.word	0x18290040
	.word	0xF805F002
	.word	0x080F973C
	.word	0x32041A09
	.word	0x2B043301
	.word	0xF002D9ED
	.word	0x21D4F85C
	.word	0x18680089
	.word	0x4A066800
	.word	0xF05B1880
	.word	0x0600FBE5
	.word	0x1C2A0E04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFFEBF001
	.word	0x00001FE4
	.word	0x46A12401
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x18474904
	.word	0x22DA2400
	.word	0x18AE0052
	.word	0x46A83524
	.word	0x0000E003
	.word	0x00001FE4
	.word	0x2C093401
	.word	0x1C38D808
	.word	0xF05B1C21
	.word	0x0600FBAB
	.word	0xD1F52800
	.word	0x46992300
	.word	0x29636831
	.word	0xF002D901
	.word	0x0088F826
	.word	0x464C4440
	.word	0xF0016004
	.word	0x1C2EFA7D
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xF88DF7FE
	.word	0xFE3AF7D0
	.word	0xF889F7FE
	.word	0x00A424D4
	.word	0x68001928
	.word	0xF7C63014
	.word	0x0600FC97
	.word	0xF0010E04
	.word	0x20DAFF8D
	.word	0x182B0040
	.word	0x00886819
	.word	0x6A021940
	.word	0xD0012900
	.word	0x60181E48
	.word	0x42826928
	.word	0x6969D806
	.word	0x18400090
	.word	0x680069A9
	.word	0xE000180C
	.word	0x1C204C0D
	.word	0xF87EF090
	.word	0xD91B2801
	.word	0x02007820
	.word	0x18407861
	.word	0x42884909
	.word	0x21D4D114
	.word	0x18680089
	.word	0x4A076804
	.word	0x1C2018A4
	.word	0xF934F7CB
	.word	0x1C201C01
	.word	0xFB94F7CB
	.word	0xFFC1F001
	.word	0x080F9714
	.word	0x0000FF21
	.word	0x00001BD8
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x19804E03
	.word	0xF7CB1C21
	.word	0xF001FB83
	.word	0x0000FFB0
	.word	0x00001BD8
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFFA5F001
	.word	0xFF92F7D0
	.word	0xFFA1F001
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xFF99F001
	.word	0xFF90F7D0
	.word	0xFF95F001
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D56018
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D1FF82
	.word	0xF001F941
	.word	0x1C2AFF7E
	.word	0x20DA3224
	.word	0x18290040
	.word	0x0098680B
	.word	0x18103804
	.word	0x1C0E6804
	.word	0x2B004690
	.word	0x1E58D001
	.word	0x2C1D6030
	.word	0x2C1DD00F
	.word	0x2C12DC02
	.word	0xE001D020
	.word	0xD0242C27
	.word	0x2B636833
	.word	0xF001D901
	.word	0x0098FF60
	.word	0x21004440
	.word	0x21D4E029
	.word	0x18680089
	.word	0x22FA6800
	.word	0x18800052
	.word	0xFE32F7C8
	.word	0x0E020600
	.word	0x29636831
	.word	0xF001D901
	.word	0x0088FF4C
	.word	0x60024440
	.word	0xF9A4F001
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x09C178C0
	.word	0x24D4E006
	.word	0x192800A4
	.word	0x79006800
	.word	0x0FC107C0
	.word	0x2B636833
	.word	0xF001D901
	.word	0x0098FF34
	.word	0x60014440
	.word	0x60301C58
	.word	0xFF2DF001
	.word	0x007626DA
	.word	0x681A19AB
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D1FF1A
	.word	0xF001F8E7
	.word	0x23D4FF16
	.word	0x18EC009B
	.word	0x26FA6820
	.word	0x19800076
	.word	0xFDDCF7C8
	.word	0xD10F285F
	.word	0x31241C29
	.word	0x004020DA
	.word	0x6813182A
	.word	0xD9012B63
	.word	0xFF01F001
	.word	0x18080098
	.word	0x42492101
	.word	0xFECDF001
	.word	0x21FA6820
	.word	0x18400049
	.word	0xFDC4F7C8
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFE8DF001
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D56018
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D1FEDA
	.word	0xF001F8B5
	.word	0x1C2EFED6
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x22D46020
	.word	0x18A80092
	.word	0x23826800
	.word	0x18C000DB
	.word	0xF8F8F7C9
	.word	0x0E020600
	.word	0xFCB5F001
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E05
	.word	0xF948F05B
	.word	0x1C2A1C04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFE4BF001
	.word	0x00001DAC
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A06
	.word	0xF93AF05B
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00118E9
	.word	0x0000FE38
	.word	0x00001DAC
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E07
	.word	0xF922F05B
	.word	0x26514682
	.word	0x3801275F
	.word	0xD9002824
	.word	0x0080E19D
	.word	0x18404902
	.word	0x46876800
	.word	0x00001DAC
	.word	0x080434EC
	.word	0x08043580
	.word	0x08043580
	.word	0x08043580
	.word	0x08043580
	.word	0x08043580
	.word	0x080435EC
	.word	0x080435EC
	.word	0x080435EC
	.word	0x080435EC
	.word	0x080435EC
	.word	0x08043658
	.word	0x08043658
	.word	0x08043658
	.word	0x08043658
	.word	0x08043658
	.word	0x080436C4
	.word	0x080436C4
	.word	0x080436C4
	.word	0x080436C4
	.word	0x080436C4
	.word	0x08043730
	.word	0x08043730
	.word	0x08043730
	.word	0x08043730
	.word	0x08043730
	.word	0x0804379C
	.word	0x0804379C
	.word	0x0804379C
	.word	0x0804379C
	.word	0x0804379C
	.word	0x08043808
	.word	0x0804380C
	.word	0x08043810
	.word	0x08043814
	.word	0x08043816
	.word	0x08043816
	.word	0x08043816
	.word	0x21001C28
	.word	0xFDFAF00A
	.word	0x28000600
	.word	0x4650D01E
	.word	0x28043801
	.word	0x0080D810
	.word	0x18404901
	.word	0x46876800
	.word	0x080435A4
	.word	0x080435B8
	.word	0x080435BC
	.word	0x080435C0
	.word	0x080435C4
	.word	0x080435C8
	.word	0xE12C2601
	.word	0xE12A2602
	.word	0xE1282603
	.word	0xE1262604
	.word	0xE1242607
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A04
	.word	0xF7CB2101
	.word	0xF7CBFA97
	.word	0x2600FCEB
	.word	0x0000E117
	.word	0x00001BD8
	.word	0x21081C28
	.word	0xFDC4F00A
	.word	0x28000600
	.word	0x4650D01E
	.word	0x28043806
	.word	0x0080D810
	.word	0x18404901
	.word	0x46876800
	.word	0x08043610
	.word	0x08043624
	.word	0x08043628
	.word	0x0804362C
	.word	0x08043630
	.word	0x08043634
	.word	0xE0F62609
	.word	0xE0F4260A
	.word	0xE0F2260B
	.word	0xE0F0260C
	.word	0xE0EE260F
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x19004C04
	.word	0xF7CB2100
	.word	0xF7CBFA61
	.word	0x2608FCB5
	.word	0x0000E0E1
	.word	0x00001BD8
	.word	0x21101C28
	.word	0xFD8EF00A
	.word	0x28000600
	.word	0x4650D01E
	.word	0x2804380B
	.word	0x0080D810
	.word	0x18404901
	.word	0x46876800
	.word	0x0804367C
	.word	0x08043690
	.word	0x08043694
	.word	0x08043698
	.word	0x0804369C
	.word	0x080436A0
	.word	0xE0C02611
	.word	0xE0BE2612
	.word	0xE0BC2613
	.word	0xE0BA2614
	.word	0xE0B82617
	.word	0x00B626D4
	.word	0x680019A8
	.word	0x18404904
	.word	0xF7CB2102
	.word	0xF7CBFA2B
	.word	0x2610FC7F
	.word	0x0000E0AB
	.word	0x00001BD8
	.word	0x21181C28
	.word	0xFD58F00A
	.word	0x28000600
	.word	0x4650D01E
	.word	0x28043810
	.word	0x0080D810
	.word	0x18404901
	.word	0x46876800
	.word	0x080436E8
	.word	0x080436FC
	.word	0x08043700
	.word	0x08043704
	.word	0x08043708
	.word	0x0804370C
	.word	0xE08A2619
	.word	0xE088261A
	.word	0xE086261B
	.word	0xE084261C
	.word	0xE082261F
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B04
	.word	0xF7CB2103
	.word	0xF7CBF9F5
	.word	0x2618FC49
	.word	0x0000E075
	.word	0x00001BD8
	.word	0x21201C28
	.word	0xFD22F00A
	.word	0x28000600
	.word	0x4650D01E
	.word	0x28043815
	.word	0x0080D810
	.word	0x18404901
	.word	0x46876800
	.word	0x08043754
	.word	0x08043768
	.word	0x0804376C
	.word	0x08043770
	.word	0x08043774
	.word	0x08043778
	.word	0xE0542621
	.word	0xE0522622
	.word	0xE0502623
	.word	0xE04E2624
	.word	0xE04C2627
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E04
	.word	0xF7CB2104
	.word	0xF7CBF9BF
	.word	0x2620FC13
	.word	0x0000E03F
	.word	0x00001BD8
	.word	0x21281C28
	.word	0xFCECF00A
	.word	0x28000600
	.word	0x4650D01E
	.word	0x2804381A
	.word	0x0080D810
	.word	0x18404901
	.word	0x46876800
	.word	0x080437C0
	.word	0x080437D4
	.word	0x080437D8
	.word	0x080437DC
	.word	0x080437E0
	.word	0x080437E4
	.word	0xE01E2629
	.word	0xE01C262A
	.word	0xE01A262B
	.word	0xE018262C
	.word	0xE016262F
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A04
	.word	0xF7CB2105
	.word	0xF7CBF989
	.word	0x2628FBDD
	.word	0x0000E009
	.word	0x00001BD8
	.word	0xE004272C
	.word	0xE002272D
	.word	0xE000272E
	.word	0x2303272F
	.word	0x24004699
	.word	0x2E5146A0
	.word	0xE0AAD100
	.word	0x008921D4
	.word	0x68001868
	.word	0x18874A0D
	.word	0xF7CA1C38
	.word	0x0600F9EF
	.word	0xD0152800
	.word	0x1C20AC0C
	.word	0xF7CA1C31
	.word	0x7821F963
	.word	0x2201A803
	.word	0xF9B8F7CA
	.word	0xA9031C38
	.word	0xF08F2202
	.word	0x2300FC79
	.word	0x24014699
	.word	0xE04346A0
	.word	0x00001C34
	.word	0x1C382400
	.word	0xF9C0F7CA
	.word	0x46681C01
	.word	0x70013031
	.word	0xF94AF7CA
	.word	0xD10542B0
	.word	0xF7CA1C38
	.word	0x2862F9D1
	.word	0x2401D800
	.word	0xD0082C00
	.word	0x21011C38
	.word	0xF9D2F7CA
	.word	0x46B12600
	.word	0x46802001
	.word	0x21D4E024
	.word	0x186C0089
	.word	0x4A066820
	.word	0x1C311880
	.word	0xF7CC2201
	.word	0x2800FAF9
	.word	0x2301D106
	.word	0x46984699
	.word	0x0000E014
	.word	0x00001C38
	.word	0x24E06820
	.word	0x190000A4
	.word	0x22011C31
	.word	0xFE58F7C7
	.word	0xD1032800
	.word	0x46B12602
	.word	0x46802001
	.word	0x29004641
	.word	0xE08FD100
	.word	0x38054650
	.word	0xD9002819
	.word	0x0080E07F
	.word	0x18404901
	.word	0x46876800
	.word	0x08043904
	.word	0x0804396C
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x0804396C
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x0804396C
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x0804396C
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x0804396C
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x080439F6
	.word	0x0804396C
	.word	0x009222D4
	.word	0x680018A8
	.word	0xFAD8F7CD
	.word	0x2F5FE03D
	.word	0x23D4D039
	.word	0x18EC009B
	.word	0x490A6820
	.word	0x1C301846
	.word	0xFBF0F7CB
	.word	0x28000600
	.word	0x466CD00E
	.word	0x1C203432
	.word	0xF7CA1C39
	.word	0x7821FAC7
	.word	0xF7CB1C30
	.word	0x2200FD0F
	.word	0xE0254691
	.word	0x00001C2C
	.word	0x4B056820
	.word	0x1C3918C0
	.word	0xF7CC2201
	.word	0x2800F9F1
	.word	0x2401D104
	.word	0xE01746A1
	.word	0x00001C38
	.word	0x26FA6820
	.word	0x19800076
	.word	0xFB32F7C8
	.word	0xD00A2800
	.word	0x22011C39
	.word	0xF850F7C8
	.word	0xD1042800
	.word	0x46812002
	.word	0x2101E004
	.word	0x46424688
	.word	0xD0072A00
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x19004C09
	.word	0xFEC8F05A
	.word	0x32241C2A
	.word	0x007626DA
	.word	0x680B19A9
	.word	0xD9012B63
	.word	0xFBE3F001
	.word	0x18100098
	.word	0x6002464A
	.word	0xFB83F001
	.word	0x00001DAC
	.word	0x33241C2B
	.word	0x007626DA
	.word	0x682119AC
	.word	0x38040088
	.word	0x68021818
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00886821
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x21D56020
	.word	0x18680089
	.word	0x2D006805
	.word	0xF001D101
	.word	0x061BFBBC
	.word	0x06120E1B
	.word	0xA90D0E12
	.word	0x4003201F
	.word	0x383F780C
	.word	0x43184020
	.word	0x203F7008
	.word	0x01524002
	.word	0x4804880B
	.word	0x43104018
	.word	0x1C288008
	.word	0xFBA8F7D0
	.word	0xFBA3F001
	.word	0xFFFFF81F
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682218AC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x00D22280
	.word	0xF7C81880
	.word	0x0600F911
	.word	0xF0010E02
	.word	0x1C2EF980
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x22D46020
	.word	0x18A80092
	.word	0x23806800
	.word	0x18C000DB
	.word	0xF90CF7C8
	.word	0x0E020600
	.word	0xF965F001
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x22806800
	.word	0x188000D2
	.word	0xF8ACF7C8
	.word	0xFB55F001
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D46018
	.word	0x19A800B6
	.word	0x22806800
	.word	0x188000D2
	.word	0xF8A6F7C8
	.word	0xFB3FF001
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x00E42480
	.word	0xF7C81900
	.word	0xF001F8E9
	.word	0x21D4FACE
	.word	0x18680089
	.word	0x22806800
	.word	0x188000D2
	.word	0xF91EF7C8
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFAC3F001
	.word	0x00A424D5
	.word	0x6830192E
	.word	0xD1012800
	.word	0xFB1BF001
	.word	0x008921D4
	.word	0x68001868
	.word	0x005222FA
	.word	0xF7C81880
	.word	0x6832F999
	.word	0x00404909
	.word	0x88041840
	.word	0x211D1C10
	.word	0x23701C22
	.word	0xFAECF7CE
	.word	0x21026830
	.word	0x21009100
	.word	0x23701C22
	.word	0xF9A6F7CE
	.word	0xFAFDF001
	.word	0x080F9750
	.word	0x34241C2C
	.word	0x007626DA
	.word	0x681919AB
	.word	0x38040088
	.word	0x68071820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x00886819
	.word	0x18203804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68011820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009222D5
	.word	0x680218A8
	.word	0xD1012A00
	.word	0xFB5FF7FD
	.word	0x43010170
	.word	0x430102B8
	.word	0xF7D01C10
	.word	0xF7FDFCC1
	.word	0x23D5FB56
	.word	0x18E8009B
	.word	0xF7D06800
	.word	0x0600FFF9
	.word	0xF0010E04
	.word	0x1C2EFA5B
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFAA1F001
	.word	0xFD4EF7D1
	.word	0xFA9DF001
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFA95F001
	.word	0xFE86F7D0
	.word	0xFA91F001
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0xF00A1C28
	.word	0x0600F91D
	.word	0xF0010E02
	.word	0x1C2EF876
	.word	0x21DA3624
	.word	0x186C0049
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x1C286020
	.word	0xF94AF00A
	.word	0x0E020600
	.word	0xF861F001
	.word	0x36241C2E
	.word	0x005222DA
	.word	0x682218AC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0xF00A1C28
	.word	0x0600F961
	.word	0xF0010E02
	.word	0x1C2EF84C
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x1C286020
	.word	0xFA0CF00A
	.word	0x0E020600
	.word	0xF837F001
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0xF00A1C28
	.word	0x0600F9AD
	.word	0xF0010E02
	.word	0x1C2EF822
	.word	0x21DA3624
	.word	0x186C0049
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x1C286020
	.word	0xF94EF00A
	.word	0x0E020600
	.word	0xF80DF001
	.word	0x009222D4
	.word	0x680018A8
	.word	0x18C04B02
	.word	0x70012101
	.word	0xFA09F001
	.word	0x000034C5
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68071830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D4
	.word	0x6828186D
	.word	0x1C393054
	.word	0xF980F7C7
	.word	0x0E020600
	.word	0xD1012A00
	.word	0xFFE5F000
	.word	0x30546828
	.word	0xF7C71C39
	.word	0x1C02F983
	.word	0xFFDDF000
	.word	0x009222D4
	.word	0x680018A8
	.word	0x00DB23BE
	.word	0xF7C918C0
	.word	0xF001F8B9
	.word	0x21D4F972
	.word	0x18680089
	.word	0x22BE6800
	.word	0x188000D2
	.word	0xF8C6F7C9
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xF967F001
	.word	0x00A424D4
	.word	0x68001928
	.word	0x00F62682
	.word	0xF7C81980
	.word	0x1C04FBD3
	.word	0x32241C2A
	.word	0x004020DA
	.word	0xF0011829
	.word	0x21D4F956
	.word	0x18680089
	.word	0x4A086800
	.word	0xF7CA1880
	.word	0x23D5FF35
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF7FDD101
	.word	0xF7D0FA32
	.word	0xF7FDF8E7
	.word	0x0000FA2E
	.word	0x00001BD8
	.word	0x00A424D4
	.word	0x68001928
	.word	0x19804E06
	.word	0xFD2EF7CA
	.word	0x0E040600
	.word	0x32241C2A
	.word	0x004020DA
	.word	0xF0011829
	.word	0x0000F92E
	.word	0x00001BD8
	.word	0x008921D4
	.word	0x68001868
	.word	0x18804A02
	.word	0xFDB0F7CB
	.word	0xF981F001
	.word	0x00001C38
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x19004C02
	.word	0xFB60F7CB
	.word	0xF90FF001
	.word	0x00001C38
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D56020
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D0F954
	.word	0xF001FDCF
	.word	0x24D5F950
	.word	0x192800A4
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D0F948
	.word	0xF001FDA9
	.word	0x1C2EF944
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0xF00A1C28
	.word	0x4241F937
	.word	0x0FC94301
	.word	0x2A636822
	.word	0xF001D901
	.word	0x0090F922
	.word	0xF0001830
	.word	0x1C2EFCE0
	.word	0x21DA3624
	.word	0x186A0049
	.word	0x00886811
	.word	0x18303804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18303804
	.word	0x46806800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18303804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68071830
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00A06814
	.word	0x18303804
	.word	0x2C006801
	.word	0x1E60D001
	.word	0x22D56010
	.word	0x18A80092
	.word	0x28006800
	.word	0xF001D101
	.word	0x4644F8E2
	.word	0x464E9400
	.word	0x1C3A9601
	.word	0xFD6CF7D0
	.word	0xF8D9F001
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D56020
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF001D101
	.word	0xF7D0F8BA
	.word	0xF001FDC7
	.word	0x1C2EF8B6
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006806
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xF8A0F00A
	.word	0x29001C01
	.word	0xF001D101
	.word	0x22D5F88E
	.word	0x18A80092
	.word	0x2C006804
	.word	0xF001D101
	.word	0x1C08F886
	.word	0xFDA6F056
	.word	0xF0001C02
	.word	0x2400FC8A
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xF812F001
	.word	0xFD9AF7D0
	.word	0xF80DF001
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xF866F00A
	.word	0x2A001C02
	.word	0xF000D101
	.word	0xF056FE4E
	.word	0x0600FD97
	.word	0xF0000E02
	.word	0x1C2EFE48
	.word	0x21DA3624
	.word	0x186C0049
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0xF00A1C28
	.word	0x2800F841
	.word	0xF001D101
	.word	0xF056F830
	.word	0xF001FD9F
	.word	0x1C2EF82C
	.word	0x22DA3624
	.word	0x18AC0052
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0xF00A1C28
	.word	0x1C02F81F
	.word	0xD1012A00
	.word	0xFE07F000
	.word	0xFD44F056
	.word	0xF0001C02
	.word	0x1C2EFE02
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006807
	.word	0x1E50D001
	.word	0x68216020
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xFFF2F009
	.word	0xD1012800
	.word	0xFFE1F000
	.word	0xF0561C39
	.word	0xF000FD5B
	.word	0x1C2EFFDC
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0xF0091C28
	.word	0x1C02FFCF
	.word	0xD1012A00
	.word	0xFDB7F000
	.word	0xFE66F056
	.word	0x0E020600
	.word	0xFDB1F000
	.word	0x36241C2E
	.word	0x004921DA
	.word	0x6821186C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xFFAAF009
	.word	0x2A001C02
	.word	0xF000D101
	.word	0xF056FD92
	.word	0x0600FE45
	.word	0xF0000E02
	.word	0x1C2EFD8C
	.word	0x22DA3624
	.word	0x18AC0052
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68011830
	.word	0xD0012B00
	.word	0x60201E58
	.word	0xF0091C28
	.word	0x1C02FF85
	.word	0xD1012A00
	.word	0xFD6DF000
	.word	0xFFF2F056
	.word	0x0E020600
	.word	0xFD67F000
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682118EC
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xFF60F009
	.word	0x2A001C02
	.word	0xF000D101
	.word	0xF056FD48
	.word	0x1C02FFDF
	.word	0xFD43F000
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x1C286020
	.word	0xFF3CF009
	.word	0x28002200
	.word	0xF000D101
	.word	0xF056FD24
	.word	0x1C02FC65
	.word	0xFD1FF000
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0x680B18E9
	.word	0x38040098
	.word	0x68041810
	.word	0x46901C0E
	.word	0xD0012B00
	.word	0x60301E58
	.word	0x00886831
	.word	0x44403804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x27006030
	.word	0xD9002A04
	.word	0x0090E15C
	.word	0x18404901
	.word	0x46876800
	.word	0x080443E4
	.word	0x080443F8
	.word	0x08044428
	.word	0x08044448
	.word	0x08044468
	.word	0x08044412
	.word	0x00A424D4
	.word	0x68001928
	.word	0xF7C53014
	.word	0x2800FC1F
	.word	0xE141D100
	.word	0xF91CF057
	.word	0x21D4E039
	.word	0x18680089
	.word	0x4A026800
	.word	0xF0571880
	.word	0xE030F8A5
	.word	0x00001C70
	.word	0x009B23D4
	.word	0x680018E8
	.word	0x00C921BE
	.word	0x1C211840
	.word	0xFFBAF7C8
	.word	0xD1002800
	.word	0xF057E126
	.word	0xE01EF9C1
	.word	0x009222D4
	.word	0x680018A8
	.word	0x00DB23BE
	.word	0x1C2118C0
	.word	0xFFBEF7C8
	.word	0xD1002800
	.word	0xF057E116
	.word	0xE00EFA57
	.word	0x008921D4
	.word	0x68001868
	.word	0x00D22282
	.word	0x1C211880
	.word	0xF9FCF7C8
	.word	0xD1002800
	.word	0xF057E106
	.word	0x1C07F92F
	.word	0x1C2EE102
	.word	0x23DA3624
	.word	0x18EC005B
	.word	0x00886821
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x1C286020
	.word	0xF0092102
	.word	0x1C02FEA9
	.word	0xD1012A00
	.word	0xFC91F000
	.word	0xFA3EF057
	.word	0x0E020600
	.word	0xFC8BF000
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6821182C
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60201E48
	.word	0x00986823
	.word	0x18303804
	.word	0x2B006801
	.word	0x1E58D001
	.word	0x23D56020
	.word	0x18E8009B
	.word	0x28006800
	.word	0xF000D101
	.word	0xF7D2FE72
	.word	0xF000F861
	.word	0x24DAFE6E
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFE5BF000
	.word	0xF89AF7D2
	.word	0xFE57F000
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68031830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D5
	.word	0x68011868
	.word	0xD0062900
	.word	0x1C191C08
	.word	0xF994F7D2
	.word	0xF0001C02
	.word	0x6823FC36
	.word	0xD9012B63
	.word	0xFE37F000
	.word	0x18300098
	.word	0x1C586001
	.word	0xF0006020
	.word	0x1C2AFE30
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0x0098680B
	.word	0x18103804
	.word	0x46816800
	.word	0x46901C0E
	.word	0xD0012B00
	.word	0x60301E58
	.word	0x00886831
	.word	0x44403804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x27006030
	.word	0xD8672A04
	.word	0x49020090
	.word	0x68001840
	.word	0x00004687
	.word	0x080445D0
	.word	0x08044690
	.word	0x080445E4
	.word	0x0804461E
	.word	0x08044658
	.word	0x08044690
	.word	0x20D42400
	.word	0x182D0080
	.word	0x6828E00E
	.word	0x00C921BE
	.word	0x1C211840
	.word	0xFEDAF7C8
	.word	0xD0042800
	.word	0xFCA4F056
	.word	0xD1004548
	.word	0x34013701
	.word	0x22BE6828
	.word	0x188000D2
	.word	0xFC1EF7C8
	.word	0xD3E84284
	.word	0x2400E038
	.word	0x009B23D4
	.word	0xE00E18ED
	.word	0x21BE6828
	.word	0x184000C9
	.word	0xF7C81C21
	.word	0x2800FED1
	.word	0xF056D004
	.word	0x4548FC87
	.word	0x3701D100
	.word	0x68283401
	.word	0x00D222BE
	.word	0xF7C81880
	.word	0x4284FC01
	.word	0xE01BD3E8
	.word	0x23D42400
	.word	0x18ED009B
	.word	0x6828E00E
	.word	0x00C92182
	.word	0x1C211840
	.word	0xF902F7C8
	.word	0xD0042800
	.word	0xFC6AF056
	.word	0xD1004548
	.word	0x34013701
	.word	0x22826828
	.word	0x188000D2
	.word	0xFF62F7C7
	.word	0xD3E84284
	.word	0x29636831
	.word	0xF000D901
	.word	0x0088FDA6
	.word	0x60074440
	.word	0x60301C48
	.word	0xFD9FF000
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFE23F7FC
	.word	0xFADAF7D0
	.word	0xFE1FF7FC
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFD8BF000
	.word	0xFCB8F7D0
	.word	0xFD87F000
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFE0BF7FC
	.word	0xFD32F7D0
	.word	0xFE07F7FC
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFD73F000
	.word	0xFF10F7D0
	.word	0xFD6FF000
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xFDF3F7FC
	.word	0xFFA2F7D0
	.word	0xFDEFF7FC
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD1012800
	.word	0xFDE7F7FC
	.word	0xFFACF7D0
	.word	0xFDE3F7FC
	.word	0x26D52400
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF7CFD003
	.word	0x0600FC4B
	.word	0x1C2A0E04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFCE5F000
	.word	0x21D52400
	.word	0x18680089
	.word	0x28006800
	.word	0xF7D0D002
	.word	0x1C04FFBB
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00018E9
	.word	0x2400FCD4
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD0022800
	.word	0xFFBAF7D0
	.word	0x1C2A1C04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFCC3F000
	.word	0x21D52400
	.word	0x18680089
	.word	0x28006800
	.word	0xF7D0D002
	.word	0x1C04FFB9
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xF00018E9
	.word	0x24D4FCB2
	.word	0x192800A4
	.word	0x26826800
	.word	0x198000F6
	.word	0xFF36F7C7
	.word	0x1C2A1C04
	.word	0x20DA3224
	.word	0x18290040
	.word	0xFCA1F000
	.word	0x36241C2E
	.word	0x004921DA
	.word	0x6822186C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x00DB2382
	.word	0xF7C718C0
	.word	0x0600FF77
	.word	0xE2E00E02
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x00DB2382
	.word	0xF7C818C0
	.word	0x1C01F9B3
	.word	0x2A636822
	.word	0x0090D804
	.word	0x60011830
	.word	0x60201C50
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFCBFF000
	.word	0xF7D2312E
	.word	0xF000F909
	.word	0x26D4FCBA
	.word	0x19A800B6
	.word	0x21BE6800
	.word	0x184000C9
	.word	0xFAFCF7C8
	.word	0x1C2A1C04
	.word	0x23DA3224
	.word	0x18E9005B
	.word	0xFC49F000
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x00DB23BE
	.word	0xF7C818C0
	.word	0x0600FC3B
	.word	0xE2880E02
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x00DB23BE
	.word	0xF7C818C0
	.word	0x1C01FFC9
	.word	0x2A636822
	.word	0x0090D804
	.word	0x60011830
	.word	0x60201C50
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFC67F000
	.word	0xF7D23136
	.word	0xF000F8B1
	.word	0x1C2EFC62
	.word	0x20DA3624
	.word	0x182C0040
	.word	0x00906822
	.word	0x18303804
	.word	0x46806800
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x008921D4
	.word	0x6828186D
	.word	0x00D222BE
	.word	0x46411880
	.word	0xFD2EF7C8
	.word	0x2F001C07
	.word	0x6822D00C
	.word	0xD9012A63
	.word	0xFC41F000
	.word	0x18300090
	.word	0x60012101
	.word	0x60201C50
	.word	0xFC39F000
	.word	0x23BE6828
	.word	0x18C000DB
	.word	0xF7C84641
	.word	0x1C02FD2B
	.word	0xD1002A00
	.word	0x6821E227
	.word	0xD9012963
	.word	0xFC29F000
	.word	0x18300088
	.word	0xE2256007
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFC1DF000
	.word	0xFDE0F7D1
	.word	0xFC19F000
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFC11F000
	.word	0xF8FEF7D1
	.word	0xFC0DF000
	.word	0x004020DA
	.word	0x680A1829
	.word	0x19400090
	.word	0x2A006A06
	.word	0x1E50D001
	.word	0x21D56008
	.word	0x18680089
	.word	0x2C006804
	.word	0xF000D101
	.word	0x1C20FBFA
	.word	0xFDA4F7D1
	.word	0x1C206802
	.word	0xF7CD1C31
	.word	0xE3F0FFCD
	.word	0x22D52400
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7D1D002
	.word	0x8884FD95
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xE38018E9
	.word	0x26D52400
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF7D1D002
	.word	0x7D04FD85
	.word	0x32241C2A
	.word	0x004020DA
	.word	0xE3701829
	.word	0x21D52400
	.word	0x18680089
	.word	0x28006800
	.word	0xF7D1D002
	.word	0x7B44FD75
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xE36018E9
	.word	0x006424DA
	.word	0x6811192A
	.word	0x19400088
	.word	0x29006A03
	.word	0x1E48D001
	.word	0x26D56010
	.word	0x19A800B6
	.word	0x28006800
	.word	0xF7FCD101
	.word	0x1C02FC3A
	.word	0x42836928
	.word	0x6969D806
	.word	0x18400098
	.word	0x680069A9
	.word	0xE0001809
	.word	0x1C104902
	.word	0xFD72F7CD
	.word	0xFC29F7FC
	.word	0x080F9714
	.word	0x008921D4
	.word	0x68001868
	.word	0xFA24F7CC
	.word	0x22D4E393
	.word	0x18A80092
	.word	0xF7CC6800
	.word	0xE38CFA29
	.word	0x006424DA
	.word	0x681A192B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x26D56018
	.word	0x19A800B6
	.word	0x28006800
	.word	0xE37AD100
	.word	0xFF22F7D1
	.word	0x20DAE377
	.word	0x182B0040
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1002800
	.word	0xF7D1E365
	.word	0xE362FF1B
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x682218EC
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x019B23D2
	.word	0xF05718C0
	.word	0x0600F8F7
	.word	0xE1420E02
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x019B23D2
	.word	0xF05718C0
	.word	0x0600F97D
	.word	0xE1280E02
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6822182C
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x009222D4
	.word	0x680018A8
	.word	0x019B23D2
	.word	0xF05718C0
	.word	0x0600F97B
	.word	0xE10E0E02
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1002800
	.word	0xF7D1E30D
	.word	0xE30AFEF9
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xFB8FF7FC
	.word	0xFEFCF7D1
	.word	0xFB8BF7FC
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1002800
	.word	0xF7D1E2F7
	.word	0xE2F4FF03
	.word	0x009222D5
	.word	0x680018A8
	.word	0xD1012800
	.word	0xFB79F7FC
	.word	0xFF06F7D1
	.word	0xFB75F7FC
	.word	0x009B23D5
	.word	0x680018E8
	.word	0xD0012800
	.word	0xFF0EF7D1
	.word	0xE2DF2002
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1002800
	.word	0xF7D1E2D7
	.word	0xE2D4FF13
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1002800
	.word	0xF7D1E2CD
	.word	0xE2CAFF47
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1002800
	.word	0xF7D1E2C3
	.word	0xE2C0FF59
	.word	0x22D5241D
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7D1D002
	.word	0x1C04FF5D
	.word	0x32241C2A
	.word	0x005B23DA
	.word	0xE25018E9
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1012800
	.word	0xFB35F7FC
	.word	0xFF56F7D1
	.word	0xFB31F7FC
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1002800
	.word	0xF7D1E29D
	.word	0xE29AFFB1
	.word	0x008921D5
	.word	0x68001868
	.word	0xD1012800
	.word	0xFB1FF7FC
	.word	0xFFB6F7D1
	.word	0xFB1BF7FC
	.word	0x36241C2E
	.word	0x005B23DA
	.word	0x681118EA
	.word	0x38040088
	.word	0x68001830
	.word	0x29004681
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68001830
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18303804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68146010
	.word	0x380400A0
	.word	0x68061830
	.word	0xD0012C00
	.word	0x60101E60
	.word	0x00A424D5
	.word	0x68011928
	.word	0xD1002900
	.word	0x4640E253
	.word	0x464A9000
	.word	0x0C000410
	.word	0x1C089001
	.word	0x1C3A1C31
	.word	0xFF82F7D1
	.word	0x24DAE247
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1002800
	.word	0xF7D1E235
	.word	0xE232FF83
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x682A182D
	.word	0x38040090
	.word	0x68011830
	.word	0xD0012A00
	.word	0x60281E50
	.word	0x3436466C
	.word	0xF7C81C20
	.word	0x1C20FEB3
	.word	0xFECAF7C8
	.word	0x1C2EE035
	.word	0x21DA3624
	.word	0x186C0049
	.word	0x00906822
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0xA8036020
	.word	0xFF5CF7C8
	.word	0xF7C8A803
	.word	0x0400FF75
	.word	0x68210C02
	.word	0xD9002963
	.word	0x0088E201
	.word	0x60021830
	.word	0x60201C48
	.word	0x1C2EE1FB
	.word	0x22DA3624
	.word	0x18AD0052
	.word	0x0090682A
	.word	0x18303804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x466C6028
	.word	0x1C203437
	.word	0xF88EF7C9
	.word	0xF7C91C20
	.word	0x0400F8A5
	.word	0x68290C02
	.word	0xD9002963
	.word	0x0088E1DF
	.word	0x60021830
	.word	0x60281C48
	.word	0x23DAE1D9
	.word	0x18E9005B
	.word	0x0090680A
	.word	0x6A031940
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x00A424D5
	.word	0x68001928
	.word	0xD1002800
	.word	0x4259E1C7
	.word	0x0FC94319
	.word	0xFF20F7D1
	.word	0x26DAE1C1
	.word	0x19AA0076
	.word	0x00886811
	.word	0x6A001940
	.word	0x29004680
	.word	0x1E48D001
	.word	0x21D46010
	.word	0x18680089
	.word	0x4A136800
	.word	0x1C201884
	.word	0xF972F7CA
	.word	0x28000600
	.word	0x1C20D115
	.word	0xF9A6F7CA
	.word	0xD1102801
	.word	0xF7CA1C20
	.word	0xA90EF9CB
	.word	0x1C087008
	.word	0xF844F7C9
	.word	0x45402100
	.word	0x2101D100
	.word	0xD0022900
	.word	0xF7CA1C20
	.word	0x23D4FA59
	.word	0x18E8009B
	.word	0x4C036800
	.word	0x26001907
	.word	0x0000E028
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x1C311C38
	.word	0xFEEEF7CA
	.word	0xF7CA1C04
	.word	0x0600F8B3
	.word	0xD1182800
	.word	0xF7CA1C20
	.word	0x2801F8C5
	.word	0x1C20D113
	.word	0xF8E6F7CA
	.word	0x31394669
	.word	0x1C087008
	.word	0xF816F7C9
	.word	0x45402100
	.word	0x2101D100
	.word	0xD0042900
	.word	0xF7CAA803
	.word	0x9803F859
	.word	0x36016020
	.word	0xF7CA1C38
	.word	0x4286FB59
	.word	0x26D4D3D6
	.word	0x19AC00B6
	.word	0x21FA6820
	.word	0x18400049
	.word	0xF882F7C7
	.word	0xD1002800
	.word	0x6820E151
	.word	0x005222FA
	.word	0xF7C71880
	.word	0x1C07F879
	.word	0x1C382500
	.word	0xF7C61C29
	.word	0x1C04FD93
	.word	0xF7C91C26
	.word	0x0600F87D
	.word	0xD1162800
	.word	0xF7C91C20
	.word	0x4669F865
	.word	0x7008313A
	.word	0xF7C81C08
	.word	0x2100FFDD
	.word	0xD1004540
	.word	0x29002101
	.word	0xA803D007
	.word	0xF832F7C9
	.word	0xA9031C30
	.word	0xF08E2202
	.word	0x3501F8DB
	.word	0xD9DA2D3F
	.word	0x23DAE123
	.word	0x18E9005B
	.word	0x0090680A
	.word	0x6A071940
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x00B626D4
	.word	0x682019AC
	.word	0x1840490B
	.word	0xF0551C39
	.word	0x6820FE8D
	.word	0xF7C43014
	.word	0x2800FE3B
	.word	0x6820D006
	.word	0xF7C43014
	.word	0x1C39FE35
	.word	0xFE80F055
	.word	0x22826820
	.word	0x188600D2
	.word	0xE00B2400
	.word	0x00001C70
	.word	0x1C211C30
	.word	0xFC3EF7C7
	.word	0xD0022800
	.word	0xF0551C39
	.word	0x3401FE6F
	.word	0xF7C71C30
	.word	0x4284FAA3
	.word	0x23D4D3F0
	.word	0x18E8009B
	.word	0x24BE6800
	.word	0x190500E4
	.word	0xE0092400
	.word	0x1C211C28
	.word	0xF9ECF7C8
	.word	0xD0022800
	.word	0xF0551C39
	.word	0x3401FE57
	.word	0xF7C71C28
	.word	0x4284FF0D
	.word	0xE0D2D3F0
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1002800
	.word	0xF7D1E0CB
	.word	0xE0C8FE51
	.word	0x36241C2E
	.word	0x004020DA
	.word	0x6811182A
	.word	0x38040088
	.word	0x68001830
	.word	0x29004680
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18303804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68146010
	.word	0x380400A0
	.word	0x68061830
	.word	0xD0012C00
	.word	0x60101E60
	.word	0x008921D5
	.word	0x68011868
	.word	0xD1002900
	.word	0x4642E097
	.word	0x20009200
	.word	0x1C089001
	.word	0x1C3A1C31
	.word	0xFE38F7D1
	.word	0x24DAE08D
	.word	0x192B0064
	.word	0x0090681A
	.word	0x6A011940
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x00B626D5
	.word	0x680019A8
	.word	0xD1012800
	.word	0xF907F7FC
	.word	0xFDEAF7D1
	.word	0xF903F7FC
	.word	0x008921D5
	.word	0x68001868
	.word	0xD0702800
	.word	0xFA08F7D1
	.word	0x22D4E06D
	.word	0x18A80092
	.word	0x4B096800
	.word	0xF05518C0
	.word	0x1C04F9A3
	.word	0x32241C2A
	.word	0x007626DA
	.word	0x680B19A9
	.word	0xD85C2B63
	.word	0x18100098
	.word	0x1C586004
	.word	0xE0566008
	.word	0x00002214
	.word	0x004020DA
	.word	0x681A182B
	.word	0x19400090
	.word	0x2A006A01
	.word	0x1E50D001
	.word	0x22D56018
	.word	0x18A80092
	.word	0x28006800
	.word	0xF7FCD101
	.word	0x0409F8CE
	.word	0xF7D00C09
	.word	0xF7FCFA63
	.word	0x1C2CF8C8
	.word	0x23D63424
	.word	0x18E9009B
	.word	0x007626DA
	.word	0x681319AA
	.word	0xD8302B63
	.word	0x18200098
	.word	0x60016809
	.word	0x60101C58
	.word	0x1C2CE029
	.word	0x20DA3424
	.word	0x182B0040
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006801
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68061820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x009222D5
	.word	0x680518A8
	.word	0xD00C2D00
	.word	0x343B466C
	.word	0xF7C81C20
	.word	0x1C20FF81
	.word	0xFFE2F7C8
	.word	0x1C281C02
	.word	0xF7CD1C31
	.word	0x2000FBDB
	.word	0xBC38B010
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4708BC02
	.size func_0803F550, .-func_0803F550
