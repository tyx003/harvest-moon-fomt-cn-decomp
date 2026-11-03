@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x080D0000 - 0x080E0000
@  file offset: 0x0D0000 - 0x0E0000
@  functions : 352
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_080D0010  @ ROM 0x0D0010  (398 bytes, 22 ins)  [Stan: func_080D078C @ 080D078C]
@   refs: 0x080D0038
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0010
	.type func_080D0010, %function
func_080D0010:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r3, r0, #0
	ldr	r0, [pc, #0x18]
	ldr	r2, [r0]
	ldr	r1, [r2]
	adds	r5, r0, #0
	cmp	r1, #4
	bls	.L080D0024
	b	.L080D0190
.L080D0024:
	ldr	r0, [r2]
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0300041C
	.word	0x080D0038
	.word	0x080D0194
	.word	0x080D004C
	.word	0x080D0080
	.word	0x080D00BE
	.word	0x080D0080
	.word	0x68406828
	.word	0xD8002801
	.word	0x2802E09E
	.word	0xE09BD000
	.word	0x68004803
	.word	0x68806819
	.word	0xD0034281
	.word	0xE0942001
	.word	0x03000420
	.word	0x20304902
	.word	0xF0008008
	.word	0xE08BF93F
	.word	0x04000158
	.word	0x6860682C
	.word	0xD0182801
	.word	0xD3022801
	.word	0xD0112802
	.word	0x7818E080
	.word	0xD1092842
	.word	0x78D97898
	.word	0x43080209
	.word	0x428869A1
	.word	0x4669D11E
	.word	0xE0612243
	.word	0xD1712841
	.word	0xE0702005
	.word	0x28467818
	.word	0x2007D0DD
	.word	0x682CE06B
	.word	0x28016860
	.word	0x2801D017
	.word	0x2802D302
	.word	0xE061D05E
	.word	0x28417818
	.word	0x7898D10B
	.word	0x020978D9
	.word	0x69A14308
	.word	0xD0014288
	.word	0xE0562004
	.word	0x22434669
	.word	0x2842E040
	.word	0x2006D150
	.word	0x68A1E04F
	.word	0x428169A0
	.word	0x7818D22A
	.word	0xD1432844
	.word	0x68A17858
	.word	0x401122FF
	.word	0xD13D4288
	.word	0x004068A0
	.word	0x18406921
	.word	0x70017899
	.word	0x704178D9
	.word	0x6890682A
	.word	0x69110040
	.word	0x78011840
	.word	0x02007840
	.word	0x8B904301
	.word	0x83911809
	.word	0x30016890
	.word	0x48046090
	.word	0x20C26801
	.word	0x18090040
	.word	0x30016808
	.word	0xE0216008
	.word	0x03000420
	.word	0x28457818
	.word	0x7898D118
	.word	0x020978D9
	.word	0x8BA14308
	.word	0xD0014281
	.word	0xE0142003
	.word	0x22464669
	.word	0x700A2000
	.word	0x70887048
	.word	0x490370C8
	.word	0x60089800
	.word	0x30016860
	.word	0xE0056060
	.word	0x04000154
	.word	0xE0022008
.L080D0190:
	movs	r0, #9
	b	.L080D0196
	.byte	0x00
	.byte	0x20
.L080D0196:
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080D0010, .-func_080D0010

@ ------------------------------------------------------------
@ func_080D01A0  @ ROM 0x0D01A0  (248 bytes, 20 ins)  [Stan: func_080D091C @ 080D091C]
@   refs: 0x080D01C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D01A0
	.type func_080D01A0, %function
func_080D01A0:
	push	{r4, r5, lr}
	sub	sp, #4
	ldr	r0, [pc, #0x14]
	ldr	r2, [r0]
	ldr	r1, [r2]
	adds	r3, r0, #0
	cmp	r1, #4
	bhi	.L080D028A
	ldr	r0, [r2]
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0300041C
	.word	0x080D01C4
	.word	0x080D028E
	.word	0x080D01D8
	.word	0x080D01E8
	.word	0x080D0278
	.word	0x080D01E8
	.word	0x68486819
	.word	0xD1562801
	.word	0x30016848
	.word	0xE0526048
	.word	0x6868681D
	.word	0xD14E2801
	.word	0x69A868A9
	.word	0xD22D4281
	.word	0x466A68A9
	.word	0x68AC2344
	.word	0x69280049
	.word	0x70131809
	.word	0x78087054
	.word	0x78487090
	.word	0x68A870D0
	.word	0x69290040
	.word	0x78011840
	.word	0x02007840
	.word	0x8BA84301
	.word	0x83A91809
	.word	0x98004908
	.word	0x68A86008
	.word	0x60A83001
	.word	0x28046828
	.word	0x4805D029
	.word	0x20C26801
	.word	0x18090040
	.word	0x30016808
	.word	0xE0206008
	.word	0x04000154
	.word	0x03000420
	.word	0x46698BAA
	.word	0x70082045
	.word	0x70482000
	.word	0x0A12708A
	.word	0x490370CA
	.word	0x60089800
	.word	0x30016868
	.word	0xE00C6068
	.word	0x04000154
	.word	0x68406818
	.word	0xD9062801
	.word	0xD1042802
	.word	0xF838F000
	.byte	0x01
	.byte	0xE0
.L080D028A:
	movs	r0, #9
	b	.L080D0290
	.byte	0x00
	.byte	0x20
.L080D0290:
	add	sp, #4
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080D01A0, .-func_080D01A0

@ ------------------------------------------------------------
@ func_080D0298  @ ROM 0x0D0298  (48 bytes, 24 ins)  [Stan: func_080D0A14 @ 080D0A14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0298
	.type func_080D0298, %function
func_080D0298:
	push	{lr}
	ldr	r0, [pc, #0x2c]
	ldr	r2, [r0]
	ldr	r0, [r2]
	cmp	r0, #1
	bne	.L080D02C4
	ldr	r0, [r2, #4]
	cmp	r0, #2
	bhi	.L080D02C4
	ldr	r0, [pc, #0x20]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x20]
	ldr	r0, [pc, #0x20]
	ldr	r0, [r0]
	ldr	r0, [r0, #4]
	str	r0, [r1]
	adds	r1, #4
	movs	r0, #0x20
	strh	r0, [r1]
	ldr	r0, [r2, #4]
	adds	r0, #1
	str	r0, [r2, #4]
.L080D02C4:
	pop	{r0}
	bx	r0
	.word	0x0300041C
	.word	0x04000150
	.word	0x04000154
	.word	0x03000420
	.size func_080D0298, .-func_080D0298

@ ------------------------------------------------------------
@ func_080D02D8  @ ROM 0x0D02D8  (24 bytes, 12 ins)  [Stan: func_080D0A54 @ 080D0A54]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D02D8
	.type func_080D02D8, %function
func_080D02D8:
	ldr	r1, [pc, #0x14]
	ldr	r2, [r1]
	movs	r1, #0
	str	r1, [r2]
	ldr	r1, [pc, #0x10]
	ldr	r1, [r1]
	movs	r2, #0xc0
	lsls	r2, r2, #1
	adds	r1, r1, r2
	str	r0, [r1]
	bx	lr
	movs	r0, r0
	.word	0x0300041C
	.word	0x03000420
	.size func_080D02D8, .-func_080D02D8

@ ------------------------------------------------------------
@ func_080D02F8  @ ROM 0x0D02F8  (24 bytes, 12 ins)  [Stan: func_080D0A74 @ 080D0A74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D02F8
	.type func_080D02F8, %function
func_080D02F8:
	ldr	r0, [pc, #0x14]
	ldr	r0, [r0]
	movs	r1, #0
	str	r1, [r0]
	ldr	r0, [pc, #0x10]
	ldr	r0, [r0]
	movs	r2, #0xc0
	lsls	r2, r2, #1
	adds	r0, r0, r2
	str	r1, [r0]
	bx	lr
	movs	r0, r0
	.word	0x0300041C
	.word	0x03000420
	.size func_080D02F8, .-func_080D02F8

@ ------------------------------------------------------------
@ func_080D0318  @ ROM 0x0D0318  (34 bytes, 16 ins)  [Stan: func_080D0A94 @ 080D0A94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0318
	.type func_080D0318, %function
func_080D0318:
	push	{r4, r5, lr}
	ldr	r5, [pc, #0x20]
	ldr	r1, [r5]
	movs	r4, #0xbe
	lsls	r4, r4, #1
	adds	r1, r1, r4
	movs	r2, #1
	str	r2, [r1]
	bl	func_080D02D8
	ldr	r0, [r5]
	adds	r0, r0, r4
	movs	r1, #0
	str	r1, [r0]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080D0318, .-func_080D0318

@ ------------------------------------------------------------
@ func_080D0340  @ ROM 0x0D0340  (28 bytes, 14 ins)  [Stan: func_080D0ABC @ 080D0ABC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0340
	.type func_080D0340, %function
func_080D0340:
	push	{r4, lr}
	ldr	r3, [pc, #0x18]
	ldrh	r2, [r3]
	movs	r0, #0
	strh	r0, [r3]
	ldr	r4, [pc, #0x14]
	ldrh	r0, [r4]
	movs	r1, #0x80
	orrs	r0, r1
	strh	r0, [r4]
	strh	r2, [r3]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x04000208
	.word	0x04000200
	.size func_080D0340, .-func_080D0340

@ ------------------------------------------------------------
@ func_080D0364  @ ROM 0x0D0364  (34 bytes, 17 ins)  [Stan: func_080D0AE0 @ 080D0AE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0364
	.type func_080D0364, %function
func_080D0364:
	push	{r4, lr}
	ldr	r4, [pc, #0x20]
	ldrh	r3, [r4]
	movs	r0, #0
	strh	r0, [r4]
	ldr	r2, [pc, #0x1c]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x1c]
	ands	r0, r1
	strh	r0, [r2]
	ldr	r1, [pc, #0x18]
	movs	r0, #0x80
	strh	r0, [r1]
	strh	r3, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x04000208
	.word	0x04000200
	.word	0x0000FF7F
	.word	0x04000202
	.size func_080D0364, .-func_080D0364

@ ------------------------------------------------------------
@ func_080D0398  @ ROM 0x0D0398  (98 bytes, 43 ins)  [Stan: func_080D0B14 @ 080D0B14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0398
	.type func_080D0398, %function
func_080D0398:
	push	{r4, lr}
	adds	r3, r1, #0
	ldr	r2, [pc, #0x28]
	ldrh	r1, [r2]
	adds	r4, r1, #0
	movs	r1, #0
	strh	r1, [r2]
	cmp	r0, #0
	beq	.L080D03B4
	ldr	r1, [pc, #0x20]
	movs	r2, #0x80
	lsls	r2, r2, #8
	adds	r0, r2, #0
	strh	r0, [r1]
.L080D03B4:
	ldr	r1, [pc, #0x14]
	movs	r2, #0xc0
	lsls	r2, r2, #8
	adds	r0, r2, #0
	strh	r0, [r1]
	cmp	r3, #0
	bne	.L080D03D4
	ldr	r0, [pc, #0xc]
	strh	r3, [r0]
	b	.L080D03DA
	.word	0x04000208
	.word	0x04000134
	.word	0x04000158
.L080D03D4:
	ldr	r1, [pc, #0x24]
	movs	r0, #0x30
	strh	r0, [r1]
.L080D03DA:
	ldr	r0, [pc, #0x24]
	ldr	r0, [r0]
	ldr	r1, [pc, #0x24]
	movs	r0, #0
	str	r0, [r1]
	subs	r1, #0x14
	movs	r0, #0x47
	strh	r0, [r1]
	adds	r1, #0xc2
	movs	r0, #0x80
	strh	r0, [r1]
	ldr	r0, [pc, #0x14]
	strh	r4, [r0]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x04000158
	.word	0x04000150
	.word	0x04000154
	.word	0x04000208
	.size func_080D0398, .-func_080D0398

@ ------------------------------------------------------------
@ func_080D040C  @ ROM 0x0D040C  (24 bytes, 12 ins)  [Stan: func_080D0B88 @ 080D0B88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D040C
	.type func_080D040C, %function
func_080D040C:
	ldr	r0, [pc, #0x14]
	ldr	r1, [r0]
	movs	r2, #0
	str	r2, [r1, #0x34]
	str	r2, [r1, #0x38]
	ldr	r3, [pc, #0x10]
	adds	r0, r1, #0
	adds	r0, #0x3c
	str	r0, [r3]
	str	r2, [r1, #0x3c]
	bx	lr
	movs	r0, r0
	.word	0x03000420
	.word	0x0300041C
	.size func_080D040C, .-func_080D040C

@ ------------------------------------------------------------
@ func_080D042C  @ ROM 0x0D042C  (52 bytes, 25 ins)  [Stan: func_080D0BA8 @ 080D0BA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D042C
	.type func_080D042C, %function
func_080D042C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [pc, #0x2c]
	ldr	r4, [r0]
	ldr	r0, [r4, #0x38]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0706
	str	r0, [r4, #0x38]
	movs	r0, #0
	str	r0, [r5, #4]
	str	r0, [r5, #8]
	ldr	r0, [r4, #0x38]
	lsls	r0, r0, #5
	adds	r4, r4, r0
	adds	r4, #0x3c
	ldm	r5!, {r0, r1, r2}
	stm	r4!, {r0, r1, r2}
	ldm	r5!, {r0, r1, r2}
	stm	r4!, {r0, r1, r2}
	ldm	r5!, {r0, r1}
	stm	r4!, {r0, r1}
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.size func_080D042C, .-func_080D042C

@ ------------------------------------------------------------
@ func_080D0464  @ ROM 0x0D0464  (40 bytes, 19 ins)  [Stan: func_080D0BE0 @ 080D0BE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0464
	.type func_080D0464, %function
func_080D0464:
	push	{r4, lr}
	ldr	r0, [pc, #0x24]
	ldr	r4, [r0]
	ldr	r1, [r4, #0x34]
	ldr	r0, [r4, #0x38]
	cmp	r1, r0
	beq	.L080D0486
	adds	r0, r1, #1
	movs	r1, #0xa
	bl	func_080D0706
	str	r0, [r4, #0x34]
	ldr	r1, [pc, #0x10]
	lsls	r0, r0, #5
	adds	r0, #0x3c
	adds	r0, r4, r0
	str	r0, [r1]
.L080D0486:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.word	0x0300041C
	.size func_080D0464, .-func_080D0464

@ ------------------------------------------------------------
@ func_080D0494  @ ROM 0x0D0494  (24 bytes, 12 ins)  [Stan: func_080D0C10 @ 080D0C10]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0494
	.type func_080D0494, %function
func_080D0494:
	push	{lr}
	movs	r2, #0
	ldr	r0, [pc, #0x10]
	ldr	r0, [r0]
	ldr	r1, [r0, #0x34]
	ldr	r0, [r0, #0x38]
	cmp	r1, r0
	bne	.L080D04A6
	movs	r2, #1
.L080D04A6:
	adds	r0, r2, #0
	pop	{r1}
	bx	r1
	.word	0x03000420
	.size func_080D0494, .-func_080D0494

@ ------------------------------------------------------------
@ func_080D04B0  @ ROM 0x0D04B0  (50 bytes, 24 ins)  [Stan: func_080D0C2C @ 080D0C2C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D04B0
	.type func_080D04B0, %function
func_080D04B0:
	push	{r4, lr}
	ldr	r0, [pc, #0x30]
	ldr	r4, [r0]
	ldr	r0, [r4, #0x34]
	adds	r0, #1
	movs	r1, #0xa
	bl	func_080D0706
	str	r0, [r4, #0x38]
	lsls	r0, r0, #5
	adds	r1, r4, #0
	adds	r1, #0x3c
	adds	r1, r1, r0
	movs	r0, #0
	str	r0, [r1]
	ldr	r0, [r4, #0x38]
	str	r0, [r4, #0x34]
	ldr	r1, [pc, #0x14]
	lsls	r0, r0, #5
	adds	r0, #0x3c
	adds	r4, r4, r0
	str	r4, [r1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x03000420
	.word	0x0300041C
	.word	0x21007001
	.word	0x70827041
	.word	0x70C20A12
	.word	0x00004770
	.word	0x70427001
	.word	0x70817819
	.word	0x70C17859
	.word	0x00004770
	.word	0x47707800
	.word	0x78881C01
	.word	0x020978C9
	.word	0x47704308
	.word	0x47707840
	.word	0x700A7882
	.word	0x704878C0
	.word	0x00004770
	.word	0x78081C01
	.word	0x02097849
	.word	0x47704308
	.size func_080D04B0, .-func_080D04B0

@ ------------------------------------------------------------
@ func_080D0538  @ ROM 0x0D0538  (32 bytes, 16 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0538
	.type func_080D0538, %function
func_080D0538:
	push	{r4, lr}
	adds	r2, r0, #0
	movs	r3, #0
	ldrb	r0, [r1]
	ldrb	r4, [r2, #2]
	cmp	r0, r4
	bne	.L080D0550
	ldrb	r0, [r1, #1]
	ldrb	r2, [r2, #3]
	cmp	r0, r2
	bne	.L080D0550
	movs	r3, #1
.L080D0550:
	adds	r0, r3, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080D0538, .-func_080D0538

@ ------------------------------------------------------------
@ func_080D0558  @ ROM 0x0D0558  (82 bytes, 39 ins)  [Stan: func_080D0CD4 @ 080D0CD4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0558
	.type func_080D0558, %function
func_080D0558:
	push	{lr}
	adds	r1, r0, #0
	ldr	r0, [pc, #0x2c]
	cmp	r1, r0
	bhi	.L080D0586
	movs	r3, #0xff
	ands	r3, r1
	movs	r0, #0xff
	lsls	r0, r0, #8
	ands	r0, r1
	asrs	r2, r0, #8
	adds	r0, r3, #0
	subs	r0, #0x40
	cmp	r0, #0xbc
	bhi	.L080D0586
	cmp	r2, #0x80
	bls	.L080D0586
	cmp	r2, #0xea
	bhi	.L080D0586
	adds	r0, r2, #0
	subs	r0, #0xa0
	cmp	r0, #0x3f
	bhi	.L080D0590
.L080D0586:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L080D05A6
	.word	0x0000FFFF
.L080D0590:
	cmp	r2, #0x9f
	bhi	.L080D0598
	subs	r2, #0x81
	b	.L080D059A
.L080D0598:
	subs	r2, #0xc1
.L080D059A:
	subs	r3, #0x40
	lsls	r1, r2, #1
	adds	r1, r1, r2
	lsls	r0, r1, #6
	subs	r0, r0, r1
	adds	r0, r0, r3
.L080D05A6:
	pop	{r1}
	bx	r1
	.size func_080D0558, .-func_080D0558

@ ------------------------------------------------------------
@ func_080D05AC  @ ROM 0x0D05AC  (200 bytes, 74 ins)  [Stan: func_080D0D28 @ 080D0D28]
@   refs: 0x08118D00, 0x087515A8, 0x08752C7C, 0x08752E7C, 0x0877B76C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D05AC
	.type func_080D05AC, %function
func_080D05AC:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r2, r1, #0
	movs	r6, #0
	movs	r4, #1
	rsbs	r4, r4, #0
	ldr	r0, [pc, #0x10]
	cmp	r2, r0
	bne	.L080D05D8
	ldr	r0, [pc, #0x10]
	adds	r1, r5, #0
	ldr	r2, [pc, #0x10]
	bl	func_080D30CC
	movs	r0, #2
	b	.L080D066E
	.word	0x000081CD
	.word	0x08118D00
	.word	0x03000714
.L080D05D8:
	cmp	r2, #0
	ble	.L080D0610
	cmp	r2, #0xff
	bgt	.L080D05F4
	ldr	r1, [pc, #0xc]
	lsls	r0, r2, #1
	adds	r0, r0, r1
	movs	r1, #0
	ldrsh	r4, [r0, r1]
	movs	r6, #1
	b	.L080D0610
	.word	0x2C7C0000
	.byte	0x75
	.byte	0x08
.L080D05F4:
	ldr	r0, [pc, #0x38]
	cmp	r2, r0
	bgt	.L080D0610
	adds	r0, r2, #0
	bl	func_080D0558
	cmp	r0, #0
	blt	.L080D0610
	ldr	r1, [pc, #0x2c]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	movs	r1, #0
	ldrsh	r4, [r0, r1]
	movs	r6, #2
.L080D0610:
	cmp	r5, #0
	beq	.L080D0666
	cmp	r4, #0
	blt	.L080D065C
	cmp	r6, #1
	beq	.L080D0640
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	adds	r1, r5, #0
	ldr	r2, [pc, #0x10]
	bl	func_080D30CC
	b	.L080D0666
	.word	0x0000FFFF
	.word	0x0877B76C
	.word	0x08752E7C
	.word	0x03000714
.L080D0640:
	lsls	r0, r4, #1
	adds	r0, r0, r4
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	adds	r1, r5, #0
	ldr	r2, [pc, #8]
	bl	func_080D30CC
	b	.L080D0666
	.word	0x087515A8
	.word	0x0300085C
.L080D065C:
	adds	r0, r5, #0
	movs	r1, #0
	movs	r2, #0x80
	bl	func_080D323C
.L080D0666:
	movs	r0, #0
	cmp	r4, #0
	blt	.L080D066E
	adds	r0, r6, #0
.L080D066E:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D05AC, .-func_080D05AC

@ ------------------------------------------------------------
@ func_080D0674  @ ROM 0x0D0674  (4 bytes, 2 ins)  [Stan: func_080D0EBC @ 080D0EBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0674
	.type func_080D0674, %function
func_080D0674:
	stm	r3!, {r0, r1, r2}
	bx	lr
	.size func_080D0674, .-func_080D0674

@ ------------------------------------------------------------
@ func_080D0678  @ ROM 0x0D0678  (8 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0678
	.type func_080D0678, %function
func_080D0678:
	push	{lr}
	movs	r0, #0
	pop	{r1}
	bx	r1
	.word	0xD0F92900
	.word	0x4770DF06
	.word	0xD0F52900
	.word	0x1C08DF06
	.size func_080D0678, .-func_080D0678

@ ------------------------------------------------------------
@ func_080D0692  @ ROM 0x0D0692  (116 bytes, 58 ins)  [Stan: __udivsi3 @ 080D0EDA]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0692
	.type func_080D0692, %function
func_080D0692:
	adds	r3, r0, #0
	orrs	r3, r1
	bpl	func_080D0680
	cmp	r1, #0
	beq	func_080D0678
	movs	r3, #1
	movs	r2, #0
	push	{r4}
	cmp	r0, r1
	blo	.L080D0700
	movs	r4, #1
	lsls	r4, r4, #0x1c
.L080D06AA:
	cmp	r1, r4
	bhs	.L080D06B8
	cmp	r1, r0
	bhs	.L080D06B8
	lsls	r1, r1, #4
	lsls	r3, r3, #4
	b	.L080D06AA
.L080D06B8:
	lsls	r4, r4, #3
.L080D06BA:
	cmp	r1, r4
	bhs	.L080D06C8
	cmp	r1, r0
	bhs	.L080D06C8
	lsls	r1, r1, #1
	lsls	r3, r3, #1
	b	.L080D06BA
.L080D06C8:
	cmp	r0, r1
	blo	.L080D06D0
	subs	r0, r0, r1
	orrs	r2, r3
.L080D06D0:
	lsrs	r4, r1, #1
	cmp	r0, r4
	blo	.L080D06DC
	subs	r0, r0, r4
	lsrs	r4, r3, #1
	orrs	r2, r4
.L080D06DC:
	lsrs	r4, r1, #2
	cmp	r0, r4
	blo	.L080D06E8
	subs	r0, r0, r4
	lsrs	r4, r3, #2
	orrs	r2, r4
.L080D06E8:
	lsrs	r4, r1, #3
	cmp	r0, r4
	blo	.L080D06F4
	subs	r0, r0, r4
	lsrs	r4, r3, #3
	orrs	r2, r4
.L080D06F4:
	cmp	r0, #0
	beq	.L080D0700
	lsrs	r3, r3, #4
	beq	.L080D0700
	lsrs	r1, r1, #4
	b	.L080D06C8
.L080D0700:
	adds	r0, r2, #0
	pop	{r4}
	bx	lr
	.size func_080D0692, .-func_080D0692

@ ------------------------------------------------------------
@ func_080D0706  @ ROM 0x0D0706  (18 bytes, 9 ins)  [Stan: __umodsi3 @ 080D0F4E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0706
	.type func_080D0706, %function
func_080D0706:
	adds	r3, r0, #0
	orrs	r3, r1
	bpl	func_080D0688
	cmp	r1, #0
	beq	func_080D0678
	movs	r3, #1
	cmp	r0, r1
	bhs	func_080D0718
	bx	lr
	.size func_080D0706, .-func_080D0706

@ ------------------------------------------------------------
@ func_080D0718  @ ROM 0x0D0718  (124 bytes, 62 ins)  [Stan: sub_080D0F60 @ 080D0F60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0718
	.type func_080D0718, %function
func_080D0718:
	push	{r4}
	movs	r4, #1
	lsls	r4, r4, #0x1c
.L080D071E:
	cmp	r1, r4
	bhs	.L080D072C
	cmp	r1, r0
	bhs	.L080D072C
	lsls	r1, r1, #4
	lsls	r3, r3, #4
	b	.L080D071E
.L080D072C:
	lsls	r4, r4, #3
.L080D072E:
	cmp	r1, r4
	bhs	.L080D073C
	cmp	r1, r0
	bhs	.L080D073C
	lsls	r1, r1, #1
	lsls	r3, r3, #1
	b	.L080D072E
.L080D073C:
	movs	r2, #0
	cmp	r0, r1
	blo	.L080D0744
	subs	r0, r0, r1
.L080D0744:
	lsrs	r4, r1, #1
	cmp	r0, r4
	blo	.L080D0756
	subs	r0, r0, r4
	mov	ip, r3
	movs	r4, #1
	rors	r3, r4
	orrs	r2, r3
	mov	r3, ip
.L080D0756:
	lsrs	r4, r1, #2
	cmp	r0, r4
	blo	.L080D0768
	subs	r0, r0, r4
	mov	ip, r3
	movs	r4, #2
	rors	r3, r4
	orrs	r2, r3
	mov	r3, ip
.L080D0768:
	lsrs	r4, r1, #3
	cmp	r0, r4
	blo	.L080D077A
	subs	r0, r0, r4
	mov	ip, r3
	movs	r4, #3
	rors	r3, r4
	orrs	r2, r3
	mov	r3, ip
.L080D077A:
	mov	ip, r3
	cmp	r0, #0
	beq	.L080D0788
	lsrs	r3, r3, #4
	beq	.L080D0788
	lsrs	r1, r1, #4
	b	.L080D073C
.L080D0788:
	movs	r4, #0xe
	lsls	r4, r4, #0x1c
	ands	r2, r4
	bne	func_080D0794
	pop	{r4}
	bx	lr
	.size func_080D0718, .-func_080D0718

@ ------------------------------------------------------------
@ func_080D0794  @ ROM 0x0D0794  (48 bytes, 24 ins)  [Stan: sub_080D0FDC @ 080D0FDC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0794
	.type func_080D0794, %function
func_080D0794:
	mov	r3, ip
	movs	r4, #3
	rors	r3, r4
	tst	r2, r3
	beq	.L080D07A2
	lsrs	r4, r1, #3
	adds	r0, r0, r4
.L080D07A2:
	mov	r3, ip
	movs	r4, #2
	rors	r3, r4
	tst	r2, r3
	beq	.L080D07B0
	lsrs	r4, r1, #2
	adds	r0, r0, r4
.L080D07B0:
	mov	r3, ip
	movs	r4, #1
	rors	r3, r4
	tst	r2, r3
	beq	.L080D07BE
	lsrs	r4, r1, #1
	adds	r0, r0, r4
.L080D07BE:
	pop	{r4}
	bx	lr
	movs	r0, r0
	.size func_080D0794, .-func_080D0794

@ ------------------------------------------------------------
@ func_080D07C4  @ ROM 0x0D07C4  (12 bytes, 6 ins)  [Stan: func_080D100C @ 080D100C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D07C4
	.type func_080D07C4, %function
func_080D07C4:
	ldr	r2, [pc, #8]
	lsls	r0, r0, #2
	adds	r2, r2, r0
	ldr	r0, [r2]
	str	r1, [r2]
	bx	lr
	.word	0x03000450
	.size func_080D07C4, .-func_080D07C4

@ ------------------------------------------------------------
@ func_080D07D4  @ ROM 0x0D07D4  (12 bytes, 6 ins)  [Stan: func_080D101C @ 080D101C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D07D4
	.type func_080D07D4, %function
func_080D07D4:
	ldr	r2, [pc, #8]
	lsls	r0, r0, #1
	adds	r2, r2, r0
	ldrh	r0, [r2]
	strh	r1, [r2]
	bx	lr
	.word	0x03000430
	.size func_080D07D4, .-func_080D07D4

@ ------------------------------------------------------------
@ func_080D07E4  @ ROM 0x0D07E4  (196 bytes, 87 ins)  [Stan: Unpack @ 080D102C]
@   refs: 0x080D0923, 0x080D0927, 0x080D0937
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D07E4
	.type func_080D07E4, %function
func_080D07E4:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r8
	mov	r5, sb
	mov	r6, sl
	mov	r7, fp
	push	{r4, r5, r6, r7}
	ldr	r2, [pc, #0x18c]
	add	sp, r2
	mov	r7, sp
	ldm	r0!, {r4}
	lsrs	r4, r4, #8
	push	{r4}
	mov	r8, r4
	subs	r1, #2
	add	r8, r1
	movs	r2, #0
	adds	r3, r2, #0
	movs	r4, #8
	bl	func_080D095C
	str	r4, [r7]
	adds	r6, r4, #0
	lsls	r4, r4, #0x1b
	lsrs	r4, r4, #0x1e
	subs	r4, #1
	beq	.L080D0820
	subs	r4, #1
	beq	.L080D0826
	ldr	r5, [pc, #0x164]
	b	.L080D082E
.L080D0820:
	movs	r4, #4
	ldr	r5, [pc, #0x164]
	b	.L080D082A
.L080D0826:
	movs	r4, #8
	ldr	r5, [pc, #0x160]
.L080D082A:
	bl	func_080D08A8
.L080D082E:
	mov	sb, r5
	push	{r1}
	lsls	r6, r6, #0x1d
	lsrs	r6, r6, #0x1d
	subs	r6, #1
	beq	.L080D084C
	subs	r6, #1
	beq	.L080D0852
	subs	r6, #1
	beq	.L080D0858
	subs	r6, #1
	beq	.L080D085E
	bl	func_080D09DC
	b	.L080D0862
.L080D084C:
	bl	func_080D0A52
	b	.L080D0862
.L080D0852:
	bl	func_080D0AA4
	b	.L080D0862
.L080D0858:
	bl	func_080D0B54
	b	.L080D0862
.L080D085E:
	bl	func_080D09BC
.L080D0862:
	pop	{r0}
	ldr	r4, [r7]
	lsls	r4, r4, #0x18
	lsrs	r4, r4, #0x1d
	subs	r4, #1
	beq	.L080D087C
	subs	r4, #1
	beq	.L080D0882
	subs	r4, #1
	beq	.L080D0888
	subs	r4, #1
	beq	.L080D088E
	b	.L080D0892
.L080D087C:
	bl	func_080D0CD0
	b	.L080D0892
.L080D0882:
	bl	func_080D0D00
	b	.L080D0892
.L080D0888:
	bl	func_080D0D1C
	b	.L080D0892
.L080D088E:
	bl	func_080D0D2C
.L080D0892:
	pop	{r0}
	ldr	r2, [pc, #0xf8]
	add	sp, r2
	pop	{r4, r5, r6, r7}
	mov	r8, r4
	mov	sb, r5
	mov	sl, r6
	mov	fp, r7
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D07E4, .-func_080D07E4

@ ------------------------------------------------------------
@ func_080D08A8  @ ROM 0x0D08A8  (122 bytes, 59 ins)  [Stan: func_080D10F0 @ 080D10F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D08A8
	.type func_080D08A8, %function
func_080D08A8:
	push	{r1, r5, r6, lr}
	mov	sl, r4
	movs	r6, #1
	subs	r5, r6, #2
	lsls	r6, r4
	adds	r4, r5, #0
	adds	r1, r7, #0
	adds	r1, #0x20
.L080D08B8:
	stm	r1!, {r4, r5}
	subs	r6, #2
	bgt	.L080D08B8
	movs	r4, #0x20
	mov	fp, r4
	movs	r5, #0
	mov	ip, r5
	mov	r6, sl
	lsls	r6, r6, #1
.L080D08CA:
	lsls	r5, r5, #1
	mov	r4, sl
	bl	func_080D095C
	tst	r4, r4
	beq	.L080D0918
	push	{r6}
.L080D08D8:
	mov	sb, r4
	movs	r1, #0x20
	mov	r6, ip
	tst	r6, r6
	beq	.L080D08FE
.L080D08E2:
	adds	r4, r5, #0
	lsrs	r4, r6
	lsls	r4, r4, #0x1f
	lsrs	r4, r4, #0x1e
	adds	r4, r4, r1
	ldrsh	r1, [r7, r4]
	tst	r1, r1
	bpl	.L080D08FA
	mov	r1, fp
	adds	r1, #4
	mov	fp, r1
	strh	r1, [r7, r4]
.L080D08FA:
	subs	r6, #1
	bne	.L080D08E2
.L080D08FE:
	lsls	r6, r5, #0x1f
	lsrs	r6, r6, #0x1e
	adds	r6, r6, r1
	mov	r4, sl
	bl	func_080D095C
	mvns	r4, r4
	strh	r4, [r7, r6]
	adds	r5, #1
	mov	r4, sb
	subs	r4, #1
	bne	.L080D08D8
	pop	{r6}
.L080D0918:
	movs	r1, #1
	add	ip, r1
	subs	r6, #1
	bne	.L080D08CA
	pop	{r1, r5, r6, pc}
	.size func_080D08A8, .-func_080D08A8

@ ------------------------------------------------------------
@ func_080D0926  @ ROM 0x0D0926  (16 bytes, 6 ins)  [Stan: func_080D116E @ 080D116E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0926
	.type func_080D0926, %function
func_080D0926:
	push	{r5, r6, lr}
	bl	func_080D093E
	lsls	r6, r4, #4
	bl	func_080D093E
	orrs	r4, r6
	pop	{r5, r6, pc}
	.size func_080D0926, .-func_080D0926

@ ------------------------------------------------------------
@ func_080D0936  @ ROM 0x0D0936  (8 bytes, 3 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0936
	.type func_080D0936, %function
func_080D0936:
	push	{r5, lr}
	bl	func_080D093E
	pop	{r5, pc}
	.size func_080D0936, .-func_080D0936

@ ------------------------------------------------------------
@ func_080D093E  @ ROM 0x0D093E  (24 bytes, 12 ins)  [Stan: func_080D1186 @ 080D1186]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D093E
	.type func_080D093E, %function
func_080D093E:
	movs	r4, #0x20
.L080D0940:
	subs	r3, #1
	bmi	func_080D0956
	lsrs	r5, r2, #0x1f
	lsls	r2, r2, #1
	lsls	r5, r5, #1
	adds	r5, r5, r4
	ldrsh	r4, [r7, r5]
	tst	r4, r4
	bpl	.L080D0940
	mvns	r4, r4
	bx	lr
	.size func_080D093E, .-func_080D093E

@ ------------------------------------------------------------
@ func_080D0956  @ ROM 0x0D0956  (6 bytes, 3 ins)  [Stan: sub_080D119E @ 080D119E]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0956
	.type func_080D0956, %function
func_080D0956:
	ldm	r0!, {r2}
	adds	r3, #0x20
	b	func_080D0944
	.size func_080D0956, .-func_080D0956

@ ------------------------------------------------------------
@ func_080D095C  @ ROM 0x0D095C  (20 bytes, 10 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D095C
	.type func_080D095C, %function
func_080D095C:
	push	{r5, r6, lr}
	movs	r5, #0x20
	subs	r5, r5, r4
	adds	r6, r2, #0
	lsrs	r6, r5
	subs	r3, r3, r4
	bmi	func_080D0970
	lsls	r2, r4
	adds	r4, r6, #0
	pop	{r5, r6, pc}
	.size func_080D095C, .-func_080D095C

@ ------------------------------------------------------------
@ func_080D0970  @ ROM 0x0D0970  (16 bytes, 8 ins)  [Stan: sub_080D11B8 @ 080D11B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0970
	.type func_080D0970, %function
func_080D0970:
	ldm	r0!, {r2}
	rsbs	r5, r3, #0
	adds	r4, r2, #0
	lsls	r2, r5
	adds	r3, #0x20
	lsrs	r4, r3
	orrs	r4, r6
	pop	{r5, r6, pc}
	.word	0xFFFFFBE0
	.word	0x080D0923
	.word	0x080D0927
	.word	0x080D0937
	.word	0x00000420
	.word	0x60084906
	.word	0x00004770
	.word	0xC80EA004
	.word	0x43506808
	.word	0x600818C0
	.word	0x08400040
	.word	0x00004770
	.word	0x03000A50
	.word	0x41C64E6D
	.word	0x00003039
	.size func_080D0970, .-func_080D0970

@ ------------------------------------------------------------
@ func_080D09BC  @ ROM 0x0D09BC  (32 bytes, 16 ins)  [Stan: sub_080D1204 @ 080D1204]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D09BC
	.type func_080D09BC, %function
func_080D09BC:
	push	{lr}
	mov	r6, r8
	subs	r6, r6, r1
.L080D09C2:
	mov	lr, pc
	bx	sb
	adds	r1, #1
	lsls	r5, r1, #0x1f
	bmi	.L080D09D2
	lsls	r4, r4, #8
	add	r4, sl
	strh	r4, [r1]
.L080D09D2:
	mov	sl, r4
	subs	r6, #1
	bne	.L080D09C2
	pop	{r4}
	bx	r4
	.size func_080D09BC, .-func_080D09BC

@ ------------------------------------------------------------
@ func_080D09DC  @ ROM 0x0D09DC  (118 bytes, 52 ins)  [Stan: sub_080D1224 @ 080D1224]
@   refs: 0x080D0A4A
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D09DC
	.type func_080D09DC, %function
func_080D09DC:
	push	{lr}
	movs	r5, #2
	bl	func_080D0CA4
	ldr	r4, [pc, #0x2dc]
	mov	ip, r4
.L080D09E8:
	movs	r4, #2
	bl	func_080D095C
	cmp	r4, #2
	blo	.L080D0A14
	beq	.L080D0A2C
	movs	r4, #6
	bl	func_080D095C
	adds	r6, r4, #1
	movs	r4, #8
	bl	func_080D095C
	adds	r1, #1
	lsls	r5, r1, #0x1f
	bmi	.L080D0A0E
	lsls	r4, r4, #8
	add	r4, sl
	strh	r4, [r1]
.L080D0A0E:
	mov	sl, r4
	movs	r5, #1
	b	func_080D0C14
.L080D0A14:
	lsls	r5, r4, #2
	adds	r5, r5, r7
	ldrb	r4, [r5, #6]
	bl	func_080D095C
	ldrh	r5, [r5, #4]
	adds	r5, r5, r4
	movs	r4, #6
	bl	func_080D095C
	adds	r6, r4, #3
	b	func_080D0C14
.L080D0A2C:
	movs	r4, #6
	bl	func_080D095C
	adds	r6, r4, #1
.L080D0A34:
	mov	lr, pc
	bx	sb
	adds	r1, #1
	lsls	r5, r1, #0x1f
	bmi	.L080D0A44
	lsls	r4, r4, #8
	add	r4, sl
	strh	r4, [r1]
.L080D0A44:
	mov	sl, r4
	subs	r6, #1
	bne	.L080D0A34
	cmp	r1, r8
	blo	.L080D09E8
	pop	{r4}
	bx	r4
	.size func_080D09DC, .-func_080D09DC

@ ------------------------------------------------------------
@ func_080D0A52  @ ROM 0x0D0A52  (82 bytes, 37 ins)  [Stan: sub_080D129A @ 080D129A]
@   refs: 0x080D0A96
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0A52
	.type func_080D0A52, %function
func_080D0A52:
	push	{lr}
	movs	r5, #4
	bl	func_080D0CA4
	ldr	r4, [pc, #0x26c]
	mov	ip, r4
.L080D0A5E:
	subs	r3, #1
	bmi	.L080D0A9E
.L080D0A62:
	lsls	r2, r2, #1
	blo	.L080D0A84
	movs	r4, #2
	bl	func_080D095C
	lsls	r5, r4, #2
	adds	r5, r5, r7
	ldrb	r4, [r5, #6]
	bl	func_080D095C
	ldrh	r5, [r5, #4]
	adds	r5, r5, r4
	movs	r4, #4
	bl	func_080D095C
	adds	r6, r4, #3
	b	func_080D0C14
.L080D0A84:
	mov	lr, pc
	bx	sb
	adds	r1, #1
	lsls	r6, r1, #0x1f
	bmi	.L080D0A94
	lsls	r4, r4, #8
	add	r4, sl
	strh	r4, [r1]
.L080D0A94:
	mov	sl, r4
	cmp	r1, r8
	blo	.L080D0A5E
	pop	{r4}
	bx	r4
.L080D0A9E:
	ldm	r0!, {r2}
	adds	r3, #0x20
	b	.L080D0A62
	.size func_080D0A52, .-func_080D0A52

@ ------------------------------------------------------------
@ func_080D0AA4  @ ROM 0x0D0AA4  (176 bytes, 79 ins)  [Stan: sub_080D12EC @ 080D12EC]
@   refs: 0x080D0B40
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0AA4
	.type func_080D0AA4, %function
func_080D0AA4:
	push	{lr}
	movs	r5, #7
	bl	func_080D0CA4
	ldr	r4, [pc, #0x21c]
	mov	ip, r4
.L080D0AB0:
	subs	r3, #1
	bmi	.L080D0B48
.L080D0AB4:
	lsls	r2, r2, #1
	blo	.L080D0B2E
	movs	r4, #3
	bl	func_080D095C
	cmp	r4, #7
	beq	.L080D0ADA
	lsls	r5, r4, #2
	adds	r5, r5, r7
	ldrb	r4, [r5, #6]
	bl	func_080D095C
	ldrh	r5, [r5, #4]
	adds	r5, r5, r4
	movs	r4, #4
	bl	func_080D095C
	adds	r6, r4, #3
	b	func_080D0C14
.L080D0ADA:
	movs	r6, #0
.L080D0ADC:
	movs	r4, #4
	bl	func_080D095C
	lsls	r6, r6, #4
	adds	r6, r6, r4
	lsrs	r6, r6, #1
	bhs	.L080D0ADC
	subs	r3, #1
	bmi	.L080D0B4E
.L080D0AEE:
	lsls	r2, r2, #1
	blo	.L080D0B14
	movs	r4, #3
	bl	func_080D095C
	lsls	r5, r4, #2
	adds	r5, r5, r7
	ldrb	r4, [r5, #6]
	bl	func_080D095C
	ldrh	r5, [r5, #4]
	adds	r5, r5, r4
	movs	r4, #4
	bl	func_080D095C
	lsls	r6, r6, #4
	adds	r6, r6, r4
	adds	r6, #3
	b	func_080D0C14
.L080D0B14:
	adds	r6, #1
.L080D0B16:
	mov	lr, pc
	bx	sb
	adds	r1, #1
	lsls	r5, r1, #0x1f
	bmi	.L080D0B26
	lsls	r4, r4, #8
	add	r4, sl
	strh	r4, [r1]
.L080D0B26:
	mov	sl, r4
	subs	r6, #1
	bne	.L080D0B16
	b	.L080D0B40
.L080D0B2E:
	mov	lr, pc
	bx	sb
	adds	r1, #1
	lsls	r5, r1, #0x1f
	bmi	.L080D0B3E
	lsls	r4, r4, #8
	add	r4, sl
	strh	r4, [r1]
.L080D0B3E:
	mov	sl, r4
.L080D0B40:
	cmp	r1, r8
	blo	.L080D0AB0
	bl	func_0827A730
.L080D0B48:
	ldm	r0!, {r2}
	adds	r3, #0x20
	b	.L080D0AB4
.L080D0B4E:
	ldm	r0!, {r2}
	adds	r3, #0x20
	b	.L080D0AEE
	.size func_080D0AA4, .-func_080D0AA4

@ ------------------------------------------------------------
@ func_080D0B54  @ ROM 0x0D0B54  (192 bytes, 88 ins)  [Stan: sub_080D139C @ 080D139C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0B54
	.type func_080D0B54, %function
func_080D0B54:
	push	{lr}
	movs	r5, #3
	bl	func_080D0CA4
.L080D0B5C:
	subs	r3, #1
	bmi	.L080D0C08
.L080D0B60:
	lsls	r2, r2, #1
	bhs	.L080D0B78
	mov	lr, pc
	bx	sb
	adds	r5, r4, #0
	mov	lr, pc
	bx	sb
	lsls	r4, r4, #8
	orrs	r4, r5
	adds	r1, #2
	strh	r4, [r1]
	b	.L080D0C00
.L080D0B78:
	movs	r4, #2
	bl	func_080D095C
	cmp	r4, #3
	beq	.L080D0B9C
	lsls	r5, r4, #2
	adds	r5, r5, r7
	ldrb	r4, [r5, #6]
	bl	func_080D095C
	ldrh	r5, [r5, #4]
	adds	r5, r5, r4
	lsls	r5, r5, #1
	movs	r4, #3
	bl	func_080D095C
	adds	r6, r4, #2
	b	.L080D0BF2
.L080D0B9C:
	movs	r6, #0
.L080D0B9E:
	movs	r4, #3
	bl	func_080D095C
	lsls	r6, r6, #3
	adds	r6, r6, r4
	lsrs	r6, r6, #1
	bhs	.L080D0B9E
	subs	r3, #1
	bmi	.L080D0C0E
.L080D0BB0:
	lsls	r2, r2, #1
	blo	.L080D0BD8
	movs	r4, #2
	bl	func_080D095C
	lsls	r5, r4, #2
	adds	r5, r5, r7
	ldrb	r4, [r5, #6]
	bl	func_080D095C
	ldrh	r5, [r5, #4]
	adds	r5, r5, r4
	lsls	r5, r5, #1
	movs	r4, #3
	bl	func_080D095C
	lsls	r6, r6, #3
	adds	r6, r6, r4
	adds	r6, #2
	b	.L080D0BF2
.L080D0BD8:
	adds	r6, #1
.L080D0BDA:
	mov	lr, pc
	bx	sb
	adds	r5, r4, #0
	mov	lr, pc
	bx	sb
	lsls	r4, r4, #8
	adds	r4, r4, r5
	adds	r1, #2
	strh	r4, [r1]
	subs	r6, #1
	bne	.L080D0BDA
	b	.L080D0C00
.L080D0BF2:
	subs	r5, r1, r5
.L080D0BF4:
	adds	r5, #2
	ldrh	r4, [r5]
	adds	r1, #2
	strh	r4, [r1]
	subs	r6, #1
	bne	.L080D0BF4
.L080D0C00:
	cmp	r1, r8
	blo	.L080D0B5C
	pop	{r4}
	bx	r4
.L080D0C08:
	ldm	r0!, {r2}
	adds	r3, #0x20
	b	.L080D0B60
.L080D0C0E:
	ldm	r0!, {r2}
	adds	r3, #0x20
	b	.L080D0BB0
	.word	0xB50446E6
	.word	0x2D014652
	.word	0x07ECD02F
	.word	0x1B4DD116
	.word	0xD00807EC
	.word	0x882C3501
	.word	0x02240A24
	.word	0x31014314
	.word	0x3E01800C
	.word	0x3502D008
	.word	0x3102882C
	.word	0x3E02800C
	.word	0x0624DCF9
	.word	0x19890E22
	.word	0xBD044692
	.size func_080D0B54, .-func_080D0B54

@ ------------------------------------------------------------
@ func_080D0C50  @ ROM 0x0D0C50  (46 bytes, 23 ins)  [Stan: sub_080D1498 @ 080D1498]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0C50
	.type func_080D0C50, %function
func_080D0C50:
	subs	r5, r1, r5
	lsls	r4, r5, #0x1f
	beq	.L080D0C62
	adds	r5, #1
	ldrh	r2, [r5]
	lsrs	r2, r2, #8
	adds	r1, #1
	subs	r6, #1
	beq	.L080D0C7A
.L080D0C62:
	subs	r1, #1
.L080D0C64:
	adds	r5, #2
	ldrh	r4, [r5]
	lsls	r4, r4, #8
	orrs	r4, r2
	adds	r1, #2
	strh	r4, [r1]
	lsrs	r2, r4, #0x10
	subs	r6, #2
	bgt	.L080D0C64
	adds	r6, #1
	adds	r1, r1, r6
.L080D0C7A:
	mov	sl, r2
	pop	{r2, pc}
	.size func_080D0C50, .-func_080D0C50

@ ------------------------------------------------------------
@ func_080D0C7E  @ ROM 0x0D0C7E  (38 bytes, 19 ins)  [Stan: sub_080D14C6 @ 080D14C6]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0C7E
	.type func_080D0C7E, %function
func_080D0C7E:
	lsls	r4, r1, #0x1f
	bpl	.L080D0C8C
	lsls	r4, r2, #8
	orrs	r4, r2
	adds	r1, #1
	adds	r6, #1
	b	.L080D0C96
.L080D0C8C:
	ldrh	r4, [r1]
	lsrs	r4, r4, #8
	lsls	r2, r4, #8
	orrs	r4, r2
.L080D0C94:
	adds	r1, #2
.L080D0C96:
	strh	r4, [r1]
	subs	r6, #2
	bgt	.L080D0C94
	lsrs	r2, r4, #8
	adds	r1, r1, r6
	mov	sl, r2
	pop	{r2, pc}
	.size func_080D0C7E, .-func_080D0C7E

@ ------------------------------------------------------------
@ func_080D0CA4  @ ROM 0x0D0CA4  (30 bytes, 14 ins)  [Stan: func_080D14EC @ 080D14EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0CA4
	.type func_080D0CA4, %function
func_080D0CA4:
	push	{r1, r7, lr}
	movs	r6, #1
.L080D0CA8:
	movs	r4, #4
	bl	func_080D095C
	adds	r4, #1
	strb	r4, [r7, #6]
	strh	r6, [r7, #4]
	adds	r7, #4
	movs	r1, #1
	lsls	r1, r4
	adds	r6, r6, r1
	subs	r5, #1
	bne	.L080D0CA8
	pop	{r1, r7, pc}
	.word	0x080D0A4A
	.word	0x080D0A96
	.word	0x080D0B40
	.size func_080D0CA4, .-func_080D0CA4

@ ------------------------------------------------------------
@ func_080D0CD0  @ ROM 0x0D0CD0  (48 bytes, 24 ins)  [Stan: func_080D1518 @ 080D1518]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0CD0
	.type func_080D0CD0, %function
func_080D0CD0:
	movs	r6, #0xf
	movs	r5, #0
.L080D0CD4:
	ldrh	r2, [r0, #2]
	lsrs	r1, r2, #4
	lsrs	r3, r2, #0xc
	lsrs	r4, r2, #8
	adds	r1, r1, r5
	adds	r2, r2, r1
	adds	r3, r3, r2
	adds	r5, r4, r3
	ands	r1, r6
	ands	r2, r6
	ands	r5, r6
	lsls	r1, r1, #4
	lsls	r3, r3, #0xc
	lsls	r4, r5, #8
	orrs	r1, r2
	orrs	r1, r3
	orrs	r1, r4
	strh	r1, [r0, #2]
	adds	r0, #2
	cmp	r0, r8
	blo	.L080D0CD4
	bx	lr
	.size func_080D0CD0, .-func_080D0CD0

@ ------------------------------------------------------------
@ func_080D0D00  @ ROM 0x0D0D00  (28 bytes, 14 ins)  [Stan: func_080D1548 @ 080D1548]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0D00
	.type func_080D0D00, %function
func_080D0D00:
	movs	r5, #0xff
	movs	r4, #0
.L080D0D04:
	ldrh	r2, [r0, #2]
	lsrs	r3, r2, #8
	adds	r2, r2, r4
	ands	r2, r5
	adds	r4, r3, r2
	lsls	r1, r4, #8
	orrs	r1, r2
	strh	r1, [r0, #2]
	adds	r0, #2
	cmp	r0, r8
	blo	.L080D0D04
	bx	lr
	.size func_080D0D00, .-func_080D0D00

@ ------------------------------------------------------------
@ func_080D0D1C  @ ROM 0x0D0D1C  (16 bytes, 8 ins)  [Stan: func_080D1564 @ 080D1564]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0D1C
	.type func_080D0D1C, %function
func_080D0D1C:
	movs	r4, #0
.L080D0D1E:
	ldrh	r2, [r0, #2]
	adds	r4, r4, r2
	strh	r4, [r0, #2]
	adds	r0, #2
	cmp	r0, r8
	blo	.L080D0D1E
	bx	lr
	.size func_080D0D1C, .-func_080D0D1C

@ ------------------------------------------------------------
@ func_080D0D2C  @ ROM 0x0D0D2C  (36 bytes, 18 ins)  [Stan: func_080D1574 @ 080D1574]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D0D2C
	.type func_080D0D2C, %function
func_080D0D2C:
	movs	r3, #0xff
	lsls	r6, r3, #8
	movs	r4, #0
	movs	r5, #0
.L080D0D34:
	ldrh	r2, [r0, #2]
	adds	r4, r4, r2
	ands	r4, r3
	adds	r5, r5, r2
	ands	r5, r6
	adds	r1, r5, #0
	orrs	r1, r4
	strh	r1, [r0, #2]
	adds	r0, #2
	cmp	r0, r8
	blo	.L080D0D34
	bx	lr
	adr	r2, #0
	bx	r2
	.word	0xE0832190
	.word	0xE2830000
	.word	0xE12FFF1E
	.word	0x6800481A
	.word	0x68034A1A
	.word	0xD000429A
	.word	0x33014770
	.word	0xB5F06003
	.word	0x464A4641
	.word	0x465C4653
	.word	0xB086B41F
	.word	0x29007B01
	.word	0x4A14D005
	.word	0x2AA07812
	.word	0x32E4D200
	.word	0x91051889
	.word	0x2B006A03
	.word	0x6A40D003
	.word	0xF9F1F000
	.word	0x6A839806
	.word	0xF9EDF000
	.word	0x69039806
	.word	0x4D0B4698
	.word	0x7904182D
	.word	0xD9041E67
	.word	0x1BC97AC1
	.word	0x434A4642
	.word	0x950218AD
	.word	0x4B034E06
	.word	0x00004718
	.word	0x03007FF0
	.word	0x68736D53
	.word	0x03000001
	.word	0x04000006
	.word	0x00000350
	.word	0x00000630
	.word	0x2B007943
	.word	0xA101D02C
	.word	0x00004708
	.word	0xE3540002
	.word	0x02807E35
	.word	0x10857008
	.word	0xE1A04008
	.word	0xE19500D6
	.word	0xE1D510D0
	.word	0xE0800001
	.word	0xE19710D6
	.word	0xE0800001
	.word	0xE0D710D1
	.word	0xE0800001
	.word	0xE0010390
	.word	0xE1A004C1
	.word	0xE3100080
	.word	0x12800001
	.word	0xE7C50006
	.word	0xE4C50001
	.word	0xE2544001
	.word	0xCAFFFFF0
	.word	0xE28F002F
	.word	0xE12FFF10
	.word	0x46412000
	.word	0x08C91976
	.word	0xC501D301
	.word	0x0849C601
	.word	0xC501D303
	.word	0xC501C601
	.word	0xC501C601
	.word	0xC501C601
	.word	0xC501C601
	.word	0xC501C601
	.word	0x3901C601
	.word	0x9C06DCF5
	.word	0x468469A0
	.word	0x345079A0
	.word	0x6A639001
	.word	0x28009805
	.word	0x4904D00A
	.word	0x29A07809
	.word	0x31E4D200
	.word	0xD3034281
	.word	0x0000E16B
	.word	0x04000006
	.word	0x20C77826
	.word	0xD1004230
	.word	0x2080E15E
	.word	0xD0144230
	.word	0x42302040
	.word	0x2603D119
	.word	0x1C187026
	.word	0x62A03010
	.word	0x61A068D8
	.word	0x72652500
	.word	0x78DA61E5
	.word	0x421020C0
	.word	0x2010D02F
	.word	0x70264306
	.word	0x7A65E02B
	.word	0x42302004
	.word	0x7B60D006
	.word	0x73603801
	.word	0x2000D82A
	.word	0xE13B7020
	.word	0x42302040
	.word	0x79E0D00C
	.word	0x0A2D4345
	.word	0x42857B20
	.word	0x7B25D81E
	.word	0xD0F02D00
	.word	0x43062004
	.word	0xE0177026
	.word	0x40322203
	.word	0xD10A2A02
	.word	0x43457960
	.word	0x79A00A2D
	.word	0xD80D4285
	.word	0xD0EC1C05
	.word	0x70263E01
	.word	0x2A03E008
	.word	0x7920D106
	.word	0x2DFF182D
	.word	0x25FFD302
	.word	0x70263E01
	.word	0x98067265
	.word	0x300179C0
	.word	0x09054368
	.word	0x436878A0
	.word	0x72A00A00
	.word	0x436878E0
	.word	0x72E00A00
	.word	0x40302010
	.word	0xD0079004
	.word	0x30101C18
	.word	0x18406899
	.word	0x68D89003
	.word	0x90041A40
	.word	0x69A29D02
	.word	0xA0016AA3
	.word	0x00004700
	.word	0xE58D8000
	.word	0xE5D4A00A
	.word	0xE5D4B00B
	.word	0xE1A0A80A
	.word	0xE1A0B80B
	.word	0xE5D40001
	.word	0xE3100008
	.word	0x0A000047
	.word	0xE3520004
	.word	0xDA000019
	.word	0xE0522008
	.word	0xC3A0E000
	.word	0xCA000005
	.word	0xE1A0E008
	.word	0xE0822008
	.word	0xE2428004
	.word	0xE04EE008
	.word	0xE2122003
	.word	0x03A02004
	.word	0xE5956000
	.word	0xE5957630
	.word	0xE0D300D1
	.word	0xE001009A
	.word	0xE3C118FF
	.word	0xE0816466
	.word	0xE001009B
	.word	0xE3C118FF
	.word	0xE0817467
	.word	0xE2955101
	.word	0x3AFFFFF6
	.word	0xE5857630
	.word	0xE4856004
	.word	0xE2588004
	.word	0xCAFFFFF0
	.word	0xE098800E
	.word	0x0A000050
	.word	0xE5956000
	.word	0xE5957630
	.word	0xE0D300D1
	.word	0xE001009A
	.word	0xE3C118FF
	.word	0xE0816466
	.word	0xE001009B
	.word	0xE3C118FF
	.word	0xE0817467
	.word	0xE2522001
	.word	0x0A000012
	.word	0xE2955101
	.word	0x3AFFFFF4
	.word	0xE5857630
	.word	0xE4856004
	.word	0xE2588004
	.word	0xCAFFFFD2
	.word	0xEA00003E
	.word	0xE59D0018
	.word	0xE3500000
	.word	0x0A000005
	.word	0xE59D3014
	.word	0xE2629000
	.word	0xE0902002
	.word	0xCA00002B
	.word	0xE0499000
	.word	0xEAFFFFFB
	.word	0xE8BD1010
	.word	0xE3A02000
	.word	0xEA000003
	.word	0xE59D2010
	.word	0xE3520000
	.word	0x159D300C
	.word	0x1AFFFFE8
	.word	0xE5C42000
	.word	0xE1A00F25
	.word	0xE3C55103
	.word	0xE2600003
	.word	0xE1A00180
	.word	0xE1A06076
	.word	0xE1A07077
	.word	0xE5857630
	.word	0xE4856004
	.word	0xEA000026
	.word	0xE92D1010
	.word	0xE594E01C
	.word	0xE5941020
	.word	0xE004019C
	.word	0xE1D300D0
	.word	0xE1F310D1
	.word	0xE0411000
	.word	0xE5956000
	.word	0xE5957630
	.word	0xE009019E
	.word	0xE0809BC9
	.word	0xE00C099A
	.word	0xE3CCC8FF
	.word	0xE08C6466
	.word	0xE00C099B
	.word	0xE3CCC8FF
	.word	0xE08C7467
	.word	0xE08EE004
	.word	0xE1B09BAE
	.word	0x0A000007
	.word	0xE3CEE5FE
	.word	0xE0522009
	.word	0xDAFFFFCE
	.word	0xE2599001
	.word	0x00800001
	.word	0x11B300D9
	.word	0xE1F310D1
	.word	0xE0411000
	.word	0xE2955101
	.word	0x3AFFFFEA
	.word	0xE5857630
	.word	0xE4856004
	.word	0xE2588004
	.word	0xCAFFFFE4
	.word	0xE2433001
	.word	0xE8BD1010
	.word	0xE584E01C
	.word	0xE5842018
	.word	0xE5843028
	.word	0xE59D8000
	.word	0xE28F0001
	.word	0xE12FFF10
	.word	0x38019801
	.word	0x3440DD01
	.word	0x9806E686
	.word	0x60034B04
	.word	0xBCFFB007
	.word	0x46894680
	.word	0x469B4692
	.word	0x4718BC08
	.word	0x68736D53
	.word	0x210046A4
	.word	0x23002200
	.word	0xC01E2400
	.word	0xC01EC01E
	.word	0x4664C01E
	.word	0x00004770
	.word	0x2B006AC3
	.word	0x6B41D00B
	.word	0x2A006B02
	.word	0x6351D001
	.word	0x6219E000
	.word	0xD0002900
	.word	0x2100630A
	.word	0x477062C1
	.size func_080D0D2C, .-func_080D0D2C

@ ------------------------------------------------------------
@ func_080D11BC  @ ROM 0x0D11BC  (46 bytes, 22 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D11BC
	.type func_080D11BC, %function
func_080D11BC:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	ldr	r4, [r5, #0x20]
	cmp	r4, #0
	beq	.L080D11E0
.L080D11C6:
	ldrb	r1, [r4]
	movs	r0, #0xc7
	tst	r0, r1
	beq	.L080D11D4
	movs	r0, #0x40
	orrs	r1, r0
	strb	r1, [r4]
.L080D11D4:
	adds	r0, r4, #0
	bl	func_080D119C
	ldr	r4, [r4, #0x34]
	cmp	r4, #0
	bne	.L080D11C6
.L080D11E0:
	movs	r0, #0
	strb	r0, [r5]
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x212446F4
	.word	0x68134A0A
	.word	0xF807F000
	.word	0x3204C008
	.word	0xDCF83901
	.word	0x00004760
	.word	0xB4017813
	.word	0xD1050E50
	.word	0x42824803
	.word	0x0B90D301
	.word	0x2300D000
	.word	0x4770BC01
	.word	0x0813ABCC
	.word	0x1C536C0A
	.word	0x7813640B
	.word	0x0000E7ED
	.size func_080D11BC, .-func_080D11BC

@ ------------------------------------------------------------
@ func_080D122C  @ ROM 0x0D122C  (32 bytes, 15 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D122C
	.type func_080D122C, %function
func_080D122C:
	push	{lr}
	ldr	r2, [r1, #0x40]
	ldrb	r0, [r2, #3]
	lsls	r0, r0, #8
	ldrb	r3, [r2, #2]
	orrs	r0, r3
	lsls	r0, r0, #8
	ldrb	r3, [r2, #1]
	orrs	r0, r3
	lsls	r0, r0, #8
	bl	func_080D1204
	orrs	r0, r3
	str	r0, [r1, #0x40]
	pop	{r0}
	bx	r0
	.word	0x2A03788A
	.word	0x0092D208
	.word	0x6C0A188B
	.word	0x645A3204
	.word	0x3201788A
	.word	0xE7E3708A
	.word	0x0000E7AA
	.word	0x2A00788A
	.word	0x3A01D005
	.word	0x0092708A
	.word	0x6C5A188B
	.word	0x4770640A
	.size func_080D122C, .-func_080D122C

@ ------------------------------------------------------------
@ func_080D127C  @ ROM 0x0D127C  (46 bytes, 22 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D127C
	.type func_080D127C, %function
func_080D127C:
	push	{lr}
	ldr	r2, [r1, #0x40]
	ldrb	r3, [r2]
	cmp	r3, #0
	bne	.L080D128C
	adds	r2, #1
	str	r2, [r1, #0x40]
	b	func_080D122E
.L080D128C:
	ldrb	r3, [r1, #3]
	adds	r3, #1
	strb	r3, [r1, #3]
	mov	ip, r3
	bl	func_080D1220
	cmp	ip, r3
	bhs	.L080D129E
	b	func_080D122E
.L080D129E:
	movs	r3, #0
	strb	r3, [r1, #3]
	adds	r2, #5
	str	r2, [r1, #0x40]
	pop	{r0}
	bx	r0
	.word	0xF7FF46F4
	.word	0x774BFFB7
	.word	0x00004760
	.word	0xF7FF46F4
	.word	0x005BFFB1
	.word	0x8BC28383
	.word	0x0A1B4353
	.word	0x47608403
	.word	0xF7FF46F4
	.word	0x728BFFA7
	.word	0x220C780B
	.word	0x700B4313
	.word	0x00004760
	.word	0x6C0A46F4
	.word	0x32017813
	.word	0x005A640A
	.word	0x009218D2
	.word	0x18D26B03
	.word	0xF7FF6813
	.word	0x624BFF86
	.word	0xF7FF6853
	.word	0x628BFF82
	.word	0xF7FF6893
	.word	0x62CBFF7E
	.word	0x00004760
	.word	0xF7FF46F4
	.word	0x748BFF85
	.word	0x2203780B
	.word	0x700B4313
	.word	0x00004760
	.word	0xF7FF46F4
	.word	0x3B40FF7B
	.word	0x780B750B
	.word	0x43132203
	.word	0x4760700B
	.word	0xF7FF46F4
	.word	0x3B40FF71
	.word	0x780B738B
	.word	0x4313220C
	.word	0x4760700B
	.word	0xF7FF46F4
	.word	0x73CBFF67
	.word	0x220C780B
	.word	0x700B4313
	.word	0x00004760
	.word	0xF7FF46F4
	.word	0x76CBFF5D
	.word	0x00004760
	.word	0xF7FF46F4
	.word	0x7E08FF57
	.word	0xD0044298
	.word	0x780B760B
	.word	0x4313220F
	.word	0x4760700B
	.word	0xF7FF46F4
	.word	0x3B40FF4B
	.word	0x780B730B
	.word	0x4313220C
	.word	0x4760700B
	.word	0x6C0A46F4
	.word	0x32017813
	.word	0x18C04802
	.word	0xFF3DF7FF
	.word	0x47607003
	.word	0x04000060
	.word	0x680048AA
	.word	0x68034AAA
	.word	0x2B011A9B
	.word	0x7901D818
	.word	0x71013901
	.word	0x7AC1DC14
	.word	0x4A0A7101
	.word	0x01C96891
	.word	0x4909D301
	.word	0x69516091
	.word	0xD30101C9
	.word	0x61514906
	.word	0x02092104
	.word	0x82D18151
	.word	0x020921B6
	.word	0x82D18151
	.word	0x00004770
	.word	0x040000BC
	.word	0x84400004
	.word	0x6B434A98
	.word	0xD000429A
	.word	0x33014770
	.word	0xB5016343
	.word	0x2B006B83
	.word	0x6BC0D002
	.word	0xF91EF000
	.word	0xB4F0BC01
	.word	0x464D4644
	.word	0x465F4656
	.word	0x1C07B4F0
	.word	0x28006878
	.word	0xE109DA00
	.word	0x6800488A
	.word	0x1C384680
	.word	0xFF56F000
	.word	0x28006878
	.word	0xE0FFDA00
	.word	0x8C398C78
	.word	0xE0A31840
	.word	0x6AFD7A3E
	.word	0x24002301
	.word	0x21807828
	.word	0xD1004201
	.word	0x469AE088
	.word	0x46A3431C
	.word	0x2C006A2C
	.word	0x7821D013
	.word	0x420820C7
	.word	0x7C20D009
	.word	0xD0092800
	.word	0x74203801
	.word	0x2040D106
	.word	0x70214301
	.word	0x1C20E002
	.word	0xFCACF000
	.word	0x2C006B64
	.word	0x782BD1EB
	.word	0x42182040
	.word	0x1C28D03A
	.word	0xFCACF000
	.word	0x70282080
	.word	0x73E82002
	.word	0x74E82040
	.word	0x76682016
	.word	0x1DA92001
	.word	0xE02B7788
	.word	0x78116C2A
	.word	0xD2012980
	.word	0xE00479E9
	.word	0x642A3201
	.word	0xD30029BD
	.word	0x29CF71E9
	.word	0x4640D308
	.word	0x1C086B83
	.word	0x1C3938CF
	.word	0xF0001C2A
	.word	0xE015F8B9
	.word	0xD90E29B0
	.word	0x38B11C08
	.word	0x464372B8
	.word	0x00806B5B
	.word	0x1C38581B
	.word	0xF0001C29
	.word	0x7828F8AB
	.word	0xD0332800
	.word	0x4854E004
	.word	0x18093980
	.word	0x70687808
	.word	0x28007868
	.word	0x3801D0D0
	.word	0x7E697068
	.word	0xD0252900
	.word	0x28007DE8
	.word	0x7F28D022
	.word	0xD0022800
	.word	0x77283801
	.word	0x7EA8E01C
	.word	0x76A81840
	.word	0x38401C01
	.word	0xD5020600
	.word	0x1612060A
	.word	0x2080E001
	.word	0x7DE81A42
	.word	0x11824350
	.word	0x40507DA8
	.word	0xD0090600
	.word	0x782875AA
	.word	0x29007E29
	.word	0x210CD101
	.word	0x2103E000
	.word	0x70284308
	.word	0x465C4653
	.word	0xDD033E01
	.word	0x182D2050
	.word	0xE76B005B
	.word	0x300168F8
	.word	0x2C0060F8
	.word	0x2080D103
	.word	0x60780600
	.word	0x607CE05A
	.word	0x38968C78
	.word	0x28968478
	.word	0xE757D300
	.word	0x6AFD7A3A
	.word	0x21807828
	.word	0xD0484201
	.word	0x4201210F
	.word	0x4691D045
	.word	0x1C291C38
	.word	0xFEFCF000
	.word	0x2C006A2C
	.word	0x7821D038
	.word	0x420820C7
	.word	0x1C20D103
	.word	0xFC0CF000
	.word	0x7860E02D
	.word	0x40062607
	.word	0x2003782B
	.word	0xD0074218
	.word	0xF864F000
	.word	0xD0032E00
	.word	0x21017F60
	.word	0x77604308
	.word	0x200C782B
	.word	0xD01A4218
	.word	0x20087A21
	.word	0x180A5628
	.word	0x2200D500
	.word	0xD00C2E00
	.word	0x6B034640
	.word	0x7A6A1C11
	.word	0xF0001C30
	.word	0x6220F821
	.word	0x21027F60
	.word	0x77604308
	.word	0x1C11E005
	.word	0x6A607A6A
	.word	0xF9A0F000
	.word	0x6B646220
	.word	0xD1C62C00
	.word	0x21F07828
	.word	0x70284008
	.word	0x3A01464A
	.word	0x2050DD02
	.word	0xDCAD182D
	.word	0x63784806
	.word	0x4680BCFF
	.word	0x46924689
	.word	0xBC08469B
	.word	0x00004718
	.word	0x0813AE40
	.word	0x03007FF0
	.word	0x68736D53
	.word	0x1C0DB570
	.word	0x20807829
	.word	0xD0154208
	.word	0x2C006A2C
	.word	0x2600D011
	.word	0x28007820
	.word	0x7860D009
	.word	0x40182307
	.word	0x4B07D004
	.word	0x6ADB681B
	.word	0xFFE2F7FF
	.word	0x62E67026
	.word	0x2C006B64
	.word	0x622CD1EE
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x03007FF0
	.word	0x20147CA1
	.word	0x23805622
	.word	0x434B189B
	.word	0x43587C28
	.word	0x28FF1380
	.word	0x20FFD900
	.word	0x237F70A0
	.word	0x434B1A9B
	.word	0x43587C68
	.word	0x28FF1380
	.word	0x20FFD900
	.word	0x477070E0
	.size func_080D127C, .-func_080D127C

@ ------------------------------------------------------------
@ func_080D16D8  @ ROM 0x0D16D8  (502 bytes, 245 ins)
@   refs: 0x0813AE40
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D16D8
	.type func_080D16D8, %function
func_080D16D8:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r8
	mov	r5, sb
	mov	r6, sl
	mov	r7, fp
	push	{r4, r5, r6, r7}
	sub	sp, #0x18
	str	r1, [sp]
	adds	r5, r2, #0
	ldr	r1, [pc, #0x1e4]
	ldr	r1, [r1]
	str	r1, [sp, #4]
	ldr	r1, [pc, #0x1e0]
	adds	r0, r0, r1
	ldrb	r0, [r0]
	strb	r0, [r5, #4]
	ldr	r3, [r5, #0x40]
	ldrb	r0, [r3]
	cmp	r0, #0x80
	bhs	.L080D171E
	strb	r0, [r5, #5]
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, #0x80
	bhs	.L080D171C
	strb	r0, [r5, #6]
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, #0x80
	bhs	.L080D171C
	ldrb	r1, [r5, #4]
	adds	r1, r1, r0
	strb	r1, [r5, #4]
	adds	r3, #1
.L080D171C:
	str	r3, [r5, #0x40]
.L080D171E:
	movs	r0, #0
	str	r0, [sp, #0x14]
	adds	r4, r5, #0
	adds	r4, #0x24
	ldrb	r2, [r4]
	movs	r0, #0xc0
	tst	r0, r2
	beq	.L080D1770
	ldrb	r3, [r5, #5]
	movs	r0, #0x40
	tst	r0, r2
	beq	.L080D173E
	ldr	r1, [r5, #0x2c]
	adds	r1, r1, r3
	ldrb	r0, [r1]
	b	.L080D1740
.L080D173E:
	adds	r0, r3, #0
.L080D1740:
	lsls	r1, r0, #1
	adds	r1, r1, r0
	lsls	r1, r1, #2
	ldr	r0, [r5, #0x28]
	adds	r1, r1, r0
	mov	sb, r1
	mov	r6, sb
	ldrb	r1, [r6]
	movs	r0, #0xc0
	tst	r0, r1
	beq	.L080D1758
	b	.L080D18BE
.L080D1758:
	movs	r0, #0x80
	tst	r0, r2
	beq	.L080D1774
	ldrb	r1, [r6, #3]
	movs	r0, #0x80
	tst	r0, r1
	beq	.L080D176C
	subs	r1, #0xc0
	lsls	r1, r1, #1
	str	r1, [sp, #0x14]
.L080D176C:
	ldrb	r3, [r6, #1]
	b	.L080D1774
.L080D1770:
	mov	sb, r4
	ldrb	r3, [r5, #5]
.L080D1774:
	str	r3, [sp, #8]
	ldr	r6, [sp]
	ldrb	r1, [r6, #9]
	ldrb	r0, [r5, #0x1d]
	adds	r0, r0, r1
	cmp	r0, #0xff
	bls	.L080D1784
	movs	r0, #0xff
.L080D1784:
	str	r0, [sp, #0x10]
	mov	r6, sb
	ldrb	r0, [r6]
	movs	r6, #7
	ands	r6, r0
	str	r6, [sp, #0xc]
	beq	.L080D17C4
	ldr	r0, [sp, #4]
	ldr	r4, [r0, #0x1c]
	cmp	r4, #0
	bne	.L080D179C
	b	.L080D18BE
.L080D179C:
	subs	r6, #1
	lsls	r0, r6, #6
	adds	r4, r4, r0
	ldrb	r1, [r4]
	movs	r0, #0xc7
	tst	r0, r1
	beq	.L080D1818
	movs	r0, #0x40
	tst	r0, r1
	bne	.L080D1818
	ldrb	r1, [r4, #0x13]
	ldr	r0, [sp, #0x10]
	cmp	r1, r0
	blo	.L080D1818
	beq	.L080D17BC
	b	.L080D18BE
.L080D17BC:
	ldr	r0, [r4, #0x2c]
	cmp	r0, r5
	bhs	.L080D1818
	b	.L080D18BE
.L080D17C4:
	ldr	r6, [sp, #0x10]
	adds	r7, r5, #0
	movs	r2, #0
	mov	r8, r2
	ldr	r4, [sp, #4]
	ldrb	r3, [r4, #6]
	adds	r4, #0x50
.L080D17D2:
	ldrb	r1, [r4]
	movs	r0, #0xc7
	tst	r0, r1
	beq	.L080D1818
	movs	r0, #0x40
	tst	r0, r1
	beq	.L080D17EC
	cmp	r2, #0
	bne	.L080D17F0
	adds	r2, #1
	ldrb	r6, [r4, #0x13]
	ldr	r7, [r4, #0x2c]
	b	.L080D180A
.L080D17EC:
	cmp	r2, #0
	bne	.L080D180C
.L080D17F0:
	ldrb	r0, [r4, #0x13]
	cmp	r0, r6
	bhs	.L080D17FC
	adds	r6, r0, #0
	ldr	r7, [r4, #0x2c]
	b	.L080D180A
.L080D17FC:
	bhi	.L080D180C
	ldr	r0, [r4, #0x2c]
	cmp	r0, r7
	bls	.L080D1808
	adds	r7, r0, #0
	b	.L080D180A
.L080D1808:
	blo	.L080D180C
.L080D180A:
	mov	r8, r4
.L080D180C:
	adds	r4, #0x40
	subs	r3, #1
	bgt	.L080D17D2
	mov	r4, r8
	cmp	r4, #0
	beq	.L080D18BE
.L080D1818:
	adds	r0, r4, #0
	bl	func_080D1DE4
	movs	r1, #0
	str	r1, [r4, #0x30]
	ldr	r3, [r5, #0x20]
	str	r3, [r4, #0x34]
	cmp	r3, #0
	beq	.L080D182C
	str	r4, [r3, #0x30]
.L080D182C:
	str	r4, [r5, #0x20]
	str	r5, [r4, #0x2c]
	ldrb	r0, [r5, #0x1b]
	strb	r0, [r5, #0x1c]
	cmp	r0, r1
	beq	.L080D183E
	adds	r1, r5, #0
	bl	func_080D1918
.L080D183E:
	ldr	r0, [sp]
	adds	r1, r5, #0
	bl	func_080D23B0
	ldr	r0, [r5, #4]
	str	r0, [r4, #0x10]
	ldr	r0, [sp, #0x10]
	strb	r0, [r4, #0x13]
	ldr	r0, [sp, #8]
	strb	r0, [r4, #8]
	ldr	r0, [sp, #0x14]
	strb	r0, [r4, #0x14]
	mov	r6, sb
	ldrb	r0, [r6]
	strb	r0, [r4, #1]
	ldr	r7, [r6, #4]
	str	r7, [r4, #0x24]
	ldr	r0, [r6, #8]
	str	r0, [r4, #4]
	ldrh	r0, [r5, #0x1e]
	strh	r0, [r4, #0xc]
	bl	func_080D16A8
	ldrb	r1, [r4, #8]
	movs	r0, #8
	ldrsb	r0, [r5, r0]
	adds	r3, r1, r0
	bpl	.L080D1878
	movs	r3, #0
.L080D1878:
	ldr	r6, [sp, #0xc]
	cmp	r6, #0
	beq	.L080D18A6
	mov	r6, sb
	ldrb	r0, [r6, #2]
	strb	r0, [r4, #0x1e]
	ldrb	r1, [r6, #3]
	movs	r0, #0x80
	tst	r0, r1
	bne	.L080D1892
	movs	r0, #0x70
	tst	r0, r1
	bne	.L080D1894
.L080D1892:
	movs	r1, #8
.L080D1894:
	strb	r1, [r4, #0x1f]
	ldrb	r2, [r5, #9]
	adds	r1, r3, #0
	ldr	r0, [sp, #0xc]
	ldr	r3, [sp, #4]
	ldr	r3, [r3, #0x30]
	bl	func_080D1654
	b	.L080D18B0
.L080D18A6:
	ldrb	r2, [r5, #9]
	adds	r1, r3, #0
	adds	r0, r7, #0
	bl	func_080D1968
.L080D18B0:
	str	r0, [r4, #0x20]
	movs	r0, #0x80
	strb	r0, [r4]
	ldrb	r1, [r5]
	movs	r0, #0xf0
	ands	r0, r1
	strb	r0, [r5]
.L080D18BE:
	add	sp, #0x18
	pop	{r0, r1, r2, r3, r4, r5, r6, r7}
	mov	r8, r0
	mov	sb, r1
	mov	sl, r2
	mov	fp, r3
	pop	{r0}
	bx	r0
	.word	0x03007FF0
	.word	0x0813AE40
	.word	0x6C0AB430
	.word	0x2B807813
	.word	0x714BD203
	.word	0x640A3201
	.word	0x794BE000
	.word	0x29006A09
	.word	0x2483D010
	.word	0x780A2540
	.word	0xD0084222
	.word	0xD106422A
	.word	0x42987C48
	.word	0x2040D103
	.word	0x700A4302
	.word	0x6B49E002
	.word	0xD1F02900
	.word	0x4770BC30
	.word	0x758A2200
	.word	0x7E0A768A
	.word	0xD1012A00
	.word	0xE000220C
	.word	0x780B2203
	.word	0x700B4313
	.word	0x00004770
	.word	0x1C536C0A
	.word	0x7813640B
	.word	0x00004770
	.word	0xF7FF46F4
	.word	0x764BFFF7
	.word	0xD1012B00
	.word	0xFFE4F7FF
	.word	0x00004760
	.word	0xF7FF46F4
	.word	0x75CBFFED
	.word	0xD1012B00
	.word	0xFFDAF7FF
	.word	0x00004760
	.size func_080D16D8, .-func_080D16D8

@ ------------------------------------------------------------
@ func_080D1968  @ ROM 0x0D1968  (92 bytes, 44 ins)
@   refs: 0x0813AC5C, 0x0813AD10
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D1968
	.type func_080D1968, %function
func_080D1968:
	push	{r4, r5, r6, r7, lr}
	mov	ip, r0
	lsls	r1, r1, #0x18
	lsrs	r6, r1, #0x18
	lsls	r7, r2, #0x18
	cmp	r6, #0xb2
	bls	.L080D197C
	movs	r6, #0xb2
	movs	r7, #0xff
	lsls	r7, r7, #0x18
.L080D197C:
	ldr	r3, [pc, #0x44]
	adds	r0, r6, r3
	ldrb	r5, [r0]
	ldr	r4, [pc, #0x44]
	movs	r2, #0xf
	adds	r0, r5, #0
	ands	r0, r2
	lsls	r0, r0, #2
	adds	r0, r0, r4
	lsrs	r1, r5, #4
	ldr	r5, [r0]
	lsrs	r5, r1
	adds	r0, r6, #1
	adds	r0, r0, r3
	ldrb	r1, [r0]
	adds	r0, r1, #0
	ands	r0, r2
	lsls	r0, r0, #2
	adds	r0, r0, r4
	lsrs	r1, r1, #4
	ldr	r0, [r0]
	lsrs	r0, r1
	mov	r1, ip
	ldr	r4, [r1, #4]
	subs	r0, r0, r5
	adds	r1, r7, #0
	bl	func_080D0D4C
	adds	r1, r0, #0
	adds	r1, r5, r1
	adds	r0, r4, #0
	bl	func_080D0D4C
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0813AC5C
	.word	0x0813AD10
	.word	0x00004770
	.word	0x6B531C02
	.word	0x42834803
	.word	0x6850D103
	.word	0x40084902
	.word	0x47706050
	.word	0x68736D53
	.word	0x7FFFFFFF
	.word	0x04091C02
	.word	0x6B530C09
	.word	0x42834804
	.word	0x84D1D104
	.word	0x20808491
	.word	0x85100040
	.word	0x00004770
	.word	0x68736D53
	.word	0x4814B570
	.word	0x42492102
	.word	0x49134008
	.word	0xF0014A13
	.word	0x4813FA75
	.word	0xF9F4F000
	.word	0xF0004812
	.word	0x4812F94F
	.word	0xFABCF000
	.word	0x04004811
	.word	0x28000C00
	.word	0x4D10D00F
	.word	0x682C1C06
	.word	0x7A2A6869
	.word	0xF0001C20
	.word	0x8968FB81
	.word	0x480C72E0
	.word	0x350C61A0
	.word	0x2E003E01
	.word	0xBC70D1F1
	.word	0x4700BC01
	.word	0x080D0DE1
	.word	0x03000000
	.word	0x04000100
	.word	0x02000C80
	.word	0x02001CC0
	.word	0x0094BA00
	.word	0x00000005
	.word	0x0813BCF8
	.word	0x02001EC0
	.word	0xF7FFB500
	.word	0xBC01F969
	.word	0x00004700
	.size func_080D1968, .-func_080D1968

@ ------------------------------------------------------------
@ func_080D1A90  @ ROM 0x0D1A90  (36 bytes, 17 ins)
@   refs: 0x0813BCF8, 0x0813BD34
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D1A90
	.type func_080D1A90, %function
func_080D1A90:
	push	{lr}
	lsls	r0, r0, #0x10
	ldr	r2, [pc, #0x1c]
	ldr	r1, [pc, #0x20]
	lsrs	r0, r0, #0xd
	adds	r0, r0, r1
	ldrh	r3, [r0, #4]
	lsls	r1, r3, #1
	adds	r1, r1, r3
	lsls	r1, r1, #2
	adds	r1, r1, r2
	ldr	r2, [r1]
	ldr	r1, [r0]
	adds	r0, r2, #0
	bl	func_080D21C4
	pop	{r0}
	bx	r0
	.word	0x0813BCF8
	.word	0x0813BD34
	.word	0x0400B500
	.word	0x490A4A09
	.word	0x18400B40
	.word	0x00598883
	.word	0x008918C9
	.word	0x68091889
	.word	0x6802680B
	.word	0xD0094293
	.word	0x1C111C08
	.word	0xFB70F000
	.word	0x0000E00E
	.word	0x0813BCF8
	.word	0x0813BD34
	.word	0x8888684A
	.word	0xD0012800
	.word	0xDA032A00
	.word	0x1C191C08
	.word	0xFB60F000
	.word	0x4700BC01
	.word	0x0400B500
	.word	0x490A4A09
	.word	0x18400B40
	.word	0x00598883
	.word	0x008918C9
	.word	0x68091889
	.word	0x6802680B
	.word	0xD0094293
	.word	0x1C111C08
	.word	0xFB4AF000
	.word	0x0000E012
	.word	0x0813BCF8
	.word	0x0813BD34
	.word	0x8888684A
	.word	0xD1042800
	.word	0x1C191C08
	.word	0xFB3CF000
	.word	0x2A00E004
	.word	0x1C08DA02
	.word	0xFF3CF7FF
	.word	0x4700BC01
	.word	0x0400B500
	.word	0x490A4A09
	.word	0x18400B40
	.word	0x00598883
	.word	0x008918C9
	.word	0x680A1889
	.word	0x68006811
	.word	0xD1024281
	.word	0xF0001C10
	.word	0xBC01FB93
	.word	0x00004700
	.word	0x0813BCF8
	.word	0x0813BD34
	.word	0x0400B500
	.word	0x490A4A09
	.word	0x18400B40
	.word	0x00598883
	.word	0x008918C9
	.word	0x680A1889
	.word	0x68006811
	.word	0xD1024281
	.word	0xF7FF1C10
	.word	0xBC01FF0D
	.word	0x00004700
	.word	0x0813BCF8
	.word	0x0813BD34
	.word	0x4808B530
	.word	0x0C000400
	.word	0xD0082800
	.word	0x1C044D06
	.word	0xF0006828
	.word	0x350CFB67
	.word	0x2C003C01
	.word	0xBC30D1F8
	.word	0x4700BC01
	.word	0x00000005
	.word	0x0813BCF8
	.word	0xF7FFB500
	.word	0xBC01FEED
	.word	0x00004700
	.size func_080D1A90, .-func_080D1A90

@ ------------------------------------------------------------
@ func_080D1BFC  @ ROM 0x0D1BFC  (36 bytes, 17 ins)
@   refs: 0x0813BCF8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D1BFC
	.type func_080D1BFC, %function
func_080D1BFC:
	push	{r4, r5, lr}
	ldr	r0, [pc, #0x20]
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	cmp	r0, #0
	beq	.L080D1C1A
	ldr	r5, [pc, #0x18]
	adds	r4, r0, #0
.L080D1C0C:
	ldr	r0, [r5]
	bl	func_080D19D0
	adds	r5, #0xc
	subs	r4, #1
	cmp	r4, #0
	bne	.L080D1C0C
.L080D1C1A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00000005
	.word	0x0813BCF8
	.word	0x0409B500
	.word	0xF7FF0C09
	.word	0xBC01FEDD
	.word	0x00004700
	.word	0x04091C02
	.word	0x6B530C09
	.word	0x42834803
	.word	0x84D1D103
	.word	0x48028491
	.word	0x47708510
	.word	0x68736D53
	.word	0x00000101
	.word	0x04091C02
	.word	0x6B530C09
	.word	0x42834805
	.word	0x84D1D107
	.word	0x20028491
	.word	0x68508510
	.word	0x40084902
	.word	0x47706050
	.word	0x68736D53
	.word	0x7FFFFFFF
	.word	0x7A05B5F0
	.word	0x2D006AC4
	.word	0x2780DD1B
	.word	0x1C387821
	.word	0x28004008
	.word	0x2640D011
	.word	0x40081C30
	.word	0xD00C2800
	.word	0xF0001C20
	.word	0x7027F8A9
	.word	0x73E02002
	.word	0x201674E6
	.word	0x1C217660
	.word	0x20013124
	.word	0x3D017008
	.word	0x2D003450
	.word	0xBCF0DCE4
	.word	0x4700BC01
	.word	0xB081B570
	.word	0x49301C05
	.word	0x8008208F
	.word	0x22004B2F
	.word	0x482F801A
	.word	0x70012108
	.word	0x70013006
	.word	0x70013010
	.word	0x21803814
	.word	0x30087001
	.word	0x30107001
	.word	0x380D7001
	.word	0x20777002
	.word	0x48277018
	.word	0x68266804
	.word	0x42864826
	.word	0x1C70D13E
	.word	0x49256020
	.word	0x62084825
	.word	0x64484825
	.word	0x64C84825
	.word	0x67084825
	.word	0x67484825
	.word	0x67884825
	.word	0x67C84825
	.word	0x32801C0A
	.word	0x60104824
	.word	0x48243184
	.word	0x61E56008
	.word	0x62A04823
	.word	0x62E04823
	.word	0x63204823
	.word	0x21004823
	.word	0x91007320
	.word	0x46684A22
	.word	0xF0011C29
	.word	0x2001F8D7
	.word	0x20117068
	.word	0x1C297728
	.word	0x20023141
	.word	0x311B7008
	.word	0x70082022
	.word	0x20033125
	.word	0x311B7008
	.word	0x70082044
	.word	0x20043124
	.word	0x20887048
	.word	0x60267708
	.word	0xBC70B001
	.word	0x4700BC01
	.word	0x04000084
	.word	0x04000080
	.word	0x04000063
	.word	0x03007FF0
	.word	0x68736D53
	.word	0x02001C30
	.word	0x080D2C85
	.word	0x080D1941
	.word	0x080D1955
	.word	0x080D2DDD
	.word	0x080D18D9
	.word	0x080D1F05
	.word	0x080D1665
	.word	0x080D22E9
	.word	0x080D23B1
	.word	0x080D25C5
	.word	0x080D250D
	.word	0x080D2465
	.word	0x00000050
	.word	0x05000040
	.word	0x4770DF2A
	.size func_080D1BFC, .-func_080D1BFC

@ ------------------------------------------------------------
@ func_080D1DE4  @ ROM 0x0D1DE4  (14 bytes, 6 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D1DE4
	.type func_080D1DE4, %function
func_080D1DE4:
	push	{lr}
	ldr	r1, [pc, #0xc]
	ldr	r1, [r1]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.word	0x02001CB8
	.word	0x4903B500
	.word	0xF0016809
	.word	0xBC01F963
	.word	0x00004700
	.word	0x02001CBC
	.word	0xB081B530
	.word	0x23001C05
	.word	0x492B602B
	.word	0x22806808
	.word	0x40100492
	.word	0xD0012800
	.word	0x60084828
	.word	0x68084928
	.word	0x28004010
	.word	0x4825D001
	.word	0x48266008
	.word	0x00D22280
	.word	0x80011C11
	.word	0x8001300C
	.word	0x208F4923
	.word	0x39028008
	.word	0x1C104A22
	.word	0x4A228008
	.word	0x203F7811
	.word	0x21404008
	.word	0x70104308
	.word	0x22D4491F
	.word	0x18A80092
	.word	0x31046008
	.word	0x6008481D
	.word	0x22983108
	.word	0x18A80112
	.word	0x31046008
	.word	0x6008481A
	.word	0x6005481A
	.word	0x4A1A9300
	.word	0x1C294668
	.word	0xF83CF001
	.word	0x71A82008
	.word	0x71E8200F
	.word	0x63A84816
	.word	0x62A84816
	.word	0x632862E8
	.word	0x4C1563E8
	.word	0xF7FF1C20
	.word	0x636CF99F
	.word	0x02C02080
	.word	0xF826F000
	.word	0x60284811
	.word	0xBC30B001
	.word	0x4700BC01
	.word	0x040000C4
	.word	0x84400004
	.word	0x040000D0
	.word	0x040000C6
	.word	0x04000084
	.word	0x0000A90E
	.word	0x04000089
	.word	0x040000BC
	.word	0x040000A0
	.word	0x040000A4
	.word	0x03007FF0
	.word	0x050003EC
	.word	0x080D16D9
	.word	0x080D2EFD
	.word	0x02001C30
	.word	0x68736D53
	.word	0x1C02B570
	.word	0x6804481E
	.word	0x030020F0
	.word	0x0C024010
	.word	0x72222600
	.word	0x1E50491B
	.word	0x18400040
	.word	0x61258805
	.word	0x00C020C6
	.word	0xF7FE1C29
	.word	0x72E0FBA9
	.word	0x43684816
	.word	0x18404916
	.word	0xF7FE4916
	.word	0x1C01FBA1
	.word	0x20806161
	.word	0xF7FE0440
	.word	0x3001FB9B
	.word	0x61A01040
	.word	0x80064811
	.word	0x48124C11
	.word	0xF7FE1C29
	.word	0x4240FB91
	.word	0xF0008020
	.word	0x490FF8D5
	.word	0x289F7808
	.word	0x490DD0FC
	.word	0x289F7808
	.word	0x4908D1FC
	.word	0x80082080
	.word	0xBC01BC70
	.word	0x00004700
	.word	0x03007FF0
	.word	0x0813AD40
	.word	0x00091D1B
	.word	0x00001388
	.word	0x00002710
	.word	0x04000102
	.word	0x04000100
	.word	0x00044940
	.word	0x04000006
	.word	0x1C03B530
	.word	0x68054821
	.word	0x48216829
	.word	0xD13A4281
	.word	0x60281C48
	.word	0x401C24FF
	.word	0xD0022C00
	.word	0x4004207F
	.word	0x24F0716C
	.word	0x401C0124
	.word	0xD00A2C00
	.word	0x71A80A20
	.word	0x1C28240C
	.word	0x21003050
	.word	0x3C017001
	.word	0x2C003040
	.word	0x24F0D1FA
	.word	0x401C0224
	.word	0xD0012C00
	.word	0x71E80B20
	.word	0x042424B0
	.word	0x2C00401C
	.word	0x20C0D009
	.word	0x40200380
	.word	0x4A0C0B84
	.word	0x203F7811
	.word	0x43204008
	.word	0x24F07010
	.word	0x401C0324
	.word	0xD0042C00
	.word	0xF838F000
	.word	0xF7FF1C20
	.word	0x4803FF6D
	.word	0xBC306028
	.word	0x4700BC01
	.word	0x03007FF0
	.word	0x68736D53
	.word	0x04000089
	.word	0x4812B5F0
	.word	0x68316806
	.word	0x42814811
	.word	0x1C48D11B
	.word	0x250C6030
	.word	0x34501C34
	.word	0x70202000
	.word	0x34403D01
	.word	0xDCFA2D00
	.word	0x2C0069F4
	.word	0x2501D00B
	.word	0x06282700
	.word	0x6AF10E00
	.word	0xF828F001
	.word	0x35017027
	.word	0x2D043440
	.word	0x4803DDF5
	.word	0xBCF06030
	.word	0x4700BC01
	.word	0x03007FF0
	.word	0x68736D53
	.word	0xB081B500
	.word	0x68024816
	.word	0x4B166811
	.word	0x280118C8
	.word	0x1C08D822
	.word	0x6010300A
	.word	0x68084913
	.word	0x049B2380
	.word	0x28004018
	.word	0x4811D001
	.word	0x49116008
	.word	0x40186808
	.word	0xD0012800
	.word	0x6008480D
	.word	0x2380480E
	.word	0x1C1900DB
	.word	0x300C8001
	.word	0x20008001
	.word	0x20D49000
	.word	0x18110080
	.word	0x46684A09
	.word	0xFF0EF000
	.word	0xBC01B001
	.word	0x00004700
	.word	0x03007FF0
	.word	0x978C92AD
	.word	0x040000C4
	.word	0x84400004
	.word	0x040000D0
	.word	0x040000C6
	.word	0x05000318
	.word	0x480BB510
	.word	0x68136802
	.word	0x4283480A
	.word	0x480AD00C
	.word	0x022424B6
	.word	0x80011C21
	.word	0x8001300C
	.word	0x20007910
	.word	0x1C187110
	.word	0x6010380A
	.word	0xBC01BC10
	.word	0x00004700
	.word	0x03007FF0
	.word	0x68736D53
	.word	0x040000C6
	.word	0x1C07B5F0
	.word	0x06121C0E
	.word	0x2C000E14
	.word	0x2C10D02A
	.word	0x2410D900
	.word	0x68054815
	.word	0x48156829
	.word	0xD1214281
	.word	0x60281C48
	.word	0xF7FF1C38
	.word	0x62FEFE41
	.word	0x2080723C
	.word	0x60780600
	.word	0xD0072C00
	.word	0x70312100
	.word	0x06001E60
	.word	0x36500E04
	.word	0xD1F82C00
	.word	0x28006A28
	.word	0x63B8D004
	.word	0x63F86A68
	.word	0x62282000
	.word	0x4806626F
	.word	0x48046228
	.word	0x63786028
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x03007FF0
	.word	0x68736D53
	.word	0x080D13FD
	.word	0x4647B5F0
	.word	0x1C05B480
	.word	0x6B691C0F
	.word	0x42814834
	.word	0x7AE8D161
	.word	0x280078BA
	.word	0x6828D013
	.word	0xD0052800
	.word	0x20406AE9
	.word	0x40087809
	.word	0xD1052800
	.word	0x88A86869
	.word	0xD0062800
	.word	0xDB042900
	.word	0x1C0278B8
	.word	0x42907A68
	.word	0x6B68D849
	.word	0x63683001
	.word	0x60692100
	.word	0x6878602F
	.word	0x726A6328
	.word	0x209660E9
	.word	0x842883A8
	.word	0x83E8306A
	.word	0x84A98469
	.word	0x6AEC2600
	.word	0x428E7839
	.word	0x7A28DA19
	.word	0xDA264286
	.word	0x1C2846B0
	.word	0xF7FF1C21
	.word	0x20C0FA11
	.word	0x46417020
	.word	0x00B16221
	.word	0x30081C38
	.word	0x68001840
	.word	0x36016420
	.word	0x78383450
	.word	0xDA024286
	.word	0x428E7A29
	.word	0x7A28DBE9
	.word	0xDA0C4286
	.word	0x46882100
	.word	0x1C211C28
	.word	0xF9F6F7FF
	.word	0x70204640
	.word	0x34503601
	.word	0x428E7A29
	.word	0x2080DBF4
	.word	0x400878F9
	.word	0xD0022800
	.word	0xF7FF78F8
	.word	0x4803FE89
	.word	0xBC086368
	.word	0xBCF04698
	.word	0x4700BC01
	.word	0x68736D53
	.word	0x1C06B570
	.word	0x480D6B71
	.word	0xD1144281
	.word	0x63701C48
	.word	0x21806870
	.word	0x43080609
	.word	0x7A346070
	.word	0x2C006AF5
	.word	0x1C30DD07
	.word	0xF7FF1C29
	.word	0x3C01F9C9
	.word	0x2C003550
	.word	0x4802DCF7
	.word	0xBC706370
	.word	0x4700BC01
	.word	0x68736D53
	.word	0x1C06B5F0
	.word	0x29008CB1
	.word	0x8CF0D05B
	.word	0x84F03801
	.word	0x1C1A4B0B
	.word	0x0C030400
	.word	0xD1522B00
	.word	0x8D3184F1
	.word	0x40082002
	.word	0xD00D2800
	.word	0x30101C08
	.word	0x40108530
	.word	0xD93028FF
	.word	0x00402080
	.word	0x84B38530
	.word	0x0000E02B
	.word	0x0000FFFF
	.word	0x38101C08
	.word	0x40108530
	.word	0x28000400
	.word	0x7A35DC21
	.word	0x2D006AF4
	.word	0x1C30DD0D
	.word	0xF7FF1C21
	.word	0x2001F98D
	.word	0x40388D37
	.word	0xD1002800
	.word	0x3D017020
	.word	0x2D003450
	.word	0x2001DCF1
	.word	0x40088D31
	.word	0xD0042800
	.word	0x21806870
	.word	0x43080609
	.word	0x2080E001
	.word	0x60700600
	.word	0x84B02000
	.word	0x7A35E015
	.word	0x2D006AF4
	.word	0x2380DD11
	.word	0x22032700
	.word	0x1C187821
	.word	0x28004008
	.word	0x8D37D005
	.word	0x74E008B8
	.word	0x43101C08
	.word	0x3D017020
	.word	0x2D003450
	.word	0xBCF0DCF0
	.word	0x4700BC01
	.word	0x1C0AB510
	.word	0x78112001
	.word	0x28004008
	.word	0x7CD3D02A
	.word	0x1C187C91
	.word	0x09434348
	.word	0x2C017E14
	.word	0x2016D104
	.word	0x30805610
	.word	0x09C34358
	.word	0x56102014
	.word	0x21150040
	.word	0x18415651
	.word	0xD1022C02
	.word	0x56102016
	.word	0x20801809
	.word	0x42814240
	.word	0x1C01DA01
	.word	0x297FE002
	.word	0x217FDD00
	.word	0x30801C08
	.word	0x0A004358
	.word	0x207F7410
	.word	0x43581A40
	.word	0x74500A00
	.word	0x20047811
	.word	0x1C0B4008
	.word	0xD01B2800
	.word	0x5610200E
	.word	0x43487BD1
	.word	0x5651210C
	.word	0x00891809
	.word	0x5610200A
	.word	0x18090200
	.word	0x5610200B
	.word	0x18090200
	.word	0x18417B50
	.word	0x28007E10
	.word	0x2016D103
	.word	0x01005610
	.word	0x12081809
	.word	0x72517210
	.word	0x401820FA
	.word	0xBC107010
	.word	0x4700BC01
	.word	0x0600B5F0
	.word	0x06090E00
	.word	0x06120E0D
	.word	0x46940E12
	.word	0xD1112804
	.word	0xD8012D14
	.word	0xE0062500
	.word	0x38151C28
	.word	0x0E050600
	.word	0xD9002D3B
	.word	0x4802253B
	.word	0x78001828
	.word	0x0000E033
	.word	0x0813ADF4
	.word	0xD8032D23
	.word	0x46842000
	.word	0xE0082500
	.word	0x38241C28
	.word	0x0E050600
	.word	0xD9022D82
	.word	0x21FF2582
	.word	0x4B12468C
	.word	0x780618E8
	.word	0x220F4C11
	.word	0x40101C30
	.word	0x19000040
	.word	0x5FC12700
	.word	0x1C0E1130
	.word	0x1C684106
	.word	0x780118C0
	.word	0x40101C08
	.word	0x19000040
	.word	0x5E802200
	.word	0x41081109
	.word	0x46671B80
	.word	0x1C384347
	.word	0x18301200
	.word	0x01092180
	.word	0xBCF01840
	.word	0x4708BC02
	.word	0x0813AD58
	.word	0x0813ADDC
	.word	0x0E000600
	.word	0x28021C01
	.word	0x2802D00E
	.word	0x2801DC02
	.word	0xE013D003
	.word	0xD00B2903
	.word	0x4902E010
	.word	0x70082008
	.word	0xE00F3102
	.word	0x04000063
	.word	0xE0084900
	.word	0x04000069
	.word	0x20004901
	.word	0x0000E007
	.word	0x04000070
	.word	0x20084903
	.word	0x31047008
	.word	0x70082080
	.word	0x00004770
	.word	0x04000079
	.word	0x1C01B510
	.word	0x06027888
	.word	0x78CB0E14
	.word	0x0E030618
	.word	0xD305429C
	.word	0x42980E50
	.word	0x200FD308
	.word	0xE00C76C8
	.word	0x42A00E40
	.word	0x20F0D302
	.word	0xE00676C8
	.word	0x76C820FF
	.word	0x788B78CA
	.word	0x090018D0
	.word	0x78CAE007
	.word	0x18D0788B
	.word	0x72880900
	.word	0xD901280F
	.word	0x7288200F
	.word	0x7A8B798A
	.word	0x43581C10
	.word	0x1100300F
	.word	0x7F087648
	.word	0x40107ECA
	.word	0xBC1076C8
	.word	0x4700BC01
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0xB087B4E0
	.word	0x68004804
	.word	0x7A809001
	.word	0xD0052800
	.word	0x99013801
	.word	0xE0047288
	.word	0x03007FF0
	.word	0x9A01200E
	.word	0x26017290
	.word	0x69C49801
	.word	0x20C77821
	.word	0x1C724008
	.word	0x22404692
	.word	0x46911912
	.word	0xD1002800
	.word	0x2E02E1F4
	.word	0x2E02D016
	.word	0x2E01DC02
	.word	0xE02DD003
	.word	0xD01B2E03
	.word	0x4804E02A
	.word	0x4F049002
	.word	0x92034A04
	.word	0x90043004
	.word	0xE0293202
	.word	0x04000060
	.word	0x04000062
	.word	0x04000063
	.word	0x90024802
	.word	0x4A034F02
	.word	0x0000E01A
	.word	0x04000061
	.word	0x04000068
	.word	0x04000069
	.word	0x90024804
	.word	0x4A054F04
	.word	0x30049203
	.word	0x32029004
	.word	0x0000E00E
	.word	0x04000070
	.word	0x04000072
	.word	0x04000073
	.word	0x90024817
	.word	0x4A184F17
	.word	0x300B9203
	.word	0x32049004
	.word	0x98019205
	.word	0x90007A80
	.word	0x78109A03
	.word	0x1C0A4680
	.word	0x40102080
	.word	0xD06E2800
	.word	0x1C182340
	.word	0x06004010
	.word	0x1C700E05
	.word	0x21404682
	.word	0x46891909
	.word	0xD1742D00
	.word	0x70202003
	.word	0x1C207760
	.word	0xF7FF9306
	.word	0x9B06FF4D
	.word	0xD0112E02
	.word	0xDC092E02
	.word	0xD00A2E01
	.word	0x0000E036
	.word	0x04000071
	.word	0x04000078
	.word	0x04000079
	.word	0xD0092E03
	.word	0x7FE0E02C
	.word	0x70109A02
	.word	0x01806A60
	.word	0x18087FA1
	.word	0xE0297038
	.word	0x6AA06A61
	.word	0xD00F4281
	.word	0x70139A02
	.word	0x6A62490B
	.word	0x60086810
	.word	0x68503104
	.word	0x31046008
	.word	0x60086890
	.word	0x68D03104
	.word	0x62A26008
	.word	0x70059802
	.word	0x70387FA0
	.word	0x28007FA0
	.word	0x20C0D004
	.word	0x0000E013
	.word	0x04000090
	.word	0x42492180
	.word	0xE00D76A1
	.word	0x70387FA0
	.word	0x00C06A60
	.word	0x70109A04
	.word	0x30087920
	.word	0x7FA04680
	.word	0xD0002800
	.word	0x76A02040
	.word	0x22007921
	.word	0x20FF72E1
	.word	0x1C714008
	.word	0x2140468A
	.word	0x46891909
	.word	0xD1002800
	.word	0x7262E09D
	.word	0x2004E0B2
	.word	0x28004010
	.word	0x7B60D014
	.word	0x73603801
	.word	0x401022FF
	.word	0x1C710600
	.word	0x2240468A
	.word	0x46911912
	.word	0xDD002800
	.word	0x0630E0A9
	.word	0xF7FF0E00
	.word	0x2000FEB3
	.word	0xE1217020
	.word	0x40082040
	.word	0x46921C72
	.word	0x19122240
	.word	0x28004691
	.word	0x2003D016
	.word	0x28004008
	.word	0x20FCD012
	.word	0x22004008
	.word	0x79E17020
	.word	0x20FF72E1
	.word	0x28004008
	.word	0x2001D021
	.word	0x43087F61
	.word	0x2E037760
	.word	0x79E2D07C
	.word	0xE0794690
	.word	0x28007AE0
	.word	0x2E03D176
	.word	0x2001D103
	.word	0x43087F61
	.word	0x1C207760
	.word	0xFEACF7FF
	.word	0x78222003
	.word	0x28004010
	.word	0x7A60D121
	.word	0x72603801
	.word	0x400821FF
	.word	0x28000600
	.word	0x7B22DC17
	.word	0x1C107AA1
	.word	0x30FF4348
	.word	0x21001200
	.word	0x06007260
	.word	0xD0B42800
	.word	0x78222004
	.word	0x70204310
	.word	0x7F612001
	.word	0x77604308
	.word	0xD0542E03
	.word	0x46902208
	.word	0x79E0E051
	.word	0x2801E045
	.word	0x7E60D103
	.word	0x20077260
	.word	0x2802E03F
	.word	0x7A60D11F
	.word	0x72603801
	.word	0x400821FF
	.word	0x7E620600
	.word	0x42880611
	.word	0x79A0DC13
	.word	0xD1042800
	.word	0x782120FC
	.word	0x70204008
	.word	0x7820E7CB
	.word	0x70203801
	.word	0x7F622001
	.word	0x77604310
	.word	0xD0DE2E03
	.word	0x46802008
	.word	0x7960E7DB
	.word	0x7A60E01D
	.word	0x72603001
	.word	0x400821FF
	.word	0x42907AA2
	.word	0x7820D314
	.word	0x22003801
	.word	0x79617020
	.word	0x20FF72E1
	.word	0x28004008
	.word	0x2001D0D7
	.word	0x43087F61
	.word	0x7AA07760
	.word	0x2E037260
	.word	0x7962D004
	.word	0xE0014690
	.word	0x72E07920
	.word	0x38017AE0
	.word	0x980072E0
	.word	0xD1022800
	.word	0x90003801
	.word	0x2002E77C
	.word	0x40087F61
	.word	0xD0362800
	.word	0xDC182E03
	.word	0x78622008
	.word	0x28004010
	.word	0x4804D013
	.word	0x283F7800
	.word	0x6A20DC08
	.word	0x49023002
	.word	0x0000E009
	.word	0x04000089
	.word	0x000007FC
	.word	0xDC04287F
	.word	0x30016A20
	.word	0x40084904
	.word	0x2E046220
	.word	0x6A20D006
	.word	0x70089904
	.word	0x0000E009
	.word	0x000007FE
	.word	0x78109A04
	.word	0x40012108
	.word	0x43086A20
	.word	0x20C07010
	.word	0x40087EA1
	.word	0x31211C21
	.word	0x18087809
	.word	0x22FF76A0
	.word	0x99054010
	.word	0x20017008
	.word	0x40107F62
	.word	0xD03D2800
	.word	0x7808490F
	.word	0x43907F22
	.word	0x43107EE2
	.word	0x2E037008
	.word	0x480CD11A
	.word	0x18087A61
	.word	0x9A037800
	.word	0x21807010
	.word	0x7EA21C08
	.word	0x28004010
	.word	0x9802D028
	.word	0x7EA07001
	.word	0x70089905
	.word	0x7EA2207F
	.word	0x76A04010
	.word	0x0000E01E
	.word	0x04000081
	.word	0x0813AE30
	.word	0x4641200F
	.word	0x46884001
	.word	0x01107A62
	.word	0x99034440
	.word	0x22807008
	.word	0x43107EA0
	.word	0x70089905
	.word	0xD1092E01
	.word	0x78019802
	.word	0x40082008
	.word	0xD1032800
	.word	0x43107EA0
	.word	0x70089905
	.word	0x77602000
	.word	0x464C4656
	.word	0xDC002E04
	.word	0xB007E5FA
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.size func_080D1DE4, .-func_080D1DE4

@ ------------------------------------------------------------
@ func_080D2A10  @ ROM 0x0D2A10  (34 bytes, 17 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2A10
	.type func_080D2A10, %function
func_080D2A10:
	push	{r4, lr}
	adds	r2, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r3, [r2, #0x34]
	ldr	r0, [pc, #0x18]
	cmp	r3, r0
	bne	.L080D2A2C
	strh	r1, [r2, #0x1e]
	ldrh	r4, [r2, #0x1c]
	adds	r0, r1, #0
	muls	r0, r4, r0
	asrs	r0, r0, #8
	strh	r0, [r2, #0x20]
.L080D2A2C:
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x68736D53
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x04091C04
	.word	0x04160C0F
	.word	0x48146B63
	.word	0xD11F4283
	.word	0x63601C58
	.word	0x6AE17A22
	.word	0x2A002501
	.word	0x2080DD16
	.word	0x0CB64680
	.word	0x46842003
	.word	0x40281C38
	.word	0xD0082800
	.word	0x4640780B
	.word	0x28004018
	.word	0x74CED003
	.word	0x43184660
	.word	0x3A017008
	.word	0x006D3150
	.word	0xDCED2A00
	.word	0x63604803
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4700BC01
	.word	0x68736D53
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0x1C04B4E0
	.word	0x0C090409
	.word	0x0412468C
	.word	0x6B630C16
	.word	0x42834815
	.word	0x1C58D121
	.word	0x7A226360
	.word	0x25016AE3
	.word	0xDD182A00
	.word	0x46812080
	.word	0x16070430
	.word	0x4680200C
	.word	0x40284660
	.word	0xD0092800
	.word	0x46487819
	.word	0x28004008
	.word	0x72DFD004
	.word	0x4640735E
	.word	0x70184308
	.word	0x33503A01
	.word	0x2A00006D
	.word	0x4804DCEC
	.word	0xBC386360
	.word	0x46A14698
	.word	0xBCF046AA
	.word	0x4700BC01
	.word	0x68736D53
	.word	0x464FB5F0
	.word	0xB4C04646
	.word	0x04091C04
	.word	0x06120C0F
	.word	0x6B630E16
	.word	0x42834813
	.word	0x1C58D11E
	.word	0x7A226360
	.word	0x25016AE1
	.word	0xDD152A00
	.word	0x46802080
	.word	0x46842003
	.word	0x40281C38
	.word	0xD0082800
	.word	0x4640780B
	.word	0x28004018
	.word	0x754ED003
	.word	0x43184660
	.word	0x3A017008
	.word	0x006D3150
	.word	0xDCED2A00
	.word	0x63604803
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4700BC01
	.word	0x68736D53
	.word	0x22001C01
	.word	0x76882000
	.word	0x7E087588
	.word	0xD1012800
	.word	0xE000200C
	.word	0x780A2003
	.word	0x70084310
	.word	0x00004770
	.size func_080D2A10, .-func_080D2A10

@ ------------------------------------------------------------
@ func_080D2B9C  @ ROM 0x0D2B9C  (110 bytes, 54 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2B9C
	.type func_080D2B9C, %function
func_080D2B9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r6, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	mov	sl, r1
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	mov	r8, r2
	ldr	r1, [r6, #0x34]
	ldr	r0, [pc, #0x54]
	cmp	r1, r0
	bne	.L080D2BFC
	adds	r0, r1, #1
	str	r0, [r6, #0x34]
	ldrb	r5, [r6, #8]
	ldr	r4, [r6, #0x2c]
	movs	r7, #1
	cmp	r5, #0
	ble	.L080D2BF8
	mov	sb, r8
.L080D2BCC:
	mov	r0, sl
	ands	r0, r7
	cmp	r0, #0
	beq	.L080D2BEE
	movs	r0, #0x80
	ldrb	r1, [r4]
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D2BEE
	mov	r0, r8
	strb	r0, [r4, #0x17]
	mov	r1, sb
	cmp	r1, #0
	bne	.L080D2BEE
	adds	r0, r4, #0
	bl	func_080D2B7C
.L080D2BEE:
	subs	r5, #1
	adds	r4, #0x50
	lsls	r7, r7, #1
	cmp	r5, #0
	bgt	.L080D2BCC
.L080D2BF8:
	ldr	r0, [pc, #0x10]
	str	r0, [r6, #0x34]
.L080D2BFC:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x68736D53
	.word	0x4657B5F0
	.word	0x4645464E
	.word	0x1C06B4E0
	.word	0x0C090409
	.word	0x0612468A
	.word	0x46900E12
	.word	0x48156B71
	.word	0xD11F4281
	.word	0x63701C48
	.word	0x6AF47A35
	.word	0x2D002701
	.word	0x46C1DD16
	.word	0x40384650
	.word	0xD00C2800
	.word	0x78212080
	.word	0x28004008
	.word	0x4640D007
	.word	0x46497660
	.word	0xD1022900
	.word	0xF7FF1C20
	.word	0x3D01FF8D
	.word	0x007F3450
	.word	0xDCE92D00
	.word	0x63704804
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC01BCF0
	.word	0x00004700
	.word	0x68736D53
	.word	0x1C04B570
	.word	0x6C311C0E
	.word	0x1C4A780D
	.word	0x69A06432
	.word	0x180B7849
	.word	0x64301C50
	.word	0x30017852
	.word	0x2D116430
	.word	0xE096D900
	.word	0x490200A8
	.word	0x68001840
	.word	0x00004687
	.word	0x080D2CB8
	.word	0x080D2D00
	.word	0x080D2D04
	.word	0x080D2D0C
	.word	0x080D2D14
	.word	0x080D2D1E
	.word	0x080D2D2C
	.word	0x080D2D3A
	.word	0x080D2D42
	.word	0x080D2D4A
	.word	0x080D2D52
	.word	0x080D2D5A
	.word	0x080D2D62
	.word	0x080D2D6A
	.word	0x080D2D78
	.word	0x080D2D86
	.word	0x080D2D94
	.word	0x080D2DA2
	.word	0x080D2DB0
	.word	0xE068701A
	.word	0x18887819
	.word	0xE0647018
	.word	0x1A887819
	.word	0xE0607018
	.word	0x188069A0
	.word	0x70187800
	.word	0x69A0E05B
	.word	0x78191880
	.word	0x18087800
	.word	0xE0547018
	.word	0x188069A0
	.word	0x78007819
	.word	0x70181A08
	.word	0x781BE04D
	.word	0xD03D4293
	.word	0x781BE046
	.word	0xD1394293
	.word	0x781BE042
	.word	0xD8354293
	.word	0x781BE03E
	.word	0xD2314293
	.word	0x781BE03A
	.word	0xD92D4293
	.word	0x781BE036
	.word	0xD3294293
	.word	0x69A0E032
	.word	0x781B1880
	.word	0x42837800
	.word	0xE02BD022
	.word	0x188069A0
	.word	0x7800781B
	.word	0xD11B4283
	.word	0x69A0E024
	.word	0x781B1880
	.word	0x42837800
	.word	0xE01DD814
	.word	0x188069A0
	.word	0x7800781B
	.word	0xD20D4283
	.word	0x69A0E016
	.word	0x781B1880
	.word	0x42837800
	.word	0xE00FD906
	.word	0x188069A0
	.word	0x7800781B
	.word	0xD2094283
	.word	0x68024803
	.word	0x1C311C20
	.word	0xF982F000
	.word	0x0000E005
	.word	0x02001C34
	.word	0x30046C30
	.word	0xBC706430
	.word	0x4700BC01
	.word	0x6C0AB500
	.word	0x32017813
	.word	0x4A04640A
	.word	0x189B009B
	.word	0xF000681A
	.word	0xBC01F96D
	.word	0x00004700
	.word	0x0813AE74
	.word	0x4A03B500
	.word	0xF0006812
	.word	0xBC01F963
	.word	0x00004700
	.word	0x02001C30
	.word	0x6C0AB510
	.word	0x4004480C
	.word	0x43047810
	.word	0x02037850
	.word	0x4004480A
	.word	0x7890431C
	.word	0x48090403
	.word	0x431C4004
	.word	0x060378D0
	.word	0x40044807
	.word	0x628C431C
	.word	0x640A3204
	.word	0xBC01BC10
	.word	0x00004700
	.word	0xFFFFFF00
	.word	0xFFFF00FF
	.word	0xFF00FFFF
	.word	0x00FFFFFF
	.word	0x78026C08
	.word	0x30241C08
	.word	0x6C087002
	.word	0x64083001
	.word	0x00004770
	.word	0x78026C08
	.word	0x302C1C08
	.word	0x6C087002
	.word	0x64083001
	.word	0x00004770
	.word	0x78006C08
	.word	0x322D1C0A
	.word	0x6C087010
	.word	0x64083001
	.word	0x00004770
	.word	0x78006C08
	.word	0x322E1C0A
	.word	0x6C087010
	.word	0x64083001
	.word	0x00004770
	.word	0x78006C08
	.word	0x322F1C0A
	.word	0x6C087010
	.word	0x64083001
	.word	0x00004770
	.word	0x78026C08
	.word	0x3001778A
	.word	0x47706408
	.word	0x78026C08
	.word	0x300177CA
	.word	0x47706408
	.word	0x78006C08
	.word	0x32261C0A
	.word	0x6C087010
	.word	0x64083001
	.word	0x00004770
	.word	0x78006C08
	.word	0x32271C0A
	.word	0x6C087010
	.word	0x64083001
	.word	0x00004770
	.word	0x00004770
	.word	0x4770DF0A
	.word	0x4770DF0C
	.word	0x4770DF0B
	.word	0xDF042200
	.word	0x00004770
	.size func_080D2B9C, .-func_080D2B9C

@ ------------------------------------------------------------
@ func_080D2F14  @ ROM 0x0D2F14  (16 bytes, 8 ins)  [Stan: SoftReset @ 080D375C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2F14
	.type func_080D2F14, %function
func_080D2F14:
	ldr	r3, [pc, #0xc]
	movs	r2, #0
	strb	r2, [r3]
	ldr	r1, [pc, #0xc]
	mov	sp, r1
	svc	#1
	svc	#0
	movs	r0, r0
	.word	0x04000208
	.word	0x03007F00
	.word	0x4770DF08
	.size func_080D2F14, .-func_080D2F14

@ ------------------------------------------------------------
@ func_080D2F30  @ ROM 0x0D2F30  (34 bytes, 17 ins)  [Stan: func_080D3778 @ 080D3778]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2F30
	.type func_080D2F30, %function
func_080D2F30:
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
	.size func_080D2F30, .-func_080D2F30

@ ------------------------------------------------------------
@ func_080D2F54  @ ROM 0x0D2F54  (100 bytes, 40 ins)  [Stan: func_080D379C @ 080D379C]
@   refs: 0x080D2F31, 0x080D2F55
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2F54
	.type func_080D2F54, %function
func_080D2F54:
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
	bl	func_080D30D0
	add	sp, #0x80
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D2F54, .-func_080D2F54

@ ------------------------------------------------------------
@ func_080D2FB8  @ ROM 0x0D2FB8  (54 bytes, 27 ins)  [Stan: func_080D3800 @ 080D3800]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2FB8
	.type func_080D2FB8, %function
func_080D2FB8:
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
	.size func_080D2FB8, .-func_080D2FB8

@ ------------------------------------------------------------
@ func_080D2FF8  @ ROM 0x0D2FF8  (46 bytes, 23 ins)  [Stan: func_080D3840 @ 080D3840]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D2FF8
	.type func_080D2FF8, %function
func_080D2FF8:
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
	.size func_080D2FF8, .-func_080D2FF8

@ ------------------------------------------------------------
@ func_080D3028  @ ROM 0x0D3028  (100 bytes, 40 ins)  [Stan: func_080D3870 @ 080D3870]
@   refs: 0x080D2FF9, 0x080D3029
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3028
	.type func_080D3028, %function
func_080D3028:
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
	bl	func_080D30D0
	add	sp, #0xc0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D3028, .-func_080D3028

@ ------------------------------------------------------------
@ func_080D308C  @ ROM 0x0D308C  (56 bytes, 26 ins)  [Stan: func_080D38D4 @ 080D38D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D308C
	.type func_080D308C, %function
func_080D308C:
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
	bl	func_080D2FB8
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r2, r4, #0
	bl	func_080D3028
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
	.size func_080D308C, .-func_080D308C

@ ------------------------------------------------------------
@ func_080D3100  @ ROM 0x0D3100  (76 bytes, 38 ins)  [Stan: memcmp @ 080D3948]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3100
	.type func_080D3100, %function
func_080D3100:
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
	.size func_080D3100, .-func_080D3100

@ ------------------------------------------------------------
@ func_080D314C  @ ROM 0x0D314C  (98 bytes, 49 ins)  [Stan: memcpy @ 080D3994]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D314C
	.type func_080D314C, %function
func_080D314C:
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
	.size func_080D314C, .-func_080D314C

@ ------------------------------------------------------------
@ func_080D31B0  @ ROM 0x0D31B0  (140 bytes, 70 ins)  [Stan: memmove @ 080D39F8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D31B0
	.type func_080D31B0, %function
func_080D31B0:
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
	.size func_080D31B0, .-func_080D31B0

@ ------------------------------------------------------------
@ func_080D323C  @ ROM 0x0D323C  (86 bytes, 43 ins)  [Stan: memset @ 080D3A84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D323C
	.type func_080D323C, %function
func_080D323C:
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
	.size func_080D323C, .-func_080D323C

@ ------------------------------------------------------------
@ func_080D3294  @ ROM 0x0D3294  (76 bytes, 33 ins)  [Stan: strcat @ 080D3ADC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3294
	.type func_080D3294, %function
func_080D3294:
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
	bl	func_080D32E0
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D3294, .-func_080D3294

@ ------------------------------------------------------------
@ func_080D32E0  @ ROM 0x0D32E0  (78 bytes, 35 ins)  [Stan: strcpy @ 080D3B28]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D32E0
	.type func_080D32E0, %function
func_080D32E0:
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
	.size func_080D32E0, .-func_080D32E0

@ ------------------------------------------------------------
@ func_080D3330  @ ROM 0x0D3330  (70 bytes, 31 ins)  [Stan: strlen @ 080D3B78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3330
	.type func_080D3330, %function
func_080D3330:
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
	.size func_080D3330, .-func_080D3330

@ ------------------------------------------------------------
@ func_080D3378  @ ROM 0x0D3378  (40 bytes, 15 ins)  [Stan: func_080D3BC0 @ 080D3BC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3378
	.type func_080D3378, %function
func_080D3378:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	ldr	r5, [pc, #8]
.L080D337E:
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.L080D338C
.L080D3384:
	b	.L080D3384
	.word	0x0CD40000
	.byte	0x00
	.byte	0x03
.L080D338C:
	bl	func_080D30C4
	adds	r0, r4, #0
	bl	func_080CFA7C
	cmp	r0, #0
	beq	.L080D337E
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080D3378, .-func_080D3378

@ ------------------------------------------------------------
@ func_080D33A0  @ ROM 0x0D33A0  (60 bytes, 27 ins)  [Stan: func_080D3BE8 @ 080D3BE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D33A0
	.type func_080D33A0, %function
func_080D33A0:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	movs	r0, #4
	bl	func_080005D4
	bl	func_08004C60
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D33D2
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D33D2:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080D33A0, .-func_080D33A0

@ ------------------------------------------------------------
@ func_080D33DC  @ ROM 0x0D33DC  (60 bytes, 27 ins)  [Stan: func_080D3C24 @ 080D3C24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D33DC
	.type func_080D33DC, %function
func_080D33DC:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	movs	r0, #8
	bl	func_080005D4
	bl	func_08004B70
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D340E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D340E:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xF72DB500
	.word	0xBC01F9F7
	.word	0x00004700
	.size func_080D33DC, .-func_080D33DC

@ ------------------------------------------------------------
@ func_080D3424  @ ROM 0x0D3424  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3424
	.type func_080D3424, %function
func_080D3424:
	push	{lr}
	bl	func_0800080C
	pop	{r0}
	bx	r0
	.size func_080D3424, .-func_080D3424

@ ------------------------------------------------------------
@ func_080D3430  @ ROM 0x0D3430  (504 bytes, 205 ins)  [Stan: func_080D3C78 @ 080D3C78]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3430
	.type func_080D3430, %function
func_080D3430:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [pc, #0x1f0]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r1, [pc, #0x1e0]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r2, [pc, #0x1d0]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r0, [pc, #0x1c0]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r1, #0xda
	lsls	r1, r1, #7
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r2, [pc, #0x198]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x188]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x178]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r2, [pc, #0x168]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0x158]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x148]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r2, [pc, #0x138]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r0, [pc, #0x128]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x118]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r2, [pc, #0x108]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xf8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0xe8]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r2, [pc, #0xd8]
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r0, [pc, #0xc8]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r1, [pc, #0xb8]
	adds	r4, r5, r1
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	movs	r2, #0xd9
	lsls	r2, r2, #7
	adds	r4, r5, r2
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	ldr	r0, [pc, #0x94]
	adds	r4, r5, r0
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x84]
	adds	r0, r5, r1
	movs	r1, #2
	bl	func_0800718C
	ldr	r2, [pc, #0x7c]
	adds	r0, r5, r2
	movs	r1, #2
	bl	func_080079F0
	ldr	r1, [pc, #0x78]
	adds	r0, r5, r1
	ldr	r1, [pc, #0x78]
	str	r1, [r0]
	ldr	r2, [pc, #0x78]
	adds	r0, r5, r2
	str	r1, [r0]
	subs	r2, #0x30
	adds	r0, r5, r2
	str	r1, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00006D20
	.word	0x00006D18
	.word	0x00006D10
	.word	0x00006D08
	.word	0x00006CF8
	.word	0x00006CF0
	.word	0x00006CE8
	.word	0x00006CE0
	.word	0x00006CD8
	.word	0x00006CD0
	.word	0x00006CC8
	.word	0x00006CC0
	.word	0x00006CB8
	.word	0x00006CB0
	.word	0x00006CA8
	.word	0x00006CA0
	.word	0x00006C98
	.word	0x00006C90
	.word	0x00006C88
	.word	0x00006C78
	.word	0x00006C74
	.word	0x00006C70
	.word	0x00006A70
	.word	0x080E4E68
	.word	0x00006A40
	.size func_080D3430, .-func_080D3430

@ ------------------------------------------------------------
@ func_080D368C  @ ROM 0x0D368C  (26 bytes, 12 ins)  [Stan: func_080D3ED4 @ 080D3ED4]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D368C
	.type func_080D368C, %function
func_080D368C:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D36A2
	adds	r0, r2, #0
	bl	func_08000608
.L080D36A2:
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080D368C, .-func_080D368C

@ ------------------------------------------------------------
@ func_080D36AC  @ ROM 0x0D36AC  (246 bytes, 117 ins)  [Stan: func_080D3EF4 @ 080D3EF4]
@   refs: 0x080E5038
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D36AC
	.type func_080D36AC, %function
func_080D36AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r5, r1, #0
	str	r0, [sp, #0x10]
	mov	sl, sp
	ldr	r0, [pc, #0xe0]
	bl	func_080005D4
	ldr	r1, [r5, #4]
	movs	r4, #0
	str	r4, [r5, #4]
	adds	r6, r0, #0
	ldr	r0, [pc, #0xd8]
	str	r0, [r6]
	str	r4, [sp, #4]
	str	r1, [r6, #4]
	adds	r0, r6, #0
	adds	r0, #8
	bl	func_0803F478
	movs	r1, #0xd9
	lsls	r1, r1, #2
	adds	r0, r6, r1
	strb	r4, [r0]
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r1, r6, r0
	strb	r4, [r1]
	movs	r0, #0x1d
	str	r0, [r1, #4]
	movs	r1, #0xdd
	lsls	r1, r1, #2
	adds	r2, r6, r1
	ldrb	r1, [r2]
	subs	r0, #0x3d
	ands	r0, r1
	movs	r1, #6
	orrs	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0xa4]
	ands	r0, r1
	strh	r0, [r2]
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r6, r1
	str	r4, [r0]
	adds	r1, #0x14
	adds	r0, r6, r1
	str	r4, [r0]
	movs	r1, #0x9a
	lsls	r1, r1, #3
	adds	r0, r6, r1
	str	r4, [r0]
	ldr	r0, [pc, #0x8c]
	adds	r4, r6, r0
	movs	r5, #5
	add	r1, sp, #8
	mov	r8, r1
	movs	r7, #1
	rsbs	r7, r7, #0
.L080D3730:
	adds	r0, r4, #0
	bl	func_080D38E8
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r7
	bne	.L080D3730
	ldr	r0, [pc, #0x74]
	adds	r4, r6, r0
	movs	r5, #3
	movs	r7, #1
	rsbs	r7, r7, #0
.L080D3748:
	adds	r0, r4, #0
	bl	func_080D3884
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r7
	bne	.L080D3748
	ldr	r0, [pc, #0x60]
	str	r6, [r0]
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L080D3766
	movs	r1, #3
	bl	func_080D3C38
.L080D3766:
	mov	r1, sl
	str	r6, [r1]
	ldr	r2, [sp]
	mov	r0, sp
	str	r0, [sp, #8]
	mov	r1, r8
	str	r2, [r1, #4]
	ldr	r1, [sp, #8]
	movs	r0, #0
	str	r0, [r1]
	ldr	r0, [sp, #0x10]
	str	r2, [r0]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D3790
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D3790:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000554
	.word	0x080E5038
	.word	0xFFFFF81F
	.word	0x000004DC
	.word	0x00000524
	.word	0x0300040C
	.size func_080D36AC, .-func_080D36AC

@ ------------------------------------------------------------
@ func_080D37BC  @ ROM 0x0D37BC  (60 bytes, 27 ins)  [Stan: func_080D4004 @ 080D4004]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D37BC
	.type func_080D37BC, %function
func_080D37BC:
	push	{r4, lr}
	sub	sp, #0xc
	adds	r4, r0, #0
	movs	r0, #8
	bl	func_080005D4
	bl	func_08003718
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r4]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080D37EE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D37EE:
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0xF72DB500
	.word	0xBC01F807
	.word	0x00004700
	.size func_080D37BC, .-func_080D37BC

@ ------------------------------------------------------------
@ func_080D3804  @ ROM 0x0D3804  (32 bytes, 14 ins)  [Stan: func_080D404C @ 080D404C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3804
	.type func_080D3804, %function
func_080D3804:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080D3816
	movs	r1, #3
	bl	func_080D3C38
.L080D3816:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D3804, .-func_080D3804

@ ------------------------------------------------------------
@ func_080D3824  @ ROM 0x0D3824  (90 bytes, 38 ins)  [Stan: func_080D406C @ 080D406C]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3824
	.type func_080D3824, %function
func_080D3824:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	adds	r4, r5, #0
	adds	r4, #0x54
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
	ldr	r0, [pc, #0x2c]
	str	r0, [r5, #0x1c]
	adds	r0, r5, #0
	adds	r0, #0x10
	movs	r1, #2
	bl	func_08050A98
	ldr	r1, [r5, #0xc]
	cmp	r1, #0
	beq	.L080D3870
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D3870:
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080086C4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080D3824, .-func_080D3824

@ ------------------------------------------------------------
@ func_080D3884  @ ROM 0x0D3884  (96 bytes, 47 ins)  [Stan: func_080D40CC @ 080D40CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3884
	.type func_080D3884, %function
func_080D3884:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #8
	adds	r5, r0, #0
	mov	r2, sp
	movs	r4, #0x8d
	lsls	r4, r4, #2
	movs	r6, #0
	ldrh	r1, [r2]
	ldr	r3, [pc, #0x48]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r4
	strh	r0, [r2]
	movs	r0, #0
	mov	r8, r0
	ldrb	r4, [r2, #1]
	movs	r1, #3
	adds	r0, r1, #0
	ands	r0, r4
	strb	r0, [r2, #1]
	ldrh	r4, [r2, #2]
	adds	r0, r3, #0
	ands	r0, r4
	strh	r0, [r2, #2]
	ldrb	r0, [r2, #3]
	ands	r1, r0
	strb	r1, [r2, #3]
	ldrh	r0, [r2, #4]
	ands	r3, r0
	strh	r3, [r2, #4]
	adds	r0, r5, #0
	mov	r1, sp
	movs	r2, #6
	bl	func_080D314C
	mov	r0, r8
	strb	r0, [r5, #6]
	strh	r6, [r5, #8]
	strh	r6, [r5, #0xa]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.size func_080D3884, .-func_080D3884

@ ------------------------------------------------------------
@ func_080D38E8  @ ROM 0x0D38E8  (66 bytes, 33 ins)  [Stan: func_080D4130 @ 080D4130]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D38E8
	.type func_080D38E8, %function
func_080D38E8:
	push	{r4, r5, lr}
	ldrb	r2, [r0]
	movs	r1, #4
	rsbs	r1, r1, #0
	ands	r1, r2
	strb	r1, [r0]
	adds	r4, r0, #2
	movs	r5, #0x8d
	lsls	r5, r5, #2
	ldrh	r2, [r0, #2]
	ldr	r3, [pc, #0x2c]
	adds	r1, r3, #0
	ands	r1, r2
	orrs	r1, r5
	strh	r1, [r0, #2]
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
	.size func_080D38E8, .-func_080D38E8

@ ------------------------------------------------------------
@ func_080D3930  @ ROM 0x0D3930  (676 bytes, 324 ins)  [Stan: func_080D4178 @ 080D4178]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3930
	.type func_080D3930, %function
func_080D3930:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldrb	r3, [r6]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r5]
	movs	r4, #2
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	subs	r2, #2
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	subs	r2, #4
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #8
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5]
	ldrh	r0, [r6]
	movs	r1, #0xff
	lsls	r1, r1, #5
	ands	r1, r0
	ldrh	r2, [r5]
	ldr	r0, [pc, #0x248]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5]
	ldr	r2, [r6]
	movs	r0, #0xf8
	lsls	r0, r0, #0xa
	ands	r2, r0
	ldr	r0, [r5]
	ldr	r1, [pc, #0x23c]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r5]
	ldrh	r0, [r6, #2]
	movs	r1, #0xfe
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r5, #2]
	ldr	r0, [pc, #0x22c]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5, #2]
	ldrb	r2, [r6, #3]
	movs	r1, #0x7e
	ands	r1, r2
	ldrb	r3, [r5, #3]
	movs	r0, #0x7f
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5, #3]
	ldrb	r0, [r6, #4]
	lsls	r0, r0, #0x1f
	lsrs	r0, r0, #0x1f
	ldrb	r1, [r5, #4]
	ands	r4, r1
	orrs	r4, r0
	strb	r4, [r5, #4]
	adds	r1, r5, #0
	adds	r1, #8
	adds	r0, r6, #0
	adds	r0, #8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	adds	r0, r5, #0
	adds	r0, #0x14
	adds	r1, r6, #0
	adds	r1, #0x14
	bl	func_080D5C80
	ldr	r1, [pc, #0x1e8]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D62F8
	ldr	r1, [pc, #0x1e0]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D6078
	ldr	r1, [pc, #0x1dc]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D5F80
	movs	r0, #0xe5
	lsls	r0, r0, #5
	adds	r1, r5, r0
	adds	r0, r0, r6
	mov	ip, r0
	movs	r0, #0
	str	r0, [r1]
	mov	r0, ip
	ldr	r7, [r0]
	ldr	r2, [pc, #0x1c4]
	adds	r0, r6, r2
	adds	r4, r0, r7
	adds	r2, r0, #0
	ldr	r0, [pc, #0x1bc]
	adds	r3, r5, r0
	cmp	r2, r4
	beq	.L080D3A46
.L080D3A36:
	cmp	r3, #0
	beq	.L080D3A3E
	ldrb	r0, [r2]
	strb	r0, [r3]
.L080D3A3E:
	adds	r2, #1
	adds	r3, #1
	cmp	r2, r4
	bne	.L080D3A36
.L080D3A46:
	str	r7, [r1]
	adds	r0, r1, #0
	adds	r0, #0x24
	mov	r1, ip
	adds	r1, #0x24
	movs	r2, #6
	bl	func_080D314C
	ldr	r1, [pc, #0x198]
	adds	r0, r5, r1
	adds	r1, r6, r1
	movs	r2, #6
	bl	func_080D314C
	ldr	r1, [pc, #0x190]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D5868
	ldr	r1, [pc, #0x188]
	adds	r0, r5, r1
	adds	r1, r6, r1
	bl	func_080D3C8C
	ldr	r0, [pc, #0x184]
	adds	r4, r5, r0
	adds	r0, r0, r6
	mov	ip, r0
	ldr	r0, [r0]
	str	r0, [r4]
	mov	r1, ip
	ldr	r0, [r1, #4]
	str	r0, [r4, #4]
	ldr	r3, [pc, #0x174]
	adds	r2, r5, r3
	movs	r3, #7
	ldr	r0, [pc, #0x170]
	adds	r1, r6, r0
	movs	r7, #1
	rsbs	r7, r7, #0
.L080D3A96:
	ldrb	r0, [r1]
	strb	r0, [r2]
	adds	r2, #1
	adds	r1, #1
	subs	r3, #1
	cmp	r3, r7
	bne	.L080D3A96
	adds	r3, r4, #0
	adds	r3, #0x10
	movs	r1, #3
	mov	r2, ip
	adds	r2, #0x10
	adds	r7, r4, #0
	adds	r7, #0x14
	movs	r0, #0x14
	add	r0, ip
	mov	r8, r0
	movs	r0, #0x24
	adds	r0, r0, r4
	mov	sb, r0
	movs	r0, #0x24
	add	r0, ip
	mov	sl, r0
	adds	r4, #0x34
	str	r4, [sp]
	mov	r4, ip
	adds	r4, #0x34
	str	r4, [sp, #4]
	movs	r4, #1
	rsbs	r4, r4, #0
.L080D3AD2:
	ldrb	r0, [r2]
	strb	r0, [r3]
	adds	r3, #1
	adds	r2, #1
	subs	r1, #1
	cmp	r1, r4
	bne	.L080D3AD2
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_080D32E0
	mov	r0, sb
	mov	r1, sl
	bl	func_080D32E0
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	bl	func_080D32E0
	ldr	r0, [pc, #0x108]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r1, [pc, #0x104]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldr	r2, [pc, #0x100]
	bl	func_080D314C
	ldr	r1, [pc, #0x100]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r0, [pc, #0xec]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0xdc]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0xb2
	lsls	r1, r1, #6
	adds	r0, r5, r1
	adds	r1, r6, r1
	movs	r2, #0xec
	lsls	r2, r2, #1
	bl	func_080D314C
	ldr	r1, [pc, #0xc4]
	adds	r0, r5, r1
	adds	r1, r6, r1
	movs	r2, #0xc5
	lsls	r2, r2, #3
	bl	func_080D314C
	movs	r0, #0xd2
	lsls	r0, r0, #6
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r1, [pc, #0xac]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r0, [pc, #0x98]
	adds	r1, r6, r0
	ldrb	r1, [r1]
	adds	r0, r5, r0
	strb	r1, [r0]
	ldr	r0, [pc, #0x94]
	adds	r1, r6, r0
	ldrb	r1, [r1]
	adds	r0, r5, r0
	strb	r1, [r0]
	ldr	r0, [pc, #0x8c]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0x84]
	adds	r1, r5, r0
	adds	r0, r6, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r1, [pc, #0x7c]
	adds	r0, r5, r1
	adds	r1, r6, r1
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	adds	r0, r5, #0
	add	sp, #8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFE01F
	.word	0xFFFC1FFF
	.word	0xFFFFFE03
	.word	0x00001AA8
	.word	0x00001BD8
	.word	0x00001C70
	.word	0x00001CA4
	.word	0x00001CCC
	.word	0x00001CD4
	.word	0x0000214C
	.word	0x000021CC
	.word	0x000021D4
	.word	0x00002210
	.word	0x00002214
	.word	0x00000A08
	.word	0x00002C1C
	.word	0x00002C4C
	.word	0x00002C74
	.word	0x00002E58
	.word	0x00003494
	.word	0x000034C4
	.word	0x000034C5
	.word	0x000034C8
	.word	0x000034D8
	.word	0x000034DC
	.size func_080D3930, .-func_080D3930

@ ------------------------------------------------------------
@ func_080D3C38  @ ROM 0x0D3C38  (72 bytes, 33 ins)  [Stan: func_080D4480 @ 080D4480]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3C38
	.type func_080D3C38, %function
func_080D3C38:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xe5
	lsls	r0, r0, #5
	adds	r1, r4, r0
	ldr	r0, [r1]
	adds	r0, #4
	adds	r1, r1, r0
	ldr	r2, [pc, #0x34]
	adds	r0, r4, r2
	cmp	r0, r1
	beq	.L080D3C58
.L080D3C52:
	adds	r0, #1
	cmp	r0, r1
	bne	.L080D3C52
.L080D3C58:
	ldr	r1, [pc, #0x28]
	adds	r0, r4, r1
	movs	r1, #2
	bl	func_080D62B8
	ldr	r2, [pc, #0x24]
	adds	r0, r4, r2
	movs	r1, #2
	bl	func_080D63C0
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080D3C7A
	adds	r0, r4, #0
	bl	func_08000608
.L080D3C7A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00001CA4
	.word	0x00001C38
	.word	0x00001AA8
	.size func_080D3C38, .-func_080D3C38

@ ------------------------------------------------------------
@ func_080D3C8C  @ ROM 0x0D3C8C  (7126 bytes, 3525 ins)  [Stan: func_080D44D4 @ 080D44D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D3C8C
	.type func_080D3C8C, %function
func_080D3C8C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	mov	sl, r1
	movs	r0, #0
	adds	r3, r7, #0
	stm	r3!, {r0}
	ldm	r1!, {r4}
	lsls	r0, r4, #1
	adds	r0, r0, r1
	cmp	r0, r1
	beq	.L080D3CB4
	subs	r2, r0, r1
	adds	r0, r3, #0
	bl	func_080D31B0
.L080D3CB4:
	str	r4, [r7]
	mov	r1, sl
	ldrh	r0, [r1, #0xc]
	strh	r0, [r7, #0xc]
	ldrb	r2, [r1, #0xe]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r3, [r7, #0xe]
	movs	r4, #2
	rsbs	r4, r4, #0
	mov	ip, r4
	mov	r0, ip
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #6
	ands	r1, r2
	subs	r4, #5
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	movs	r5, #9
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r7, #0xe]
	mov	r3, sl
	ldrb	r2, [r3, #0xf]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r3, [r7, #0xf]
	mov	r0, ip
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r2
	adds	r6, #0x2e
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	subs	r6, #0x16
	mov	r8, r6
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x20
	ands	r0, r2
	subs	r3, #0x1c
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r7, #0xf]
	mov	r0, sl
	ldrb	r2, [r0, #0x10]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r3, [r7, #0x10]
	mov	r0, ip
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x10
	ands	r0, r2
	movs	r3, #0x11
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x20
	ands	r0, r2
	subs	r6, #0x60
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x40
	ands	r0, r2
	subs	r3, #0x30
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r7, #0x10]
	mov	r0, sl
	ldrb	r3, [r0, #0x11]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r7, #0x11]
	mov	r0, ip
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r3
	subs	r6, #0x84
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r3
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x10
	ands	r0, r3
	subs	r2, #0xe
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r3
	movs	r3, #0x61
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	strb	r1, [r7, #0x11]
	mov	r5, sl
	ldr	r1, [r5, #0x10]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x10]
	ldr	r6, [pc, #0x3e8]
	ands	r0, r6
	orrs	r0, r1
	str	r0, [r7, #0x10]
	ldrb	r3, [r5, #0x12]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x12]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r3, #0x61
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r7, #0x12]
	ldrh	r0, [r5, #0x12]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x12]
	ldr	r0, [pc, #0x3b4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x12]
	ldrb	r3, [r5, #0x13]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x13]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r1, sl
	ldrb	r2, [r1, #0x14]
	movs	r5, #1
	ands	r2, r5
	lsls	r2, r2, #1
	orrs	r2, r3
	adds	r1, r2, #0
	ands	r1, r5
	lsls	r1, r1, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x13]
	lsrs	r2, r2, #1
	ands	r2, r5
	ldrb	r1, [r7, #0x14]
	mov	r0, ip
	ands	r0, r1
	orrs	r0, r2
	mov	r1, sl
	ldrb	r2, [r1, #0x14]
	movs	r1, #6
	ands	r1, r2
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r5, #0x62
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r7, #0x14]
	mov	r6, sl
	ldrh	r0, [r6, #0x14]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x14]
	ldr	r0, [pc, #0x334]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x14]
	ldrb	r3, [r6, #0x15]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x15]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r7, #0x15]
	ldr	r1, [r6, #0x14]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x14]
	ldr	r3, [pc, #0x2fc]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r7, #0x14]
	ldrb	r3, [r6, #0x16]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x16]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x16]
	mov	r1, sl
	ldrh	r0, [r1, #0x16]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x16]
	ldr	r0, [pc, #0x2c4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x16]
	mov	r2, sl
	ldrb	r3, [r2, #0x17]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x17]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r5, sl
	ldrb	r1, [r5, #0x18]
	movs	r6, #1
	ands	r1, r6
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	ands	r2, r6
	lsls	r2, r2, #7
	movs	r3, #0x7f
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r7, #0x17]
	lsrs	r1, r1, #1
	ands	r1, r6
	ldrb	r2, [r7, #0x18]
	mov	r0, ip
	ands	r0, r2
	orrs	r1, r0
	ldrb	r2, [r5, #0x18]
	movs	r0, #6
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	mov	r5, r8
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r2
	subs	r6, #0x62
	ands	r1, r6
	orrs	r1, r0
	strb	r1, [r7, #0x18]
	mov	r1, sl
	ldrh	r0, [r1, #0x18]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x18]
	ldr	r0, [pc, #0x248]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x18]
	mov	r2, sl
	ldrb	r3, [r2, #0x19]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x19]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x19]
	mov	r3, sl
	ldr	r1, [r3, #0x18]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x18]
	ldr	r5, [pc, #0x210]
	ands	r0, r5
	orrs	r0, r1
	str	r0, [r7, #0x18]
	ldrb	r3, [r3, #0x1a]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1a]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r7, #0x1a]
	mov	r3, sl
	ldrh	r0, [r3, #0x1a]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x1a]
	ldr	r0, [pc, #0x1d8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x1a]
	ldrb	r3, [r3, #0x1b]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1b]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r5, #0x61
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r6, sl
	ldrb	r1, [r6, #0x1c]
	movs	r2, #1
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	movs	r3, #1
	ands	r2, r3
	lsls	r2, r2, #7
	movs	r5, #0x7f
	ands	r0, r5
	orrs	r0, r2
	strb	r0, [r7, #0x1b]
	lsrs	r1, r1, #1
	ands	r1, r3
	ldrb	r2, [r7, #0x1c]
	mov	r0, ip
	ands	r0, r2
	orrs	r1, r0
	ldrb	r2, [r6, #0x1c]
	movs	r0, #6
	ands	r0, r2
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	mov	r6, r8
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r7, #0x1c]
	mov	r3, sl
	ldrh	r0, [r3, #0x1c]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x1c]
	ldr	r0, [pc, #0x158]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x1c]
	ldrb	r3, [r3, #0x1d]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1d]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r5, #0xe0
	ands	r0, r5
	orrs	r0, r1
	strb	r0, [r7, #0x1d]
	mov	r6, sl
	ldr	r1, [r6, #0x1c]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x1c]
	ldr	r2, [pc, #0x11c]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r7, #0x1c]
	ldrb	r3, [r6, #0x1e]
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r7, #0x1e]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r7, #0x1e]
	mov	r1, sl
	ldrh	r0, [r1, #0x1e]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x1e]
	ldr	r0, [pc, #0xe8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x1e]
	mov	r2, sl
	ldrb	r3, [r2, #0x1f]
	movs	r0, #6
	ands	r0, r3
	ldrb	r2, [r7, #0x1f]
	adds	r1, r4, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r3
	ands	r1, r5
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r3
	ands	r1, r6
	orrs	r1, r0
	lsrs	r3, r3, #7
	mov	r5, sl
	adds	r5, #0x20
	ldrb	r0, [r5]
	movs	r6, #1
	ands	r0, r6
	lsls	r0, r0, #1
	orrs	r0, r3
	adds	r2, r0, #0
	ands	r2, r6
	lsls	r2, r2, #7
	movs	r3, #0x7f
	ands	r1, r3
	orrs	r1, r2
	strb	r1, [r7, #0x1f]
	lsrs	r0, r0, #1
	ands	r0, r6
	adds	r3, r7, #0
	adds	r3, #0x20
	ldrb	r1, [r3]
	mov	r6, ip
	ands	r6, r1
	orrs	r0, r6
	ldrb	r2, [r5]
	movs	r1, #6
	ands	r1, r2
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r3]
	mov	r1, sl
	ldrh	r0, [r1, #0x20]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x20]
	ldr	r0, [pc, #0x64]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x20]
	mov	r0, sl
	adds	r0, #0x21
	ldrb	r3, [r0]
	adds	r5, r7, #0
	adds	r5, #0x21
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r5]
	mov	r3, sl
	ldr	r1, [r3, #0x20]
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r1, r0
	ldr	r0, [r7, #0x20]
	ldr	r5, [pc, #0x20]
	ands	r0, r5
	orrs	r0, r1
	str	r0, [r7, #0x20]
	mov	r0, sl
	adds	r0, #0x22
	ldrb	r3, [r0]
	adds	r5, r7, #0
	adds	r5, #0x22
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	b	.L080D41D8
	.word	0x7FFF0000
	.word	0xFE7FFFFE
	.byte	0xFF
	.byte	0xFF
.L080D41D8:
	ands	r1, r3
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	movs	r2, #0x21
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	movs	r3, #0x41
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x23
	ldrb	r0, [r0]
	lsrs	r0, r0, #4
	mov	r5, sl
	adds	r5, #0x24
	str	r5, [sp, #0x14]
	ldrb	r1, [r5]
	movs	r5, #7
	ands	r1, r5
	lsls	r1, r1, #4
	orrs	r1, r0
	movs	r0, #0xf
	adds	r2, r1, #0
	ands	r2, r0
	movs	r6, #0x23
	lsls	r2, r2, #4
	ldrb	r3, [r6, r7]
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r6, r7]
	lsrs	r1, r1, #4
	adds	r3, r7, #0
	adds	r3, #0x24
	ands	r1, r5
	ldrb	r2, [r3]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	ldr	r5, [sp, #0x14]
	ldrb	r2, [r5]
	movs	r1, #0x18
	ands	r1, r2
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r3, sl
	ldrh	r1, [r3, #0x24]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	ands	r0, r1
	ldrh	r1, [r7, #0x24]
	ldr	r5, [pc, #0x3e8]
	ands	r5, r1
	orrs	r5, r0
	strh	r5, [r7, #0x24]
	mov	r0, sl
	adds	r0, #0x25
	ldrb	r1, [r0]
	adds	r3, r7, #0
	adds	r3, #0x25
	movs	r0, #6
	ands	r0, r1
	ldrb	r2, [r3]
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0x18
	ands	r0, r1
	ands	r4, r6
	orrs	r4, r0
	movs	r0, #0x60
	ands	r0, r1
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r4, r2
	orrs	r4, r0
	lsrs	r1, r1, #7
	lsls	r1, r1, #7
	movs	r5, #0x7f
	ands	r4, r5
	orrs	r4, r1
	strb	r4, [r3]
	mov	r0, sl
	adds	r0, #0x26
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, r7, #0
	adds	r5, #0x26
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	movs	r4, #4
	rsbs	r4, r4, #0
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r6, #0xd
	rsbs	r6, r6, #0
	mov	r8, r6
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r3, #0x31
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x27
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0x70
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x28
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x29
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r6, #0x60
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	lsls	r3, r3, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x2a
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r5, #1
	ldrb	r2, [r5]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r3
	movs	r2, #7
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r3
	adds	r6, #8
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r3
	subs	r2, #0x5a
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r5]
	mov	r3, sl
	ldrh	r0, [r3, #0x2a]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x2a]
	ldr	r0, [pc, #0x278]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x2a]
	mov	r0, sl
	adds	r0, #0x2b
	ldrb	r3, [r0]
	adds	r5, #1
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r5]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	movs	r2, #9
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	subs	r6, #0x18
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #6
	lsls	r3, r3, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x2c
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r5, #1
	ldrb	r2, [r5]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r3
	movs	r2, #7
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x38
	ands	r0, r3
	subs	r2, #0x32
	ands	r1, r2
	orrs	r1, r0
	lsrs	r3, r3, #6
	lsls	r3, r3, #6
	movs	r6, #0x3f
	ands	r1, r6
	orrs	r1, r3
	strb	r1, [r5]
	mov	r0, sl
	adds	r0, #0x2d
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r5]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r3
	mov	r2, r8
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	movs	r3, #0x31
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	strb	r0, [r5]
	mov	r5, sl
	ldr	r1, [r5, #0x2c]
	movs	r0, #0xf0
	lsls	r0, r0, #0xa
	ands	r1, r0
	ldr	r0, [r7, #0x2c]
	ldr	r6, [pc, #0x1cc]
	ands	r0, r6
	orrs	r0, r1
	str	r0, [r7, #0x2c]
	mov	r0, sl
	adds	r0, #0x2e
	ldrb	r2, [r0]
	adds	r5, r7, #0
	adds	r5, #0x2e
	movs	r1, #4
	ands	r1, r2
	ldrb	r3, [r5]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	movs	r3, #0x19
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r6, #0x61
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x2f
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1b
	movs	r2, #0x2f
	adds	r2, r2, r7
	mov	ip, r2
	lsrs	r0, r0, #0x1b
	ldrb	r1, [r2]
	movs	r2, #0x20
	rsbs	r2, r2, #0
	ands	r2, r1
	orrs	r2, r0
	movs	r0, #0x60
	ands	r0, r3
	ands	r2, r6
	orrs	r2, r0
	lsrs	r3, r3, #7
	mov	r5, sl
	adds	r5, #0x30
	ldrb	r1, [r5]
	movs	r6, #1
	ands	r1, r6
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r0, r1, #0
	ands	r0, r6
	lsls	r0, r0, #7
	movs	r3, #0x7f
	ands	r2, r3
	orrs	r2, r0
	mov	r6, ip
	strb	r2, [r6]
	lsrs	r1, r1, #1
	adds	r3, r7, #0
	adds	r3, #0x30
	movs	r0, #1
	ands	r1, r0
	ldrb	r2, [r3]
	subs	r0, #3
	ands	r0, r2
	orrs	r0, r1
	ldrb	r2, [r5]
	movs	r1, #6
	ands	r1, r2
	movs	r5, #7
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r5, #0x5a
	ands	r0, r5
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x31
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, r7, #0
	adds	r5, #0x31
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0xb0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x32
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r5, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r5]
	mov	r0, sl
	adds	r0, #0x33
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	adds	r3, r7, #0
	adds	r3, #0x33
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r3]
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0xc
	ands	r0, r1
	mov	r2, r8
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0x30
	ands	r0, r1
	movs	r5, #0x31
	rsbs	r5, r5, #0
	mov	ip, r5
	ands	r4, r5
	orrs	r4, r0
	lsrs	r1, r1, #6
	lsls	r1, r1, #6
	ands	r4, r6
	orrs	r4, r1
	strb	r4, [r3]
	mov	r0, sl
	adds	r0, #0x34
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x34
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r5, #0x2d
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	subs	r6, #0x4c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r3, ip
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x35
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	b	.L080D4650
	.word	0xFFFFFE7F
	.word	0xFFFC3FFF
.L080D4650:
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x36
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x5c
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldrh	r0, [r3, #0x36]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x36]
	ldr	r0, [pc, #0x3e8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x36]
	mov	r0, sl
	adds	r0, #0x37
	ldrb	r3, [r0]
	movs	r4, #0x37
	adds	r4, r4, r7
	mov	r8, r4
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r6, #0x48
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x38
	ldrb	r1, [r4]
	movs	r2, #1
	ands	r1, r2
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	movs	r3, #1
	ands	r2, r3
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	lsrs	r1, r1, #1
	ands	r1, r3
	movs	r3, #0x38
	adds	r3, r3, r7
	mov	r8, r3
	ldrb	r2, [r3]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r1, r0
	ldrb	r3, [r4]
	movs	r0, #2
	ands	r0, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0xc
	ands	r0, r3
	movs	r4, #0xd
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r3
	mov	r6, ip
	ands	r1, r6
	orrs	r1, r0
	lsrs	r3, r3, #6
	lsls	r3, r3, #6
	movs	r0, #0x3f
	ands	r1, r0
	orrs	r1, r3
	mov	r2, r8
	strb	r1, [r2]
	mov	r0, sl
	adds	r0, #0x39
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x39
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x3a
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x1c
	ands	r1, r3
	movs	r2, #0x1d
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x44
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldrh	r0, [r3, #0x3a]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r7, #0x3a]
	ldr	r0, [pc, #0x2e0]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x3a]
	mov	r0, sl
	adds	r0, #0x3b
	ldrb	r3, [r0]
	movs	r4, #0x3b
	adds	r4, r4, r7
	mov	r8, r4
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	subs	r6, #0x58
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x3c
	ldrb	r1, [r4]
	movs	r6, #1
	ands	r1, r6
	lsls	r1, r1, #1
	orrs	r1, r3
	adds	r2, r1, #0
	ands	r2, r6
	lsls	r2, r2, #7
	movs	r3, #0x7f
	ands	r0, r3
	orrs	r0, r2
	mov	r6, r8
	strb	r0, [r6]
	lsrs	r1, r1, #1
	movs	r0, #1
	ands	r1, r0
	adds	r3, r7, #0
	adds	r3, #0x3c
	ldrb	r2, [r3]
	subs	r0, #3
	ands	r0, r2
	orrs	r1, r0
	ldrb	r2, [r4]
	movs	r0, #6
	ands	r0, r2
	movs	r4, #7
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r2
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x60
	ands	r0, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r3]
	mov	r3, sl
	ldrh	r0, [r3, #0x3c]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	ands	r1, r0
	ldrh	r2, [r7, #0x3c]
	ldr	r0, [pc, #0x244]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r7, #0x3c]
	mov	r0, sl
	adds	r0, #0x3d
	ldrb	r3, [r0]
	adds	r4, r7, #0
	adds	r4, #0x3d
	movs	r1, #0xc
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r4]
	mov	r0, sl
	ldr	r1, [r0, #0x3c]
	movs	r0, #0xf0
	lsls	r0, r0, #0xa
	ands	r1, r0
	ldr	r0, [r7, #0x3c]
	ldr	r2, [pc, #0x210]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r7, #0x3c]
	mov	r0, sl
	adds	r0, #0x3e
	ldrb	r2, [r0]
	adds	r4, #1
	movs	r1, #0xc
	ands	r1, r2
	ldrb	r3, [r4]
	movs	r0, #0xd
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r3, #0x3f
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x3f
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1e
	movs	r4, #0x3f
	adds	r4, r4, r7
	mov	r8, r4
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r4]
	adds	r1, r5, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r3
	movs	r6, #5
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x18
	ands	r0, r3
	movs	r2, #0x19
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	lsrs	r3, r3, #5
	mov	r4, sl
	adds	r4, #0x40
	ldrb	r0, [r4]
	movs	r6, #1
	ands	r0, r6
	lsls	r0, r0, #3
	orrs	r0, r3
	lsls	r3, r3, #5
	movs	r2, #0x1f
	ands	r1, r2
	orrs	r1, r3
	mov	r2, r8
	strb	r1, [r2]
	lsrs	r0, r0, #3
	ands	r0, r6
	adds	r3, r7, #0
	adds	r3, #0x40
	ldrb	r1, [r3]
	movs	r2, #2
	rsbs	r2, r2, #0
	ands	r2, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #6
	ands	r1, r2
	subs	r6, #8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	subs	r6, #0x12
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldrh	r1, [r4]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	ands	r0, r1
	ldrh	r1, [r3]
	ldr	r2, [pc, #0x14c]
	ands	r2, r1
	orrs	r2, r0
	strh	r2, [r3]
	mov	r0, sl
	adds	r0, #0x41
	ldrb	r3, [r0]
	adds	r4, r7, #0
	adds	r4, #0x41
	movs	r1, #6
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	ands	r0, r6
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldr	r2, [r3, #0x40]
	movs	r0, #0xf0
	lsls	r0, r0, #9
	ands	r2, r0
	ldr	r0, [r7, #0x40]
	ldr	r1, [pc, #0x120]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x40]
	mov	r0, sl
	adds	r0, #0x42
	ldrb	r1, [r0]
	adds	r3, r7, #0
	adds	r3, #0x42
	movs	r0, #6
	ands	r0, r1
	ldrb	r2, [r3]
	movs	r4, #7
	rsbs	r4, r4, #0
	ands	r4, r2
	orrs	r4, r0
	movs	r0, #0x18
	ands	r0, r1
	ands	r4, r6
	orrs	r4, r0
	movs	r0, #0x20
	ands	r0, r1
	subs	r6, #8
	ands	r4, r6
	orrs	r4, r0
	lsrs	r1, r1, #6
	lsls	r1, r1, #6
	movs	r0, #0x3f
	mov	r8, r0
	ands	r4, r0
	orrs	r4, r1
	strb	r4, [r3]
	mov	r0, sl
	adds	r0, #0x43
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x43
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0x10
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x44
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x45
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x46
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	b	.L080D4A9C
	.word	0xFE7F0000
	.word	0xFC7FFFFF
	.word	0x3FFFFFFF
	.word	0x1FFFFFFC
	.byte	0xFE
	.byte	0xFF
.L080D4A9C:
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x47
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x48
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x49
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4a
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4b
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	movs	r6, #0x31
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, r8
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4c
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4d
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	movs	r6, #9
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #0xc
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r6, #0x18
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldr	r2, [r3, #0x4c]
	movs	r4, #3
	mov	r8, r4
	movs	r0, #0xc0
	lsls	r0, r0, #9
	ands	r2, r0
	ldr	r0, [r7, #0x4c]
	ldr	r1, [pc, #0x3e8]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x4c]
	movs	r6, #0x4e
	add	r6, sl
	mov	sb, r6
	ldrb	r3, [r6]
	adds	r4, r7, #0
	adds	r4, #0x4e
	movs	r1, #2
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r3
	movs	r2, #0xd
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r6, #0x11
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x54
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sb
	ldrh	r0, [r3]
	movs	r1, #0xc0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x39c]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x4f
	ldrb	r3, [r0]
	movs	r4, #0x4f
	adds	r4, r4, r7
	mov	ip, r4
	movs	r1, #0xe
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #0xf
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r3
	subs	r6, #0x20
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	movs	r2, #0x41
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x50
	ldrb	r2, [r4]
	mov	r6, r8
	ands	r2, r6
	lsls	r2, r2, #1
	orrs	r2, r3
	adds	r1, r2, #0
	movs	r3, #1
	ands	r1, r3
	lsls	r1, r1, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r1
	mov	r1, ip
	strb	r0, [r1]
	lsrs	r2, r2, #1
	adds	r3, r7, #0
	adds	r3, #0x50
	mov	r6, r8
	ands	r2, r6
	ldrb	r1, [r3]
	adds	r0, r5, #0
	ands	r0, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #0xc
	ands	r1, r2
	movs	r4, #0xd
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	movs	r6, #0x11
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r4, #0x54
	ands	r0, r4
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x51
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x51
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	subs	r6, #0x98
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x1c
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	mov	ip, r6
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x52
	str	r0, [sp, #8]
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r2, [r4]
	subs	r6, #0x41
	mov	r8, r6
	mov	r0, r8
	ands	r0, r2
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r3
	movs	r2, #7
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r3
	subs	r6, #7
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r3
	subs	r2, #0x2a
	ands	r1, r2
	orrs	r1, r0
	strb	r1, [r4]
	ldr	r3, [sp, #8]
	ldrh	r0, [r3]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x278]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x53
	ldrb	r2, [r0]
	adds	r4, #1
	movs	r1, #6
	ands	r1, r2
	ldrb	r3, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r6, #0x28
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r1, ip
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x54
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	adds	r6, #0x28
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r3, #0xc
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r6, #0x58
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x55
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	adds	r6, #0x48
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x1c
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x56
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	mov	r0, r8
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #6
	ands	r0, r2
	movs	r3, #7
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	movs	r6, #9
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r2
	subs	r3, #0x2a
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	mov	r6, ip
	ands	r1, r6
	orrs	r1, r2
	strb	r1, [r4]
	mov	r0, sl
	adds	r0, #0x57
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1e
	movs	r1, #0x57
	adds	r1, r1, r7
	mov	ip, r1
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r1]
	adds	r1, r5, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0xc
	ands	r0, r3
	movs	r2, #0xd
	rsbs	r2, r2, #0
	ands	r1, r2
	orrs	r1, r0
	movs	r0, #0x30
	ands	r0, r3
	movs	r4, #0x31
	rsbs	r4, r4, #0
	ands	r1, r4
	orrs	r1, r0
	movs	r0, #0x40
	ands	r0, r3
	movs	r6, #0x41
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x58
	ldrb	r0, [r4]
	movs	r2, #1
	ands	r0, r2
	lsls	r0, r0, #1
	orrs	r0, r3
	adds	r2, r0, #0
	movs	r3, #1
	ands	r2, r3
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r1, r6
	orrs	r1, r2
	mov	r2, ip
	strb	r1, [r2]
	lsrs	r0, r0, #1
	ands	r0, r3
	adds	r3, r7, #0
	adds	r3, #0x58
	ldrb	r2, [r3]
	mov	r1, r8
	ands	r1, r2
	orrs	r0, r1
	ldrb	r2, [r4]
	movs	r1, #2
	ands	r1, r2
	movs	r4, #3
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	subs	r6, #0x8c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r4, #0xe
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r2
	subs	r6, #0x54
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x59
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x59
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	adds	r6, #0x48
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	subs	r2, #0x5c
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, sl
	ldr	r2, [r3, #0x58]
	movs	r0, #0xe0
	lsls	r0, r0, #0xa
	ands	r2, r0
	ldr	r0, [r7, #0x58]
	ldr	r1, [pc, #0x88]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x58]
	movs	r4, #0x5a
	add	r4, sl
	mov	ip, r4
	ldrb	r3, [r4]
	adds	r4, r7, #0
	adds	r4, #0x5a
	movs	r1, #4
	ands	r1, r3
	ldrb	r2, [r4]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	adds	r6, #0x10
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r6, #0x18
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	mov	r3, ip
	ldrh	r1, [r3]
	movs	r0, #0xc0
	lsls	r0, r0, #1
	ands	r0, r1
	ldrh	r1, [r4]
	ldr	r6, [pc, #0x28]
	ands	r6, r1
	orrs	r6, r0
	strh	r6, [r4]
	mov	r0, sl
	adds	r0, #0x5b
	ldrb	r3, [r0]
	movs	r1, #0x5b
	adds	r1, r1, r7
	mov	sb, r1
	movs	r1, #6
	ands	r1, r3
	mov	r4, sb
	ldrb	r2, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r2
	b	.L080D503C
	.word	0x7FFF0000
	.word	0xFE7FFFFE
	.word	0xFE3FFFFF
	.word	0x7FFFFFFF
	.byte	0xFC
	.byte	0xFF
.L080D503C:
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r3
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x60
	ands	r1, r3
	movs	r2, #0x61
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x5c
	ldrb	r2, [r4]
	movs	r6, #1
	ands	r2, r6
	lsls	r2, r2, #1
	orrs	r2, r3
	adds	r1, r2, #0
	ands	r1, r6
	lsls	r1, r1, #7
	movs	r3, #0x7f
	ands	r0, r3
	orrs	r0, r1
	mov	r6, sb
	strb	r0, [r6]
	lsrs	r2, r2, #1
	adds	r3, r7, #0
	adds	r3, #0x5c
	movs	r0, #1
	ands	r2, r0
	ldrb	r1, [r3]
	mov	r0, r8
	ands	r0, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #6
	ands	r1, r2
	movs	r4, #7
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x18
	ands	r1, r2
	movs	r6, #0x19
	rsbs	r6, r6, #0
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #5
	lsls	r2, r2, #5
	movs	r1, #0x1f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x5d
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x5d
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	adds	r6, #8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x14
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x5e
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	mov	r1, r8
	ands	r1, r3
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r2
	movs	r3, #3
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	adds	r6, #0x3c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	subs	r3, #6
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r6, #0xc
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	subs	r3, #0x18
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x5f
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r3, r7, #0
	adds	r3, #0x5f
	ldrb	r1, [r3]
	mov	r4, r8
	ands	r4, r1
	orrs	r0, r4
	movs	r1, #2
	ands	r1, r2
	adds	r6, #0x3e
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r4, #5
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	subs	r6, #6
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	subs	r4, #0x2c
	mov	ip, r4
	ands	r0, r4
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x60
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	adds	r4, r7, #0
	adds	r4, #0x60
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r3, #0xd
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x61
	ldrb	r1, [r0]
	lsls	r0, r1, #0x1e
	adds	r3, r7, #0
	adds	r3, #0x61
	lsrs	r0, r0, #0x1e
	ldrb	r2, [r3]
	ands	r5, r2
	orrs	r5, r0
	movs	r0, #0xc
	ands	r0, r1
	movs	r2, #0xd
	rsbs	r2, r2, #0
	ands	r5, r2
	orrs	r5, r0
	movs	r0, #0x30
	ands	r0, r1
	ands	r5, r6
	orrs	r5, r0
	lsrs	r1, r1, #6
	lsls	r1, r1, #6
	movs	r4, #0x3f
	ands	r5, r4
	orrs	r5, r1
	strb	r5, [r3]
	mov	r0, sl
	adds	r0, #0x62
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r5, #0x62
	adds	r5, r5, r7
	mov	r8, r5
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r5]
	subs	r4, #0x43
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	movs	r5, #0xd
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	mov	r1, r8
	strb	r0, [r1]
	mov	r0, sl
	adds	r0, #0x63
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x63
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	mov	r0, sl
	adds	r0, #0x64
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x64
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	mov	r1, r8
	strb	r0, [r1]
	mov	r0, sl
	adds	r0, #0x65
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x65
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	mov	r0, sl
	adds	r0, #0x66
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x66
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r6, #0x3f
	ands	r0, r6
	orrs	r0, r2
	mov	r1, r8
	strb	r0, [r1]
	mov	r0, sl
	adds	r0, #0x67
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1e
	movs	r3, #0x67
	adds	r3, r3, r7
	mov	r8, r3
	lsrs	r1, r1, #0x1e
	ldrb	r3, [r3]
	adds	r0, r4, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0xc
	ands	r1, r2
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x30
	ands	r1, r2
	mov	r6, ip
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #6
	lsls	r2, r2, #6
	movs	r1, #0x3f
	ands	r0, r1
	orrs	r0, r2
	mov	r2, r8
	strb	r0, [r2]
	movs	r3, #0x68
	add	r3, sl
	mov	r8, r3
	ldrb	r2, [r3]
	lsls	r0, r2, #0x1e
	adds	r3, r7, #0
	adds	r3, #0x68
	lsrs	r0, r0, #0x1e
	ldrb	r1, [r3]
	ands	r4, r1
	orrs	r4, r0
	movs	r0, #0xc
	ands	r0, r2
	ands	r4, r5
	orrs	r4, r0
	movs	r0, #0x30
	ands	r0, r2
	ands	r4, r6
	orrs	r4, r0
	strb	r4, [r3]
	mov	r4, r8
	ldrh	r0, [r4]
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r4, [pc, #0x3e8]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r5, sl
	ldr	r1, [r5, #0x68]
	movs	r0, #0xff
	lsls	r0, r0, #0xe
	ands	r1, r0
	ldr	r0, [r7, #0x68]
	ldr	r6, [pc, #0x3d4]
	ands	r0, r6
	orrs	r0, r1
	str	r0, [r7, #0x68]
	mov	r0, sl
	adds	r0, #0x6a
	ldrh	r0, [r0]
	adds	r3, #2
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x6b
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	movs	r1, #0x6c
	add	r1, sl
	mov	r8, r1
	ldrb	r1, [r1]
	movs	r2, #0x3f
	ands	r1, r2
	lsls	r1, r1, #2
	orrs	r1, r0
	adds	r2, r1, #0
	movs	r3, #3
	ands	r2, r3
	adds	r5, r7, #0
	adds	r5, #0x6b
	lsls	r2, r2, #6
	ldrb	r3, [r5]
	movs	r0, #0x3f
	ands	r0, r3
	orrs	r0, r2
	strb	r0, [r5]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x6c
	movs	r5, #0x3f
	ands	r1, r5
	ldrb	r2, [r3]
	subs	r5, #0x7f
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r6, r8
	ldrh	r0, [r6]
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	ldr	r1, [r0, #0x6c]
	movs	r0, #0xff
	lsls	r0, r0, #0xe
	ands	r1, r0
	ldr	r0, [r7, #0x6c]
	ldr	r2, [pc, #0x350]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [r7, #0x6c]
	mov	r0, sl
	adds	r0, #0x6e
	ldrh	r0, [r0]
	adds	r3, #2
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x6f
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	movs	r3, #0x70
	add	r3, sl
	mov	r8, r3
	ldrb	r1, [r3]
	movs	r6, #0x3f
	ands	r1, r6
	lsls	r1, r1, #2
	orrs	r1, r0
	adds	r2, r1, #0
	movs	r0, #3
	ands	r2, r0
	movs	r3, #0x6f
	adds	r3, r3, r7
	mov	ip, r3
	lsls	r2, r2, #6
	ldrb	r3, [r3]
	movs	r0, #0x3f
	ands	r0, r3
	orrs	r0, r2
	mov	r6, ip
	strb	r0, [r6]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x70
	movs	r0, #0x3f
	ands	r1, r0
	ldrb	r2, [r3]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r1, r8
	ldrh	r0, [r1]
	movs	r1, #0xff
	lsls	r1, r1, #6
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r2, sl
	ldr	r1, [r2, #0x70]
	movs	r0, #0xff
	lsls	r0, r0, #0xe
	ands	r1, r0
	ldr	r0, [r7, #0x70]
	ldr	r3, [pc, #0x2cc]
	ands	r0, r3
	orrs	r0, r1
	str	r0, [r7, #0x70]
	mov	r0, sl
	adds	r0, #0x72
	ldrh	r1, [r0]
	adds	r2, r7, #0
	adds	r2, #0x72
	movs	r0, #0xff
	lsls	r0, r0, #6
	ands	r0, r1
	ldrh	r1, [r2]
	ands	r4, r1
	orrs	r4, r0
	strh	r4, [r2]
	mov	r0, sl
	adds	r0, #0x73
	ldrb	r0, [r0]
	lsrs	r0, r0, #6
	mov	r4, sl
	adds	r4, #0x74
	ldrb	r1, [r4]
	movs	r6, #0x3f
	ands	r1, r6
	lsls	r1, r1, #2
	orrs	r1, r0
	adds	r2, r1, #0
	movs	r0, #3
	ands	r2, r0
	movs	r3, #0x73
	adds	r3, r3, r7
	mov	r8, r3
	lsls	r2, r2, #6
	ldrb	r3, [r3]
	movs	r0, #0x3f
	ands	r0, r3
	orrs	r0, r2
	mov	r6, r8
	strb	r0, [r6]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x74
	movs	r0, #0x3f
	ands	r1, r0
	ldrb	r0, [r3]
	ands	r5, r0
	orrs	r5, r1
	strb	r5, [r3]
	ldrh	r0, [r4]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r0, [pc, #0x264]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x75
	ldrb	r2, [r0]
	adds	r4, r7, #0
	adds	r4, #0x75
	movs	r1, #6
	ands	r1, r2
	ldrb	r3, [r4]
	movs	r0, #7
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	movs	r3, #9
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	movs	r5, #0x11
	rsbs	r5, r5, #0
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	movs	r6, #0x21
	rsbs	r6, r6, #0
	mov	r8, r6
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r3, #0x38
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r5, #0x7f
	ands	r0, r5
	orrs	r0, r2
	strb	r0, [r4]
	mov	r6, sl
	adds	r6, #0x76
	str	r6, [sp, #0x10]
	ldrb	r2, [r6]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	subs	r5, #0x81
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r2
	movs	r3, #3
	rsbs	r3, r3, #0
	mov	ip, r3
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r2
	movs	r6, #5
	rsbs	r6, r6, #0
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	subs	r3, #6
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x10
	ands	r0, r2
	subs	r6, #0xc
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #0x20
	ands	r0, r2
	mov	r3, r8
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #0x40
	ands	r0, r2
	subs	r6, #0x30
	ands	r1, r6
	orrs	r1, r0
	strb	r1, [r4]
	ldr	r1, [sp, #0x10]
	ldrh	r0, [r1]
	movs	r1, #0xf0
	lsls	r1, r1, #3
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x1a4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x77
	ldrb	r3, [r0]
	movs	r2, #0x77
	adds	r2, r2, r7
	mov	sb, r2
	movs	r1, #0x78
	ands	r1, r3
	ldrb	r2, [r2]
	movs	r0, #0x79
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	lsrs	r3, r3, #7
	mov	r4, sl
	adds	r4, #0x78
	ldrb	r2, [r4]
	movs	r1, #7
	lsls	r3, r3, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r3
	mov	r3, sb
	strb	r0, [r3]
	adds	r3, r7, #0
	adds	r3, #0x78
	ands	r2, r1
	ldrb	r1, [r3]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r1
	orrs	r0, r2
	ldrb	r2, [r4]
	movs	r1, #8
	ands	r1, r2
	movs	r4, #9
	rsbs	r4, r4, #0
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r6, #0x90
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	mov	r4, r8
	ands	r0, r4
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r3]
	mov	r0, sl
	adds	r0, #0x79
	ldrb	r2, [r0]
	lsls	r0, r2, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r4, r7, #0
	adds	r4, #0x79
	ldrb	r3, [r4]
	adds	r1, r5, #0
	ands	r1, r3
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r2
	mov	r3, ip
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	adds	r6, #0x3c
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	movs	r3, #9
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r6, #0xc
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	mov	r3, r8
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r6, #0x30
	ands	r0, r6
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4]
	mov	r4, sl
	adds	r4, #0x7a
	ldrb	r1, [r4]
	lsls	r1, r1, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r3, r7, #0
	adds	r3, #0x7a
	ldrb	r2, [r3]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r1, r0
	strb	r1, [r3]
	ldrh	r0, [r4]
	movs	r1, #0xff
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r3]
	ldr	r0, [pc, #0xa4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, sl
	adds	r0, #0x7b
	ldrb	r2, [r0]
	adds	r4, r7, #0
	adds	r4, #0x7b
	movs	r1, #2
	ands	r1, r2
	ldrb	r3, [r4]
	mov	r0, ip
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r2
	movs	r3, #5
	rsbs	r3, r3, #0
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r2
	adds	r6, #0x38
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r2
	subs	r3, #0xc
	ands	r0, r3
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r2
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r2
	subs	r3, #0x30
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r6, #0x7f
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r4]
	mov	r0, sl
	adds	r0, #0x7c
	ldrb	r2, [r0]
	lsls	r1, r2, #0x1f
	lsrs	r1, r1, #0x1f
	adds	r4, #1
	ldrb	r3, [r4]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r1, r0
	movs	r0, #2
	ands	r0, r2
	mov	r3, ip
	ands	r1, r3
	orrs	r1, r0
	movs	r0, #4
	ands	r0, r2
	subs	r6, #0x84
	ands	r1, r6
	orrs	r1, r0
	movs	r0, #8
	ands	r0, r2
	movs	r3, #9
	rsbs	r3, r3, #0
	ands	r1, r3
	orrs	r1, r0
	lsrs	r2, r2, #4
	lsls	r2, r2, #4
	b	.L080D5794
	.word	0xFFFFC03F
	.word	0xFFC03FFF
	.word	0xFFFFFE3F
	.word	0xFFFFF87F
	.word	0xFFFFFE01
.L080D5794:
	movs	r0, #0xf
	ands	r1, r0
	orrs	r1, r2
	strb	r1, [r4]
	mov	r0, sl
	adds	r0, #0x7d
	ldrb	r3, [r0]
	lsls	r0, r3, #0x1f
	lsrs	r0, r0, #0x1f
	adds	r4, #1
	ldrb	r1, [r4]
	ands	r5, r1
	orrs	r0, r5
	movs	r1, #0x1e
	ands	r1, r3
	movs	r2, #0x1f
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	mov	r5, r8
	ands	r0, r5
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r6, #0x3c
	ands	r0, r6
	orrs	r0, r1
	lsrs	r3, r3, #7
	lsls	r3, r3, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r3
	strb	r0, [r4]
	mov	r5, sl
	adds	r5, #0x7e
	ldrb	r3, [r5]
	lsls	r1, r3, #0x1e
	adds	r4, #1
	lsrs	r1, r1, #0x1e
	ldrb	r2, [r4]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #4
	ands	r1, r3
	movs	r2, #5
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	adds	r6, #0x38
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #0xc
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	mov	r6, r8
	ands	r0, r6
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x30
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	ldrh	r0, [r5]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x30]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	mov	r0, sl
	adds	r0, #0x7f
	ldrb	r1, [r0]
	lsrs	r1, r1, #2
	adds	r3, r7, #0
	adds	r3, #0x7f
	lsls	r1, r1, #2
	ldrb	r2, [r3]
	movs	r0, #3
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC7F
	.size func_080D3C8C, .-func_080D3C8C

@ ------------------------------------------------------------
@ func_080D5868  @ ROM 0x0D5868  (1046 bytes, 511 ins)  [Stan: func_080D60B0 @ 080D60B0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D5868
	.type func_080D5868, %function
func_080D5868:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldrb	r1, [r5]
	lsls	r1, r1, #0x1a
	lsrs	r1, r1, #0x1a
	ldrb	r2, [r4]
	movs	r0, #0x40
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	ldrh	r0, [r5]
	movs	r1, #0xfe
	lsls	r1, r1, #5
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0x3d8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	ldr	r2, [r5]
	movs	r0, #0xff
	lsls	r0, r0, #0xd
	ands	r2, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0x3c8]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r4]
	ldrb	r0, [r5, #2]
	movs	r1, #0x20
	ands	r1, r0
	ldrb	r2, [r4, #2]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #2]
	ldrh	r0, [r5, #2]
	movs	r1, #0xe0
	lsls	r1, r1, #1
	ands	r1, r0
	ldrh	r2, [r4, #2]
	ldr	r0, [pc, #0x3a8]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4, #2]
	ldrb	r3, [r5, #3]
	movs	r1, #2
	ands	r1, r3
	ldrb	r2, [r4, #3]
	movs	r0, #3
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x1c
	ands	r1, r3
	movs	r2, #0x1d
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #3]
	adds	r1, r4, #4
	adds	r0, r5, #4
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r4, #0
	adds	r0, #0x18
	adds	r1, r5, #0
	adds	r1, #0x18
	bl	func_080D32E0
	adds	r1, r4, #0
	adds	r1, #0x28
	adds	r0, r5, #0
	adds	r0, #0x28
	ldrb	r0, [r0]
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x29
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x2a
	ldrb	r1, [r0]
	lsls	r1, r1, #0x1f
	adds	r3, r4, #0
	adds	r3, #0x2a
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r3]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r0, [r5, #0x2c]
	str	r0, [r4, #0x2c]
	adds	r1, r4, #0
	adds	r1, #0x30
	adds	r0, r5, #0
	adds	r0, #0x30
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x38
	adds	r0, r5, #0
	adds	r0, #0x38
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0x40
	adds	r0, r5, #0
	adds	r0, #0x40
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0x48
	adds	r0, r5, #0
	adds	r0, #0x48
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x50
	adds	r0, r5, #0
	adds	r0, #0x50
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0x58
	adds	r0, r5, #0
	adds	r0, #0x58
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0x60
	adds	r0, r5, #0
	adds	r0, #0x60
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x68
	adds	r0, r5, #0
	adds	r0, #0x68
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0x70
	adds	r0, r5, #0
	adds	r0, #0x70
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0x84
	adds	r0, r5, #0
	adds	r0, #0x84
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	adds	r1, r4, #0
	adds	r1, #0x98
	adds	r0, r5, #0
	adds	r0, #0x98
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	adds	r1, r4, #0
	adds	r1, #0xb0
	adds	r0, r5, #0
	adds	r0, #0xb0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	adds	r1, r4, #0
	adds	r1, #0xc4
	adds	r0, r5, #0
	adds	r0, #0xc4
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r1, r4, #0
	adds	r1, #0xd8
	adds	r0, r5, #0
	adds	r0, #0xd8
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	adds	r1, r4, #0
	adds	r1, #0xf0
	adds	r0, r5, #0
	adds	r0, #0xf0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0x8c
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0x96
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0xa0
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r1, #0xaa
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xb6
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0xc0
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0xca
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0xd4
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0xde
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0xe8
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r1, #0xf2
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xfe
	lsls	r0, r0, #1
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r1, #0x84
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0x8a
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r0, #0x8f
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0x94
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r1, #0x99
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0x9f
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r1, #0xa4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r0, #0xaf
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r0, #0xb4
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r6}
	stm	r1!, {r2, r6}
	movs	r1, #0xb9
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xbf
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r3, r6}
	stm	r1!, {r3, r6}
	movs	r1, #0xc4
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r0, #0xca
	lsls	r0, r0, #2
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	movs	r1, #0xcf
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xd8
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xe1
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xea
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xf3
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0xfc
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [pc, #0x44]
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	movs	r1, #0x87
	lsls	r1, r1, #3
	adds	r0, r4, r1
	adds	r1, r5, r1
	movs	r2, #0x38
	bl	func_080D314C
	movs	r0, #0x8e
	lsls	r0, r0, #3
	adds	r1, r4, r0
	adds	r0, r5, r0
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [pc, #0x1c]
	adds	r5, r5, r0
	ldrb	r1, [r5]
	adds	r0, r4, r0
	strb	r1, [r0]
	adds	r0, r4, #0
	b	.L080D5C78
	.word	0xFFFFE03F
	.word	0xFFE01FFF
	.word	0xFFFFFE3F
	.word	0x00000414
	.word	0x00000474
.L080D5C78:
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D5868, .-func_080D5868

@ ------------------------------------------------------------
@ func_080D5C80  @ ROM 0x0D5C80  (164 bytes, 76 ins)  [Stan: func_080D64C8 @ 080D64C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D5C80
	.type func_080D5C80, %function
func_080D5C80:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	func_080D32E0
	ldrh	r1, [r5, #0x10]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrh	r2, [r4, #0x10]
	ldr	r0, [pc, #0x90]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4, #0x10]
	ldrb	r3, [r5, #0x11]
	movs	r1, #4
	ands	r1, r3
	ldrb	r2, [r4, #0x11]
	movs	r0, #5
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #8
	ands	r1, r3
	movs	r2, #9
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	subs	r2, #8
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #0x11]
	adds	r3, r4, #0
	adds	r3, #0x14
	movs	r1, #0xa
	adds	r2, r5, #0
	adds	r2, #0x14
	movs	r6, #1
	rsbs	r6, r6, #0
.L080D5CD0:
	ldm	r2!, {r0}
	stm	r3!, {r0}
	subs	r1, #1
	cmp	r1, r6
	bne	.L080D5CD0
	adds	r0, r4, #0
	adds	r0, #0x40
	adds	r1, r5, #0
	adds	r1, #0x40
	movs	r2, #0xd0
	lsls	r2, r2, #1
	bl	func_080D314C
	movs	r1, #0xf0
	lsls	r1, r1, #1
	adds	r0, r4, r1
	adds	r1, r5, r1
	movs	r2, #0x87
	lsls	r2, r2, #2
	bl	func_080D314C
	movs	r1, #0xff
	lsls	r1, r1, #2
	adds	r0, r4, r1
	adds	r1, r5, r1
	bl	func_080D5E5C
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	adds	r1, r5, r1
	bl	func_080D5D34
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	adds	r1, r5, r1
	ldr	r2, [pc, #0x18]
	bl	func_080D314C
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0x000005DC
	.word	0x000009C8
	.word	0x000010CC
	.size func_080D5C80, .-func_080D5C80

@ ------------------------------------------------------------
@ func_080D5D34  @ ROM 0x0D5D34  (262 bytes, 128 ins)  [Stan: func_080D657C @ 080D657C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D5D34
	.type func_080D5D34, %function
func_080D5D34:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldrb	r1, [r4]
	lsls	r1, r1, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r6]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6]
	ldrh	r0, [r4]
	ldr	r1, [pc, #0xe8]
	ands	r1, r0
	ldrh	r2, [r6]
	ldr	r0, [pc, #0xe4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r6]
	ldrb	r3, [r4, #1]
	movs	r1, #8
	ands	r1, r3
	ldrb	r2, [r6, #1]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6, #1]
	ldr	r2, [r4]
	ldr	r0, [pc, #0xc0]
	ands	r2, r0
	ldr	r0, [r6]
	ldr	r1, [pc, #0xc0]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r6]
	ldrb	r2, [r4, #3]
	movs	r1, #0x60
	ands	r1, r2
	ldrb	r3, [r6, #3]
	movs	r0, #0x61
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #7
	lsls	r2, r2, #7
	movs	r1, #0x7f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r6, #3]
	ldrb	r1, [r4, #4]
	lsls	r1, r1, #0x1c
	lsrs	r1, r1, #0x1c
	ldrb	r2, [r6, #4]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6, #4]
	ldrh	r0, [r4, #4]
	ldr	r1, [pc, #0x8c]
	ands	r1, r0
	ldrh	r2, [r6, #4]
	ldr	r0, [pc, #0x88]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r6, #4]
	ldr	r2, [r4, #4]
	ldr	r0, [pc, #0x84]
	ands	r2, r0
	ldr	r0, [r6, #4]
	ldr	r1, [pc, #0x80]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r6, #4]
	adds	r2, r6, #7
	movs	r3, #1
	adds	r1, r4, #7
	movs	r5, #1
	rsbs	r5, r5, #0
.L080D5DE6:
	ldrb	r0, [r1]
	strb	r0, [r2]
	adds	r2, #1
	adds	r1, #1
	subs	r3, #1
	cmp	r3, r5
	bne	.L080D5DE6
	adds	r0, r6, #0
	adds	r0, #0xc
	adds	r1, r4, #0
	adds	r1, #0xc
	bl	func_080D32E0
	adds	r0, r6, #0
	adds	r0, #0x1c
	adds	r1, r4, #0
	adds	r1, #0x1c
	bl	func_080D32E0
	adds	r5, r6, #0
	adds	r5, #0x2c
	movs	r7, #0xf
	adds	r4, #0x2c
	movs	r0, #1
	rsbs	r0, r0, #0
	mov	r8, r0
.L080D5E1A:
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #0x3c
	bl	func_080D314C
	adds	r5, #0x3c
	adds	r4, #0x3c
	subs	r7, #1
	cmp	r7, r8
	bne	.L080D5E1A
	adds	r0, r6, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000007FE
	.word	0xFFFFF801
	.word	0x1FFFE000
	.word	0xE0001FFF
	.word	0x00003FF0
	.word	0xFFFFC00F
	.word	0x00FFC000
	.word	0xFF003FFF
	.size func_080D5D34, .-func_080D5D34

@ ------------------------------------------------------------
@ func_080D5E5C  @ ROM 0x0D5E5C  (280 bytes, 139 ins)  [Stan: func_080D66A4 @ 080D66A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D5E5C
	.type func_080D5E5C, %function
func_080D5E5C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r4, r0, #0
	adds	r6, r1, #0
	ldrb	r1, [r6]
	lsls	r1, r1, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4]
	ldrh	r0, [r6]
	ldr	r1, [pc, #0xf4]
	ands	r1, r0
	ldrh	r2, [r4]
	ldr	r0, [pc, #0xf4]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4]
	ldrb	r0, [r6, #1]
	movs	r1, #8
	ands	r1, r0
	ldrb	r2, [r4, #1]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #1]
	ldr	r2, [r6]
	movs	r0, #0xff
	lsls	r0, r0, #0xc
	ands	r2, r0
	ldr	r0, [r4]
	ldr	r1, [pc, #0xd4]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r4]
	ldrb	r2, [r6, #2]
	movs	r1, #0x10
	ands	r1, r2
	ldrb	r3, [r4, #2]
	movs	r0, #0x11
	rsbs	r0, r0, #0
	ands	r0, r3
	orrs	r0, r1
	lsrs	r2, r2, #5
	lsls	r2, r2, #5
	movs	r1, #0x1f
	ands	r0, r1
	orrs	r0, r2
	strb	r0, [r4, #2]
	ldrb	r2, [r6, #3]
	ldrb	r0, [r6, #4]
	movs	r3, #3
	ands	r0, r3
	lsrs	r1, r2, #8
	strb	r2, [r4, #3]
	orrs	r1, r0
	ands	r1, r3
	ldrb	r2, [r4, #4]
	movs	r0, #4
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #8
	adds	r1, r6, #0
	adds	r1, #8
	bl	func_080D32E0
	movs	r0, #0x18
	adds	r0, r0, r4
	mov	ip, r0
	movs	r1, #7
	mov	r8, r1
	adds	r2, r6, #0
	adds	r2, #0x18
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	sb, r3
.L080D5F06:
	mov	r1, ip
	adds	r0, r2, #0
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	ldm	r0!, {r3, r5, r7}
	stm	r1!, {r3, r5, r7}
	movs	r5, #0x30
	add	ip, r5
	adds	r2, #0x30
	movs	r7, #1
	rsbs	r7, r7, #0
	add	r8, r7
	cmp	r8, sb
	bne	.L080D5F06
	movs	r0, #0xcc
	lsls	r0, r0, #1
	adds	r3, r4, r0
	movs	r1, #7
	mov	r8, r1
	adds	r2, r6, r0
	adds	r5, r7, #0
	mov	sb, r5
.L080D5F3A:
	adds	r1, r3, #0
	adds	r0, r2, #0
	ldm	r0!, {r5, r7}
	stm	r1!, {r5, r7}
	adds	r3, #8
	adds	r2, #8
	movs	r7, #1
	rsbs	r7, r7, #0
	add	r8, r7
	cmp	r8, sb
	bne	.L080D5F3A
	movs	r0, #0xec
	lsls	r0, r0, #1
	adds	r2, r4, r0
	movs	r3, #1
	adds	r1, r6, r0
	adds	r5, r7, #0
.L080D5F5C:
	ldm	r1!, {r0}
	stm	r2!, {r0}
	subs	r3, #1
	cmp	r3, r5
	bne	.L080D5F5C
	adds	r0, r4, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000007FE
	.word	0xFFFFF801
	.word	0xFFF00FFF
	.size func_080D5E5C, .-func_080D5E5C

@ ------------------------------------------------------------
@ func_080D5F80  @ ROM 0x0D5F80  (124 bytes, 61 ins)  [Stan: func_080D67C8 @ 080D67C8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D5F80
	.type func_080D5F80, %function
func_080D5F80:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	func_080D6004
	ldrb	r0, [r5, #0x1c]
	strb	r0, [r4, #0x1c]
	ldrb	r3, [r5, #0x1d]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r4, #0x1d]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r4, #0x1d]
	ldr	r0, [r5, #0x20]
	str	r0, [r4, #0x20]
	ldr	r0, [r5, #0x24]
	ldr	r1, [r5, #0x28]
	str	r0, [r4, #0x24]
	str	r1, [r4, #0x28]
	ldrh	r1, [r5, #0x2c]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	ldrh	r2, [r4, #0x2c]
	ldr	r0, [pc, #0x38]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r4, #0x2c]
	adds	r0, r5, #0
	adds	r0, #0x2d
	ldrb	r0, [r0]
	adds	r3, r4, #0
	adds	r3, #0x2d
	movs	r1, #0x1c
	ands	r1, r0
	ldrb	r2, [r3]
	movs	r0, #0x1d
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldr	r2, [r5, #0x2c]
	movs	r0, #0xff
	lsls	r0, r0, #0xd
	ands	r2, r0
	ldr	r0, [r4, #0x2c]
	ldr	r1, [pc, #0x10]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r4, #0x2c]
	adds	r0, r4, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.word	0x1C04B530
	.word	0x1C211C0D
	.word	0xC80C1C28
	.word	0x1C20C10C
	.word	0x1C293008
	.word	0xF7FD3108
	.word	0x8B29F961
	.word	0x0D890589
	.word	0x48128B22
	.word	0x43084010
	.word	0x7E6B8320
	.word	0x40192104
	.word	0x20057E62
	.word	0x40104240
	.word	0x21084308
	.word	0x22094019
	.word	0x40104252
	.word	0x21104308
	.word	0x3A084019
	.word	0x43084010
	.word	0x69AA7660
	.word	0x034020FF
	.word	0x69A04002
	.word	0x40084904
	.word	0x61A04310
	.word	0xBC301C20
	.word	0x4708BC02
	.word	0xFFFFFC00
	.word	0xFFE01FFF
	.size func_080D5F80, .-func_080D5F80

@ ------------------------------------------------------------
@ func_080D6078  @ ROM 0x0D6078  (424 bytes, 208 ins)  [Stan: func_080D68C0 @ 080D68C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6078
	.type func_080D6078, %function
func_080D6078:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	bl	func_080D32E0
	adds	r0, r7, #0
	adds	r0, #0x10
	mov	r1, r8
	adds	r1, #0x10
	bl	func_080D32E0
	adds	r1, r7, #0
	adds	r1, #0x20
	mov	r0, r8
	adds	r0, #0x20
	ldrb	r0, [r0]
	strb	r0, [r1]
	adds	r1, #4
	mov	r0, r8
	adds	r0, #0x24
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r3, r7, #0
	adds	r3, #0x2c
	movs	r1, #5
	mov	r2, r8
	adds	r2, #0x2c
	movs	r4, #1
	rsbs	r4, r4, #0
.L080D60B6:
	ldm	r2!, {r0}
	stm	r3!, {r0}
	subs	r1, #1
	cmp	r1, r4
	bne	.L080D60B6
	mov	r4, r8
	adds	r4, #0x44
	ldrb	r3, [r4]
	lsls	r1, r3, #0x1c
	adds	r5, r7, #0
	adds	r5, #0x44
	lsrs	r1, r1, #0x1c
	ldrb	r2, [r5]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x10
	ands	r1, r3
	movs	r2, #0x11
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x20
	ands	r1, r3
	subs	r2, #0x10
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x40
	ands	r1, r3
	subs	r2, #0x20
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5]
	ldrh	r0, [r4]
	movs	r1, #0xff
	lsls	r1, r1, #7
	ands	r1, r0
	ldrh	r2, [r5]
	ldr	r4, [pc, #0x118]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5]
	mov	r0, r8
	ldr	r2, [r0, #0x44]
	movs	r0, #0xff
	lsls	r0, r0, #0xf
	ands	r2, r0
	ldr	r0, [r7, #0x44]
	ldr	r1, [pc, #0x108]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x44]
	mov	r0, r8
	adds	r0, #0x46
	ldrh	r0, [r0]
	adds	r3, r7, #0
	adds	r3, #0x46
	movs	r1, #0xff
	lsls	r1, r1, #7
	ands	r1, r0
	ldrh	r2, [r3]
	adds	r0, r4, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r3]
	mov	r0, r8
	adds	r0, #0x47
	ldrb	r1, [r0]
	lsrs	r1, r1, #7
	mov	r2, r8
	ldr	r3, [r2, #0x48]
	ldr	r5, [pc, #0xdc]
	adds	r6, r7, #0
	adds	r6, #0x47
	lsls	r1, r1, #7
	ldrb	r2, [r6]
	movs	r0, #0x7f
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6]
	ands	r3, r5
	ldr	r0, [r7, #0x48]
	movs	r1, #0xe0
	lsls	r1, r1, #0x18
	ands	r0, r1
	orrs	r0, r3
	str	r0, [r7, #0x48]
	mov	r0, r8
	adds	r0, #0x4b
	ldrb	r1, [r0]
	lsrs	r1, r1, #5
	adds	r3, r7, #0
	adds	r3, #0x4b
	lsls	r1, r1, #5
	ldrb	r2, [r3]
	movs	r5, #0x1f
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	mov	r6, r8
	adds	r6, #0x4c
	ldrb	r1, [r6]
	lsls	r1, r1, #0x19
	adds	r3, #1
	lsrs	r1, r1, #0x19
	ldrb	r2, [r3]
	movs	r0, #0x80
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	ldrh	r1, [r6]
	movs	r0, #0xff
	lsls	r0, r0, #7
	ands	r0, r1
	ldrh	r1, [r3]
	ands	r4, r1
	orrs	r4, r0
	strh	r4, [r3]
	mov	r3, r8
	ldr	r2, [r3, #0x4c]
	lsrs	r2, r2, #0xf
	mov	r0, r8
	adds	r0, #0x50
	ldrh	r4, [r0]
	ldr	r6, [pc, #0x74]
	ands	r4, r6
	lsrs	r3, r2, #0x11
	lsls	r2, r2, #0xf
	ldr	r0, [r7, #0x4c]
	ldr	r1, [pc, #0x6c]
	ands	r0, r1
	orrs	r0, r2
	str	r0, [r7, #0x4c]
	orrs	r3, r4
	adds	r2, r7, #0
	adds	r2, #0x50
	ands	r3, r6
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x60]
	ands	r0, r1
	orrs	r0, r3
	strh	r0, [r2]
	mov	r0, r8
	adds	r0, #0x51
	ldrb	r0, [r0]
	lsrs	r0, r0, #5
	adds	r2, #1
	lsls	r0, r0, #5
	ldrb	r1, [r2]
	ands	r5, r1
	orrs	r5, r0
	strb	r5, [r2]
	adds	r1, r7, #0
	adds	r1, #0x54
	mov	r0, r8
	adds	r0, #0x54
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r7, #0
	adds	r0, #0x5c
	mov	r1, r8
	adds	r1, #0x5c
	movs	r2, #2
	bl	func_080D314C
	adds	r0, r7, #0
	adds	r0, #0x60
	mov	r1, r8
	adds	r1, #0x60
	bl	func_080D6238
	adds	r0, r7, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFFFF807F
	.word	0xFF807FFF
	.word	0x1FFFFFFF
	.word	0x00001FFF
	.word	0x00007FFF
	.word	0xFFFFE000
	.size func_080D6078, .-func_080D6078

@ ------------------------------------------------------------
@ func_080D6238  @ ROM 0x0D6238  (126 bytes, 62 ins)  [Stan: func_080D6A80 @ 080D6A80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6238
	.type func_080D6238, %function
func_080D6238:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r7, r0, #0
	adds	r4, r1, #0
	movs	r0, #0
	adds	r2, r7, #0
	stm	r2!, {r0}
	adds	r0, r4, #0
	ldm	r0!, {r5}
	lsls	r1, r5, #2
	adds	r1, r1, r0
	adds	r3, r0, #0
	cmp	r3, r1
	beq	.L080D6268
.L080D6258:
	cmp	r2, #0
	beq	.L080D6260
	ldr	r0, [r3]
	str	r0, [r2]
.L080D6260:
	adds	r3, #4
	adds	r2, #4
	cmp	r3, r1
	bne	.L080D6258
.L080D6268:
	str	r5, [r7]
	movs	r0, #0x24
	adds	r0, r0, r7
	mov	sb, r0
	movs	r0, #0
	str	r0, [r7, #0x24]
	ldr	r1, [r4, #0x24]
	mov	r8, r1
	adds	r1, r4, #0
	adds	r1, #0x28
	mov	r2, r8
	lsls	r0, r2, #1
	adds	r6, r0, r1
	adds	r4, r1, #0
	adds	r5, r7, #0
	adds	r5, #0x28
	cmp	r4, r6
	beq	.L080D62A2
.L080D628C:
	cmp	r5, #0
	beq	.L080D629A
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
.L080D629A:
	adds	r4, #2
	adds	r5, #2
	cmp	r4, r6
	bne	.L080D628C
.L080D62A2:
	mov	r0, r8
	mov	r1, sb
	str	r0, [r1]
	adds	r0, r7, #0
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6238, .-func_080D6238

@ ------------------------------------------------------------
@ func_080D62B8  @ ROM 0x0D62B8  (64 bytes, 31 ins)  [Stan: func_080D6B00 @ 080D6B00]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D62B8
	.type func_080D62B8, %function
func_080D62B8:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [r3, #0x24]
	lsls	r0, r0, #1
	adds	r0, r0, r3
	adds	r0, #0x28
	adds	r2, r3, #0
	adds	r2, #0x28
	cmp	r2, r0
	beq	.L080D62D2
.L080D62CC:
	adds	r2, #2
	cmp	r2, r0
	bne	.L080D62CC
.L080D62D2:
	ldr	r0, [r3]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r3, r0
	adds	r0, r3, #4
	cmp	r0, r2
	beq	.L080D62E6
.L080D62E0:
	adds	r0, #4
	cmp	r0, r2
	bne	.L080D62E0
.L080D62E6:
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D62F4
	adds	r0, r3, #0
	bl	func_08000608
.L080D62F4:
	pop	{r0}
	bx	r0
	.size func_080D62B8, .-func_080D62B8

@ ------------------------------------------------------------
@ func_080D62F8  @ ROM 0x0D62F8  (198 bytes, 99 ins)  [Stan: func_080D6B40 @ 080D6B40]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D62F8
	.type func_080D62F8, %function
func_080D62F8:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r6, r1, #0
	ldr	r0, [r6]
	str	r0, [r5]
	ldrb	r3, [r6, #4]
	lsls	r1, r3, #0x1f
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r5, #4]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #2
	ands	r1, r3
	movs	r2, #3
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r5, #4]
	movs	r0, #8
	adds	r0, r0, r5
	mov	ip, r0
	movs	r0, #0
	str	r0, [r5, #8]
	ldr	r7, [r6, #8]
	adds	r1, r6, #0
	adds	r1, #0xc
	lsls	r0, r7, #3
	adds	r4, r0, r1
	adds	r2, r1, #0
	adds	r3, r5, #0
	adds	r3, #0xc
	cmp	r2, r4
	beq	.L080D6352
.L080D633E:
	cmp	r3, #0
	beq	.L080D634A
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L080D634A:
	adds	r2, #8
	adds	r3, #8
	cmp	r2, r4
	bne	.L080D633E
.L080D6352:
	mov	r2, ip
	str	r7, [r2]
	movs	r0, #0xfc
	adds	r0, r0, r5
	mov	ip, r0
	adds	r1, r6, #0
	adds	r1, #0xfc
	movs	r0, #0
	mov	r2, ip
	str	r0, [r2]
	ldr	r7, [r1]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r1, r6, r0
	lsls	r0, r7, #3
	adds	r4, r0, r1
	adds	r2, r1, #0
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r3, r5, r0
	cmp	r2, r4
	beq	.L080D6392
.L080D637E:
	cmp	r3, #0
	beq	.L080D638A
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	str	r0, [r3]
	str	r1, [r3, #4]
.L080D638A:
	adds	r2, #8
	adds	r3, #8
	cmp	r2, r4
	bne	.L080D637E
.L080D6392:
	mov	r2, ip
	str	r7, [r2]
	movs	r0, #0x90
	lsls	r0, r0, #1
	adds	r2, r5, r0
	adds	r0, r6, r0
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r2]
	str	r1, [r2, #4]
	movs	r0, #0x94
	lsls	r0, r0, #1
	adds	r2, r5, r0
	adds	r0, r6, r0
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r2]
	str	r1, [r2, #4]
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D62F8, .-func_080D62F8

@ ------------------------------------------------------------
@ func_080D63C0  @ ROM 0x0D63C0  (80 bytes, 39 ins)  [Stan: func_080D6C08 @ 080D6C08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D63C0
	.type func_080D63C0, %function
func_080D63C0:
	push	{r4, lr}
	adds	r2, r0, #0
	adds	r3, r1, #0
	adds	r1, r2, #0
	adds	r1, #0xfc
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r4, #0x80
	lsls	r4, r4, #1
	adds	r0, r2, r4
	cmp	r0, r1
	beq	.L080D63E2
.L080D63DC:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080D63DC
.L080D63E2:
	adds	r1, r2, #0
	adds	r1, #8
	ldr	r0, [r2, #8]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	adds	r0, r2, #0
	adds	r0, #0xc
	cmp	r0, r1
	beq	.L080D63FC
.L080D63F6:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080D63F6
.L080D63FC:
	movs	r0, #1
	ands	r0, r3
	cmp	r0, #0
	beq	.L080D640A
	adds	r0, r2, #0
	bl	func_08000608
.L080D640A:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D63C0, .-func_080D63C0

@ ------------------------------------------------------------
@ func_080D6410  @ ROM 0x0D6410  (280 bytes, 133 ins)  [Stan: func_080D6C58 @ 080D6C58]
@   refs: 0x080E5038
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6410
	.type func_080D6410, %function
func_080D6410:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	sb, r0
	adds	r5, r1, #0
	str	r0, [sp, #0x10]
	add	r1, sp, #4
	mov	sl, r1
	ldr	r0, [pc, #0x100]
	bl	func_080005D4
	adds	r6, r5, #4
	movs	r1, #0x14
	adds	r1, r1, r5
	mov	r8, r1
	adds	r4, r5, #0
	adds	r4, #0x28
	adds	r7, r0, #0
	adds	r0, r5, #0
	adds	r0, #0x24
	ldrb	r5, [r0]
	ldr	r0, [pc, #0xe8]
	str	r0, [r7]
	ldr	r0, [pc, #0xe8]
	bl	func_080005D4
	str	r4, [sp]
	adds	r1, r6, #0
	mov	r2, r8
	adds	r3, r5, #0
	bl	func_08010338
	adds	r1, r0, #0
	str	r1, [r7, #4]
	adds	r0, r7, #0
	adds	r0, #8
	bl	func_0803F478
	movs	r0, #0xd9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	movs	r3, #0
	movs	r0, #1
	strb	r0, [r1]
	movs	r0, #0xda
	lsls	r0, r0, #2
	adds	r1, r7, r0
	movs	r0, #0xab
	str	r0, [r1]
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r1, r7, r0
	strb	r3, [r1]
	movs	r0, #0x1d
	str	r0, [r1, #4]
	movs	r1, #0xdd
	lsls	r1, r1, #2
	adds	r2, r7, r1
	ldrb	r1, [r2]
	subs	r0, #0x3d
	ands	r0, r1
	movs	r1, #6
	orrs	r0, r1
	strb	r0, [r2]
	ldrh	r1, [r2]
	ldr	r0, [pc, #0x98]
	ands	r0, r1
	strh	r0, [r2]
	movs	r1, #0xde
	lsls	r1, r1, #2
	adds	r0, r7, r1
	str	r3, [r0]
	adds	r1, #0x14
	adds	r0, r7, r1
	str	r3, [r0]
	movs	r1, #0x9a
	lsls	r1, r1, #3
	adds	r0, r7, r1
	str	r3, [r0]
	ldr	r0, [pc, #0x80]
	adds	r4, r7, r0
	movs	r5, #5
	add	r1, sp, #8
	mov	r8, r1
	movs	r6, #1
	rsbs	r6, r6, #0
.L080D64C2:
	adds	r0, r4, #0
	bl	func_080D38E8
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r6
	bne	.L080D64C2
	ldr	r0, [pc, #0x68]
	adds	r4, r7, r0
	movs	r5, #3
	movs	r6, #1
	rsbs	r6, r6, #0
.L080D64DA:
	adds	r0, r4, #0
	bl	func_080D3884
	adds	r4, #0xc
	subs	r5, #1
	cmp	r5, r6
	bne	.L080D64DA
	ldr	r0, [pc, #0x54]
	str	r7, [r0]
	mov	r1, sl
	str	r7, [r1]
	ldr	r2, [sp, #4]
	add	r0, sp, #4
	str	r0, [sp, #8]
	mov	r1, r8
	str	r2, [r1, #4]
	ldr	r1, [sp, #8]
	movs	r0, #0
	str	r0, [r1]
	ldr	r0, [sp, #0x10]
	str	r2, [r0]
	ldr	r1, [sp, #4]
	cmp	r1, #0
	beq	.L080D6516
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D6516:
	mov	r0, sb
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00000554
	.word	0x080E5038
	.word	0x000034F4
	.word	0xFFFFF81F
	.word	0x000004DC
	.word	0x00000524
	.word	0x0300040C
	.word	0xF72AB500
	.word	0xBC01F961
	.word	0x00004700
	.size func_080D6410, .-func_080D6410

@ ------------------------------------------------------------
@ func_080D6550  @ ROM 0x0D6550  (32 bytes, 16 ins)  [Stan: func_080D6D98 @ 080D6D98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6550
	.type func_080D6550, %function
func_080D6550:
	push	{lr}
	adds	r3, r0, #0
	lsls	r1, r1, #2
	subs	r1, #4
	adds	r1, r3, r1
	str	r2, [r1]
	cmp	r1, r3
	beq	.L080D656A
.L080D6560:
	adds	r0, r1, #0
	subs	r1, #4
	str	r0, [r1]
	cmp	r1, r3
	bne	.L080D6560
.L080D656A:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080D6550, .-func_080D6550

@ ------------------------------------------------------------
@ func_080D6570  @ ROM 0x0D6570  (222 bytes, 102 ins)  [Stan: func_080D6DB8 @ 080D6DB8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6570
	.type func_080D6570, %function
func_080D6570:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	ldr	r0, [r7, #0xc]
	ldr	r2, [r7]
	subs	r0, r0, r2
	asrs	r0, r0, #3
	cmp	r0, r1
	bhs	.L080D6640
	ldr	r3, [r7, #4]
	subs	r0, r3, r2
	asrs	r0, r0, #3
	mov	sl, r0
	cmp	r2, #0
	beq	.L080D660C
	adds	r5, r2, #0
	adds	r6, r3, #0
	cmp	r1, #0
	beq	.L080D65B2
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D65B6
	mov	r0, r8
	bl	func_080D3378
	b	.L080D65B6
.L080D65B2:
	movs	r0, #0
	mov	r8, r0
.L080D65B6:
	mov	sb, r0
	mov	r4, sb
	mov	r0, sl
	lsls	r0, r0, #3
	mov	sl, r0
	cmp	r5, r6
	beq	.L080D65E0
.L080D65C4:
	cmp	r4, #0
	beq	.L080D65D8
	adds	r0, r4, #0
	bl	func_08007130
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007464
	str	r0, [r4, #4]
.L080D65D8:
	adds	r5, #8
	adds	r4, #8
	cmp	r5, r6
	bne	.L080D65C4
.L080D65E0:
	mov	r6, sb
	ldr	r5, [r7, #4]
	ldr	r4, [r7]
	cmp	r4, r5
	beq	.L080D6600
.L080D65EA:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_080073E8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_0800718C
	adds	r4, #8
	cmp	r4, r5
	bne	.L080D65EA
.L080D6600:
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L080D6632
	bl	func_080CFAE4
	b	.L080D6632
.L080D660C:
	cmp	r1, #0
	beq	.L080D6626
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D662A
	mov	r0, r8
	bl	func_080D3378
	b	.L080D662A
.L080D6626:
	movs	r0, #0
	mov	r8, r0
.L080D662A:
	adds	r6, r0, #0
	mov	r1, sl
	lsls	r1, r1, #3
	mov	sl, r1
.L080D6632:
	mov	r2, sl
	adds	r0, r2, r6
	mov	r2, r8
	adds	r1, r2, r6
	str	r6, [r7]
	str	r0, [r7, #4]
	str	r1, [r7, #0xc]
.L080D6640:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080D6570, .-func_080D6570

@ ------------------------------------------------------------
@ func_080D6650  @ ROM 0x0D6650  (20 bytes, 10 ins)  [Stan: func_080D6E98 @ 080D6E98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6650
	.type func_080D6650, %function
func_080D6650:
	movs	r1, #1
	rsbs	r1, r1, #0
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	strb	r2, [r0, #1]
	bx	lr
	movs	r0, r0
	.size func_080D6650, .-func_080D6650

@ ------------------------------------------------------------
@ func_080D6664  @ ROM 0x0D6664  (32 bytes, 14 ins)  [Stan: func_080D6EAC @ 080D6EAC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6664
	.type func_080D6664, %function
func_080D6664:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D6650
	adds	r0, r4, #0
	adds	r0, #0x10
	bl	func_080D6650
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6664, .-func_080D6664

@ ------------------------------------------------------------
@ func_080D6684  @ ROM 0x0D6684  (32 bytes, 14 ins)  [Stan: func_080D6ECC @ 080D6ECC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6684
	.type func_080D6684, %function
func_080D6684:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D6664
	adds	r0, r4, #0
	adds	r0, #0x20
	bl	func_080D6664
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6684, .-func_080D6684

@ ------------------------------------------------------------
@ func_080D66A4  @ ROM 0x0D66A4  (32 bytes, 14 ins)  [Stan: func_080D6EEC @ 080D6EEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D66A4
	.type func_080D66A4, %function
func_080D66A4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, r4, #4
	bl	func_080D6684
	adds	r0, r4, #0
	adds	r0, #0x40
	bl	func_080D6684
	movs	r1, #0
	movs	r0, #1
	strb	r0, [r4]
	strb	r1, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D66A4, .-func_080D66A4

@ ------------------------------------------------------------
@ func_080D66C4  @ ROM 0x0D66C4  (16 bytes, 8 ins)  [Stan: func_080D6F0C @ 080D6F0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D66C4
	.type func_080D66C4, %function
func_080D66C4:
	movs	r1, #0
	str	r1, [r0, #8]
	str	r1, [r0, #4]
	strb	r1, [r0]
	movs	r1, #1
	strb	r1, [r0, #1]
	bx	lr
	movs	r0, r0
	.size func_080D66C4, .-func_080D66C4

@ ------------------------------------------------------------
@ func_080D66D4  @ ROM 0x0D66D4  (30 bytes, 13 ins)  [Stan: func_080D6F1C @ 080D6F1C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D66D4
	.type func_080D66D4, %function
func_080D66D4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x10
	bl	func_080D66C4
	adds	r0, r4, #4
	bl	func_080D66C4
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D66D4, .-func_080D66D4

@ ------------------------------------------------------------
@ func_080D66F4  @ ROM 0x0D66F4  (30 bytes, 13 ins)  [Stan: func_080D6F3C @ 080D6F3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D66F4
	.type func_080D66F4, %function
func_080D66F4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x20
	bl	func_080D66D4
	adds	r0, r4, #4
	bl	func_080D66D4
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D66F4, .-func_080D66F4

@ ------------------------------------------------------------
@ func_080D6714  @ ROM 0x0D6714  (30 bytes, 13 ins)  [Stan: func_080D6F5C @ 080D6F5C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6714
	.type func_080D6714, %function
func_080D6714:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x40
	bl	func_080D66F4
	adds	r0, r4, #4
	bl	func_080D66F4
	movs	r0, #0
	strb	r0, [r4]
	movs	r0, #1
	strb	r0, [r4, #1]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6714, .-func_080D6714

@ ------------------------------------------------------------
@ func_080D6734  @ ROM 0x0D6734  (152 bytes, 75 ins)  [Stan: func_080D6F7C @ 080D6F7C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6734
	.type func_080D6734, %function
func_080D6734:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r3, r1, #0
	str	r2, [sp]
	cmp	r3, #0x3f
	bhi	.L080D67C4
	cmp	r2, #0
	beq	.L080D67C4
	cmp	r3, #0
	bne	.L080D6754
	cmp	r2, #0x3f
	bls	.L080D6754
	bl	func_080D6650
	b	.L080D67C4
.L080D6754:
	cmp	r3, #0x1f
	bhi	.L080D6778
	movs	r0, #0x20
	subs	r0, r0, r3
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r5, sp
	cmp	r2, r0
	bls	.L080D6768
	adds	r5, r1, #0
.L080D6768:
	ldr	r0, [r5]
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r3
	ldr	r0, [r4, #4]
	orrs	r0, r1
	str	r0, [r4, #4]
.L080D6778:
	adds	r0, r3, r2
	cmp	r0, #0x20
	bls	.L080D679A
	movs	r2, #0
	cmp	r3, #0x1f
	bls	.L080D6788
	adds	r2, r3, #0
	subs	r2, #0x20
.L080D6788:
	subs	r0, #0x20
	subs	r0, r0, r2
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r2
	ldr	r0, [r4, #8]
	orrs	r0, r1
	str	r0, [r4, #8]
.L080D679A:
	movs	r2, #0
	movs	r1, #0
	ldr	r0, [r4, #4]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D67A8
	movs	r1, #1
.L080D67A8:
	cmp	r1, #0
	beq	.L080D67BE
	movs	r1, #0
	ldr	r0, [r4, #8]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D67B8
	movs	r1, #1
.L080D67B8:
	cmp	r1, #0
	beq	.L080D67BE
	movs	r2, #1
.L080D67BE:
	movs	r0, #0
	strb	r2, [r4]
	strb	r0, [r4, #1]
.L080D67C4:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6734, .-func_080D6734

@ ------------------------------------------------------------
@ func_080D67CC  @ ROM 0x0D67CC  (128 bytes, 61 ins)  [Stan: func_080D7014 @ 080D7014]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D67CC
	.type func_080D67CC, %function
func_080D67CC:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0x7f
	bhi	.L080D6844
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6844
	cmp	r4, #0
	bne	.L080D67F0
	cmp	r0, #0x7f
	bls	.L080D67F0
	adds	r0, r5, #0
	bl	func_080D6664
	b	.L080D6844
.L080D67F0:
	cmp	r4, #0x3f
	bhi	.L080D6810
	movs	r0, #0x40
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6806
	adds	r2, r3, #0
.L080D6806:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D6734
.L080D6810:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x40
	bls	.L080D6830
	movs	r1, #0
	cmp	r4, #0x3f
	bls	.L080D6822
	adds	r1, r4, #0
	subs	r1, #0x40
.L080D6822:
	adds	r2, r0, #0
	subs	r2, #0x40
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x10
	bl	func_080D6734
.L080D6830:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L080D683E
	ldrb	r0, [r5, #0x10]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D683E:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L080D6844:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D67CC, .-func_080D67CC

@ ------------------------------------------------------------
@ func_080D684C  @ ROM 0x0D684C  (132 bytes, 63 ins)  [Stan: func_080D7094 @ 080D7094]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D684C
	.type func_080D684C, %function
func_080D684C:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0xff
	bhi	.L080D68C8
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D68C8
	cmp	r4, #0
	bne	.L080D6870
	cmp	r0, #0xff
	bls	.L080D6870
	adds	r0, r5, #0
	bl	func_080D6684
	b	.L080D68C8
.L080D6870:
	cmp	r4, #0x7f
	bhi	.L080D6890
	movs	r0, #0x80
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6886
	adds	r2, r3, #0
.L080D6886:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D67CC
.L080D6890:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x80
	bls	.L080D68B0
	movs	r1, #0
	cmp	r4, #0x7f
	bls	.L080D68A2
	adds	r1, r4, #0
	subs	r1, #0x80
.L080D68A2:
	adds	r2, r0, #0
	subs	r2, #0x80
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x20
	bl	func_080D67CC
.L080D68B0:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L080D68C2
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D68C2:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L080D68C8:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D684C, .-func_080D684C

@ ------------------------------------------------------------
@ func_080D68D0  @ ROM 0x0D68D0  (144 bytes, 66 ins)  [Stan: func_080D7118 @ 080D7118]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D68D0
	.type func_080D68D0, %function
func_080D68D0:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r1, [pc, #0x1c]
	cmp	r4, r1
	bhi	.L080D6958
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6958
	cmp	r4, #0
	bne	.L080D68FC
	cmp	r0, r1
	bls	.L080D68FC
	adds	r0, r5, #0
	bl	func_080D66A4
	b	.L080D6958
	.word	0x01FF0000
	.byte	0x00
	.byte	0x00
.L080D68FC:
	cmp	r4, #0xff
	bhi	.L080D691E
	movs	r0, #0x80
	lsls	r0, r0, #1
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6914
	adds	r2, r3, #0
.L080D6914:
	ldr	r2, [r2]
	adds	r0, r5, #4
	adds	r1, r4, #0
	bl	func_080D684C
.L080D691E:
	ldr	r0, [sp]
	adds	r2, r4, r0
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r2, r0
	bls	.L080D6940
	movs	r1, #0
	cmp	r4, #0xff
	bls	.L080D6934
	ldr	r3, [pc, #0x2c]
	adds	r1, r4, r3
.L080D6934:
	subs	r2, r2, r0
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x40
	bl	func_080D684C
.L080D6940:
	movs	r1, #0
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	beq	.L080D6952
	adds	r0, r5, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6952:
	movs	r0, #0
	strb	r1, [r5]
	strb	r0, [r5, #1]
.L080D6958:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.size func_080D68D0, .-func_080D68D0

@ ------------------------------------------------------------
@ func_080D6964  @ ROM 0x0D6964  (148 bytes, 73 ins)  [Stan: func_080D71AC @ 080D71AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6964
	.type func_080D6964, %function
func_080D6964:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r4, r0, #0
	adds	r3, r1, #0
	str	r2, [sp]
	cmp	r3, #0x3f
	bhi	.L080D69F0
	cmp	r2, #0
	beq	.L080D69F0
	cmp	r3, #0
	bne	.L080D6984
	cmp	r2, #0x3f
	bls	.L080D6984
	bl	func_080D66C4
	b	.L080D69F0
.L080D6984:
	cmp	r3, #0x1f
	bhi	.L080D69A8
	movs	r0, #0x20
	subs	r0, r0, r3
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r5, sp
	cmp	r2, r0
	bls	.L080D6998
	adds	r5, r1, #0
.L080D6998:
	ldr	r0, [r5]
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r3
	ldr	r0, [r4, #4]
	bics	r0, r1
	str	r0, [r4, #4]
.L080D69A8:
	adds	r0, r3, r2
	cmp	r0, #0x20
	bls	.L080D69CA
	movs	r2, #0
	cmp	r3, #0x1f
	bls	.L080D69B8
	adds	r2, r3, #0
	subs	r2, #0x20
.L080D69B8:
	subs	r0, #0x20
	subs	r0, r0, r2
	movs	r1, #1
	lsls	r1, r0
	subs	r1, #1
	lsls	r1, r2
	ldr	r0, [r4, #8]
	bics	r0, r1
	str	r0, [r4, #8]
.L080D69CA:
	movs	r0, #0
	strb	r0, [r4]
	movs	r2, #0
	movs	r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	bne	.L080D69DA
	movs	r1, #1
.L080D69DA:
	cmp	r1, #0
	beq	.L080D69EE
	movs	r1, #0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	bne	.L080D69E8
	movs	r1, #1
.L080D69E8:
	cmp	r1, #0
	beq	.L080D69EE
	movs	r2, #1
.L080D69EE:
	strb	r2, [r4, #1]
.L080D69F0:
	add	sp, #8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6964, .-func_080D6964

@ ------------------------------------------------------------
@ func_080D69F8  @ ROM 0x0D69F8  (130 bytes, 62 ins)  [Stan: func_080D7240 @ 080D7240]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D69F8
	.type func_080D69F8, %function
func_080D69F8:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0x7f
	bhi	.L080D6A72
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6A72
	cmp	r4, #0
	bne	.L080D6A1C
	cmp	r0, #0x7f
	bls	.L080D6A1C
	adds	r0, r5, #0
	bl	func_080D66D4
	b	.L080D6A72
.L080D6A1C:
	adds	r6, r5, #4
	cmp	r4, #0x3f
	bhi	.L080D6A3E
	movs	r0, #0x40
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6A34
	adds	r2, r3, #0
.L080D6A34:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D6964
.L080D6A3E:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x40
	bls	.L080D6A5E
	movs	r1, #0
	cmp	r4, #0x3f
	bls	.L080D6A50
	adds	r1, r4, #0
	subs	r1, #0x40
.L080D6A50:
	adds	r2, r0, #0
	subs	r2, #0x40
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x10
	bl	func_080D6964
.L080D6A5E:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6A70
	ldrb	r0, [r5, #0x11]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6A70:
	strb	r1, [r5, #1]
.L080D6A72:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D69F8, .-func_080D69F8

@ ------------------------------------------------------------
@ func_080D6A7C  @ ROM 0x0D6A7C  (134 bytes, 64 ins)  [Stan: func_080D72C4 @ 080D72C4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6A7C
	.type func_080D6A7C, %function
func_080D6A7C:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	cmp	r4, #0xff
	bhi	.L080D6AFA
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6AFA
	cmp	r4, #0
	bne	.L080D6AA0
	cmp	r0, #0xff
	bls	.L080D6AA0
	adds	r0, r5, #0
	bl	func_080D66F4
	b	.L080D6AFA
.L080D6AA0:
	adds	r6, r5, #4
	cmp	r4, #0x7f
	bhi	.L080D6AC2
	movs	r0, #0x80
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6AB8
	adds	r2, r3, #0
.L080D6AB8:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D69F8
.L080D6AC2:
	ldr	r0, [sp]
	adds	r0, r4, r0
	cmp	r0, #0x80
	bls	.L080D6AE2
	movs	r1, #0
	cmp	r4, #0x7f
	bls	.L080D6AD4
	adds	r1, r4, #0
	subs	r1, #0x80
.L080D6AD4:
	adds	r2, r0, #0
	subs	r2, #0x80
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x20
	bl	func_080D69F8
.L080D6AE2:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6AF8
	adds	r0, r5, #0
	adds	r0, #0x20
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6AF8:
	strb	r1, [r5, #1]
.L080D6AFA:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D6A7C, .-func_080D6A7C

@ ------------------------------------------------------------
@ func_080D6B04  @ ROM 0x0D6B04  (146 bytes, 67 ins)  [Stan: func_080D734C @ 080D734C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6B04
	.type func_080D6B04, %function
func_080D6B04:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	ldr	r1, [pc, #0x1c]
	cmp	r4, r1
	bhi	.L080D6B8E
	adds	r0, r2, #0
	cmp	r0, #0
	beq	.L080D6B8E
	cmp	r4, #0
	bne	.L080D6B30
	cmp	r0, r1
	bls	.L080D6B30
	adds	r0, r5, #0
	bl	func_080D6714
	b	.L080D6B8E
	.word	0x01FF0000
	.byte	0x00
	.byte	0x00
.L080D6B30:
	adds	r6, r5, #4
	cmp	r4, #0xff
	bhi	.L080D6B54
	movs	r0, #0x80
	lsls	r0, r0, #1
	subs	r0, r0, r4
	str	r0, [sp, #4]
	add	r3, sp, #4
	ldr	r1, [sp]
	mov	r2, sp
	cmp	r1, r0
	bls	.L080D6B4A
	adds	r2, r3, #0
.L080D6B4A:
	ldr	r2, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080D6A7C
.L080D6B54:
	ldr	r0, [sp]
	adds	r2, r4, r0
	movs	r0, #0x80
	lsls	r0, r0, #1
	cmp	r2, r0
	bls	.L080D6B76
	movs	r1, #0
	cmp	r4, #0xff
	bls	.L080D6B6A
	ldr	r3, [pc, #0x30]
	adds	r1, r4, r3
.L080D6B6A:
	subs	r2, r2, r0
	subs	r2, r2, r1
	adds	r0, r5, #0
	adds	r0, #0x40
	bl	func_080D6A7C
.L080D6B76:
	movs	r0, #0
	strb	r0, [r5]
	movs	r1, #0
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6B8C
	adds	r0, r5, #0
	adds	r0, #0x40
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6B8C:
	strb	r1, [r5, #1]
.L080D6B8E:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0xFFFFFF00
	.size func_080D6B04, .-func_080D6B04

@ ------------------------------------------------------------
@ func_080D6B9C  @ ROM 0x0D6B9C  (154 bytes, 75 ins)  [Stan: func_080D73E4 @ 080D73E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6B9C
	.type func_080D6B9C, %function
func_080D6B9C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #5
	bhi	.L080D6C16
	movs	r0, #0
	mov	r8, r0
	adds	r4, r6, #4
.L080D6BB0:
	movs	r1, #0
	ldr	r0, [r4]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D6BBC
	movs	r1, #1
.L080D6BBC:
	adds	r5, r1, #0
	cmp	r5, #0
	bne	.L080D6C08
	adds	r0, r4, #0
	adds	r1, r7, #0
	bl	func_080077E4
	adds	r2, r0, #0
	movs	r0, #0
	cmp	r2, #0x1f
	bhi	.L080D6BD4
	movs	r0, #1
.L080D6BD4:
	cmp	r0, #0
	beq	.L080D6C08
	strb	r5, [r6, #1]
	movs	r3, #0
	movs	r1, #0
	ldr	r0, [r6, #4]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D6BE8
	movs	r1, #1
.L080D6BE8:
	cmp	r1, #0
	beq	.L080D6BFE
	movs	r1, #0
	ldr	r0, [r6, #8]
	adds	r0, #1
	cmp	r0, #0
	bne	.L080D6BF8
	movs	r1, #1
.L080D6BF8:
	cmp	r1, #0
	beq	.L080D6BFE
	movs	r3, #1
.L080D6BFE:
	strb	r3, [r6]
	mov	r1, r8
	lsls	r0, r1, #5
	orrs	r0, r2
	b	.L080D6C2C
.L080D6C08:
	adds	r4, #4
	movs	r0, #1
	add	r8, r0
	mov	r1, r8
	cmp	r1, #1
	ble	.L080D6BB0
	b	.L080D6C2A
.L080D6C16:
	cmp	r7, #6
	bne	.L080D6C2A
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6C2A
	adds	r0, r6, #0
	bl	func_080D6650
	movs	r0, #0
	b	.L080D6C2C
.L080D6C2A:
	movs	r0, #0x40
.L080D6C2C:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6B9C, .-func_080D6B9C

@ ------------------------------------------------------------
@ func_080D6C38  @ ROM 0x0D6C38  (112 bytes, 54 ins)  [Stan: func_080D7480 @ 080D7480]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6C38
	.type func_080D6C38, %function
func_080D6C38:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #6
	bhi	.L080D6C8A
	movs	r3, #0
	adds	r4, r6, #4
.L080D6C48:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L080D6C80
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6B9C
	adds	r2, r0, #0
	movs	r0, #0
	ldr	r3, [sp]
	cmp	r2, #0x3f
	bhi	.L080D6C64
	movs	r0, #1
.L080D6C64:
	cmp	r0, #0
	beq	.L080D6C80
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L080D6C78
	ldrb	r0, [r6, #0x10]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6C78:
	strb	r1, [r6]
	lsls	r0, r3, #6
	orrs	r0, r2
	b	.L080D6CA0
.L080D6C80:
	adds	r4, #0xc
	adds	r3, #1
	cmp	r3, #1
	ble	.L080D6C48
	b	.L080D6C9E
.L080D6C8A:
	cmp	r7, #7
	bne	.L080D6C9E
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6C9E
	adds	r0, r6, #0
	bl	func_080D6664
	movs	r0, #0
	b	.L080D6CA0
.L080D6C9E:
	movs	r0, #0x80
.L080D6CA0:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6C38, .-func_080D6C38

@ ------------------------------------------------------------
@ func_080D6CA8  @ ROM 0x0D6CA8  (118 bytes, 57 ins)  [Stan: func_080D74F0 @ 080D74F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6CA8
	.type func_080D6CA8, %function
func_080D6CA8:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #7
	bhi	.L080D6CFE
	movs	r3, #0
	adds	r4, r6, #4
.L080D6CB8:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L080D6CF4
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6C38
	adds	r2, r0, #0
	movs	r0, #0
	ldr	r3, [sp]
	cmp	r2, #0x7f
	bhi	.L080D6CD4
	movs	r0, #1
.L080D6CD4:
	cmp	r0, #0
	beq	.L080D6CF4
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L080D6CEC
	adds	r0, r6, #0
	adds	r0, #0x20
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6CEC:
	strb	r1, [r6]
	lsls	r0, r3, #7
	orrs	r0, r2
	b	.L080D6D16
.L080D6CF4:
	adds	r4, #0x1c
	adds	r3, #1
	cmp	r3, #1
	ble	.L080D6CB8
	b	.L080D6D12
.L080D6CFE:
	cmp	r7, #8
	bne	.L080D6D12
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6D12
	adds	r0, r6, #0
	bl	func_080D6684
	movs	r0, #0
	b	.L080D6D16
.L080D6D12:
	movs	r0, #0x80
	lsls	r0, r0, #1
.L080D6D16:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6CA8, .-func_080D6CA8

@ ------------------------------------------------------------
@ func_080D6D20  @ ROM 0x0D6D20  (118 bytes, 57 ins)  [Stan: func_080D7568 @ 080D7568]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6D20
	.type func_080D6D20, %function
func_080D6D20:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	cmp	r7, #8
	bhi	.L080D6D76
	movs	r3, #0
	adds	r4, r6, #4
.L080D6D30:
	ldrb	r5, [r4]
	cmp	r5, #0
	bne	.L080D6D6C
	adds	r0, r4, #0
	adds	r1, r7, #0
	str	r3, [sp]
	bl	func_080D6CA8
	adds	r2, r0, #0
	movs	r0, #0
	ldr	r3, [sp]
	cmp	r2, #0xff
	bhi	.L080D6D4C
	movs	r0, #1
.L080D6D4C:
	cmp	r0, #0
	beq	.L080D6D6C
	strb	r5, [r6, #1]
	movs	r1, #0
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq	.L080D6D64
	adds	r0, r6, #0
	adds	r0, #0x40
	ldrb	r0, [r0]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6D64:
	strb	r1, [r6]
	lsls	r0, r3, #8
	orrs	r0, r2
	b	.L080D6D8E
.L080D6D6C:
	adds	r4, #0x3c
	adds	r3, #1
	cmp	r3, #1
	ble	.L080D6D30
	b	.L080D6D8A
.L080D6D76:
	cmp	r7, #9
	bne	.L080D6D8A
	ldrb	r0, [r6, #1]
	cmp	r0, #0
	beq	.L080D6D8A
	adds	r0, r6, #0
	bl	func_080D66A4
	movs	r0, #0
	b	.L080D6D8E
.L080D6D8A:
	movs	r0, #0x80
	lsls	r0, r0, #2
.L080D6D8E:
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D6D20, .-func_080D6D20

@ ------------------------------------------------------------
@ func_080D6D98  @ ROM 0x0D6D98  (82 bytes, 39 ins)  [Stan: func_080D75E0 @ 080D75E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6D98
	.type func_080D6D98, %function
func_080D6D98:
	push	{r4, lr}
	adds	r4, r0, #0
	cmp	r2, #5
	bhi	.L080D6DDA
	movs	r0, #0x20
	ands	r0, r1
	adds	r3, r4, #4
	cmp	r0, #0
	beq	.L080D6DAC
	adds	r3, #4
.L080D6DAC:
	adds	r0, r3, #0
	bl	func_0800784C
	movs	r0, #0
	strb	r0, [r4]
	movs	r2, #0
	movs	r1, #0
	ldr	r0, [r4, #4]
	cmp	r0, #0
	bne	.L080D6DC2
	movs	r1, #1
.L080D6DC2:
	cmp	r1, #0
	beq	.L080D6DD6
	movs	r1, #0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	bne	.L080D6DD0
	movs	r1, #1
.L080D6DD0:
	cmp	r1, #0
	beq	.L080D6DD6
	movs	r2, #1
.L080D6DD6:
	strb	r2, [r4, #1]
	b	.L080D6DE4
.L080D6DDA:
	cmp	r2, #6
	bne	.L080D6DE4
	adds	r0, r4, #0
	bl	func_080D66C4
.L080D6DE4:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D6D98, .-func_080D6D98

@ ------------------------------------------------------------
@ func_080D6DEC  @ ROM 0x0D6DEC  (68 bytes, 32 ins)  [Stan: func_080D7634 @ 080D7634]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6DEC
	.type func_080D6DEC, %function
func_080D6DEC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #6
	bhi	.L080D6E20
	movs	r0, #0x40
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080D6E04
	adds	r3, r4, #0
	adds	r3, #0x10
.L080D6E04:
	adds	r0, r3, #0
	bl	func_080D6D98
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080D6E1C
	ldrb	r0, [r4, #0x11]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6E1C:
	strb	r1, [r4, #1]
	b	.L080D6E2A
.L080D6E20:
	cmp	r2, #7
	bne	.L080D6E2A
	adds	r0, r4, #0
	bl	func_080D66D4
.L080D6E2A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6DEC, .-func_080D6DEC

@ ------------------------------------------------------------
@ func_080D6E30  @ ROM 0x0D6E30  (72 bytes, 34 ins)  [Stan: func_080D7678 @ 080D7678]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6E30
	.type func_080D6E30, %function
func_080D6E30:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #7
	bhi	.L080D6E68
	movs	r0, #0x80
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080D6E48
	adds	r3, r4, #0
	adds	r3, #0x20
.L080D6E48:
	adds	r0, r3, #0
	bl	func_080D6DEC
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080D6E64
	adds	r0, r4, #0
	adds	r0, #0x20
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6E64:
	strb	r1, [r4, #1]
	b	.L080D6E72
.L080D6E68:
	cmp	r2, #8
	bne	.L080D6E72
	adds	r0, r4, #0
	bl	func_080D66F4
.L080D6E72:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6E30, .-func_080D6E30

@ ------------------------------------------------------------
@ func_080D6E78  @ ROM 0x0D6E78  (74 bytes, 35 ins)  [Stan: func_080D76C0 @ 080D76C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6E78
	.type func_080D6E78, %function
func_080D6E78:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	cmp	r2, #8
	bhi	.L080D6EB2
	movs	r0, #0x80
	lsls	r0, r0, #1
	ands	r0, r1
	adds	r5, r4, #4
	adds	r3, r5, #0
	cmp	r0, #0
	beq	.L080D6E92
	adds	r3, r4, #0
	adds	r3, #0x40
.L080D6E92:
	adds	r0, r3, #0
	bl	func_080D6E30
	movs	r0, #0
	strb	r0, [r4]
	movs	r1, #0
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq	.L080D6EAE
	adds	r0, r4, #0
	adds	r0, #0x40
	ldrb	r0, [r0, #1]
	rsbs	r0, r0, #0
	lsrs	r1, r0, #0x1f
.L080D6EAE:
	strb	r1, [r4, #1]
	b	.L080D6EBC
.L080D6EB2:
	cmp	r2, #9
	bne	.L080D6EBC
	adds	r0, r4, #0
	bl	func_080D6714
.L080D6EBC:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D6E78, .-func_080D6E78

@ ------------------------------------------------------------
@ func_080D6EC4  @ ROM 0x0D6EC4  (32 bytes, 16 ins)  [Stan: func_080D770C @ 080D770C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6EC4
	.type func_080D6EC4, %function
func_080D6EC4:
	push	{lr}
	adds	r3, r0, #0
	lsls	r1, r1, #3
	subs	r1, #8
	adds	r1, r3, r1
	str	r2, [r1]
	cmp	r1, r3
	beq	.L080D6EDE
.L080D6ED4:
	adds	r0, r1, #0
	subs	r1, #8
	str	r0, [r1]
	cmp	r1, r3
	bne	.L080D6ED4
.L080D6EDE:
	adds	r0, r1, #0
	pop	{r1}
	bx	r1
	.size func_080D6EC4, .-func_080D6EC4

@ ------------------------------------------------------------
@ func_080D6EE4  @ ROM 0x0D6EE4  (222 bytes, 102 ins)  [Stan: func_080D772C @ 080D772C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6EE4
	.type func_080D6EE4, %function
func_080D6EE4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r7, r0, #0
	ldr	r0, [r7, #0xc]
	ldr	r2, [r7]
	subs	r0, r0, r2
	asrs	r0, r0, #3
	cmp	r0, r1
	bhs	.L080D6FB4
	ldr	r3, [r7, #4]
	subs	r0, r3, r2
	asrs	r0, r0, #3
	mov	sl, r0
	cmp	r2, #0
	beq	.L080D6F80
	adds	r5, r2, #0
	adds	r6, r3, #0
	cmp	r1, #0
	beq	.L080D6F26
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D6F2A
	mov	r0, r8
	bl	func_080D3378
	b	.L080D6F2A
.L080D6F26:
	movs	r0, #0
	mov	r8, r0
.L080D6F2A:
	mov	sb, r0
	mov	r4, sb
	mov	r0, sl
	lsls	r0, r0, #3
	mov	sl, r0
	cmp	r5, r6
	beq	.L080D6F54
.L080D6F38:
	cmp	r4, #0
	beq	.L080D6F4C
	adds	r0, r4, #0
	bl	func_0800787C
	ldr	r1, [r5, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
.L080D6F4C:
	adds	r5, #8
	adds	r4, #8
	cmp	r5, r6
	bne	.L080D6F38
.L080D6F54:
	mov	r6, sb
	ldr	r5, [r7, #4]
	ldr	r4, [r7]
	cmp	r4, r5
	beq	.L080D6F74
.L080D6F5E:
	ldr	r1, [r4, #4]
	adds	r0, r4, #0
	bl	func_08007C30
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080079F0
	adds	r4, #8
	cmp	r4, r5
	bne	.L080D6F5E
.L080D6F74:
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.L080D6FA6
	bl	func_080CFAE4
	b	.L080D6FA6
.L080D6F80:
	cmp	r1, #0
	beq	.L080D6F9A
	lsls	r4, r1, #3
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D6F9E
	mov	r0, r8
	bl	func_080D3378
	b	.L080D6F9E
.L080D6F9A:
	movs	r0, #0
	mov	r8, r0
.L080D6F9E:
	adds	r6, r0, #0
	mov	r1, sl
	lsls	r1, r1, #3
	mov	sl, r1
.L080D6FA6:
	mov	r2, sl
	adds	r0, r2, r6
	mov	r2, r8
	adds	r1, r2, r6
	str	r6, [r7]
	str	r0, [r7, #4]
	str	r1, [r7, #0xc]
.L080D6FB4:
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080D6EE4, .-func_080D6EE4

@ ------------------------------------------------------------
@ func_080D6FC4  @ ROM 0x0D6FC4  (14 bytes, 6 ins)  [Stan: func_080D780C @ 080D780C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6FC4
	.type func_080D6FC4, %function
func_080D6FC4:
	push	{lr}
	ldr	r0, [r0, #0xc]
	bl	func_080096F8
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_080D6FC4, .-func_080D6FC4

@ ------------------------------------------------------------
@ func_080D6FD4  @ ROM 0x0D6FD4  (14 bytes, 6 ins)  [Stan: func_080D781C @ 080D781C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6FD4
	.type func_080D6FD4, %function
func_080D6FD4:
	push	{lr}
	ldr	r0, [r0, #0xc]
	bl	func_0800986C
	movs	r0, #0
	pop	{r1}
	bx	r1
	.size func_080D6FD4, .-func_080D6FD4

@ ------------------------------------------------------------
@ func_080D6FE4  @ ROM 0x0D6FE4  (58 bytes, 28 ins)  [Stan: func_080D782C @ 080D782C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D6FE4
	.type func_080D6FE4, %function
func_080D6FE4:
	push	{r4, lr}
	ldr	r4, [r0, #0xc]
	movs	r2, #0
	ldr	r0, [r4]
	ldr	r1, [r4, #4]
	cmp	r0, r1
	bne	.L080D6FF4
	movs	r2, #1
.L080D6FF4:
	cmp	r2, #0
	bne	.L080D7016
	subs	r1, r1, r0
	asrs	r1, r1, #4
	lsls	r1, r1, #4
	adds	r1, r0, r1
	bl	func_08008FEC
	ldr	r0, [r4]
	adds	r2, r0, #0
	ldr	r1, [r4, #4]
	cmp	r2, r1
	beq	.L080D7014
.L080D700E:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080D700E
.L080D7014:
	str	r2, [r4, #4]
.L080D7016:
	movs	r0, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_080D6FE4, .-func_080D6FE4

@ ------------------------------------------------------------
@ func_080D7020  @ ROM 0x0D7020  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7020
	.type func_080D7020, %function
func_080D7020:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080D7020, .-func_080D7020

@ ------------------------------------------------------------
@ func_080D702C  @ ROM 0x0D702C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D702C
	.type func_080D702C, %function
func_080D702C:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080D702C, .-func_080D702C

@ ------------------------------------------------------------
@ func_080D7038  @ ROM 0x0D7038  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7038
	.type func_080D7038, %function
func_080D7038:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080D7038, .-func_080D7038

@ ------------------------------------------------------------
@ func_080D7044  @ ROM 0x0D7044  (46 bytes, 20 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7044
	.type func_080D7044, %function
func_080D7044:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	bl	func_0800998C
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L080D706A
	bl	func_080004F4
.L080D706A:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D7044, .-func_080D7044

@ ------------------------------------------------------------
@ func_080D7074  @ ROM 0x0D7074  (30 bytes, 13 ins)
@   refs: 0x080E4FD0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7074
	.type func_080D7074, %function
func_080D7074:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	bl	func_08009574
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080098E4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4FD0
	.size func_080D7074, .-func_080D7074

@ ------------------------------------------------------------
@ func_080D7098  @ ROM 0x0D7098  (20 bytes, 9 ins)  [Stan: func_080D78E0 @ 080D78E0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7098
	.type func_080D7098, %function
func_080D7098:
	push	{lr}
	ldr	r0, [pc, #0x10]
	ldr	r0, [r0]
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	ldr	r1, [r1, #8]
	bl	func_080D30C8
	pop	{r0}
	bx	r0
	.word	0x03000410
	.size func_080D7098, .-func_080D7098

@ ------------------------------------------------------------
@ func_080D70B0  @ ROM 0x0D70B0  (60 bytes, 27 ins)  [Stan: func_080D78F8 @ 080D78F8]
@   refs: 0x080D7099, 0x080E4F7C, 0x080E4F88
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D70B0
	.type func_080D70B0, %function
func_080D70B0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r5, #0x14]
	ldr	r0, [r1]
	str	r0, [r5]
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5, #4]
	ldr	r0, [pc, #0x24]
	ldr	r1, [r0]
	str	r5, [r0]
	str	r1, [r5, #8]
	ldr	r0, [pc, #0x20]
	str	r0, [r5, #0xc]
	ldr	r1, [pc, #0x20]
	movs	r0, #0
	bl	func_080D07C4
	str	r0, [r5, #0x10]
	movs	r0, #1
	bl	func_0800050C
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x080E4F7C
	.word	0x03000410
	.word	0x080E4F88
	.word	0x080D7099
	.size func_080D70B0, .-func_080D70B0

@ ------------------------------------------------------------
@ func_080D70FC  @ ROM 0x0D70FC  (64 bytes, 28 ins)  [Stan: func_080D7944 @ 080D7944]
@   refs: 0x080E4F7C, 0x080E4F94
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D70FC
	.type func_080D70FC, %function
func_080D70FC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x38]
	str	r0, [r4, #0x14]
	movs	r0, #1
	bl	func_08000528
	ldr	r1, [r4, #0x10]
	movs	r0, #0
	bl	func_080D07C4
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0xc]
	ldr	r1, [pc, #0x28]
	ldr	r0, [r4, #8]
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	cmp	r0, #0
	beq	.L080D7128
	bl	func_080004F4
.L080D7128:
	movs	r0, #1
	ands	r5, r0
	cmp	r5, #0
	beq	.L080D7136
	adds	r0, r4, #0
	bl	func_08000608
.L080D7136:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F7C
	.word	0x080E4F94
	.word	0x03000410
	.word	0x4646B570
	.word	0xB081B440
	.word	0x46881C06
	.word	0x2401466D
	.word	0xF7292001
	.word	0x4004F9E5
	.word	0x1C30802C
	.word	0xF7324641
	.word	0x4669FBEF
	.word	0x28008808
	.word	0xF729D001
	.word	0xB001F9BF
	.word	0x4698BC08
	.word	0xBC01BC70
	.word	0x00004700
	.size func_080D70FC, .-func_080D70FC

@ ------------------------------------------------------------
@ func_080D7184  @ ROM 0x0D7184  (36 bytes, 16 ins)  [Stan: func_080D79CC @ 080D79CC]
@   refs: 0x080E4F4C, 0x080E4F58
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7184
	.type func_080D7184, %function
func_080D7184:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r0, #0
	subs	r4, #0x1c
	ldr	r1, [pc, #0x18]
	str	r1, [r4, #0x30]
	ldr	r1, [pc, #0x18]
	str	r1, [r4, #8]
	movs	r1, #0
	bl	func_080D70FC
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080095A4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F4C
	.word	0x080E4F58
	.word	0x4646B570
	.word	0xB081B440
	.word	0x46881C06
	.word	0x2401466D
	.word	0xF7292001
	.word	0x4004F9B1
	.word	0x1C30802C
	.word	0xF7324641
	.word	0x4669FBCF
	.word	0x28008808
	.word	0xF729D001
	.word	0xB001F98B
	.word	0x4698BC08
	.word	0xBC01BC70
	.word	0x00004700
	.size func_080D7184, .-func_080D7184

@ ------------------------------------------------------------
@ func_080D71EC  @ ROM 0x0D71EC  (58 bytes, 26 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D71EC
	.type func_080D71EC, %function
func_080D71EC:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_080099B8
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L080D721A
	bl	func_080004F4
.L080D721A:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D71EC, .-func_080D71EC

@ ------------------------------------------------------------
@ func_080D7228  @ ROM 0x0D7228  (58 bytes, 26 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7228
	.type func_080D7228, %function
func_080D7228:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	sub	sp, #4
	adds	r6, r0, #0
	mov	r8, r1
	mov	r5, sp
	movs	r4, #1
	movs	r0, #1
	bl	func_08000528
	ands	r4, r0
	strh	r4, [r5]
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_080099DC
	mov	r1, sp
	ldrh	r0, [r1]
	cmp	r0, #0
	beq	.L080D7256
	bl	func_080004F4
.L080D7256:
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080D7228, .-func_080D7228

@ ------------------------------------------------------------
@ func_080D7264  @ ROM 0x0D7264  (32 bytes, 15 ins)  [Stan: func_080D7AAC @ 080D7AAC]
@   refs: 0x080E4F94
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7264
	.type func_080D7264, %function
func_080D7264:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r3, #4]
	ldr	r2, [pc, #0x18]
	ldr	r0, [r3]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D7280
	adds	r0, r3, #0
	bl	func_08000608
.L080D7280:
	pop	{r0}
	bx	r0
	.word	0x080E4F94
	.word	0x03000410
	.size func_080D7264, .-func_080D7264

@ ------------------------------------------------------------
@ func_080D728C  @ ROM 0x0D728C  (38 bytes, 17 ins)  [Stan: func_080D7AD4 @ 080D7AD4]
@   refs: 0x080E4F4C, 0x080E4F58
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D728C
	.type func_080D728C, %function
func_080D728C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #0x30]
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #8]
	adds	r0, r4, #0
	adds	r0, #0x1c
	movs	r1, #0
	bl	func_080D70FC
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080095A4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E4F4C
	.word	0x080E4F58
	.size func_080D728C, .-func_080D728C

@ ------------------------------------------------------------
@ func_080D72BC  @ ROM 0x0D72BC  (32 bytes, 15 ins)  [Stan: func_080D7B04 @ 080D7B04]
@   refs: 0x080E4F94
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D72BC
	.type func_080D72BC, %function
func_080D72BC:
	push	{lr}
	adds	r3, r0, #0
	ldr	r0, [pc, #0x18]
	str	r0, [r3, #4]
	ldr	r2, [pc, #0x18]
	ldr	r0, [r3]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080D72D8
	adds	r0, r3, #0
	bl	func_08000608
.L080D72D8:
	pop	{r0}
	bx	r0
	.word	0x080E4F94
	.word	0x03000410
	.word	0xF732B500
	.word	0xBC01FAE5
	.word	0x00004700
	.size func_080D72BC, .-func_080D72BC

@ ------------------------------------------------------------
@ func_080D72F0  @ ROM 0x0D72F0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D72F0
	.type func_080D72F0, %function
func_080D72F0:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080D72F0, .-func_080D72F0

@ ------------------------------------------------------------
@ func_080D72FC  @ ROM 0x0D72FC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D72FC
	.type func_080D72FC, %function
func_080D72FC:
	push	{lr}
	bl	func_080098B4
	pop	{r0}
	bx	r0
	.size func_080D72FC, .-func_080D72FC

@ ------------------------------------------------------------
@ func_080D7308  @ ROM 0x0D7308  (110 bytes, 54 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7308
	.type func_080D7308, %function
func_080D7308:
	push	{r4, r5, r6, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	bl	func_080D73F8
	adds	r0, r4, #0
	adds	r0, #0x24
	ldrb	r3, [r0]
	lsls	r1, r3, #0x1f
	adds	r6, r5, #0
	adds	r6, #0x24
	lsrs	r1, r1, #0x1f
	ldrb	r2, [r6]
	movs	r0, #2
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	movs	r1, #0x3e
	ands	r1, r3
	movs	r2, #0x3f
	rsbs	r2, r2, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r6]
	ldrh	r0, [r4, #0x24]
	movs	r1, #0xf8
	lsls	r1, r1, #3
	ands	r1, r0
	ldrh	r2, [r5, #0x24]
	ldr	r0, [pc, #0x34]
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5, #0x24]
	ldr	r0, [r4, #0x28]
	str	r0, [r5, #0x28]
	ldr	r0, [r4, #0x2c]
	ldr	r1, [r4, #0x30]
	str	r0, [r5, #0x2c]
	str	r1, [r5, #0x30]
	adds	r4, #0x34
	ldrb	r1, [r4]
	lsls	r1, r1, #0x1d
	adds	r3, r5, #0
	adds	r3, #0x34
	lsrs	r1, r1, #0x1d
	ldrb	r2, [r3]
	movs	r0, #8
	rsbs	r0, r0, #0
	ands	r0, r2
	orrs	r0, r1
	strb	r0, [r3]
	adds	r0, r5, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0xFFFFF83F
	.word	0x4646B570
	.word	0x1C05B440
	.word	0xF0001C0C
	.word	0x1C20F837
	.word	0x78063024
	.word	0x202407F1
	.word	0x46801940
	.word	0x78020FC9
	.word	0x425B2302
	.word	0x40101C18
	.word	0x213E4308
	.word	0x223F4031
	.word	0x40104252
	.word	0x46414308
	.word	0x8CA07008
	.word	0x00C921F8
	.word	0x8CAA4001
	.word	0x4010480C
	.word	0x84A84308
	.word	0x62A86AA0
	.word	0x6B216AE0
	.word	0x632962E8
	.word	0x78203434
	.word	0x1C2A07C0
	.word	0x0FC03234
	.word	0x400B7811
	.word	0x70134303
	.word	0xBC081C28
	.word	0xBC704698
	.word	0x4708BC02
	.word	0xFFFFF83F
	.word	0x4646B570
	.word	0x1C04B440
	.word	0xF7FE1C0D
	.word	0x7F2BFDFF
	.word	0x0EC906D9
	.word	0x20207F22
	.word	0x40104240
	.word	0x21204308
	.word	0x22214019
	.word	0x40104252
	.word	0x26014308
	.word	0x40192140
	.word	0x40103A20
	.word	0x09DB4308
	.word	0x217F01DB
	.word	0x40084688
	.word	0x77204318
	.word	0x07997F6B
	.word	0x7F620F89
	.word	0x42402004
	.word	0x43084010
	.word	0x4019211C
	.word	0x4252221D
	.word	0x43084010
	.word	0x015B095B
	.word	0x4008211F
	.word	0x77604318
	.word	0x05C98BE9
	.word	0x8BE20DC9
	.word	0x1C184B0F
	.word	0x43084010
	.word	0x7FE883E0
	.word	0x8C290840
	.word	0x40294D0C
	.word	0x430101C9
	.word	0x46421C08
	.word	0x00404010
	.word	0x40167FE2
	.word	0x77E64306
	.word	0x402909C9
	.word	0x40038C20
	.word	0x8423430B
	.word	0xBC081C20
	.word	0xBC704698
	.word	0x4708BC02
	.word	0xFFFFFE00
	.word	0x000001FF
	.size func_080D7308, .-func_080D7308

@ ------------------------------------------------------------
@ func_080D74B4  @ ROM 0x0D74B4  (68 bytes, 34 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D74B4
	.type func_080D74B4, %function
func_080D74B4:
	push	{r4, r5, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r4, r1, #0
	str	r2, [sp]
	adds	r1, r4, #4
	ldr	r0, [r4, #4]
	str	r0, [sp, #4]
	ldr	r0, [r4]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r4, r0
	adds	r3, r1, #4
	subs	r0, r0, r3
	asrs	r2, r0, #2
	cmp	r2, #0
	ble	.L080D74E0
.L080D74D6:
	ldm	r3!, {r0}
	stm	r1!, {r0}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080D74D6
.L080D74E0:
	ldr	r0, [r4]
	lsls	r0, r0, #2
	adds	r0, r4, r0
	ldr	r1, [sp]
	str	r1, [r0]
	ldr	r0, [sp, #4]
	str	r0, [r5]
	adds	r0, r5, #0
	add	sp, #8
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB082B530
	.word	0x1C0C1C05
	.word	0x68219200
	.word	0x18200088
	.word	0x90016800
	.word	0x00891D20
	.word	0x18613104
	.word	0x1A181F0B
	.word	0x2A001082
	.word	0x3904DD06
	.word	0x68183B04
	.word	0x3A016008
	.word	0xDCF82A00
	.word	0x60609800
	.word	0x60289801
	.word	0xB0021C28
	.word	0xBC02BC30
	.word	0x00004708
	.size func_080D74B4, .-func_080D74B4

@ ------------------------------------------------------------
@ func_080D7540  @ ROM 0x0D7540  (106 bytes, 49 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7540
	.type func_080D7540, %function
func_080D7540:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	adds	r7, r1, #0
	mov	sb, r2
	adds	r4, r7, #4
	mov	r0, sp
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r7]
	lsls	r0, r0, #1
	adds	r6, r7, #6
	adds	r5, r4, #0
	subs	r0, #2
	asrs	r4, r0, #1
	cmp	r4, #0
	ble	.L080D7580
.L080D756C:
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #2
	bl	func_080D314C
	adds	r6, #2
	adds	r5, #2
	subs	r4, #1
	cmp	r4, #0
	bgt	.L080D756C
.L080D7580:
	ldr	r0, [r7]
	lsls	r0, r0, #1
	adds	r0, #2
	adds	r0, r7, r0
	mov	r1, sb
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	mov	r1, sp
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D7540, .-func_080D7540

@ ------------------------------------------------------------
@ func_080D75AC  @ ROM 0x0D75AC  (110 bytes, 51 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D75AC
	.type func_080D75AC, %function
func_080D75AC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	mov	r8, r0
	adds	r7, r1, #0
	mov	sb, r2
	ldr	r1, [r7]
	lsls	r1, r1, #1
	adds	r1, #2
	adds	r1, r7, r1
	mov	r0, sp
	movs	r2, #2
	bl	func_080D314C
	adds	r1, r7, #4
	ldr	r0, [r7]
	lsls	r0, r0, #1
	adds	r0, #4
	adds	r0, r7, r0
	subs	r5, r0, #2
	adds	r6, r0, #0
	subs	r1, r5, r1
	asrs	r4, r1, #1
	cmp	r4, #0
	ble	.L080D75F6
.L080D75E2:
	subs	r6, #2
	subs	r5, #2
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	subs	r4, #1
	cmp	r4, #0
	bgt	.L080D75E2
.L080D75F6:
	adds	r0, r7, #4
	mov	r1, sb
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	mov	r1, sp
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080D75AC, .-func_080D75AC

@ ------------------------------------------------------------
@ func_080D761C  @ ROM 0x0D761C  (104 bytes, 51 ins)  [Stan: func_080D7E64 @ 080D7E64]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D761C
	.type func_080D761C, %function
func_080D761C:
	push	{r4, r5, lr}
	adds	r3, r0, #0
	adds	r5, r1, #0
	movs	r0, #0xac
	lsls	r0, r0, #1
	adds	r1, r3, r0
	ldr	r0, [r1]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	movs	r2, #0xae
	lsls	r2, r2, #1
	adds	r0, r3, r2
	cmp	r0, r1
	beq	.L080D7640
.L080D763A:
	adds	r0, #8
	cmp	r0, r1
	bne	.L080D763A
.L080D7640:
	adds	r1, r3, #0
	adds	r1, #0x14
	ldr	r0, [r3, #0x14]
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r1, r0
	adds	r2, r3, #0
	adds	r2, #0x18
	adds	r4, r3, #4
	ldr	r0, [r3]
	cmp	r2, r1
	beq	.L080D765E
.L080D7658:
	adds	r2, #8
	cmp	r2, r1
	bne	.L080D7658
.L080D765E:
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r3, r0
	adds	r1, r4, #0
	cmp	r1, r0
	beq	.L080D7670
.L080D766A:
	adds	r1, #8
	cmp	r1, r0
	bne	.L080D766A
.L080D7670:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080D767E
	adds	r0, r3, #0
	bl	func_08000608
.L080D767E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D761C, .-func_080D761C

@ ------------------------------------------------------------
@ func_080D7684  @ ROM 0x0D7684  (58 bytes, 29 ins)  [Stan: func_080D7ECC @ 080D7ECC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7684
	.type func_080D7684, %function
func_080D7684:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	subs	r1, r1, r4
	asrs	r1, r1, #3
	cmp	r1, #0
	ble	.L080D76B6
	ldr	r5, [r2]
.L080D7692:
	asrs	r3, r1, #1
	lsls	r0, r3, #3
	adds	r0, r4, r0
	movs	r2, #0
	ldrh	r6, [r0]
	cmp	r5, r6
	bhs	.L080D76A2
	movs	r2, #1
.L080D76A2:
	cmp	r2, #0
	beq	.L080D76AA
	adds	r1, r3, #0
	b	.L080D76B2
.L080D76AA:
	adds	r4, r0, #0
	adds	r4, #8
	subs	r0, r1, r3
	subs	r1, r0, #1
.L080D76B2:
	cmp	r1, #0
	bgt	.L080D7692
.L080D76B6:
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080D7684, .-func_080D7684

@ ------------------------------------------------------------
@ func_080D76C0  @ ROM 0x0D76C0  (50 bytes, 23 ins)  [Stan: func_080D7F08 @ 080D7F08]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D76C0
	.type func_080D76C0, %function
func_080D76C0:
	push	{r4, r5, lr}
	movs	r4, #1
	adds	r5, r0, #0
	adds	r5, #0xa8
.L080D76C8:
	ldr	r0, [r5]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r1, r0, #0
	cmp	r1, #0
	beq	.L080D76E6
	ldr	r0, [r1, #0x14]
	ldr	r2, [r0, #0x3c]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D76E6:
	adds	r4, #1
	cmp	r4, #0x23
	bls	.L080D76C8
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080D76C0, .-func_080D76C0

@ ------------------------------------------------------------
@ func_080D76F4  @ ROM 0x0D76F4  (34 bytes, 16 ins)  [Stan: func_080D7F3C @ 080D7F3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D76F4
	.type func_080D76F4, %function
func_080D76F4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	movs	r2, #0x92
	lsls	r2, r2, #1
	adds	r1, r1, r2
	ldr	r1, [r1]
	bl	func_080D30C8
	adds	r4, #0x9c
	movs	r0, #2
	str	r0, [r4]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080D76F4, .-func_080D76F4

@ ------------------------------------------------------------
@ func_080D7718  @ ROM 0x0D7718  (18 bytes, 8 ins)  [Stan: func_080D7F60 @ 080D7F60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7718
	.type func_080D7718, %function
func_080D7718:
	push	{lr}
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080D7726
	bl	func_08050C18
.L080D7726:
	pop	{r0}
	bx	r0
	.size func_080D7718, .-func_080D7718

@ ------------------------------------------------------------
@ func_080D772C  @ ROM 0x0D772C  (18 bytes, 8 ins)  [Stan: func_080D7F74 @ 080D7F74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D772C
	.type func_080D772C, %function
func_080D772C:
	push	{lr}
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080D773A
	bl	func_08050BE8
.L080D773A:
	pop	{r0}
	bx	r0
	.size func_080D772C, .-func_080D772C

@ ------------------------------------------------------------
@ func_080D7740  @ ROM 0x0D7740  (18 bytes, 8 ins)  [Stan: func_080D7F88 @ 080D7F88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7740
	.type func_080D7740, %function
func_080D7740:
	push	{lr}
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080D774E
	bl	func_08050C00
.L080D774E:
	pop	{r0}
	bx	r0
	.size func_080D7740, .-func_080D7740

@ ------------------------------------------------------------
@ func_080D7754  @ ROM 0x0D7754  (462 bytes, 211 ins)  [Stan: func_080D7F9C @ 080D7F9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7754
	.type func_080D7754, %function
func_080D7754:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x18
	str	r0, [sp, #0x10]
	str	r1, [sp, #0x14]
	adds	r4, r3, #0
	mov	sl, r2
	cmp	r1, #0x49
	bgt	.L080D7810
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	ldr	r1, [sp, #0x14]
	bl	func_080D30CC
	adds	r7, r0, #0
	cmp	r7, #0
	bne	.L080D7782
	b	.L080D78BE
.L080D7782:
	add	r1, sp, #8
	ldr	r0, [pc, #0x80]
	mov	r8, r0
	mov	r2, sl
	mov	r0, r8
	ands	r2, r0
	ldrh	r3, [r1]
	ldr	r5, [pc, #0x78]
	adds	r0, r5, #0
	ands	r0, r3
	orrs	r0, r2
	strh	r0, [r1]
	lsls	r4, r4, #0x10
	lsrs	r2, r4, #0x10
	movs	r0, #0x3f
	mov	sb, r0
	ands	r2, r0
	lsls	r2, r2, #2
	ldrb	r6, [r1, #1]
	movs	r3, #3
	adds	r0, r3, #0
	ands	r0, r6
	orrs	r0, r2
	strb	r0, [r1, #1]
	lsrs	r4, r4, #0x16
	mov	r2, r8
	ands	r4, r2
	ldrh	r2, [r1, #2]
	adds	r0, r5, #0
	ands	r0, r2
	orrs	r0, r4
	strh	r0, [r1, #2]
	ldr	r4, [sp, #0x38]
	lsls	r2, r4, #0x10
	lsrs	r0, r2, #0x10
	mov	r4, sb
	ands	r0, r4
	lsls	r0, r0, #2
	ldrb	r4, [r1, #3]
	ands	r3, r4
	orrs	r3, r0
	strb	r3, [r1, #3]
	lsrs	r2, r2, #0x16
	mov	r0, r8
	ands	r2, r0
	ldrh	r0, [r1, #4]
	ands	r5, r0
	orrs	r5, r2
	strh	r5, [r1, #4]
	mov	r4, sp
	mov	r0, sp
	movs	r2, #6
	bl	func_080D314C
	ldr	r0, [sp, #0x3c]
	strb	r0, [r4, #6]
	adds	r0, r7, #0
	mov	r1, sp
	bl	func_08031EB0
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r7, #0
	bl	func_080D30C8
	b	.L080D78BE
	.word	0x03FF0000
	.word	0xFC000000
	.byte	0xFF
	.byte	0xFF
.L080D7810:
	ldr	r0, [sp, #0x10]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	ldr	r1, [sp, #0x14]
	bl	func_080D30CC
	adds	r7, r0, #0
	cmp	r7, #0
	beq	.L080D78BE
	mov	r5, sp
	ldr	r1, [pc, #0xbc]
	mov	r8, r1
	mov	r1, sl
	mov	r2, r8
	ands	r1, r2
	ldrh	r2, [r5]
	ldr	r3, [pc, #0xb4]
	adds	r0, r3, #0
	ands	r0, r2
	orrs	r0, r1
	strh	r0, [r5]
	lsls	r2, r4, #0x10
	lsrs	r0, r2, #0x10
	movs	r4, #0x3f
	mov	sb, r4
	ands	r0, r4
	lsls	r0, r0, #2
	ldrb	r1, [r5, #1]
	movs	r4, #3
	adds	r6, r4, #0
	ands	r6, r1
	orrs	r6, r0
	strb	r6, [r5, #1]
	lsrs	r2, r2, #0x16
	mov	r0, r8
	ands	r2, r0
	ldrh	r1, [r5, #2]
	adds	r0, r3, #0
	ands	r0, r1
	orrs	r0, r2
	strh	r0, [r5, #2]
	ldr	r2, [sp, #0x38]
	lsls	r1, r2, #0x10
	lsrs	r0, r1, #0x10
	mov	r2, sb
	ands	r0, r2
	lsls	r0, r0, #2
	ldrb	r2, [r5, #3]
	ands	r4, r2
	orrs	r4, r0
	strb	r4, [r5, #3]
	lsrs	r1, r1, #0x16
	mov	r0, r8
	ands	r1, r0
	ldrh	r0, [r5, #4]
	ands	r3, r0
	orrs	r3, r1
	strh	r3, [r5, #4]
	mov	r0, sp
	ldrh	r1, [r0]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0x16
	lsrs	r6, r6, #2
	ldrh	r2, [r0, #2]
	ldr	r5, [pc, #0x50]
	ands	r2, r5
	lsls	r2, r2, #6
	orrs	r2, r6
	lsls	r2, r2, #0x10
	asrs	r2, r2, #0x10
	lsrs	r4, r4, #2
	ldrh	r3, [r0, #4]
	ands	r3, r5
	lsls	r3, r3, #6
	orrs	r3, r4
	lsls	r3, r3, #0x10
	asrs	r3, r3, #0x10
	adds	r0, r7, #0
	bl	func_0801FC0C
	ldr	r0, [r7, #0x14]
	ldr	r1, [r0, #0x20]
	adds	r0, r7, #0
	bl	func_080D30C8
.L080D78BE:
	ldr	r1, [sp, #0x14]
	cmp	r1, #0
	bne	.L080D7912
	mov	r2, sl
	cmp	r2, #0x19
	bne	.L080D78D8
	ldr	r0, [sp, #0x10]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r4, [pc, #0x1c]
	adds	r0, r0, r4
	bl	func_080A04C8
.L080D78D8:
	movs	r1, #0
	mov	r0, sl
	subs	r0, #0x35
	cmp	r0, #0xfe
	bhi	.L080D78F4
	mov	r1, sl
	subs	r1, #0x34
	b	.L080D7900
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x00001CD4
.L080D78F4:
	ldr	r0, [pc, #0x2c]
	add	r0, sl
	cmp	r0, #0xfe
	bhi	.L080D7900
	ldr	r1, [pc, #0x28]
	add	r1, sl
.L080D7900:
	cmp	r1, #0
	ble	.L080D7912
	ldr	r0, [sp, #0x10]
	adds	r0, #0x8c
	ldr	r0, [r0]
	ldr	r2, [pc, #0x20]
	adds	r0, r0, r2
	bl	func_0800EEAC
.L080D7912:
	add	sp, #0x18
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xFFFFFECB
	.word	0xFFFFFECC
	.word	0x00001BD8
	.size func_080D7754, .-func_080D7754

@ ------------------------------------------------------------
@ func_080D7930  @ ROM 0x0D7930  (4748 bytes, 871 ins)  [Stan: sub_080D8178 @ 080D8178]
@   refs: 0x080D8074, 0x080D87F0, 0x080D88CC, 0x080D8BC0, 0x080E4F30
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D7930
	.type func_080D7930, %function
func_080D7930:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	ldr	r4, [pc, #0x154]
	add	sp, r4
	ldr	r2, [pc, #0x154]
	add	r2, sp, r2
	str	r0, [r2]
	mov	sl, r1
	add	r0, sp, #0x10
	movs	r1, #0x1e
	movs	r2, #4
	bl	func_080091AC
	add	r6, sp, #0x34
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0x20
	bl	func_0800974C
	mov	r7, sl
	adds	r7, #0x10
	movs	r2, #0
	mov	r3, sl
	ldrh	r0, [r3, #0x10]
	movs	r1, #0x80
	orrs	r0, r1
	strh	r0, [r3, #0x10]
	movs	r4, #0x87
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r2, [r4]
	str	r2, [r4, #4]
	ldr	r0, [pc, #0x120]
	str	r0, [r4, #8]
	str	r7, [r4, #0xc]
	mov	r5, sl
	adds	r5, #0x68
	adds	r0, r5, #0
	bl	func_08008AE8
	ldr	r1, [r0, #8]
	ldr	r2, [r1, #0x10]
	adds	r1, r4, #0
	bl	func_080D30CC
	adds	r0, r5, #0
	bl	func_08008AF8
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080098B4
	movs	r1, #0x87
	lsls	r1, r1, #3
	add	r1, sp, r1
	movs	r5, #0xf2
	lsls	r5, r5, #5
	adds	r0, r5, #0
	strh	r0, [r1]
	ldrh	r0, [r4]
	mov	r2, sl
	strh	r0, [r2, #0x10]
	movs	r0, #0x3f
	strh	r0, [r1]
	mov	r1, sl
	adds	r1, #0x60
	ldrh	r0, [r4]
	strh	r0, [r1]
	mov	r5, sl
	adds	r5, #0xd0
	adds	r2, #0xc0
	ldr	r0, [pc, #0xd4]
	add	r0, sp, r0
	str	r2, [r0]
	ldr	r3, [pc, #0xd0]
	add	r3, sp, r3
	movs	r0, #0x9c
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L080D7AC0
	cmp	r1, #0
	beq	.L080D79E4
	str	r2, [r1]
.L080D79E4:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	ldr	r1, [pc, #0xb4]
	add	r1, sp, r1
	str	r7, [r1]
	adds	r6, r5, #0
	movs	r2, #0xc4
	add	r2, sl
	mov	r8, r2
	movs	r3, #0x8f
	lsls	r3, r3, #3
	add	r3, sp, r3
	movs	r4, #0xa7
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r3, [r4]
	mov	r5, sl
	adds	r5, #0xc8
	ldr	r7, [pc, #0x98]
	add	r7, sp, r7
	str	r5, [r7]
	ldr	r0, [pc, #0x94]
	add	r0, sp, r0
	ldr	r1, [pc, #0x94]
	add	r1, sp, r1
	str	r0, [r1]
	mov	r2, sl
	adds	r2, #0xcc
	movs	r3, #0xae
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r2, [r3]
	movs	r4, #0x92
	lsls	r4, r4, #3
	add	r4, sp, r4
	movs	r5, #0xa8
	lsls	r5, r5, #3
	add	r5, sp, r5
	str	r4, [r5]
	mov	r7, sl
	adds	r7, #0xa0
	ldr	r0, [pc, #0x74]
	add	r0, sp, r0
	str	r7, [r0]
	mov	r1, sl
	adds	r1, #0x8c
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, sp, r2
	str	r1, [r2]
	mov	r3, sl
	adds	r3, #0xb0
	movs	r4, #0xad
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r3, [r4]
	mov	r5, sl
	adds	r5, #0x90
	ldr	r7, [pc, #0x58]
	add	r7, sp, r7
	str	r5, [r7]
	mov	r0, sl
	adds	r0, #0xa8
	ldr	r1, [pc, #0x50]
	add	r1, sp, r1
	str	r0, [r1]
	mov	r2, sl
	adds	r2, #0x88
	ldr	r3, [pc, #0x4c]
	add	r3, sp, r3
	str	r2, [r3]
	mov	r4, sl
	adds	r4, #0x9c
	movs	r5, #0xab
	lsls	r5, r5, #3
	add	r5, sp, r5
	str	r4, [r5]
	mov	r7, sl
	adds	r7, #0xa4
	movs	r0, #0xac
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r7, [r0]
	b	.L080D7BF2
	.word	0xFA700000
	.word	0x04DCFFFF
	.word	0x4F300000
	.word	0x046C080E
	.word	0x05440000
	.word	0x056C0000
	.word	0x04840000
	.word	0x053C0000
	.word	0x055C0000
	.word	0x05540000
	.word	0x05640000
	.word	0x054C0000
	.byte	0x00
	.byte	0x00
.L080D7AC0:
	adds	r6, r1, #0
	movs	r0, #1
	ldr	r1, [pc, #0x40]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r5]
	subs	r0, r6, r0
	asrs	r4, r0, #2
	movs	r0, #0x8e
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r4, [r0]
	ldr	r2, [pc, #0x2c]
	add	r2, sp, r2
	ldr	r0, [r1]
	movs	r1, #0x8e
	lsls	r1, r1, #3
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7AEA
	adds	r1, r2, #0
.L080D7AEA:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7B0C
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080D7B10
	mov	r0, sb
	bl	func_080D3378
	b	.L080D7B10
	.word	0x00000474
.L080D7B0C:
	movs	r0, #0
	mov	sb, r0
.L080D7B10:
	adds	r7, r0, #0
	ldr	r1, [r5]
	cmp	r6, r1
	beq	.L080D7B24
	subs	r4, r6, r1
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r4, r0, r4
	b	.L080D7B26
.L080D7B24:
	adds	r4, r7, #0
.L080D7B26:
	ldr	r0, [pc, #0xfc]
	add	r0, sp, r0
	ldr	r1, [r0]
	mov	r2, sl
	adds	r2, #0x10
	ldr	r3, [pc, #0xf4]
	add	r3, sp, r3
	str	r2, [r3]
	mov	r6, sl
	adds	r6, #0xd0
	ldr	r2, [r5]
	movs	r0, #0xc4
	add	r0, sl
	mov	r8, r0
	movs	r3, #0x8f
	lsls	r3, r3, #3
	add	r3, sp, r3
	movs	r0, #0xa7
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	mov	r3, sl
	adds	r3, #0xc8
	ldr	r0, [pc, #0xd4]
	add	r0, sp, r0
	str	r3, [r0]
	ldr	r3, [pc, #0xd4]
	add	r3, sp, r3
	ldr	r0, [pc, #0xd4]
	add	r0, sp, r0
	str	r3, [r0]
	mov	r3, sl
	adds	r3, #0xcc
	movs	r0, #0xae
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	movs	r3, #0x92
	lsls	r3, r3, #3
	add	r3, sp, r3
	movs	r0, #0xa8
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	mov	r3, sl
	adds	r3, #0xa0
	ldr	r0, [pc, #0xb4]
	add	r0, sp, r0
	str	r3, [r0]
	subs	r3, #0x14
	movs	r0, #0xaa
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #0x24
	movs	r0, #0xad
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	subs	r3, #0x20
	ldr	r0, [pc, #0x9c]
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #0x18
	ldr	r0, [pc, #0x98]
	add	r0, sp, r0
	str	r3, [r0]
	subs	r3, #0x20
	ldr	r0, [pc, #0x94]
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #0x14
	movs	r0, #0xab
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	adds	r3, #8
	movs	r0, #0xac
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r3, [r0]
	cmp	r1, #0
	beq	.L080D7BDE
.L080D7BCC:
	movs	r3, #0x9c
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7BCC
.L080D7BDE:
	cmp	r2, #0
	beq	.L080D7BE8
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080D7BE8:
	mov	r1, sb
	adds	r0, r1, r7
	str	r7, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080D7BF2:
	mov	sb, r6
	movs	r0, #0x8f
	lsls	r0, r0, #3
	add	r0, sp, r0
	mov	r2, r8
	str	r2, [r0]
	movs	r3, #0xa7
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r4, [pc, #0x40]
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r4, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r4, r0
	beq	.L080D7C4C
	cmp	r4, #0
	beq	.L080D7C1A
	str	r2, [r4]
.L080D7C1A:
	ldr	r0, [r6, #4]
	adds	r0, #4
	str	r0, [r6, #4]
	b	.L080D7CEA
	.word	0x04740000
	.word	0x05440000
	.word	0x056C0000
	.word	0x04840000
	.word	0x053C0000
	.word	0x055C0000
	.word	0x05540000
	.word	0x05640000
	.word	0x054C0000
	.word	0x04E40000
	.byte	0x00
	.byte	0x00
.L080D7C4C:
	adds	r7, r4, #0
	movs	r0, #1
	movs	r1, #0x90
	lsls	r1, r1, #3
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r6]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r2, #0x90
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r0, [r1]
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7C76
	adds	r1, r2, #0
.L080D7C76:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7C98
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D7C9C
	mov	r0, r8
	bl	func_080D3378
	b	.L080D7C9C
	.word	0x0000047C
.L080D7C98:
	movs	r0, #0
	mov	r8, r0
.L080D7C9C:
	adds	r5, r0, #0
	mov	r4, sb
	ldr	r1, [r4]
	cmp	r7, r1
	beq	.L080D7CB2
	subs	r4, r7, r1
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r4, r0, r4
	b	.L080D7CB4
.L080D7CB2:
	adds	r4, r5, #0
.L080D7CB4:
	movs	r0, #0x90
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	mov	r7, sb
	ldr	r2, [r7]
	cmp	r1, #0
	beq	.L080D7CD4
.L080D7CC4:
	ldr	r3, [pc, #0x54]
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7CC4
.L080D7CD4:
	cmp	r2, #0
	beq	.L080D7CDE
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080D7CDE:
	mov	r7, r8
	adds	r0, r7, r5
	mov	r1, sb
	str	r5, [r1]
	str	r4, [r1, #4]
	str	r0, [r1, #0xc]
.L080D7CEA:
	mov	sb, r6
	ldr	r0, [pc, #0x30]
	add	r0, sp, r0
	ldr	r2, [pc, #0x30]
	add	r2, sp, r2
	ldr	r2, [r2]
	str	r2, [r0]
	ldr	r3, [pc, #0x2c]
	add	r3, sp, r3
	ldr	r3, [r3]
	movs	r4, #0x9d
	lsls	r4, r4, #3
	add	r4, sp, r4
	str	r3, [r4]
	ldr	r4, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r4, r0
	beq	.L080D7D2C
	cmp	r4, #0
	beq	.L080D7D14
	str	r2, [r4]
.L080D7D14:
	ldr	r0, [r6, #4]
	adds	r0, #4
	str	r0, [r6, #4]
	b	.L080D7DCC
	.word	0x000004E4
	.word	0x00000484
	.word	0x0000056C
	.word	0x0000053C
.L080D7D2C:
	adds	r7, r4, #0
	movs	r0, #1
	ldr	r1, [pc, #0x40]
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r6]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	movs	r0, #0x91
	lsls	r0, r0, #3
	add	r0, sp, r0
	str	r4, [r0]
	ldr	r2, [pc, #0x2c]
	add	r2, sp, r2
	ldr	r0, [r1]
	movs	r1, #0x91
	lsls	r1, r1, #3
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7D56
	adds	r1, r2, #0
.L080D7D56:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7D78
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D7D7C
	mov	r0, r8
	bl	func_080D3378
	b	.L080D7D7C
	.word	0x0000048C
.L080D7D78:
	movs	r0, #0
	mov	r8, r0
.L080D7D7C:
	adds	r5, r0, #0
	mov	r0, sb
	ldr	r1, [r0]
	cmp	r7, r1
	beq	.L080D7D94
	subs	r4, r7, r1
	adds	r0, r5, #0
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r4, r0, r4
	b	.L080D7D96
.L080D7D94:
	adds	r4, r5, #0
.L080D7D96:
	ldr	r0, [pc, #0x68]
	add	r0, sp, r0
	ldr	r1, [r0]
	mov	r3, sb
	ldr	r2, [r3]
	cmp	r1, #0
	beq	.L080D7DB6
.L080D7DA4:
	movs	r7, #0x9d
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r0, [r7]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7DA4
.L080D7DB6:
	cmp	r2, #0
	beq	.L080D7DC0
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080D7DC0:
	mov	r1, r8
	adds	r0, r1, r5
	mov	r2, sb
	str	r5, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L080D7DCC:
	adds	r5, r6, #0
	movs	r0, #0x92
	lsls	r0, r0, #3
	add	r0, sp, r0
	movs	r3, #0xae
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	str	r3, [r0]
	movs	r4, #0xa8
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	mov	sb, r4
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080D7E04
	cmp	r4, #0
	beq	.L080D7DF6
	str	r3, [r4]
.L080D7DF6:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080D7E98
	.word	0x048C0000
	.byte	0x00
	.byte	0x00
.L080D7E04:
	adds	r7, r4, #0
	movs	r0, #1
	movs	r1, #0x93
	lsls	r1, r1, #3
	add	r1, sp, r1
	str	r0, [r1]
	ldr	r0, [r5]
	subs	r0, r7, r0
	asrs	r4, r0, #2
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r2, #0x93
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r0, [r1]
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080D7E2E
	adds	r1, r2, #0
.L080D7E2E:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080D7E50
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L080D7E54
	mov	r0, r8
	bl	func_080D3378
	b	.L080D7E54
	.word	0x00000494
.L080D7E50:
	movs	r0, #0
	mov	r8, r0
.L080D7E54:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r7, r1
	beq	.L080D7E68
	subs	r4, r7, r1
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r4, r0, r4
	b	.L080D7E6A
.L080D7E68:
	adds	r4, r6, #0
.L080D7E6A:
	movs	r0, #0x93
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080D7E84
.L080D7E78:
	mov	r7, sb
	ldr	r0, [r7]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080D7E78
.L080D7E84:
	cmp	r2, #0
	beq	.L080D7E8E
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080D7E8E:
	mov	r1, r8
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080D7E98:
	movs	r0, #4
	bl	func_080005D4
	ldr	r2, [pc, #0x114]
	add	r2, sp, r2
	ldr	r1, [r2]
	bl	func_08009308
	ldr	r3, [pc, #0x10c]
	add	r3, sp, r3
	ldr	r5, [r3]
	adds	r4, r0, #0
	adds	r6, r5, #0
	ldr	r0, [r6]
	cmp	r4, r0
	beq	.L080D7EC2
	cmp	r0, #0
	beq	.L080D7EC2
	movs	r1, #3
	bl	func_0800932C
.L080D7EC2:
	str	r4, [r5]
	movs	r0, #0x68
	bl	func_080005D4
	movs	r7, #0xaa
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r1, [r7]
	bl	func_0803B244
	movs	r1, #0xad
	lsls	r1, r1, #3
	add	r1, sp, r1
	ldr	r5, [r1]
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080D7EF8
	cmp	r1, #0
	beq	.L080D7EF8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D7EF8:
	str	r4, [r5]
	ldr	r2, [pc, #0xc0]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	cmp	r0, #0x29
	bne	.L080D7FCC
	mov	r0, sl
	adds	r0, #0x94
	ldrb	r1, [r0]
	adds	r6, r0, #0
	cmp	r1, #0
	beq	.L080D7FCC
	ldr	r3, [pc, #0xac]
	add	r3, sp, r3
	ldr	r5, [r3]
	movs	r4, #0xaa
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	ldr	r1, [r4]
	ldr	r7, [pc, #0xa0]
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r2, [r7]
	movs	r4, #0x87
	lsls	r4, r4, #3
	add	r4, sp, r4
	adds	r0, r4, #0
	movs	r3, #0
	bl	func_0801F910
	ldr	r2, [r4]
	ldr	r1, [pc, #0x8c]
	add	r1, sp, r1
	ldr	r0, [pc, #0x88]
	add	r0, sp, r0
	str	r4, [r0]
	str	r2, [r1, #4]
	movs	r0, #0
	str	r0, [r4]
	adds	r4, r2, #0
	ldr	r0, [pc, #0x70]
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r1, [r0]
	cmp	r4, r1
	beq	.L080D7F68
	cmp	r1, #0
	beq	.L080D7F68
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D7F68:
	str	r4, [r5]
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080D7F82
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D7F82:
	ldr	r1, [r6]
	lsls	r1, r1, #8
	lsrs	r1, r1, #0x10
	mov	r0, sl
	adds	r0, #0x98
	movs	r2, #0
	ldrsh	r5, [r0, r2]
	adds	r0, #2
	movs	r3, #0
	ldrsh	r4, [r0, r3]
	mov	r0, sl
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080DBA68
	movs	r0, #0
	str	r0, [sp]
	mov	r0, sl
	movs	r1, #0
	adds	r2, r5, #0
	adds	r3, r4, #0
	bl	func_080DBB14
	b	.L080D803C
	.word	0x05440000
	.word	0x055C0000
	.word	0x05540000
	.word	0x05640000
	.word	0x054C0000
	.word	0x049C0000
	.byte	0x00
	.byte	0x00
.L080D7FCC:
	ldr	r4, [pc, #0x90]
	add	r4, sp, r4
	ldr	r5, [r4]
	movs	r6, #0xaa
	lsls	r6, r6, #3
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r1, [r6]
	ldr	r7, [pc, #0x84]
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r2, [r7]
	movs	r4, #0x87
	lsls	r4, r4, #3
	add	r4, sp, r4
	adds	r0, r4, #0
	movs	r3, #1
	bl	func_0801F910
	ldr	r2, [r4]
	ldr	r1, [pc, #0x70]
	add	r1, sp, r1
	ldr	r0, [pc, #0x6c]
	add	r0, sp, r0
	str	r4, [r0]
	str	r2, [r1, #4]
	movs	r0, #0
	str	r0, [r4]
	adds	r4, r2, #0
	ldr	r0, [pc, #0x58]
	add	r0, sp, r0
	ldr	r0, [r0]
	ldr	r1, [r0]
	cmp	r4, r1
	beq	.L080D8022
	cmp	r1, #0
	beq	.L080D8022
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D8022:
	str	r4, [r5]
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080D803C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080D803C:
	movs	r0, #0
	movs	r1, #0xab
	lsls	r1, r1, #3
	add	r1, sp, r1
	ldr	r1, [r1]
	str	r0, [r1]
	ldr	r2, [pc, #0x20]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	cmp	r0, #0x2e
	bls	.L080D8056
	b	.L080D879C
.L080D8056:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	lsls	r4, r4, #0x15
	movs	r0, r0
	lsls	r4, r1, #0x15
	movs	r0, r0
	lsls	r4, r4, #0x12
	movs	r0, r0
	.word	0x00000554
	.word	0x080D8074
	.word	0x080D8130
	.word	0x080D8188
	.word	0x080D837C
	.word	0x080D8322
	.word	0x080D83E4
	.word	0x080D8440
	.word	0x080D8278
	.word	0x080D82D4
	.word	0x080D849C
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D85D8
	.word	0x080D875C
	.word	0x080D875C
	.word	0x080D875C
	.word	0x080D875C
	.word	0x080D8620
	.word	0x080D8594
	.word	0x080D86F0
	.word	0x080D8594
	.word	0x080D8558
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D8594
	.word	0x080D86A8
	.word	0x080D8594
	.word	0x080D8594
	.word	0x46504910
	.word	0xF0032200
	.word	0x480FFC87
	.word	0x23DB6802
	.word	0x18D2009B
	.word	0x42402020
	.word	0x446C4C0C
	.word	0x40208824
	.word	0x43082106
	.word	0x0E000600
	.word	0x4D084909
	.word	0x882D446D
	.word	0x43014029
	.word	0x40014807
	.word	0x2001231D
	.word	0x60537010
	.word	0xE3138111
	.word	0x00000363
	.word	0x0300040C
	.word	0x000004EC
	.word	0xFFFFFF00
	.word	0xFFFFF81F
	.word	0x446E4E37
	.word	0x68306836
	.word	0x27946801
	.word	0x19C9007F
	.word	0xF7FA6809
	.word	0x200CFF95
	.word	0xFA18F728
	.word	0x91002101
	.word	0x221F2100
	.word	0xF7642300
	.word	0x4654F897
	.word	0x1C0534B4
	.word	0x1C266821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFF7EF7FA
	.word	0x20AA6025
	.word	0x446800C0
	.word	0x68016800
	.word	0x18884A23
	.word	0x07807800
	.word	0xDA092800
	.word	0x18C84B21
	.word	0x28007800
	.word	0x6830D104
	.word	0x68C96841
	.word	0xFF66F7FA
	.word	0x25006834
	.word	0x446F4F19
	.word	0x6838683F
	.word	0x31B06801
	.word	0xF7FA6809
	.word	0x0600FF5B
	.word	0xD10B2800
	.word	0x00C921AA
	.word	0x68094469
	.word	0x8A416808
	.word	0x0E890549
	.word	0x40082001
	.word	0xD0002800
	.word	0x1C2A2501
	.word	0x00DB23AA
	.word	0x681B446B
	.word	0x31106819
	.word	0x30081C20
	.word	0xFC64F764
	.word	0x24AA6830
	.word	0x446C00E4
	.word	0x68216824
	.word	0x30086889
	.word	0xFEDCF764
	.word	0x446D4D05
	.word	0x6828682D
	.word	0x0000E164
	.word	0x00000564
	.word	0x00002210
	.word	0x000034C4
	.word	0x0000055C
	.word	0x26AB2401
	.word	0x446E00F6
	.word	0x60346836
	.word	0xF7282010
	.word	0x9400F9A5
	.word	0x91012104
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FD39
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFF0AF7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFF02F7FA
	.word	0x446F4F02
	.word	0x6838683F
	.word	0x0000E130
	.word	0x0000055C
	.word	0x20AB2401
	.word	0x446800C0
	.word	0x60046800
	.word	0xF7282010
	.word	0x9400F977
	.word	0x91012105
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FD0B
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFEDCF7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFED4F7FA
	.word	0x2401E102
	.word	0x00D222AB
	.word	0x6812446A
	.word	0x20106014
	.word	0xF950F728
	.word	0x94019400
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FCE5
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFEB6F7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFEAEF7FA
	.word	0x446B4B02
	.word	0x6818681B
	.word	0x0000E0DC
	.word	0x0000055C
	.word	0x25AB2401
	.word	0x446D00ED
	.word	0x602C682D
	.word	0x446E4E15
	.word	0x68306836
	.word	0x27946801
	.word	0x19C9007F
	.word	0xF7FA6809
	.word	0x2010FE95
	.word	0xF918F728
	.word	0x21009400
	.word	0x221F9101
	.word	0xF7632300
	.word	0x4654FCAD
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE7EF7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE76F7FA
	.word	0x0000E0A4
	.word	0x00000564
	.word	0x22AB2401
	.word	0x446A00D2
	.word	0x60146812
	.word	0xF7282010
	.word	0x9400F8EF
	.word	0x91012102
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FC83
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE54F7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE4CF7FA
	.word	0x446B4B02
	.word	0x6818681B
	.word	0x0000E07A
	.word	0x0000055C
	.word	0x25AB2401
	.word	0x446D00ED
	.word	0x602C682D
	.word	0xF7282010
	.word	0x9400F8C1
	.word	0x91012103
	.word	0x221F2100
	.word	0xF7632300
	.word	0x4654FC55
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE26F7FA
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE1EF7FA
	.word	0x446E4E02
	.word	0x68306836
	.word	0x0000E04C
	.word	0x0000055C
	.word	0x27AB2006
	.word	0x446F00FF
	.word	0x6038683F
	.word	0xF7282004
	.word	0x1C06F893
	.word	0x00ED2587
	.word	0x1C28446D
	.word	0xFF54F72F
	.word	0x446C4C1F
	.word	0xF72F1C20
	.word	0x2001F927
	.word	0x95019000
	.word	0x1C309402
	.word	0x221F2100
	.word	0xF7782300
	.word	0x4654FAB9
	.word	0x1C0534AC
	.word	0x1C266820
	.word	0xD0044285
	.word	0xD0022800
	.word	0xF7782103
	.word	0x6025FAD3
	.word	0x44684811
	.word	0xF72F2102
	.word	0x2087F90F
	.word	0x446800C0
	.word	0xF72F2102
	.word	0x6830FF31
	.word	0xFAF2F778
	.word	0x490B6830
	.word	0x4B0C4A0B
	.word	0x24004D0C
	.word	0x94019500
	.word	0x94039402
	.word	0xFB38F778
	.word	0x44694909
	.word	0x68086809
	.word	0x22014908
	.word	0xF7302301
	.word	0xE12FFF0D
	.word	0x0000043C
	.word	0x080EFDF8
	.word	0x080EFE08
	.word	0x080EFE18
	.word	0x080EFE24
	.word	0x0000055C
	.word	0x00000889
	.word	0x6802481A
	.word	0x009B23DB
	.word	0x202018D2
	.word	0x249E4240
	.word	0x446C00E4
	.word	0x40208824
	.word	0x43082106
	.word	0x0E000600
	.word	0x259E4913
	.word	0x446D00ED
	.word	0x4029882D
	.word	0x48114301
	.word	0x231D4001
	.word	0x70102001
	.word	0x81116053
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A314656
	.word	0x40084809
	.word	0x46528230
	.word	0x88113260
	.word	0x40084807
	.word	0x46508010
	.word	0x8003305C
	.word	0x0000E0BF
	.word	0x0300040C
	.word	0xFFFFFF00
	.word	0xFFFFF81F
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A394657
	.word	0x40084809
	.word	0x46528238
	.word	0x88113260
	.word	0x40084807
	.word	0x46508010
	.word	0x8003305C
	.word	0x68004805
	.word	0x46513008
	.word	0x68093194
	.word	0x0000E095
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A014650
	.word	0x4008480D
	.word	0x82084651
	.word	0x32604652
	.word	0x480B8811
	.word	0x80104008
	.word	0x305C4650
	.word	0x22AA8003
	.word	0x446A00D2
	.word	0x68116812
	.word	0x18C84B06
	.word	0x06507802
	.word	0xDA092800
	.word	0x42492101
	.word	0x0000E017
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x00002C4A
	.word	0x19084C06
	.word	0x20037801
	.word	0x28034008
	.word	0x09D0D108
	.word	0x28002102
	.word	0x2101D005
	.word	0x0000E003
	.word	0x00002C48
	.word	0x48022100
	.word	0x30086800
	.word	0x0000E04D
	.word	0x0300040C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A294655
	.word	0x40084809
	.word	0x46528228
	.word	0x88113260
	.word	0x40084807
	.word	0x46508010
	.word	0x8003305C
	.word	0x68004805
	.word	0x46513008
	.word	0x68093194
	.word	0x0000E02D
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A314656
	.word	0x40084811
	.word	0x46528230
	.word	0x88113260
	.word	0x4008480F
	.word	0x46508010
	.word	0x8003305C
	.word	0x6800480D
	.word	0x32081C02
	.word	0x00FF27AA
	.word	0x683F446F
	.word	0x490A6838
	.word	0x21001840
	.word	0x28007800
	.word	0x2101D100
	.word	0xF7661C10
	.word	0x4650FEF5
	.word	0xFFD6F7FE
	.word	0x0000E028
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x00002C4C
	.word	0x31E84651
	.word	0x20012300
	.word	0x46507008
	.word	0x700330E9
	.word	0x8A114652
	.word	0x40084819
	.word	0x32608210
	.word	0x48188811
	.word	0x80104008
	.word	0x305C4650
	.word	0x48168003
	.word	0x30086800
	.word	0x31944651
	.word	0xF7667809
	.word	0x4650FECB
	.word	0xFFACF7FE
.L080D879C:
	add	r0, sp, #0x10
	bl	func_08009270
	movs	r3, #0xaa
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	ldr	r1, [r0, #0x10]
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r1, [r0]
	bl	func_080D099C
	movs	r4, #0
	ldr	r5, [pc, #0x2c]
	add	r5, sp, r5
	str	r4, [r5]
	movs	r6, #0xab
	lsls	r6, r6, #3
	add	r6, sp, r6
	ldr	r6, [r6]
	ldr	r0, [r6]
	cmp	r0, #0x1d
	bhi	.L080D88A8
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x0300040C
	.word	0x000004CC
	.word	0x000004F4
	.word	0x080D87F0
	.word	0x080D8868
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D8890
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D8890
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D8890
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x080D88A0
	.word	0x446F4F07
	.word	0x6838683F
	.word	0xFE1CF730
	.word	0x14000400
	.word	0x43014241
	.word	0x48030FC9
	.word	0x60014468
	.word	0x0000E010
	.word	0x0000055C
	.word	0x000004F4
	.word	0x4A022101
	.word	0x6011446A
	.word	0x0000E006
	.word	0x000004F4
	.word	0x4C082300
	.word	0x6023446C
.L080D88A8:
	movs	r5, #0xab
	lsls	r5, r5, #3
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r0, [r5]
	cmp	r0, #0x1d
	bls	.L080D88B8
	b	.L080D8B9C
.L080D88B8:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	lsls	r4, r6, #0x13
	movs	r0, r0
	.word	0x080D88CC
	.word	0x080D8944
	.word	0x080D8970
	.word	0x080D89D0
	.word	0x080D8944
	.word	0x080D8944
	.word	0x080D8944
	.word	0x080D89A8
	.word	0x080D8944
	.word	0x080D8970
	.word	0x080D8970
	.word	0x080D89A8
	.word	0x080D89A8
	.word	0x080D89A8
	.word	0x080D8970
	.word	0x080D8A3C
	.word	0x080D8A3C
	.word	0x080D8A3C
	.word	0x080D8A78
	.word	0x080D8B10
	.word	0x080D8B68
	.word	0x080D8A3C
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x080D8A00
	.word	0x30B44650
	.word	0x46566805
	.word	0x384C366C
	.word	0xF8CAF730
	.word	0x90006869
	.word	0x1C286ACC
	.word	0x4F03A90D
	.word	0x683A446F
	.word	0xF7FA1C33
	.word	0xE117FBB5
	.word	0x00000544
	.word	0x30B84650
	.word	0x46546805
	.word	0x3850346C
	.word	0xF8B4F730
	.word	0x90019400
	.word	0x44684806
	.word	0x90026800
	.word	0xA9041C28
	.word	0x4C04AA0D
	.word	0x6823446C
	.word	0xFA02F763
	.word	0x0000E0FE
	.word	0x0000056C
	.word	0x00000544
	.word	0x30AC4650
	.word	0x46546805
	.word	0x3844346C
	.word	0xF898F730
	.word	0x90019400
	.word	0x446E4E03
	.word	0x96026836
	.word	0xA9041C28
	.word	0x0000E095
	.word	0x0000056C
	.word	0x30AC4650
	.word	0x2D006805
	.word	0x4654D012
	.word	0x3844346C
	.word	0xF882F730
	.word	0x90019400
	.word	0x44684812
	.word	0x90026800
	.word	0xA9041C28
	.word	0x4C10AA0D
	.word	0x6823446C
	.word	0xF864F778
	.word	0x30E84650
	.word	0x28007800
	.word	0xE0C7D000
	.word	0x30B44650
	.word	0x2E006806
	.word	0xE0C1D100
	.word	0x356C4655
	.word	0xF730384C
	.word	0x6871F863
	.word	0x6ACC9000
	.word	0xA90D1C30
	.word	0x446E4E02
	.word	0xE0906832
	.word	0x0000056C
	.word	0x00000544
	.word	0x30AC4650
	.word	0x2D006805
	.word	0xE0A9D100
	.word	0x346C4654
	.word	0xF7303844
	.word	0x9400F84B
	.word	0x4F069001
	.word	0x683F446F
	.word	0x1C289702
	.word	0xAA0DA904
	.word	0x446C4C03
	.word	0xF7786823
	.word	0xE095F82D
	.word	0x0000056C
	.word	0x00000544
	.word	0x30AC4650
	.word	0x2D006805
	.word	0xE08BD100
	.word	0x8902A804
	.word	0x42402003
	.word	0x06004010
	.word	0x4B1C0E00
	.word	0x40111C19
	.word	0x20414301
	.word	0x40084240
	.word	0x0E000600
	.word	0x43014019
	.word	0x4008207F
	.word	0x43014019
	.word	0x42402021
	.word	0x06004008
	.word	0x40190E00
	.word	0x20114301
	.word	0x40084240
	.word	0x0E000600
	.word	0x43014019
	.word	0x00C02089
	.word	0xF7304468
	.word	0x4654FB8D
	.word	0x4650346C
	.word	0xF7303068
	.word	0x9400F803
	.word	0x4E089001
	.word	0x6836446E
	.word	0x1C289602
	.word	0x00C92189
	.word	0xAA0D4469
	.word	0x446F4F04
	.word	0xF777683B
	.word	0xE04BFFE3
	.word	0xFFFFFF00
	.word	0x0000056C
	.word	0x00000544
	.word	0x44694913
	.word	0x68086809
	.word	0xFCC8F730
	.word	0x14000400
	.word	0x43014241
	.word	0xDA392900
	.word	0x30E84650
	.word	0x28007800
	.word	0x4650D134
	.word	0x680630B4
	.word	0xD02F2E00
	.word	0x356C4655
	.word	0xF72F384C
	.word	0x6871FFD1
	.word	0x6ACC9000
	.word	0xA90D1C30
	.word	0x446B4B04
	.word	0x1C2B681A
	.word	0xFABCF7FA
	.word	0x0000E01E
	.word	0x0000055C
	.word	0x00000544
	.word	0x30E84650
	.word	0x28007800
	.word	0x4650D114
	.word	0x680630B4
	.word	0xD00F2E00
	.word	0x356C4655
	.word	0xF72F384C
	.word	0x6871FFB1
	.word	0x6ACC9000
	.word	0xA90D1C30
	.word	0x446E4E09
	.word	0x1C2B6832
	.word	0xFA9CF7FA
.L080D8B9C:
	movs	r7, #0xab
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r0, [r7]
	cmp	r0, #0x1d
	bls	.L080D8BAE
	bl	func_080DA29A
.L080D8BAE:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	lsls	r4, r0, #0x15
	movs	r0, r0
	.word	0x080D8BC0
	.word	0x080D8C38
	.word	0x080D94FA
	.word	0x080D9A2C
	.word	0x080D8DE4
	.word	0x080D8EBC
	.word	0x080D8F98
	.word	0x080D9168
	.word	0x080D9488
	.word	0x080D98EE
	.word	0x080D99EC
	.word	0x080D93DC
	.word	0x080D944A
	.word	0x080D9128
	.word	0x080D9088
	.word	0x080D9D38
	.word	0x080D9D4A
	.word	0x080D9D70
	.word	0x080D9D82
	.word	0x080D9E9C
	.word	0x080D9EEC
	.word	0x080D9F50
	.word	0x080D9F0C
	.word	0x080D9F2C
	.word	0x080D9F7C
	.word	0x080DA204
	.word	0x080D9F94
	.word	0x080D9FC8
	.word	0x080DA220
	.word	0x080DA250
	.word	0x080DA280
	.word	0x8885A804
	.word	0x48408801
	.word	0x60014468
	.word	0x4028200C
	.word	0xD1012800
	.word	0xFB25F001
	.word	0x30B44650
	.word	0xF7626800
	.word	0x1C06FFEB
	.word	0x44694939
	.word	0x68086809
	.word	0x6C0A6801
	.word	0xF7FA214B
	.word	0x1C03FA2F
	.word	0x68044835
	.word	0x009222DE
	.word	0x46901912
	.word	0x446F4F31
	.word	0x6838683F
	.word	0x6C0A6801
	.word	0x27B02100
	.word	0x446F00FF
	.word	0xF7FA603B
	.word	0x1C02FA1B
	.word	0x00C020B0
	.word	0x68034468
	.word	0xD0032E03
	.word	0xD0012E00
	.word	0xFAF7F001
	.word	0x21002600
	.word	0x68384647
	.word	0xD1002800
	.word	0x29002101
	.word	0x21E3D014
	.word	0x18600089
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x279AD00A
	.word	0x19E000FF
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x2601D000
	.word	0xD1012E00
	.word	0xFAD5F001
	.word	0xD00D2B00
	.word	0x49151C18
	.word	0x600A4469
	.word	0xF8CEF75F
	.word	0x4B120600
	.word	0x681A446B
	.word	0xD0012800
	.word	0xFAC5F001
	.word	0x30946950
	.word	0x1C106801
	.word	0xF9D6F7FA
	.word	0x28000600
	.word	0xF001D101
	.word	0x4806FABA
	.word	0x78414468
	.word	0x40082002
	.word	0xD0212800
	.word	0x40282008
	.word	0xD0092800
	.word	0xE03C2004
	.word	0x000004AC
	.word	0x00000564
	.word	0x0300040C
	.word	0x0000057C
	.word	0x40052004
	.word	0xD1012D00
	.word	0xFA9FF001
	.word	0x26AB2005
	.word	0x446E00F6
	.word	0x60306836
	.word	0x446F4F02
	.word	0x6838683F
	.word	0x0000E02C
	.word	0x0000055C
	.word	0x00C921AA
	.word	0x68094469
	.word	0x4A096808
	.word	0x78001880
	.word	0xD10F2800
	.word	0x40282008
	.word	0xD00B2800
	.word	0x30B44650
	.word	0x68416800
	.word	0xF7FA6949
	.word	0x2007F993
	.word	0xF908F001
	.word	0x000034C4
	.word	0x40052004
	.word	0xD1012D00
	.word	0xFA71F001
	.word	0x24AB2003
	.word	0x446C00E4
	.word	0x60206824
	.word	0x446D4D05
	.word	0x6828682D
	.word	0x22014904
	.word	0xF7302301
	.word	0xF001FAD5
	.word	0x0000FA60
	.word	0x0000055C
	.word	0x00000889
	.word	0x446E4E30
	.word	0x68306836
	.word	0xFB5EF730
	.word	0x14000400
	.word	0x43014241
	.word	0x2F000FCF
	.word	0xF001D001
	.word	0x2487FA4C
	.word	0x446C00E4
	.word	0x46802001
	.word	0x20146020
	.word	0xFBE0F727
	.word	0x00C921AA
	.word	0x68094469
	.word	0x46896809
	.word	0x00ED2589
	.word	0x1C29446D
	.word	0xC14CCC4C
	.word	0x6001491F
	.word	0x60414649
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9584469
	.word	0x4C1BC258
	.word	0x6020446C
	.word	0xF7272010
	.word	0x6822FBC3
	.word	0x602A6027
	.word	0x00C921AA
	.word	0x68094469
	.word	0x4915680B
	.word	0x602F6001
	.word	0x60836042
	.word	0x73024642
	.word	0x00DB23AC
	.word	0x681D446B
	.word	0x1C2E1C04
	.word	0x428C6831
	.word	0x2900D007
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0x602CF91F
	.word	0x00FF27AC
	.word	0x683F446F
	.word	0x21006838
	.word	0x4B066039
	.word	0x681B446B
	.word	0xE0D56018
	.word	0x0000055C
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52F4
	.word	0x000004DC
	.word	0x446C4C30
	.word	0x68206824
	.word	0xFAF2F730
	.word	0x14000400
	.word	0x43014241
	.word	0x060C0FC9
	.word	0x2F000E27
	.word	0xF001D001
	.word	0x2010F9DE
	.word	0xFB78F727
	.word	0x25AA1C06
	.word	0x446D00ED
	.word	0x682D682D
	.word	0x482446A8
	.word	0x60756030
	.word	0xF7272014
	.word	0x4922FB6B
	.word	0x71076001
	.word	0x238D1D85
	.word	0x88C2009B
	.word	0x1C214C1F
	.word	0x43194011
	.word	0x786A80C1
	.word	0x1C192303
	.word	0x70694011
	.word	0x1C21886A
	.word	0x80694011
	.word	0x400B78E9
	.word	0x88A970EB
	.word	0x80AC400C
	.word	0x60014916
	.word	0x60C14641
	.word	0x60B06107
	.word	0x22AC60F7
	.word	0x446A00D2
	.word	0x1C236814
	.word	0x428E6819
	.word	0x2900D007
	.word	0x6808D005
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0x6026F8B5
	.word	0x00E424AC
	.word	0x6824446C
	.word	0x20006821
	.word	0x4E086020
	.word	0x6836446E
	.word	0xF0016031
	.word	0x0000FC81
	.word	0x0000055C
	.word	0x080E5054
	.word	0x080E5284
	.word	0xFFFFFC00
	.word	0x080E5064
	.word	0x000004DC
	.word	0x446F4F36
	.word	0x6838683F
	.word	0xFA84F730
	.word	0x14000400
	.word	0x43014241
	.word	0x2E000FCE
	.word	0xF001D001
	.word	0x2487F972
	.word	0x446C00E4
	.word	0x60202001
	.word	0xF7272014
	.word	0x21AAFB07
	.word	0x446900C9
	.word	0x68096809
	.word	0x25894688
	.word	0x446D00ED
	.word	0xCC8C1C29
	.word	0x4926C18C
	.word	0x46416001
	.word	0x1C026041
	.word	0x21893208
	.word	0x446900C9
	.word	0xC298C998
	.word	0x446C4C21
	.word	0x200C6020
	.word	0xFAEAF727
	.word	0x60266823
	.word	0x21AA602B
	.word	0x446900C9
	.word	0x680A6809
	.word	0x6001491B
	.word	0x602E6042
	.word	0x22AC6083
	.word	0x446A00D2
	.word	0x1C046815
	.word	0x68191C2B
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF848F7FA
	.word	0x24AC602C
	.word	0x446C00E4
	.word	0x68206824
	.word	0x60212100
	.word	0x446E4E0D
	.word	0x60306836
	.word	0x44684809
	.word	0x29006801
	.word	0xF001D101
	.word	0x6808FC0F
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0xF001F82F
	.word	0x0000FC07
	.word	0x0000055C
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52D4
	.word	0x000004DC
	.word	0x34B84654
	.word	0xF7626820
	.word	0x2800FDCF
	.word	0xF001D001
	.word	0x2500F900
	.word	0x428D6821
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF7FA2103
	.word	0x6025F80D
	.word	0xF7272004
	.word	0x1C06FA8D
	.word	0x00ED2587
	.word	0x1C28446D
	.word	0xF94EF72F
	.word	0x446C4C16
	.word	0xF72E1C20
	.word	0x2001FB21
	.word	0x95019000
	.word	0x1C309402
	.word	0x221F2100
	.word	0xF7772300
	.word	0x4654FCB3
	.word	0x1C0534AC
	.word	0x1C266820
	.word	0xD0044285
	.word	0xD0022800
	.word	0xF7772103
	.word	0x6025FCCD
	.word	0x44684808
	.word	0xF72E2102
	.word	0x2087FB09
	.word	0x446800C0
	.word	0xF72F2102
	.word	0x6830F92B
	.word	0xFCE6F777
	.word	0xF000200C
	.word	0x0000FF75
	.word	0x0000043C
	.word	0x34AC4654
	.word	0xF7776820
	.word	0x2803FCC7
	.word	0xF001D001
	.word	0x6820F8B0
	.word	0x4A074906
	.word	0x4D084B07
	.word	0x95002400
	.word	0x94029401
	.word	0xF7779403
	.word	0x2006FD23
	.word	0xF88BF001
	.word	0x080EFDF8
	.word	0x080EFE08
	.word	0x080EFE18
	.word	0x080EFE24
	.word	0x446A4A11
	.word	0x68106812
	.word	0xF99CF730
	.word	0x14000400
	.word	0x43014241
	.word	0x2E000FCE
	.word	0xF001D001
	.word	0x4654F88A
	.word	0x682034AC
	.word	0xFC98F777
	.word	0xD10F2806
	.word	0x8880A804
	.word	0x40082102
	.word	0xD1012800
	.word	0xF87BF001
	.word	0xF7776820
	.word	0x200AFCAB
	.word	0xFF04F000
	.word	0x0000055C
	.word	0xF7776820
	.word	0x2802FCE1
	.word	0x2802D050
	.word	0x2801DC03
	.word	0xF001D009
	.word	0x2803F868
	.word	0xE091D100
	.word	0xD1002804
	.word	0xF001E0FC
	.word	0x4C1DF860
	.word	0x6824446C
	.word	0x491C6820
	.word	0x23012201
	.word	0xF8CAF730
	.word	0x25AB200B
	.word	0x446D00ED
	.word	0x6028682D
	.word	0x00E42487
	.word	0x2008446C
	.word	0x20146020
	.word	0xF9E6F727
	.word	0x00FF27AA
	.word	0x683F446F
	.word	0x46B8683F
	.word	0x00ED2589
	.word	0x1C29446D
	.word	0xC18CCC8C
	.word	0x6001490D
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9984469
	.word	0x4909C298
	.word	0x600E4469
	.word	0x200C6028
	.word	0xF9C8F727
	.word	0x22001C29
	.word	0xF922F762
	.word	0x0000E095
	.word	0x0000055C
	.word	0x00000889
	.word	0x080E52B4
	.word	0x00000444
	.word	0x446B4B20
	.word	0x6818681B
	.word	0x2201491F
	.word	0xF7302301
	.word	0x200BF887
	.word	0x00E424AB
	.word	0x6824446C
	.word	0x24876020
	.word	0x446C00E4
	.word	0x60202008
	.word	0xF7272014
	.word	0x25AAF9A3
	.word	0x446D00ED
	.word	0x682D682D
	.word	0x258946A8
	.word	0x446D00ED
	.word	0xCC8C1C29
	.word	0x4911C18C
	.word	0x46446001
	.word	0x1C026044
	.word	0x21893208
	.word	0x446900C9
	.word	0xC298C998
	.word	0x4469490C
	.word	0x6028600E
	.word	0xF727200C
	.word	0x1C29F985
	.word	0xF7622201
	.word	0x26ACF8DF
	.word	0x446E00F6
	.word	0x1C046835
	.word	0x68391C2F
	.word	0x0000E052
	.word	0x0000055C
	.word	0x00000889
	.word	0x080E52B4
	.word	0x00000444
	.word	0x44694931
	.word	0x68086809
	.word	0x22014930
	.word	0xF7302301
	.word	0x200BF83D
	.word	0x00D222AB
	.word	0x6812446A
	.word	0x24876010
	.word	0x446C00E4
	.word	0x60202008
	.word	0xF7272014
	.word	0x23AAF959
	.word	0x446B00DB
	.word	0x681B681B
	.word	0x25894698
	.word	0x446D00ED
	.word	0xCC8C1C29
	.word	0x4922C18C
	.word	0x46446001
	.word	0x1C026044
	.word	0x21893208
	.word	0x446900C9
	.word	0xC298C998
	.word	0x446C4C1D
	.word	0x20106020
	.word	0xF93CF727
	.word	0x60266822
	.word	0x27AA602A
	.word	0x446F00FF
	.word	0x683B683F
	.word	0x49172488
	.word	0x602E6001
	.word	0x60836042
	.word	0x21AC60C4
	.word	0x446900C9
	.word	0x1C04680D
	.word	0x68111C2A
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFE98F7F9
	.word	0x480A602C
	.word	0x68014468
	.word	0xD1012900
	.word	0xFF77F000
	.word	0x68826808
	.word	0x21031C08
	.word	0xFE8AF7F9
	.word	0xFF6FF000
	.word	0x0000055C
	.word	0x00000889
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E5194
	.word	0xF7776820
	.word	0x200AFB95
	.word	0xFDEEF000
	.word	0x34AC4654
	.word	0xF7776820
	.word	0x2800FB6D
	.word	0xF000D001
	.word	0x2500FF56
	.word	0x42856820
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFB4CF777
	.word	0x20106025
	.word	0xF8E6F727
	.word	0x91002101
	.word	0x91012106
	.word	0x221F2100
	.word	0xF7622300
	.word	0x4654FC79
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFE4AF7F9
	.word	0x68386025
	.word	0x68C96841
	.word	0xFE42F7F9
	.word	0xF0002001
	.word	0x4D0DFD6B
	.word	0x682D446D
	.word	0xF7306828
	.word	0x0400F82B
	.word	0x42411400
	.word	0x0FC94301
	.word	0xD0012900
	.word	0xFF19F000
	.word	0x00F626AC
	.word	0x6836446E
	.word	0x60316830
	.word	0x44694903
	.word	0x60086809
	.word	0xFA00F001
	.word	0x0000055C
	.word	0x000004DC
	.word	0x34B44654
	.word	0xF7626820
	.word	0x2800FBCF
	.word	0xF000D001
	.word	0x2500FF00
	.word	0x428D6821
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF7F92103
	.word	0x6025FE0D
	.word	0xF7272010
	.word	0x2101F88D
	.word	0x21009100
	.word	0x221F9101
	.word	0xF7622300
	.word	0x4654FC21
	.word	0x1C0534B8
	.word	0x1C276821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFDF2F7F9
	.word	0x68386025
	.word	0x68C96841
	.word	0xFDEAF7F9
	.word	0xF0002001
	.word	0x4654FECB
	.word	0x682034B8
	.word	0xFB96F762
	.word	0x28031C27
	.word	0xF000D001
	.word	0xA804FEC6
	.word	0x20018882
	.word	0x28004010
	.word	0xE1D9D100
	.word	0x259F2300
	.word	0x446D00ED
	.word	0x6820602B
	.word	0xFED4F762
	.word	0xD9002806
	.word	0x0080E1B2
	.word	0x18404901
	.word	0x46876800
	.word	0x080D9540
	.word	0x080D955C
	.word	0x080D97C8
	.word	0x080D95D0
	.word	0x080D9670
	.word	0x080D96E4
	.word	0x080D975C
	.word	0x080D9878
	.word	0x00E42487
	.word	0x2002446C
	.word	0x20146020
	.word	0xF834F727
	.word	0x00F626AA
	.word	0x6836446E
	.word	0x46B06836
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001490F
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C0BC238
	.word	0x6020446C
	.word	0xF727200C
	.word	0x6825F817
	.word	0x60232300
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680A6809
	.word	0x60014904
	.word	0x60336042
	.word	0xE1346085
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E5294
	.word	0xF7262010
	.word	0x1C06FFFF
	.word	0x00E424AA
	.word	0x6824446C
	.word	0x46A06824
	.word	0x46A92501
	.word	0x6030481D
	.word	0x20146074
	.word	0xFFF0F726
	.word	0x6001491B
	.word	0x71012100
	.word	0x238D1D85
	.word	0x88C2009B
	.word	0x1C214C18
	.word	0x43194011
	.word	0x786A80C1
	.word	0x1C192303
	.word	0x70694011
	.word	0x1C21886A
	.word	0x80694011
	.word	0x400B78E9
	.word	0x88A970EB
	.word	0x80AC400C
	.word	0x6001490F
	.word	0x60C14641
	.word	0x6102464A
	.word	0x60F260B0
	.word	0x00DB23AC
	.word	0x681C446B
	.word	0x68291C25
	.word	0xD007428E
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFD38F7F9
	.word	0xE11B6026
	.word	0x080E5054
	.word	0x080E5284
	.word	0xFFFFFC00
	.word	0x080E5064
	.word	0x00E42487
	.word	0x2005446C
	.word	0x20146020
	.word	0xFFAAF726
	.word	0x00F626AA
	.word	0x6836446E
	.word	0x46B06836
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001490F
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C0BC238
	.word	0x6020446C
	.word	0xF726200C
	.word	0x6825FF8D
	.word	0x60232300
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680A6809
	.word	0x60014904
	.word	0x60336042
	.word	0xE0AA6085
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52D4
	.word	0x00E42487
	.word	0x2006446C
	.word	0x20146020
	.word	0xFF70F726
	.word	0x00ED25AA
	.word	0x682D446D
	.word	0x46A8682D
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x60014910
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C0CC238
	.word	0x6020446C
	.word	0xF7262010
	.word	0x6825FF53
	.word	0x60222200
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680B6809
	.word	0x60014905
	.word	0x60456032
	.word	0x73026083
	.word	0x0000E06F
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52F4
	.word	0x00E42487
	.word	0x2007446C
	.word	0x20146020
	.word	0xFF34F726
	.word	0x00ED25AA
	.word	0x682D446D
	.word	0x46A8682D
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001490D
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C09C238
	.word	0x6020446C
	.word	0xF726200C
	.word	0x6825FF17
	.word	0x60222200
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680B6809
	.word	0xE0344902
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E52E4
	.word	0x00E42487
	.word	0x2003446C
	.word	0x20146020
	.word	0xFEFEF726
	.word	0x00ED25AA
	.word	0x682D446D
	.word	0x46A8682D
	.word	0x00F62689
	.word	0x1C31446E
	.word	0xC12CCC2C
	.word	0x6001491E
	.word	0x60414641
	.word	0x32081C02
	.word	0x00C92189
	.word	0xC9384469
	.word	0x4C1AC238
	.word	0x6020446C
	.word	0xF726200C
	.word	0x6825FEE1
	.word	0x60222200
	.word	0x21AA6035
	.word	0x446900C9
	.word	0x680B6809
	.word	0x60014913
	.word	0x60456032
	.word	0x22AC6083
	.word	0x446A00D2
	.word	0x1C046815
	.word	0x68191C2B
	.word	0xD007428C
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFC3EF7F9
	.word	0x4807602C
	.word	0x68014468
	.word	0xD01D2900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFC32F7F9
	.word	0x0000E016
	.word	0x080E52B4
	.word	0x00000444
	.word	0x080E5134
	.word	0x259F2401
	.word	0x446D00ED
	.word	0x6838602C
	.word	0x69496841
	.word	0xFC1EF7F9
	.word	0x26AB200D
	.word	0x446E00F6
	.word	0x60306836
	.word	0x00C0209F
	.word	0x68004468
	.word	0xD0012800
	.word	0xFCF9F000
	.word	0xF7626838
	.word	0x4906FD15
	.word	0x68094469
	.word	0x49056808
	.word	0x23012201
	.word	0xFD60F72F
	.word	0xF0002009
	.word	0x0000FCE5
	.word	0x0000055C
	.word	0x00000889
	.word	0x0FC90711
	.word	0x0FC00790
	.word	0xD10142C1
	.word	0xFCDDF000
	.word	0x68416820
	.word	0xF7F96949
	.word	0x2008FBEF
	.word	0x4654E364
	.word	0x682034B8
	.word	0xF99CF762
	.word	0xD0012800
	.word	0xFCCDF000
	.word	0x68212500
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFBDAF7F9
	.word	0x200C6025
	.word	0xFE5AF726
	.word	0x91002101
	.word	0x221F2100
	.word	0xF7622300
	.word	0x4654FCD9
	.word	0x1C0534B4
	.word	0x1C266821
	.word	0xD007428D
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xFBC0F7F9
	.word	0x24AA6025
	.word	0x446C00E4
	.word	0x68216824
	.word	0x19484D21
	.word	0x07807800
	.word	0xDA092800
	.word	0x19C84F1F
	.word	0x28007800
	.word	0x6830D104
	.word	0x68C96841
	.word	0xFBA8F7F9
	.word	0x25006834
	.word	0x4469491A
	.word	0x68086809
	.word	0x31B06801
	.word	0xF7F96809
	.word	0x0600FB9D
	.word	0xD10B2800
	.word	0x00D222AA
	.word	0x6812446A
	.word	0x8A416810
	.word	0x0E890549
	.word	0x40082001
	.word	0xD0002800
	.word	0x1C2A2501
	.word	0x00DB23AA
	.word	0x681B446B
	.word	0x31106819
	.word	0x30081C20
	.word	0xF8A6F763
	.word	0x30B44650
	.word	0x24AA6800
	.word	0x446C00E4
	.word	0x68216824
	.word	0x30086889
	.word	0xFB1CF763
	.word	0xE2B12000
	.word	0x00002210
	.word	0x000034C4
	.word	0x00000564
	.word	0x446E4E0D
	.word	0x68306836
	.word	0xFD5AF72F
	.word	0x14000400
	.word	0x43014241
	.word	0x29000FC9
	.word	0xF000D001
	.word	0x27ACFC48
	.word	0x446F00FF
	.word	0x6838683F
	.word	0x4B046039
	.word	0x681B446B
	.word	0xF0006018
	.word	0x0000FF2F
	.word	0x0000055C
	.word	0x000004DC
	.word	0x68214C30
	.word	0x30081C08
	.word	0x00AD25D5
	.word	0x68091949
	.word	0xF7F968C9
	.word	0x2800FB43
	.word	0xF000D001
	.word	0x6824FC28
	.word	0x00B626DE
	.word	0x220019A5
	.word	0x68282100
	.word	0xD1002800
	.word	0x29002101
	.word	0x27E3D014
	.word	0x19E000BF
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x219AD00A
	.word	0x186000C9
	.word	0x68002100
	.word	0xD1002800
	.word	0x29002101
	.word	0x2201D000
	.word	0x2B001C13
	.word	0xE0C3D000
	.word	0x68282100
	.word	0xD1002800
	.word	0x29002101
	.word	0x1D2FD12A
	.word	0x68AA6869
	.word	0x446B4B12
	.word	0x605A6019
	.word	0x46A04C0F
	.word	0x00DB2396
	.word	0x2800446B
	.word	0x00C0D013
	.word	0x18283004
	.word	0x310C1C29
	.word	0xD0094281
	.word	0x1B801C0E
	.word	0x2A0010C2
	.word	0xCE03DD04
	.word	0x3A01C703
	.word	0xDCFA2A00
	.word	0x38016828
	.word	0x20966028
	.word	0x446800C0
	.word	0xE0344E01
	.word	0x0300040C
	.word	0x000004FC
	.word	0x34141C2C
	.word	0x69682100
	.word	0xD1002800
	.word	0x29002101
	.word	0x1C2FD132
	.word	0x69A93718
	.word	0x4B1569EA
	.word	0x6019446B
	.word	0x1C26605A
	.word	0x46A04C13
	.word	0x00DB2396
	.word	0x2800446B
	.word	0x00C0D013
	.word	0x18313004
	.word	0x30201C28
	.word	0xD0094288
	.word	0x1B481C05
	.word	0x2A0010C2
	.word	0xCD03DD04
	.word	0x3A01C703
	.word	0xDCFA2A00
	.word	0x38016830
	.word	0x20966030
	.word	0x446800C0
	.word	0x446E4E03
	.word	0x68766835
	.word	0x60466005
	.word	0x0000E04D
	.word	0x00000504
	.word	0x0300040C
	.word	0x007F27AC
	.word	0x210019EE
	.word	0x28006830
	.word	0x2101D100
	.word	0xD1332900
	.word	0x004921AE
	.word	0x6821186C
	.word	0x4B156862
	.word	0x6019446B
	.word	0x4F14605A
	.word	0x239646B8
	.word	0x446B00DB
	.word	0xD0152800
	.word	0x300400C0
	.word	0x22B21831
	.word	0x18A80052
	.word	0xD00A4288
	.word	0x1C271C05
	.word	0x10C21B48
	.word	0xDD042A00
	.word	0xC703CD03
	.word	0x2A003A01
	.word	0x6830DCFA
	.word	0x60303801
	.word	0x00C02096
	.word	0x4D034468
	.word	0x682C446D
	.word	0x6004686D
	.word	0xE00E6045
	.word	0x0000050C
	.word	0x0300040C
	.word	0x00C92196
	.word	0x20964469
	.word	0x446800C0
	.word	0x604B6003
	.word	0x46B04E06
	.word	0x46471C0B
	.word	0x30086838
	.word	0x00C92196
	.word	0x68094469
	.word	0xF765685A
	.word	0xE340FC6B
	.word	0x0300040C
	.word	0x34AC4654
	.word	0x28006820
	.word	0x2500D006
	.word	0xD0024285
	.word	0xF7762103
	.word	0x6025FF33
	.word	0x34F04654
	.word	0x68202500
	.word	0xD0014285
	.word	0xFCE2F726
	.word	0x49396025
	.word	0x68094469
	.word	0x68016808
	.word	0x00522294
	.word	0x68091889
	.word	0xFA36F7F9
	.word	0x30B44650
	.word	0x1C066801
	.word	0xD1172900
	.word	0xF726200C
	.word	0x2101FCB3
	.word	0x21009100
	.word	0x2300221F
	.word	0xFB32F762
	.word	0x1C041C35
	.word	0x428C6831
	.word	0x2900D007
	.word	0x6848D005
	.word	0x1C086882
	.word	0xF7F92103
	.word	0x602CFA1B
	.word	0x00DB23AA
	.word	0x681B446B
	.word	0x4C236819
	.word	0x78001908
	.word	0x28000780
	.word	0x4D21DA09
	.word	0x78001948
	.word	0xD1042800
	.word	0x68416830
	.word	0xF7F96909
	.word	0x6834FA03
	.word	0x4E192500
	.word	0x6836446E
	.word	0x68016830
	.word	0x680931B0
	.word	0xF9F8F7F9
	.word	0x28000600
	.word	0x27AAD10B
	.word	0x446F00FF
	.word	0x6838683F
	.word	0x05498A41
	.word	0x20010E89
	.word	0x28004008
	.word	0x2501D000
	.word	0x20AA1C2A
	.word	0x446800C0
	.word	0x68016800
	.word	0x1C203110
	.word	0xF7623008
	.word	0x4650FF01
	.word	0x680030B4
	.word	0x00D222AA
	.word	0x6812446A
	.word	0x68896811
	.word	0xF7633008
	.word	0x2000F977
	.word	0x0000E146
	.word	0x00000564
	.word	0x00002210
	.word	0x000034C4
	.word	0x30AC4650
	.word	0xF7766800
	.word	0x2803FEBF
	.word	0xE2A8D000
	.word	0x4654E0E9
	.word	0x682034AC
	.word	0xFEB6F776
	.word	0xD0002800
	.word	0x2500E29F
	.word	0x42856820
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFE96F776
	.word	0xE0E86025
	.word	0x30AC4650
	.word	0xF7766800
	.word	0x2803FEA3
	.word	0xE28CD000
	.word	0xA804E25C
	.word	0x46508904
	.word	0x680030AC
	.word	0xFE98F776
	.word	0xD9002806
	.word	0x0080E281
	.word	0x18404901
	.word	0x46876800
	.word	0x080D9DA4
	.word	0x080D9DC0
	.word	0x080D9DC0
	.word	0x080D9DC0
	.word	0x080D9DC0
	.word	0x080D9DE0
	.word	0x080D9DE0
	.word	0x080D9DC0
	.word	0x27AB2002
	.word	0x446F00FF
	.word	0x6038683F
	.word	0x68004803
	.word	0x21043008
	.word	0xFBAAF765
	.word	0x0000E25F
	.word	0x0300040C
	.word	0x1C202102
	.word	0x28004008
	.word	0x20ABD00E
	.word	0x446800C0
	.word	0x60016800
	.word	0x68004803
	.word	0x21053008
	.word	0xFB96F765
	.word	0x0000E24B
	.word	0x0300040C
	.word	0x40202040
	.word	0xD00D2800
	.word	0x00D222AB
	.word	0x6812446A
	.word	0x48036011
	.word	0x30086800
	.word	0xF7652100
	.word	0xE238FB83
	.word	0x0300040C
	.word	0x40202080
	.word	0xD00D2800
	.word	0x00DB23AB
	.word	0x681B446B
	.word	0x48036019
	.word	0x30086800
	.word	0xF7652101
	.word	0xE226FB71
	.word	0x0300040C
	.word	0x40202020
	.word	0xD00D2800
	.word	0x00E424AB
	.word	0x6824446C
	.word	0x48036021
	.word	0x30086800
	.word	0xF7652102
	.word	0xE214FB5F
	.word	0x0300040C
	.word	0x40042010
	.word	0xD1002C00
	.word	0x25ABE20D
	.word	0x446D00ED
	.word	0x6029682D
	.word	0x68004803
	.word	0x21033008
	.word	0xFB4CF765
	.word	0x0000E201
	.word	0x0300040C
	.word	0x446E4E10
	.word	0x68306836
	.word	0xFB02F72F
	.word	0x14000400
	.word	0x43014241
	.word	0x2B000FCB
	.word	0xE1F0D000
	.word	0x31E84651
	.word	0x70082001
	.word	0x8A394657
	.word	0x40084807
	.word	0x46528238
	.word	0x88113260
	.word	0x40084805
	.word	0x46508010
	.word	0x8003305C
	.word	0x0000E1C6
	.word	0x0000055C
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x446A4A06
	.word	0x68106812
	.word	0xFADAF72F
	.word	0x14000400
	.word	0x43014241
	.word	0xDA002900
	.word	0xE056E1C9
	.word	0x0000055C
	.word	0x31E04651
	.word	0x38018808
	.word	0x04008008
	.word	0xD0002800
	.word	0x2002E1BD
	.size func_080D7930, .-func_080D7930

@ ------------------------------------------------------------
@ func_080D9F20  @ ROM 0x0D9F20  (2426 bytes, 697 ins)  [Stan: sub_080DA76C @ 080DA76C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080D9F20
	.type func_080D9F20, %function
func_080D9F20:
	movs	r4, #0xab
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	str	r0, [r4]
	b	.L080DA29A
	.word	0x34E44654
	.word	0xF7586820
	.word	0x0600F8E7
	.word	0xD1002800
	.word	0x2000E1AD
	.word	0x20026020
	.word	0x00ED25AB
	.word	0x682D446D
	.word	0xE1A46028
	.word	0x35AC4655
	.word	0xF7766828
	.word	0x2806FDB3
	.word	0xE19CD100
	.word	0x68044805
	.word	0x68283408
	.word	0xFE08F776
	.word	0x1C201C01
	.word	0xFADCF765
	.word	0x0000E162
	.word	0x0300040C
	.word	0x446F4F04
	.word	0x6838683F
	.word	0x6A896801
	.word	0xF89EF7F9
	.word	0x0000E16B
	.word	0x00000564
	.word	0x446A4A0B
	.word	0x68106812
	.word	0x6C0A6801
	.word	0xF7F92100
	.word	0x6941F893
	.word	0xF7F96BC9
	.word	0x0600F88D
	.word	0xD0002800
	.word	0x2002E171
	.word	0x00DB23AB
	.word	0x681B446B
	.word	0xE16A6018
	.word	0x00000564
	.word	0x30EF4650
	.word	0x24AF7801
	.word	0x446C00E4
	.word	0x29786020
	.word	0x3805D120
	.word	0x70032300
	.word	0x8A294655
	.word	0x4008480C
	.word	0x22878228
	.word	0x446A00D2
	.word	0x8010203F
	.word	0x31604651
	.word	0x00F62687
	.word	0x8830446E
	.word	0x80138008
	.word	0x88303102
	.word	0x20028008
	.word	0x00FF27AB
	.word	0x683F446F
	.word	0xE1406038
	.word	0x0000FEFF
	.word	0x30EC4650
	.word	0x46D08801
	.word	0x00C02087
	.word	0x4A134468
	.word	0xF72E2302
	.word	0x2087FF9B
	.word	0x446800C0
	.word	0x44694910
	.word	0x46526008
	.word	0x68D06851
	.word	0xD01B4281
	.word	0xD0072900
	.word	0x21871C08
	.word	0x446900C9
	.word	0xC038C938
	.word	0x60016809
	.word	0x68704656
	.word	0x60703010
	.word	0x27A93662
	.word	0x446F00FF
	.word	0x20EE603E
	.word	0x46814450
	.word	0x0000E09D
	.word	0x05000002
	.word	0x00000514
	.word	0x446A4A15
	.word	0x20016011
	.word	0x44694914
	.word	0x46536008
	.word	0x68146818
	.word	0x11041A20
	.word	0x00C02097
	.word	0x60044468
	.word	0x446A4A0E
	.word	0x21976808
	.word	0x446900C9
	.word	0xD2004284
	.word	0x68081C11
	.word	0x28001820
	.word	0x0104D012
	.word	0xF7F51C20
	.word	0x25B1FCDD
	.word	0x446D00ED
	.word	0x2800602C
	.word	0x1C20D10D
	.word	0xF952F7F9
	.word	0x0000E009
	.word	0x00000584
	.word	0x000004BC
	.word	0x26B12000
	.word	0x446E00F6
	.word	0x1C056030
	.word	0x46471C2C
	.word	0x1C23683A
	.word	0x30624650
	.word	0x00C921A9
	.word	0x60084469
	.word	0x445525EE
	.word	0x4E1346A9
	.word	0x6836446E
	.word	0xD00E42B2
	.word	0xD0052B00
	.word	0x1C111C18
	.word	0xC0E0C9E0
	.word	0x60016809
	.word	0x33103210
	.word	0x446F4F0B
	.word	0x42BA683F
	.word	0x1C1DD1F0
	.word	0x44684809
	.word	0x28016800
	.word	0x2D00D112
	.word	0x1C28D007
	.word	0x446A4A06
	.word	0xC9C86811
	.word	0x6809C0C8
	.word	0x35106001
	.word	0x0000E019
	.word	0x00000584
	.word	0x000004BC
	.word	0x00000514
	.word	0x1C2A1C03
	.word	0xD00D2B00
	.word	0xD0072A00
	.word	0x4D231C10
	.word	0x6829446D
	.word	0xC0E0C9E0
	.word	0x60016809
	.word	0x32103B01
	.word	0xD1F12B00
	.word	0x46461C15
	.word	0x68306872
	.word	0x42901C01
	.word	0x3110D002
	.word	0xD1FC4291
	.word	0xD0012800
	.word	0xFCA2F7F5
	.word	0x00FF27B1
	.word	0x683F446F
	.word	0x46411938
	.word	0x604D600C
	.word	0x491360C8
	.word	0x00D222AF
	.word	0x6812446A
	.word	0x18407810
	.word	0x464B7800
	.word	0x22877018
	.word	0x446A00D2
	.word	0x24807818
	.word	0x1C210164
	.word	0x80101840
	.word	0x00ED2587
	.word	0x8828446D
	.word	0x00F626A9
	.word	0x6836446E
	.word	0x27AF8030
	.word	0x446F00FF
	.word	0x7838683F
	.word	0x70383001
	.word	0x0000E04F
	.word	0x00000514
	.word	0x080EFE2B
	.word	0x00D222AC
	.word	0x6812446A
	.word	0x20006811
	.word	0x4C026010
	.word	0x6824446C
	.word	0xE3316021
	.word	0x000004DC
	.word	0x446D4D0A
	.word	0x6828682D
	.word	0x6C0A6801
	.word	0xF7F8215D
	.word	0xF75EFF4D
	.word	0x0600F9B5
	.word	0xD12E2800
	.word	0x26AB2002
	.word	0x446E00F6
	.word	0x60306836
	.word	0x0000E027
	.word	0x00000564
	.word	0x446F4F0A
	.word	0x6838683F
	.word	0x6C0A6801
	.word	0xF7F8215D
	.word	0xF75EFF35
	.word	0x0600F983
	.word	0xD0162800
	.word	0x21AB2002
	.word	0x446900C9
	.word	0x60086809
	.word	0x0000E00F
	.word	0x00000564
	.word	0x30BC4650
	.word	0xFD28F72E
	.word	0x28000600
	.word	0x2002D105
	.word	0x00D222AB
	.word	0x6812446A
	.byte	0x10
	.byte	0x60
.L080DA29A:
	ldr	r3, [pc, #0x98]
	add	r3, sp, r3
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L080DA2C4
	movs	r1, #0x98
	lsls	r1, r1, #3
	add	r1, sp, r1
	movs	r0, #0x98
	lsls	r0, r0, #3
	add	r0, sp, r0
	add	r4, sp, #0x10
	str	r4, [r0]
	ldr	r5, [pc, #0x80]
	add	r5, sp, r5
	ldr	r5, [r5]
	ldr	r0, [r5]
	ldr	r2, [r0]
	ldr	r2, [r2, #0xc]
	bl	func_080D30CC
.L080DA2C4:
	mov	r0, sl
	adds	r0, #0xe8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080DA2D0
	b	.L080DA474
.L080DA2D0:
	mov	r0, sl
	adds	r0, #0xe9
	ldrb	r0, [r0]
	ldr	r1, [pc, #0x64]
	cmp	r0, #0
	beq	.L080DA2DE
	movs	r1, #0
.L080DA2DE:
	mov	r8, sl
	movs	r0, #0x87
	lsls	r0, r0, #3
	add	r0, sp, r0
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	movs	r3, #2
	bl	func_08008F68
	movs	r6, #0x87
	lsls	r6, r6, #3
	add	r6, sp, r6
	movs	r7, #0xa3
	lsls	r7, r7, #3
	add	r7, sp, r7
	str	r6, [r7]
	mov	r0, sl
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #0xc]
	cmp	r1, r0
	beq	.L080DA344
	cmp	r1, #0
	beq	.L080DA31E
	adds	r0, r1, #0
	movs	r2, #0xa3
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r1, [r2]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA31E:
	mov	r6, sl
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	adds	r6, #0xb4
	mov	r7, sl
	adds	r7, #0xea
	ldr	r0, [pc, #0x10]
	add	r0, sp, r0
	str	r7, [r0]
	b	.L080DA4AC
	.word	0x000004F4
	.word	0x00000564
	.word	0x0000FFFF
	.word	0x00000574
.L080DA344:
	movs	r2, #0xb1
	lsls	r2, r2, #3
	add	r2, sp, r2
	str	r1, [r2]
	movs	r0, #1
	movs	r1, #0x99
	lsls	r1, r1, #3
	add	r1, sp, r1
	str	r0, [r1]
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r4, [r2]
	subs	r0, r4, r0
	asrs	r4, r0, #4
	ldr	r0, [pc, #0x34]
	add	r0, sp, r0
	str	r4, [r0]
	movs	r2, #0x99
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r0, [r1]
	ldr	r1, [pc, #0x28]
	add	r1, sp, r1
	cmp	r4, r0
	bhs	.L080DA378
	adds	r1, r2, #0
.L080DA378:
	ldr	r0, [r1]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DA39C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DA3A0
	mov	r0, sb
	bl	func_080D3378
	b	.L080DA3A0
	.word	0x04C40000
	.byte	0x00
	.byte	0x00
.L080DA39C:
	movs	r0, #0
	mov	sb, r0
.L080DA3A0:
	adds	r5, r0, #0
	ldr	r6, [pc, #0x6c]
	add	r6, sp, r6
	str	r5, [r6]
	mov	r7, r8
	ldr	r2, [r7]
	adds	r3, r5, #0
	mov	r6, sl
	adds	r6, #0xb4
	mov	r0, sl
	adds	r0, #0xea
	ldr	r1, [pc, #0x5c]
	add	r1, sp, r1
	str	r0, [r1]
	movs	r4, #0xb1
	lsls	r4, r4, #3
	add	r4, sp, r4
	ldr	r4, [r4]
	cmp	r2, r4
	beq	.L080DA3E8
.L080DA3C8:
	cmp	r3, #0
	beq	.L080DA3D8
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA3D8:
	adds	r2, #0x10
	adds	r3, #0x10
	movs	r5, #0xb1
	lsls	r5, r5, #3
	add	r5, sp, r5
	ldr	r5, [r5]
	cmp	r2, r5
	bne	.L080DA3C8
.L080DA3E8:
	adds	r5, r3, #0
	movs	r0, #0x99
	lsls	r0, r0, #3
	add	r0, sp, r0
	ldr	r0, [r0]
	cmp	r0, #1
	bne	.L080DA418
	cmp	r5, #0
	beq	.L080DA40C
	adds	r0, r5, #0
	movs	r7, #0xa3
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r1, [r7]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA40C:
	adds	r5, #0x10
	b	.L080DA440
	.word	0x0000058C
	.word	0x00000574
.L080DA418:
	adds	r3, r0, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L080DA43E
.L080DA420:
	cmp	r2, #0
	beq	.L080DA436
	adds	r0, r2, #0
	movs	r5, #0xa3
	lsls	r5, r5, #3
	add	r5, sp, r5
	ldr	r1, [r5]
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DA436:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L080DA420
.L080DA43E:
	adds	r5, r2, #0
.L080DA440:
	mov	r7, r8
	ldr	r2, [r7, #4]
	ldr	r0, [r7]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080DA452
.L080DA44C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080DA44C
.L080DA452:
	cmp	r0, #0
	beq	.L080DA45A
	bl	func_080CFAE4
.L080DA45A:
	ldr	r1, [pc, #0x14]
	add	r1, sp, r1
	ldr	r0, [r1]
	add	r0, sb
	ldr	r2, [r1]
	mov	r3, r8
	str	r2, [r3]
	str	r5, [r3, #4]
	str	r0, [r3, #0xc]
	b	.L080DA4AC
	.word	0x058C0000
	.byte	0x00
	.byte	0x00
.L080DA474:
	mov	r0, sl
	adds	r0, #0x6c
	movs	r1, #0x87
	lsls	r1, r1, #3
	add	r1, sp, r1
	mov	r4, sl
	str	r4, [r1]
	ldr	r5, [pc, #0x16c]
	add	r5, sp, r5
	ldr	r5, [r5]
	str	r5, [r1, #4]
	add	r6, sp, #0x34
	str	r6, [r1, #8]
	str	r0, [r1, #0xc]
	ldr	r7, [pc, #0x160]
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r0, [r7]
	ldr	r2, [r0]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	mov	r6, sl
	adds	r6, #0xb4
	adds	r4, #0xea
	ldr	r0, [pc, #0x150]
	add	r0, sp, r0
	str	r4, [r0]
.L080DA4AC:
	ldr	r1, [r6]
	mov	r8, r1
	cmp	r1, #0
	bne	.L080DA4B6
	b	.L080DA644
.L080DA4B6:
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r5, [r2]
	movs	r3, #0x10
	adds	r3, r3, r5
	mov	sb, r3
	ldr	r7, [pc, #0x134]
	add	r7, sp, r7
	ldr	r0, [r7]
	lsls	r0, r0, #5
	ldr	r1, [r5, #0x10]
	lsls	r4, r1, #5
	lsrs	r0, r0, #0x1a
	lsrs	r1, r4, #0x1a
	cmp	r0, r1
	beq	.L080DA5B6
	adds	r0, r1, #0
	movs	r1, #0xa
	bl	func_080D0706
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080DA5A2
	lsrs	r0, r4, #0x1a
	movs	r1, #0xa
	bl	func_080D0692
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	lsls	r1, r0, #2
	adds	r1, r1, r0
	lsls	r1, r1, #1
	mov	r0, r8
	adds	r0, #8
	bl	func_0803CFB4
	ldr	r1, [r7]
	lsls	r1, r1, #0xb
	ldr	r0, [r5, #0x10]
	lsls	r2, r0, #0xb
	lsrs	r1, r1, #0x1b
	lsrs	r0, r2, #0x1b
	cmp	r1, r0
	beq	.L080DA5A2
	ldr	r0, [r6]
	lsrs	r1, r2, #0x1b
	adds	r0, #8
	bl	func_0803CEA4
	ldr	r7, [pc, #0xdc]
	add	r7, sp, r7
	ldrb	r1, [r7, #1]
	lsls	r1, r1, #0x19
	lsrs	r1, r1, #0x1b
	adds	r1, #1
	ldrb	r3, [r5, #0x11]
	lsls	r0, r3, #0x19
	lsrs	r0, r0, #0x1b
	adds	r4, r0, #1
	cmp	r1, r4
	beq	.L080DA5A2
	ldr	r0, [r6]
	mov	r8, r0
	ldrb	r2, [r5, #0x10]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	lsls	r0, r3, #0x1e
	lsrs	r0, r0, #0x1e
	adds	r2, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #1
	lsls	r0, r2, #4
	subs	r0, r0, r2
	lsls	r0, r0, #3
	adds	r1, r1, r0
	adds	r1, r1, r4
	subs	r1, #1
	cmp	r1, #6
	bls	.L080DA564
	adds	r0, r1, #0
	movs	r1, #7
	bl	func_080D0706
	adds	r1, r0, #0
.L080DA564:
	movs	r0, #7
	ands	r1, r0
	movs	r2, #8
	rsbs	r2, r2, #0
	ldr	r3, [pc, #0x90]
	add	r3, sp, r3
	ldrb	r3, [r3]
	ands	r2, r3
	orrs	r2, r1
	ldr	r0, [pc, #0x88]
	add	r0, sp, r0
	strb	r2, [r0]
	lsls	r2, r2, #0x1d
	lsrs	r2, r2, #0x1d
	mov	r0, r8
	adds	r0, #8
	adds	r1, r4, #0
	bl	func_0803CE00
	ldrb	r1, [r7, #1]
	lsls	r1, r1, #0x1e
	ldrb	r0, [r5, #0x11]
	lsls	r0, r0, #0x1e
	lsrs	r2, r0, #0x1e
	cmp	r1, r0
	beq	.L080DA5A2
	ldr	r0, [r6]
	adds	r0, #8
	adds	r1, r2, #0
	bl	func_0803CD90
.L080DA5A2:
	ldr	r0, [r6]
	mov	r1, sb
	ldr	r2, [r1]
	lsls	r2, r2, #5
	lsrs	r2, r2, #0x1a
	movs	r1, #1
	ands	r1, r2
	adds	r0, #8
	bl	func_0803CF5C
.L080DA5B6:
	ldr	r0, [r6]
	movs	r2, #0xaa
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r1, [r2]
	ldr	r1, [r1, #8]
	adds	r0, #8
	bl	func_0803D014
	movs	r3, #0xaa
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	ldr	r4, [pc, #0x2c]
	adds	r5, r0, r4
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080DA608
	ldr	r0, [r6]
	adds	r0, #8
	bl	func_0803D0B4
	b	.L080DA644
	.word	0x05440000
	.word	0x05640000
	.word	0x05740000
	.word	0x04CC0000
	.word	0x051C0000
	.word	0x1C340000
	.byte	0x00
	.byte	0x00
.L080DA608:
	movs	r7, #0xaa
	lsls	r7, r7, #3
	add	r7, sp, r7
	ldr	r7, [r7]
	ldr	r4, [r7]
	ldr	r0, [pc, #0x144]
	adds	r4, r4, r0
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800E530
	movs	r1, #0x9a
	lsls	r1, r1, #3
	add	r1, sp, r1
	strb	r0, [r1]
	movs	r0, #0x9a
	lsls	r0, r0, #3
	add	r0, sp, r0
	bl	func_0800DB40
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r0, [r6]
	adds	r0, #8
	bl	func_0803D078
.L080DA644:
	ldr	r1, [pc, #0x114]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080DA65C
	ldr	r2, [pc, #0x10c]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	bl	func_080093B4
.L080DA65C:
	movs	r3, #0xab
	lsls	r3, r3, #3
	add	r3, sp, r3
	ldr	r3, [r3]
	ldr	r0, [r3]
	cmp	r0, #0
	beq	.L080DA66C
	b	.L080DA870
.L080DA66C:
	ldr	r0, [pc, #0xf4]
	ldr	r1, [r0]
	movs	r5, #0xde
	lsls	r5, r5, #2
	adds	r4, r1, r5
	movs	r3, #0
	movs	r2, #0
	ldr	r0, [r4]
	cmp	r0, #0
	bne	.L080DA682
	movs	r2, #1
.L080DA682:
	cmp	r2, #0
	beq	.L080DA6B0
	movs	r6, #0xe3
	lsls	r6, r6, #2
	adds	r0, r1, r6
	movs	r2, #0
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080DA696
	movs	r2, #1
.L080DA696:
	cmp	r2, #0
	beq	.L080DA6B0
	movs	r7, #0x9a
	lsls	r7, r7, #3
	adds	r0, r1, r7
	movs	r1, #0
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L080DA6AA
	movs	r1, #1
.L080DA6AA:
	cmp	r1, #0
	beq	.L080DA6B0
	movs	r3, #1
.L080DA6B0:
	cmp	r3, #0
	beq	.L080DA6B6
	b	.L080DA870
.L080DA6B6:
	ldr	r1, [pc, #0xa8]
	add	r1, sp, r1
	ldr	r1, [r1]
	ldr	r0, [r1]
	bl	func_080094AC
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r5, r1, #0x1f
	cmp	r5, #0
	beq	.L080DA6D2
	b	.L080DA870
.L080DA6D2:
	ldr	r2, [pc, #0x94]
	add	r2, sp, r2
	ldr	r2, [r2]
	ldr	r0, [r2]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x40]
	movs	r1, #0
	bl	func_080D30CC
	adds	r2, r0, #0
	cmp	r2, #0
	beq	.L080DA6FE
	ldr	r0, [r2, #0x14]
	adds	r0, #0x98
	ldr	r1, [r0]
	adds	r0, r2, #0
	bl	func_080D30C8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080DA6FE
	b	.L080DA870
.L080DA6FE:
	movs	r1, #0
	ldr	r0, [r4]
	cmp	r0, #0
	bne	.L080DA708
	movs	r1, #1
.L080DA708:
	cmp	r1, #0
	bne	.L080DA770
	adds	r6, r4, #4
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #8]
	movs	r3, #0xa4
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r1, [r3]
	str	r2, [r3, #4]
	ldr	r3, [pc, #0x4c]
	add	r3, sp, r3
	cmp	r0, #0
	beq	.L080DA74C
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r0, r4, r0
	adds	r1, r4, #0
	adds	r1, #0xc
	cmp	r1, r0
	beq	.L080DA746
	adds	r5, r1, #0
	subs	r0, r0, r5
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080DA746
.L080DA73C:
	ldm	r5!, {r0, r1}
	stm	r6!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DA73C
.L080DA746:
	ldr	r0, [r4]
	subs	r0, #1
	str	r0, [r4]
.L080DA74C:
	ldr	r0, [pc, #0x1c]
	add	r0, sp, r0
	movs	r5, #0xa4
	lsls	r5, r5, #3
	b	.L080DA7CE
	.word	0x1BD80000
	.word	0x05740000
	.word	0x055C0000
	.word	0x040C0000
	.word	0x05640300
	.word	0x04D40000
	.byte	0x00
	.byte	0x00
.L080DA770:
	adds	r7, r4, #0
	adds	r7, #0x14
	movs	r1, #0
	ldr	r0, [r4, #0x14]
	cmp	r0, #0
	bne	.L080DA77E
	movs	r1, #1
.L080DA77E:
	cmp	r1, #0
	bne	.L080DA7E0
	adds	r6, r4, #0
	adds	r6, #0x18
	ldr	r1, [r4, #0x18]
	ldr	r2, [r4, #0x1c]
	movs	r3, #0xa5
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r1, [r3]
	str	r2, [r3, #4]
	adds	r5, r7, #0
	ldr	r3, [pc, #0x44]
	add	r3, sp, r3
	cmp	r0, #0
	beq	.L080DA7C6
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r5, r0
	adds	r0, r4, #0
	adds	r0, #0x20
	cmp	r0, r1
	beq	.L080DA7C0
	adds	r4, r0, #0
	subs	r0, r1, r4
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080DA7C0
.L080DA7B6:
	ldm	r4!, {r0, r1}
	stm	r6!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DA7B6
.L080DA7C0:
	ldr	r0, [r5]
	subs	r0, #1
	str	r0, [r5]
.L080DA7C6:
	ldr	r0, [pc, #0x14]
	add	r0, sp, r0
	movs	r5, #0xa5
	lsls	r5, r5, #3
.L080DA7CE:
	add	r5, sp, r5
	ldr	r4, [r5]
	ldr	r5, [r5, #4]
	str	r4, [r0]
	str	r5, [r0, #4]
	b	.L080DA862
	.word	0x04D40000
	.byte	0x00
	.byte	0x00
.L080DA7E0:
	movs	r6, #0xac
	lsls	r6, r6, #1
	adds	r7, r4, r6
	movs	r1, #0
	ldr	r0, [r7]
	cmp	r0, #0
	bne	.L080DA7F0
	movs	r1, #1
.L080DA7F0:
	cmp	r1, #0
	bne	.L080DA854
	movs	r1, #0xae
	lsls	r1, r1, #1
	adds	r6, r4, r1
	ldr	r1, [r6]
	ldr	r2, [r6, #4]
	movs	r3, #0xa6
	lsls	r3, r3, #3
	add	r3, sp, r3
	str	r1, [r3]
	str	r2, [r3, #4]
	adds	r5, r7, #0
	ldr	r3, [pc, #0x44]
	add	r3, sp, r3
	cmp	r0, #0
	beq	.L080DA83C
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r1, r5, r0
	movs	r7, #0xb2
	lsls	r7, r7, #1
	adds	r0, r4, r7
	cmp	r0, r1
	beq	.L080DA836
	adds	r4, r0, #0
	subs	r0, r1, r4
	asrs	r2, r0, #3
	cmp	r2, #0
	ble	.L080DA836
.L080DA82C:
	ldm	r4!, {r0, r1}
	stm	r6!, {r0, r1}
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DA82C
.L080DA836:
	ldr	r0, [r5]
	subs	r0, #1
	str	r0, [r5]
.L080DA83C:
	ldr	r0, [pc, #0x10]
	add	r0, sp, r0
	movs	r2, #0xa6
	lsls	r2, r2, #3
	add	r2, sp, r2
	ldr	r1, [r2]
	ldr	r2, [r2, #4]
	str	r1, [r0]
	str	r2, [r0, #4]
	b	.L080DA862
	.word	0x000004D4
.L080DA854:
	ldr	r1, [pc, #0x24]
	add	r1, sp, r1
	ldr	r0, [pc, #0x20]
	add	r0, sp, r0
	str	r5, [r0]
	str	r5, [r1, #4]
	adds	r3, r1, #0
.L080DA862:
	ldr	r0, [pc, #0x18]
	add	r0, sp, r0
	ldr	r1, [r0]
	ldr	r2, [r3, #4]
	mov	r0, sl
	bl	func_080DBA48
.L080DA870:
	mov	r0, sl
	add	r1, sp, #0x34
	bl	func_08011CB8
	bl	func_080D879C
	lsls	r4, r2, #0x13
	movs	r0, r0
	ldr	r3, [pc, #0x18]
	add	r3, sp, r3
	ldr	r0, [r3]
	movs	r3, #0xb2
	lsls	r3, r3, #3
	add	sp, r3
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000004DC
	.size func_080D9F20, .-func_080D9F20

@ ------------------------------------------------------------
@ func_080DA8A0  @ ROM 0x0DA8A0  (244 bytes, 109 ins)  [Stan: func_080DB0EC @ 080DB0EC]
@   refs: 0x080E5048
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DA8A0
	.type func_080DA8A0, %function
func_080DA8A0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r1, r4, #0
	adds	r1, #0xf4
	ldr	r0, [pc, #0xe8]
	str	r0, [r1]
	adds	r0, r4, #0
	adds	r0, #0xf0
	ldr	r0, [r0]
	bl	func_08000608
	adds	r0, r4, #0
	adds	r0, #0xd0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080DA8C6
	bl	func_080CFAE4
.L080DA8C6:
	adds	r0, r4, #0
	adds	r0, #0xb8
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA8DC
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DA8DC:
	adds	r0, r4, #0
	adds	r0, #0xb4
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA8F2
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DA8F2:
	adds	r0, r4, #0
	adds	r0, #0xb0
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA908
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DA908:
	adds	r0, r4, #0
	adds	r0, #0xac
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080DA918
	movs	r1, #3
	bl	func_08050A98
.L080DA918:
	adds	r0, r4, #0
	adds	r0, #0xa8
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA92E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DA92E:
	adds	r0, r4, #0
	adds	r0, #0xa4
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DA944
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DA944:
	adds	r0, r4, #0
	adds	r0, #0xa0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L080DA954
	movs	r1, #3
	bl	func_0800932C
.L080DA954:
	adds	r0, r4, #0
	adds	r0, #0x6c
	movs	r1, #2
	bl	func_080098E4
	adds	r0, r4, #0
	adds	r0, #0x68
	movs	r1, #2
	bl	func_08008A70
	ldr	r1, [r4, #4]
	ldr	r0, [r4]
	cmp	r0, r1
	beq	.L080DA976
.L080DA970:
	adds	r0, #0x10
	cmp	r0, r1
	bne	.L080DA970
.L080DA976:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080DA980
	bl	func_080CFAE4
.L080DA980:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DA98E
	adds	r0, r4, #0
	bl	func_08000608
.L080DA98E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5048
	.size func_080DA8A0, .-func_080DA8A0

@ ------------------------------------------------------------
@ func_080DA998  @ ROM 0x0DA998  (82 bytes, 38 ins)  [Stan: func_080DB1E4 @ 080DB1E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DA998
	.type func_080DA998, %function
func_080DA998:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r7, r0, #0
	adds	r5, r1, #0
	movs	r6, #0
	ldr	r0, [r5, #0xc]
	cmp	r0, #2
	bne	.L080DA9AA
	movs	r6, #1
.L080DA9AA:
	ldr	r0, [r5, #8]
	movs	r4, #0
	str	r4, [r5, #8]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	func_080005D4
	ldr	r1, [r5, #4]
	add	r2, sp, #4
	adds	r3, r6, #0
	bl	func_080781E4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r4, [r1]
	str	r0, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DA9E0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DA9E0:
	adds	r0, r7, #0
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DA998, .-func_080DA998

@ ------------------------------------------------------------
@ func_080DA9EC  @ ROM 0x0DA9EC  (172 bytes, 83 ins)  [Stan: func_080DB238 @ 080DB238]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DA9EC
	.type func_080DA9EC, %function
func_080DA9EC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x20
	adds	r6, r0, #0
	adds	r5, r1, #0
	movs	r0, #0x29
	str	r0, [sp]
	ldr	r0, [r5, #0x10]
	cmp	r0, #1
	beq	.L080DAA18
	cmp	r0, #1
	bgt	.L080DAA0A
	cmp	r0, #0
	beq	.L080DAA12
	add	r4, sp, #0xc
	b	.L080DAA62
.L080DAA0A:
	cmp	r0, #2
	beq	.L080DAA2A
	add	r4, sp, #0xc
	b	.L080DAA62
.L080DAA12:
	add	r2, sp, #0xc
	movs	r0, #1
	b	.L080DAA1C
.L080DAA18:
	add	r2, sp, #0xc
	movs	r0, #4
.L080DAA1C:
	str	r0, [sp, #0xc]
	mov	r1, sp
	adds	r0, r2, #0
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	adds	r4, r2, #0
	b	.L080DAA62
.L080DAA2A:
	mov	r1, sp
	ldrb	r0, [r5, #4]
	strb	r0, [r1, #4]
	lsls	r0, r0, #0x18
	add	r4, sp, #0xc
	cmp	r0, #0
	beq	.L080DAA62
	ldrh	r1, [r5, #6]
	lsls	r1, r1, #0x16
	lsrs	r1, r1, #0xe
	ldr	r0, [sp, #4]
	ldr	r2, [pc, #0x54]
	ands	r0, r2
	orrs	r0, r1
	str	r0, [sp, #4]
	mov	r3, sp
	ldrb	r2, [r5, #7]
	lsrs	r2, r2, #2
	ldrh	r0, [r5, #8]
	ldr	r1, [pc, #0x48]
	ands	r0, r1
	lsls	r0, r0, #6
	orrs	r0, r2
	strh	r0, [r3, #8]
	mov	r1, sp
	ldr	r0, [r5, #8]
	lsrs	r0, r0, #0xa
	strh	r0, [r1, #0xa]
.L080DAA62:
	movs	r0, #8
	bl	func_080005D4
	ldr	r1, [r5, #0xc]
	mov	r2, sp
	bl	func_08011DA4
	str	r0, [sp, #0xc]
	str	r4, [sp, #0x18]
	str	r0, [sp, #0x1c]
	movs	r1, #0
	str	r1, [r4]
	str	r0, [r6]
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080DAA8E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAA8E:
	adds	r0, r6, #0
	add	sp, #0x20
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0xFF0000FF
	.word	0x000003FF
	.size func_080DA9EC, .-func_080DA9EC

@ ------------------------------------------------------------
@ func_080DAAA0  @ ROM 0x0DAAA0  (38 bytes, 17 ins)  [Stan: func_080DB2EC @ 080DB2EC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAAA0
	.type func_080DAAA0, %function
func_080DAAA0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080DAAB8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAAB8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAAA0, .-func_080DAAA0

@ ------------------------------------------------------------
@ func_080DAAC8  @ ROM 0x0DAAC8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAAC8
	.type func_080DAAC8, %function
func_080DAAC8:
	push	{lr}
	bl	func_0800080C
	pop	{r0}
	bx	r0
	.size func_080DAAC8, .-func_080DAAC8

@ ------------------------------------------------------------
@ func_080DAAD4  @ ROM 0x0DAAD4  (72 bytes, 34 ins)  [Stan: func_080DB320 @ 080DB320]
@   refs: 0x080E52C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAAD4
	.type func_080DAAD4, %function
func_080DAAD4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAB12
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAB12:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E52C4
	.size func_080DAAD4, .-func_080DAAD4

@ ------------------------------------------------------------
@ func_080DAB20  @ ROM 0x0DAB20  (38 bytes, 17 ins)  [Stan: func_080DB36C @ 080DB36C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAB20
	.type func_080DAB20, %function
func_080DAB20:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAB38
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAB38:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAB20, .-func_080DAB20

@ ------------------------------------------------------------
@ func_080DAB48  @ ROM 0x0DAB48  (70 bytes, 32 ins)  [Stan: func_080DB394 @ 080DB394]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAB48
	.type func_080DAB48, %function
func_080DAB48:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0805FA14
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAB84
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAB84:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAB48, .-func_080DAB48

@ ------------------------------------------------------------
@ func_080DAB90  @ ROM 0x0DAB90  (38 bytes, 17 ins)  [Stan: func_080DB3DC @ 080DB3DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAB90
	.type func_080DAB90, %function
func_080DAB90:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DABA8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DABA8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAB90, .-func_080DAB90

@ ------------------------------------------------------------
@ func_080DABB8  @ ROM 0x0DABB8  (72 bytes, 33 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DABB8
	.type func_080DABB8, %function
func_080DABB8:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0806D6C0
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DABF6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DABF6:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFA5AF7F8
	.word	0x1C291C20
	.word	0xFDF6F725
	.word	0xBC01BC30
	.word	0x00004700
	.size func_080DABB8, .-func_080DABB8

@ ------------------------------------------------------------
@ func_080DAC28  @ ROM 0x0DAC28  (80 bytes, 38 ins)
@   refs: 0x080E76F8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAC28
	.type func_080DAC28, %function
func_080DAC28:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r7, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldrb	r6, [r4, #0x10]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x34]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r6, [r0, #0x10]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAC6E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAC6E:
	adds	r0, r7, #0
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E76F8
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xFA1CF7F8
	.word	0x1C291C20
	.word	0xFDB8F725
	.word	0xBC01BC30
	.word	0x00004700
	.size func_080DAC28, .-func_080DAC28

@ ------------------------------------------------------------
@ func_080DACA4  @ ROM 0x0DACA4  (76 bytes, 36 ins)
@   refs: 0x080E76B8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DACA4
	.type func_080DACA4, %function
func_080DACA4:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DACE6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DACE6:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76B8
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF9E0F7F8
	.word	0x1C291C20
	.word	0xFD7CF725
	.word	0xBC01BC30
	.word	0x00004700
	.size func_080DACA4, .-func_080DACA4

@ ------------------------------------------------------------
@ func_080DAD1C  @ ROM 0x0DAD1C  (76 bytes, 36 ins)
@   refs: 0x080E76C8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAD1C
	.type func_080DAD1C, %function
func_080DAD1C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAD5E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAD5E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76C8
	.word	0x1C04B530
	.word	0x68611C0D
	.word	0xD0052900
	.word	0x68826808
	.word	0x21031C08
	.word	0xF9A4F7F8
	.word	0x1C291C20
	.word	0xFD40F725
	.word	0xBC01BC30
	.word	0x00004700
	.size func_080DAD1C, .-func_080DAD1C

@ ------------------------------------------------------------
@ func_080DAD94  @ ROM 0x0DAD94  (76 bytes, 36 ins)
@   refs: 0x080E76D8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAD94
	.type func_080DAD94, %function
func_080DAD94:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r4, [r4, #0xc]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DADD6
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DADD6:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76D8
	.size func_080DAD94, .-func_080DAD94

@ ------------------------------------------------------------
@ func_080DADE4  @ ROM 0x0DADE4  (38 bytes, 17 ins)  [Stan: func_080DB630 @ 080DB630]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DADE4
	.type func_080DADE4, %function
func_080DADE4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DADFC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DADFC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DADE4, .-func_080DADE4

@ ------------------------------------------------------------
@ func_080DAE0C  @ ROM 0x0DAE0C  (72 bytes, 34 ins)  [Stan: func_080DB658 @ 080DB658]
@   refs: 0x080E76E8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAE0C
	.type func_080DAE0C, %function
func_080DAE0C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	movs	r0, #0xc
	bl	func_080005D4
	ldr	r5, [r4, #4]
	movs	r2, #0
	str	r2, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAE4A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAE4A:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E76E8
	.size func_080DAE0C, .-func_080DAE0C

@ ------------------------------------------------------------
@ func_080DAE58  @ ROM 0x0DAE58  (38 bytes, 17 ins)  [Stan: func_080DB6A4 @ 080DB6A4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAE58
	.type func_080DAE58, %function
func_080DAE58:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAE70
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAE70:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAE58, .-func_080DAE58

@ ------------------------------------------------------------
@ func_080DAE80  @ ROM 0x0DAE80  (70 bytes, 32 ins)  [Stan: func_080DB6CC @ 080DB6CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAE80
	.type func_080DAE80, %function
func_080DAE80:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_080A317C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAEBC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAEBC:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAE80, .-func_080DAE80

@ ------------------------------------------------------------
@ func_080DAEC8  @ ROM 0x0DAEC8  (38 bytes, 17 ins)  [Stan: func_080DB714 @ 080DB714]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAEC8
	.type func_080DAEC8, %function
func_080DAEC8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAEE0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAEE0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAEC8, .-func_080DAEC8

@ ------------------------------------------------------------
@ func_080DAEF0  @ ROM 0x0DAEF0  (70 bytes, 32 ins)  [Stan: func_080DB73C @ 080DB73C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAEF0
	.type func_080DAEF0, %function
func_080DAEF0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808A678
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAF2C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAF2C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAEF0, .-func_080DAEF0

@ ------------------------------------------------------------
@ func_080DAF38  @ ROM 0x0DAF38  (38 bytes, 17 ins)  [Stan: func_080DB784 @ 080DB784]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAF38
	.type func_080DAF38, %function
func_080DAF38:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAF50
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAF50:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAF38, .-func_080DAF38

@ ------------------------------------------------------------
@ func_080DAF60  @ ROM 0x0DAF60  (70 bytes, 32 ins)  [Stan: func_080DB7AC @ 080DB7AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAF60
	.type func_080DAF60, %function
func_080DAF60:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808E818
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DAF9C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAF9C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAF60, .-func_080DAF60

@ ------------------------------------------------------------
@ func_080DAFA8  @ ROM 0x0DAFA8  (38 bytes, 17 ins)  [Stan: func_080DB7F4 @ 080DB7F4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAFA8
	.type func_080DAFA8, %function
func_080DAFA8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DAFC0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DAFC0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DAFA8, .-func_080DAFA8

@ ------------------------------------------------------------
@ func_080DAFD0  @ ROM 0x0DAFD0  (70 bytes, 32 ins)  [Stan: func_080DB81C @ 080DB81C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DAFD0
	.type func_080DAFD0, %function
func_080DAFD0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08090994
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB00C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB00C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DAFD0, .-func_080DAFD0

@ ------------------------------------------------------------
@ func_080DB018  @ ROM 0x0DB018  (38 bytes, 17 ins)  [Stan: func_080DB864 @ 080DB864]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB018
	.type func_080DB018, %function
func_080DB018:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB030
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB030:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB018, .-func_080DB018

@ ------------------------------------------------------------
@ func_080DB040  @ ROM 0x0DB040  (70 bytes, 32 ins)  [Stan: func_080DB88C @ 080DB88C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB040
	.type func_080DB040, %function
func_080DB040:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808C0AC
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB07C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB07C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB040, .-func_080DB040

@ ------------------------------------------------------------
@ func_080DB088  @ ROM 0x0DB088  (38 bytes, 17 ins)  [Stan: func_080DB8D4 @ 080DB8D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB088
	.type func_080DB088, %function
func_080DB088:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB0A0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB0A0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB088, .-func_080DB088

@ ------------------------------------------------------------
@ func_080DB0B0  @ ROM 0x0DB0B0  (70 bytes, 32 ins)  [Stan: func_080DB8FC @ 080DB8FC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB0B0
	.type func_080DB0B0, %function
func_080DB0B0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08051F1C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB0EC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB0EC:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB0B0, .-func_080DB0B0

@ ------------------------------------------------------------
@ func_080DB0F8  @ ROM 0x0DB0F8  (38 bytes, 17 ins)  [Stan: func_080DB944 @ 080DB944]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB0F8
	.type func_080DB0F8, %function
func_080DB0F8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB110
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB110:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB0F8, .-func_080DB0F8

@ ------------------------------------------------------------
@ func_080DB120  @ ROM 0x0DB120  (72 bytes, 33 ins)  [Stan: func_080DB96C @ 080DB96C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB120
	.type func_080DB120, %function
func_080DB120:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_08057B68
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB15E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB15E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB120, .-func_080DB120

@ ------------------------------------------------------------
@ func_080DB168  @ ROM 0x0DB168  (38 bytes, 17 ins)  [Stan: func_080DB9B4 @ 080DB9B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB168
	.type func_080DB168, %function
func_080DB168:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB180
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB180:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB168, .-func_080DB168

@ ------------------------------------------------------------
@ func_080DB190  @ ROM 0x0DB190  (70 bytes, 32 ins)  [Stan: func_080DB9DC @ 080DB9DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB190
	.type func_080DB190, %function
func_080DB190:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0805E368
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB1CC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB1CC:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB190, .-func_080DB190

@ ------------------------------------------------------------
@ func_080DB1D8  @ ROM 0x0DB1D8  (38 bytes, 17 ins)  [Stan: func_080DBA24 @ 080DBA24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB1D8
	.type func_080DB1D8, %function
func_080DB1D8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB1F0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB1F0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB1D8, .-func_080DB1D8

@ ------------------------------------------------------------
@ func_080DB200  @ ROM 0x0DB200  (72 bytes, 33 ins)  [Stan: func_080DBA4C @ 080DBA4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB200
	.type func_080DB200, %function
func_080DB200:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_0805CC00
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB23E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB23E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB200, .-func_080DB200

@ ------------------------------------------------------------
@ func_080DB248  @ ROM 0x0DB248  (38 bytes, 17 ins)  [Stan: func_080DBA94 @ 080DBA94]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB248
	.type func_080DB248, %function
func_080DB248:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB260
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB260:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB248, .-func_080DB248

@ ------------------------------------------------------------
@ func_080DB270  @ ROM 0x0DB270  (72 bytes, 33 ins)  [Stan: func_080DBABC @ 080DBABC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB270
	.type func_080DB270, %function
func_080DB270:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_08099F0C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB2AE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB2AE:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB270, .-func_080DB270

@ ------------------------------------------------------------
@ func_080DB2B8  @ ROM 0x0DB2B8  (38 bytes, 17 ins)  [Stan: func_080DBB04 @ 080DBB04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB2B8
	.type func_080DB2B8, %function
func_080DB2B8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB2D0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB2D0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB2B8, .-func_080DB2B8

@ ------------------------------------------------------------
@ func_080DB2E0  @ ROM 0x0DB2E0  (72 bytes, 33 ins)  [Stan: func_080DBB2C @ 080DBB2C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB2E0
	.type func_080DB2E0, %function
func_080DB2E0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0807ABDC
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB31E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB31E:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB2E0, .-func_080DB2E0

@ ------------------------------------------------------------
@ func_080DB328  @ ROM 0x0DB328  (38 bytes, 17 ins)  [Stan: func_080DBB74 @ 080DBB74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB328
	.type func_080DB328, %function
func_080DB328:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB340
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB340:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB328, .-func_080DB328

@ ------------------------------------------------------------
@ func_080DB350  @ ROM 0x0DB350  (70 bytes, 32 ins)  [Stan: func_080DBB9C @ 080DBB9C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB350
	.type func_080DB350, %function
func_080DB350:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_080815B8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB38C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB38C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB350, .-func_080DB350

@ ------------------------------------------------------------
@ func_080DB398  @ ROM 0x0DB398  (38 bytes, 17 ins)  [Stan: func_080DBBE4 @ 080DBBE4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB398
	.type func_080DB398, %function
func_080DB398:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB3B0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB3B0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB398, .-func_080DB398

@ ------------------------------------------------------------
@ func_080DB3C0  @ ROM 0x0DB3C0  (66 bytes, 30 ins)  [Stan: func_080DBC0C @ 080DBC0C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB3C0
	.type func_080DB3C0, %function
func_080DB3C0:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	ldr	r0, [r1, #4]
	movs	r4, #0
	str	r4, [r1, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	bl	func_080777C8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r4, [r1]
	str	r0, [r5]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB3F8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB3F8:
	adds	r0, r5, #0
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080DB3C0, .-func_080DB3C0

@ ------------------------------------------------------------
@ func_080DB404  @ ROM 0x0DB404  (38 bytes, 17 ins)  [Stan: func_080DBC50 @ 080DBC50]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB404
	.type func_080DB404, %function
func_080DB404:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB41C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB41C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB404, .-func_080DB404

@ ------------------------------------------------------------
@ func_080DB42C  @ ROM 0x0DB42C  (70 bytes, 32 ins)  [Stan: func_080DBC78 @ 080DBC78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB42C
	.type func_080DB42C, %function
func_080DB42C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08092C7C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB468
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB468:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB42C, .-func_080DB42C

@ ------------------------------------------------------------
@ func_080DB474  @ ROM 0x0DB474  (38 bytes, 17 ins)  [Stan: func_080DBCC0 @ 080DBCC0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB474
	.type func_080DB474, %function
func_080DB474:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB48C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB48C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB474, .-func_080DB474

@ ------------------------------------------------------------
@ func_080DB49C  @ ROM 0x0DB49C  (72 bytes, 33 ins)  [Stan: func_080DBCE8 @ 080DBCE8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB49C
	.type func_080DB49C, %function
func_080DB49C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0x14
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_08087CA8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB4DA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB4DA:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB49C, .-func_080DB49C

@ ------------------------------------------------------------
@ func_080DB4E4  @ ROM 0x0DB4E4  (38 bytes, 17 ins)  [Stan: func_080DBD30 @ 080DBD30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB4E4
	.type func_080DB4E4, %function
func_080DB4E4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB4FC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB4FC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB4E4, .-func_080DB4E4

@ ------------------------------------------------------------
@ func_080DB50C  @ ROM 0x0DB50C  (72 bytes, 33 ins)  [Stan: func_080DBD58 @ 080DBD58]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB50C
	.type func_080DB50C, %function
func_080DB50C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0x14
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0807CBD8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB54A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB54A:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB50C, .-func_080DB50C

@ ------------------------------------------------------------
@ func_080DB554  @ ROM 0x0DB554  (38 bytes, 17 ins)  [Stan: func_080DBDA0 @ 080DBDA0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB554
	.type func_080DB554, %function
func_080DB554:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB56C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB56C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB554, .-func_080DB554

@ ------------------------------------------------------------
@ func_080DB57C  @ ROM 0x0DB57C  (70 bytes, 32 ins)  [Stan: func_080DBDC8 @ 080DBDC8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB57C
	.type func_080DB57C, %function
func_080DB57C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808090C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB5B8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB5B8:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB57C, .-func_080DB57C

@ ------------------------------------------------------------
@ func_080DB5C4  @ ROM 0x0DB5C4  (38 bytes, 17 ins)  [Stan: func_080DBE10 @ 080DBE10]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB5C4
	.type func_080DB5C4, %function
func_080DB5C4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB5DC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB5DC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB5C4, .-func_080DB5C4

@ ------------------------------------------------------------
@ func_080DB5EC  @ ROM 0x0DB5EC  (70 bytes, 32 ins)  [Stan: func_080DBE38 @ 080DBE38]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB5EC
	.type func_080DB5EC, %function
func_080DB5EC:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807F0E8
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB628
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB628:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB5EC, .-func_080DB5EC

@ ------------------------------------------------------------
@ func_080DB634  @ ROM 0x0DB634  (38 bytes, 17 ins)  [Stan: func_080DBE80 @ 080DBE80]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB634
	.type func_080DB634, %function
func_080DB634:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB64C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB64C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB634, .-func_080DB634

@ ------------------------------------------------------------
@ func_080DB65C  @ ROM 0x0DB65C  (70 bytes, 32 ins)  [Stan: func_080DBEA8 @ 080DBEA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB65C
	.type func_080DB65C, %function
func_080DB65C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08081C8C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB698
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB698:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB65C, .-func_080DB65C

@ ------------------------------------------------------------
@ func_080DB6A4  @ ROM 0x0DB6A4  (38 bytes, 17 ins)  [Stan: func_080DBEF0 @ 080DBEF0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB6A4
	.type func_080DB6A4, %function
func_080DB6A4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB6BC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB6BC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB6A4, .-func_080DB6A4

@ ------------------------------------------------------------
@ func_080DB6CC  @ ROM 0x0DB6CC  (70 bytes, 32 ins)  [Stan: func_080DBF18 @ 080DBF18]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB6CC
	.type func_080DB6CC, %function
func_080DB6CC:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807FFC4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB708
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB708:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB6CC, .-func_080DB6CC

@ ------------------------------------------------------------
@ func_080DB714  @ ROM 0x0DB714  (38 bytes, 17 ins)  [Stan: func_080DBF60 @ 080DBF60]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB714
	.type func_080DB714, %function
func_080DB714:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB72C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB72C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB714, .-func_080DB714

@ ------------------------------------------------------------
@ func_080DB73C  @ ROM 0x0DB73C  (70 bytes, 32 ins)  [Stan: func_080DBF88 @ 080DBF88]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB73C
	.type func_080DB73C, %function
func_080DB73C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0808506C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB778
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB778:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB73C, .-func_080DB73C

@ ------------------------------------------------------------
@ func_080DB784  @ ROM 0x0DB784  (38 bytes, 17 ins)  [Stan: func_080DBFD0 @ 080DBFD0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB784
	.type func_080DB784, %function
func_080DB784:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB79C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB79C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB784, .-func_080DB784

@ ------------------------------------------------------------
@ func_080DB7AC  @ ROM 0x0DB7AC  (70 bytes, 32 ins)  [Stan: func_080DBFF8 @ 080DBFF8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB7AC
	.type func_080DB7AC, %function
func_080DB7AC:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807E97C
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB7E8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB7E8:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB7AC, .-func_080DB7AC

@ ------------------------------------------------------------
@ func_080DB7F4  @ ROM 0x0DB7F4  (38 bytes, 17 ins)  [Stan: func_080DC040 @ 080DC040]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB7F4
	.type func_080DB7F4, %function
func_080DB7F4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB80C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB80C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB7F4, .-func_080DB7F4

@ ------------------------------------------------------------
@ func_080DB81C  @ ROM 0x0DB81C  (88 bytes, 41 ins)  [Stan: func_080DC068 @ 080DC068]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB81C
	.type func_080DB81C, %function
func_080DB81C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x20
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldr	r0, [r5, #4]
	movs	r6, #0
	str	r6, [r5, #4]
	str	r0, [sp, #0x14]
	movs	r0, #0x20
	bl	func_080005D4
	add	r1, sp, #0x14
	ldr	r2, [r5, #8]
	ldrb	r3, [r5, #0x1c]
	ldr	r4, [r5, #0xc]
	str	r4, [sp]
	ldr	r4, [r5, #0x10]
	str	r4, [sp, #4]
	ldr	r4, [r5, #0x14]
	str	r4, [sp, #8]
	ldr	r4, [r5, #0x18]
	str	r4, [sp, #0xc]
	bl	func_080835F4
	str	r0, [sp, #0x10]
	add	r1, sp, #0x10
	str	r1, [sp, #0x18]
	str	r0, [sp, #0x1c]
	str	r6, [r1]
	str	r0, [r7]
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	beq	.L080DB86A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB86A:
	adds	r0, r7, #0
	add	sp, #0x20
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DB81C, .-func_080DB81C

@ ------------------------------------------------------------
@ func_080DB874  @ ROM 0x0DB874  (38 bytes, 17 ins)  [Stan: func_080DC0C0 @ 080DC0C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB874
	.type func_080DB874, %function
func_080DB874:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB88C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB88C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB874, .-func_080DB874

@ ------------------------------------------------------------
@ func_080DB89C  @ ROM 0x0DB89C  (72 bytes, 33 ins)  [Stan: func_080DC0E8 @ 080DC0E8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB89C
	.type func_080DB89C, %function
func_080DB89C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #0xc]
	bl	func_0807DFA0
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB8DA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB8DA:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB89C, .-func_080DB89C

@ ------------------------------------------------------------
@ func_080DB8E4  @ ROM 0x0DB8E4  (38 bytes, 17 ins)  [Stan: func_080DC130 @ 080DC130]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB8E4
	.type func_080DB8E4, %function
func_080DB8E4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB8FC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB8FC:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB8E4, .-func_080DB8E4

@ ------------------------------------------------------------
@ func_080DB90C  @ ROM 0x0DB90C  (70 bytes, 32 ins)  [Stan: func_080DC158 @ 080DC158]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB90C
	.type func_080DB90C, %function
func_080DB90C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_0807D8A0
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB948
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB948:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB90C, .-func_080DB90C

@ ------------------------------------------------------------
@ func_080DB954  @ ROM 0x0DB954  (38 bytes, 17 ins)  [Stan: func_080DC1A0 @ 080DC1A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB954
	.type func_080DB954, %function
func_080DB954:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DB96C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB96C:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB954, .-func_080DB954

@ ------------------------------------------------------------
@ func_080DB97C  @ ROM 0x0DB97C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB97C
	.type func_080DB97C, %function
func_080DB97C:
	push	{lr}
	bl	func_0800080C
	pop	{r0}
	bx	r0
	.size func_080DB97C, .-func_080DB97C

@ ------------------------------------------------------------
@ func_080DB988  @ ROM 0x0DB988  (70 bytes, 32 ins)  [Stan: func_080DC1D4 @ 080DC1D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB988
	.type func_080DB988, %function
func_080DB988:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #8]
	movs	r5, #0
	str	r5, [r4, #8]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	func_080005D4
	ldr	r1, [r4, #4]
	add	r2, sp, #4
	bl	func_08004BAC
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DB9C4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB9C4:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DB988, .-func_080DB988

@ ------------------------------------------------------------
@ func_080DB9D0  @ ROM 0x0DB9D0  (38 bytes, 17 ins)  [Stan: func_080DC21C @ 080DC21C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB9D0
	.type func_080DB9D0, %function
func_080DB9D0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080DB9E8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DB9E8:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DB9D0, .-func_080DB9D0

@ ------------------------------------------------------------
@ func_080DB9F8  @ ROM 0x0DB9F8  (68 bytes, 31 ins)  [Stan: func_080DC244 @ 080DC244]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DB9F8
	.type func_080DB9F8, %function
func_080DB9F8:
	push	{r4, r5, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	adds	r4, r1, #0
	movs	r0, #8
	bl	func_080005D4
	ldr	r1, [r4, #4]
	adds	r4, #8
	adds	r2, r4, #0
	bl	func_08011DA4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #4]
	str	r0, [sp, #8]
	adds	r2, r1, #0
	movs	r1, #0
	str	r1, [r2]
	str	r0, [r5]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBA32
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBA32:
	adds	r0, r5, #0
	add	sp, #0xc
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xF724B500
	.word	0xBC01FEE5
	.word	0x00004700
	.size func_080DB9F8, .-func_080DB9F8

@ ------------------------------------------------------------
@ func_080DBA48  @ ROM 0x0DBA48  (26 bytes, 11 ins)  [Stan: func_080DC294 @ 080DC294]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBA48
	.type func_080DBA48, %function
func_080DBA48:
	push	{r4, lr}
	adds	r4, r0, #0
	ldr	r0, [pc, #0x14]
	ldr	r0, [r0]
	adds	r0, #8
	bl	func_0803F4EC
	adds	r0, r4, #0
	bl	func_080D76F4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x0300040C
	.size func_080DBA48, .-func_080DBA48

@ ------------------------------------------------------------
@ func_080DBA68  @ ROM 0x0DBA68  (164 bytes, 80 ins)  [Stan: func_080DC2B4 @ 080DC2B4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBA68
	.type func_080DBA68, %function
func_080DBA68:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xc
	str	r0, [sp, #8]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r4, [r0]
	mov	ip, r4
	movs	r5, #0xb4
	add	ip, r5
	mov	r8, sp
	ldr	r7, [pc, #0x84]
	mov	sl, r7
	mov	r4, sl
	ands	r1, r4
	mov	r7, r8
	ldrh	r5, [r7]
	ldr	r6, [pc, #0x7c]
	adds	r4, r6, #0
	ands	r4, r5
	orrs	r4, r1
	strh	r4, [r7]
	lsls	r2, r2, #0x10
	lsrs	r4, r2, #0x10
	movs	r1, #0x3f
	ands	r4, r1
	lsls	r4, r4, #2
	ldrb	r5, [r7, #1]
	mov	sb, r5
	movs	r5, #3
	adds	r1, r5, #0
	mov	r7, sb
	ands	r1, r7
	orrs	r1, r4
	mov	r4, r8
	strb	r1, [r4, #1]
	lsrs	r2, r2, #0x16
	mov	r7, sl
	ands	r2, r7
	ldrh	r4, [r4, #2]
	adds	r1, r6, #0
	ands	r1, r4
	orrs	r1, r2
	mov	r2, r8
	strh	r1, [r2, #2]
	lsls	r3, r3, #0x10
	lsrs	r1, r3, #0x10
	movs	r4, #0x3f
	ands	r1, r4
	lsls	r1, r1, #2
	ldrb	r2, [r2, #3]
	ands	r5, r2
	orrs	r5, r1
	mov	r7, r8
	strb	r5, [r7, #3]
	lsrs	r3, r3, #0x16
	mov	r1, sl
	ands	r3, r1
	ldrh	r1, [r7, #4]
	ands	r6, r1
	orrs	r6, r3
	strh	r6, [r7, #4]
	mov	r2, ip
	ldr	r3, [r2]
	mov	r1, sp
	movs	r2, #1
	bl	func_080D30D0
	ldr	r0, [sp, #8]
	bl	func_080D76C0
	add	sp, #0xc
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000003FF
	.word	0xFFFFFC00
	.size func_080DBA68, .-func_080DBA68

@ ------------------------------------------------------------
@ func_080DBB14  @ ROM 0x0DBB14  (62 bytes, 29 ins)  [Stan: func_080DC360 @ 080DC360]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBB14
	.type func_080DBB14, %function
func_080DBB14:
	push	{r4, r5, r6, lr}
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6}
	sub	sp, #8
	adds	r6, r0, #0
	mov	r8, r1
	mov	sb, r2
	adds	r4, r3, #0
	ldr	r5, [sp, #0x20]
	adds	r0, #0xa8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #0x14]
	bl	func_080D30C8
	adds	r2, r0, #0
	str	r4, [sp]
	str	r5, [sp, #4]
	adds	r0, r6, #0
	mov	r1, r8
	mov	r3, sb
	bl	func_080D7754
	add	sp, #8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080DBB14, .-func_080DBB14

@ ------------------------------------------------------------
@ func_080DBB54  @ ROM 0x0DBB54  (100 bytes, 45 ins)  [Stan: func_080DC3A0 @ 080DC3A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBB54
	.type func_080DBB54, %function
func_080DBB54:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0x18
	mov	r8, r0
	adds	r5, r1, #0
	add	r6, sp, #0xc
	movs	r7, #0
	str	r7, [sp, #0xc]
	ldr	r2, [r5, #8]
	mov	r0, sp
	adds	r1, r6, #0
	bl	func_08093524
	adds	r0, r6, #0
	mov	r1, sp
	bl	func_080935A0
	ldr	r1, [sp, #0xc]
	cmp	r1, #0
	beq	.L080DBB8A
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBB8A:
	ldr	r4, [r5, #4]
	mov	r0, sp
	bl	func_08093594
	str	r0, [r4, #0xc]
	ldr	r0, [r5, #4]
	str	r7, [r5, #4]
	str	r6, [sp, #0x10]
	str	r0, [sp, #0x14]
	str	r7, [sp, #0xc]
	mov	r1, r8
	str	r0, [r1]
	mov	r0, sp
	movs	r1, #2
	bl	func_08093554
	mov	r0, r8
	add	sp, #0x18
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DBB54, .-func_080DBB54

@ ------------------------------------------------------------
@ func_080DBBB8  @ ROM 0x0DBBB8  (38 bytes, 17 ins)  [Stan: func_080DC404 @ 080DC404]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBBB8
	.type func_080DBBB8, %function
func_080DBBB8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DBBD0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBBD0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBBB8, .-func_080DBBB8

@ ------------------------------------------------------------
@ func_080DBBE0  @ ROM 0x0DBBE0  (70 bytes, 32 ins)  [Stan: func_080DC42C @ 080DC42C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBBE0
	.type func_080DBBE0, %function
func_080DBBE0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #8]
	movs	r5, #0
	str	r5, [r4, #8]
	str	r0, [sp, #4]
	movs	r0, #8
	bl	func_080005D4
	ldr	r1, [r4, #4]
	add	r2, sp, #4
	bl	func_0806FE18
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBC1C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBC1C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DBBE0, .-func_080DBBE0

@ ------------------------------------------------------------
@ func_080DBC28  @ ROM 0x0DBC28  (38 bytes, 17 ins)  [Stan: func_080DC474 @ 080DC474]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBC28
	.type func_080DBC28, %function
func_080DBC28:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080DBC40
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBC40:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBC28, .-func_080DBC28

@ ------------------------------------------------------------
@ func_080DBC50  @ ROM 0x0DBC50  (70 bytes, 32 ins)  [Stan: func_080DC49C @ 080DC49C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBC50
	.type func_080DBC50, %function
func_080DBC50:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	bl	func_08075248
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBC8C
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBC8C:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DBC50, .-func_080DBC50

@ ------------------------------------------------------------
@ func_080DBC98  @ ROM 0x0DBC98  (38 bytes, 17 ins)  [Stan: func_080DC4E4 @ 080DC4E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBC98
	.type func_080DBC98, %function
func_080DBC98:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DBCB0
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBCB0:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBC98, .-func_080DBC98

@ ------------------------------------------------------------
@ func_080DBCC0  @ ROM 0x0DBCC0  (72 bytes, 33 ins)  [Stan: func_080DC50C @ 080DC50C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBCC0
	.type func_080DBCC0, %function
func_080DBCC0:
	push	{r4, r5, r6, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	movs	r5, #0
	str	r5, [r4, #4]
	str	r0, [sp, #4]
	movs	r0, #0xc
	bl	func_080005D4
	add	r1, sp, #4
	ldr	r2, [r4, #8]
	ldrb	r3, [r4, #0xc]
	bl	func_08069CA4
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r5, [r1]
	str	r0, [r6]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L080DBCFE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBCFE:
	adds	r0, r6, #0
	add	sp, #0x10
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DBCC0, .-func_080DBCC0

@ ------------------------------------------------------------
@ func_080DBD08  @ ROM 0x0DBD08  (38 bytes, 17 ins)  [Stan: func_080DC554 @ 080DC554]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBD08
	.type func_080DBD08, %function
func_080DBD08:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080DBD20
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBD20:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800080C
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DBD08, .-func_080DBD08

@ ------------------------------------------------------------
@ func_080DBD30  @ ROM 0x0DBD30  (42 bytes, 19 ins)  [Stan: func_080DC57C @ 080DC57C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBD30
	.type func_080DBD30, %function
func_080DBD30:
.L080DBD30:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	adds	r4, r1, #0
	cmp	r4, #0
	beq	.L080DBD54
.L080DBD3A:
	ldr	r1, [r4, #0xc]
	adds	r0, r6, #0
	bl	.L080DBD30
	ldr	r5, [r4, #8]
	cmp	r4, #0
	beq	.L080DBD4E
	adds	r0, r4, #0
	bl	func_080CFAE4
.L080DBD4E:
	adds	r4, r5, #0
	cmp	r4, #0
	bne	.L080DBD3A
.L080DBD54:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_080DBD30, .-func_080DBD30

@ ------------------------------------------------------------
@ func_080DBD5C  @ ROM 0x0DBD5C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBD5C
	.type func_080DBD5C, %function
func_080DBD5C:
	push	{lr}
	bl	func_080A41EC
	pop	{r0}
	bx	r0
	.size func_080DBD5C, .-func_080DBD5C

@ ------------------------------------------------------------
@ func_080DBD68  @ ROM 0x0DBD68  (26 bytes, 12 ins)
@   refs: 0x080E55E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBD68
	.type func_080DBD68, %function
func_080DBD68:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DBD7E
	adds	r0, r2, #0
	bl	func_08000608
.L080DBD7E:
	pop	{r0}
	bx	r0
	.word	0x080E55E0
	.word	0x1C02B500
	.word	0x60104805
	.word	0x40082001
	.word	0xD0022800
	.word	0xF7241C10
	.word	0xBC01FC35
	.word	0x00004700
	.word	0x080E55E0
	.word	0x1C05B530
	.word	0x30481C0C
	.word	0xF7C82102
	.word	0x1C28FA1B
	.word	0x21023008
	.word	0xFA16F7C8
	.word	0x60684805
	.word	0x40202001
	.word	0xD0022800
	.word	0xF7241C28
	.word	0xBC30FC1B
	.word	0x4700BC01
	.word	0x080E5A20
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF96AF7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FC01
	.word	0x4700BC01
	.word	0x080E5690
	.word	0x1C02B500
	.word	0x60504805
	.word	0x40082001
	.word	0xD0022800
	.word	0xF7241C10
	.word	0xBC01FBF1
	.word	0x00004700
	.word	0x080E5A20
	.size func_080DBD68, .-func_080DBD68

@ ------------------------------------------------------------
@ func_080DBE30  @ ROM 0x0DBE30  (114 bytes, 57 ins)  [Stan: func_080DC67C @ 080DC67C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBE30
	.type func_080DBE30, %function
func_080DBE30:
	push	{r4, r5, lr}
	adds	r5, r1, #0
	adds	r4, r2, #0
	adds	r3, r0, #0
	subs	r0, r5, r3
	asrs	r2, r0, #2
	cmp	r2, #0
	ble	.L080DBE68
	ldrb	r1, [r4]
.L080DBE42:
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	ldrb	r0, [r3]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
	subs	r2, #1
	cmp	r2, #0
	bgt	.L080DBE42
.L080DBE68:
	subs	r0, r5, r3
	cmp	r0, #1
	beq	.L080DBE8E
	cmp	r0, #1
	ble	.L080DBE9A
	cmp	r0, #2
	beq	.L080DBE84
	cmp	r0, #3
	bne	.L080DBE9A
	ldrb	r0, [r3]
	ldrb	r1, [r4]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
.L080DBE84:
	ldrb	r0, [r3]
	ldrb	r1, [r4]
	cmp	r0, r1
	beq	.L080DBE96
	adds	r3, #1
.L080DBE8E:
	ldrb	r0, [r3]
	ldrb	r4, [r4]
	cmp	r0, r4
	bne	.L080DBE9A
.L080DBE96:
	adds	r0, r3, #0
	b	.L080DBE9C
.L080DBE9A:
	adds	r0, r5, #0
.L080DBE9C:
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080DBE30, .-func_080DBE30

@ ------------------------------------------------------------
@ func_080DBEA4  @ ROM 0x0DBEA4  (48 bytes, 22 ins)
@   refs: 0x080E5690
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBEA4
	.type func_080DBEA4, %function
func_080DBEA4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080DBEC0
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DBEC0:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DBECE
	adds	r0, r4, #0
	bl	func_08000608
.L080DBECE:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080DBEA4, .-func_080DBEA4

@ ------------------------------------------------------------
@ func_080DBED8  @ ROM 0x0DBED8  (58 bytes, 25 ins)  [Stan: func_080DC724 @ 080DC724]
@   refs: 0x080E5A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBED8
	.type func_080DBED8, %function
func_080DBED8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #0x8c
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r5, #0
	adds	r0, #0x48
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r5, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DBF0C
	adds	r0, r5, #0
	bl	func_08000608
.L080DBF0C:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DBED8, .-func_080DBED8

@ ------------------------------------------------------------
@ func_080DBF18  @ ROM 0x0DBF18  (98 bytes, 44 ins)  [Stan: func_080DC764 @ 080DC764]
@   refs: 0x080E5A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBF18
	.type func_080DBF18, %function
func_080DBF18:
	push	{r4, r5, r6, r7, lr}
	adds	r6, r0, #0
	adds	r7, r1, #0
	adds	r2, r6, #0
	adds	r2, #0xcc
	ldr	r1, [r2]
	lsls	r0, r1, #3
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #4
	adds	r5, r2, r0
	adds	r4, r6, #0
	adds	r4, #0xd0
	cmp	r4, r5
	beq	.L080DBF44
.L080DBF36:
	adds	r0, r4, #4
	movs	r1, #2
	bl	func_080A41EC
	adds	r4, #0x48
	cmp	r4, r5
	bne	.L080DBF36
.L080DBF44:
	adds	r0, r6, #0
	adds	r0, #0x8c
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r6, #0
	adds	r0, #0x48
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r6, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r6, #4]
	movs	r0, #1
	ands	r0, r7
	cmp	r0, #0
	beq	.L080DBF74
	adds	r0, r6, #0
	bl	func_08000608
.L080DBF74:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF898F7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FB2F
	.word	0x4700BC01
	.word	0x080E5690
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF87EF7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FB15
	.word	0x4700BC01
	.word	0x080E5690
	.word	0xF7C8B500
	.word	0xBC01F8FF
	.word	0x00004700
	.size func_080DBF18, .-func_080DBF18

@ ------------------------------------------------------------
@ func_080DBFF4  @ ROM 0x0DBFF4  (74 bytes, 34 ins)  [Stan: func_080DC840 @ 080DC840]
@   refs: 0x080E7708
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DBFF4
	.type func_080DBFF4, %function
func_080DBFF4:
	push	{r4, r5, r6, r7, lr}
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x44]
	str	r0, [r7, #0x24]
	adds	r6, r5, #0
	ldm	r6!, {r0}
	adds	r4, r7, #0
	stm	r4!, {r0}
	adds	r0, r4, #0
	bl	func_0800787C
	ldr	r1, [r6, #4]
	adds	r0, r4, #0
	bl	func_08007CE0
	str	r0, [r4, #4]
	ldrh	r0, [r5, #0xc]
	movs	r1, #0
	strh	r0, [r7, #0xc]
	str	r1, [r7, #0x10]
	ldr	r4, [r5, #0x10]
	adds	r1, r5, #0
	adds	r1, #0x14
	adds	r0, r7, #0
	adds	r0, #0x14
	adds	r2, r1, r4
	cmp	r2, r1
	beq	.L080DC034
	subs	r2, r2, r1
	bl	func_080D31B0
.L080DC034:
	str	r4, [r7, #0x10]
	adds	r0, r7, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7708
	.word	0x1C05B530
	.word	0x30481C0C
	.word	0xF7C82102
	.word	0x1C28F8CD
	.word	0x21023008
	.word	0xF8C8F7C8
	.word	0x60684805
	.word	0x40202001
	.word	0xD0022800
	.word	0xF7241C28
	.word	0xBC30FACD
	.word	0x4700BC01
	.word	0x080E5A20
	.word	0x1C04B530
	.word	0x480A1C0D
	.word	0x69216160
	.word	0xD0052900
	.word	0x68826848
	.word	0x21031C08
	.word	0xF81CF7F7
	.word	0x40282001
	.word	0xD0022800
	.word	0xF7241C20
	.word	0xBC30FAB3
	.word	0x4700BC01
	.word	0x080E5690
	.word	0x1C05B530
	.word	0x30481C0C
	.word	0xF7C82102
	.word	0x1C28F899
	.word	0x21023008
	.word	0xF894F7C8
	.word	0x60684805
	.word	0x40202001
	.word	0xD0022800
	.word	0xF7241C28
	.word	0xBC30FA99
	.word	0x4700BC01
	.word	0x080E5A20
	.word	0x1C05B530
	.word	0x308C1C0C
	.word	0xF7C82102
	.word	0x1C28F87F
	.word	0x21023048
	.word	0xF87AF7C8
	.word	0x30081C28
	.word	0xF7C82102
	.word	0x4806F875
	.word	0x20016068
	.word	0x28004020
	.word	0x1C28D002
	.word	0xFA7AF724
	.word	0xBC01BC30
	.word	0x00004700
	.word	0x080E5A20
	.size func_080DBFF4, .-func_080DBFF4

@ ------------------------------------------------------------
@ func_080DC120  @ ROM 0x0DC120  (58 bytes, 29 ins)  [Stan: func_080DC96C @ 080DC96C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC120
	.type func_080DC120, %function
func_080DC120:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	subs	r1, r1, r4
	asrs	r1, r1, #3
	cmp	r1, #0
	ble	.L080DC152
	ldr	r5, [r2]
.L080DC12E:
	asrs	r3, r1, #1
	lsls	r0, r3, #3
	adds	r0, r4, r0
	movs	r2, #0
	ldrh	r6, [r0]
	cmp	r5, r6
	bhs	.L080DC13E
	movs	r2, #1
.L080DC13E:
	cmp	r2, #0
	beq	.L080DC146
	adds	r1, r3, #0
	b	.L080DC14E
.L080DC146:
	adds	r4, r0, #0
	adds	r4, #8
	subs	r0, r1, r3
	subs	r1, r0, #1
.L080DC14E:
	cmp	r1, #0
	bgt	.L080DC12E
.L080DC152:
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.size func_080DC120, .-func_080DC120

@ ------------------------------------------------------------
@ func_080DC15C  @ ROM 0x0DC15C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC15C
	.type func_080DC15C, %function
func_080DC15C:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC15C, .-func_080DC15C

@ ------------------------------------------------------------
@ func_080DC168  @ ROM 0x0DC168  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC168
	.type func_080DC168, %function
func_080DC168:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC168, .-func_080DC168

@ ------------------------------------------------------------
@ func_080DC174  @ ROM 0x0DC174  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC174
	.type func_080DC174, %function
func_080DC174:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC174, .-func_080DC174

@ ------------------------------------------------------------
@ func_080DC180  @ ROM 0x0DC180  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC180
	.type func_080DC180, %function
func_080DC180:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC180, .-func_080DC180

@ ------------------------------------------------------------
@ func_080DC18C  @ ROM 0x0DC18C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC18C
	.type func_080DC18C, %function
func_080DC18C:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC18C, .-func_080DC18C

@ ------------------------------------------------------------
@ func_080DC198  @ ROM 0x0DC198  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC198
	.type func_080DC198, %function
func_080DC198:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC198, .-func_080DC198

@ ------------------------------------------------------------
@ func_080DC1A4  @ ROM 0x0DC1A4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1A4
	.type func_080DC1A4, %function
func_080DC1A4:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1A4, .-func_080DC1A4

@ ------------------------------------------------------------
@ func_080DC1B0  @ ROM 0x0DC1B0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1B0
	.type func_080DC1B0, %function
func_080DC1B0:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1B0, .-func_080DC1B0

@ ------------------------------------------------------------
@ func_080DC1BC  @ ROM 0x0DC1BC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1BC
	.type func_080DC1BC, %function
func_080DC1BC:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1BC, .-func_080DC1BC

@ ------------------------------------------------------------
@ func_080DC1C8  @ ROM 0x0DC1C8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1C8
	.type func_080DC1C8, %function
func_080DC1C8:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1C8, .-func_080DC1C8

@ ------------------------------------------------------------
@ func_080DC1D4  @ ROM 0x0DC1D4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1D4
	.type func_080DC1D4, %function
func_080DC1D4:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1D4, .-func_080DC1D4

@ ------------------------------------------------------------
@ func_080DC1E0  @ ROM 0x0DC1E0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1E0
	.type func_080DC1E0, %function
func_080DC1E0:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1E0, .-func_080DC1E0

@ ------------------------------------------------------------
@ func_080DC1EC  @ ROM 0x0DC1EC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1EC
	.type func_080DC1EC, %function
func_080DC1EC:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1EC, .-func_080DC1EC

@ ------------------------------------------------------------
@ func_080DC1F8  @ ROM 0x0DC1F8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC1F8
	.type func_080DC1F8, %function
func_080DC1F8:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC1F8, .-func_080DC1F8

@ ------------------------------------------------------------
@ func_080DC204  @ ROM 0x0DC204  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC204
	.type func_080DC204, %function
func_080DC204:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC204, .-func_080DC204

@ ------------------------------------------------------------
@ func_080DC210  @ ROM 0x0DC210  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC210
	.type func_080DC210, %function
func_080DC210:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC210, .-func_080DC210

@ ------------------------------------------------------------
@ func_080DC21C  @ ROM 0x0DC21C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC21C
	.type func_080DC21C, %function
func_080DC21C:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC21C, .-func_080DC21C

@ ------------------------------------------------------------
@ func_080DC228  @ ROM 0x0DC228  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC228
	.type func_080DC228, %function
func_080DC228:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC228, .-func_080DC228

@ ------------------------------------------------------------
@ func_080DC234  @ ROM 0x0DC234  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC234
	.type func_080DC234, %function
func_080DC234:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC234, .-func_080DC234

@ ------------------------------------------------------------
@ func_080DC240  @ ROM 0x0DC240  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC240
	.type func_080DC240, %function
func_080DC240:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC240, .-func_080DC240

@ ------------------------------------------------------------
@ func_080DC24C  @ ROM 0x0DC24C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC24C
	.type func_080DC24C, %function
func_080DC24C:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC24C, .-func_080DC24C

@ ------------------------------------------------------------
@ func_080DC258  @ ROM 0x0DC258  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC258
	.type func_080DC258, %function
func_080DC258:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC258, .-func_080DC258

@ ------------------------------------------------------------
@ func_080DC264  @ ROM 0x0DC264  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC264
	.type func_080DC264, %function
func_080DC264:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC264, .-func_080DC264

@ ------------------------------------------------------------
@ func_080DC270  @ ROM 0x0DC270  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC270
	.type func_080DC270, %function
func_080DC270:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC270, .-func_080DC270

@ ------------------------------------------------------------
@ func_080DC27C  @ ROM 0x0DC27C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC27C
	.type func_080DC27C, %function
func_080DC27C:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC27C, .-func_080DC27C

@ ------------------------------------------------------------
@ func_080DC288  @ ROM 0x0DC288  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC288
	.type func_080DC288, %function
func_080DC288:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC288, .-func_080DC288

@ ------------------------------------------------------------
@ func_080DC294  @ ROM 0x0DC294  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC294
	.type func_080DC294, %function
func_080DC294:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC294, .-func_080DC294

@ ------------------------------------------------------------
@ func_080DC2A0  @ ROM 0x0DC2A0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2A0
	.type func_080DC2A0, %function
func_080DC2A0:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2A0, .-func_080DC2A0

@ ------------------------------------------------------------
@ func_080DC2AC  @ ROM 0x0DC2AC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2AC
	.type func_080DC2AC, %function
func_080DC2AC:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2AC, .-func_080DC2AC

@ ------------------------------------------------------------
@ func_080DC2B8  @ ROM 0x0DC2B8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2B8
	.type func_080DC2B8, %function
func_080DC2B8:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2B8, .-func_080DC2B8

@ ------------------------------------------------------------
@ func_080DC2C4  @ ROM 0x0DC2C4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2C4
	.type func_080DC2C4, %function
func_080DC2C4:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2C4, .-func_080DC2C4

@ ------------------------------------------------------------
@ func_080DC2D0  @ ROM 0x0DC2D0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2D0
	.type func_080DC2D0, %function
func_080DC2D0:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2D0, .-func_080DC2D0

@ ------------------------------------------------------------
@ func_080DC2DC  @ ROM 0x0DC2DC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2DC
	.type func_080DC2DC, %function
func_080DC2DC:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2DC, .-func_080DC2DC

@ ------------------------------------------------------------
@ func_080DC2E8  @ ROM 0x0DC2E8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2E8
	.type func_080DC2E8, %function
func_080DC2E8:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2E8, .-func_080DC2E8

@ ------------------------------------------------------------
@ func_080DC2F4  @ ROM 0x0DC2F4  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC2F4
	.type func_080DC2F4, %function
func_080DC2F4:
	push	{lr}
	bl	func_08034B44
	pop	{r0}
	bx	r0
	.size func_080DC2F4, .-func_080DC2F4

@ ------------------------------------------------------------
@ func_080DC300  @ ROM 0x0DC300  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC300
	.type func_080DC300, %function
func_080DC300:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size func_080DC300, .-func_080DC300

@ ------------------------------------------------------------
@ func_080DC30C  @ ROM 0x0DC30C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC30C
	.type func_080DC30C, %function
func_080DC30C:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size func_080DC30C, .-func_080DC30C

@ ------------------------------------------------------------
@ func_080DC318  @ ROM 0x0DC318  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC318
	.type func_080DC318, %function
func_080DC318:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size func_080DC318, .-func_080DC318

@ ------------------------------------------------------------
@ func_080DC324  @ ROM 0x0DC324  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC324
	.type func_080DC324, %function
func_080DC324:
	push	{lr}
	bl	func_08036DDC
	pop	{r0}
	bx	r0
	.size func_080DC324, .-func_080DC324

@ ------------------------------------------------------------
@ func_080DC330  @ ROM 0x0DC330  (428 bytes, 187 ins)  [Stan: func_080DCB7C @ 080DCB7C]
@   refs: 0x080F0ED2, 0x080F0ED8, 0x080F0EE4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC330
	.type func_080DC330, %function
func_080DC330:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x6c
	mov	r8, r0
	mov	sl, r1
	lsls	r2, r2, #0x18
	lsrs	r2, r2, #0x18
	str	r2, [sp, #0x5c]
	movs	r0, #0
	mov	r1, r8
	str	r0, [r1]
	add	r5, sp, #0xc
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [r0, #0x7c]
	mov	r0, sl
	bl	func_080D30C8
	adds	r1, r0, #0
	ldr	r3, [sp, #0x5c]
	cmp	r3, #0
	beq	.L080DC36C
	ldr	r0, [pc, #4]
	ldrh	r2, [r0, #2]
	b	.L080DC370
	.word	0x080F0EE4
.L080DC36C:
	ldr	r0, [pc, #0xd4]
	ldrh	r2, [r0]
.L080DC370:
	movs	r0, #6
	str	r0, [sp]
	movs	r0, #0x1d
	str	r0, [sp, #4]
	add	r4, sp, #8
	movs	r0, #0
	strb	r0, [r4]
	adds	r0, r5, #0
	mov	r3, sl
	bl	func_080A4438
	movs	r0, #0xc8
	lsls	r0, r0, #0xf
	str	r0, [r5, #0x40]
	adds	r1, r5, #0
	adds	r1, #0x44
	movs	r0, #0x96
	lsls	r0, r0, #1
	strh	r0, [r1]
	ldr	r0, [pc, #0xb0]
	str	r0, [r5, #0x48]
	ldr	r0, [pc, #0xa8]
	ldrb	r1, [r0, #4]
	adds	r0, r5, #0
	adds	r0, #0x4c
	strb	r1, [r0]
	adds	r1, r5, #0
	adds	r1, #0x4d
	movs	r0, #1
	strb	r0, [r1]
	mov	r0, r8
	ldr	r1, [r0]
	str	r4, [sp, #0x68]
	cmp	r1, #4
	bhi	.L080DC3D2
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	add	r0, r8
	cmp	r0, #0
	beq	.L080DC3CA
	add	r1, sp, #0xc
	bl	func_080DC4E0
.L080DC3CA:
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080DC3D2:
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_080A41EC
	movs	r2, #0
	str	r2, [sp, #0x60]
	add	r7, sp, #0xc
	mov	r3, sp
	adds	r3, #0x59
	str	r3, [sp, #0x64]
.L080DC3E6:
	bl	func_080D099C
	movs	r1, #3
	bl	func_080D0688
	adds	r6, r0, #0
	bl	func_080D099C
	movs	r1, #0xf0
	lsls	r1, r1, #1
	bl	func_080D0706
	adds	r5, r0, #0
	ldr	r4, [pc, #0x48]
	bl	func_080D099C
	movs	r1, #3
	bl	func_080D0688
	adds	r0, r0, r4
	ldrb	r4, [r0]
	bl	func_080D099C
	movs	r1, #3
	bl	func_080D0688
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x30]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	sb, r0
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [r0, #0x7c]
	mov	r0, sl
	bl	func_080D30C8
	adds	r1, r0, #0
	ldr	r3, [sp, #0x5c]
	cmp	r3, #0
	beq	.L080DC454
	lsls	r0, r6, #3
	ldr	r2, [pc, #8]
	adds	r0, r0, r2
	ldrh	r2, [r0, #2]
	b	.L080DC45C
	.word	0x0EE40000
	.word	0x2666080F
	.word	0x0ED20000
	.word	0x0ED8080F
	.byte	0x0F
	.byte	0x08
.L080DC454:
	lsls	r0, r6, #3
	ldr	r3, [pc, #0x84]
	adds	r0, r0, r3
	ldrh	r2, [r0]
.L080DC45C:
	movs	r0, #6
	str	r0, [sp]
	movs	r0, #0x1d
	str	r0, [sp, #4]
	movs	r0, #0
	ldr	r3, [sp, #0x68]
	strb	r0, [r3]
	adds	r0, r7, #0
	mov	r3, sl
	bl	func_080A4438
	lsls	r0, r5, #0x10
	str	r0, [r7, #0x40]
	adds	r0, r7, #0
	adds	r0, #0x44
	strh	r4, [r0]
	mov	r0, sb
	str	r0, [r7, #0x48]
	lsls	r0, r6, #3
	ldr	r1, [pc, #0x58]
	adds	r0, r0, r1
	ldrb	r1, [r0, #4]
	adds	r0, r7, #0
	adds	r0, #0x4c
	strb	r1, [r0]
	movs	r0, #1
	ldr	r2, [sp, #0x64]
	strb	r0, [r2]
	mov	r3, r8
	ldr	r1, [r3]
	cmp	r1, #4
	bhi	.L080DC4B8
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	add	r0, r8
	cmp	r0, #0
	beq	.L080DC4B0
	add	r1, sp, #0xc
	bl	func_080DC4E0
.L080DC4B0:
	mov	r1, r8
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080DC4B8:
	add	r0, sp, #0xc
	movs	r1, #2
	bl	func_080A41EC
	ldr	r2, [sp, #0x60]
	adds	r2, #1
	str	r2, [sp, #0x60]
	cmp	r2, #3
	bls	.L080DC3E6
	mov	r0, r8
	add	sp, #0x6c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080F0EE4
	.size func_080DC330, .-func_080DC330

@ ------------------------------------------------------------
@ func_080DC4E0  @ ROM 0x0DC4E0  (126 bytes, 62 ins)  [Stan: func_080DCD2C @ 080DCD2C]
@   refs: 0x080E5C5C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC4E0
	.type func_080DC4E0, %function
func_080DC4E0:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	bl	func_080DBFF4
	ldr	r0, [pc, #0x74]
	str	r0, [r4, #0x24]
	adds	r1, r4, #0
	adds	r1, #0x28
	adds	r0, r5, #0
	adds	r0, #0x28
	ldm	r0!, {r2, r3, r6}
	stm	r1!, {r2, r3, r6}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	adds	r0, r5, #0
	adds	r0, #0x3c
	ldrb	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x3c
	strb	r1, [r0]
	adds	r0, r5, #0
	adds	r0, #0x3d
	ldrb	r0, [r0]
	adds	r1, r4, #0
	adds	r1, #0x3d
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x3e
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0x3f
	ldrb	r0, [r0]
	adds	r1, #1
	strb	r0, [r1]
	ldr	r0, [r5, #0x40]
	str	r0, [r4, #0x40]
	adds	r0, r5, #0
	adds	r0, #0x44
	ldrh	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x44
	strh	r1, [r0]
	ldr	r0, [r5, #0x48]
	str	r0, [r4, #0x48]
	adds	r0, r5, #0
	adds	r0, #0x4c
	ldrb	r1, [r0]
	adds	r0, r4, #0
	adds	r0, #0x4c
	strb	r1, [r0]
	adds	r0, r5, #0
	adds	r0, #0x4d
	ldrb	r0, [r0]
	adds	r2, r4, #0
	adds	r2, #0x4d
	strb	r0, [r2]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E5C5C
	.size func_080DC4E0, .-func_080DC4E0

@ ------------------------------------------------------------
@ func_080DC564  @ ROM 0x0DC564  (172 bytes, 77 ins)  [Stan: func_080DCDB0 @ 080DCDB0]
@   refs: 0x080E5A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC564
	.type func_080DC564, %function
func_080DC564:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	adds	r7, r0, #0
	mov	r8, r1
	ldr	r0, [r7, #0x14]
	cmp	r0, #0
	beq	.L080DC59C
	adds	r6, r0, #0
	ldr	r1, [r6]
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L080DC596
.L080DC588:
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r4, #0x50
	cmp	r4, r5
	bne	.L080DC588
.L080DC596:
	adds	r0, r6, #0
	bl	func_08000608
.L080DC59C:
	ldr	r0, [r7, #0x10]
	cmp	r0, #0
	beq	.L080DC5CA
	adds	r6, r0, #0
	ldr	r0, [r6]
	lsls	r0, r0, #6
	adds	r0, #4
	adds	r5, r6, r0
	adds	r4, r6, #4
	cmp	r4, r5
	beq	.L080DC5C4
.L080DC5B2:
	ldr	r0, [r4, #0x24]
	ldr	r2, [r0, #8]
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080D30CC
	adds	r4, #0x40
	cmp	r4, r5
	bne	.L080DC5B2
.L080DC5C4:
	adds	r0, r6, #0
	bl	func_08000608
.L080DC5CA:
	ldr	r4, [r7, #0xc]
	cmp	r4, #0
	beq	.L080DC5DE
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r4, #0
	bl	func_08000608
.L080DC5DE:
	ldr	r4, [r7, #8]
	cmp	r4, #0
	beq	.L080DC5F2
	adds	r0, r4, #0
	movs	r1, #2
	bl	func_080A41EC
	adds	r0, r4, #0
	bl	func_08000608
.L080DC5F2:
	ldr	r0, [pc, #0x1c]
	str	r0, [r7, #4]
	movs	r0, #1
	mov	r1, r8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DC606
	adds	r0, r7, #0
	bl	func_08000608
.L080DC606:
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC564, .-func_080DC564

@ ------------------------------------------------------------
@ func_080DC614  @ ROM 0x0DC614  (48 bytes, 22 ins)  [Stan: func_080DCE60 @ 080DCE60]
@   refs: 0x080E5690
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC614
	.type func_080DC614, %function
func_080DC614:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080DC630
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DC630:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DC63E
	adds	r0, r4, #0
	bl	func_08000608
.L080DC63E:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080DC614, .-func_080DC614

@ ------------------------------------------------------------
@ func_080DC648  @ ROM 0x0DC648  (38 bytes, 17 ins)  [Stan: func_080DCE94 @ 080DCE94]
@   refs: 0x080E5A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC648
	.type func_080DC648, %function
func_080DC648:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DC668
	adds	r0, r5, #0
	bl	func_08000608
.L080DC668:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC648, .-func_080DC648

@ ------------------------------------------------------------
@ func_080DC674  @ ROM 0x0DC674  (38 bytes, 17 ins)  [Stan: func_080DCEC0 @ 080DCEC0]
@   refs: 0x080E5A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC674
	.type func_080DC674, %function
func_080DC674:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DC694
	adds	r0, r5, #0
	bl	func_08000608
.L080DC694:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC674, .-func_080DC674

@ ------------------------------------------------------------
@ func_080DC6A0  @ ROM 0x0DC6A0  (48 bytes, 22 ins)  [Stan: func_080DCEEC @ 080DCEEC]
@   refs: 0x080E5690
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC6A0
	.type func_080DC6A0, %function
func_080DC6A0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x28]
	str	r0, [r4, #0x14]
	ldr	r1, [r4, #0x10]
	cmp	r1, #0
	beq	.L080DC6BC
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DC6BC:
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DC6CA
	adds	r0, r4, #0
	bl	func_08000608
.L080DC6CA:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5690
	.size func_080DC6A0, .-func_080DC6A0

@ ------------------------------------------------------------
@ func_080DC6D4  @ ROM 0x0DC6D4  (38 bytes, 17 ins)  [Stan: func_080DCF20 @ 080DCF20]
@   refs: 0x080E5A20
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC6D4
	.type func_080DC6D4, %function
func_080DC6D4:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	adds	r0, #8
	movs	r1, #2
	bl	func_080A41EC
	ldr	r0, [pc, #0x18]
	str	r0, [r5, #4]
	movs	r0, #1
	ands	r0, r4
	cmp	r0, #0
	beq	.L080DC6F4
	adds	r0, r5, #0
	bl	func_08000608
.L080DC6F4:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DC6D4, .-func_080DC6D4

@ ------------------------------------------------------------
@ func_080DC700  @ ROM 0x0DC700  (120 bytes, 57 ins)  [Stan: func_080DCF4C @ 080DCF4C]
@   refs: 0x080E5690, 0x080E69A8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC700
	.type func_080DC700, %function
func_080DC700:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	mov	r8, r0
	mov	sb, r1
	ldr	r0, [pc, #0x68]
	mov	r1, r8
	str	r0, [r1, #0x14]
	ldr	r0, [r1, #0x10]
	cmp	r0, #0
	beq	.L080DC744
	ldr	r1, [r1, #0x18]
	movs	r6, #0
	ldr	r7, [r0, #8]
	cmp	r6, r7
	bhs	.L080DC744
	adds	r5, r1, #0
	adds	r4, r0, #0
	adds	r4, #0xc
.L080DC728:
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L080DC73A
	ldr	r0, [r1, #0x4c]
	ldr	r2, [r0, #0x14]
	adds	r0, r1, #0
	adds	r1, r5, #0
	bl	func_080D30CC
.L080DC73A:
	adds	r5, #0x10
	adds	r4, #4
	adds	r6, #1
	cmp	r6, r7
	blo	.L080DC728
.L080DC744:
	ldr	r0, [pc, #0x34]
	mov	r2, r8
	str	r0, [r2, #0x14]
	ldr	r1, [r2, #0x10]
	cmp	r1, #0
	beq	.L080DC75C
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DC75C:
	movs	r0, #1
	mov	r1, sb
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DC76C
	mov	r0, r8
	bl	func_08000608
.L080DC76C:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E69A8
	.word	0x080E5690
	.size func_080DC700, .-func_080DC700

@ ------------------------------------------------------------
@ func_080DC780  @ ROM 0x0DC780  (18 bytes, 8 ins)  [Stan: func_080DCFCC @ 080DCFCC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC780
	.type func_080DC780, %function
func_080DC780:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_0801FBB4
	movs	r0, #0
	strb	r0, [r4, #0x1c]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DC780, .-func_080DC780

@ ------------------------------------------------------------
@ func_080DC794  @ ROM 0x0DC794  (926 bytes, 100 ins)  [Stan: func_080DCFE0 @ 080DCFE0]
@   refs: 0x080DC7F0, 0x080E6B14
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DC794
	.type func_080DC794, %function
func_080DC794:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	adds	r4, r0, #0
	movs	r7, #0
	ldrb	r0, [r4, #0x1c]
	cmp	r0, #0
	bne	.L080DC7AA
	b	.L080DCACC
.L080DC7AA:
	movs	r0, #0x18
	bl	func_080005D4
	adds	r6, r0, #0
	ldr	r0, [r4, #0x18]
	mov	sl, r0
	str	r4, [r6]
	ldr	r0, [pc, #0x2c]
	str	r0, [r6, #4]
	str	r7, [r6, #8]
	ldr	r4, [r4]
	mov	r8, r4
	movs	r1, #0
	mov	sb, r1
.L080DC7C6:
	mov	r2, sb
	lsls	r0, r2, #4
	mov	r1, sl
	adds	r7, r1, r0
	ldrb	r0, [r7]
	lsls	r0, r0, #0x1c
	lsrs	r0, r0, #0x1c
	subs	r0, #1
	cmp	r0, #0xb
	bls	.L080DC7DC
	b	.L080DCAAE
.L080DC7DC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080E6B14
	.word	0x080DC7F0
	.word	0x080DC820
	.word	0x080DC848
	.word	0x080DC868
	.word	0x080DC890
	.word	0x080DC8B8
	.word	0x080DC914
	.word	0x080DC988
	.word	0x080DC9B0
	.word	0x080DC9D8
	.word	0x080DCA00
	.word	0x080DCA28
	.word	0x080DCA48
	.word	0xF7232064
	.word	0x1C05FED7
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F9F9
	.word	0x0000E10F
	.word	0x000009B6
	.word	0x080E6AE4
	.word	0xF7232064
	.word	0x1C05FEC3
	.word	0x687A1D3C
	.word	0x46413210
	.word	0xF75D2301
	.word	0x4801F9E7
	.word	0x0000E0FD
	.word	0x080E6ACC
	.word	0xF7232064
	.word	0x1C05FEB3
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F9D5
	.word	0x0000E0EB
	.word	0x000003DB
	.word	0x080E6AB4
	.word	0xF7232064
	.word	0x1C05FE9F
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F9C1
	.word	0x0000E0D7
	.word	0x00000806
	.word	0x080E6A9C
	.word	0xF723206C
	.word	0x1C05FE8B
	.word	0x687A1D3C
	.word	0x18124811
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x480FF9AD
	.word	0x687864E8
	.word	0x88A06528
	.word	0x31541C29
	.word	0x23002200
	.word	0x88E08008
	.word	0x34561C2C
	.word	0x1C288020
	.word	0x80033060
	.word	0x70023002
	.word	0x5E882200
	.word	0x65A80400
	.word	0x5E602100
	.word	0x65E80400
	.word	0xE0C266AB
	.word	0x00000202
	.word	0x080E6A84
	.word	0xF7232088
	.word	0x1C05FE5D
	.word	0x687A1D3C
	.word	0x18124817
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4815F97F
	.word	0x687864E8
	.word	0x1C296528
	.word	0x20FF3179
	.word	0x39297008
	.word	0x07127A22
	.word	0x1C281712
	.word	0xFAC6F75D
	.word	0x31781C29
	.word	0x70082200
	.word	0x30601C28
	.word	0x80022100
	.word	0x70013002
	.word	0x2100380E
	.word	0x04005E40
	.word	0x1C2865A8
	.word	0x22003056
	.word	0x04005E80
	.word	0x1C2965E8
	.word	0x20F83184
	.word	0xE0887008
	.word	0x000002A3
	.word	0x080E6A6C
	.word	0xF7232064
	.word	0x1C05FE23
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F945
	.word	0x0000E05B
	.word	0x0000087B
	.word	0x080E6A54
	.word	0xF7232064
	.word	0x1C05FE0F
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F931
	.word	0x0000E047
	.word	0x0000065C
	.word	0x080E6A3C
	.word	0xF7232064
	.word	0x1C05FDFB
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F91D
	.word	0x0000E033
	.word	0x000008F9
	.word	0x080E6A24
	.word	0xF7232064
	.word	0x1C05FDE7
	.word	0x687A1D3C
	.word	0x18124804
	.word	0x46411C28
	.word	0xF75D2301
	.word	0x4802F909
	.word	0x0000E01F
	.word	0x000009A9
	.word	0x080E6A0C
	.word	0xF7232064
	.word	0x1C05FDD3
	.word	0x46411D3C
	.word	0x23014A02
	.word	0xF8F8F75D
	.word	0xE00E4801
	.word	0x000008FD
	.word	0x080E69F4
	.word	0xF7232064
	.word	0x1C05FDC3
	.word	0x46411D3C
	.word	0x23002215
	.word	0xF8E8F75D
	.word	0x64E8481A
	.word	0x65286878
	.word	0x1C2A88A0
	.word	0x23003254
	.word	0x80102100
	.word	0x1C2C88E0
	.word	0x80203456
	.word	0x30601C28
	.word	0x30028001
	.word	0x21007003
	.word	0x04005E50
	.word	0x220065A8
	.word	0x04005EA0
	.word	0x1C3165E8
	.word	0x68B03108
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6005D000
	.word	0x300168B0
	.byte	0xB0
	.byte	0x60
.L080DCAAE:
	ldrb	r1, [r7]
	movs	r0, #0x10
	rsbs	r0, r0, #0
	ands	r0, r1
	strb	r0, [r7]
	movs	r0, #1
	add	sb, r0
	mov	r1, sb
	cmp	r1, #2
	bhi	.L080DCAC4
	b	.L080DC7C6
.L080DCAC4:
	adds	r7, r6, #0
	b	.L080DCB22
	.word	0x080E69DC
.L080DCACC:
	movs	r0, #0x18
	bl	func_080005D4
	adds	r5, r0, #0
	str	r4, [r5]
	ldr	r0, [pc, #0x5c]
	str	r0, [r5, #4]
	str	r7, [r5, #8]
	ldr	r4, [r4]
	ldr	r0, [r4]
	movs	r2, #0xa2
	lsls	r2, r2, #1
	adds	r0, r0, r2
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	func_080D30C8
	ldrb	r0, [r0, #0xa]
	lsls	r0, r0, #0x1b
	lsrs	r0, r0, #0x1b
	movs	r6, #0
	subs	r0, #6
	cmp	r0, #0xb
	bls	.L080DCAFE
	movs	r6, #1
.L080DCAFE:
	ldr	r0, [r4]
	movs	r1, #0xa2
	lsls	r1, r1, #1
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	func_080D30C8
	adds	r0, #8
	bl	func_0800E304
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r3, r6, #0
	bl	func_0803A128
	adds	r7, r5, #0
.L080DCB22:
	adds	r0, r7, #0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E6B14
	.word	0x2210780B
	.word	0x401A4252
	.word	0x431A230C
	.word	0x6D02700A
	.word	0x1C02604A
	.word	0x88123254
	.word	0x3056810A
	.word	0x81488800
	.word	0x00004770
	.size func_080DC794, .-func_080DC794

@ ------------------------------------------------------------
@ func_080DCB5C  @ ROM 0x0DCB5C  (44 bytes, 21 ins)  [Stan: func_080DD3A8 @ 080DD3A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCB5C
	.type func_080DCB5C, %function
func_080DCB5C:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCB5C, .-func_080DCB5C

@ ------------------------------------------------------------
@ func_080DCB88  @ ROM 0x0DCB88  (46 bytes, 22 ins)  [Stan: func_080DD3D4 @ 080DD3D4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCB88
	.type func_080DCB88, %function
func_080DCB88:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080DCBAC
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DCBB0
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L080DCBAE
.L080DCBAC:
	movs	r0, #0
.L080DCBAE:
	strb	r0, [r1]
.L080DCBB0:
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DCB88, .-func_080DCB88

@ ------------------------------------------------------------
@ func_080DCBB8  @ ROM 0x0DCBB8  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCBB8
	.type func_080DCBB8, %function
func_080DCBB8:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DCBB8, .-func_080DCBB8

@ ------------------------------------------------------------
@ func_080DCBC4  @ ROM 0x0DCBC4  (36 bytes, 18 ins)  [Stan: func_080DD410 @ 080DD410]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCBC4
	.type func_080DCBC4, %function
func_080DCBC4:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #0xb
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCBC4, .-func_080DCBC4

@ ------------------------------------------------------------
@ func_080DCBE8  @ ROM 0x0DCBE8  (44 bytes, 21 ins)  [Stan: func_080DD434 @ 080DD434]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCBE8
	.type func_080DCBE8, %function
func_080DCBE8:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCBE8, .-func_080DCBE8

@ ------------------------------------------------------------
@ func_080DCC14  @ ROM 0x0DCC14  (130 bytes, 61 ins)  [Stan: func_080DD460 @ 080DD460]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCC14
	.type func_080DCC14, %function
func_080DCC14:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r4, #0
	adds	r5, #0x62
	movs	r0, #0
	ldrsb	r0, [r5, r0]
	cmp	r0, #0
	beq	.L080DCC2A
	cmp	r0, #1
	beq	.L080DCC58
	b	.L080DCC6C
.L080DCC2A:
	bl	func_080D099C
	asrs	r0, r0, #4
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DCC40
	adds	r0, r4, #0
	movs	r1, #0xcf
	bl	func_0803A0E4
.L080DCC40:
	movs	r0, #2
	bl	func_080AB1C0
	adds	r0, #6
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r0, r4, #0
	adds	r0, #0x60
	strh	r1, [r0]
	movs	r0, #1
	b	.L080DCC6A
.L080DCC58:
	adds	r1, r4, #0
	adds	r1, #0x60
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080DCC6C
	movs	r0, #0
.L080DCC6A:
	strb	r0, [r5]
.L080DCC6C:
	adds	r1, r4, #0
	adds	r1, #0x47
	ldrb	r0, [r1]
	cmp	r0, #0
	bne	.L080DCC8C
	adds	r0, r4, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DCC90
	adds	r1, r4, #0
	adds	r1, #0x44
	movs	r0, #1
	b	.L080DCC8E
.L080DCC8C:
	movs	r0, #0
.L080DCC8E:
	strb	r0, [r1]
.L080DCC90:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCC14, .-func_080DCC14

@ ------------------------------------------------------------
@ func_080DCC98  @ ROM 0x0DCC98  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCC98
	.type func_080DCC98, %function
func_080DCC98:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DCC98, .-func_080DCC98

@ ------------------------------------------------------------
@ func_080DCCA4  @ ROM 0x0DCCA4  (36 bytes, 18 ins)  [Stan: func_080DD4F0 @ 080DD4F0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCCA4
	.type func_080DCCA4, %function
func_080DCCA4:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #0xa
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCCA4, .-func_080DCCA4

@ ------------------------------------------------------------
@ func_080DCCC8  @ ROM 0x0DCCC8  (44 bytes, 21 ins)  [Stan: func_080DD514 @ 080DD514]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCCC8
	.type func_080DCCC8, %function
func_080DCCC8:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCCC8, .-func_080DCCC8

@ ------------------------------------------------------------
@ func_080DCCF4  @ ROM 0x0DCCF4  (68 bytes, 32 ins)  [Stan: func_080DD540 @ 080DD540]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCCF4
	.type func_080DCCF4, %function
func_080DCCF4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #9
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DCD32
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DCD32
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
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
.L080DCD32:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000009A9
	.size func_080DCCF4, .-func_080DCCF4

@ ------------------------------------------------------------
@ func_080DCD3C  @ ROM 0x0DCD3C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCD3C
	.type func_080DCD3C, %function
func_080DCD3C:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DCD3C, .-func_080DCD3C

@ ------------------------------------------------------------
@ func_080DCD48  @ ROM 0x0DCD48  (36 bytes, 18 ins)  [Stan: func_080DD594 @ 080DD594]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCD48
	.type func_080DCD48, %function
func_080DCD48:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #9
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCD48, .-func_080DCD48

@ ------------------------------------------------------------
@ func_080DCD6C  @ ROM 0x0DCD6C  (44 bytes, 21 ins)  [Stan: func_080DD5B8 @ 080DD5B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCD6C
	.type func_080DCD6C, %function
func_080DCD6C:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCD6C, .-func_080DCD6C

@ ------------------------------------------------------------
@ func_080DCD98  @ ROM 0x0DCD98  (414 bytes, 196 ins)  [Stan: func_080DD5E4 @ 080DD5E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCD98
	.type func_080DCD98, %function
func_080DCD98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x50
	adds	r5, r0, #0
	ldr	r4, [r5]
	ldr	r0, [r4]
	ldr	r2, [r0, #0x40]
	adds	r0, r4, #0
	movs	r1, #0
	bl	func_080D30CC
	cmp	r0, #0
	beq	.L080DCEB2
	movs	r2, #0xa
	ldrsh	r1, [r0, r2]
	mov	sb, r1
	movs	r7, #0xe
	ldrsh	r3, [r0, r7]
	mov	r8, r3
	movs	r0, #0x54
	adds	r0, r0, r5
	mov	sl, r0
	movs	r1, #0
	ldrsh	r0, [r0, r1]
	mov	r2, sb
	subs	r0, r2, r0
	cmp	r0, #0
	bge	.L080DCDD8
	rsbs	r0, r0, #0
.L080DCDD8:
	cmp	r0, #0xf
	bgt	.L080DCEB2
	adds	r6, r5, #0
	adds	r6, #0x56
	movs	r3, #0
	ldrsh	r0, [r6, r3]
	mov	r7, r8
	subs	r0, r7, r0
	cmp	r0, #0
	bge	.L080DCDEE
	rsbs	r0, r0, #0
.L080DCDEE:
	cmp	r0, #0xf
	bgt	.L080DCEB2
	ldr	r1, [r4]
	add	r0, sp, #8
	ldr	r3, [r1, #0x34]
	adds	r1, r4, #0
	movs	r2, #0
	bl	func_080D30D0
	mov	r0, sl
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	movs	r4, #0
	ldrsh	r3, [r6, r4]
	add	r2, sp, #0x48
	adds	r0, r1, #0
	subs	r0, #8
	movs	r7, #0
	mov	ip, r7
	strh	r0, [r2]
	adds	r0, r3, #0
	subs	r0, #8
	strh	r0, [r2, #2]
	adds	r1, #8
	strh	r1, [r2, #4]
	adds	r3, #8
	strh	r3, [r2, #6]
	add	r2, sp, #0x14
	movs	r1, #0x21
	str	r1, [sp, #0x14]
	movs	r0, #0x21
	rsbs	r0, r0, #0
	str	r0, [r2, #4]
	str	r0, [r2, #8]
	str	r1, [r2, #0xc]
	add	r1, sp, #0x28
	add	r0, sp, #8
	ldm	r0!, {r3, r4, r7}
	stm	r1!, {r3, r4, r7}
	ldr	r0, [sp, #0x48]
	ldr	r1, [sp, #0x4c]
	str	r0, [sp, #0x34]
	str	r1, [sp, #0x38]
	movs	r0, #0x20
	str	r0, [r2, #0x28]
	mov	r1, ip
	str	r1, [r2, #0x2c]
	str	r1, [r2, #0x30]
	ldr	r4, [r5, #0x50]
	mov	r3, sl
	movs	r7, #0
	ldrsh	r0, [r3, r7]
	movs	r3, #0
	ldrsh	r1, [r6, r3]
	str	r2, [sp]
	str	r4, [sp, #4]
	mov	r2, sb
	mov	r3, r8
	bl	func_080AB890
	adds	r1, r0, #0
	str	r1, [r5, #0x50]
	adds	r6, r5, #0
	adds	r6, #0x62
	cmp	r4, r1
	bne	.L080DCE7A
	movs	r0, #0
	ldrsb	r0, [r6, r0]
	cmp	r0, #0
	bne	.L080DCEA6
.L080DCE7A:
	ldr	r7, [pc, #0x78]
	adds	r4, r1, r7
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DCEA6
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r2, r5, #0
	adds	r2, #0x46
	movs	r0, #0
	strb	r0, [r2]
	adds	r0, r5, #0
	adds	r0, #0x47
	strb	r1, [r0]
	strh	r4, [r5, #4]
.L080DCEA6:
	movs	r0, #1
	strb	r0, [r6]
	adds	r1, r5, #0
	adds	r1, #0x60
	movs	r0, #0x3c
	strh	r0, [r1]
.L080DCEB2:
	adds	r1, r5, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	adds	r0, r5, #0
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DCF26
	adds	r0, r5, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DCEFC
	ldr	r0, [r5, #0x50]
	ldr	r1, [pc, #0x24]
	adds	r4, r0, r1
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DCF26
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DCF20
	.word	0x000008F9
	.word	0x000008F5
.L080DCEFC:
	ldr	r0, [r5, #0x50]
	ldr	r2, [pc, #0x38]
	adds	r4, r0, r2
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DCF26
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DCF20:
	adds	r0, #1
	strb	r1, [r0]
	strh	r4, [r5, #4]
.L080DCF26:
	add	sp, #0x50
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x000008F9
	.size func_080DCD98, .-func_080DCD98

@ ------------------------------------------------------------
@ func_080DCF3C  @ ROM 0x0DCF3C  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCF3C
	.type func_080DCF3C, %function
func_080DCF3C:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DCF3C, .-func_080DCF3C

@ ------------------------------------------------------------
@ func_080DCF48  @ ROM 0x0DCF48  (36 bytes, 18 ins)  [Stan: func_080DD794 @ 080DD794]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCF48
	.type func_080DCF48, %function
func_080DCF48:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #8
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DCF48, .-func_080DCF48

@ ------------------------------------------------------------
@ func_080DCF6C  @ ROM 0x0DCF6C  (44 bytes, 21 ins)  [Stan: func_080DD7B8 @ 080DD7B8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCF6C
	.type func_080DCF6C, %function
func_080DCF6C:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DCF6C, .-func_080DCF6C

@ ------------------------------------------------------------
@ func_080DCF98  @ ROM 0x0DCF98  (118 bytes, 56 ins)  [Stan: func_080DD7E4 @ 080DD7E4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DCF98
	.type func_080DCF98, %function
func_080DCF98:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD008
	adds	r0, r4, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DCFDE
	ldr	r0, [r4, #0x50]
	movs	r1, #0xcb
	lsls	r1, r1, #3
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD008
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DD002
.L080DCFDE:
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD008
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DD002:
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD008:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000065C
	.size func_080DCF98, .-func_080DCF98

@ ------------------------------------------------------------
@ func_080DD014  @ ROM 0x0DD014  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD014
	.type func_080DD014, %function
func_080DD014:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DD014, .-func_080DD014

@ ------------------------------------------------------------
@ func_080DD020  @ ROM 0x0DD020  (36 bytes, 18 ins)  [Stan: func_080DD86C @ 080DD86C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD020
	.type func_080DD020, %function
func_080DD020:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #7
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD020, .-func_080DD020

@ ------------------------------------------------------------
@ func_080DD044  @ ROM 0x0DD044  (44 bytes, 21 ins)  [Stan: func_080DD890 @ 080DD890]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD044
	.type func_080DD044, %function
func_080DD044:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD044, .-func_080DD044

@ ------------------------------------------------------------
@ func_080DD070  @ ROM 0x0DD070  (120 bytes, 55 ins)  [Stan: func_080DD8BC @ 080DD8BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD070
	.type func_080DD070, %function
func_080DD070:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD0E2
	adds	r0, r4, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DD0B8
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x20]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD0E2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DD0DC
	.word	0x00000877
.L080DD0B8:
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD0E2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DD0DC:
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD0E2:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x0000087B
	.size func_080DD070, .-func_080DD070

@ ------------------------------------------------------------
@ func_080DD0EC  @ ROM 0x0DD0EC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD0EC
	.type func_080DD0EC, %function
func_080DD0EC:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DD0EC, .-func_080DD0EC

@ ------------------------------------------------------------
@ func_080DD0F8  @ ROM 0x0DD0F8  (80 bytes, 40 ins)  [Stan: func_080DD944 @ 080DD944]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD0F8
	.type func_080DD0F8, %function
func_080DD0F8:
	push	{r4, lr}
	mov	ip, r0
	ldrb	r2, [r1]
	movs	r3, #0x10
	rsbs	r3, r3, #0
	adds	r0, r3, #0
	ands	r0, r2
	movs	r2, #6
	orrs	r0, r2
	strb	r0, [r1]
	mov	r2, ip
	ldr	r0, [r2, #0x50]
	str	r0, [r1, #4]
	mov	r0, ip
	adds	r0, #0x54
	ldrh	r0, [r0]
	strh	r0, [r1, #8]
	mov	r0, ip
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	mov	r0, ip
	adds	r0, #0x78
	ldrb	r2, [r0]
	movs	r4, #0xf
	adds	r0, r4, #0
	ands	r0, r2
	ldrb	r2, [r1, #0xc]
	ands	r3, r2
	orrs	r3, r0
	mov	r0, ip
	adds	r0, #0x79
	ldrb	r0, [r0]
	lsls	r0, r0, #4
	ands	r3, r4
	orrs	r3, r0
	strb	r3, [r1, #0xc]
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DD0F8, .-func_080DD0F8

@ ------------------------------------------------------------
@ func_080DD148  @ ROM 0x0DD148  (54 bytes, 26 ins)  [Stan: func_080DD994 @ 080DD994]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD148
	.type func_080DD148, %function
func_080DD148:
	push	{r4, lr}
	sub	sp, #0x10
	mov	ip, r0
	adds	r0, #0x54
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	str	r0, [sp]
	mov	r0, ip
	adds	r0, #0x56
	movs	r4, #0
	ldrsh	r0, [r0, r4]
	str	r0, [sp, #4]
	mov	r0, ip
	adds	r0, #0x84
	ldrb	r0, [r0]
	lsls	r0, r0, #0x18
	asrs	r0, r0, #0x18
	str	r0, [sp, #8]
	movs	r0, #1
	str	r0, [sp, #0xc]
	mov	r0, ip
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080DD148, .-func_080DD148

@ ------------------------------------------------------------
@ func_080DD180  @ ROM 0x0DD180  (586 bytes, 279 ins)  [Stan: func_080DD9CC @ 080DD9CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD180
	.type func_080DD180, %function
func_080DD180:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r6, r5, #0
	adds	r6, #0x62
	movs	r4, #0
	ldrsb	r4, [r6, r4]
	cmp	r4, #1
	beq	.L080DD1C8
	cmp	r4, #1
	bgt	.L080DD19C
	cmp	r4, #0
	beq	.L080DD1AC
	subs	r6, #0x1b
	b	.L080DD38A
.L080DD19C:
	cmp	r4, #2
	beq	.L080DD220
	adds	r6, r5, #0
	adds	r6, #0x47
	cmp	r4, #3
	bne	.L080DD1AA
	b	.L080DD31A
.L080DD1AA:
	b	.L080DD38A
.L080DD1AC:
	movs	r0, #2
	bl	func_080AB1C0
	adds	r0, #0x1e
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r0, r5, #0
	adds	r0, #0x60
	strh	r1, [r0]
	adds	r0, #0x26
	strh	r4, [r0]
	movs	r0, #1
	b	.L080DD1DC
.L080DD1C8:
	adds	r1, r5, #0
	adds	r1, #0x60
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080DD1E4
	movs	r0, #2
.L080DD1DC:
	strb	r0, [r6]
	adds	r6, r5, #0
	adds	r6, #0x47
	b	.L080DD38A
.L080DD1E4:
	movs	r2, #0xb4
	lsls	r2, r2, #1
	adds	r6, r5, #0
	adds	r6, #0x47
	cmp	r0, r2
	bgt	.L080DD1F2
	b	.L080DD38A
.L080DD1F2:
	adds	r1, r5, #0
	adds	r1, #0x86
	ldrh	r0, [r1]
	subs	r0, #1
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	ble	.L080DD204
	b	.L080DD38A
.L080DD204:
	strh	r2, [r1]
	bl	func_080D099C
	asrs	r0, r0, #4
	movs	r1, #3
	ands	r0, r1
	cmp	r0, #0
	bne	.L080DD216
	b	.L080DD38A
.L080DD216:
	adds	r0, r5, #0
	movs	r1, #0xce
	bl	func_0803A0E4
	b	.L080DD38A
.L080DD220:
	adds	r2, r5, #0
	adds	r2, #0x79
	movs	r1, #0
	ldrsb	r1, [r2, r1]
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	bne	.L080DD23E
	adds	r0, r5, #0
	adds	r0, #0x78
	ldrb	r0, [r0]
	adds	r0, #1
	movs	r1, #3
	ands	r0, r1
	strb	r0, [r2]
.L080DD23E:
	adds	r1, r5, #0
	adds	r1, #0x64
	ldrb	r2, [r2]
	lsls	r2, r2, #0x18
	asrs	r2, r2, #0x18
	adds	r0, r5, #0
	bl	func_08039ED8
	adds	r0, r5, #0
	adds	r0, #0x68
	movs	r2, #0
	ldrsh	r1, [r0, r2]
	lsls	r1, r1, #0x10
	str	r1, [r5, #0x6c]
	adds	r0, #2
	movs	r3, #0
	ldrsh	r2, [r0, r3]
	lsls	r2, r2, #0x10
	str	r2, [r5, #0x70]
	ldr	r0, [r5, #0x58]
	subs	r1, r1, r0
	str	r1, [r5, #0x7c]
	adds	r1, r5, #0
	adds	r1, #0x80
	ldr	r0, [r5, #0x5c]
	subs	r2, r2, r0
	str	r2, [r1]
	ldr	r0, [r5, #0x7c]
	adds	r1, r0, #0
	cmp	r0, #0
	bge	.L080DD27E
	rsbs	r1, r0, #0
.L080DD27E:
	asrs	r7, r1, #0x11
	adds	r1, r2, #0
	cmp	r2, #0
	bge	.L080DD288
	rsbs	r1, r2, #0
.L080DD288:
	asrs	r6, r1, #0x11
	cmp	r7, r6
	ble	.L080DD2BA
	cmp	r0, #0
	bge	.L080DD296
	str	r4, [r5, #0x50]
	b	.L080DD29A
.L080DD296:
	movs	r0, #3
	str	r0, [r5, #0x50]
.L080DD29A:
	ldr	r0, [r5, #0x7c]
	adds	r1, r7, #0
	bl	func_080D0680
	str	r0, [r5, #0x7c]
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r0, [r4]
	adds	r1, r7, #0
	bl	func_080D0680
	str	r0, [r4]
	adds	r0, r5, #0
	adds	r0, #0x60
	strh	r7, [r0]
	b	.L080DD2E4
.L080DD2BA:
	cmp	r2, #0
	bge	.L080DD2C2
	movs	r0, #1
	b	.L080DD2C4
.L080DD2C2:
	movs	r0, #0
.L080DD2C4:
	str	r0, [r5, #0x50]
	ldr	r0, [r5, #0x7c]
	adds	r1, r6, #0
	bl	func_080D0680
	str	r0, [r5, #0x7c]
	adds	r4, r5, #0
	adds	r4, #0x80
	ldr	r0, [r4]
	adds	r1, r6, #0
	bl	func_080D0680
	str	r0, [r4]
	adds	r0, r5, #0
	adds	r0, #0x60
	strh	r6, [r0]
.L080DD2E4:
	ldr	r4, [pc, #0xd4]
	ldrh	r0, [r5, #4]
	adds	r6, r5, #0
	adds	r6, #0x47
	cmp	r0, r4
	beq	.L080DD30C
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r1, r5, #0
	adds	r1, #0x44
	movs	r2, #0
	movs	r0, #1
	strb	r0, [r1]
	adds	r1, #2
	strb	r2, [r1]
	strb	r0, [r6]
	strh	r4, [r5, #4]
.L080DD30C:
	adds	r1, r5, #0
	adds	r1, #0x62
	movs	r0, #3
	strb	r0, [r1]
	adds	r1, #0x22
	movs	r0, #8
	strb	r0, [r1]
.L080DD31A:
	ldr	r0, [r5, #0x58]
	ldr	r1, [r5, #0x7c]
	adds	r0, r0, r1
	str	r0, [r5, #0x58]
	adds	r1, r5, #0
	adds	r1, #0x80
	ldr	r0, [r5, #0x5c]
	ldr	r1, [r1]
	adds	r0, r0, r1
	str	r0, [r5, #0x5c]
	adds	r1, r5, #0
	adds	r1, #0x60
	ldrh	r0, [r1]
	subs	r0, #1
	movs	r7, #0
	strh	r0, [r1]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bgt	.L080DD38A
	adds	r2, r5, #0
	adds	r2, #0x79
	ldrb	r1, [r2]
	adds	r0, r5, #0
	adds	r0, #0x78
	strb	r1, [r0]
	movs	r0, #0xff
	strb	r0, [r2]
	ldr	r0, [r5, #0x6c]
	str	r0, [r5, #0x58]
	ldr	r0, [r5, #0x70]
	str	r0, [r5, #0x5c]
	adds	r0, r5, #0
	adds	r0, #0x62
	strb	r7, [r0]
	adds	r1, r5, #0
	adds	r1, #0x84
	movs	r0, #0xf8
	strb	r0, [r1]
	movs	r4, #0xa9
	lsls	r4, r4, #2
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	beq	.L080DD38A
	adds	r0, r5, #0
	adds	r0, #0x30
	adds	r1, r4, #0
	bl	func_0805E5A4
	adds	r0, r5, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r7, [r0]
	strb	r1, [r6]
	strh	r4, [r5, #4]
.L080DD38A:
	ldr	r0, [r5, #0x58]
	asrs	r0, r0, #0x10
	adds	r1, r5, #0
	adds	r1, #0x54
	strh	r0, [r1]
	ldr	r0, [r5, #0x5c]
	asrs	r0, r0, #0x10
	adds	r1, #2
	strh	r0, [r1]
	ldrb	r0, [r6]
	cmp	r0, #0
	bne	.L080DD3C0
	adds	r0, r5, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DD3C4
	adds	r1, r5, #0
	adds	r1, #0x44
	movs	r0, #1
	strb	r0, [r1]
	b	.L080DD3C4
	.word	0x02A90000
	.byte	0x00
	.byte	0x00
.L080DD3C0:
	movs	r0, #0
	strb	r0, [r6]
.L080DD3C4:
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080DD180, .-func_080DD180

@ ------------------------------------------------------------
@ func_080DD3CC  @ ROM 0x0DD3CC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD3CC
	.type func_080DD3CC, %function
func_080DD3CC:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DD3CC, .-func_080DD3CC

@ ------------------------------------------------------------
@ func_080DD3D8  @ ROM 0x0DD3D8  (36 bytes, 18 ins)  [Stan: func_080DDC24 @ 080DDC24]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD3D8
	.type func_080DD3D8, %function
func_080DD3D8:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #5
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD3D8, .-func_080DD3D8

@ ------------------------------------------------------------
@ func_080DD3FC  @ ROM 0x0DD3FC  (46 bytes, 22 ins)  [Stan: func_080DDC48 @ 080DDC48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD3FC
	.type func_080DD3FC, %function
func_080DD3FC:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	ldr	r4, [r0, #0x68]
	asrs	r4, r4, #0x10
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD3FC, .-func_080DD3FC

@ ------------------------------------------------------------
@ func_080DD42C  @ ROM 0x0DD42C  (496 bytes, 229 ins)  [Stan: func_080DDC78 @ 080DDC78]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD42C
	.type func_080DD42C, %function
func_080DD42C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	adds	r6, r0, #0
	adds	r5, r6, #0
	adds	r5, #0x62
	movs	r4, #0
	ldrsb	r4, [r5, r4]
	cmp	r4, #1
	beq	.L080DD4D0
	cmp	r4, #1
	bgt	.L080DD456
	cmp	r4, #0
	beq	.L080DD468
	adds	r4, r6, #0
	adds	r4, #0x60
	movs	r0, #0x47
	adds	r0, r0, r6
	mov	r8, r0
	b	.L080DD5D2
.L080DD456:
	cmp	r4, #2
	bne	.L080DD45C
	b	.L080DD5BC
.L080DD45C:
	adds	r4, r6, #0
	adds	r4, #0x60
	movs	r1, #0x47
	adds	r1, r1, r6
	mov	r8, r1
	b	.L080DD5D2
.L080DD468:
	bl	func_080D099C
	asrs	r0, r0, #8
	movs	r1, #1
	ands	r0, r1
	adds	r0, #1
	strb	r0, [r5]
	adds	r5, r0, #0
	cmp	r5, #1
	bne	.L080DD4A2
	movs	r0, #4
	bl	func_080AB1C0
	lsls	r0, r0, #8
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r0, r0, r2
	adds	r4, r6, #0
	adds	r4, #0x60
	strh	r0, [r4]
	bl	func_080D099C
	asrs	r0, r0, #8
	ands	r0, r5
	lsls	r0, r0, #0xb
	adds	r1, r6, #0
	adds	r1, #0x64
	strh	r0, [r1]
	b	.L080DD4B8
.L080DD4A2:
	movs	r0, #2
	bl	func_080AB1C0
	lsls	r1, r0, #4
	subs	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, #0xb4
	adds	r0, r6, #0
	adds	r0, #0x60
	strh	r1, [r0]
	adds	r4, r0, #0
.L080DD4B8:
	movs	r0, #2
	bl	func_080AB1C0
	lsls	r0, r0, #2
	adds	r0, #0xc
	adds	r1, r6, #0
	adds	r1, #0x66
	strh	r0, [r1]
	movs	r3, #0x47
	adds	r3, r3, r6
	mov	r8, r3
	b	.L080DD5D2
.L080DD4D0:
	adds	r1, r6, #0
	adds	r1, #0x64
	ldrh	r0, [r1]
	movs	r7, #0xff
	lsls	r7, r7, #4
	ands	r7, r0
	mov	sb, r1
	cmp	r7, #0
	bne	.L080DD510
	ldr	r5, [pc, #0x28]
	ldrh	r0, [r6, #4]
	movs	r1, #0x47
	adds	r1, r1, r6
	mov	r8, r1
	cmp	r0, r5
	beq	.L080DD544
	adds	r0, r6, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r6, #0
	adds	r0, #0x44
	strb	r4, [r0]
	adds	r0, #2
	strb	r7, [r0]
	mov	r2, r8
	strb	r4, [r2]
	b	.L080DD542
	.word	0x02050000
	.byte	0x00
	.byte	0x00
.L080DD510:
	movs	r0, #0x80
	lsls	r0, r0, #4
	movs	r3, #0x47
	adds	r3, r3, r6
	mov	r8, r3
	cmp	r7, r0
	bne	.L080DD544
	movs	r5, #0x81
	lsls	r5, r5, #2
	ldrh	r0, [r6, #4]
	cmp	r0, r5
	beq	.L080DD544
	adds	r0, r6, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r6, #0
	adds	r0, #0x44
	movs	r1, #0
	strb	r4, [r0]
	adds	r0, #2
	strb	r1, [r0]
	mov	r0, r8
	strb	r4, [r0]
.L080DD542:
	strh	r5, [r6, #4]
.L080DD544:
	mov	r2, sb
	ldrh	r1, [r2]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x14
	movs	r5, #0xff
	ands	r1, r5
	adds	r0, r6, #0
	bl	func_0803A0B4
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	asrs	r4, r4, #0x10
	mov	r3, sb
	ldrh	r1, [r3]
	lsls	r1, r1, #0x10
	asrs	r1, r1, #0x14
	lsls	r1, r1, #1
	ands	r1, r5
	adds	r0, r6, #0
	bl	func_0803A0C8
	lsls	r0, r0, #0x10
	adds	r1, r6, #0
	adds	r1, #0x66
	ldrh	r1, [r1]
	mov	r2, sb
	ldrh	r2, [r2]
	adds	r1, r1, r2
	mov	r3, sb
	strh	r1, [r3]
	lsls	r4, r4, #6
	ldr	r2, [r6, #0x58]
	adds	r2, r2, r4
	str	r2, [r6, #0x58]
	asrs	r0, r0, #0xa
	ldr	r1, [r6, #0x5c]
	adds	r1, r1, r0
	str	r1, [r6, #0x5c]
	asrs	r2, r2, #0x10
	adds	r0, r6, #0
	adds	r0, #0x54
	strh	r2, [r0]
	ldr	r0, [r6, #0x5c]
	asrs	r0, r0, #0x10
	adds	r1, r6, #0
	adds	r1, #0x56
	strh	r0, [r1]
	ldr	r1, [r6, #0x68]
	ldr	r0, [pc, #0x10]
	adds	r4, r6, #0
	adds	r4, #0x60
	cmp	r1, r0
	bgt	.L080DD5D2
	movs	r2, #0x80
	lsls	r2, r2, #6
	adds	r0, r1, r2
	b	.L080DD5D0
	.word	0xFFFF0000
	.byte	0x07
	.byte	0x00
.L080DD5BC:
	ldr	r0, [r6, #0x68]
	adds	r4, r6, #0
	adds	r4, #0x60
	movs	r3, #0x47
	adds	r3, r3, r6
	mov	r8, r3
	cmp	r0, #0
	ble	.L080DD5D2
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
.L080DD5D0:
	str	r0, [r6, #0x68]
.L080DD5D2:
	ldrh	r0, [r4]
	subs	r0, #1
	movs	r1, #0
	strh	r0, [r4]
	lsls	r0, r0, #0x10
	cmp	r0, #0
	bge	.L080DD5E6
	adds	r0, r6, #0
	adds	r0, #0x62
	strb	r1, [r0]
.L080DD5E6:
	mov	r2, r8
	ldrb	r0, [r2]
	cmp	r0, #0
	bne	.L080DD60C
	adds	r0, r6, #0
	adds	r0, #0x30
	bl	func_0805E634
	lsls	r0, r0, #0x1e
	cmp	r0, #0
	bge	.L080DD610
	adds	r1, r6, #0
	adds	r1, #0x44
	movs	r0, #1
	strb	r0, [r1]
	b	.L080DD610
	.word	0xE0000000
	.byte	0xFF
	.byte	0xFF
.L080DD60C:
	mov	r3, r8
	strb	r1, [r3]
.L080DD610:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0xF75CB500
	.word	0xBC01FB61
	.word	0x00004700
	.size func_080DD42C, .-func_080DD42C

@ ------------------------------------------------------------
@ func_080DD628  @ ROM 0x0DD628  (36 bytes, 18 ins)  [Stan: func_080DDE74 @ 080DDE74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD628
	.type func_080DD628, %function
func_080DD628:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #4
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD628, .-func_080DD628

@ ------------------------------------------------------------
@ func_080DD64C  @ ROM 0x0DD64C  (44 bytes, 21 ins)  [Stan: func_080DDE98 @ 080DDE98]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD64C
	.type func_080DD64C, %function
func_080DD64C:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD64C, .-func_080DD64C

@ ------------------------------------------------------------
@ func_080DD678  @ ROM 0x0DD678  (68 bytes, 32 ins)  [Stan: func_080DDEC4 @ 080DDEC4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD678
	.type func_080DD678, %function
func_080DD678:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #6
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD6B6
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD6B6
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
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
.L080DD6B6:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x00000806
	.size func_080DD678, .-func_080DD678

@ ------------------------------------------------------------
@ func_080DD6C0  @ ROM 0x0DD6C0  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD6C0
	.type func_080DD6C0, %function
func_080DD6C0:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DD6C0, .-func_080DD6C0

@ ------------------------------------------------------------
@ func_080DD6CC  @ ROM 0x0DD6CC  (36 bytes, 18 ins)  [Stan: func_080DDF18 @ 080DDF18]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD6CC
	.type func_080DD6CC, %function
func_080DD6CC:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #3
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD6CC, .-func_080DD6CC

@ ------------------------------------------------------------
@ func_080DD6F0  @ ROM 0x0DD6F0  (44 bytes, 21 ins)  [Stan: func_080DDF3C @ 080DDF3C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD6F0
	.type func_080DD6F0, %function
func_080DD6F0:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #8
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD6F0, .-func_080DD6F0

@ ------------------------------------------------------------
@ func_080DD71C  @ ROM 0x0DD71C  (68 bytes, 32 ins)  [Stan: func_080DDF68 @ 080DDF68]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD71C
	.type func_080DD71C, %function
func_080DD71C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #7
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD75A
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD75A
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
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
.L080DD75A:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x000003DB
	.size func_080DD71C, .-func_080DD71C

@ ------------------------------------------------------------
@ func_080DD764  @ ROM 0x0DD764  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD764
	.type func_080DD764, %function
func_080DD764:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DD764, .-func_080DD764

@ ------------------------------------------------------------
@ func_080DD770  @ ROM 0x0DD770  (36 bytes, 18 ins)  [Stan: func_080DDFBC @ 080DDFBC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD770
	.type func_080DD770, %function
func_080DD770:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #2
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD770, .-func_080DD770

@ ------------------------------------------------------------
@ func_080DD794  @ ROM 0x0DD794  (44 bytes, 21 ins)  [Stan: func_080DDFE0 @ 080DDFE0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD794
	.type func_080DD794, %function
func_080DD794:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #8
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD794, .-func_080DD794

@ ------------------------------------------------------------
@ func_080DD7C0  @ ROM 0x0DD7C0  (68 bytes, 32 ins)  [Stan: func_080DE00C @ 080DE00C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD7C0
	.type func_080DD7C0, %function
func_080DD7C0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD7FE
	ldr	r0, [r4, #0x50]
	adds	r5, r0, #0
	adds	r5, #0x10
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD7FE
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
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
.L080DD7FE:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0xF75CB500
	.word	0xBC01FA6D
	.word	0x00004700
	.size func_080DD7C0, .-func_080DD7C0

@ ------------------------------------------------------------
@ func_080DD810  @ ROM 0x0DD810  (36 bytes, 18 ins)  [Stan: func_080DE05C @ 080DE05C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD810
	.type func_080DD810, %function
func_080DD810:
	ldrb	r3, [r1]
	movs	r2, #0x10
	rsbs	r2, r2, #0
	ands	r2, r3
	movs	r3, #1
	orrs	r2, r3
	strb	r2, [r1]
	ldr	r2, [r0, #0x50]
	str	r2, [r1, #4]
	adds	r2, r0, #0
	adds	r2, #0x54
	ldrh	r2, [r2]
	strh	r2, [r1, #8]
	adds	r0, #0x56
	ldrh	r0, [r0]
	strh	r0, [r1, #0xa]
	bx	lr
	movs	r0, r0
	.size func_080DD810, .-func_080DD810

@ ------------------------------------------------------------
@ func_080DD834  @ ROM 0x0DD834  (44 bytes, 21 ins)  [Stan: func_080DE080 @ 080DE080]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD834
	.type func_080DD834, %function
func_080DD834:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r4, #0x54
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp]
	adds	r4, r0, #0
	adds	r4, #0x56
	movs	r5, #0
	ldrsh	r4, [r4, r5]
	str	r4, [sp, #4]
	movs	r4, #0
	str	r4, [sp, #8]
	movs	r4, #2
	str	r4, [sp, #0xc]
	bl	func_08039D24
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD834, .-func_080DD834

@ ------------------------------------------------------------
@ func_080DD860  @ ROM 0x0DD860  (120 bytes, 55 ins)  [Stan: func_080DE0AC @ 080DE0AC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD860
	.type func_080DD860, %function
func_080DD860:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r1, r4, #0
	adds	r1, #0x50
	movs	r2, #0x80
	lsls	r2, r2, #8
	bl	func_08039F14
	cmp	r0, #0
	beq	.L080DD8D2
	adds	r0, r4, #0
	adds	r0, #0x62
	movs	r6, #0
	ldrsb	r6, [r0, r6]
	cmp	r6, #0
	bne	.L080DD8A8
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x20]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD8D2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r6, [r0]
	b	.L080DD8CC
	.word	0x000009B6
.L080DD8A8:
	ldr	r0, [r4, #0x50]
	ldr	r1, [pc, #0x2c]
	adds	r5, r0, r1
	ldrh	r0, [r4, #4]
	cmp	r0, r5
	beq	.L080DD8D2
	adds	r0, r4, #0
	adds	r0, #0x30
	adds	r1, r5, #0
	bl	func_0805E5A4
	adds	r0, r4, #0
	adds	r0, #0x44
	movs	r2, #0
	movs	r1, #1
	strb	r1, [r0]
	adds	r0, #2
	strb	r2, [r0]
.L080DD8CC:
	adds	r0, #1
	strb	r1, [r0]
	strh	r5, [r4, #4]
.L080DD8D2:
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x000009BA
	.size func_080DD860, .-func_080DD860

@ ------------------------------------------------------------
@ func_080DD8DC  @ ROM 0x0DD8DC  (10 bytes, 4 ins)
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD8DC
	.type func_080DD8DC, %function
func_080DD8DC:
	push	{lr}
	bl	func_08039CE4
	pop	{r0}
	bx	r0
	.size func_080DD8DC, .-func_080DD8DC

@ ------------------------------------------------------------
@ func_080DD8E8  @ ROM 0x0DD8E8  (78 bytes, 38 ins)  [Stan: func_080DE134 @ 080DE134]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD8E8
	.type func_080DD8E8, %function
func_080DD8E8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	ldr	r2, [r0]
	ldr	r2, [r2]
	mov	sb, r2
	ldr	r2, [r1, #8]
	mov	r8, r2
	ldr	r7, [r1]
	adds	r5, r0, #0
	adds	r5, #0xc
	ldr	r1, [r0, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	adds	r6, r1, #0
	adds	r6, #0xc
	cmp	r5, r6
	beq	.L080DD92A
.L080DD90E:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.L080DD924
	ldr	r0, [r1, #0x4c]
	ldr	r4, [r0, #0x10]
	adds	r0, r1, #0
	mov	r1, sb
	mov	r2, r8
	adds	r3, r7, #0
	bl	func_080D30D4
.L080DD924:
	adds	r5, #4
	cmp	r5, r6
	bne	.L080DD90E
.L080DD92A:
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_080DD8E8, .-func_080DD8E8

@ ------------------------------------------------------------
@ func_080DD938  @ ROM 0x0DD938  (48 bytes, 23 ins)  [Stan: func_080DE184 @ 080DE184]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD938
	.type func_080DD938, %function
func_080DD938:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r4, #0xc
	ldr	r1, [r0, #8]
	lsls	r1, r1, #2
	adds	r1, r1, r0
	adds	r5, r1, #0
	adds	r5, #0xc
	cmp	r4, r5
	beq	.L080DD962
.L080DD94C:
	ldr	r2, [r4]
	cmp	r2, #0
	beq	.L080DD95C
	ldr	r0, [r2, #0x4c]
	ldr	r1, [r0, #0xc]
	adds	r0, r2, #0
	bl	func_080D30C8
.L080DD95C:
	adds	r4, #4
	cmp	r4, r5
	bne	.L080DD94C
.L080DD962:
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080DD938, .-func_080DD938

@ ------------------------------------------------------------
@ func_080DD968  @ ROM 0x0DD968  (104 bytes, 47 ins)  [Stan: func_080DE1B4 @ 080DE1B4]
@   refs: 0x080E5A20, 0x080E6B14
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD968
	.type func_080DD968, %function
func_080DD968:
	push	{r4, r5, lr}
	sub	sp, #0x10
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r4, #4]
	ldr	r0, [r4, #8]
	lsls	r0, r0, #2
	adds	r0, r0, r4
	adds	r0, #0xc
	str	r0, [sp, #4]
	adds	r0, r4, #0
	adds	r0, #0xc
	str	r0, [sp, #0xc]
	b	.L080DD9A6
	.word	0x6B140000
	.byte	0x0E
	.byte	0x08
.L080DD98C:
	subs	r0, r2, #4
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.L080DD9A0
	ldr	r0, [r1, #0x4c]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DD9A0:
	ldr	r0, [sp, #4]
	subs	r0, #4
	str	r0, [sp, #4]
.L080DD9A6:
	ldr	r2, [sp, #4]
	ldr	r0, [sp, #0xc]
	movs	r1, #0
	cmp	r2, r0
	bne	.L080DD9B2
	movs	r1, #1
.L080DD9B2:
	cmp	r1, #0
	beq	.L080DD98C
	ldr	r0, [pc, #0x18]
	str	r0, [r4, #4]
	movs	r0, #1
	ands	r0, r5
	cmp	r0, #0
	beq	.L080DD9C8
	adds	r0, r4, #0
	bl	func_08000608
.L080DD9C8:
	add	sp, #0x10
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E5A20
	.size func_080DD968, .-func_080DD968

@ ------------------------------------------------------------
@ func_080DD9D4  @ ROM 0x0DD9D4  (26 bytes, 12 ins)  [Stan: func_080DE220 @ 080DE220]
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DD9D4
	.type func_080DD9D4, %function
func_080DD9D4:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DD9EA
	adds	r0, r2, #0
	bl	func_08000608
.L080DD9EA:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.word	0xB088B510
	.word	0x46691C04
	.word	0x70082000
	.word	0x1D207020
	.word	0xFC6CF7F5
	.word	0xB0081C20
	.word	0xBC02BC10
	.word	0x00004708
	.size func_080DD9D4, .-func_080DD9D4

@ ------------------------------------------------------------
@ func_080DDA14  @ ROM 0x0DDA14  (26 bytes, 12 ins)
@   refs: 0x080E6B38
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DDA14
	.type func_080DDA14, %function
func_080DDA14:
	push	{lr}
	adds	r2, r0, #0
	ldr	r0, [pc, #0x14]
	str	r0, [r2]
	movs	r0, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DDA2A
	adds	r0, r2, #0
	bl	func_08000608
.L080DDA2A:
	pop	{r0}
	bx	r0
	.word	0x080E6B38
	.size func_080DDA14, .-func_080DDA14

@ ------------------------------------------------------------
@ func_080DDA34  @ ROM 0x0DDA34  (12 bytes, 5 ins)  [Stan: func_080DE280 @ 080DE280]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DDA34
	.type func_080DDA34, %function
func_080DDA34:
	push	{lr}
	subs	r0, #4
	bl	func_080E00A8
	pop	{r0}
	bx	r0
	.size func_080DDA34, .-func_080DDA34

@ ------------------------------------------------------------
@ func_080DDA40  @ ROM 0x0DDA40  (12 bytes, 5 ins)  [Stan: func_080DE28C @ 080DE28C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DDA40
	.type func_080DDA40, %function
func_080DDA40:
	push	{lr}
	subs	r0, #0xc
	bl	func_080E00A8
	pop	{r0}
	bx	r0
	.size func_080DDA40, .-func_080DDA40

@ ------------------------------------------------------------
@ func_080DDA4C  @ ROM 0x0DDA4C  (40 bytes, 19 ins)  [Stan: func_080DE298 @ 080DE298]
@   refs: 0x080DDA7C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DDA4C
	.type func_080DDA4C, %function
func_080DDA4C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x30
	subs	r0, #0xc
	mov	r8, r0
	subs	r1, #2
	ldr	r0, [pc, #0x14]
	cmp	r1, r0
	bls	.L080DDA68
	bl	func_080DF834
.L080DDA68:
	lsls	r0, r1, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000141
	.word	0x080DDA7C
	.word	0x080DEF04
	.word	0x080DF07A
	.word	0x080DF0B8
	.word	0x080DF0F4
	.word	0x080DF150
	.word	0x080DF834
	.word	0x080DF1A2
	.word	0x080DF266
	.word	0x080DF204
	.word	0x080DF2C8
	.word	0x080DF32A
	.word	0x080DF36A
	.word	0x080DF3C4
	.word	0x080DF3D8
	.word	0x080DF834
	.word	0x080DF410
	.word	0x080DF476
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DECCE
	.word	0x080DED9C
	.word	0x080DEDEC
	.word	0x080DEE12
	.word	0x080DEE64
	.word	0x080DEE76
	.word	0x080DEEFC
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DDF84
	.word	0x080DE062
	.word	0x080DE130
	.word	0x080DE082
	.word	0x080DE0D8
	.word	0x080DE188
	.word	0x080DE258
	.word	0x080DE36C
	.word	0x080DE4C0
	.word	0x080DE568
	.word	0x080DE652
	.word	0x080DE782
	.word	0x080DE8EA
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DEACC
	.word	0x080DEBA4
	.word	0x080DF834
	.word	0x080DEAA0
	.word	0x080DF4AA
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF7F4
	.word	0x080DF834
	.word	0x080DF722
	.word	0x080DF7A6
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF80C
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF6EE
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF510
	.word	0x080DF534
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF4EC
	.word	0x080DF4D8
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF834
	.word	0x080DF560
	.word	0x080DF5EA
	.word	0x080DF640
	.word	0x080DF6B2
	.word	0x080DF76E
	.word	0x080DF010
	.word	0x008020DB
	.word	0x68054440
	.word	0x2D001C06
	.word	0x20E8D157
	.word	0x44400080
	.word	0x28007800
	.word	0x2004D129
	.word	0xFB18F722
	.word	0xA8041C04
	.word	0xF9DCF72A
	.word	0xF729A805
	.word	0xA905FBB1
	.word	0x90002001
	.word	0x9001A804
	.word	0x1C209102
	.word	0x221F2100
	.word	0xF7722300
	.word	0x1C35FD41
	.word	0x68301C04
	.word	0xD0044284
	.word	0xD0022800
	.word	0xF7722103
	.word	0x602CFD5D
	.word	0x2102A805
	.word	0xFB9AF729
	.word	0x2102A804
	.word	0xF9BEF72A
	.word	0x2004E027
	.word	0xFAEEF722
	.word	0xA8041C04
	.word	0xF9B2F72A
	.word	0xF729A805
	.word	0xA805FB87
	.word	0xA9049500
	.word	0x90029101
	.word	0x21001C20
	.word	0x2300221F
	.word	0xFD18F772
	.word	0x1C041C35
	.word	0x42846830
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFD34F772
	.word	0xA805602C
	.word	0xF7292102
	.word	0xA804FB71
	.word	0xF72A2102
	.word	0x6830F995
	.word	0xFD3CF772
	.word	0xD1012803
	.word	0xFBF0F001
	.word	0xF7726830
	.word	0x21D9FD49
	.word	0x44410089
	.word	0xF0012002
	.word	0x20DBFBE6
	.word	0x44400080
	.word	0x28006800
	.word	0xF001D101
	.word	0xF772FBDF
	.word	0x21D9FD45
	.word	0x44410089
	.word	0xF0012003
	.word	0x22E0FBD6
	.word	0x44420052
	.word	0x00886811
	.word	0x6AC34440
	.word	0xD0012900
	.word	0x60101E48
	.word	0x320C4642
	.word	0x42836910
	.word	0x6951D806
	.word	0x18400098
	.word	0x68006991
	.word	0xE0001809
	.word	0x20DB4908
	.word	0x44400080
	.word	0x28006800
	.word	0xF001D101
	.word	0x2240FBB7
	.word	0xFD3CF772
	.word	0x008921D9
	.word	0x20044441
	.word	0xFBADF001
	.word	0x080F11FC
	.word	0x005222E0
	.word	0x68114442
	.word	0x44400088
	.word	0x29006AC3
	.word	0x1E48D001
	.word	0x46426010
	.word	0x6910320C
	.word	0xD8064283
	.word	0x00986951
	.word	0x69911840
	.word	0x18096800
	.word	0x4909E000
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFB8CF001
	.word	0xF7722200
	.word	0x21D9FD11
	.word	0x44410089
	.word	0xF0012004
	.word	0x0000FB82
	.word	0x080F11FC
	.word	0x005222E0
	.word	0x68114442
	.word	0x44400088
	.word	0x29006AC3
	.word	0x1E48D001
	.word	0x46426010
	.word	0x6910320C
	.word	0xD8064283
	.word	0x00986951
	.word	0x69911840
	.word	0x18096800
	.word	0x4909E000
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFB60F001
	.word	0x00522280
	.word	0xFCE4F772
	.word	0x008921D9
	.word	0x20044441
	.word	0xFB55F001
	.word	0x080F11FC
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68071818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006805
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180E6800
	.word	0x4E05E000
	.word	0x42856920
	.word	0x6961D808
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x21004B0E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFB02F001
	.word	0xD1012A00
	.word	0xFAFEF001
	.word	0xD1012B00
	.word	0xFAFAF001
	.word	0x91019100
	.word	0x1C319102
	.word	0xFCBAF772
	.word	0x008921D9
	.word	0x20074441
	.word	0xFAEDF001
	.word	0x080F11FC
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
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
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180D6800
	.word	0x4D05E000
	.word	0x42866920
	.word	0x6961D808
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464E6961
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x2400490D
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFA82F001
	.word	0xD1012A00
	.word	0xFA7EF001
	.word	0xD1012B00
	.word	0xFA7AF001
	.word	0xD1092900
	.word	0x94019400
	.word	0x1C299402
	.word	0xFC38F772
	.word	0x0000E008
	.word	0x080F11FC
	.word	0x94019100
	.word	0x1C299402
	.word	0xFC2EF772
	.word	0x008921D9
	.word	0x20074441
	.word	0xFA61F001
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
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
	.word	0x29006805
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180E6800
	.word	0x4E05E000
	.word	0x42856920
	.word	0x6961D808
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464F6961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE002180D
	.word	0x080F11FC
	.word	0x69204D05
	.word	0xD8094582
	.word	0x46576961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x20DB490B
	.word	0x44400080
	.word	0x2C006804
	.word	0xF001D101
	.word	0x2A00F9E1
	.word	0xF001D101
	.word	0x2B00F9DD
	.word	0xF001D101
	.word	0x2D00F9D9
	.word	0x9500D106
	.word	0x95029501
	.word	0x0000E007
	.word	0x080F11FC
	.word	0xD1072900
	.word	0x91019500
	.word	0x1C209102
	.word	0xF7721C31
	.word	0xE007FB8D
	.word	0x91019500
	.word	0x90022000
	.word	0x1C311C20
	.word	0xFB84F772
	.word	0x008921D9
	.word	0x20074441
	.word	0xF9B7F001
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68051818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180B
	.word	0x69204B05
	.word	0xD8094285
	.word	0x00A86961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x21004A0F
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xF97CF001
	.word	0xD1012B00
	.word	0xF978F001
	.word	0xD1012A00
	.word	0xF974F001
	.word	0x91019100
	.word	0x91039102
	.word	0x23001C19
	.word	0xFB20F772
	.word	0x008921D9
	.word	0x20074441
	.word	0xF965F001
	.word	0x080F11FC
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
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
	.word	0x300C4640
	.word	0x1C046901
	.word	0xD806428B
	.word	0x00986961
	.word	0x69A11840
	.word	0x180D6800
	.word	0x4D05E000
	.word	0x42866920
	.word	0x6961D808
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE002180A
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x21004B0E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xF912F001
	.word	0xD1012D00
	.word	0xF90EF001
	.word	0xD1012A00
	.word	0xF90AF001
	.word	0xD10B2B00
	.word	0x93019300
	.word	0x93039302
	.word	0x23001C29
	.word	0xFAB4F772
	.word	0x0000E009
	.word	0x080F11FC
	.word	0x91019100
	.word	0x91039102
	.word	0xF7721C29
	.word	0x21D9FAA9
	.word	0x44410089
	.word	0xF0012007
	.word	0x4643F8EE
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006807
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
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180D
	.word	0x69204D05
	.word	0xD8094286
	.word	0x00B06961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464E6961
	.word	0x184000B0
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x2400490E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xF884F001
	.word	0xD1012D00
	.word	0xF880F001
	.word	0xD1012A00
	.word	0xF87CF001
	.word	0xD10B2B00
	.word	0x93019300
	.word	0x93039302
	.word	0x23001C29
	.word	0xFA26F772
	.word	0x0000E013
	.word	0x080F11FC
	.word	0xD1072900
	.word	0x94019400
	.word	0x94039402
	.word	0xF7721C29
	.word	0xE006FA19
	.word	0x94019100
	.word	0x94039402
	.word	0xF7721C29
	.word	0x21D9FA11
	.word	0x44410089
	.word	0xF0012007
	.word	0x4643F856
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x46826800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68051818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180E
	.word	0x69204E05
	.word	0xD8094285
	.word	0x00A86961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094287
	.word	0x00B86961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464F6961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE002180D
	.word	0x080F11FC
	.word	0x69204D05
	.word	0xD8094582
	.word	0x46576961
	.word	0x184000B8
	.word	0x680069A1
	.word	0xE0021809
	.word	0x080F11FC
	.word	0x2400490E
	.word	0x008020DB
	.word	0x68004440
	.word	0xD1012800
	.word	0xFFD4F000
	.word	0xD1012E00
	.word	0xFFD0F000
	.word	0xD1012A00
	.word	0xFFCCF000
	.word	0xD10B2B00
	.word	0x93019300
	.word	0x93039302
	.word	0x23001C31
	.word	0xF976F772
	.word	0x0000E017
	.word	0x080F11FC
	.word	0xD1012D00
	.word	0xE0029400
	.word	0xD1072900
	.word	0x94019500
	.word	0x94039402
	.word	0xF7721C31
	.word	0xE006F965
	.word	0x91019500
	.word	0x94039402
	.word	0xF7721C31
	.word	0x21D9F95D
	.word	0x44410089
	.word	0xF0002007
	.word	0x4643FFA2
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x46846800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x46826800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x46816800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68051818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x46406010
	.word	0x6901300C
	.word	0x428B1C04
	.word	0x6961D806
	.word	0x18400098
	.word	0x680069A1
	.word	0xE000180F
	.word	0x69204F05
	.word	0xD8094285
	.word	0x00A86961
	.word	0x69A11840
	.word	0x180A6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204A05
	.word	0xD8094286
	.word	0x00B06961
	.word	0x69A11840
	.word	0x180B6800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x69204B05
	.word	0xD8094581
	.word	0x464D6961
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180E
	.word	0x080F11FC
	.word	0x69204E05
	.word	0xD8094582
	.word	0x46556961
	.word	0x184000A8
	.word	0x680069A1
	.word	0xE002180D
	.word	0x080F11FC
	.word	0x69204D06
	.word	0xD80B4584
	.word	0x46816960
	.word	0x00884661
	.word	0x69A14448
	.word	0x18096800
	.word	0x0000E003
	.word	0x080F11FC
	.word	0x20DB490E
	.word	0x44400080
	.word	0x2C006804
	.word	0xF000D101
	.word	0x2F00FF07
	.word	0xF000D101
	.word	0x2A00FF03
	.word	0xF000D101
	.word	0x2B00FEFF
	.word	0x9300D10C
	.word	0x93029301
	.word	0x1C209303
	.word	0x23001C39
	.word	0xF8A8F772
	.word	0x0000E024
	.word	0x080F11FC
	.word	0xD1042E00
	.word	0x96019600
	.word	0x96039602
	.word	0x2D00E00C
	.word	0x9600D104
	.word	0x95029501
	.word	0xE0059503
	.word	0xD1082900
	.word	0x95019600
	.word	0x91039102
	.word	0x1C391C20
	.word	0xF88CF772
	.word	0x9600E008
	.word	0x91029501
	.word	0x90032000
	.word	0x1C391C20
	.word	0xF882F772
	.word	0x008921D9
	.word	0x20074441
	.word	0xFEC7F000
	.word	0x005222E0
	.word	0x68104442
	.word	0x44400080
	.word	0x20E66AC1
	.word	0x44400080
	.word	0x68108001
	.word	0xD0012800
	.word	0x60103801
	.word	0x008921D9
	.word	0x20084441
	.word	0xFEB1F000
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68041818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x2B046010
	.word	0xF000D901
	.word	0x0098FE97
	.word	0x18404901
	.word	0x46876800
	.word	0x080DEB10
	.word	0x080DEB24
	.word	0x080DEB2A
	.word	0x080DEB30
	.word	0x080DEB34
	.word	0x080DEB38
	.word	0x23002502
	.word	0x2501E008
	.word	0xE0052300
	.word	0xE0022502
	.word	0xE0002501
	.word	0x23012500
	.word	0xD00D2C01
	.word	0xDC032C01
	.word	0xD0052C00
	.word	0xFE72F000
	.word	0xD0092C02
	.word	0xFE6EF000
	.word	0xE0064900
	.word	0x00001112
	.word	0xE0024900
	.word	0x00000889
	.word	0x20DC490D
	.word	0x44400080
	.word	0x1C2A6800
	.word	0xFC06F72A
	.word	0x008921D9
	.word	0x20054441
	.word	0x21E86008
	.word	0x44410089
	.word	0x70082000
	.word	0x2D022100
	.word	0x2101D100
	.word	0x44404803
	.word	0xF0007001
	.word	0x0000FE4B
	.word	0x00000444
	.word	0x000003A1
	.word	0x33304643
	.word	0x005222E0
	.word	0x68114442
	.word	0x38040088
	.word	0x68041818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x2B046010
	.word	0xF000D901
	.word	0x0098FE2B
	.word	0x18404901
	.word	0x46876800
	.word	0x080DEBE8
	.word	0x080DEBFC
	.word	0x080DEC02
	.word	0x080DEC08
	.word	0x080DEC0C
	.word	0x080DEC10
	.word	0x23002602
	.word	0x2601E008
	.word	0xE0052300
	.word	0xE0022602
	.word	0xE0002601
	.word	0x23012600
	.word	0xD00D2C01
	.word	0xDC032C01
	.word	0xD0052C00
	.word	0xFE06F000
	.word	0xD0092C02
	.word	0xFE02F000
	.word	0xE0064900
	.word	0x00001112
	.word	0xE0024900
	.word	0x00000889
	.word	0x20DC491A
	.word	0x44400080
	.word	0x1C326800
	.word	0xFB84F72A
	.word	0x008921D9
	.word	0x20064441
	.word	0x21E86008
	.word	0x44410089
	.word	0x70082000
	.word	0x2E022100
	.word	0x2101D100
	.word	0x44404810
	.word	0x46457001
	.word	0x1C283504
	.word	0xFE54F729
	.word	0x1C281C04
	.word	0xFE50F729
	.word	0x22E08800
	.word	0x1C110112
	.word	0x80204308
	.word	0xD10F2E01
	.word	0xF7291C28
	.word	0x1C04FE45
	.word	0x1C283450
	.word	0xFE40F729
	.word	0x88003050
	.word	0xE00E2180
	.word	0x00000444
	.word	0x000003A1
	.word	0xF7291C28
	.word	0x1C04FE35
	.word	0x1C283450
	.word	0xFE30F729
	.word	0x88003050
	.word	0x430821C0
	.word	0xF0008020
	.word	0x4643FDB1
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x900B6800
	.word	0xD0012900
	.word	0x60101E48
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x008020DA
	.word	0x68004440
	.word	0x46AA6805
	.word	0x44B226B0
	.word	0x4F1CAE04
	.word	0x464946B9
	.word	0x8832400B
	.word	0x1C294D1A
	.word	0x43194011
	.word	0x04248031
	.word	0x273F0C22
	.word	0x466146BC
	.word	0x0092400A
	.word	0x46B87877
	.word	0x1C192303
	.word	0x40394647
	.word	0x70714311
	.word	0x46490DA4
	.word	0x8872400C
	.word	0x40111C29
	.word	0x80714321
	.word	0x04229C0B
	.word	0x46670C11
	.word	0x00894039
	.word	0x402378F4
	.word	0x70F3430B
	.word	0x46490D92
	.word	0x88B1400A
	.word	0x4315400D
	.word	0x465480B5
	.word	0x1C316822
	.word	0xF99EF7F4
	.word	0xFD50F000
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x36304646
	.word	0x006D25E0
	.word	0x68294445
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60281E48
	.word	0x00886829
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x682C6028
	.word	0x380400A0
	.word	0x68061830
	.word	0xD0012C00
	.word	0x60281E60
	.word	0x008020DA
	.word	0x68004440
	.word	0x6A4C6801
	.word	0xFC26F000
	.word	0x008020DA
	.word	0x68004440
	.word	0x6A896801
	.word	0xF966F7F4
	.word	0x28000600
	.word	0xF000D001
	.word	0x21D9FD15
	.word	0x44410089
	.word	0xF000200A
	.word	0x4643FD0E
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x29006804
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68031818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x0C010420
	.word	0x008020DD
	.word	0x2B014440
	.word	0x2B01D04E
	.word	0x2B00DC03
	.word	0xF000D046
	.word	0x2B02FCED
	.word	0xF000D001
	.word	0xE047FCE9
	.word	0x008020DD
	.word	0xF7294440
	.word	0xF000FEBD
	.word	0x6820FCE1
	.word	0x4643E029
	.word	0x22E03330
	.word	0x44420052
	.word	0x00886811
	.word	0x18183804
	.word	0x29006807
	.word	0x1E48D001
	.word	0x68116010
	.word	0x38040088
	.word	0x68061818
	.word	0xD0012900
	.word	0x60101E48
	.word	0x008020E2
	.word	0x68044440
	.word	0x043F6845
	.word	0xD00842AC
	.word	0xF7296820
	.word	0x0600FF0F
	.word	0xD0D82800
	.word	0x42AC3404
	.word	0x1F28D1F6
	.word	0x0C396800
	.word	0xD00D2E01
	.word	0xDC032E01
	.word	0xD0052E00
	.word	0xFCACF000
	.word	0xD0092E02
	.word	0xFCA8F000
	.word	0xFE46F729
	.word	0xFCA4F000
	.word	0xFE50F729
	.word	0xFCA0F000
	.word	0xFE60F729
	.word	0xFC9CF000
	.word	0xFF78F729
	.word	0xFC98F000
	.word	0x35304645
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68001828
	.word	0x2900900A
	.word	0x1E48D001
	.word	0x68196018
	.word	0x38040088
	.word	0x68001828
	.word	0x29004682
	.word	0x1E48D001
	.word	0x68196018
	.word	0x38040088
	.word	0x68041828
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18283804
	.word	0x2A006806
	.word	0x1E50D001
	.word	0x25DA6018
	.word	0x444500AD
	.word	0x68016828
	.word	0x1C316C0A
	.word	0xF8B0F7F4
	.word	0x2F001C07
	.word	0xF000D101
	.word	0x6828FC5F
	.word	0x69496801
	.word	0xF8A4F7F4
	.word	0x4D21A906
	.word	0x464646A8
	.word	0x880B4030
	.word	0x1C2A4D1F
	.word	0x4302401A
	.word	0x0424800A
	.word	0x203F0C22
	.word	0x40024681
	.word	0x784E0092
	.word	0x1C182303
	.word	0x43104030
	.word	0x0DA47048
	.word	0x40144642
	.word	0x1C28884A
	.word	0x43204010
	.word	0x46548048
	.word	0x0C100422
	.word	0x4030464E
	.word	0x78CC0080
	.word	0x43034023
	.word	0x0D9270CB
	.word	0x40024640
	.word	0x40058888
	.word	0x808D4315
	.word	0x1C20AC04
	.word	0xF7F42206
	.word	0xA90AF8B1
	.word	0x71A17809
	.word	0xA9041C38
	.word	0xFF5CF752
	.word	0x6A016978
	.word	0xF7F41C38
	.word	0xF000F863
	.word	0x0000FC17
	.word	0x000003FF
	.word	0xFFFFFC00
	.word	0x33304643
	.word	0x004921E0
	.word	0x680A4441
	.word	0x38040090
	.word	0x68061818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006805
	.word	0x1E50D001
	.word	0x680A6008
	.word	0x38040090
	.word	0x68031818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F41C19
	.word	0x1C04F835
	.word	0xD1002C00
	.word	0x1C29E3E4
	.word	0xF882F753
	.word	0x1C311C20
	.word	0xF886F753
	.word	0x4640E3DC
	.word	0x22E03030
	.word	0x44420052
	.word	0x00996813
	.word	0x18413904
	.word	0x1C05680E
	.word	0x2B001C14
	.word	0x1E58D001
	.word	0x20DA6020
	.word	0x44400080
	.word	0x68016800
	.word	0x1C316C0A
	.word	0xF810F7F4
	.word	0x28002100
	.word	0x6881D000
	.word	0xE06A140A
	.word	0x30304640
	.word	0x005222E0
	.word	0x68134442
	.word	0x39040099
	.word	0x680E1841
	.word	0x1C141C05
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C31
	.word	0x2100FFF1
	.word	0xD0E12800
	.word	0xE7DF68C1
	.word	0x33304643
	.word	0x004921E0
	.word	0x680A4441
	.word	0x38040090
	.word	0x68041818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006803
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0x1C196C0A
	.word	0xFFCCF7F3
	.word	0x29001C01
	.word	0xE37BD100
	.word	0x78003020
	.word	0xD10042A0
	.word	0x1C08E376
	.word	0xF7521C21
	.word	0xE371FEEF
	.word	0x30304640
	.word	0x005222E0
	.word	0x68134442
	.word	0x39040099
	.word	0x680E1841
	.word	0x1C141C05
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C31
	.word	0x2800FFA5
	.word	0x3020D002
	.word	0xE0007802
	.word	0x68212200
	.word	0xD9002963
	.word	0x0088E34E
	.word	0x60021828
	.word	0x60201C48
	.word	0x4644E348
	.word	0x23E03430
	.word	0x4443005B
	.word	0x00886819
	.word	0x18203804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68051820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x20DA6018
	.word	0x44400080
	.word	0x68016800
	.word	0x1C216C0A
	.word	0xFF6CF7F3
	.word	0xD1002800
	.word	0x0432E31C
	.word	0xF7521C29
	.word	0xE317FF4D
	.word	0x34304644
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006805
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C21
	.word	0x2800FF3B
	.word	0xE2EBD100
	.word	0x1C290432
	.word	0xFF36F752
	.word	0x4644E2E6
	.word	0x23E03430
	.word	0x4443005B
	.word	0x00886819
	.word	0x18203804
	.word	0x29006806
	.word	0x1E48D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68051820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x20DA6018
	.word	0x44400080
	.word	0x68016800
	.word	0x1C216C0A
	.word	0xFF0AF7F3
	.word	0xD1002800
	.word	0x1C29E2BA
	.word	0xF7521C32
	.word	0xE2B5FEEB
	.word	0x34304644
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68061820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006805
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C21
	.word	0x2800FED9
	.word	0xE289D100
	.word	0x1C321C29
	.word	0xFED4F752
	.word	0x21E0E284
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC34440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C19
	.word	0x21E7FEBD
	.word	0x44410089
	.word	0x28006008
	.word	0xE267D100
	.word	0x008921D9
	.word	0x20094441
	.word	0x4643E261
	.word	0x21E03330
	.word	0x44410049
	.word	0x0090680A
	.word	0x18183804
	.word	0x2A006804
	.word	0x1E50D001
	.word	0x680A6008
	.word	0x38040090
	.word	0x68031818
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C19
	.word	0x1C01FE91
	.word	0xD1002900
	.word	0x8C48E240
	.word	0xD10042A0
	.word	0x1C08E23C
	.word	0xF7521C21
	.word	0xE237FDC1
	.word	0x004921E0
	.word	0x68084441
	.word	0xD1002800
	.word	0x3801E230
	.word	0xE22D6008
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0x1C196C0A
	.word	0xFE66F7F3
	.word	0xD1002800
	.word	0x218DE216
	.word	0xF7400089
	.word	0xE211FC5F
	.word	0x34304644
	.word	0x005B23E0
	.word	0x68194443
	.word	0x38040088
	.word	0x68051820
	.word	0xD0012900
	.word	0x60181E48
	.word	0x0090681A
	.word	0x18203804
	.word	0x2A006806
	.word	0x1E50D001
	.word	0x681A6018
	.word	0x38040090
	.word	0x68041820
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C21
	.word	0x2800FE35
	.word	0xE1E5D100
	.word	0x432A426A
	.word	0x1C310FD2
	.word	0xFE52F752
	.word	0x21E0E1DE
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC34440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F31C19
	.word	0x2800FE17
	.word	0xE1C7D100
	.word	0xFE5AF752
	.word	0x23E0E1C4
	.word	0x4443005B
	.word	0x0090681A
	.word	0x6AC14440
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x300C4640
	.word	0x00894A03
	.word	0x68091889
	.word	0xFB48F75F
	.word	0x0000E1B0
	.word	0x080F8230
	.word	0x008020DA
	.word	0x68004440
	.word	0x31806801
	.word	0xF7F36809
	.word	0xE1A3FDEF
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0xE022319C
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0xE01031A0
	.word	0x004921E0
	.word	0x680A4441
	.word	0x44400090
	.word	0x2A006AC3
	.word	0x1E50D001
	.word	0x20DA6008
	.word	0x44400080
	.word	0x68016800
	.word	0x680A31AC
	.word	0xF7F31C19
	.word	0xE169FDB7
	.word	0x36304646
	.word	0x006D25E0
	.word	0x68294445
	.word	0x38040088
	.word	0x68031830
	.word	0xD0012900
	.word	0x60281E48
	.word	0x00886829
	.word	0x18303804
	.word	0x29006802
	.word	0x1E48D001
	.word	0x682C6028
	.word	0x380400A0
	.word	0x68011830
	.word	0xD0012C00
	.word	0x60281E60
	.word	0x00A0682C
	.word	0x18303804
	.word	0x46816800
	.word	0xD0012C00
	.word	0x60281E60
	.word	0x00A0682C
	.word	0x18303804
	.word	0x2C006807
	.word	0x1E60D001
	.word	0x20DA6028
	.word	0x44400080
	.word	0x682C6805
	.word	0xAE0834B4
	.word	0xF72A1C30
	.word	0x6824FCFB
	.word	0x1C391C28
	.word	0x1C33464A
	.word	0xFD76F7F3
	.word	0x4646E124
	.word	0x25E03630
	.word	0x4445006D
	.word	0x00886829
	.word	0x18303804
	.word	0x29006803
	.word	0x1E48D001
	.word	0x68296028
	.word	0x38040088
	.word	0x68021830
	.word	0xD0012900
	.word	0x60281E48
	.word	0x00A0682C
	.word	0x18303804
	.word	0x2C006806
	.word	0x1E60D001
	.word	0x20DA6028
	.word	0x44400080
	.word	0x68016800
	.word	0x680C31B8
	.size func_080DDA4C, .-func_080DDA4C

@ ------------------------------------------------------------
@ func_080DF638  @ ROM 0x0DF638  (526 bytes, 12 ins)  [Stan: sub_080DFE84 @ 080DFE84]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DF638
	.type func_080DF638, %function
func_080DF638:
	adds	r1, r6, #0
	bl	func_080D30D4
	b	.L080DF834
	.word	0x35304645
	.word	0x006424E0
	.word	0x68224444
	.word	0x38040090
	.word	0x68011828
	.word	0xD0012A00
	.word	0x60201E50
	.word	0x00906822
	.word	0x18283804
	.word	0x2A006807
	.word	0x1E50D001
	.word	0x68236020
	.word	0x38040098
	.word	0x68061828
	.word	0xD0012B00
	.word	0x60201E58
	.word	0x00AD25DA
	.word	0x68284445
	.word	0x31626802
	.word	0xF7F36C12
	.word	0x1C04FD1D
	.word	0xD1002C00
	.word	0x6828E0CC
	.word	0x69496801
	.word	0xFD12F7F3
	.word	0x1C201C01
	.word	0x1C3B1C32
	.word	0xFAAEF740
	.word	0x23E0E0C0
	.word	0x4443005B
	.word	0x0090681A
	.word	0x6AC14440
	.word	0xD0012A00
	.word	0x60181E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x31626802
	.word	0xF7F36C12
	.word	0x2800FCF9
	.word	0xE0A9D100
	.word	0x0089218D
	.word	0x23002200
	.word	0xFA90F740
	.word	0x21E0E0A2
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC44440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941FCDB
	.word	0x1C216C0A
	.word	0xFCD6F7F3
	.word	0x21E0E081
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC64440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x1C04FCC1
	.word	0xA8046965
	.word	0xF72E1C31
	.word	0xA804FA99
	.word	0xFAB2F72E
	.word	0x04091C01
	.word	0x6C6B0C09
	.word	0x22001C20
	.word	0xFCB2F7F3
	.word	0x21E0E05B
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC44440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6942FC9B
	.word	0x0C090421
	.word	0x22016C53
	.word	0xFC96F7F3
	.word	0x21E0E03F
	.word	0x44410049
	.word	0x0090680A
	.word	0x6AC74440
	.word	0xD0012A00
	.word	0x60081E50
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x1C05FC7F
	.word	0xAC09696E
	.word	0x1C391C20
	.word	0xFBAAF72E
	.word	0xF72E1C20
	.word	0x1C01FBC1
	.word	0x0C090409
	.word	0x1C286C73
	.word	0xF7F32200
	.word	0xE018FC6F
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941FC63
	.word	0xE00A6CC9
	.word	0x008020DA
	.word	0x68004440
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941FC57
	.word	0xF7F36C89
	.word	0x21D9FC51
	.word	0x44410089
	.word	0x6008200B
	.word	0xE0002001
.L080DF834:
	movs	r0, #0
	add	sp, #0x30
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080DF638, .-func_080DF638

@ ------------------------------------------------------------
@ func_080DF848  @ ROM 0x0DF848  (2124 bytes, 733 ins)  [Stan: func_080E0094 @ 080E0094]
@   refs: 0x080DFCF4, 0x080F120A, 0x080F8230
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080DF848
	.type func_080DF848, %function
func_080DF848:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xac
	str	r0, [sp, #0x7c]
	adds	r7, r1, #0
	adds	r6, r7, #4
	adds	r0, r6, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_08008920
	add	r2, sp, #0xc
	movs	r3, #0x82
	lsls	r3, r3, #5
	adds	r1, r3, #0
	strh	r1, [r2]
	strh	r1, [r0]
	adds	r0, r6, #0
	bl	func_08008920
	add	r1, sp, #0xc
	movs	r2, #0x3f
	strh	r2, [r1]
	adds	r0, #0x50
	strh	r2, [r0]
	movs	r4, #0xe2
	lsls	r4, r4, #2
	adds	r5, r7, r4
	movs	r0, #0xde
	lsls	r0, r0, #2
	adds	r1, r7, r0
	str	r1, [sp, #0x38]
	mov	r2, sp
	adds	r2, #0x38
	str	r2, [sp, #0x80]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DF8D0
	cmp	r4, #0
	beq	.L080DF8A4
	str	r1, [r4]
.L080DF8A4:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	mov	sl, r6
	add	r3, sp, #0x44
	mov	r8, r3
	mov	r4, sp
	adds	r4, #0x50
	str	r4, [sp, #0x9c]
	mov	r5, sp
	adds	r5, #0x5c
	str	r5, [sp, #0xa0]
	adds	r0, r7, #0
	adds	r0, #0xc
	str	r0, [sp, #0x98]
	mov	r1, sp
	adds	r1, #0x10
	str	r1, [sp, #0x94]
	mov	r2, sp
	adds	r2, #0x68
	str	r2, [sp, #0xa4]
	b	.L080DF970
.L080DF8D0:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x40]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x3c]
	add	r1, sp, #0x40
	add	r0, sp, #0x3c
	cmp	r4, #1
	bhs	.L080DF8E8
	adds	r0, r1, #0
.L080DF8E8:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DF906
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DF90A
	mov	r0, sb
	bl	func_080D3378
	b	.L080DF90A
.L080DF906:
	movs	r0, #0
	mov	sb, r0
.L080DF90A:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DF920
	mov	r3, r8
	subs	r4, r3, r1
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r0, r0, r4
	b	.L080DF922
.L080DF920:
	adds	r0, r6, #0
.L080DF922:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x40]
	adds	r0, r7, #4
	mov	sl, r0
	ldr	r2, [r5]
	add	r3, sp, #0x44
	mov	r8, r3
	mov	r0, sp
	adds	r0, #0x50
	str	r0, [sp, #0x9c]
	mov	r3, sp
	adds	r3, #0x5c
	str	r3, [sp, #0xa0]
	adds	r0, r7, #0
	adds	r0, #0xc
	str	r0, [sp, #0x98]
	subs	r3, #0x4c
	str	r3, [sp, #0x94]
	mov	r0, sp
	adds	r0, #0x68
	str	r0, [sp, #0xa4]
	cmp	r1, #0
	beq	.L080DF95C
.L080DF950:
	ldr	r3, [sp, #0x80]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DF950
.L080DF95C:
	cmp	r2, #0
	beq	.L080DF966
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080DF966:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DF970:
	movs	r2, #0xe2
	lsls	r2, r2, #2
	adds	r5, r7, r2
	movs	r3, #0xdf
	lsls	r3, r3, #2
	adds	r1, r7, r3
	str	r1, [sp, #0x44]
	mov	r4, r8
	str	r4, [sp, #0x84]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DF998
	cmp	r4, #0
	beq	.L080DF990
	str	r1, [r4]
.L080DF990:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080DFA16
.L080DF998:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x4c]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x48]
	add	r1, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L080DF9B0
	adds	r0, r1, #0
.L080DF9B0:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DF9CE
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DF9D2
	mov	r0, sb
	bl	func_080D3378
	b	.L080DF9D2
.L080DF9CE:
	movs	r0, #0
	mov	sb, r0
.L080DF9D2:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DF9EA
	mov	r0, r8
	subs	r4, r0, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r0, r0, r4
	b	.L080DF9EC
.L080DF9EA:
	adds	r0, r6, #0
.L080DF9EC:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x4c]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080DFA02
.L080DF9F6:
	ldr	r3, [sp, #0x84]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DF9F6
.L080DFA02:
	cmp	r2, #0
	beq	.L080DFA0C
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080DFA0C:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DFA16:
	movs	r2, #0xe2
	lsls	r2, r2, #2
	adds	r5, r7, r2
	movs	r3, #0xe0
	lsls	r3, r3, #2
	adds	r1, r7, r3
	str	r1, [sp, #0x50]
	ldr	r4, [sp, #0x9c]
	str	r4, [sp, #0x88]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DFA3E
	cmp	r4, #0
	beq	.L080DFA36
	str	r1, [r4]
.L080DFA36:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080DFABC
.L080DFA3E:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x58]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x54]
	add	r1, sp, #0x58
	add	r0, sp, #0x54
	cmp	r4, #1
	bhs	.L080DFA56
	adds	r0, r1, #0
.L080DFA56:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DFA74
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DFA78
	mov	r0, sb
	bl	func_080D3378
	b	.L080DFA78
.L080DFA74:
	movs	r0, #0
	mov	sb, r0
.L080DFA78:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DFA90
	mov	r0, r8
	subs	r4, r0, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r0, r0, r4
	b	.L080DFA92
.L080DFA90:
	adds	r0, r6, #0
.L080DFA92:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x58]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080DFAA8
.L080DFA9C:
	ldr	r3, [sp, #0x88]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DFA9C
.L080DFAA8:
	cmp	r2, #0
	beq	.L080DFAB2
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080DFAB2:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DFABC:
	movs	r2, #0xe2
	lsls	r2, r2, #2
	adds	r5, r7, r2
	movs	r3, #0xe1
	lsls	r3, r3, #2
	adds	r1, r7, r3
	str	r1, [sp, #0x5c]
	ldr	r4, [sp, #0xa0]
	str	r4, [sp, #0x8c]
	ldr	r4, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r4, r0
	beq	.L080DFAE4
	cmp	r4, #0
	beq	.L080DFADC
	str	r1, [r4]
.L080DFADC:
	ldr	r0, [r5, #4]
	adds	r0, #4
	str	r0, [r5, #4]
	b	.L080DFB62
.L080DFAE4:
	mov	r8, r4
	movs	r0, #1
	str	r0, [sp, #0x64]
	ldr	r0, [r5]
	subs	r0, r4, r0
	asrs	r4, r0, #2
	str	r4, [sp, #0x60]
	add	r1, sp, #0x64
	add	r0, sp, #0x60
	cmp	r4, #1
	bhs	.L080DFAFC
	adds	r0, r1, #0
.L080DFAFC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DFB1A
	lsls	r4, r0, #2
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DFB1E
	mov	r0, sb
	bl	func_080D3378
	b	.L080DFB1E
.L080DFB1A:
	movs	r0, #0
	mov	sb, r0
.L080DFB1E:
	adds	r6, r0, #0
	ldr	r1, [r5]
	cmp	r8, r1
	beq	.L080DFB36
	mov	r0, r8
	subs	r4, r0, r1
	adds	r0, r6, #0
	adds	r2, r4, #0
	bl	func_080D31B0
	adds	r0, r0, r4
	b	.L080DFB38
.L080DFB36:
	adds	r0, r6, #0
.L080DFB38:
	adds	r4, r0, #0
	ldr	r1, [sp, #0x64]
	ldr	r2, [r5]
	cmp	r1, #0
	beq	.L080DFB4E
.L080DFB42:
	ldr	r3, [sp, #0x8c]
	ldr	r0, [r3]
	stm	r4!, {r0}
	subs	r1, #1
	cmp	r1, #0
	bne	.L080DFB42
.L080DFB4E:
	cmp	r2, #0
	beq	.L080DFB58
	adds	r0, r2, #0
	bl	func_080CFAE4
.L080DFB58:
	mov	r1, sb
	adds	r0, r1, r6
	str	r6, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L080DFB62:
	ldr	r2, [pc, #0x17c]
	ldr	r1, [pc, #0x17c]
	movs	r3, #0xd8
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	lsls	r0, r0, #1
	adds	r0, r0, r1
	ldrh	r0, [r0]
	lsls	r0, r0, #2
	adds	r0, r0, r2
	ldr	r1, [r0]
	ldr	r0, [sp, #0x98]
	bl	func_0803EB60
	movs	r4, #0xd9
	lsls	r4, r4, #2
	adds	r0, r7, r4
	movs	r4, #0
	str	r4, [r0]
	movs	r0, #0xda
	lsls	r0, r0, #2
	adds	r5, r7, r0
	ldr	r0, [sp, #0x94]
	bl	func_080AD15C
	ldr	r0, [sp, #0x10]
	ldr	r1, [sp, #0x94]
	str	r1, [sp, #0x68]
	ldr	r2, [sp, #0xa4]
	str	r0, [r2, #4]
	str	r4, [r1]
	adds	r4, r0, #0
	ldr	r1, [r5]
	cmp	r4, r1
	beq	.L080DFBBA
	cmp	r1, #0
	beq	.L080DFBBA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DFBBA:
	str	r4, [r5]
	ldr	r1, [sp, #0x10]
	cmp	r1, #0
	beq	.L080DFBCE
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080DFBCE:
	movs	r0, #4
	bl	func_080005D4
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08009308
	movs	r3, #0xdc
	lsls	r3, r3, #2
	adds	r5, r7, r3
	adds	r4, r0, #0
	ldr	r0, [r5]
	cmp	r4, r0
	beq	.L080DFBFC
	cmp	r0, #0
	beq	.L080DFBFC
	movs	r1, #3
	bl	func_0800932C
.L080DFBFC:
	str	r4, [r5]
.L080DFBFE:
	mov	r0, sl
	bl	func_080088C0
	mov	r0, sl
	bl	func_080088E4
	ldrh	r0, [r0, #8]
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L080DFC60
	movs	r4, #0xdc
	lsls	r4, r4, #2
	adds	r5, r7, r4
	ldr	r0, [r5]
	bl	func_080094AC
	lsls	r0, r0, #0x10
	asrs	r0, r0, #0x10
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	blt	.L080DFC60
	movs	r0, #0xdb
	lsls	r0, r0, #2
	adds	r4, r7, r0
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080DFC4A
	bl	func_08050AC0
	cmp	r0, #1
	beq	.L080DFC60
	ldr	r0, [r4]
	bl	func_08050AC0
	cmp	r0, #2
	beq	.L080DFC60
.L080DFC4A:
	ldr	r0, [r5]
	ldr	r1, [pc, #0x98]
	movs	r2, #1
	movs	r3, #1
	bl	func_08009380
	movs	r2, #0xd9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	movs	r0, #1
	str	r0, [r1]
.L080DFC60:
	movs	r3, #0xdb
	lsls	r3, r3, #2
	adds	r4, r7, r3
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.L080DFCC6
	mov	r0, sl
	bl	func_080088E4
	ldrh	r2, [r0, #8]
	movs	r0, #9
	rsbs	r0, r0, #0
	ands	r0, r2
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	ldr	r1, [pc, #0x6c]
	ands	r1, r2
	orrs	r1, r0
	ldr	r4, [r4]
	mov	sb, r4
	add	r5, sp, #0x14
	adds	r0, r5, #0
	bl	func_080091F0
	mov	r0, sl
	bl	func_08008928
	mov	r8, r0
	mov	r0, sl
	bl	func_08008920
	adds	r6, r0, #0
	mov	r0, sl
	bl	func_08008948
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008954
	movs	r2, #0xe0
	lsls	r2, r2, #2
	adds	r1, r7, r2
	str	r4, [sp]
	str	r0, [sp, #4]
	str	r1, [sp, #8]
	mov	r0, sb
	adds	r1, r5, #0
	mov	r2, r8
	adds	r3, r6, #0
	bl	func_08050AC8
.L080DFCC6:
	movs	r6, #0
	movs	r3, #0xd9
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r0, #0xb
	bls	.L080DFCD6
	b	.L080DFEFE
.L080DFCD6:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080F8230
	.word	0x080F120A
	.word	0x00000889
	.word	0xFFFFFF00
	.word	0x080DFCF4
	.word	0x080DFD24
	.word	0x080DFD4E
	.word	0x080DFD7C
	.word	0x080DFD92
	.word	0x080DFDC2
	.word	0x080DFE02
	.word	0x080DFE60
	.word	0x080DFDDE
	.word	0x080DFE82
	.word	0x080DFE94
	.word	0x080DFEB2
	.word	0x080DFED4
	.word	0x24D62601
	.word	0x193800A4
	.word	0x68C16800
	.word	0xF7F39826
	.word	0x1C02F9C9
	.word	0xD0002A00
	.word	0x25D7E0DF
	.word	0x197800AD
	.word	0x60026801
	.word	0x6001981F
	.word	0x2601E1A2
	.word	0x008921DC
	.word	0x68001878
	.word	0xFBA8F729
	.word	0x14000400
	.word	0x43014241
	.word	0x2A000FCA
	.word	0xE0C8D000
	.word	0x009B23D7
	.word	0x680118F8
	.word	0x9C1F6002
	.word	0xE18B6021
	.word	0x25DB2601
	.word	0x197800AD
	.word	0xF7706800
	.word	0x2803FE9B
	.word	0xE0B6D000
	.word	0x2601E09A
	.word	0x008921DB
	.word	0x6820187C
	.word	0xFE90F770
	.word	0xD0002800
	.word	0x2500E0AB
	.word	0x42856820
	.word	0x2800D004
	.word	0x2103D002
	.word	0xFE70F770
	.word	0x22D96025
	.word	0x18B90092
	.word	0x2601E085
	.word	0x009B23DB
	.word	0x680018F8
	.word	0xFE78F770
	.word	0xD0002803
	.word	0x24D9E093
	.word	0x193900A4
	.word	0x2601E077
	.word	0x00AD25DB
	.word	0x6820197C
	.word	0xFE6AF770
	.word	0xD1002806
	.word	0x6820E085
	.word	0xFEC2F770
	.word	0x1C381C01
	.word	0xF9C2F000
	.word	0x21DCE062
	.word	0x18780089
	.word	0xF7296800
	.word	0x0400FB4F
	.word	0x42411400
	.word	0x0FCC4301
	.word	0xD1702C00
	.word	0x009222E8
	.word	0x200118B9
	.word	0x46507008
	.word	0xFD7AF728
	.word	0x490A8802
	.word	0x80014011
	.word	0xF7284650
	.word	0x3050FD73
	.word	0x49078802
	.word	0x80014011
	.word	0xF7284650
	.word	0x304CFD6B
	.word	0x23D98004
	.word	0x18F8009B
	.word	0xE0526004
	.word	0x0000F0FF
	.word	0x0000FF3F
	.word	0x00A424DC
	.word	0x68001938
	.word	0xFB20F729
	.word	0x14000400
	.word	0x43014241
	.word	0x29000FC9
	.word	0x25D9D141
	.word	0x197800AD
	.word	0x20E6E03C
	.word	0x18390080
	.word	0x38018808
	.word	0x04008008
	.word	0xE02E0C01
	.word	0x009B23E7
	.word	0x682018FC
	.word	0xF932F752
	.word	0x28000600
	.word	0x2100D02B
	.word	0x24D96021
	.word	0x193800A4
	.word	0x25DAE024
	.word	0x197800AD
	.word	0x68016800
	.word	0xF7F36A89
	.word	0x0600F903
	.word	0xD01A2800
	.word	0x008020D9
	.word	0x20001839
	.word	0xE0146008
	.word	0x008921DA
	.word	0x68001878
	.word	0x6C0A6801
	.word	0xF7F3215E
	.word	0x6941F8F3
	.word	0xF7F36BC9
	.word	0x0600F8ED
	.word	0x29000E01
	.word	0x22D9D103
	.word	0x18B80092
	.byte	0x01
	.byte	0x60
.L080DFEFE:
	cmp	r6, #0
	bne	.L080DFF1C
	mov	r0, sl
	bl	func_080088E4
	add	r1, sp, #0x70
	str	r0, [sp, #0x70]
	movs	r3, #0xda
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	ldr	r2, [r0]
	ldr	r2, [r2, #0xc]
	bl	func_080D30CC
.L080DFF1C:
	movs	r4, #0xe8
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L080DFF2A
	b	.L080E0048
.L080DFF2A:
	mov	r0, sl
	bl	func_08008918
	adds	r2, r0, #0
	ldr	r5, [pc, #0x40]
	adds	r0, r7, r5
	ldrb	r0, [r0]
	ldr	r1, [pc, #0x3c]
	cmp	r0, #0
	beq	.L080DFF40
	movs	r1, #0
.L080DFF40:
	adds	r6, r2, #0
	add	r0, sp, #0xc
	movs	r2, #0xa0
	lsls	r2, r2, #0x13
	movs	r3, #2
	bl	func_08008F68
	mov	r0, sp
	adds	r0, #0xc
	str	r0, [sp, #0x90]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080DFF7C
	cmp	r1, #0
	beq	.L080DFF6C
	adds	r0, r1, #0
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DFF6C:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080E0080
	.word	0x000003A1
	.word	0x0000FFFF
.L080DFF7C:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x78]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x74]
	add	r1, sp, #0x78
	add	r0, sp, #0x74
	cmp	r4, #1
	bhs	.L080DFF94
	adds	r0, r1, #0
.L080DFF94:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080DFFB2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080DFFB6
	mov	r0, sb
	bl	func_080D3378
	b	.L080DFFB6
.L080DFFB2:
	movs	r0, #0
	mov	sb, r0
.L080DFFB6:
	adds	r5, r0, #0
	str	r5, [sp, #0xa8]
	ldr	r2, [r6]
	mov	ip, r5
	cmp	r2, r8
	beq	.L080DFFDE
.L080DFFC2:
	mov	r5, ip
	cmp	r5, #0
	beq	.L080DFFD4
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DFFD4:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	cmp	r2, r8
	bne	.L080DFFC2
.L080DFFDE:
	mov	r5, ip
	ldr	r0, [sp, #0x78]
	cmp	r0, #1
	bne	.L080DFFFA
	cmp	r5, #0
	beq	.L080DFFF6
	adds	r0, r5, #0
	ldr	r1, [sp, #0x90]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080DFFF6:
	adds	r5, #0x10
	b	.L080E0022
.L080DFFFA:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080E0020
.L080E0002:
	cmp	r2, #0
	beq	.L080E0012
	adds	r0, r2, #0
	ldr	r1, [sp, #0x90]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L080E0012:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L080E0002
.L080E0020:
	adds	r5, r2, #0
.L080E0022:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080E0032
.L080E002C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080E002C
.L080E0032:
	cmp	r0, #0
	beq	.L080E003A
	bl	func_080CFAE4
.L080E003A:
	ldr	r0, [sp, #0xa8]
	add	r0, sb
	ldr	r1, [sp, #0xa8]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
	b	.L080E0080
.L080E0048:
	mov	r0, sl
	bl	func_08008918
	adds	r6, r0, #0
	mov	r0, sl
	bl	func_08008920
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_08008928
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_08008948
	str	r6, [sp, #0xc]
	str	r5, [sp, #0x10]
	str	r4, [sp, #0x14]
	str	r0, [sp, #0x18]
	movs	r2, #0xda
	lsls	r2, r2, #2
	adds	r0, r7, r2
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #0x10]
	add	r1, sp, #0xc
	bl	func_080D30CC
.L080E0080:
	movs	r3, #0xdc
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	bl	func_080093B4
	mov	r0, sl
	bl	func_080087D0
	b	.L080DFBFE
	.word	0xB02B981F
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_080DF848, .-func_080DF848
