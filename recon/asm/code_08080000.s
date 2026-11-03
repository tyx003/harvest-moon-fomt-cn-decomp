@ ============================================================
@  Harvest Moon - Mineral Town (CN)   code reconstruction
@  ROM range : 0x08080000 - 0x08090000
@  file offset: 0x080000 - 0x090000
@  functions : 118
@  note: labels are named after the *our* ROM address.
@        "refs:" lists absolute ROM pointers used by the function.
@ ============================================================

	.syntax unified

@ ------------------------------------------------------------
@ func_08080034  @ ROM 0x080034  (28 bytes, 13 ins)  [Stan: func_080804CC @ 080804CC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08080034
	.type func_08080034, %function
func_08080034:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0807F430
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0x2000B500
	.word	0xDC002902
	.word	0xBC022001
	.word	0x00004708
	.size func_08080034, .-func_08080034

@ ------------------------------------------------------------
@ func_08080060  @ ROM 0x080060  (42 bytes, 20 ins)  [Stan: func_080804F8 @ 080804F8]
@   refs: 0x080E70C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08080060
	.type func_08080060, %function
func_08080060:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	str	r1, [r0]
	movs	r2, #0xd5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E70C4
	.word	0x000006A4
	.size func_08080060, .-func_08080060

@ ------------------------------------------------------------
@ func_08080094  @ ROM 0x080094  (14 bytes, 6 ins)  [Stan: func_0808052C @ 0808052C]
@   refs: 0x080E70C4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08080094
	.type func_08080094, %function
func_08080094:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E70C4
	.size func_08080094, .-func_08080094

@ ------------------------------------------------------------
@ func_080800A8  @ ROM 0x0800A8  (2144 bytes, 319 ins)  [Stan: func_08080540 @ 08080540]
@   refs: 0x0808034C, 0x080E4E68, 0x080E4FC0, 0x080FDF9C, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080800A8
	.type func_080800A8, %function
func_080800A8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xec
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080800E0
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080800DA
	movs	r0, #0
	str	r0, [r2]
.L080800DA:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080800E0:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080100
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080800FA
	movs	r0, #1
	str	r0, [r2]
.L080800FA:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080100:
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r3, #4
	mov	sl, r3
	add	r6, sp, #0x18
	ldr	r1, [pc, #0x228]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r3, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r3, #4]
	add	r2, sp, #0x88
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0x90
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	movs	r6, #0
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r0, [r0]
	adds	r1, #0x10
	str	r1, [sp, #0xe8]
	cmp	r6, r0
	bhs	.L0808025E
	adds	r2, r4, #0
	adds	r2, r7, r2
	str	r2, [sp, #0xcc]
	adds	r3, r7, #0
	adds	r3, #0x20
	str	r3, [sp, #0xd0]
	add	r4, sp, #0xc4
	mov	r8, r4
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r5, r7, r0
	add	r1, sp, #0x4c
	mov	sb, r1
.L08080188:
	add	r1, sp, #8
	mov	r2, sl
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r0, [r5]
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x1a0]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	add	r2, sp, #0xc4
	str	r0, [r2]
	str	r1, [r2, #4]
	ldr	r1, [r2]
	ldr	r0, [sp, #0xe8]
	bl	func_0800DC88
	ldr	r0, [sp, #0xe8]
	bl	func_0800DCC0
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	mov	r0, sb
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	mov	r4, sb
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xa4
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x80
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L08080218
	lsls	r0, r0, #4
	adds	r0, #4
	ldr	r3, [sp, #0xd0]
	adds	r0, r3, r0
	cmp	r0, #0
	beq	.L08080212
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08080212:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L08080218:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	mov	r0, sl
	lsls	r4, r0, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, r8
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #2
	add	sl, r0
	adds	r5, #4
	adds	r6, #1
	ldr	r1, [sp, #0xcc]
	ldr	r0, [r1]
	cmp	r6, r0
	blo	.L08080188
.L0808025E:
	ldr	r0, [r7, #0x1c]
	movs	r2, #0xc
	ldrsh	r1, [r7, r2]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	mov	r1, sl
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r1, [pc, #0xc0]
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	movs	r3, #0xaa
	lsls	r3, r3, #2
	adds	r0, r0, r3
	ldr	r0, [r0]
	lsls	r0, r0, #3
	adds	r0, r0, r1
	ldr	r1, [r0]
	ldr	r0, [sp, #0xe8]
	bl	func_0800DC88
	ldr	r0, [sp, #0xe8]
	bl	func_0800DDB4
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_080CA3FC
	adds	r0, r7, #0
	bl	func_08008920
	movs	r1, #0x3f
	ldr	r4, [sp, #0xe8]
	strh	r1, [r4]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x74]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	ldr	r0, [sp, #0xe8]
	str	r4, [r0]
	ldr	r1, [pc, #0x64]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #0xe8]
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
	str	r4, [sp, #0xd4]
.L080802FA:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r0, [sp, #0xe8]
	ldr	r3, [r0]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08080316
	b	.L080808DC
.L08080316:
	ldr	r1, [sp, #0xd4]
	cmp	r1, #0
	beq	.L0808031E
	b	.L080808E8
.L0808031E:
	ldr	r2, [pc, #0x24]
	adds	r0, r7, r2
	ldr	r0, [r0]
	cmp	r0, #4
	bls	.L0808032A
	b	.L080808DC
.L0808032A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x083ED9FC
	.word	0x080FDF9C
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000006A4
	.word	0x0808034C
	.word	0x08080360
	.word	0x080806D8
	.word	0x0808086C
	.word	0x08080704
	.word	0x080808A0
	.word	0x693A6978
	.word	0xD0144290
	.word	0x493AAC29
	.word	0x19C00090
	.word	0x009B23AA
	.word	0x680018C0
	.word	0x184000C0
	.word	0x1C206801
	.word	0xFC82F78D
	.word	0xF78D1C20
	.word	0x1C01FD15
	.word	0xF04A1C38
	.word	0x4C31F835
	.word	0x78001938
	.word	0xD1002800
	.word	0x6938E16C
	.word	0x19C00080
	.word	0x008921AA
	.word	0x68001840
	.word	0x492900C0
	.word	0x68411840
	.word	0xAC316800
	.word	0x60616020
	.word	0x92366862
	.word	0x93382300
	.word	0x68B84699
	.word	0x18404924
	.word	0xF9C6F78F
	.word	0x68B81C05
	.word	0x005222FA
	.word	0x44504692
	.word	0xFE24F78B
	.word	0x280046A0
	.word	0x68B8D009
	.word	0x005B23FA
	.word	0xF78B18C0
	.word	0x6821FE1B
	.word	0xF93AF78B
	.word	0x68B84681
	.word	0x19804E18
	.word	0xFEB6F78E
	.word	0x28000600
	.word	0x2401D001
	.word	0x99389438
	.word	0x44481868
	.word	0x68BB9037
	.word	0x18984A12
	.word	0x22006801
	.word	0x68604644
	.word	0xD3004281
	.word	0x2A002201
	.word	0xE111D100
	.word	0x28009837
	.word	0x490CD11C
	.word	0xF0491C38
	.word	0x21D2FFB9
	.word	0x18780089
	.word	0xF7D0218C
	.word	0x4A08FBC9
	.word	0x200118B9
	.word	0x0000E133
	.word	0x080FDF9C
	.word	0x000006A1
	.word	0x00001C38
	.word	0x00001C2C
	.word	0x00001AA8
	.word	0x080FDFAC
	.word	0x000006A4
	.word	0x94392400
	.word	0x497046A1
	.word	0x46421858
	.word	0xF78F6811
	.word	0x1C05F985
	.word	0x445068B8
	.word	0xFDCEF78B
	.word	0xD0082800
	.word	0x445068B8
	.word	0xFDC8F78B
	.word	0x68194643
	.word	0xF914F78B
	.word	0x68B84681
	.word	0xF78E1980
	.word	0x0600FE63
	.word	0x2800AC29
	.word	0x68B8D117
	.word	0xF78E1980
	.word	0x2800FE95
	.word	0x68B9D111
	.word	0x1C201989
	.word	0xFE92F78E
	.word	0xF78D1C20
	.word	0x2200FBE3
	.word	0x68194643
	.word	0xD1004288
	.word	0x2A002201
	.word	0x2001D001
	.word	0x99399039
	.word	0x44481868
	.word	0x22071C21
	.word	0xFA4EF7CE
	.word	0x4642AD2D
	.word	0x1C286811
	.word	0xFBC6F78D
	.word	0x18FC4B4F
	.word	0x46822000
	.word	0x70214651
	.word	0xF78D1C28
	.word	0x4681FBC5
	.word	0x1C20464D
	.word	0xFF0CF052
	.word	0x46901822
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF0521C28
	.word	0x1C05FF03
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xFE08F052
	.word	0x19584643
	.word	0x70014651
	.word	0x46914A3E
	.word	0xF0521C20
	.word	0x1823FEF1
	.word	0x21634698
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFEE8F052
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0521C2A
	.word	0x4640FDED
	.word	0x20001941
	.word	0x48327008
	.word	0x46816800
	.word	0xF0521C20
	.word	0x1821FED5
	.word	0x21634688
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFECCF052
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF0521C2A
	.word	0x4642FDD1
	.word	0x20001951
	.word	0x1C207008
	.word	0xFEBCF052
	.word	0x46981823
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF052A829
	.word	0x1C05FEB3
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2AA929
	.word	0xFDB8F052
	.word	0x19414640
	.word	0x70082000
	.word	0x68004818
	.word	0x1C204680
	.word	0xFEA0F052
	.word	0x21631826
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xFE98F052
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C30
	.word	0xF0521C22
	.word	0x1931FD9D
	.word	0x70082000
	.word	0x18B94A08
	.word	0xF0491C38
	.word	0x4B0AFEED
	.word	0x993618F8
	.word	0x23059A37
	.word	0xFD3AF049
	.word	0x19394C07
	.word	0xE0402003
	.word	0x00001C38
	.word	0x000006AC
	.word	0x080FDFFC
	.word	0x08118A10
	.word	0x081189FC
	.word	0x00000684
	.word	0x000006A4
	.word	0x1C384906
	.word	0xFEAAF049
	.word	0x008921D2
	.word	0x218A1878
	.word	0xFABAF7D0
	.word	0x18B94A02
	.word	0xE0242001
	.word	0x080FE004
	.word	0x000006A4
	.word	0xF7881C38
	.word	0x2102F92B
	.word	0x28004008
	.word	0x23D5D01A
	.word	0x18F800DB
	.word	0x28007800
	.word	0x4902D006
	.word	0xF0491C38
	.word	0xE005FE8B
	.word	0x080FE034
	.word	0x1C38490B
	.word	0xFE84F049
	.word	0x00A424D2
	.word	0x218A1938
	.word	0xFA94F7D0
	.word	0x18394807
	.word	0x60082004
	.word	0x61786938
	.word	0x008921A9
	.word	0x68011878
	.word	0xF0481C38
	.word	0xE105F9AF
	.word	0x080FE058
	.word	0x000006A4
	.word	0x009222D4
	.word	0x680018B8
	.word	0xD0002803
	.word	0x23D2E0FA
	.word	0x18F8009B
	.word	0xFA7CF7D0
	.word	0x19394C03
	.word	0x60082000
	.word	0x61783801
	.word	0x0000E0EE
	.word	0x000006A4
	.word	0xF7881C38
	.word	0x1C04F8E5
	.word	0x40042001
	.word	0xD1002C00
	.word	0x492EE088
	.word	0x69461878
	.word	0xFDF2F049
	.word	0x00806938
	.word	0x22AA19C0
	.word	0x18800092
	.word	0x00C06800
	.word	0x18404928
	.word	0x68006841
	.word	0x6020AC31
	.word	0x68B86061
	.word	0x18C04B25
	.word	0x43716861
	.word	0xFFD6F019
	.word	0xF0471C38
	.word	0x2500FC11
	.word	0x492168B8
	.word	0xF78E1840
	.word	0x0600FD09
	.word	0x280046A0
	.word	0x3E01D014
	.word	0x4A1C68BD
	.word	0xAC2918AD
	.word	0x68194643
	.word	0xF78D1C20
	.word	0x7821FA87
	.word	0x02007860
	.word	0x78A14308
	.word	0x43010409
	.word	0xF78E1C28
	.word	0x2501FE01
	.word	0xD0312E00
	.word	0x4C1268B8
	.word	0x46421900
	.word	0x1C326811
	.word	0xFAC6F78F
	.word	0x42A61C04
	.word	0x2501D000
	.word	0xD0232C00
	.word	0x23FA68B8
	.word	0x18C0005B
	.word	0xFC36F78B
	.word	0x68114642
	.word	0xF78B1C22
	.word	0x2D00F817
	.word	0x4906D00E
	.word	0x0000E00D
	.word	0x00000684
	.word	0x080FDF9C
	.word	0x00001AA8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x080FE088
	.word	0x1C384902
	.word	0xFDE0F049
	.word	0x0000E006
	.word	0x080FE0EC
	.word	0x1C384909
	.word	0xFDD8F049
	.word	0x009B23D2
	.word	0x218A18F8
	.word	0xF9E8F7D0
	.word	0x19394C05
	.word	0x60082002
	.word	0x00C020D5
	.word	0x20011839
	.word	0xE05D7008
	.word	0x080FE14C
	.word	0x000006A4
	.word	0xF7881C38
	.word	0x2102F853
	.word	0x28004008
	.word	0x4905D00E
	.word	0xF0491878
	.word	0x4A04FD63
	.word	0x600418B8
	.word	0x42402001
	.word	0xE0476178
	.word	0x00000684
	.word	0x000006A4
	.word	0x18F94B04
	.word	0x28007A08
	.word	0x1C08D03E
	.word	0xFC9CF049
	.word	0x0000E03A
	.word	0x00000684
	.word	0x00A424D4
	.word	0x68001938
	.word	0xD1312803
	.word	0x1C384907
	.word	0xFD98F049
	.word	0x008921D2
	.word	0x218A1878
	.word	0xF9A8F7D0
	.word	0x18B94A03
	.word	0x60082001
	.word	0x0000E022
	.word	0x080FE15C
	.word	0x000006A4
	.word	0x009B23D4
	.word	0x680018F8
	.word	0xD1172803
	.word	0x68229C3A
	.word	0x42486811
	.word	0x28004308
	.word	0x2001DB10
	.word	0x49099035
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFD5AF788
	.word	0xF7881C38
	.word	0x6882F83B
	.word	0x69126821
	.word	0xFBF8F052
.L080808DC:
	adds	r0, r7, #0
	bl	func_080C90D0
	b	.L080802FA
	.word	0x00000889
.L080808E8:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x18]
	add	sp, #0xec
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_080800A8, .-func_080800A8

@ ------------------------------------------------------------
@ func_0808090C  @ ROM 0x08090C  (44 bytes, 20 ins)  [Stan: func_08080D94 @ 08080D94]
@   refs: 0x080E70D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808090C
	.type func_0808090C, %function
func_0808090C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xe2
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_08080060
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E70D0
	.size func_0808090C, .-func_0808090C

@ ------------------------------------------------------------
@ func_0808093C  @ ROM 0x08093C  (60 bytes, 27 ins)  [Stan: func_08080DC4 @ 08080DC4]
@   refs: 0x080E70D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808093C
	.type func_0808093C, %function
func_0808093C:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08080958
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08080958:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0808096A
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808096A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E70D0
	.size func_0808093C, .-func_0808093C

@ ------------------------------------------------------------
@ func_0808097C  @ ROM 0x08097C  (28 bytes, 13 ins)  [Stan: func_08080E04 @ 08080E04]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808097C
	.type func_0808097C, %function
func_0808097C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_080800A8
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0808097C, .-func_0808097C

@ ------------------------------------------------------------
@ func_08080998  @ ROM 0x080998  (42 bytes, 20 ins)  [Stan: func_08080E20 @ 08080E20]
@   refs: 0x080E70E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08080998
	.type func_08080998, %function
func_08080998:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	str	r1, [r0]
	movs	r2, #0xd5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E70E0
	.word	0x000006A4
	.size func_08080998, .-func_08080998

@ ------------------------------------------------------------
@ func_080809CC  @ ROM 0x0809CC  (14 bytes, 6 ins)  [Stan: func_08080E54 @ 08080E54]
@   refs: 0x080E70E0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080809CC
	.type func_080809CC, %function
func_080809CC:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E70E0
	.size func_080809CC, .-func_080809CC

@ ------------------------------------------------------------
@ func_080809E0  @ ROM 0x0809E0  (662 bytes, 311 ins)  [Stan: func_08080E68 @ 08080E68]
@   refs: 0x080E4E68, 0x080FE184, 0x083ED9FC, 0x084D95B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080809E0
	.type func_080809E0, %function
func_080809E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x140
	adds	r7, r0, #0
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r0, #4
	str	r0, [sp, #0x134]
	add	r6, sp, #0x18
	ldr	r1, [pc, #0x144]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r1, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r1, #4]
	add	r6, sp, #0x88
	str	r4, [r6]
	strh	r4, [r6, #4]
	add	r5, sp, #0x90
	str	r4, [r5]
	strh	r4, [r5, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	ldr	r0, [r7, #0x1c]
	bl	func_08075A30
	adds	r3, r7, #0
	adds	r3, #0x20
	movs	r2, #0x24
	adds	r2, r2, r7
	mov	ip, r2
	ldr	r0, [r7, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r3, r0
	adds	r2, r0, #0
	mov	r1, ip
	ldr	r4, [r3]
	cmp	r1, r2
	beq	.L08080A72
.L08080A6C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08080A6C
.L08080A72:
	mov	r1, ip
	subs	r0, r0, r1
	asrs	r0, r0, #4
	subs	r0, r4, r0
	str	r0, [r3]
	movs	r2, #0
	mov	sl, r2
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	sl, r0
	blo	.L08080A8E
	b	.L08080C3C
.L08080A8E:
	movs	r4, #0
	mov	sb, r4
	movs	r5, #0
	adds	r0, r3, #0
	adds	r0, r7, r0
	str	r0, [sp, #0x138]
	add	r6, sp, #0xa0
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r1, r1, r7
	mov	r8, r1
.L08080AA4:
	add	r1, sp, #8
	ldr	r2, [sp, #0x134]
	lsls	r0, r2, #3
	strh	r0, [r1]
	mov	r3, r8
	ldr	r0, [r3]
	lsls	r0, r0, #3
	ldr	r1, [pc, #0x90]
	adds	r0, r0, r1
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	add	r2, sp, #0x12c
	str	r0, [r2]
	str	r1, [r2, #4]
	ldr	r1, [r2]
	cmp	r1, #0xa
	beq	.L08080B48
	add	r4, sp, #0x128
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	add	r4, sp, #0x4c
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x80
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r4}
	stm	r1!, {r2, r4}
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L08080BF0
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L08080B38
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08080B38:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
	b	.L08080BF0
	.word	0x083ED9FC
	.word	0x080FE184
.L08080B48:
	mov	r3, sp
	adds	r3, #0xc0
	str	r3, [sp, #0x13c]
	adds	r0, r3, #0
	ldr	r1, [pc, #0x124]
	bl	func_0805E410
	add	r0, sp, #0xf0
	strh	r5, [r0]
	strh	r5, [r0, #2]
	add	r0, sp, #0xf4
	ldr	r1, [sp, #0x13c]
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x108
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	mov	r4, sb
	strb	r4, [r0, #0x10]
	strb	r4, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r4, [r0, #0x18]
	add	r0, sp, #0x124
	strb	r4, [r0]
	add	r0, sp, #0xf4
	ldr	r1, [r0]
	ldr	r3, [r1]
	ldrh	r2, [r0, #0xc]
	add	r0, sp, #0xf8
	lsls	r2, r2, #2
	ldr	r0, [r0]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xa0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	adds	r0, r6, #0
	adds	r1, r6, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r1, sp, #0x80
	adds	r0, r6, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	ldr	r4, [sp, #0x13c]
	mov	ip, r4
	cmp	r0, #0x27
	bhi	.L08080BEA
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L08080BE4
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08080BE4:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L08080BEA:
	ldr	r0, [pc, #0x90]
	mov	r1, ip
	str	r0, [r1]
.L08080BF0:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	ldr	r2, [sp, #0x134]
	lsls	r4, r2, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	add	r0, sp, #0x12c
	ldr	r0, [r0, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	str	r5, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0x134]
	adds	r0, #2
	str	r0, [sp, #0x134]
	movs	r1, #4
	add	r8, r1
	movs	r2, #1
	add	sl, r2
	ldr	r3, [sp, #0x138]
	ldr	r0, [r3]
	cmp	sl, r0
	bhs	.L08080C3C
	b	.L08080AA4
.L08080C3C:
	movs	r0, #0
	strh	r0, [r7, #0xc]
	movs	r4, #0xc9
	lsls	r4, r4, #3
	adds	r1, r7, r4
	movs	r0, #0x28
	str	r0, [r1]
	ldr	r0, [r7, #0x1c]
	movs	r2, #0xc
	ldrsh	r1, [r7, r2]
	bl	func_08075A14
	ldr	r0, [r7, #0x1c]
	ldr	r1, [sp, #0x134]
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [pc, #0x18]
	str	r0, [sp, #0x18]
	add	sp, #0x140
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x084D95B4
	.word	0x080E4E68
	.size func_080809E0, .-func_080809E0

@ ------------------------------------------------------------
@ func_08080C80  @ ROM 0x080C80  (64 bytes, 25 ins)  [Stan: func_08081108 @ 08081108]
@   refs: 0x080FE184, 0x080FE1FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08080C80
	.type func_08080C80, %function
func_08080C80:
	push	{r4, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r0, r1, #0
	cmp	r0, #0xa
	beq	.L08080CB0
	ldr	r1, [pc, #0x1c]
	lsls	r0, r0, #3
	adds	r0, r0, r1
	ldr	r1, [r0]
	mov	r0, sp
	bl	func_0800DF30
	mov	r0, sp
	bl	func_0800DFB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CA3FC
	b	.L08080CB8
	.word	0xE1840000
	.byte	0x0F
	.byte	0x08
.L08080CB0:
	ldr	r1, [pc, #0xc]
	adds	r0, r4, #0
	bl	func_080CA3FC
.L08080CB8:
	add	sp, #4
	pop	{r4}
	pop	{r0}
	bx	r0
	.word	0x080FE1FC
	.size func_08080C80, .-func_08080C80

@ ------------------------------------------------------------
@ func_08080CC4  @ ROM 0x080CC4  (2292 bytes, 215 ins)  [Stan: func_0808114C @ 0808114C]
@   refs: 0x08080E84, 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08080CC4
	.type func_08080CC4, %function
func_08080CC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x2c
	adds	r6, r0, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_080C7FC4
	movs	r4, #0
	movs	r1, #0
.L08080CE0:
	ldr	r0, [r6, #8]
	ldr	r2, [pc, #0x18c]
	adds	r0, r0, r2
	bl	func_0809E8DC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08080D0E
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r6, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080D0E
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L08080D08
	str	r4, [r0]
.L08080D08:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080D0E:
	adds	r4, #1
	adds	r1, r4, #0
	cmp	r1, #9
	bls	.L08080CE0
	ldr	r0, [r6, #8]
	movs	r1, #0xfa
	lsls	r1, r1, #1
	adds	r0, r0, r1
	bl	func_0800C05C
	cmp	r0, #0
	bne	.L08080D46
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r6, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080D46
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08080D40
	movs	r0, #0xa
	str	r0, [r2]
.L08080D40:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080D46:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r6, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080D66
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08080D60
	movs	r0, #0xb
	str	r0, [r2]
.L08080D60:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080D66:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r6, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080D86
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08080D80
	movs	r0, #0xc
	str	r0, [r2]
.L08080D80:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080D86:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r6, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080DA6
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08080DA0
	movs	r0, #0xd
	str	r0, [r2]
.L08080DA0:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080DA6:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r6, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08080DC6
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08080DC0
	movs	r0, #0xe
	str	r0, [r2]
.L08080DC0:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08080DC6:
	adds	r0, r6, #0
	bl	func_080809E0
	ldr	r0, [r6, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r6
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r6, #0
	bl	func_08080C80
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
	ldr	r0, [pc, #0x6c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #4]
	ldr	r1, [pc, #0x60]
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
	movs	r2, #0
	str	r2, [sp, #0x24]
.L08080E36:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r3, [sp, #4]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08080E50
	b	.L0808158E
.L08080E50:
	ldr	r0, [sp, #0x24]
	cmp	r0, #0
	beq	.L08080E58
	b	.L0808159C
.L08080E58:
	ldr	r1, [pc, #0x20]
	adds	r0, r6, r1
	ldr	r0, [r0]
	cmp	r0, #5
	bls	.L08080E64
	b	.L0808158E
.L08080E64:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x18]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00001FE4
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000006A4
	.word	0x08080E84
	.word	0x08080E9C
	.word	0x08081284
	.word	0x080813C8
	.word	0x080813F0
	.word	0x0808141C
	.word	0x08081554
	.word	0x69316970
	.word	0xD0084288
	.word	0x19800088
	.word	0x009222AA
	.word	0x68011880
	.word	0xF7FF1C30
	.word	0x4917FEE5
	.word	0x78001870
	.word	0xD1002800
	.word	0x6930E1B0
	.word	0x19800080
	.word	0x009222AA
	.word	0x68031880
	.word	0x491100D8
	.word	0x68411840
	.word	0x90066800
	.word	0x68B59107
	.word	0x1868490E
	.word	0x24006802
	.word	0x6841A806
	.word	0xD9004291
	.word	0x2C002401
	.word	0x490AD018
	.word	0xF0491C30
	.word	0x22D2FA59
	.word	0x18B00092
	.word	0xF7CF2190
	.word	0x4806FE69
	.word	0x20031831
	.word	0x0000E1A9
	.word	0x000006A1
	.word	0x080FE184
	.word	0x00001AA8
	.word	0x080FE228
	.word	0x000006A4
	.word	0xD1052B0A
	.word	0x18B14A01
	.word	0xE1982001
	.word	0x000006A4
	.word	0xD2002B0A
	.word	0x2B0EE130
	.word	0xE12DD900
	.word	0x46812000
	.word	0x491A4680
	.word	0x1868468A
	.word	0xFC04F78E
	.word	0x68B01C05
	.word	0x007F27FA
	.word	0xF78B19C0
	.word	0x2800F86F
	.word	0x68B0D008
	.word	0x18801C3A
	.word	0xF868F78B
	.word	0xF78A9906
	.word	0x4680FCBD
	.word	0x4C0F68B0
	.word	0xF78E1900
	.word	0x0600F8F7
	.word	0xD0012800
	.word	0x46812001
	.word	0x18684649
	.word	0x900A4440
	.word	0xD1152800
	.word	0x1C304908
	.word	0xFA08F049
	.word	0x009222D2
	.word	0x219018B0
	.word	0xFE18F7CF
	.word	0x18314804
	.word	0xE1582003
	.word	0x00001C38
	.word	0x00001C2C
	.word	0x080FE240
	.word	0x000006A4
	.word	0x445068B0
	.word	0xF78E9906
	.word	0x1C05FC0B
	.word	0x46892100
	.word	0x68B04688
	.word	0xF78B19C0
	.word	0x2800F831
	.word	0x68B0D007
	.word	0xF78B19C0
	.word	0x9906F82B
	.word	0xFCB2F78A
	.word	0x68B04680
	.word	0xF78E1900
	.word	0x0600F8BB
	.word	0xD1172800
	.word	0x190068B0
	.word	0xF8EEF78E
	.word	0xD1112801
	.word	0x190068B0
	.word	0xF912F78E
	.word	0xA8081C01
	.word	0xF78C7001
	.word	0x2200FF8B
	.word	0x42889906
	.word	0x2201D100
	.word	0xD0012A00
	.word	0x46912201
	.word	0x18684649
	.word	0xA9024440
	.word	0xF7CD2207
	.word	0x466DFCA7
	.word	0x99063521
	.word	0xF78C1C28
	.word	0x4A4FFF73
	.word	0x200018B4
	.word	0x46514682
	.word	0x1C287021
	.word	0xFF6EF78C
	.word	0x1C274681
	.word	0x1C38464D
	.word	0xF964F052
	.word	0x4690183A
	.word	0x1A0C2163
	.word	0xD00F2C00
	.word	0xF0521C28
	.word	0x1C05F95B
	.word	0xD90042A5
	.word	0x46401C25
	.word	0x1C2A4649
	.word	0xF860F052
	.word	0x19484641
	.word	0x70024652
	.word	0x4681483D
	.word	0xF0521C38
	.word	0x1839F949
	.word	0x21634688
	.word	0x2C001A0C
	.word	0x4648D00F
	.word	0xF940F052
	.word	0x42A51C05
	.word	0x1C25D900
	.word	0x46494640
	.word	0xF0521C2A
	.word	0x4642F845
	.word	0x20001951
	.word	0x48317008
	.word	0x46816800
	.word	0xF0521C38
	.word	0x1839F92D
	.word	0x21634688
	.word	0x2C001A0C
	.word	0x4648D00F
	.word	0xF924F052
	.word	0x42A51C05
	.word	0x1C25D900
	.word	0x46494640
	.word	0xF0521C2A
	.word	0x4642F829
	.word	0x20001951
	.word	0x1C387008
	.word	0xF914F052
	.word	0x46881839
	.word	0x1A0C2163
	.word	0xD00F2C00
	.word	0xF052A802
	.word	0x1C05F90B
	.word	0xD90042A5
	.word	0x46401C25
	.word	0x1C2AA902
	.word	0xF810F052
	.word	0x19514642
	.word	0x70082000
	.word	0x68004817
	.word	0x1C384680
	.word	0xF8F8F052
	.word	0x2163183F
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xF8F0F052
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0xF0511C22
	.word	0x1939FFF5
	.word	0x70082000
	.word	0x18314807
	.word	0xF0491C30
	.word	0x4909F945
	.word	0x99071870
	.word	0x23059A0A
	.word	0xFF92F048
	.word	0x18B14A06
	.word	0xE06E2004
	.word	0x000006AC
	.word	0x080FE278
	.word	0x08118A10
	.word	0x081189FC
	.word	0x00000684
	.word	0x000006A4
	.word	0x25002700
	.word	0x491868B0
	.word	0xF78E1840
	.word	0x1C04FAD7
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFF42F78A
	.word	0xD0092800
	.word	0x21FA68B0
	.word	0x18400049
	.word	0xFF3AF78A
	.word	0xF78A9906
	.word	0x1C05FB8F
	.word	0x4A0D68B0
	.word	0xF78D1880
	.word	0x0600FFC9
	.word	0xD0002800
	.word	0x19E02701
	.word	0xD11542E8
	.word	0x1C304908
	.word	0xF8DEF049
	.word	0x008921D2
	.word	0x21901870
	.word	0xFCEEF7CF
	.word	0x18B14A04
	.word	0xE02E2003
	.word	0x00001C38
	.word	0x00001C2C
	.word	0x080FE240
	.word	0x000006A4
	.word	0x18314801
	.word	0xE0222001
	.word	0x000006A4
	.word	0xF7871C30
	.word	0x2102FB55
	.word	0x28004008
	.word	0x21D5D01A
	.word	0x187000C9
	.word	0x28007800
	.word	0x4902D006
	.word	0xF0491C30
	.word	0xE005F8B5
	.word	0x080FE280
	.word	0x1C30490B
	.word	0xF8AEF049
	.word	0x009222D2
	.word	0x218D18B0
	.word	0xFCBEF7CF
	.word	0x18314807
	.word	0x60082005
	.word	0x61706930
	.word	0x008921A9
	.word	0x68011870
	.word	0xF0471C30
	.word	0xE188FBD9
	.word	0x080FE280
	.word	0x000006A4
	.word	0x009222A9
	.word	0x693018B4
	.word	0x30040080
	.word	0x68001820
	.word	0x491D00C0
	.word	0x68411840
	.word	0x90066800
	.word	0x68B09107
	.word	0x1840491A
	.word	0xF0199907
	.word	0x1C30FA25
	.word	0xFE60F046
	.word	0x280A9806
	.word	0x68B0D12E
	.word	0x005222FA
	.word	0xF78A1880
	.word	0x4913FF35
	.word	0xF0491C30
	.word	0x6930F871
	.word	0x30040080
	.word	0x68201823
	.word	0xD00E2800
	.word	0x30040080
	.word	0x1D191820
	.word	0xD0054281
	.word	0xD0034288
	.word	0x1C181A42
	.word	0xFF5EF051
	.word	0x38016820
	.word	0x1C306020
	.word	0xFB70F7FF
	.word	0x61302000
	.word	0x61703801
	.word	0x0000E04E
	.word	0x080FE184
	.word	0x00001AA8
	.word	0x080FE2C0
	.word	0x490A68B0
	.word	0xF78D1840
	.word	0x0600FF27
	.word	0xD00F2800
	.word	0x4A0668B4
	.word	0x466D18A4
	.word	0x99063522
	.word	0xF78C1C28
	.word	0x7829FDFB
	.word	0xF78E1C20
	.word	0xE011F843
	.word	0x00001C2C
	.word	0x490A68B0
	.word	0xF78E1840
	.word	0x2800FA05
	.word	0x68B0D012
	.word	0x18804A06
	.word	0x22019906
	.word	0xFD20F78E
	.word	0xD11F2800
	.word	0x1C304903
	.word	0xF820F049
	.word	0x0000E01A
	.word	0x00001C38
	.word	0x080FE310
	.word	0x21FA68B0
	.word	0x18400049
	.word	0xFE5CF78A
	.word	0xD00D2800
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFE54F78A
	.word	0x22019906
	.word	0xFB74F78A
	.word	0x1C304907
	.word	0xF804F049
	.word	0x008921D2
	.word	0x218E1870
	.word	0xFC14F7CF
	.word	0x18B14A03
	.word	0x60082002
	.word	0x0000E0E7
	.word	0x080FE328
	.word	0x000006A4
	.word	0x008921D4
	.word	0x68041870
	.word	0xD0002C03
	.word	0x4904E0DB
	.word	0xF0481C30
	.word	0x4A03FFE9
	.word	0x600418B0
	.word	0x0000E0D3
	.word	0x080FE37C
	.word	0x000006A4
	.word	0x008921D4
	.word	0x68001870
	.word	0xD0002803
	.word	0x22D2E0C7
	.word	0x18B00092
	.word	0xFBF0F7CF
	.word	0x18314803
	.word	0x60082000
	.word	0x61703801
	.word	0x0000E0BB
	.word	0x000006A4
	.word	0xF7871C30
	.word	0x1C04FA59
	.word	0x40042001
	.word	0xD0712C00
	.word	0x18704926
	.word	0xF0486947
	.word	0x6930FF67
	.word	0x19800080
	.word	0x009222AA
	.word	0x68001880
	.word	0x492100C0
	.word	0x68411840
	.word	0x90066800
	.word	0x68B09107
	.word	0x1840491E
	.word	0x43799907
	.word	0xF94CF019
	.word	0xF0461C30
	.word	0x68B0FD87
	.word	0x18804A1A
	.word	0xFE80F78D
	.word	0x28000600
	.word	0x3F01D00D
	.word	0x481668B4
	.word	0x466D1824
	.word	0x99063523
	.word	0xF78C1C28
	.word	0x7829FD53
	.word	0xF78D1C20
	.word	0x2F00FF9B
	.word	0x68B0D024
	.word	0x1840490F
	.word	0x1C3A9906
	.word	0xFC80F78E
	.word	0x2F001C07
	.word	0x68B0D01A
	.word	0x005222FA
	.word	0xF78A1880
	.word	0x9906FDC5
	.word	0xF78A1C3A
	.word	0x4907FAE5
	.word	0xF0481C30
	.word	0xE00FFF75
	.word	0x00000684
	.word	0x080FE184
	.word	0x00001AA8
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x080FE328
	.word	0x1C304909
	.word	0xFF64F048
	.word	0x008921D2
	.word	0x218E1870
	.word	0xFB74F7CF
	.word	0x18B14A05
	.word	0x60082002
	.word	0x00C020D5
	.word	0x20011831
	.word	0xE0427008
	.word	0x080FE310
	.word	0x000006A4
	.word	0xF7871C30
	.word	0x2102F9DF
	.word	0x28004008
	.word	0x4905D00E
	.word	0xF0481870
	.word	0x4A04FEEF
	.word	0x600418B0
	.word	0x42402001
	.word	0xE02C6170
	.word	0x00000684
	.word	0x000006A4
	.word	0x18314804
	.word	0x28007A08
	.word	0x1C08D023
	.word	0xFE28F048
	.word	0x0000E01F
	.word	0x00000684
	.word	0x008921D4
	.word	0x68001870
	.word	0xD1162803
	.word	0x68119A01
	.word	0x43084248
	.word	0xDB102800
	.word	0x90092001
	.word	0x1C104909
	.word	0x2201300C
	.word	0xF7872301
	.word	0x1C30FF01
	.word	0xF9E2F787
	.word	0x99016882
	.word	0xF0516912
	.byte	0x9F
	.byte	0xFD
.L0808158E:
	adds	r0, r6, #0
	bl	func_080C90D0
	b	.L08080E36
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L0808159C:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x2c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08080CC4, .-func_08080CC4

@ ------------------------------------------------------------
@ func_080815B8  @ ROM 0x0815B8  (44 bytes, 20 ins)  [Stan: func_08081A40 @ 08081A40]
@   refs: 0x080E70EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080815B8
	.type func_080815B8, %function
func_080815B8:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xe2
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_08080998
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E70EC
	.size func_080815B8, .-func_080815B8

@ ------------------------------------------------------------
@ func_080815E8  @ ROM 0x0815E8  (60 bytes, 27 ins)  [Stan: func_08081A70 @ 08081A70]
@   refs: 0x080E70EC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080815E8
	.type func_080815E8, %function
func_080815E8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08081604
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08081604:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08081616
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08081616:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E70EC
	.size func_080815E8, .-func_080815E8

@ ------------------------------------------------------------
@ func_08081628  @ ROM 0x081628  (28 bytes, 13 ins)  [Stan: func_08081AB0 @ 08081AB0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081628
	.type func_08081628, %function
func_08081628:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08080CC4
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_08081628, .-func_08081628

@ ------------------------------------------------------------
@ func_08081644  @ ROM 0x081644  (42 bytes, 20 ins)  [Stan: func_08081ACC @ 08081ACC]
@   refs: 0x080E70FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081644
	.type func_08081644, %function
func_08081644:
	push	{r4, lr}
	adds	r4, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x20]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	movs	r1, #0
	str	r1, [r0]
	movs	r2, #0xd5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	strb	r1, [r0]
	adds	r2, #4
	adds	r0, r4, r2
	str	r1, [r0]
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x080E70FC
	.word	0x000006A4
	.size func_08081644, .-func_08081644

@ ------------------------------------------------------------
@ func_08081678  @ ROM 0x081678  (34 bytes, 15 ins)  [Stan: func_08081B00 @ 08081B00]
@   refs: 0x080E70FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081678
	.type func_08081678, %function
func_08081678:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x1c]
	str	r0, [r4, #4]
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	ldr	r0, [r0]
	bl	func_08000608
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080C7D84
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E70FC
	.word	0x000006AC
	.size func_08081678, .-func_08081678

@ ------------------------------------------------------------
@ func_080816A4  @ ROM 0x0816A4  (16 bytes, 8 ins)  [Stan: func_08081B2C @ 08081B2C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080816A4
	.type func_080816A4, %function
func_080816A4:
	ldr	r2, [pc, #0xc]
	adds	r1, r1, r2
	ldr	r3, [r1]
	movs	r2, #0
	str	r2, [r1]
	str	r3, [r0]
	bx	lr
	movs	r0, r0
	.word	0x000006AC
	.size func_080816A4, .-func_080816A4

@ ------------------------------------------------------------
@ func_080816B8  @ ROM 0x0816B8  (124 bytes, 56 ins)  [Stan: func_08081B40 @ 08081B40]
@   refs: 0x080FE414
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080816B8
	.type func_080816B8, %function
func_080816B8:
	push	{r4, r5, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r3, r1, #0
	ldr	r5, [pc, #0x48]
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r2, r4, r0
	ldr	r0, [r4, #0x10]
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r1, r5, #0
	adds	r1, #0xc
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #0
	bne	.L08081710
	lsls	r0, r3, #2
	adds	r0, #4
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r0, r0, r5
	ldr	r1, [r0]
	mov	r0, sp
	bl	func_0800DC88
	mov	r0, sp
	bl	func_0800DDB4
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CA3FC
	b	.L0808172C
	.word	0x080FE414
.L08081710:
	lsls	r0, r3, #2
	adds	r0, #4
	adds	r0, r2, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	adds	r1, r5, #0
	adds	r1, #8
	adds	r0, r0, r1
	ldr	r1, [r0]
	adds	r0, r4, #0
	bl	func_080CA3FC
.L0808172C:
	add	sp, #4
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.size func_080816B8, .-func_080816B8

@ ------------------------------------------------------------
@ func_08081734  @ ROM 0x081734  (1364 bytes, 592 ins)  [Stan: func_08081BBC @ 08081BBC]
@   refs: 0x080E4E68, 0x080E4FC0, 0x080FE414, 0x080FE4A0, 0x080FE4B8, 0x080FE4F4, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081734
	.type func_08081734, %function
func_08081734:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xf8
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0808176C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08081766
	movs	r0, #0
	str	r0, [r2]
.L08081766:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0808176C:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0808178C
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08081786
	movs	r0, #1
	str	r0, [r2]
.L08081786:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0808178C:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080817AC
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080817A6
	movs	r0, #2
	str	r0, [r2]
.L080817A6:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080817AC:
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080817CC
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080817C6
	movs	r0, #3
	str	r0, [r2]
.L080817C6:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080817CC:
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r1, r7, r5
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080817EC
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080817E6
	movs	r0, #4
	str	r0, [r2]
.L080817E6:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080817EC:
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	movs	r6, #4
	str	r6, [sp, #0xe0]
	add	r6, sp, #0x34
	ldr	r1, [pc, #0xb8]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x64
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x68
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x7c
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
	add	r0, sp, #0x98
	strb	r5, [r0]
	add	r3, sp, #0x9c
	str	r4, [r3]
	strh	r4, [r3, #4]
	add	r2, sp, #0xa4
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0xac
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0xb4
	str	r4, [r0]
	strh	r4, [r0, #4]
	movs	r0, #0
	mov	sb, r0
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r0, r7, r4
	ldr	r0, [r0]
	add	r6, sp, #0xbc
	cmp	sb, r0
	blo	.L0808185C
	b	.L08081968
.L0808185C:
	add	r5, sp, #0x18
	mov	r8, r5
	adds	r0, r4, #0
	adds	r0, r7, r0
	str	r0, [sp, #0xe4]
	mov	sl, r8
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r5, r7, r1
	subs	r2, #0x3c
	str	r2, [sp, #0xe8]
.L08081872:
	add	r1, sp, #8
	ldr	r3, [sp, #0xe0]
	lsls	r0, r3, #3
	strh	r0, [r1]
	ldr	r1, [r5]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x30]
	mov	r1, r8
	adds	r0, r0, r2
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldr	r0, [r0]
	str	r0, [r1]
	mov	r4, r8
	ldr	r0, [r4, #0xc]
	cmp	r0, #0
	bne	.L080818B8
	ldr	r1, [sp, #0x18]
	adds	r0, r6, #0
	bl	func_0800DC88
	adds	r0, r6, #0
	bl	func_0800DCC0
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	b	.L080818BA
	.word	0x083ED9FC
	.word	0x080FE414
.L080818B8:
	ldr	r1, [sp, #0x18]
.L080818BA:
	ldr	r0, [sp, #0xe8]
	bl	func_0805E5A4
	ldr	r1, [sp, #0x68]
	ldr	r3, [r1]
	ldr	r0, [sp, #0xe8]
	ldrh	r2, [r0, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x6c]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xc0
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xc0
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x9c
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	ldr	r0, [sp, #0xa4]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0xac]
	str	r0, [sp, #0x14]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L0808191E
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L08081918
	add	r1, sp, #8
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08081918:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L0808191E:
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	ldr	r3, [sp, #0xe0]
	lsls	r4, r3, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	mov	r2, sl
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0xe0]
	adds	r0, #2
	str	r0, [sp, #0xe0]
	adds	r5, #4
	movs	r1, #1
	add	sb, r1
	ldr	r2, [sp, #0xe4]
	ldr	r0, [r2]
	cmp	sb, r0
	blo	.L08081872
.L08081968:
	ldr	r0, [r7, #0x1c]
	movs	r3, #0xc
	ldrsh	r1, [r7, r3]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	ldr	r1, [sp, #0xe0]
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r1, [r7, #0x10]
	adds	r0, r7, #0
	bl	func_080816B8
	adds	r0, r7, #0
	bl	func_08008920
	movs	r1, #0x3f
	strh	r1, [r6]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x7c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [r6]
	ldr	r1, [pc, #0x70]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [r6]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r4, #0
	str	r4, [sp, #0xec]
	str	r6, [sp, #0xf0]
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r5, r7, r5
	str	r5, [sp, #0xf4]
	ldr	r6, [pc, #0x4c]
	adds	r6, r6, r7
	mov	sb, r6
	add	r0, sp, #0x18
	mov	r8, r0
.L080819F0:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r1, [sp, #0xf0]
	ldr	r3, [r1]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08081A0C
	b	.L08081C5A
.L08081A0C:
	ldr	r2, [sp, #0xec]
	cmp	r2, #0
	beq	.L08081A14
	b	.L08081C68
.L08081A14:
	ldr	r5, [pc, #0x20]
	adds	r4, r7, r5
	ldr	r0, [r4]
	cmp	r0, #1
	bne	.L08081A20
	b	.L08081B90
.L08081A20:
	cmp	r0, #1
	bgt	.L08081A3C
	cmp	r0, #0
	beq	.L08081A4A
	b	.L08081C5A
	.word	0x4FC00000
	.word	0x0889080E
	.word	0x06AC0000
	.word	0x06A40000
	.byte	0x00
	.byte	0x00
.L08081A3C:
	cmp	r0, #2
	bne	.L08081A42
	b	.L08081BC2
.L08081A42:
	cmp	r0, #3
	bne	.L08081A48
	b	.L08081C2C
.L08081A48:
	b	.L08081C5A
.L08081A4A:
	ldr	r0, [r7, #0x14]
	ldr	r1, [r7, #0x10]
	cmp	r0, r1
	beq	.L08081A58
	adds	r0, r7, #0
	bl	func_080816B8
.L08081A58:
	ldr	r6, [pc, #0x80]
	adds	r0, r7, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08081B54
	add	r3, sp, #0x18
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, #4
	ldr	r1, [sp, #0xf4]
	adds	r0, r1, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x68]
	adds	r1, r3, #0
	adds	r0, r0, r2
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x58]
	adds	r0, r0, r1
	ldr	r1, [r0]
	movs	r2, #0
	ldr	r0, [r3, #4]
	mov	sl, r3
	cmp	r1, r0
	blo	.L08081A9C
	movs	r2, #1
.L08081A9C:
	cmp	r2, #0
	beq	.L08081B34
	movs	r0, #2
	str	r0, [r4]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r5, r0, #0
	ldr	r2, [pc, #0x38]
	adds	r4, r7, r2
	ldr	r0, [r4]
	cmp	r5, r0
	beq	.L08081ABA
	bl	func_08000608
.L08081ABA:
	str	r5, [r4]
	mov	r3, sl
	ldr	r0, [r3, #0xc]
	cmp	r0, #0
	bne	.L08081AEC
	add	r4, sp, #0xc0
	ldr	r1, [sp, #0x18]
	adds	r0, r4, #0
	bl	func_0800DC88
	adds	r0, r4, #0
	bl	func_0800DCC0
	lsls	r0, r0, #0x10
	lsrs	r0, r0, #0x10
	b	.L08081AEE
	.word	0x06A10000
	.word	0xE4140000
	.word	0x1AA8080F
	.word	0x06AC0000
	.byte	0x00
	.byte	0x00
.L08081AEC:
	ldr	r0, [sp, #0x18]
.L08081AEE:
	str	r0, [r5]
	mov	r4, sb
	ldr	r1, [r4]
	mov	r5, sl
	ldr	r0, [r5, #0x18]
	str	r0, [r1, #4]
	ldr	r0, [r7, #8]
	ldr	r6, [pc, #0x2c]
	adds	r0, r0, r6
	ldrh	r1, [r1]
	bl	func_0800F4F0
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x24]
	adds	r0, r0, r4
	ldr	r1, [r5, #0x10]
	bl	func_0800E9C4
	ldr	r0, [r7, #8]
	adds	r0, r0, r4
	ldr	r1, [r5, #0x14]
	bl	func_0800EA48
	mov	r0, sb
	ldr	r1, [r0]
	ldr	r0, [r5, #0x10]
	str	r0, [r1, #8]
	ldr	r0, [r5, #0x14]
	str	r0, [r1, #0xc]
	b	.L08081B7A
	.word	0x1C2C0000
	.word	0x1BD80000
	.byte	0x00
	.byte	0x00
.L08081B34:
	adds	r0, r7, #0
	ldr	r1, [pc, #0x18]
	bl	func_080CA3B0
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	movs	r1, #0x9d
	bl	func_08050BDC
	movs	r2, #1
	str	r2, [r4]
	b	.L08081B7A
	.word	0xE4A00000
	.byte	0x0F
	.byte	0x08
.L08081B54:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L08081B7A
	adds	r0, r7, #0
	ldr	r1, [pc, #0x24]
	bl	func_080CA3B0
	movs	r3, #0xd2
	lsls	r3, r3, #2
	adds	r0, r7, r3
	movs	r1, #0x99
	bl	func_08050BDC
	movs	r0, #3
	str	r0, [r4]
.L08081B7A:
	ldr	r0, [r7, #0x10]
	str	r0, [r7, #0x14]
	ldr	r4, [sp, #0xf4]
	ldr	r1, [r4]
	adds	r0, r7, #0
	bl	func_080C8A2C
	b	.L08081C5A
	.word	0xE4B80000
	.byte	0x0F
	.byte	0x08
.L08081B90:
	movs	r5, #0xd4
	lsls	r5, r5, #2
	adds	r0, r7, r5
	ldr	r1, [r0]
	cmp	r1, #3
	bne	.L08081C5A
	movs	r6, #0xd5
	lsls	r6, r6, #3
	adds	r0, r7, r6
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L08081BAC
	str	r1, [r4]
	b	.L08081C5A
.L08081BAC:
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r7, r1
	bl	func_08050BE8
	ldr	r2, [sp, #0xec]
	str	r2, [r4]
	movs	r0, #1
	rsbs	r0, r0, #0
	str	r0, [r7, #0x14]
	b	.L08081C5A
.L08081BC2:
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, #4
	ldr	r3, [sp, #0xf4]
	adds	r0, r3, r0
	ldr	r1, [r0]
	lsls	r0, r1, #3
	subs	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x48]
	mov	r1, r8
	adds	r0, r0, r2
	ldm	r0!, {r2, r5, r6}
	stm	r1!, {r2, r5, r6}
	ldm	r0!, {r3, r5, r6}
	stm	r1!, {r3, r5, r6}
	ldr	r0, [r0]
	str	r0, [r1]
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x38]
	adds	r0, r0, r1
	mov	r2, r8
	ldr	r1, [r2, #4]
	bl	func_0809A6F8
	movs	r3, #0xd5
	lsls	r3, r3, #3
	adds	r0, r7, r3
	movs	r5, #1
	strb	r5, [r0]
	adds	r0, r7, #0
	bl	func_080C7F74
	adds	r0, r7, #0
	ldr	r1, [pc, #0x20]
	bl	func_080CA3B0
	movs	r6, #0xd2
	lsls	r6, r6, #2
	adds	r0, r7, r6
	movs	r1, #0x9a
	bl	func_08050BDC
	movs	r0, #1
	str	r0, [r4]
	b	.L08081C5A
	.word	0xE4140000
	.word	0x1AA8080F
	.word	0xE4F40000
	.byte	0x0F
	.byte	0x08
.L08081C2C:
	movs	r1, #0xd4
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #3
	bne	.L08081C5A
	movs	r2, #1
	str	r2, [sp, #0xec]
	adds	r0, r3, #0
	adds	r0, #0xc
	ldr	r1, [pc, #0x20]
	movs	r3, #1
	bl	func_08009380
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r3, [sp, #0xf0]
	ldr	r1, [r3]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
.L08081C5A:
	adds	r0, r7, #0
	bl	func_080C90D0
	b	.L080819F0
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L08081C68:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x34]
	add	sp, #0xf8
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_08081734, .-func_08081734

@ ------------------------------------------------------------
@ func_08081C8C  @ ROM 0x081C8C  (44 bytes, 20 ins)  [Stan: func_08082114 @ 08082114]
@   refs: 0x080E7108
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081C8C
	.type func_08081C8C, %function
func_08081C8C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	movs	r0, #0xd6
	lsls	r0, r0, #3
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_08081644
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7108
	.size func_08081C8C, .-func_08081C8C

@ ------------------------------------------------------------
@ func_08081CBC  @ ROM 0x081CBC  (60 bytes, 27 ins)  [Stan: func_08082144 @ 08082144]
@   refs: 0x080E7108
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081CBC
	.type func_08081CBC, %function
func_08081CBC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08081CD8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08081CD8:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08081CEA
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08081CEA:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7108
	.size func_08081CBC, .-func_08081CBC

@ ------------------------------------------------------------
@ func_08081CFC  @ ROM 0x081CFC  (28 bytes, 13 ins)  [Stan: func_08082184 @ 08082184]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081CFC
	.type func_08081CFC, %function
func_08081CFC:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08081734
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.word	0xB083B510
	.word	0x68491C04
	.word	0xF7FF4668
	.word	0x9A00FCBF
	.word	0x90014668
	.word	0x1C019202
	.word	0x60082000
	.word	0x98006022
	.word	0xFC66F77E
	.word	0xB0031C20
	.word	0xBC02BC10
	.word	0x00004708
	.size func_08081CFC, .-func_08081CFC

@ ------------------------------------------------------------
@ func_08081D48  @ ROM 0x081D48  (114 bytes, 51 ins)  [Stan: func_080821D0 @ 080821D0]
@   refs: 0x080E7118
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081D48
	.type func_08081D48, %function
func_08081D48:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	adds	r7, r3, #0
	ldr	r5, [sp, #0x18]
	lsls	r2, r2, #0x18
	lsrs	r6, r2, #0x18
	bl	func_080C797C
	ldr	r0, [pc, #0x10]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x10]
	adds	r1, r4, r0
	cmp	r5, #0
	beq	.L08081D74
	movs	r0, #9
	str	r0, [r1]
	b	.L08081D76
	.word	0x71180000
	.word	0x06A4080E
	.byte	0x00
	.byte	0x00
.L08081D74:
	str	r5, [r1]
.L08081D76:
	movs	r1, #1
	cmp	r6, #0
	bne	.L08081D82
	rsbs	r0, r5, #0
	orrs	r0, r5
	lsrs	r1, r0, #0x1f
.L08081D82:
	movs	r2, #0xd5
	lsls	r2, r2, #3
	adds	r0, r4, r2
	strb	r1, [r0]
	movs	r0, #0xa
	movs	r1, #1
	rsbs	r1, r1, #0
.L08081D90:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08081D90
	ldr	r1, [pc, #0x24]
	adds	r0, r4, r1
	str	r7, [r0]
	ldr	r2, [pc, #0x20]
	adds	r1, r4, r2
	ldr	r0, [sp, #0x14]
	str	r0, [r1]
	ldr	r1, [pc, #0x1c]
	adds	r0, r4, r1
	str	r5, [r0]
	adds	r2, #8
	adds	r1, r4, r2
	ldr	r0, [sp, #0x1c]
	str	r0, [r1]
	adds	r0, r4, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000048D8
	.word	0x000048DC
	.word	0x000048E0
	.size func_08081D48, .-func_08081D48

@ ------------------------------------------------------------
@ func_08081DC8  @ ROM 0x081DC8  (14 bytes, 6 ins)  [Stan: func_08082250 @ 08082250]
@   refs: 0x080E7118
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081DC8
	.type func_08081DC8, %function
func_08081DC8:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E7118
	.size func_08081DC8, .-func_08081DC8

@ ------------------------------------------------------------
@ func_08081DDC  @ ROM 0x081DDC  (226 bytes, 108 ins)  [Stan: func_08082264 @ 08082264]
@   refs: 0x080E4E68
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081DDC
	.type func_08081DDC, %function
func_08081DDC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xb8
	adds	r7, r0, #0
	mov	sb, r1
	ldr	r1, [sp, #0xd4]
	str	r2, [sp, #4]
	mov	r0, sp
	movs	r6, #0
	movs	r4, #0
	strh	r3, [r0]
	add	r5, sp, #0x10
	adds	r0, r5, #0
	bl	func_0805E410
	add	r0, sp, #0x40
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x44
	adds	r1, r5, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x58
	strh	r4, [r0]
	strh	r4, [r0, #2]
	strh	r4, [r0, #4]
	strh	r4, [r0, #6]
	strh	r4, [r0, #8]
	str	r4, [r0, #0xc]
	strb	r6, [r0, #0x10]
	strb	r6, [r0, #0x11]
	str	r4, [r0, #0x14]
	strb	r6, [r0, #0x18]
	add	r0, sp, #0x74
	strb	r6, [r0]
	add	r5, sp, #0x78
	str	r4, [sp, #0x78]
	strh	r4, [r5, #4]
	add	r0, sp, #0x80
	mov	r8, r0
	str	r4, [r0]
	strh	r4, [r0, #4]
	add	r6, sp, #0x88
	str	r4, [r6]
	strh	r4, [r6, #4]
	add	r0, sp, #0x90
	str	r4, [r0]
	strh	r4, [r0, #4]
	add	r4, sp, #0x44
	adds	r0, r4, #0
	mov	r1, sb
	bl	func_0805E5A4
	ldr	r1, [sp, #0x44]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x48]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x98
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x98
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	ldm	r4!, {r1, r2, r3}
	stm	r5!, {r1, r2, r3}
	ldm	r4!, {r0, r1, r2}
	stm	r5!, {r0, r1, r2}
	ldm	r4!, {r0, r3}
	stm	r5!, {r0, r3}
	mov	r1, r8
	ldr	r0, [r1]
	str	r0, [sp, #8]
	ldr	r0, [r6]
	str	r0, [sp, #0xc]
	adds	r1, r7, #0
	adds	r1, #0x20
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L08081EAC
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L08081EA6
	mov	r1, sp
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08081EA6:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L08081EAC:
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #0x10]
	add	sp, #0xb8
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_08081DDC, .-func_08081DDC

@ ------------------------------------------------------------
@ func_08081EC4  @ ROM 0x081EC4  (828 bytes, 391 ins)  [Stan: func_0808234C @ 0808234C]
@   refs: 0x080E4E68, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08081EC4
	.type func_08081EC4, %function
func_08081EC4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe0
	str	r0, [sp, #0xc4]
	mov	r8, r1
	mov	sl, r2
	str	r3, [sp, #0xc8]
	ldr	r1, [pc, #0xf8]
	add	r0, sp, #8
	bl	func_0805E410
	add	r0, sp, #0x38
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x3c
	add	r1, sp, #8
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x50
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
	add	r0, sp, #0x6c
	strb	r5, [r0]
	add	r5, sp, #0x70
	str	r4, [sp, #0x70]
	strh	r4, [r5, #4]
	add	r0, sp, #0x78
	str	r4, [sp, #0x78]
	strh	r4, [r0, #4]
	add	r0, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r0, #4]
	add	r0, sp, #0x88
	str	r4, [r0]
	strh	r4, [r0, #4]
	add	r6, sp, #0x3c
	add	r4, sp, #0xb0
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB40
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	adds	r0, r6, #0
	bl	func_0805E5A4
	ldr	r1, [sp, #0x3c]
	ldr	r3, [r1]
	ldrh	r2, [r6, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x40]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0x90
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0x90
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	adds	r0, r4, #0
	ldm	r0!, {r1, r2, r3}
	stm	r5!, {r1, r2, r3}
	ldm	r0!, {r1, r2, r7}
	stm	r5!, {r1, r2, r7}
	ldm	r0!, {r3, r7}
	stm	r5!, {r3, r7}
	mov	r0, sl
	lsls	r5, r0, #1
	movs	r1, #0xc3
	lsls	r1, r1, #2
	adds	r1, r1, r5
	mov	sb, r1
	ldr	r0, [sp, #0xc4]
	bl	func_08008918
	ldr	r1, [sp, #0x78]
	adds	r6, r0, #0
	mov	r3, sb
	lsls	r2, r3, #5
	movs	r7, #0xc0
	lsls	r7, r7, #0x13
	adds	r2, r2, r7
	adds	r0, r4, #0
	movs	r3, #0x80
	bl	func_08008F14
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08081FD8
	cmp	r1, #0
	beq	.L08081FB8
	adds	r0, r1, #0
	add	r1, sp, #0x90
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08081FB8:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	str	r5, [sp, #0xd0]
	mov	r5, sl
	lsrs	r5, r5, #1
	mov	sl, r5
	ldr	r7, [sp, #0xc8]
	lsls	r7, r7, #6
	str	r7, [sp, #0xd4]
	mov	r0, sb
	lsls	r0, r0, #0x10
	str	r0, [sp, #0xcc]
	b	.L080820B8
	.word	0x083ED9FC
.L08081FD8:
	str	r1, [sp, #0xd8]
	movs	r0, #1
	add	r1, sp, #0xb8
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r2, [sp, #0xd8]
	subs	r0, r2, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xb4
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08081FF4
	adds	r0, r1, #0
.L08081FF4:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08082012
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	r8, r4
	cmp	r0, #0
	bne	.L08082016
	mov	r0, r8
	bl	func_080D3378
	b	.L08082016
.L08082012:
	movs	r0, #0
	mov	r8, r0
.L08082016:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	mov	r4, sl
	lsls	r4, r4, #1
	str	r4, [sp, #0xd0]
	mov	r5, sl
	lsrs	r5, r5, #1
	mov	sl, r5
	ldr	r7, [sp, #0xc8]
	lsls	r7, r7, #6
	str	r7, [sp, #0xd4]
	mov	r0, sb
	lsls	r0, r0, #0x10
	str	r0, [sp, #0xcc]
	ldr	r1, [sp, #0xd8]
	cmp	r2, r1
	beq	.L08082056
.L0808203C:
	cmp	r3, #0
	beq	.L0808204C
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808204C:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0xd8]
	cmp	r2, r0
	bne	.L0808203C
.L08082056:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xb8]
	cmp	r1, #1
	bne	.L08082072
	cmp	r5, #0
	beq	.L0808206E
	adds	r0, r5, #0
	add	r1, sp, #0x90
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808206E:
	adds	r5, #0x10
	b	.L08082094
.L08082072:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L08082092
.L0808207A:
	cmp	r2, #0
	beq	.L0808208A
	adds	r0, r2, #0
	add	r1, sp, #0x90
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808208A:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L0808207A
.L08082092:
	adds	r5, r2, #0
.L08082094:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080820A4
.L0808209E:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L0808209E
.L080820A4:
	cmp	r0, #0
	beq	.L080820AC
	bl	func_080CFAE4
.L080820AC:
	ldr	r0, [sp, #0xdc]
	add	r0, r8
	ldr	r7, [sp, #0xdc]
	str	r7, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080820B8:
	ldr	r0, [sp, #0xc4]
	bl	func_08008918
	ldr	r1, [sp, #0x80]
	adds	r6, r0, #0
	mov	r0, sl
	lsls	r2, r0, #5
	ldr	r3, [pc, #0x30]
	adds	r2, r2, r3
	add	r0, sp, #0x90
	movs	r3, #0x20
	bl	func_08008F14
	add	r4, sp, #0x90
	mov	r8, r4
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L080820FC
	cmp	r1, #0
	beq	.L080820EE
	adds	r0, r1, #0
	mov	r1, r8
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L080820EE:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	b	.L080821C4
	.word	0x00200000
	.byte	0x00
	.byte	0x05
.L080820FC:
	str	r1, [sp, #0xd8]
	movs	r0, #1
	add	r1, sp, #0xc0
	str	r0, [r1]
	ldr	r0, [r6]
	ldr	r3, [sp, #0xd8]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	add	r0, sp, #0xbc
	str	r4, [r0]
	ldr	r2, [r1]
	cmp	r4, r2
	bhs	.L08082118
	adds	r0, r1, #0
.L08082118:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08082136
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L0808213A
	mov	r0, sb
	bl	func_080D3378
	b	.L0808213A
.L08082136:
	movs	r0, #0
	mov	sb, r0
.L0808213A:
	adds	r5, r0, #0
	str	r5, [sp, #0xdc]
	ldr	r2, [r6]
	adds	r3, r5, #0
	ldr	r4, [sp, #0xd8]
	cmp	r2, r4
	beq	.L08082162
.L08082148:
	cmp	r3, #0
	beq	.L08082158
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08082158:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r5, [sp, #0xd8]
	cmp	r2, r5
	bne	.L08082148
.L08082162:
	adds	r5, r3, #0
	ldr	r1, [sp, #0xc0]
	cmp	r1, #1
	bne	.L0808217E
	cmp	r5, #0
	beq	.L0808217A
	adds	r0, r5, #0
	mov	r1, r8
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808217A:
	adds	r5, #0x10
	b	.L080821A0
.L0808217E:
	adds	r3, r1, #0
	adds	r2, r5, #0
	cmp	r3, #0
	beq	.L0808219E
.L08082186:
	cmp	r2, #0
	beq	.L08082196
	adds	r0, r2, #0
	mov	r1, r8
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08082196:
	subs	r3, #1
	adds	r2, #0x10
	cmp	r3, #0
	bne	.L08082186
.L0808219E:
	adds	r5, r2, #0
.L080821A0:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080821B0
.L080821AA:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080821AA
.L080821B0:
	cmp	r0, #0
	beq	.L080821B8
	bl	func_080CFAE4
.L080821B8:
	ldr	r0, [sp, #0xdc]
	add	r0, sb
	ldr	r1, [sp, #0xdc]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080821C4:
	ldr	r2, [sp, #0xc4]
	ldr	r0, [r2, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r3, [sp, #0xd4]
	adds	r0, r0, r3
	ldr	r4, [sp, #0xd0]
	adds	r0, r0, r4
	ldr	r5, [sp, #0xcc]
	lsrs	r1, r5, #0x10
	mov	r2, sl
	adds	r2, #1
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [pc, #0x10]
	str	r0, [sp, #8]
	add	sp, #0xe0
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080E4E68
	.size func_08081EC4, .-func_08081EC4

@ ------------------------------------------------------------
@ func_08082204  @ ROM 0x082204  (1040 bytes, 476 ins)  [Stan: func_0808268C @ 0808268C]
@   refs: 0x080FE6A0, 0x083ED9FC, 0x084D5354, 0x084D94D8, 0x084DB100
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08082204
	.type func_08082204, %function
func_08082204:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x64
	adds	r6, r0, #0
	movs	r0, #4
	str	r0, [sp, #0x44]
	ldr	r0, [r6, #0x1c]
	bl	func_08075A30
	adds	r3, r6, #0
	adds	r3, #0x20
	adds	r5, r6, #0
	adds	r5, #0x24
	ldr	r0, [r6, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r3, r0
	adds	r2, r0, #0
	adds	r1, r5, #0
	ldr	r4, [r3]
	cmp	r1, r2
	beq	.L0808223C
.L08082236:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08082236
.L0808223C:
	subs	r0, r0, r5
	asrs	r0, r0, #4
	subs	r0, r4, r0
	str	r0, [r3]
	movs	r1, #0
	str	r1, [sp, #0x48]
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldr	r0, [r0]
	cmp	r1, r0
	blo	.L08082256
	b	.L080825DE
.L08082256:
	ldr	r3, [sp, #0x48]
	lsls	r0, r3, #2
	adds	r0, r0, r6
	movs	r5, #0xaa
	lsls	r5, r5, #2
	adds	r4, r0, r5
	ldr	r3, [r4]
	lsls	r1, r3, #2
	adds	r1, r1, r3
	lsls	r1, r1, #2
	ldr	r2, [pc, #0x5c]
	add	r0, sp, #0xc
	adds	r1, r1, r2
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldm	r1!, {r2, r7}
	stm	r0!, {r2, r7}
	lsls	r0, r3, #1
	adds	r1, r0, r3
	lsls	r0, r1, #4
	adds	r0, #0xd0
	str	r0, [sp, #0x4c]
	ldr	r0, [sp, #0x18]
	cmp	r0, #1
	bne	.L080822CC
	ldr	r0, [r6, #0x1c]
	ldr	r1, [r0, #0x18]
	ldr	r3, [sp, #0x44]
	lsls	r4, r3, #6
	adds	r1, r1, r4
	adds	r1, #0x32
	ldr	r0, [sp, #0x14]
	movs	r5, #0x20
	str	r5, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	movs	r7, #0
	str	r7, [sp]
	str	r5, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r0, [sp, #0x44]
	adds	r0, #2
	str	r0, [sp, #0x58]
	ldr	r1, [sp, #0x48]
	adds	r1, #1
	str	r1, [sp, #0x50]
	b	.L080824BE
	.word	0x080FE6A0
.L080822CC:
	lsls	r1, r1, #7
	adds	r1, r1, r3
	lsls	r1, r1, #2
	adds	r1, r1, r6
	ldr	r2, [pc, #0xb8]
	adds	r1, r1, r2
	add	r0, sp, #0x30
	movs	r3, #0x18
	strh	r3, [r0]
	movs	r5, #2
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x30]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [r4]
	lsls	r1, r0, #1
	adds	r1, r1, r0
	lsls	r1, r1, #7
	adds	r1, r1, r0
	lsls	r1, r1, #2
	adds	r1, r1, r6
	ldr	r7, [pc, #0x94]
	adds	r1, r1, r7
	ldr	r2, [sp, #0x10]
	movs	r0, #1
	mov	r8, r0
	add	r0, sp, #0x34
	movs	r3, #0x18
	strh	r3, [r0]
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x34]
	adds	r1, #4
	str	r2, [sp]
	movs	r5, #0
	str	r5, [sp, #4]
	mov	r7, r8
	str	r7, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	adds	r0, r6, #0
	bl	func_08008918
	ldr	r2, [r4]
	lsls	r1, r2, #1
	adds	r1, r1, r2
	lsls	r1, r1, #7
	adds	r1, r1, r2
	lsls	r1, r1, #2
	adds	r1, r1, r6
	ldr	r2, [pc, #0x58]
	adds	r1, r1, r2
	adds	r1, #4
	adds	r5, r0, #0
	ldr	r3, [sp, #0x4c]
	lsls	r2, r3, #5
	movs	r4, #0xc0
	lsls	r4, r4, #0x13
	adds	r2, r2, r4
	add	r0, sp, #0x20
	movs	r3, #0xc0
	lsls	r3, r3, #3
	bl	func_08008F14
	add	r7, sp, #0x20
	mov	sb, r7
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08082394
	cmp	r1, #0
	beq	.L0808236E
	adds	r0, r1, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808236E:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0x44]
	lsls	r5, r5, #6
	str	r5, [sp, #0x5c]
	ldr	r7, [sp, #0x4c]
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x54]
	ldr	r0, [sp, #0x44]
	adds	r0, #2
	str	r0, [sp, #0x58]
	ldr	r1, [sp, #0x48]
	adds	r1, #1
	str	r1, [sp, #0x50]
	b	.L0808247C
	.word	0x06AC0000
	.byte	0x00
	.byte	0x00
.L08082394:
	str	r1, [sp, #0x60]
	mov	r2, r8
	str	r2, [sp, #0x3c]
	ldr	r0, [r5]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L080823AE
	adds	r0, r1, #0
.L080823AE:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080823CC
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L080823D0
	mov	r0, sl
	bl	func_080D3378
	b	.L080823D0
.L080823CC:
	movs	r0, #0
	mov	sl, r0
.L080823D0:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	ip, r8
	ldr	r4, [sp, #0x44]
	lsls	r4, r4, #6
	str	r4, [sp, #0x5c]
	ldr	r7, [sp, #0x4c]
	lsls	r7, r7, #0x10
	str	r7, [sp, #0x54]
	ldr	r0, [sp, #0x44]
	adds	r0, #2
	str	r0, [sp, #0x58]
	ldr	r1, [sp, #0x48]
	adds	r1, #1
	str	r1, [sp, #0x50]
	ldr	r3, [sp, #0x60]
	cmp	r2, r3
	beq	.L08082414
.L080823F6:
	mov	r4, ip
	cmp	r4, #0
	beq	.L08082408
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08082408:
	adds	r2, #0x10
	movs	r7, #0x10
	add	ip, r7
	ldr	r0, [sp, #0x60]
	cmp	r2, r0
	bne	.L080823F6
.L08082414:
	mov	r4, ip
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L08082430
	cmp	r4, #0
	beq	.L0808242C
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808242C:
	adds	r4, #0x10
	b	.L08082458
.L08082430:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L08082456
.L08082438:
	cmp	r2, #0
	beq	.L08082448
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08082448:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L08082438
.L08082456:
	adds	r4, r2, #0
.L08082458:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08082468
.L08082462:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08082462
.L08082468:
	cmp	r0, #0
	beq	.L08082470
	bl	func_080CFAE4
.L08082470:
	mov	r0, sl
	add	r0, r8
	mov	r2, r8
	str	r2, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0808247C:
	ldr	r2, [sp, #0x18]
	cmp	r2, #0
	bne	.L080824A0
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r3, [sp, #0x5c]
	adds	r0, r0, r3
	adds	r0, #4
	ldr	r4, [sp, #0x54]
	lsrs	r1, r4, #0x10
	str	r2, [sp]
	movs	r5, #0x20
	str	r5, [sp, #4]
	movs	r2, #0x18
	movs	r3, #2
	bl	func_0804E81C
	b	.L080824BE
.L080824A0:
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r7, [sp, #0x5c]
	adds	r0, r0, r7
	adds	r0, #8
	ldr	r2, [sp, #0x54]
	lsrs	r1, r2, #0x10
	movs	r3, #0
	str	r3, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r2, #0x18
	movs	r3, #2
	bl	func_0804E81C
.L080824BE:
	ldr	r0, [sp, #0x18]
	cmp	r0, #1
	beq	.L080824D8
	cmp	r0, #1
	bgt	.L080824CE
	cmp	r0, #0
	beq	.L08082580
	b	.L080825C8
.L080824CE:
	cmp	r0, #2
	beq	.L08082500
	cmp	r0, #3
	beq	.L08082528
	b	.L080825C8
.L080824D8:
	add	r4, sp, #0x40
	ldr	r1, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB40
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r5, [sp, #0x44]
	lsls	r3, r5, #3
	ldr	r0, [pc, #8]
	str	r0, [sp]
	adds	r0, r6, #0
	b	.L0808256A
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08082500:
	mov	r4, sp
	adds	r4, #0x41
	ldr	r1, [sp, #0xc]
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
	adds	r1, r0, #0
	lsls	r1, r1, #0x10
	lsrs	r1, r1, #0x10
	ldr	r7, [sp, #0x44]
	lsls	r3, r7, #3
	ldr	r0, [pc, #4]
	str	r0, [sp]
	adds	r0, r6, #0
	b	.L0808256A
	.word	0x083ED9FC
.L08082528:
	ldr	r0, [sp, #0xc]
	cmp	r0, #4
	bne	.L08082540
	ldr	r0, [sp, #0x44]
	lsls	r3, r0, #3
	ldr	r0, [pc, #0x40]
	str	r0, [sp]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0x10
	bl	func_08081DDC
.L08082540:
	ldr	r0, [sp, #0xc]
	cmp	r0, #5
	bne	.L08082558
	ldr	r1, [sp, #0x44]
	lsls	r3, r1, #3
	ldr	r0, [pc, #0x2c]
	str	r0, [sp]
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #0x10
	bl	func_08081DDC
.L08082558:
	ldr	r0, [sp, #0xc]
	cmp	r0, #6
	bne	.L080825C8
	ldr	r2, [sp, #0x44]
	lsls	r3, r2, #3
	ldr	r0, [pc, #0x18]
	str	r0, [sp]
	adds	r0, r6, #0
	movs	r1, #0
.L0808256A:
	movs	r2, #0x10
	bl	func_08081DDC
	b	.L080825C8
	.word	0x94D80000
	.word	0x5354084D
	.word	0xB100084D
	.byte	0x4D
	.byte	0x08
.L08082580:
	adds	r0, r6, #0
	movs	r1, #0
	movs	r2, #2
	ldr	r3, [sp, #0x44]
	bl	func_08081EC4
	adds	r0, r6, #0
	movs	r1, #8
	movs	r2, #4
	ldr	r3, [sp, #0x44]
	bl	func_08081EC4
	adds	r0, r6, #0
	movs	r1, #0x10
	movs	r2, #6
	ldr	r3, [sp, #0x44]
	bl	func_08081EC4
	adds	r0, r6, #0
	movs	r1, #0x18
	movs	r2, #8
	ldr	r3, [sp, #0x44]
	bl	func_08081EC4
	adds	r0, r6, #0
	movs	r1, #0x20
	movs	r2, #0xa
	ldr	r3, [sp, #0x44]
	bl	func_08081EC4
	adds	r0, r6, #0
	movs	r1, #0x28
	movs	r2, #0xc
	ldr	r3, [sp, #0x44]
	bl	func_08081EC4
.L080825C8:
	ldr	r3, [sp, #0x58]
	str	r3, [sp, #0x44]
	ldr	r4, [sp, #0x50]
	str	r4, [sp, #0x48]
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r0, r6, r5
	ldr	r0, [r0]
	cmp	r4, r0
	bhs	.L080825DE
	b	.L08082256
.L080825DE:
	movs	r0, #0
	strh	r0, [r6, #0xc]
	movs	r7, #0xc9
	lsls	r7, r7, #3
	adds	r1, r6, r7
	movs	r0, #0x28
	str	r0, [r1]
	ldr	r0, [r6, #0x1c]
	movs	r2, #0xc
	ldrsh	r1, [r6, r2]
	bl	func_08075A14
	ldr	r0, [r6, #0x1c]
	ldr	r1, [sp, #0x44]
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	add	sp, #0x64
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08082204, .-func_08082204

@ ------------------------------------------------------------
@ func_08082614  @ ROM 0x082614  (368 bytes, 136 ins)  [Stan: func_08082A9C @ 08082A9C]
@   refs: 0x080FE77C, 0x080FE7EC, 0x080FE858, 0x080FE888, 0x080FE8B8, 0x080FE950
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08082614
	.type func_08082614, %function
func_08082614:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r5, r1, #0
	adds	r6, r2, #0
	movs	r0, #0
	mov	r8, r0
	ldr	r0, [r4, #8]
	ldr	r1, [pc, #0x78]
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0800F6F4
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r0, r1
	bne	.L08082680
	ldr	r0, [r4, #8]
	ldr	r7, [pc, #0x68]
	adds	r0, r0, r7
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808267A
	ldr	r0, [r4, #8]
	adds	r1, r7, #0
	adds	r0, r0, r1
	bl	func_0800F1E4
	cmp	r0, #1
	bne	.L0808267A
	ldr	r0, [r4, #8]
	adds	r0, r0, r7
	bl	func_0800F238
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	func_0800DF34
	movs	r1, #0
	cmp	r0, r5
	bne	.L08082672
	movs	r1, #1
.L08082672:
	cmp	r1, #0
	beq	.L0808267A
	movs	r0, #1
	mov	r8, r0
.L0808267A:
	mov	r1, r8
	cmp	r1, #0
	beq	.L08082748
.L08082680:
	ldr	r0, [r4, #8]
	ldr	r1, [pc, #0x28]
	adds	r0, r0, r1
	ldr	r0, [r0]
	movs	r1, #0
	cmp	r6, r0
	bls	.L08082690
	movs	r1, #1
.L08082690:
	cmp	r1, #0
	beq	.L080826D8
	cmp	r5, #0x17
	bne	.L080826B4
	ldr	r1, [pc, #0x14]
	adds	r0, r4, #0
	bl	func_080CA3B0
	b	.L080826BC
	.word	0x1C380000
	.word	0x1C2C0000
	.word	0x1AA80000
	.word	0xE77C0000
	.byte	0x0F
	.byte	0x08
.L080826B4:
	ldr	r1, [pc, #0x18]
	adds	r0, r4, #0
	bl	func_080CA3B0
.L080826BC:
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r4, r1
	movs	r1, #0xa8
	bl	func_08050BDC
	ldr	r0, [pc, #8]
	adds	r1, r4, r0
	movs	r0, #3
	b	.L08082776
	.word	0x080FE7EC
	.word	0x000006A4
.L080826D8:
	ldr	r1, [pc, #0x20]
	adds	r0, r4, r1
	str	r5, [r0]
	cmp	r5, #0x17
	bne	.L0808270C
	ldr	r0, [pc, #0x1c]
	adds	r1, r4, r0
	movs	r0, #5
	str	r0, [r1]
	ldr	r1, [pc, #0x18]
	adds	r0, r4, r1
	str	r6, [r0]
	ldr	r1, [pc, #0x14]
	adds	r0, r4, #0
	bl	func_080CA3B0
	b	.L08082722
	.word	0x48DC0000
	.word	0x48E40000
	.word	0x48E00000
	.word	0xE8580000
	.byte	0x0F
	.byte	0x08
.L0808270C:
	ldr	r0, [pc, #0x28]
	adds	r1, r4, r0
	movs	r0, #1
	str	r0, [r1]
	ldr	r1, [pc, #0x24]
	adds	r0, r4, r1
	str	r6, [r0]
	ldr	r1, [pc, #0x24]
	adds	r0, r4, #0
	bl	func_080CA3B0
.L08082722:
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r4, r1
	movs	r1, #0xa9
	bl	func_08050BDC
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	movs	r0, #5
	b	.L08082776
	.word	0x48E40000
	.word	0x48E00000
	.word	0xE8880000
	.word	0x06A4080F
	.byte	0x00
	.byte	0x00
.L08082748:
	cmp	r5, #0x17
	bne	.L0808275C
	ldr	r1, [pc, #8]
	adds	r0, r4, #0
	bl	func_080CA3B0
	b	.L08082764
	.word	0xE8B80000
	.byte	0x0F
	.byte	0x08
.L0808275C:
	ldr	r1, [pc, #0x24]
	adds	r0, r4, #0
	bl	func_080CA3B0
.L08082764:
	movs	r1, #0xd2
	lsls	r1, r1, #2
	adds	r0, r4, r1
	movs	r1, #0xa8
	bl	func_08050BDC
	ldr	r0, [pc, #0x14]
	adds	r1, r4, r0
	movs	r0, #2
.L08082776:
	str	r0, [r1]
	add	sp, #4
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FE950
	.word	0x000006A4
	.size func_08082614, .-func_08082614

@ ------------------------------------------------------------
@ func_0808278C  @ ROM 0x08278C  (96 bytes, 42 ins)  [Stan: func_08082C14 @ 08082C14]
@   refs: 0x080FE6A0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808278C
	.type func_0808278C, %function
func_0808278C:
	push	{r4, r5, r6, lr}
	sub	sp, #0x18
	adds	r5, r0, #0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x1c]
	adds	r2, r0, r1
	mov	r1, sp
	adds	r0, r2, #0
	ldm	r0!, {r3, r4, r6}
	stm	r1!, {r3, r4, r6}
	ldm	r0!, {r3, r4}
	stm	r1!, {r3, r4}
	ldr	r0, [sp, #0xc]
	cmp	r0, #1
	beq	.L080827C2
	cmp	r0, #1
	bgt	.L080827BC
	cmp	r0, #0
	beq	.L080827DC
	b	.L080827E4
	.word	0x080FE6A0
.L080827BC:
	cmp	r0, #3
	bgt	.L080827E4
	b	.L080827DC
.L080827C2:
	add	r4, sp, #0x14
	ldr	r1, [r2]
	adds	r0, r4, #0
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB6C
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_080CA3FC
	b	.L080827E4
.L080827DC:
	ldr	r1, [sp, #0x10]
	adds	r0, r5, #0
	bl	func_080CA3FC
.L080827E4:
	add	sp, #0x18
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0808278C, .-func_0808278C

@ ------------------------------------------------------------
@ func_080827EC  @ ROM 0x0827EC  (112 bytes, 51 ins)  [Stan: func_08082C74 @ 08082C74]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080827EC
	.type func_080827EC, %function
func_080827EC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #4
	adds	r4, r0, #0
	adds	r6, r1, #0
	movs	r7, #1
	ldr	r0, [r4, #8]
	movs	r1, #0xe0
	lsls	r1, r1, #2
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800B524
	adds	r5, r0, #0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r5, r0
	bne	.L0808281E
	ldr	r0, [r4, #8]
	ldr	r1, [pc, #0x48]
	adds	r0, r0, r1
	adds	r1, r6, #0
	bl	func_0800F90C
	cmp	r0, r5
	beq	.L08082820
.L0808281E:
	movs	r7, #0
.L08082820:
	ldr	r0, [r4, #8]
	ldr	r1, [pc, #0x3c]
	adds	r0, r0, r1
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08082852
	ldr	r0, [r4, #8]
	ldr	r1, [pc, #0x2c]
	adds	r0, r0, r1
	bl	func_0800DBF0
	mov	r1, sp
	strb	r0, [r1]
	mov	r0, sp
	bl	func_0800DB10
	movs	r1, #0
	cmp	r0, r6
	bne	.L0808284C
	movs	r1, #1
.L0808284C:
	cmp	r1, #0
	beq	.L08082852
	movs	r7, #0
.L08082852:
	adds	r0, r7, #0
	add	sp, #4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001C38
	.word	0x00001C34
	.size func_080827EC, .-func_080827EC

@ ------------------------------------------------------------
@ func_08082864  @ ROM 0x082864  (612 bytes, 287 ins)  [Stan: func_08082CEC @ 08082CEC]
@   refs: 0x080E4FC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08082864
	.type func_08082864, %function
func_08082864:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x50
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L0808289A
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08082894
	movs	r0, #0
	str	r0, [r2]
.L08082894:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L0808289A:
	adds	r0, r7, #0
	movs	r1, #0x46
	bl	func_080827EC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080828C8
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080828C8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080828C2
	movs	r0, #1
	str	r0, [r2]
.L080828C2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080828C8:
	adds	r0, r7, #0
	movs	r1, #0x47
	bl	func_080827EC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080828F6
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080828F6
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080828F0
	movs	r0, #2
	str	r0, [r2]
.L080828F0:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080828F6:
	adds	r0, r7, #0
	movs	r1, #0x48
	bl	func_080827EC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08082924
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08082924
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808291E
	movs	r0, #3
	str	r0, [r2]
.L0808291E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08082924:
	ldr	r0, [r7, #8]
	movs	r5, #0x82
	lsls	r5, r5, #3
	adds	r0, r0, r5
	bl	func_0800C540
	cmp	r0, #0
	beq	.L08082962
	ldr	r0, [r7, #8]
	adds	r0, r0, r5
	bl	func_0800C5A4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08082962
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08082962
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808295C
	movs	r0, #4
	str	r0, [r2]
.L0808295C:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08082962:
	ldr	r0, [r7, #8]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	bl	func_0800CE44
	cmp	r0, #0
	beq	.L080829D6
	ldr	r0, [r7, #8]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800CEE0
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080829A4
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080829A4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808299E
	movs	r0, #5
	str	r0, [r2]
.L0808299E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080829A4:
	ldr	r0, [r7, #8]
	movs	r4, #0xbe
	lsls	r4, r4, #3
	adds	r0, r0, r4
	bl	func_0800CEE8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080829D6
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r1, r7, r5
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080829D6
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080829D0
	movs	r0, #6
	str	r0, [r2]
.L080829D0:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080829D6:
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080829F6
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080829F0
	movs	r0, #7
	str	r0, [r2]
.L080829F0:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080829F6:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08082A16
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08082A10
	movs	r0, #8
	str	r0, [r2]
.L08082A10:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08082A16:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08082A36
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08082A30
	movs	r0, #9
	str	r0, [r2]
.L08082A30:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08082A36:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08082A56
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08082A50
	movs	r0, #0xa
	str	r0, [r2]
.L08082A50:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08082A56:
	adds	r0, r7, #0
	bl	func_08082204
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	movs	r4, #0xaa
	lsls	r4, r4, #2
	adds	r0, r0, r4
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_0808278C
	adds	r0, r7, #0
	bl	func_08008920
	add	r6, sp, #0x24
	movs	r1, #0x3f
	strh	r1, [r6]
	adds	r0, #0x50
	strh	r1, [r0]
	movs	r0, #0x10
	bl	func_080005D4
	adds	r4, r0, #0
	adds	r0, r7, #0
	bl	func_08008920
	adds	r1, r0, #0
	movs	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
	ldr	r0, [pc, #0x64]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0x28]
	ldr	r1, [pc, #0x58]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r7, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0x28]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r5, #0
	mov	r8, r5
	mov	sb, r6
	.size func_08082864, .-func_08082864

@ ------------------------------------------------------------
@ func_08082AC8  @ ROM 0x082AC8  (84 bytes, 36 ins)  [Stan: sub_08082F50 @ 08082F50]
@   refs: 0x08082B24
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08082AC8
	.type func_08082AC8, %function
func_08082AC8:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r3, [sp, #0x28]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L08082AE4
	bl	func_080835DC
.L08082AE4:
	mov	r6, r8
	cmp	r6, #0
	beq	.L08082B04
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #0
	bl	func_080835E6
	ldr	r7, [pc, #0x300]
	lsrs	r6, r1, #0x20
	lsrs	r1, r1, #2
	movs	r0, r0
.L08082B04:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0xc
	bls	.L08082B12
	bl	func_080835DC
.L08082B12:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x000006A4
	.word	0x08082B24
	.word	0x08082B58
	.word	0x08082D34
	.word	0x08082E60
	.word	0x08082E90
	.word	0x08082EB4
	.word	0x08082EE0
	.word	0x08082F28
	.word	0x080835DC
	.word	0x080830A0
	.word	0x08083320
	.word	0x08083430
	.word	0x08083564
	.word	0x080835A4
	.word	0x69396978
	.word	0xD0084288
	.word	0x19C00088
	.word	0x009222AA
	.word	0x68011880
	.word	0xF7FF1C38
	.word	0x4B0FFE0D
	.word	0x780018F8
	.word	0xD1002800
	.word	0x6938E0A8
	.word	0x19C00080
	.word	0x00A424AA
	.word	0x68031900
	.word	0x18E1009C
	.word	0x4A080089
	.word	0x1889A804
	.word	0xC064C964
	.word	0xC060C960
	.word	0xD9002B0A
	.word	0x4804E0B6
	.word	0x68001820
	.word	0x00004687
	.word	0x000006A1
	.word	0x080FE6A0
	.word	0x08082BBC
	.word	0x08082BE8
	.word	0x08082C0C
	.word	0x08082C0C
	.word	0x08082C0C
	.word	0x08082CB8
	.word	0x08082CB8
	.word	0x08082CB8
	.word	0x08082CC4
	.word	0x08082CC4
	.word	0x08082CC4
	.word	0x08082CC4
	.word	0x1C384906
	.word	0xFBE0F047
	.word	0x008921D2
	.word	0x21A81878
	.word	0xFFF0F7CD
	.word	0x18B94A02
	.word	0xE0862008
	.word	0x080FE9E4
	.word	0x000006A4
	.word	0x4C0C68BB
	.word	0x68011918
	.word	0x98062200
	.word	0xD9004288
	.word	0x2A002201
	.word	0x4908D014
	.word	0xF0471C38
	.word	0x25D2FBC3
	.word	0x197800AD
	.word	0xF7CD21A8
	.word	0x4E04FFD3
	.word	0x200419B9
	.word	0x0000E069
	.word	0x00001AA8
	.word	0x080FEA18
	.word	0x000006A4
	.word	0x18584913
	.word	0xF78C9904
	.word	0x1C05FE8D
	.word	0x4A1168B8
	.word	0xF78A1880
	.word	0x0600FFD9
	.word	0x42440E00
	.word	0x0FE44304
	.word	0x23E068B8
	.word	0x18C0009B
	.word	0xF7889904
	.word	0x192DFBBB
	.word	0xD11542C5
	.word	0x00A424D2
	.word	0x21A81938
	.word	0xFFA8F7CD
	.word	0x1C384905
	.word	0xFB8EF047
	.word	0x19794D04
	.word	0xE03A2004
	.word	0x00001C38
	.word	0x00001C34
	.word	0x080FEA34
	.word	0x000006A4
	.word	0x19B94E01
	.word	0xE02E2001
	.word	0x000006A4
	.word	0x1C389A06
	.word	0xF7FF2117
	.word	0xE027FCA9
	.word	0x1C389A06
	.word	0xF7FF2116
	.word	0xE021FCA3
	.word	0xF7851C38
	.word	0x2102FDFF
	.word	0x28004008
	.word	0x21D5D01A
	.word	0x187800C9
	.word	0x28007800
	.word	0x4902D006
	.word	0xF0471C38
	.word	0xE005FB5F
	.word	0x080FEA5C
	.word	0x1C38490C
	.word	0xFB58F047
	.word	0x009222D2
	.word	0x21A818B8
	.word	0xFF68F7CD
	.word	0x18F94B08
	.word	0x6008200B
	.word	0x61786938
	.word	0x00A424A9
	.word	0x68011938
	.word	0xF0451C38
	.word	0xF000FE83
	.word	0x0000FC59
	.word	0x080FEA78
	.word	0x000006A4
	.word	0x00806938
	.word	0x25AA19C0
	.word	0x194000AD
	.word	0x00816800
	.word	0x00891809
	.word	0xA8044A15
	.word	0xC94C1889
	.word	0xC930C04C
	.word	0x68B8C030
	.word	0x19804E12
	.word	0xF0179906
	.word	0x1C38FCCB
	.word	0xF906F045
	.word	0x490F68B8
	.word	0xF78A1840
	.word	0x0600FF51
	.word	0xD0192800
	.word	0x4A0B68BD
	.word	0xAC1018AD
	.word	0x1C209904
	.word	0xFEC2F78A
	.word	0x46487821
	.word	0xF78A2201
	.word	0x1C28FF17
	.word	0x22024649
	.word	0xF9D8F050
	.word	0x0000E015
	.word	0x080FE6A0
	.word	0x00001AA8
	.word	0x00001C34
	.word	0x4B0968B8
	.word	0x990418C0
	.word	0xFDDCF78C
	.word	0xD00F2800
	.word	0x4C0568B8
	.word	0x99041900
	.word	0xF78D2201
	.word	0x4903F86F
	.word	0xF0471C38
	.word	0xE00FFAEF
	.word	0x00001C38
	.word	0x080FEA94
	.word	0x25E068B8
	.word	0x194000AD
	.word	0x22019904
	.word	0xFBCEF788
	.word	0x1C38491A
	.word	0xFADEF047
	.word	0x00B626D2
	.word	0x21A919B8
	.word	0xFEEEF7CD
	.word	0x008020A9
	.word	0x69381839
	.word	0x30040080
	.word	0x1C0C180B
	.word	0x28006820
	.word	0x0080D00E
	.word	0x18203004
	.word	0x42811D19
	.word	0x4288D005
	.word	0x1A42D003
	.word	0xF0501C18
	.word	0x6820F9C1
	.word	0x60203801
	.word	0xF7FF1C38
	.word	0x22D5F9E5
	.word	0x18B900D2
	.word	0x20012200
	.word	0x613A7008
	.word	0x61783802
	.word	0x18F94B03
	.word	0x60082002
	.word	0x0000E3C2
	.word	0x080FEAB4
	.word	0x000006A4
	.word	0x00A424D4
	.word	0x68001938
	.word	0xD0002803
	.word	0x4906E3B6
	.word	0xF0471C38
	.word	0x25D2FA9D
	.word	0x197800AD
	.word	0xF7CD21A8
	.word	0x4E02FEAD
	.word	0xE22919B9
	.word	0x080FEB30
	.word	0x000006A4
	.word	0x008921D4
	.word	0x68001878
	.word	0xD0002803
	.word	0x4903E39E
	.word	0xF0471C38
	.word	0x4A02FA85
	.word	0xE21718B9
	.word	0x080FEB30
	.word	0x000006A4
	.word	0x009B23D4
	.word	0x680018F8
	.word	0xD0002803
	.word	0x24D2E38C
	.word	0x193800A4
	.word	0xFE8EF7CD
	.word	0x19794D03
	.word	0x60082000
	.word	0x61783801
	.word	0x0000E380
	.word	0x000006A4
	.word	0x00B626D4
	.word	0x680019B8
	.word	0xD0002803
	.word	0x20D2E376
	.word	0x183C0080
	.word	0x4A0A4909
	.word	0x90002000
	.word	0x90029001
	.word	0x1C209003
	.word	0xF7CD2300
	.word	0x1C20FE47
	.word	0xFE6CF7CD
	.word	0x18B94A04
	.word	0x60082006
	.word	0x0000E360
	.word	0x080FEB48
	.word	0x080FEB58
	.word	0x000006A4
	.word	0x009B23D4
	.word	0x680518F8
	.word	0xD0002D03
	.word	0x26D2E352
	.word	0x19BC00B6
	.word	0xF7CD1C20
	.word	0x2801FE1D
	.word	0x2802D003
	.word	0xE099D100
	.word	0x490CE346
	.word	0xF0471C38
	.word	0x1C20FA2D
	.word	0xF7CD21A8
	.word	0x6938FE3F
	.word	0x19C00080
	.word	0x008921AA
	.word	0x68001840
	.word	0x28063804
	.word	0xE074D900
	.word	0x49030080
	.word	0x68001840
	.word	0x00004687
	.word	0x080FEB6C
	.word	0x08082F88
	.word	0x08082FA4
	.word	0x08082FC0
	.word	0x08082FDC
	.word	0x08082FF8
	.word	0x08083014
	.word	0x08083030
	.word	0x0808304C
	.word	0x4A0468B8
	.word	0x4B041880
	.word	0x680A18F9
	.word	0xF01B2123
	.word	0xE052FC51
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x4C0468B8
	.word	0x4D041900
	.word	0x680A1979
	.word	0xF01B2124
	.word	0xE044FC43
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x4E0468B8
	.word	0x4A041980
	.word	0x680A18B9
	.word	0xF01B2125
	.word	0xE036FC35
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x4B0468B8
	.word	0x4C0418C0
	.word	0x680A1939
	.word	0xF01B2120
	.word	0xE028FC27
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x4D0468B8
	.word	0x4E041940
	.word	0x680A19B9
	.word	0xF01B2121
	.word	0xE01AFC19
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x490468B8
	.word	0x4A041840
	.word	0x680A18B9
	.word	0xF01B211F
	.word	0xE00CFC0B
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x4B0968B8
	.word	0x4C0918C0
	.word	0x680A1939
	.word	0xF01B2122
	.word	0x4D07FBFD
	.word	0x200A1979
	.word	0x26D56008
	.word	0x19B900F6
	.word	0x70082001
	.word	0x0000E2B4
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x000006A4
	.word	0x1C384905
	.word	0xF994F047
	.word	0x21A81C20
	.word	0xFDA6F7CD
	.word	0x18784902
	.word	0xE2A16005
	.word	0x080FEBB0
	.word	0x000006A4
	.word	0x009222D4
	.word	0x680018B8
	.word	0xD0002803
	.word	0x68B8E296
	.word	0x18C04B0B
	.word	0xFDAEF78A
	.word	0x28000600
	.word	0x68B8D10C
	.word	0x19004C07
	.word	0xFD94F78A
	.word	0x46681C01
	.word	0x70013041
	.word	0xFD1EF78A
	.word	0xDD43282F
	.word	0x4D022400
	.word	0x0000E01F
	.word	0x00001C34
	.word	0x00001C38
	.word	0x4E1A68B8
	.word	0x1C211980
	.word	0xFE82F78C
	.word	0xFD8EF78A
	.word	0x28000600
	.word	0x68B8D10E
	.word	0x1C211940
	.word	0xFE78F78C
	.word	0xFD72F78A
	.word	0x46681C01
	.word	0x70013042
	.word	0xFCFCF78A
	.word	0xDD06282F
	.word	0x68B83401
	.word	0xF78C1940
	.word	0x4284FA59
	.word	0x68B8D3DE
	.word	0x18404909
	.word	0xFA52F78C
	.word	0xD1134284
	.word	0x1C384907
	.word	0xF938F047
	.word	0x009222D2
	.word	0x21A818B8
	.word	0xFD48F7CD
	.word	0x18F94B03
	.word	0x0000E0C4
	.word	0x00001C38
	.word	0x080FEBE4
	.word	0x000006A4
	.word	0x4C2868B8
	.word	0xF78C1900
	.word	0x0600F803
	.word	0xD1462800
	.word	0x190068B8
	.word	0xF836F78C
	.word	0xD1402801
	.word	0x68B82500
	.word	0xF78C1900
	.word	0x1C01F859
	.word	0x30434668
	.word	0xF78A7001
	.word	0x2812FED1
	.word	0x68B8D031
	.word	0xF78C1900
	.word	0x1C01F84D
	.word	0x7001A811
	.word	0xFEC6F78A
	.word	0xD0262813
	.word	0x190068B8
	.word	0xF842F78C
	.word	0x46681C01
	.word	0x70013045
	.word	0xFEBAF78A
	.word	0xD01A2814
	.word	0x190068B8
	.word	0xF836F78C
	.word	0x46681C01
	.word	0x70013046
	.word	0xFEAEF78A
	.word	0xD00E2815
	.word	0x190068B8
	.word	0xF82AF78C
	.word	0x46681C01
	.word	0x70013047
	.word	0xFEA2F78A
	.word	0x4048211C
	.word	0x43014241
	.word	0x2D000FCD
	.word	0x2400D078
	.word	0xE0524D01
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x68B82600
	.word	0x18404934
	.word	0xF78C1C21
	.word	0xF78BFD51
	.word	0x1C01FF55
	.word	0x7001A812
	.word	0xFE86F78A
	.word	0xD03A2812
	.word	0x194068B8
	.word	0xF78C1C21
	.word	0xF78BFD43
	.word	0x1C01FF47
	.word	0x30494668
	.word	0xF78A7001
	.word	0x2813FE77
	.word	0x68B8D02B
	.word	0x1C211940
	.word	0xFD34F78C
	.word	0xFF38F78B
	.word	0x46681C01
	.word	0x7001304A
	.word	0xFE68F78A
	.word	0xD01C2814
	.word	0x194068B8
	.word	0xF78C1C21
	.word	0xF78BFD25
	.word	0x1C01FF29
	.word	0x304B4668
	.word	0xF78A7001
	.word	0x2815FE59
	.word	0x68B8D00D
	.word	0x1C211940
	.word	0xFD16F78C
	.word	0xFF1AF78B
	.word	0xA8131C01
	.word	0xF78A7001
	.word	0x281CFE4B
	.word	0x2601D100
	.word	0xD1062E00
	.word	0x68B83401
	.word	0xF78C1940
	.word	0x4284F993
	.word	0x68B8D3AA
	.word	0x18804A0A
	.word	0xF98CF78C
	.word	0xD1154284
	.word	0x1C384908
	.word	0xF872F047
	.word	0x009B23D2
	.word	0x21A818F8
	.word	0xFC82F7CD
	.word	0x19394C04
	.word	0x60082004
	.word	0x0000E17C
	.word	0x00001C38
	.word	0x080FEC2C
	.word	0x000006A4
	.word	0x4909980A
	.word	0x2201300C
	.word	0xF7862301
	.word	0x1C38F841
	.word	0xFB22F785
	.word	0x990A6882
	.word	0xF04F6912
	.word	0x4D03FEDF
	.word	0x200C1979
	.word	0xE1616008
	.word	0x00000889
	.word	0x000006A4
	.word	0x19B84E07
	.word	0x08C26800
	.word	0x18784906
	.word	0x38126800
	.word	0xD829280A
	.word	0x49040080
	.word	0x68001840
	.word	0x00004687
	.word	0x000048D8
	.word	0x000048DC
	.word	0x0808334C
	.word	0x08083388
	.word	0x08083378
	.word	0x0808337C
	.word	0x08083380
	.word	0x08083388
	.word	0x08083388
	.word	0x08083388
	.word	0x08083388
	.word	0x08083388
	.word	0x08083388
	.word	0x08083384
	.word	0xE0062401
	.word	0xE0042402
	.word	0xE0022403
	.word	0xE0002404
	.word	0x00912400
	.word	0x19091889
	.word	0x68B83101
	.word	0x18804A09
	.word	0x18FA4B09
	.word	0xF01B6812
	.word	0x2201FA5B
	.word	0x19784D07
	.word	0x08C06800
	.word	0xD8242805
	.word	0x49050080
	.word	0x68001840
	.word	0x00004687
	.word	0x00001DAC
	.word	0x000048E4
	.word	0x000048D8
	.word	0x080833CC
	.word	0x080833E4
	.word	0x080833E8
	.word	0x080833EC
	.word	0x080833F0
	.word	0x080833F4
	.word	0x080833F8
	.word	0xE0082201
	.word	0xE0062200
	.word	0xE0042202
	.word	0xE0022203
	.word	0xE0002204
	.word	0x4E0A2205
	.word	0x680019B8
	.word	0x40082107
	.word	0xD1082800
	.word	0x490768B8
	.word	0x1C111840
	.word	0xFB7CF78B
	.word	0xF78B1C61
	.word	0x4A04FDBD
	.word	0x200A18B9
	.word	0xE0DB6008
	.word	0x000048D8
	.word	0x00001BD8
	.word	0x000006A4
	.word	0x68B82500
	.word	0x19004C14
	.word	0xFE9AF78B
	.word	0x28000600
	.word	0x68B8D119
	.word	0xF78B1900
	.word	0x2801FECD
	.word	0x68B8D113
	.word	0xF78B1900
	.word	0x1C01FEF1
	.word	0x304D4668
	.word	0xF78A7001
	.word	0x2200FD69
	.word	0x18F94B09
	.word	0x42886809
	.word	0x2201D100
	.word	0xD0002A00
	.word	0x2D002501
	.word	0x68B8D00A
	.word	0x19004C02
	.word	0xFF76F78B
	.word	0x0000E017
	.word	0x00001C2C
	.word	0x000048DC
	.word	0x4C2C68B8
	.word	0x4D2C1900
	.word	0x68091979
	.word	0xF92AF78C
	.word	0x68B81C01
	.word	0xF78C1900
	.word	0x1C04FC09
	.word	0xF78BA80B
	.word	0x980BFD8D
	.word	0x68B86020
	.word	0x19804E24
	.word	0x18B94A24
	.word	0xF0176809
	.word	0x1C38F919
	.word	0xFD54F044
	.word	0x4B2168BE
	.word	0xA90E18F6
	.word	0x880A2307
	.word	0x1C204C1F
	.word	0x43184010
	.word	0x25A08008
	.word	0x2203784B
	.word	0x40181C10
	.word	0x70484328
	.word	0x884B2504
	.word	0x40181C20
	.word	0x80484328
	.word	0x78C823E0
	.word	0x431A4002
	.word	0x220170CA
	.word	0x40048888
	.word	0x808C4314
	.word	0x2500AC0C
	.word	0x22061C20
	.word	0xFE18F04F
	.word	0x1C3071A5
	.word	0xF78B1C21
	.word	0x490DFAF7
	.word	0xF0461C38
	.word	0x24D2FF41
	.word	0x193800A4
	.word	0xF7CD21A8
	.word	0x4D09FB51
	.word	0x200B1979
	.word	0xE04B6008
	.word	0x00001C38
	.word	0x000048DC
	.word	0x00001AA8
	.word	0x000048E0
	.word	0x00001BD8
	.word	0xFFFFFC00
	.word	0x080FEB6C
	.word	0x000006A4
	.word	0x00B626D4
	.word	0x680019B8
	.word	0xD1352803
	.word	0x68119A0A
	.word	0x43084248
	.word	0xDB2F2800
	.word	0x46802001
	.word	0x1C104907
	.word	0x2201300C
	.word	0xF7852301
	.word	0x1C38FEF9
	.word	0xF9DAF785
	.word	0x990A6882
	.word	0xF04F6912
	.word	0xE01DFD97
	.word	0x00000889
	.word	0x68199B0A
	.word	0x43084248
	.word	0xDB152800
	.word	0x00C921D5
	.word	0x78001878
	.word	0xD0072800
	.word	0x68C26898
	.word	0x21031C18
	.word	0xFD82F04F
	.word	0xE00C2002
	.word	0x68C26898
	.word	0x21031C18
	.word	0xFD7AF04F
	.word	0xE0042001
	.word	0xF0451C38
	.word	0xF7FFFD77
	.word	0xB014FA71
	.word	0x4698BC18
	.word	0xBCF046A1
	.word	0x4708BC02
	.size func_08082AC8, .-func_08082AC8

@ ------------------------------------------------------------
@ func_080835F4  @ ROM 0x0835F4  (102 bytes, 49 ins)  [Stan: func_08083A7C @ 08083A7C]
@   refs: 0x080E7134
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080835F4
	.type func_080835F4, %function
func_080835F4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0xc
	adds	r4, r0, #0
	mov	r8, r1
	mov	sb, r2
	adds	r5, r3, #0
	ldr	r6, [sp, #0x28]
	ldr	r7, [sp, #0x2c]
	lsls	r5, r5, #0x18
	lsrs	r5, r5, #0x18
	ldr	r0, [pc, #0x4c]
	str	r0, [r4]
	ldr	r0, [pc, #0x4c]
	bl	func_080005D4
	str	r7, [sp]
	ldr	r1, [sp, #0x30]
	str	r1, [sp, #4]
	ldr	r2, [sp, #0x34]
	str	r2, [sp, #8]
	mov	r1, sb
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_08081D48
	str	r0, [r4, #4]
	mov	r0, r8
	ldr	r1, [r0]
	movs	r0, #0
	mov	r2, r8
	str	r0, [r2]
	str	r1, [r4, #8]
	str	r6, [r4, #0xc]
	str	r7, [r4, #0x10]
	ldr	r0, [sp, #0x30]
	str	r0, [r4, #0x14]
	ldr	r1, [sp, #0x34]
	str	r1, [r4, #0x18]
	mov	r2, sb
	str	r2, [r4, #0x1c]
	adds	r0, r4, #0
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7134
	.word	0x000048E8
	.size func_080835F4, .-func_080835F4

@ ------------------------------------------------------------
@ func_08083664  @ ROM 0x083664  (60 bytes, 27 ins)  [Stan: func_08083AEC @ 08083AEC]
@   refs: 0x080E7134
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08083664
	.type func_08083664, %function
func_08083664:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08083680
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08083680:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08083692
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08083692:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7134
	.size func_08083664, .-func_08083664

@ ------------------------------------------------------------
@ func_080836A4  @ ROM 0x0836A4  (164 bytes, 74 ins)  [Stan: func_08083B2C @ 08083B2C]
@   refs: 0x080E7124
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080836A4
	.type func_080836A4, %function
func_080836A4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r6, r1, #0
	ldr	r0, [r6, #4]
	bl	func_08082864
	adds	r1, r0, #0
	cmp	r1, #0
	bne	.L080836C0
	ldr	r0, [r6, #8]
	str	r1, [r6, #8]
	str	r0, [r7]
	b	.L0808373E
.L080836C0:
	cmp	r1, #1
	bne	.L08083704
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r4, [r6, #8]
	movs	r2, #0
	str	r2, [r6, #8]
	ldr	r3, [r6, #0x1c]
	ldr	r1, [pc, #0x2c]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r4, [r0, #4]
	str	r3, [r0, #8]
	strb	r2, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #8]
	str	r0, [sp, #0xc]
	str	r2, [r1]
	str	r0, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0808373E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	b	.L0808373E
	.word	0x71240000
	.byte	0x0E
	.byte	0x08
.L08083704:
	movs	r0, #0x10
	bl	func_080005D4
	ldr	r5, [r6, #8]
	movs	r2, #0
	str	r2, [r6, #8]
	ldr	r3, [r6, #0x1c]
	movs	r4, #1
	ldr	r1, [pc, #0x30]
	str	r1, [r0]
	str	r2, [sp, #4]
	str	r5, [r0, #4]
	str	r3, [r0, #8]
	strb	r4, [r0, #0xc]
	str	r0, [sp]
	mov	r1, sp
	str	r1, [sp, #0x10]
	str	r0, [sp, #0x14]
	str	r2, [r1]
	str	r0, [r7]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L0808373E
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808373E:
	adds	r0, r7, #0
	add	sp, #0x18
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7124
	.size func_080836A4, .-func_080836A4

@ ------------------------------------------------------------
@ func_0808374C  @ ROM 0x08374C  (102 bytes, 48 ins)  [Stan: func_08083BD4 @ 08083BD4]
@   refs: 0x080E7144, 0x080FF214
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808374C
	.type func_0808374C, %function
func_0808374C:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x5c]
	str	r0, [r5, #4]
	ldr	r1, [pc, #0x5c]
	adds	r0, r5, r1
	movs	r1, #0
	strb	r1, [r0]
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r5, r2
	str	r1, [r0]
	adds	r2, #4
	adds	r0, r5, r2
	strb	r1, [r0]
	adds	r2, #4
	adds	r0, r5, r2
	str	r1, [r0]
	movs	r0, #0x13
	subs	r1, #1
.L08083778:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08083778
	ldr	r0, [pc, #0x3c]
	adds	r6, r5, r0
	ldr	r7, [pc, #0x3c]
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x7f
	bls	.L08083792
	movs	r4, #0x7f
.L08083792:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	ldr	r2, [pc, #0x20]
	adds	r1, r5, r2
	movs	r0, #0
	strb	r0, [r1]
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E7144
	.word	0x000006A4
	.word	0x00006170
	.word	0x080FF214
	.word	0x000061F0
	.size func_0808374C, .-func_0808374C

@ ------------------------------------------------------------
@ func_080837C8  @ ROM 0x0837C8  (14 bytes, 6 ins)  [Stan: func_08083C50 @ 08083C50]
@   refs: 0x080E7144
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080837C8
	.type func_080837C8, %function
func_080837C8:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E7144
	.size func_080837C8, .-func_080837C8

@ ------------------------------------------------------------
@ func_080837DC  @ ROM 0x0837DC  (998 bytes, 474 ins)  [Stan: func_08083C64 @ 08083C64]
@   refs: 0x080E4E68, 0x080FF084, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080837DC
	.type func_080837DC, %function
func_080837DC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xe4
	adds	r7, r0, #0
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r2, r7, r0
	movs	r1, #0xaa
	lsls	r1, r1, #2
	adds	r0, r7, r1
	ldr	r1, [r2]
	lsls	r1, r1, #2
	adds	r1, #4
	adds	r1, r2, r1
	subs	r1, r1, r0
	asrs	r1, r1, #2
	ldr	r0, [r2]
	subs	r0, r0, r1
	str	r0, [r2]
	adds	r1, r2, #0
	cmp	r0, #0x27
	bhi	.L08083822
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r1, r1, r0
	cmp	r1, #0
	beq	.L0808381C
	movs	r0, #0
	str	r0, [r1]
.L0808381C:
	ldr	r0, [r2]
	adds	r0, #1
	str	r0, [r2]
.L08083822:
	ldr	r0, [r7, #8]
	adds	r0, #0x14
	bl	func_08009B00
	ldr	r1, [pc, #0x50]
	cmp	r0, r1
	bne	.L08083850
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08083850
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808384A
	movs	r0, #1
	str	r0, [r2]
.L0808384A:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08083850:
	ldr	r0, [r7, #8]
	movs	r4, #0xfa
	lsls	r4, r4, #1
	adds	r0, r0, r4
	bl	func_0800BEF4
	cmp	r0, #0
	bne	.L08083880
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080838D8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080838D2
	movs	r0, #2
	b	.L080838D0
	.word	0x03E70000
	.byte	0x00
	.byte	0x00
.L08083880:
	ldr	r0, [r7, #8]
	movs	r6, #0xfa
	lsls	r6, r6, #1
	adds	r0, r0, r6
	bl	func_0800BEF4
	cmp	r0, #1
	bne	.L080838AA
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080838D8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080838D2
	movs	r0, #3
	b	.L080838D0
.L080838AA:
	ldr	r0, [r7, #8]
	adds	r0, r0, r4
	bl	func_0800BF64
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080838D8
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080838D8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080838D2
	movs	r0, #4
.L080838D0:
	str	r0, [r2]
.L080838D2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080838D8:
	ldr	r0, [r7, #8]
	movs	r3, #0x82
	lsls	r3, r3, #3
	adds	r0, r0, r3
	bl	func_0800C540
	cmp	r0, #0
	bne	.L08083908
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08083908
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08083902
	movs	r0, #5
	str	r0, [r2]
.L08083902:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08083908:
	ldr	r0, [r7, #8]
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r0, r6
	bl	func_0800CE44
	cmp	r0, #0
	bne	.L08083938
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08083938
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08083932
	movs	r0, #6
	str	r0, [r2]
.L08083932:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08083938:
	ldr	r0, [r7, #8]
	bl	func_08010E30
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08083964
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08083964
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808395E
	movs	r0, #7
	str	r0, [r2]
.L0808395E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08083964:
	ldr	r0, [r7, #8]
	movs	r3, #0xfa
	lsls	r3, r3, #1
	adds	r0, r0, r3
	bl	func_0800BEF4
	cmp	r0, #2
	bne	.L080839D4
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08083994
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808398E
	movs	r0, #8
	str	r0, [r2]
.L0808398E:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08083994:
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080839B4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080839AE
	movs	r0, #9
	str	r0, [r2]
.L080839AE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080839B4:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080839D4
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080839CE
	movs	r0, #0xa
	str	r0, [r2]
.L080839CE:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080839D4:
	movs	r0, #0x10
	str	r0, [sp, #0xc]
	add	r6, sp, #0x18
	ldr	r1, [pc, #0x108]
	adds	r0, r6, #0
	bl	func_0805E410
	add	r0, sp, #0x48
	movs	r5, #0
	movs	r4, #0
	strh	r4, [r0]
	strh	r4, [r0, #2]
	add	r0, sp, #0x4c
	adds	r1, r6, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x60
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
	add	r0, sp, #0x7c
	strb	r5, [r0]
	add	r3, sp, #0x80
	str	r4, [sp, #0x80]
	strh	r4, [r3, #4]
	add	r2, sp, #0x88
	str	r4, [r2]
	strh	r4, [r2, #4]
	add	r1, sp, #0x90
	str	r4, [r1]
	strh	r4, [r1, #4]
	add	r0, sp, #0x98
	str	r4, [r0]
	strh	r4, [r0, #4]
	movs	r4, #4
	mov	sb, r4
	adds	r5, r7, #0
	adds	r5, #0x20
	movs	r6, #0x24
	adds	r6, r6, r7
	mov	ip, r6
	ldr	r0, [r7, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r5, r0
	adds	r4, r0, #0
	str	r5, [sp, #0xdc]
	adds	r1, r6, #0
	ldr	r2, [r5]
	cmp	r1, r4
	beq	.L08083A54
.L08083A4E:
	adds	r1, #0x10
	cmp	r1, r4
	bne	.L08083A4E
.L08083A54:
	mov	r1, ip
	subs	r0, r0, r1
	asrs	r0, r0, #4
	subs	r0, r2, r0
	str	r0, [r5]
	movs	r2, #0
	mov	r8, r2
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r0, r7, r3
	ldr	r0, [r0]
	cmp	r8, r0
	blo	.L08083A70
	b	.L08083BAC
.L08083A70:
	add	r4, sp, #0xa0
	mov	sl, r4
	adds	r6, r3, #0
	adds	r6, r7, r6
	str	r6, [sp, #0xd8]
	movs	r0, #0xaa
	lsls	r0, r0, #2
	adds	r0, r7, r0
	str	r0, [sp, #0xe0]
	mov	r1, sb
	lsls	r5, r1, #6
.L08083A86:
	ldr	r2, [sp, #0xe0]
	ldr	r3, [r2]
	lsls	r0, r3, #2
	adds	r0, r0, r3
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x54]
	mov	r1, sl
	adds	r0, r0, r2
	ldm	r0!, {r2, r4, r6}
	stm	r1!, {r2, r4, r6}
	ldm	r0!, {r4, r6}
	stm	r1!, {r4, r6}
	cmp	r3, #1
	bhi	.L08083B6C
	ldr	r0, [r7, #0x1c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r5
	adds	r1, #0x32
	mov	r2, sl
	ldr	r0, [r2, #4]
	movs	r3, #0x20
	str	r3, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r5
	adds	r0, #0x34
	movs	r1, #0
	str	r1, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
	ldr	r6, [sp, #0xe0]
	ldr	r0, [r6]
	cmp	r0, #0
	bne	.L08083AEC
	add	r4, sp, #0xd4
	adds	r0, r4, #0
	movs	r1, #0x59
	b	.L08083AF4
	.word	0x083ED9FC
	.word	0x080FF084
.L08083AEC:
	mov	r4, sp
	adds	r4, #0xd5
	adds	r0, r4, #0
	movs	r1, #0x5a
.L08083AF4:
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	add	r4, sp, #0x4c
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [sp, #0x4c]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x50]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xb4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xb4
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	add	r0, sp, #0x80
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r6}
	stm	r0!, {r1, r2, r6}
	ldm	r4!, {r3, r6}
	stm	r0!, {r3, r6}
	add	r1, sp, #8
	mov	r2, sb
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r0, [sp, #0x88]
	str	r0, [sp, #0x10]
	ldr	r0, [sp, #0x90]
	str	r0, [sp, #0x14]
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L08083B92
	lsls	r0, r0, #4
	adds	r0, #4
	ldr	r3, [sp, #0xdc]
	adds	r0, r3, r0
	cmp	r0, #0
	beq	.L08083B64
	ldm	r1!, {r2, r4, r6}
	stm	r0!, {r2, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08083B64:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
	b	.L08083B92
.L08083B6C:
	lsls	r1, r3, #3
	adds	r1, r1, r3
	lsls	r1, r1, #0x12
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r5
	adds	r0, #4
	movs	r3, #0xd0
	lsls	r3, r3, #0x10
	adds	r1, r1, r3
	lsrs	r1, r1, #0x10
	movs	r2, #0
	str	r2, [sp]
	movs	r4, #0x20
	str	r4, [sp, #4]
	movs	r2, #0x12
	movs	r3, #2
	bl	func_0804E81C
.L08083B92:
	adds	r5, #0x80
	movs	r6, #2
	add	sb, r6
	ldr	r0, [sp, #0xe0]
	adds	r0, #4
	str	r0, [sp, #0xe0]
	movs	r1, #1
	add	r8, r1
	ldr	r2, [sp, #0xd8]
	ldr	r0, [r2]
	cmp	r8, r0
	bhs	.L08083BAC
	b	.L08083A86
.L08083BAC:
	ldr	r0, [pc, #0x14]
	str	r0, [sp, #0x18]
	mov	r0, sb
	add	sp, #0xe4
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E68
	.size func_080837DC, .-func_080837DC

@ ------------------------------------------------------------
@ func_08083BC8  @ ROM 0x083BC8  (164 bytes, 81 ins)  [Stan: func_08084050 @ 08084050]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08083BC8
	.type func_08083BC8, %function
func_08083BC8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #8
	mov	r8, r0
	movs	r0, #0xb
	mov	ip, r0
	movs	r7, #4
	mov	r4, r8
	adds	r4, #0x20
	mov	r6, r8
	adds	r6, #0x24
	mov	r2, r8
	ldr	r0, [r2, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	adds	r3, r0, #0
	adds	r2, r6, #0
	ldr	r5, [r4]
	cmp	r2, r3
	beq	.L08083BFA
.L08083BF4:
	adds	r2, #0x10
	cmp	r2, r3
	bne	.L08083BF4
.L08083BFA:
	subs	r0, r0, r6
	asrs	r0, r0, #4
	subs	r0, r5, r0
	str	r0, [r4]
	cmp	r1, #9
	beq	.L08083C1C
	cmp	r1, #9
	bgt	.L08083C10
	cmp	r1, #8
	beq	.L08083C16
	b	.L08083C26
.L08083C10:
	cmp	r1, #0xa
	beq	.L08083C22
	b	.L08083C26
.L08083C16:
	movs	r0, #0xb
	mov	ip, r0
	b	.L08083C26
.L08083C1C:
	movs	r1, #0xe
	mov	ip, r1
	b	.L08083C26
.L08083C22:
	movs	r2, #0x11
	mov	ip, r2
.L08083C26:
	mov	r1, ip
	lsls	r0, r1, #3
	add	r0, ip
	lsls	r0, r0, #2
	adds	r4, r0, #0
	adds	r4, #0xd0
	movs	r5, #2
.L08083C34:
	mov	r2, r8
	ldr	r0, [r2, #0x1c]
	ldr	r0, [r0, #0x18]
	lsls	r1, r7, #6
	adds	r0, r0, r1
	adds	r0, #4
	lsls	r1, r4, #0x10
	lsrs	r1, r1, #0x10
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0x12
	movs	r3, #2
	bl	func_0804E81C
	adds	r7, #2
	adds	r4, #0x24
	subs	r5, #1
	cmp	r5, #0
	bge	.L08083C34
	adds	r0, r7, #0
	add	sp, #8
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08083BC8, .-func_08083BC8

@ ------------------------------------------------------------
@ func_08083C6C  @ ROM 0x083C6C  (302 bytes, 49 ins)  [Stan: func_080840F4 @ 080840F4]
@   refs: 0x08083CD4, 0x080FF084, 0x080FF218
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08083C6C
	.type func_08083C6C, %function
func_08083C6C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #0x18
	adds	r7, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x48]
	adds	r6, r7, r0
	ldr	r2, [pc, #0x48]
	mov	r8, r2
	mov	r0, r8
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x7f
	bls	.L08083C90
	movs	r4, #0x7f
.L08083C90:
	adds	r0, r6, #0
	mov	r1, r8
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	lsls	r3, r5, #2
	adds	r1, r3, r5
	lsls	r1, r1, #2
	ldr	r2, [pc, #0x24]
	mov	r0, sp
	adds	r1, r1, r2
	ldm	r1!, {r2, r4, r6}
	stm	r0!, {r2, r4, r6}
	ldm	r1!, {r4, r6}
	stm	r0!, {r4, r6}
	ldr	r6, [sp, #0x10]
	cmp	r5, #0x13
	bhi	.L08083D8C
	ldr	r0, [pc, #0x14]
	adds	r0, r3, r0
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00006170
	.word	0x080FF218
	.word	0x080FF084
	.word	0x08083CD4
	.word	0x08083D24
	.word	0x08083D2C
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D40
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x08083D4A
	.word	0x1C20AC05
	.word	0xE0032159
	.word	0x3415466C
	.word	0x215A1C20
	.word	0xF8FCF78A
	.word	0xF78A1C20
	.word	0x1C06F93B
	.word	0x1C311C38
	.word	0xFB5AF046
	.word	0x4814E020
	.word	0x46B1183C
	.word	0xF04F1C20
	.word	0x1824FAED
	.word	0x217F46A0
	.word	0x2D001A0D
	.word	0x4648D00F
	.word	0xFAE4F04F
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C314640
	.word	0xF04F1C22
	.word	0x4642F9E9
	.word	0x20001911
	.word	0x4C067008
	.word	0x1C381939
	.word	0xFB38F046
.L08083D8C:
	add	sp, #0x18
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00006170
	.size func_08083C6C, .-func_08083C6C

@ ------------------------------------------------------------
@ func_08083DA0  @ ROM 0x083DA0  (688 bytes, 316 ins)  [Stan: func_08084228 @ 08084228]
@   refs: 0x08084064, 0x080E4FC0, 0x080FF084
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08083DA0
	.type func_08083DA0, %function
func_08083DA0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x70
	adds	r6, r0, #0
	bl	func_0800872C
	adds	r0, r6, #0
	bl	func_080C7FC4
	movs	r0, #0
	mov	sl, r0
	mov	r1, sp
	adds	r1, #0x44
	str	r1, [sp, #0x60]
	mov	r2, sp
	adds	r2, #0x48
	str	r2, [sp, #0x64]
	mov	r3, sp
	adds	r3, #0x24
	str	r3, [sp, #0x58]
.L08083DCE:
	mov	r4, sl
	lsls	r1, r4, #2
	add	r1, sl
	lsls	r1, r1, #2
	ldr	r2, [pc, #0xb4]
	add	r0, sp, #0x10
	adds	r1, r1, r2
	ldm	r1!, {r2, r5, r7}
	stm	r0!, {r2, r5, r7}
	ldm	r1!, {r3, r4}
	stm	r0!, {r3, r4}
	mov	r7, sl
	lsls	r5, r7, #3
	add	r5, sl
	lsls	r4, r5, #5
	add	r4, sl
	lsls	r4, r4, #2
	adds	r1, r4, r6
	movs	r0, #0xe4
	lsls	r0, r0, #3
	adds	r1, r1, r0
	add	r0, sp, #0x44
	movs	r2, #0x12
	strh	r2, [r0]
	movs	r7, #2
	ldr	r3, [sp, #0x60]
	strh	r7, [r3, #2]
	ldr	r0, [sp, #0x44]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	adds	r1, r4, r6
	movs	r0, #0xe4
	lsls	r0, r0, #3
	adds	r1, r1, r0
	ldr	r2, [sp, #0x10]
	add	r0, sp, #0x48
	movs	r3, #0x12
	strh	r3, [r0]
	movs	r0, #2
	ldr	r7, [sp, #0x64]
	strh	r0, [r7, #2]
	ldr	r0, [sp, #0x48]
	adds	r1, #4
	str	r2, [sp]
	movs	r2, #0
	str	r2, [sp, #4]
	movs	r3, #1
	str	r3, [sp, #8]
	movs	r3, #0
	bl	func_0804E780
	lsls	r5, r5, #2
	adds	r5, #0xd0
	adds	r0, r6, #0
	bl	func_08008918
	adds	r4, r4, r6
	movs	r7, #0xe4
	lsls	r7, r7, #3
	adds	r4, r4, r7
	adds	r4, #4
	str	r0, [sp, #0x68]
	lsls	r5, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r5, r5, r0
	add	r0, sp, #0x24
	adds	r1, r4, #0
	adds	r2, r5, #0
	movs	r3, #0x90
	lsls	r3, r3, #3
	bl	func_08008F14
	ldr	r2, [sp, #0x68]
	ldr	r1, [r2, #4]
	ldr	r0, [r2, #0xc]
	cmp	r1, r0
	beq	.L08083E90
	cmp	r1, #0
	beq	.L08083E7E
	adds	r0, r1, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08083E7E:
	ldr	r7, [sp, #0x68]
	ldr	r0, [r7, #4]
	adds	r0, #0x10
	str	r0, [r7, #4]
	movs	r0, #1
	add	sl, r0
	b	.L08083F68
	.word	0x080FF084
.L08083E90:
	str	r1, [sp, #0x6c]
	movs	r1, #1
	str	r1, [sp, #0x50]
	ldr	r2, [sp, #0x68]
	ldr	r0, [r2]
	ldr	r3, [sp, #0x6c]
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x4c]
	add	r1, sp, #0x50
	add	r0, sp, #0x4c
	cmp	r4, #1
	bhs	.L08083EAC
	adds	r0, r1, #0
.L08083EAC:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08083ECA
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L08083ECE
	mov	r0, sb
	bl	func_080D3378
	b	.L08083ECE
.L08083ECA:
	movs	r0, #0
	mov	sb, r0
.L08083ECE:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r4, [sp, #0x68]
	ldr	r2, [r4]
	mov	r3, r8
	movs	r5, #1
	add	sl, r5
	ldr	r7, [sp, #0x6c]
	cmp	r2, r7
	beq	.L08083EFC
.L08083EE2:
	cmp	r3, #0
	beq	.L08083EF2
	adds	r0, r3, #0
	adds	r1, r2, #0
	ldm	r1!, {r4, r5, r7}
	stm	r0!, {r4, r5, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08083EF2:
	adds	r2, #0x10
	adds	r3, #0x10
	ldr	r0, [sp, #0x6c]
	cmp	r2, r0
	bne	.L08083EE2
.L08083EFC:
	adds	r4, r3, #0
	ldr	r0, [sp, #0x50]
	cmp	r0, #1
	bne	.L08083F18
	cmp	r4, #0
	beq	.L08083F14
	adds	r0, r4, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r2, r3, r5}
	stm	r0!, {r2, r3, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L08083F14:
	adds	r4, #0x10
	b	.L08083F40
.L08083F18:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L08083F3E
.L08083F20:
	cmp	r2, #0
	beq	.L08083F30
	adds	r0, r2, #0
	ldr	r1, [sp, #0x58]
	ldm	r1!, {r3, r4, r7}
	stm	r0!, {r3, r4, r7}
	ldr	r1, [r1]
	str	r1, [r0]
.L08083F30:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	ip, r5
	adds	r2, #0x10
	mov	r7, ip
	cmp	r7, #0
	bne	.L08083F20
.L08083F3E:
	adds	r4, r2, #0
.L08083F40:
	ldr	r0, [sp, #0x68]
	ldr	r2, [r0, #4]
	ldr	r0, [r0]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L08083F52
.L08083F4C:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08083F4C
.L08083F52:
	cmp	r0, #0
	beq	.L08083F5A
	bl	func_080CFAE4
.L08083F5A:
	mov	r0, sb
	add	r0, r8
	mov	r1, r8
	ldr	r2, [sp, #0x68]
	str	r1, [r2]
	str	r4, [r2, #4]
	str	r0, [r2, #0xc]
.L08083F68:
	mov	r3, sl
	cmp	r3, #0x13
	bhi	.L08083F70
	b	.L08083DCE
.L08083F70:
	adds	r0, r6, #0
	bl	func_080837DC
	adds	r7, r0, #0
	ldr	r0, [r6, #0x1c]
	movs	r4, #0xc
	ldrsh	r1, [r6, r4]
	bl	func_080758E4
	ldr	r0, [r6, #0x1c]
	adds	r1, r7, #0
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [r6, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r6
	movs	r5, #0xaa
	lsls	r5, r5, #2
	adds	r0, r0, r5
	ldr	r1, [r0]
	adds	r0, r6, #0
	bl	func_08083C6C
	adds	r0, r6, #0
	bl	func_08008920
	add	r1, sp, #0x10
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
	ldr	r0, [pc, #0x84]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0x10]
	ldr	r1, [pc, #0x78]
	adds	r0, r5, #0
	movs	r2, #1
	movs	r3, #1
	bl	func_08009354
	adds	r0, r6, #0
	bl	func_08008948
	ldr	r2, [r0, #8]
	ldr	r1, [sp, #0x10]
	ldr	r2, [r2, #0x10]
	bl	func_080D30CC
	movs	r7, #0
	str	r7, [sp, #0x5c]
	ldr	r0, [r6, #8]
	adds	r0, #0x14
	bl	func_08009B00
	ldr	r1, [pc, #0x54]
	cmp	r0, r1
	bne	.L08084010
	ldr	r0, [pc, #0x50]
	adds	r1, r6, r0
	movs	r0, #1
	strb	r0, [r1]
.L08084010:
	adds	r0, r6, #0
	bl	func_080087D0
	adds	r0, r6, #0
	bl	func_080088C0
	ldr	r3, [sp, #0x10]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0808402C
	bl	func_08085040
.L0808402C:
	ldr	r1, [sp, #0x5c]
	cmp	r1, #0
	beq	.L08084036
	bl	func_08085050
.L08084036:
	movs	r2, #0xe1
	lsls	r2, r2, #3
	adds	r0, r6, r2
	ldr	r0, [r0]
	cmp	r0, #0xb
	bls	.L08084046
	bl	func_08085040
.L08084046:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x14]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x000003E7
	.word	0x000061F0
	.word	0x08084064
	.word	0x08084094
	.word	0x0808485C
	.word	0x08084A9C
	.word	0x08084C88
	.word	0x08084C60
	.word	0x08084CB0
	.word	0x08084D0E
	.word	0x08084D88
	.word	0x08084EA8
	.word	0x08084EEC
	.word	0x08084FCC
	.word	0x08084FFC
	.word	0x69316970
	.word	0xD0084288
	.word	0x19800088
	.word	0x009B23AA
	.word	0x680118C0
	.word	0xF7FF1C30
	.word	0x6930FDDF
	.word	0x24A96170
	.word	0x193500A4
	.word	0x1C306829
	.word	0xFCB6F044
	.word	0x19F04F0F
	.word	0x28007800
	.word	0xE39BD100
	.word	0x6930AC05
	.word	0x30040080
	.word	0x68031828
	.word	0x46800098
	.word	0x008918C1
	.word	0x1C204A08
	.word	0xC9A41889
	.word	0xC924C0A4
	.word	0x46A2C024
	.word	0xD9012B0A
	.word	0xFFA4F000
	.word	0x44404803
	.word	0x46876800
	.word	0x000006A1
	.word	0x080FF084
	.word	0x0808410C
	.word	0x08084138
	.word	0x08084220
	.word	0x08084454
	.word	0x08084454
	.word	0x08084454
	.word	0x08084454
	.word	0x08084454
	.word	0x08084454
	.word	0x0808451C
	.word	0x08084610
	.word	0x08084704
	.word	0x4F0D68B1
	.word	0x680219C8
	.word	0x46542300
	.word	0x42826860
	.word	0x2301D200
	.word	0x2B004699
	.word	0x4908D012
	.word	0xF0461C30
	.word	0x25D2F92B
	.word	0x197000AD
	.word	0xF7CC21AC
	.word	0x27E1FD3B
	.word	0x19F100FF
	.word	0x0000E2DF
	.word	0x00001AA8
	.word	0x080FF238
	.word	0x30141C08
	.word	0xFCC0F785
	.word	0x42884903
	.word	0x4903D908
	.word	0xF0461C30
	.word	0xE2CBF911
	.word	0x000003E6
	.word	0x080FF250
	.word	0x301468B0
	.word	0xFCB0F785
	.word	0x1A0A491B
	.word	0x1870491B
	.word	0x68594653
	.word	0xF0452305
	.word	0x24E1FF79
	.word	0x193100E4
	.word	0x60082002
	.word	0x301468B0
	.word	0xFC9EF785
	.word	0x2207A90D
	.word	0xFBE0F7CA
	.word	0x19704D12
	.word	0x7007464F
	.word	0x48111C07
	.word	0x1C384682
	.word	0xF8A8F04F
	.word	0x46881839
	.word	0x1A0D2163
	.word	0xD1002D00
	.word	0x4650E0D1
	.word	0xF89EF04F
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46514640
	.word	0xF04E1C22
	.word	0x4642FFA3
	.word	0x464B1910
	.word	0x0000E0C0
	.word	0x000003E7
	.word	0x00000684
	.word	0x000006A4
	.word	0x080FF27C
	.word	0x4C0668B1
	.word	0x68021908
	.word	0x46552300
	.word	0x42826868
	.word	0x2301D200
	.word	0xD0052B00
	.word	0xE26C4901
	.word	0x00001AA8
	.word	0x080FF238
	.word	0x46902200
	.word	0x46994B1A
	.word	0xF78B18C8
	.word	0x1C07FA85
	.word	0x4C1868B0
	.word	0xF78A1900
	.word	0x0600FF89
	.word	0x42410E00
	.word	0x0FCD4301
	.word	0x21FA68B0
	.word	0x18400049
	.word	0xFEE6F787
	.word	0xD0092800
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFEDEF787
	.word	0xF787215A
	.word	0x4680FB33
	.word	0x46431978
	.word	0x2A0018C2
	.word	0x4909D114
	.word	0xF0461C30
	.word	0x24D2F889
	.word	0x193000A4
	.word	0xF7CC21AC
	.word	0x25E1FC99
	.word	0x197100ED
	.word	0x0000E23D
	.word	0x00001C38
	.word	0x00001C2C
	.word	0x080FF288
	.word	0x19F04F5F
	.word	0x68594653
	.word	0xF0452305
	.word	0x25E1FEEB
	.word	0x197100ED
	.word	0x60082002
	.word	0x46B82700
	.word	0x444868B0
	.word	0xF78B215A
	.word	0x1C05FA7F
	.word	0x190068B0
	.word	0xFF40F78A
	.word	0x28000600
	.word	0x68B0D112
	.word	0xF78A1900
	.word	0x2801FF73
	.word	0x68B0D10C
	.word	0xF78A1900
	.word	0x1C01FF97
	.word	0x7001A815
	.word	0xFE10F789
	.word	0xD101285A
	.word	0x46802001
	.word	0x21FA68B0
	.word	0x18400049
	.word	0xFE8CF787
	.word	0xD0092800
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFE84F787
	.word	0xF787215A
	.word	0x1C07FB0B
	.word	0x18E84643
	.word	0xA90D19C0
	.word	0xF7CA2207
	.word	0x4C3DFB1F
	.word	0x25001930
	.word	0x465746AA
	.word	0x1C077007
	.word	0x4681483A
	.word	0xF04E1C38
	.word	0x1839FFE5
	.word	0x21634688
	.word	0x2D001A0D
	.word	0x4648D00F
	.word	0xFFDCF04E
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46494640
	.word	0xF04E1C22
	.word	0x4642FEE1
	.word	0x46531910
	.word	0x482E7003
	.word	0x46816800
	.word	0xF04E1C38
	.word	0x183CFFC9
	.word	0x216346A0
	.word	0x2D001A0D
	.word	0x4648D00F
	.word	0xFFC0F04E
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46494640
	.word	0xF04E1C22
	.word	0x4645FEC5
	.word	0x20001929
	.word	0x1C387008
	.word	0xFFB0F04E
	.word	0x46881839
	.word	0x1A0D2163
	.word	0xD00F2D00
	.word	0xF04EA80D
	.word	0x1C04FFA7
	.word	0xD90042AC
	.word	0x46401C2C
	.word	0x1C22A90D
	.word	0xFEACF04E
	.word	0x19114642
	.word	0x70082000
	.word	0x68004814
	.word	0x1C384680
	.word	0xFF94F04E
	.word	0x2163183F
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xFF8CF04E
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C38
	.word	0xF04E1C22
	.word	0x1939FE91
	.word	0x70082000
	.word	0x18F14B04
	.word	0xF0451C30
	.word	0xF000FFE1
	.word	0x0000FE01
	.word	0x00000684
	.word	0x000006A4
	.word	0x080FF2B0
	.word	0x08118A10
	.word	0x081189FC
	.word	0x4C0A68B0
	.word	0xF01A1900
	.word	0x2800F8A1
	.word	0x4908D012
	.word	0xF0451C30
	.word	0x25D2FFA3
	.word	0x197000AD
	.word	0xF7CC21AC
	.word	0x27E1FBB3
	.word	0x19F100FF
	.word	0x0000E157
	.word	0x00001F64
	.word	0x080FF2C0
	.word	0x4A0C68B1
	.word	0x68021888
	.word	0x46542300
	.word	0x42826860
	.word	0x2301D200
	.word	0xD0112B00
	.word	0x1C304907
	.word	0xFF84F045
	.word	0x00AD25D2
	.word	0x21AC1970
	.word	0xFB94F7CC
	.word	0x00FF27E1
	.word	0xE13819F1
	.word	0x00001AA8
	.word	0x080FF238
	.word	0x30141C08
	.word	0xFB1AF785
	.word	0x68914652
	.word	0xD20F4288
	.word	0x1C304906
	.word	0xFF6AF045
	.word	0x009B23D2
	.word	0x21AC18F0
	.word	0xFB7AF7CC
	.word	0x00E424E1
	.word	0xE11E1931
	.word	0x080FF30C
	.word	0x1C304908
	.word	0xFF5AF045
	.word	0x00AD25D2
	.word	0x21AC1970
	.word	0xFB6AF7CC
	.word	0x00FF27E1
	.word	0x200619F1
	.word	0xF0006008
	.word	0x0000FD95
	.word	0x080FF328
	.word	0x490A68B0
	.word	0xF01A1840
	.word	0x1C04F83D
	.word	0xD0112C00
	.word	0x1C304907
	.word	0xFF3EF045
	.word	0x009222D2
	.word	0x21AC18B0
	.word	0xFB4EF7CC
	.word	0x00DB23E1
	.word	0xE0F218F1
	.word	0x00001F64
	.word	0x080FF2C0
	.word	0xF7F169F0
	.word	0x1C30FA6D
	.word	0xF7FF2108
	.word	0x1C07FB35
	.word	0x24C981B4
	.word	0x193100E4
	.word	0x60082028
	.word	0x250C69F0
	.word	0xF7F15F71
	.word	0x69F0FA4F
	.word	0x31081C39
	.word	0x140904C9
	.word	0xFA7EF7F1
	.word	0x00FF27E2
	.word	0x482019F2
	.word	0x68101831
	.word	0x30040080
	.word	0x1A401810
	.word	0x68111080
	.word	0x60101A08
	.word	0x1C11230B
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6003D000
	.word	0x30016810
	.word	0x220C6010
	.word	0x00DB23E2
	.word	0x680818F1
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x220D6008
	.word	0x00E424E2
	.word	0x68081931
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x20006008
	.word	0x38016130
	.word	0x25E16170
	.word	0x197100ED
	.word	0x0000E0F6
	.word	0x00000714
	.word	0x4F0A68B0
	.word	0xF01919C0
	.word	0x1C04FFC3
	.word	0xD0112C00
	.word	0x1C304907
	.word	0xFEC4F045
	.word	0x008921D2
	.word	0x21AC1870
	.word	0xFAD4F7CC
	.word	0x00D222E1
	.word	0xE07818B1
	.word	0x00001F64
	.word	0x080FF2C0
	.word	0xF7F169F0
	.word	0x1C30F9F3
	.word	0xF7FF2109
	.word	0x1C07FABB
	.word	0x23C981B4
	.word	0x18F100DB
	.word	0x60082028
	.word	0x240C69F0
	.word	0xF7F15F31
	.word	0x69F0F9D5
	.word	0x31081C39
	.word	0x140904C9
	.word	0xFA04F7F1
	.word	0x00ED25E2
	.word	0x4F201972
	.word	0x681019F1
	.word	0x30040080
	.word	0x1A401810
	.word	0x68111080
	.word	0x60101A08
	.word	0x1C11230E
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6003D000
	.word	0x30016810
	.word	0x220F6010
	.word	0x00C020E2
	.word	0x68081831
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x22106008
	.word	0x00DB23E2
	.word	0x680818F1
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x20006008
	.word	0x38016130
	.word	0x24E16170
	.word	0x193100E4
	.word	0x0000E07C
	.word	0x00000714
	.word	0x4D0C68B0
	.word	0xF0191940
	.word	0x1C04FF49
	.word	0xD0152C00
	.word	0x1C304909
	.word	0xFE4AF045
	.word	0x00BF27D2
	.word	0x21AC19F0
	.word	0xFA5AF7CC
	.word	0x00C020E1
	.word	0x20031831
	.word	0xF0006008
	.word	0x0000FC85
	.word	0x00001F64
	.word	0x080FF2C0
	.word	0xF7F169F0
	.word	0x1C30F975
	.word	0xF7FF210A
	.word	0x1C07FA3D
	.word	0x22C981B4
	.word	0x18B100D2
	.word	0x60082028
	.word	0x230C69F0
	.word	0xF7F15EF1
	.word	0x69F0F957
	.word	0x31081C39
	.word	0x140904C9
	.word	0xF986F7F1
	.word	0x00E424E2
	.word	0x4D211932
	.word	0x68101971
	.word	0x30040080
	.word	0x1A401810
	.word	0x68111080
	.word	0x60101A08
	.word	0x1C112311
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6003D000
	.word	0x30016810
	.word	0x22126010
	.word	0x00FF27E2
	.word	0x680819F1
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x22136008
	.word	0x00C020E2
	.word	0x68081831
	.word	0xD8082802
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x20006008
	.word	0x38016130
	.word	0x22E16170
	.word	0x18B100D2
	.word	0x60082001
	.word	0xFC20F000
	.word	0x00000714
	.word	0xF7841C30
	.word	0x2102F865
	.word	0x28004008
	.word	0xF000D101
	.word	0x4B05FC15
	.word	0x780018F0
	.word	0xD0092800
	.word	0x1C304903
	.word	0xFDC4F045
	.word	0x0000E008
	.word	0x0000070C
	.word	0x080FF35C
	.word	0x1C304908
	.word	0xFDBAF045
	.word	0x00A424D2
	.word	0x21AC1930
	.word	0xF9CAF7CC
	.word	0x00ED25E1
	.word	0x200B1971
	.word	0xF0006008
	.word	0x0000FBF5
	.word	0x080FF378
	.word	0x69316970
	.word	0xD0074288
	.word	0x19800088
	.word	0x19C04F11
	.word	0x1C306801
	.word	0xF9FCF7FF
	.word	0x61706930
	.word	0x00C020E2
	.word	0x68291835
	.word	0xF0441C30
	.word	0x490BF8D3
	.word	0x78041870
	.word	0xD1002C00
	.word	0x2400E0DE
	.word	0x00806930
	.word	0x18283004
	.word	0x380B6800
	.word	0xD8642808
	.word	0x49040080
	.word	0x68001840
	.word	0x00004687
	.word	0x00000714
	.word	0x000006A1
	.word	0x080848BC
	.word	0x080848E0
	.word	0x080848EE
	.word	0x080848FC
	.word	0x0808490A
	.word	0x08084918
	.word	0x08084926
	.word	0x08084938
	.word	0x0808494A
	.word	0x0808495C
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFB30F787
	.word	0x68B0E02A
	.word	0x005B23FA
	.word	0xF78718C0
	.word	0xE02CFB29
	.word	0x25FA68B0
	.word	0x1940006D
	.word	0xFB22F787
	.word	0x68B0E013
	.word	0x007F27FA
	.word	0xF78719C0
	.word	0xE015FB23
	.word	0x21FA68B0
	.word	0x18400049
	.word	0xFB1CF787
	.word	0x68B0E017
	.word	0x005222FA
	.word	0xF7871880
	.word	0x2802FB15
	.word	0xE01CD11B
	.word	0x23FA68B0
	.word	0x18C0005B
	.word	0xFB08F787
	.word	0xD1122800
	.word	0x68B0E013
	.word	0x006D25FA
	.word	0xF7871940
	.word	0x2801FAFF
	.word	0xE00AD109
	.word	0x27FA68B0
	.word	0x19C0007F
	.word	0xFAF6F787
	.word	0xD1002802
	.word	0x2C002401
	.word	0x4907D010
	.word	0xF0451C30
	.word	0x21D2FD1B
	.word	0x18700089
	.word	0xF7CC21AC
	.word	0x22E1F92B
	.word	0x18B100D2
	.word	0x0000E048
	.word	0x080FF390
	.word	0x6930AC05
	.word	0x19800080
	.word	0x18C04B12
	.word	0x00816800
	.word	0x00891809
	.word	0x1C204A10
	.word	0xC9A41889
	.word	0xC928C0A4
	.word	0x68B1C028
	.word	0x19C84F0D
	.word	0x23006802
	.word	0x42826860
	.word	0x2301D200
	.word	0xD0152B00
	.word	0x1C304909
	.word	0xFCEEF045
	.word	0x008921D2
	.word	0x21AC1870
	.word	0xF8FEF7CC
	.word	0x00D222E1
	.word	0xE01B18B1
	.word	0x00000714
	.word	0x080FF084
	.word	0x00001AA8
	.word	0x080FF238
	.word	0x30141C08
	.word	0xF880F785
	.word	0x428868A1
	.word	0x4908D212
	.word	0xF0451C30
	.word	0x23D2FCD1
	.word	0x18F0009B
	.word	0xF7CC21AC
	.word	0x24E1F8E1
	.word	0x193100E4
	.word	0x60082004
	.word	0x0000E30C
	.word	0x080FF30C
	.word	0x1C304907
	.word	0xFCBEF045
	.word	0x00AD25D2
	.word	0x21AC1970
	.word	0xF8CEF7CC
	.word	0x00FF27E1
	.word	0x200819F1
	.word	0xE2F96008
	.word	0x080FF328
	.word	0xF7831C30
	.word	0x2102FF3F
	.word	0x28004008
	.word	0xE2EFD100
	.word	0xF7F069F0
	.word	0x1C30FFE5
	.word	0xFEB8F7FE
	.word	0x81B41C07
	.word	0x00C020C9
	.word	0x20281831
	.word	0x69F06008
	.word	0x5EB1220C
	.word	0xFFC8F7F0
	.word	0x1C3969F0
	.word	0x04C93108
	.word	0xF7F01409
	.word	0x23E1FFF7
	.word	0x18F000DB
	.word	0xE1336004
	.word	0xF7831C30
	.word	0x1C04FF19
	.word	0x40042001
	.word	0xD1002C00
	.word	0x4C18E0B0
	.word	0x69471930
	.word	0xF0452501
	.word	0xA805FC25
	.word	0x21A94680
	.word	0x19890089
	.word	0x69304689
	.word	0x30040080
	.word	0x68004448
	.word	0x18090081
	.word	0x4A0F0089
	.word	0x18894640
	.word	0xC01CC91C
	.word	0xC00CC90C
	.word	0x4C0C68B0
	.word	0x46421900
	.word	0x43796851
	.word	0xFE02F015
	.word	0xF0431C30
	.word	0x6930FA3D
	.word	0x30040080
	.word	0x181C464B
	.word	0x2C006824
	.word	0x2C01D008
	.word	0xE055D010
	.word	0x00000684
	.word	0x080FF084
	.word	0x00001AA8
	.word	0x301468B0
	.word	0xF7851C39
	.word	0x4901F825
	.word	0x0000E03D
	.word	0x080FF3AC
	.word	0x4C1968B0
	.word	0xF78A1900
	.word	0x0600FB1B
	.word	0xD00E2800
	.word	0x4D1568B4
	.word	0x466D1964
	.word	0x1C283555
	.word	0xF789215A
	.word	0x7829F9EF
	.word	0xF78A1C20
	.word	0x3F01FC37
	.word	0x2F002500
	.word	0x68B0D028
	.word	0x1840490D
	.word	0x1C3A215A
	.word	0xF91AF78B
	.word	0x42A71C04
	.word	0x2500D900
	.word	0xD01B2C00
	.word	0x22FA68B0
	.word	0x18800052
	.word	0xFA5CF787
	.word	0x1C22215A
	.word	0xFF7CF786
	.word	0xD0072D00
	.word	0xE0064902
	.word	0x00001C2C
	.word	0x00001C38
	.word	0x080FF3E0
	.word	0x1C304902
	.word	0xFC02F045
	.word	0x0000E006
	.word	0x080FF430
	.word	0x1C304912
	.word	0xFBFAF045
	.word	0x18F04B11
	.word	0x70052501
	.word	0x00A424D2
	.word	0x21AC1930
	.word	0xF806F7CC
	.word	0x00FF27E1
	.word	0x200A19F4
	.word	0x68B06020
	.word	0xF7843014
	.word	0x4909FF8F
	.word	0xD0004288
	.word	0x4808E22A
	.word	0x78081831
	.word	0xD0002800
	.word	0x700DE224
	.word	0x60202005
	.word	0x0000E220
	.word	0x080FF480
	.word	0x0000070C
	.word	0x000003E7
	.word	0x000061F0
	.word	0xF7831C30
	.word	0x2102FE5F
	.word	0x28004008
	.word	0x4909D014
	.word	0xF0451870
	.word	0x22E1FB6F
	.word	0x18B000D2
	.word	0x69306004
	.word	0x19800080
	.word	0x009B23AA
	.word	0x680118C0
	.word	0xF7FF1C30
	.word	0xE1FDF815
	.word	0x00000684
	.word	0x19314C04
	.word	0x28007A08
	.word	0xE1F5D100
	.word	0xF0451C08
	.word	0xE1F1FAA1
	.word	0x00000684
	.word	0x00AD25D4
	.word	0x68001970
	.word	0xD0002803
	.word	0x27D2E1E8
	.word	0x19F000BF
	.word	0xFFB8F7CB
	.word	0x00C020E1
	.word	0x20011831
	.word	0x38026008
	.word	0xE1DB6170
	.word	0x008921D4
	.word	0x68001870
	.word	0xD0002803
	.word	0x22D2E1D4
	.word	0x18B00092
	.word	0xFFA4F7CB
	.word	0x00DB23E1
	.word	0x200018F1
	.word	0x38016008
	.word	0xE1C76170
	.word	0x00A424D4
	.word	0x68001930
	.word	0xD0002803
	.word	0x25D2E1C0
	.word	0x197000AD
	.word	0xFF90F7CB
	.word	0x00FF27E1
	.word	0x240019F0
	.word	0x69F06004
	.word	0xFEACF7F0
	.word	0xF7FE1C30
	.word	0x1C07FD7F
	.word	0x20C981B4
	.word	0x183100C0
	.word	0x60082028
	.word	0x220C69F0
	.word	0xF7F05EB1
	.word	0x69F0FE8F
	.word	0x31081C39
	.word	0x140904C9
	.word	0xFEBEF7F0
	.word	0x20016134
	.word	0x61704240
	.word	0x23D4E198
	.word	0x18F0009B
	.word	0x28036800
	.word	0xE191D000
	.word	0x00AD25D2
	.word	0x1C201974
	.word	0xFF60F7CB
	.word	0x00806930
	.word	0x27AA1980
	.word	0x19C000BF
	.word	0x28076800
	.word	0x4906D110
	.word	0x20004A06
	.word	0x90019000
	.word	0x90039002
	.word	0x23001C20
	.word	0xFF24F7CB
	.word	0x0000E00F
	.word	0x080FF490
	.word	0x080FF498
	.word	0x4A094908
	.word	0x90002000
	.word	0x90029001
	.word	0x1C209003
	.word	0xF7CB2300
	.word	0x20E1FF13
	.word	0x183100C0
	.word	0x60082007
	.word	0x0000E160
	.word	0x080FF4A4
	.word	0x080FF4B0
	.word	0x008921D4
	.word	0x68001870
	.word	0xD0002803
	.word	0x22D2E154
	.word	0x19920092
	.word	0x46484691
	.word	0xFEECF7CB
	.word	0x28014682
	.word	0x2802D002
	.word	0xE147D06C
	.word	0x6930AC05
	.word	0x19800080
	.word	0x009B23AA
	.word	0x680018C0
	.word	0x18090081
	.word	0x4A2A0089
	.word	0x18891C20
	.word	0xC0A4C9A4
	.word	0xC028C928
	.word	0x4F2768B0
	.word	0x68E119C0
	.word	0xFC00F019
	.word	0x492568B0
	.word	0x68611840
	.word	0xFC86F015
	.word	0xF0431C30
	.word	0x68B0F8C1
	.word	0x68A13014
	.word	0xFEDCF784
	.word	0x19924A1F
	.word	0x78104690
	.word	0xD0202800
	.word	0xF7F069F0
	.word	0x1C30FE11
	.word	0xFCE4F7FE
	.word	0x25001C07
	.word	0x81B42400
	.word	0x00DB23C9
	.word	0x202818F1
	.word	0x69F06008
	.word	0x5EB1220C
	.word	0xFDF2F7F0
	.word	0x1C3969F0
	.word	0x04C93108
	.word	0xF7F01409
	.word	0x6134FE21
	.word	0x42402001
	.word	0x46436170
	.word	0x490D701D
	.word	0xF0451C30
	.word	0x4648FAAF
	.word	0xF7CB21AD
	.word	0x24E1FEC1
	.word	0x193100E4
	.word	0x6008200A
	.word	0x19704D07
	.word	0x70074657
	.word	0x0000E0E8
	.word	0x080FF084
	.word	0x00001F64
	.word	0x00001AA8
	.word	0x000061F0
	.word	0x080FF4BC
	.word	0x0000070C
	.word	0x1C304906
	.word	0xFA90F045
	.word	0x21AC4648
	.word	0xFEA2F7CB
	.word	0x00C020E1
	.word	0x200A1831
	.word	0xE0CD6008
	.word	0x080FF378
	.word	0x008921D4
	.word	0x68001870
	.word	0xD0002803
	.word	0x22D2E0C4
	.word	0x18B40092
	.word	0xF7CB1C20
	.word	0x4908FE93
	.word	0x20004A08
	.word	0x90019000
	.word	0x90039002
	.word	0x23001C20
	.word	0xFE60F7CB
	.word	0x00DB23E1
	.word	0x200918F1
	.word	0xE0AD6008
	.word	0x080FF4A4
	.word	0x080FF4B0
	.word	0x00A424D4
	.word	0x68001930
	.word	0xD0002803
	.word	0x27D2E0A2
	.word	0x19F500BF
	.word	0xF7CB1C28
	.word	0x4680FE3B
	.word	0xD0022801
	.word	0xD04D2802
	.word	0xAC05E096
	.word	0x00806930
	.word	0x491D1980
	.word	0x68001840
	.word	0x18090081
	.word	0x4A1B0089
	.word	0x18891C20
	.word	0xC08CC98C
	.word	0xC00CC90C
	.word	0x4F1868B0
	.word	0x68E119C0
	.word	0xFB50F019
	.word	0x491668B0
	.word	0x68611840
	.word	0xFBD6F015
	.word	0xF0431C30
	.word	0x68B0F811
	.word	0x68A13014
	.word	0xFE2CF784
	.word	0x18B14A10
	.word	0x28007808
	.word	0x2000D001
	.word	0x490E7008
	.word	0xF0451C30
	.word	0x1C28FA1F
	.word	0xF7CB21AD
	.word	0x23E1FE31
	.word	0x18F100DB
	.word	0x60082005
	.word	0x19304C08
	.word	0x70054645
	.word	0x0000E058
	.word	0x00000714
	.word	0x080FF084
	.word	0x00001F64
	.word	0x00001AA8
	.word	0x000061F0
	.word	0x080FF4BC
	.word	0x0000070C
	.word	0x1C304906
	.word	0xF9FEF045
	.word	0x21AC1C28
	.word	0xFE10F7CB
	.word	0x00FF27E1
	.word	0x200519F1
	.word	0xE03B6008
	.word	0x080FF378
	.word	0x008921D4
	.word	0x68041870
	.word	0xD1332C03
	.word	0x1C304907
	.word	0xF9E8F045
	.word	0x009222D2
	.word	0x21AC18B0
	.word	0xFDF8F7CB
	.word	0x00DB23E1
	.word	0x600418F0
	.word	0x0000E024
	.word	0x080FF4E8
	.word	0x00A424D4
	.word	0x68001930
	.word	0xD11B2803
	.word	0x68119A04
	.word	0x43084248
	.word	0x29000FC1
	.word	0x25E1D114
	.word	0x197000ED
	.word	0x27016001
	.word	0x490A9717
	.word	0x300C1C10
	.word	0x23012201
	.word	0xF9A8F784
	.word	0xF7831C30
	.word	0x6882FC89
	.word	0x69129904
	.word	0xF846F04E
	.word	0xF0441C30
	.word	0xF7FEF845
	.word	0x0000FFE3
	.word	0x00000889
	.size func_08083DA0, .-func_08083DA0

@ ------------------------------------------------------------
@ func_08085050  @ ROM 0x085050  (28 bytes, 13 ins)  [Stan: sub_080854D8 @ 080854D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08085050
	.type func_08085050, %function
func_08085050:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x70
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08085050, .-func_08085050

@ ------------------------------------------------------------
@ func_0808506C  @ ROM 0x08506C  (42 bytes, 19 ins)  [Stan: func_080854F4 @ 080854F4]
@   refs: 0x080E7150
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808506C
	.type func_0808506C, %function
func_0808506C:
	push	{r4, r5, r6, lr}
	adds	r4, r0, #0
	adds	r6, r1, #0
	adds	r5, r2, #0
	ldr	r0, [pc, #0x20]
	str	r0, [r4]
	ldr	r0, [pc, #0x20]
	bl	func_080005D4
	adds	r1, r5, #0
	bl	func_0808374C
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7150
	.word	0x000061F4
	.size func_0808506C, .-func_0808506C

@ ------------------------------------------------------------
@ func_080850A0  @ ROM 0x0850A0  (60 bytes, 27 ins)  [Stan: func_08085528 @ 08085528]
@   refs: 0x080E7150
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080850A0
	.type func_080850A0, %function
func_080850A0:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L080850BC
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080850BC:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L080850CE
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L080850CE:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7150
	.size func_080850A0, .-func_080850A0

@ ------------------------------------------------------------
@ func_080850E0  @ ROM 0x0850E0  (28 bytes, 13 ins)  [Stan: func_08085568 @ 08085568]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080850E0
	.type func_080850E0, %function
func_080850E0:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_08083DA0
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_080850E0, .-func_080850E0

@ ------------------------------------------------------------
@ func_080850FC  @ ROM 0x0850FC  (148 bytes, 67 ins)  [Stan: func_08085584 @ 08085584]
@   refs: 0x080E7160, 0x080FF618
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080850FC
	.type func_080850FC, %function
func_080850FC:
	push	{r4, r5, r6, r7, lr}
	adds	r5, r0, #0
	adds	r4, r2, #0
	bl	func_080C797C
	ldr	r0, [pc, #0x14]
	str	r0, [r5, #4]
	ldr	r0, [pc, #0x14]
	adds	r1, r5, r0
	cmp	r4, #0
	beq	.L0808512A
	cmp	r4, #1
	beq	.L08085124
	movs	r0, #6
	str	r0, [r1]
	b	.L0808512C
	.word	0x080E7160
	.word	0x000006A4
.L08085124:
	movs	r0, #5
	str	r0, [r1]
	b	.L0808512C
.L0808512A:
	str	r4, [r1]
.L0808512C:
	movs	r1, #0xd5
	lsls	r1, r1, #3
	adds	r0, r5, r1
	movs	r1, #0
	strb	r1, [r0]
	ldr	r2, [pc, #0x58]
	adds	r0, r5, r2
	str	r1, [r0]
	movs	r0, #0x10
	ldr	r7, [pc, #0x54]
	subs	r1, #1
.L08085142:
	subs	r0, #1
	cmp	r0, r1
	bne	.L08085142
	ldr	r0, [pc, #0x4c]
	adds	r6, r5, r0
	adds	r0, r7, #0
	bl	func_080D3330
	adds	r4, r0, #0
	cmp	r4, #0x7f
	bls	.L0808515A
	movs	r4, #0x7f
.L0808515A:
	adds	r0, r6, #0
	adds	r1, r7, #0
	adds	r2, r4, #0
	bl	func_080D314C
	adds	r1, r6, r4
	movs	r0, #0
	strb	r0, [r1]
	ldr	r2, [pc, #0x30]
	adds	r1, r5, r2
	movs	r0, #0
	strb	r0, [r1]
	ldr	r1, [pc, #0x2c]
	adds	r0, r5, r1
	movs	r1, #0xf
	movs	r3, #0
	movs	r2, #1
	rsbs	r2, r2, #0
.L0808517E:
	strb	r3, [r0, #4]
	adds	r0, #0x84
	subs	r1, #1
	cmp	r1, r2
	bne	.L0808517E
	adds	r0, r5, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x0000072C
	.word	0x080FF618
	.word	0x00003AB4
	.word	0x00003B34
	.word	0x00003B98
	.size func_080850FC, .-func_080850FC

@ ------------------------------------------------------------
@ func_080851A4  @ ROM 0x0851A4  (14 bytes, 6 ins)  [Stan: func_0808562C @ 0808562C]
@   refs: 0x080E7160
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080851A4
	.type func_080851A4, %function
func_080851A4:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080C7D84
	pop	{r0}
	bx	r0
	.word	0x080E7160
	.size func_080851A4, .-func_080851A4

@ ------------------------------------------------------------
@ func_080851B8  @ ROM 0x0851B8  (550 bytes, 259 ins)  [Stan: func_08085640 @ 08085640]
@   refs: 0x080E4E68, 0x080FF53C, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080851B8
	.type func_080851B8, %function
func_080851B8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xec
	adds	r6, r0, #0
	movs	r0, #4
	str	r0, [sp, #0xd8]
	adds	r3, r6, #0
	adds	r3, #0x20
	adds	r5, r6, #0
	adds	r5, #0x24
	ldr	r0, [r6, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r3, r0
	adds	r2, r0, #0
	adds	r1, r5, #0
	ldr	r4, [r3]
	cmp	r1, r2
	beq	.L080851EA
.L080851E4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080851E4
.L080851EA:
	subs	r0, r0, r5
	asrs	r0, r0, #4
	subs	r0, r4, r0
	str	r0, [r3]
	movs	r1, #0
	str	r1, [sp, #0xdc]
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r0, r6, r2
	ldr	r0, [r0]
	cmp	r1, r0
	blo	.L08085204
	b	.L080853CC
.L08085204:
	mov	r3, sp
	adds	r3, #0x1c
	str	r3, [sp, #0xe4]
	movs	r5, #0
	movs	r4, #4
	str	r4, [sp, #0xe8]
.L08085210:
	movs	r7, #0xa9
	lsls	r7, r7, #2
	adds	r0, r6, r7
	ldr	r1, [sp, #0xe8]
	adds	r0, r0, r1
	ldr	r3, [r0]
	lsls	r1, r3, #2
	adds	r1, r1, r3
	lsls	r1, r1, #2
	ldr	r2, [pc, #0xa0]
	add	r0, sp, #8
	adds	r1, r1, r2
	ldm	r1!, {r2, r4, r7}
	stm	r0!, {r2, r4, r7}
	ldm	r1!, {r2, r4}
	stm	r0!, {r2, r4}
	lsls	r0, r3, #1
	adds	r0, r0, r3
	lsls	r0, r0, #3
	adds	r0, #0xd0
	str	r0, [sp, #0xe0]
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	beq	.L08085246
	cmp	r0, #2
	beq	.L08085246
	b	.L0808534E
.L08085246:
	movs	r0, #0x10
	ldr	r7, [sp, #0xe4]
	str	r0, [r7, #4]
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	ldr	r1, [pc, #0x74]
	bl	func_0805E410
	add	r0, sp, #0x5c
	strh	r5, [r0]
	strh	r5, [r0, #2]
	add	r0, sp, #0x60
	adds	r1, r4, #0
	movs	r2, #0
	movs	r3, #0x80
	lsls	r3, r3, #1
	bl	func_0805E568
	add	r0, sp, #0x74
	strh	r5, [r0]
	strh	r5, [r0, #2]
	strh	r5, [r0, #4]
	strh	r5, [r0, #6]
	strh	r5, [r0, #8]
	str	r5, [r0, #0xc]
	movs	r1, #0
	strb	r1, [r0, #0x10]
	strb	r1, [r0, #0x11]
	str	r5, [r0, #0x14]
	strb	r1, [r0, #0x18]
	add	r0, sp, #0x90
	strb	r1, [r0]
	add	r3, sp, #0x94
	str	r5, [r3]
	strh	r5, [r3, #4]
	add	r2, sp, #0x9c
	str	r5, [r2]
	strh	r5, [r2, #4]
	add	r1, sp, #0xa4
	str	r5, [r1]
	strh	r5, [r1, #4]
	add	r0, sp, #0xac
	str	r5, [r0]
	strh	r5, [r0, #4]
	ldr	r4, [sp, #0xd8]
	lsls	r0, r4, #3
	strh	r0, [r7]
	ldr	r0, [sp, #0x18]
	add	r7, sp, #0x1c
	mov	r8, r3
	mov	sb, r2
	mov	sl, r1
	cmp	r0, #0
	bne	.L080852CC
	add	r4, sp, #0xd4
	ldr	r1, [sp, #8]
	adds	r0, r4, #0
	bl	func_0800DF30
	adds	r0, r4, #0
	bl	func_0800DF64
	b	.L080852DE
	.word	0x080FF53C
	.word	0x083ED9FC
.L080852CC:
	mov	r4, sp
	adds	r4, #0xd5
	ldr	r1, [sp, #8]
	adds	r0, r4, #0
	bl	func_0800DB0C
	adds	r0, r4, #0
	bl	func_0800DB40
.L080852DE:
	lsls	r0, r0, #0x10
	lsrs	r1, r0, #0x10
	add	r4, sp, #0x60
	adds	r0, r4, #0
	bl	func_0805E5A4
	ldr	r1, [sp, #0x60]
	ldr	r3, [r1]
	ldrh	r2, [r4, #0xc]
	lsls	r2, r2, #2
	ldr	r0, [sp, #0x64]
	adds	r0, r0, r2
	ldrh	r2, [r0]
	add	r0, sp, #0xb4
	ldr	r3, [r3, #0x10]
	bl	func_080D30D0
	add	r4, sp, #0xb4
	adds	r0, r4, #0
	adds	r1, r4, #0
	movs	r2, #0x20
	bl	func_080D314C
	mov	r0, r8
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2, r3}
	stm	r0!, {r1, r2, r3}
	ldm	r4!, {r1, r2}
	stm	r0!, {r1, r2}
	mov	r3, sb
	ldr	r0, [r3]
	str	r0, [r7, #8]
	mov	r4, sl
	ldr	r0, [r4]
	str	r0, [r7, #0xc]
	adds	r1, r6, #0
	adds	r1, #0x20
	ldr	r0, [r6, #0x20]
	cmp	r0, #0x27
	bhi	.L0808534A
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r1, r0
	cmp	r0, #0
	beq	.L08085344
	adds	r1, r7, #0
	ldm	r1!, {r2, r3, r7}
	stm	r0!, {r2, r3, r7}
	ldr	r1, [sp, #0x28]
	str	r1, [r0]
.L08085344:
	ldr	r0, [r6, #0x20]
	adds	r0, #1
	str	r0, [r6, #0x20]
.L0808534A:
	ldr	r0, [pc, #0x94]
	str	r0, [sp, #0x2c]
.L0808534E:
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r7, [sp, #0xd8]
	lsls	r4, r7, #6
	adds	r0, r0, r4
	adds	r0, #4
	ldr	r2, [sp, #0xe0]
	lsls	r1, r2, #0x10
	lsrs	r1, r1, #0x10
	movs	r3, #0
	mov	sb, r3
	str	r3, [sp]
	movs	r7, #0x20
	str	r7, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r0, r0, r6
	mov	r8, r0
	ldr	r0, [sp, #0xe8]
	add	r0, r8
	ldr	r0, [r0]
	cmp	r0, #6
	bhi	.L080853B0
	ldr	r0, [r6, #0x1c]
	ldr	r1, [r0, #0x18]
	adds	r1, r1, r4
	adds	r1, #0x32
	ldr	r0, [sp, #0x10]
	str	r7, [sp]
	movs	r2, #0xa0
	movs	r3, #0
	bl	func_0804EB50
	ldr	r0, [r6, #0x1c]
	ldr	r0, [r0, #0x18]
	adds	r0, r0, r4
	adds	r0, #0x34
	mov	r1, sb
	str	r1, [sp]
	str	r7, [sp, #4]
	movs	r1, #0x20
	movs	r2, #2
	movs	r3, #2
	bl	func_0804E81C
.L080853B0:
	ldr	r2, [sp, #0xd8]
	adds	r2, #2
	str	r2, [sp, #0xd8]
	ldr	r3, [sp, #0xe8]
	adds	r3, #4
	str	r3, [sp, #0xe8]
	ldr	r4, [sp, #0xdc]
	adds	r4, #1
	str	r4, [sp, #0xdc]
	mov	r7, r8
	ldr	r0, [r7]
	cmp	r4, r0
	bhs	.L080853CC
	b	.L08085210
.L080853CC:
	ldr	r0, [sp, #0xd8]
	add	sp, #0xec
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x080E4E68
	.size func_080851B8, .-func_080851B8

@ ------------------------------------------------------------
@ func_080853E4  @ ROM 0x0853E4  (1620 bytes, 748 ins)  [Stan: func_0808586C @ 0808586C]
@   refs: 0x084D7918, 0x084D7998, 0x084D7AF8, 0x084D7B78, 0x084D84F8, 0x084D8578, 0x084D91B8, 0x084D9238
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080853E4
	.type func_080853E4, %function
func_080853E4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x78
	adds	r7, r0, #0
	str	r1, [sp, #0x50]
	movs	r0, #4
	str	r0, [sp, #0x54]
	adds	r4, r7, #0
	adds	r4, #0x20
	adds	r6, r7, #0
	adds	r6, #0x24
	ldr	r0, [r7, #0x20]
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	adds	r2, r0, #0
	adds	r1, r6, #0
	ldr	r5, [r4]
	ldr	r3, [r7, #8]
	cmp	r1, r2
	beq	.L0808541A
.L08085414:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08085414
.L0808541A:
	subs	r0, r0, r6
	asrs	r0, r0, #4
	subs	r0, r5, r0
	str	r0, [r4]
	movs	r1, #0
	str	r1, [sp, #0x58]
	b	.L08085A02
.L08085428:
	movs	r2, #0
	str	r2, [sp, #0x5c]
	movs	r3, #0
	str	r3, [sp, #0x60]
	ldr	r4, [sp, #0x50]
	cmp	r4, #0x1e
	bne	.L08085446
	ldr	r0, [r7, #8]
	movs	r5, #0xbe
	lsls	r5, r5, #3
	adds	r0, r0, r5
	bl	func_0800D3B0
	str	r0, [sp, #0x5c]
	b	.L08085454
.L08085446:
	ldr	r0, [r7, #8]
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r0, r6
	bl	func_0800D3D8
	str	r0, [sp, #0x60]
.L08085454:
	movs	r0, #0x10
	str	r0, [sp, #0x10]
	add	r1, sp, #0xc
	ldr	r2, [sp, #0x54]
	lsls	r0, r2, #3
	strh	r0, [r1]
	ldr	r3, [sp, #0x50]
	cmp	r3, #0x1e
	bne	.L08085478
	ldr	r0, [pc, #8]
	str	r0, [sp, #0x14]
	ldr	r0, [pc, #8]
	b	.L0808547E
	.word	0x7AF80000
	.word	0x7B78084D
	.byte	0x4D
	.byte	0x08
.L08085478:
	ldr	r0, [pc, #0x60]
	str	r0, [sp, #0x14]
	ldr	r0, [pc, #0x60]
.L0808547E:
	str	r0, [sp, #0x18]
	ldr	r0, [r7, #0x20]
	adds	r4, r7, #0
	adds	r4, #0x20
	cmp	r0, #0x27
	bhi	.L080854A4
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0808549E
	add	r1, sp, #0xc
	ldm	r1!, {r2, r5, r6}
	stm	r0!, {r2, r5, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808549E:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L080854A4:
	ldr	r3, [sp, #0x50]
	cmp	r3, #0x1e
	bne	.L080854EC
	ldr	r0, [sp, #0x5c]
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08085524
	movs	r0, #0x20
	str	r0, [sp, #0x10]
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #0x14]
	ldr	r0, [pc, #0x28]
	str	r0, [sp, #0x18]
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L08085524
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0808551E
	add	r1, sp, #0xc
	ldm	r1!, {r4, r5, r6}
	stm	r0!, {r4, r5, r6}
	b	.L0808551A
	.word	0x91B80000
	.word	0x9238084D
	.word	0x7918084D
	.word	0x7998084D
	.byte	0x4D
	.byte	0x08
.L080854EC:
	ldr	r0, [sp, #0x60]
	bl	func_0809AC50
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08085524
	movs	r0, #0x20
	str	r0, [sp, #0x10]
	ldr	r0, [pc, #0x84]
	str	r0, [sp, #0x14]
	ldr	r0, [pc, #0x84]
	str	r0, [sp, #0x18]
	ldr	r0, [r7, #0x20]
	cmp	r0, #0x27
	bhi	.L08085524
	lsls	r0, r0, #4
	adds	r0, #4
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0808551E
	add	r1, sp, #0xc
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
.L0808551A:
	ldr	r1, [r1]
	str	r1, [r0]
.L0808551E:
	ldr	r0, [r7, #0x20]
	adds	r0, #1
	str	r0, [r7, #0x20]
.L08085524:
	ldr	r5, [sp, #0x58]
	lsls	r4, r5, #1
	adds	r0, r4, r5
	lsls	r0, r0, #6
	adds	r0, r0, r5
	lsls	r5, r0, #2
	adds	r1, r5, r7
	add	r0, sp, #0x2c
	movs	r6, #0xc
	movs	r2, #2
	mov	r8, r2
	movs	r3, #0
	mov	sb, r3
	strh	r6, [r0]
	mov	r2, r8
	strh	r2, [r0, #2]
	ldr	r0, [sp, #0x2c]
	ldr	r3, [pc, #0x44]
	adds	r1, r1, r3
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0x50]
	cmp	r0, #0x1e
	bne	.L08085590
	ldr	r0, [sp, #0x5c]
	bl	func_0809AC2C
	adds	r2, r0, #0
	adds	r1, r5, r7
	add	r0, sp, #0x30
	strh	r6, [r0]
	mov	r3, r8
	strh	r3, [r0, #2]
	ldr	r0, [sp, #0x30]
	ldr	r5, [pc, #0x20]
	adds	r1, r1, r5
	str	r2, [sp]
	mov	r6, sb
	str	r6, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
	b	.L080855BA
	.word	0x79180000
	.word	0x7998084D
	.word	0x0774084D
	.byte	0x00
	.byte	0x00
.L08085590:
	ldr	r0, [sp, #0x60]
	bl	func_0809AC2C
	adds	r2, r0, #0
	adds	r1, r5, r7
	add	r0, sp, #0x34
	strh	r6, [r0]
	mov	r3, r8
	strh	r3, [r0, #2]
	ldr	r0, [sp, #0x34]
	ldr	r5, [pc, #0x88]
	adds	r1, r1, r5
	str	r2, [sp]
	mov	r6, sb
	str	r6, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L080855BA:
	ldr	r1, [sp, #0x58]
	adds	r1, #9
	lsls	r0, r1, #1
	adds	r0, r0, r1
	lsls	r0, r0, #3
	adds	r0, #0xd0
	mov	sl, r0
	adds	r0, r7, #0
	bl	func_08008918
	ldr	r3, [sp, #0x58]
	adds	r1, r4, r3
	lsls	r1, r1, #6
	adds	r1, r1, r3
	lsls	r1, r1, #2
	adds	r1, r1, r7
	ldr	r4, [pc, #0x54]
	adds	r1, r1, r4
	adds	r5, r0, #0
	mov	r6, sl
	lsls	r2, r6, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r2, r2, r0
	add	r0, sp, #0x1c
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F14
	add	r1, sp, #0x1c
	mov	sb, r1
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08085634
	cmp	r1, #0
	beq	.L08085610
	adds	r0, r1, #0
	add	r1, sp, #0x1c
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085610:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	ldr	r5, [sp, #0x54]
	lsls	r5, r5, #6
	str	r5, [sp, #0x6c]
	mov	r6, sl
	lsls	r6, r6, #0x10
	mov	sl, r6
	ldr	r0, [sp, #0x54]
	adds	r0, #2
	str	r0, [sp, #0x68]
	ldr	r1, [sp, #0x58]
	adds	r1, #1
	str	r1, [sp, #0x64]
	b	.L0808571E
	.word	0x00000774
.L08085634:
	str	r1, [sp, #0x74]
	movs	r2, #1
	str	r2, [sp, #0x3c]
	ldr	r0, [r5]
	adds	r3, r1, #0
	subs	r0, r3, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x38]
	add	r1, sp, #0x3c
	add	r0, sp, #0x38
	cmp	r4, #1
	bhs	.L0808564E
	adds	r0, r1, #0
.L0808564E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L0808566C
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	str	r4, [sp, #0x70]
	cmp	r0, #0
	bne	.L08085672
	adds	r0, r4, #0
	bl	func_080D3378
	b	.L08085672
.L0808566C:
	movs	r0, #0
	movs	r4, #0
	str	r4, [sp, #0x70]
.L08085672:
	adds	r4, r0, #0
	mov	r8, r4
	ldr	r2, [r5]
	mov	ip, r8
	ldr	r6, [sp, #0x54]
	lsls	r6, r6, #6
	str	r6, [sp, #0x6c]
	mov	r0, sl
	lsls	r0, r0, #0x10
	mov	sl, r0
	ldr	r1, [sp, #0x54]
	adds	r1, #2
	str	r1, [sp, #0x68]
	ldr	r3, [sp, #0x58]
	adds	r3, #1
	str	r3, [sp, #0x64]
	ldr	r4, [sp, #0x74]
	cmp	r2, r4
	beq	.L080856B6
.L08085698:
	mov	r6, ip
	cmp	r6, #0
	beq	.L080856AA
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080856AA:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	ldr	r1, [sp, #0x74]
	cmp	r2, r1
	bne	.L08085698
.L080856B6:
	mov	r4, ip
	ldr	r0, [sp, #0x3c]
	cmp	r0, #1
	bne	.L080856D2
	cmp	r4, #0
	beq	.L080856CE
	adds	r0, r4, #0
	mov	r1, sb
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080856CE:
	adds	r4, #0x10
	b	.L080856FA
.L080856D2:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L080856F8
.L080856DA:
	cmp	r2, #0
	beq	.L080856EA
	adds	r0, r2, #0
	mov	r1, sb
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080856EA:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L080856DA
.L080856F8:
	adds	r4, r2, #0
.L080856FA:
	ldr	r2, [r5, #4]
	ldr	r0, [r5]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L0808570A
.L08085704:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L08085704
.L0808570A:
	cmp	r0, #0
	beq	.L08085712
	bl	func_080CFAE4
.L08085712:
	ldr	r0, [sp, #0x70]
	add	r0, r8
	mov	r2, r8
	str	r2, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0808571E:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	ldr	r3, [sp, #0x6c]
	adds	r0, r0, r3
	adds	r0, #0xc
	mov	r4, sl
	lsrs	r1, r4, #0x10
	movs	r2, #0
	str	r2, [sp]
	movs	r2, #0x20
	str	r2, [sp, #4]
	movs	r2, #0xc
	movs	r3, #2
	bl	func_0804E81C
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	movs	r6, #0xca
	lsls	r6, r6, #2
	lsls	r2, r6, #5
	add	r0, sp, #0x1c
	ldr	r1, [pc, #0x30]
	movs	r3, #0xc0
	lsls	r3, r3, #0x13
	adds	r2, r2, r3
	movs	r3, #0x80
	bl	func_08008F14
	add	r4, sp, #0x1c
	mov	sl, r4
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08085784
	cmp	r1, #0
	beq	.L08085776
	adds	r0, r1, #0
	add	r1, sp, #0x1c
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085776:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L08085858
	.word	0x84F80000
	.byte	0x4D
	.byte	0x08
.L08085784:
	str	r1, [sp, #0x74]
	movs	r4, #1
	str	r4, [sp, #0x44]
	ldr	r1, [r5]
	ldr	r6, [sp, #0x74]
	subs	r0, r6, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x40]
	add	r2, sp, #0x44
	add	r0, sp, #0x40
	cmp	r4, #1
	bhs	.L0808579E
	adds	r0, r2, #0
.L0808579E:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080857BE
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080857BA
	mov	r0, sb
	bl	func_080D3378
.L080857BA:
	ldr	r1, [r5]
	b	.L080857C2
.L080857BE:
	movs	r0, #0
	mov	sb, r0
.L080857C2:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	ip, r8
	ldr	r0, [sp, #0x74]
	cmp	r2, r0
	beq	.L080857EE
.L080857D0:
	mov	r1, ip
	cmp	r1, #0
	beq	.L080857E2
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080857E2:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	ldr	r1, [sp, #0x74]
	cmp	r2, r1
	bne	.L080857D0
.L080857EE:
	mov	r4, ip
	ldr	r0, [sp, #0x44]
	cmp	r0, #1
	bne	.L0808580A
	cmp	r4, #0
	beq	.L08085806
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085806:
	adds	r4, #0x10
	b	.L08085832
.L0808580A:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L08085830
.L08085812:
	cmp	r2, #0
	beq	.L08085822
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085822:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L08085812
.L08085830:
	adds	r4, r2, #0
.L08085832:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08085842
.L0808583C:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0808583C
.L08085842:
	cmp	r1, #0
	beq	.L0808584C
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0808584C:
	mov	r0, sb
	add	r0, r8
	mov	r2, r8
	str	r2, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L08085858:
	adds	r0, r7, #0
	bl	func_08008918
	adds	r5, r0, #0
	add	r0, sp, #0x1c
	ldr	r1, [pc, #0x2c]
	ldr	r2, [pc, #0x2c]
	movs	r3, #0x20
	bl	func_08008F14
	add	r3, sp, #0x1c
	mov	sl, r3
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #0xc]
	cmp	r1, r0
	beq	.L08085898
	cmp	r1, #0
	beq	.L08085888
	adds	r0, r1, #0
	mov	r1, sl
	ldm	r1!, {r2, r4, r6}
	stm	r0!, {r2, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085888:
	ldr	r0, [r5, #4]
	adds	r0, #0x10
	str	r0, [r5, #4]
	b	.L0808596A
	.word	0x084D8578
	.word	0x05000020
.L08085898:
	str	r1, [sp, #0x74]
	movs	r3, #1
	str	r3, [sp, #0x4c]
	ldr	r1, [r5]
	ldr	r4, [sp, #0x74]
	subs	r0, r4, r1
	asrs	r4, r0, #4
	str	r4, [sp, #0x48]
	add	r2, sp, #0x4c
	add	r0, sp, #0x48
	cmp	r4, #1
	bhs	.L080858B2
	adds	r0, r2, #0
.L080858B2:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L080858D2
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sb, r4
	cmp	r0, #0
	bne	.L080858CE
	mov	r0, sb
	bl	func_080D3378
.L080858CE:
	ldr	r1, [r5]
	b	.L080858D6
.L080858D2:
	movs	r0, #0
	mov	sb, r0
.L080858D6:
	adds	r4, r0, #0
	mov	r8, r4
	adds	r2, r1, #0
	mov	ip, r8
	ldr	r6, [sp, #0x74]
	cmp	r2, r6
	beq	.L08085900
.L080858E4:
	mov	r0, ip
	cmp	r0, #0
	beq	.L080858F4
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L080858F4:
	adds	r2, #0x10
	movs	r0, #0x10
	add	ip, r0
	ldr	r1, [sp, #0x74]
	cmp	r2, r1
	bne	.L080858E4
.L08085900:
	mov	r4, ip
	ldr	r0, [sp, #0x4c]
	cmp	r0, #1
	bne	.L0808591C
	cmp	r4, #0
	beq	.L08085918
	adds	r0, r4, #0
	mov	r1, sl
	ldm	r1!, {r2, r3, r6}
	stm	r0!, {r2, r3, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085918:
	adds	r4, #0x10
	b	.L08085944
.L0808591C:
	mov	ip, r0
	adds	r2, r4, #0
	cmp	r0, #0
	beq	.L08085942
.L08085924:
	cmp	r2, #0
	beq	.L08085934
	adds	r0, r2, #0
	mov	r1, sl
	ldm	r1!, {r3, r4, r6}
	stm	r0!, {r3, r4, r6}
	ldr	r1, [r1]
	str	r1, [r0]
.L08085934:
	movs	r0, #1
	rsbs	r0, r0, #0
	add	ip, r0
	adds	r2, #0x10
	mov	r1, ip
	cmp	r1, #0
	bne	.L08085924
.L08085942:
	adds	r4, r2, #0
.L08085944:
	ldr	r2, [r5, #4]
	ldr	r1, [r5]
	adds	r0, r1, #0
	cmp	r1, r2
	beq	.L08085954
.L0808594E:
	adds	r0, #0x10
	cmp	r0, r2
	bne	.L0808594E
.L08085954:
	cmp	r1, #0
	beq	.L0808595E
	adds	r0, r1, #0
	bl	func_080CFAE4
.L0808595E:
	mov	r0, sb
	add	r0, r8
	mov	r2, r8
	str	r2, [r5]
	str	r4, [r5, #4]
	str	r0, [r5, #0xc]
.L0808596A:
	ldr	r3, [sp, #0x50]
	cmp	r3, #0x1e
	bne	.L080859B6
	movs	r5, #0
	ldr	r0, [sp, #0x54]
	adds	r0, #1
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r4, #0x26
	movs	r0, #0xca
	lsls	r0, r0, #2
	lsls	r6, r0, #0x10
	b	.L080859A2
.L08085984:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, r8
	adds	r0, r0, r4
	movs	r1, #1
	str	r1, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r6, #0x10
	movs	r2, #1
	movs	r3, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r5, #1
.L080859A2:
	ldr	r0, [sp, #0x5c]
	bl	func_0809AC60
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_08085A3C
	cmp	r5, r0
	blo	.L08085984
	b	.L080859F8
.L080859B6:
	movs	r5, #0
	ldr	r0, [sp, #0x54]
	adds	r0, #1
	lsls	r0, r0, #6
	mov	r8, r0
	movs	r4, #0x26
	movs	r2, #0xca
	lsls	r2, r2, #2
	lsls	r6, r2, #0x10
	b	.L080859E6
.L080859CA:
	ldr	r0, [r7, #0x1c]
	ldr	r0, [r0, #0x18]
	add	r0, r8
	adds	r0, r0, r4
	movs	r3, #1
	str	r3, [sp]
	movs	r1, #0x20
	str	r1, [sp, #4]
	lsrs	r1, r6, #0x10
	movs	r2, #1
	bl	func_0804E81C
	adds	r4, #2
	adds	r5, #1
.L080859E6:
	ldr	r0, [sp, #0x60]
	bl	func_0809AC60
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_08085A3C
	cmp	r5, r0
	blo	.L080859CA
.L080859F8:
	ldr	r4, [sp, #0x68]
	str	r4, [sp, #0x54]
	ldr	r5, [sp, #0x64]
	str	r5, [sp, #0x58]
	ldr	r3, [r7, #8]
.L08085A02:
	movs	r6, #0xbe
	lsls	r6, r6, #3
	adds	r0, r3, r6
	bl	func_0800CE54
	ldr	r1, [sp, #0x58]
	cmp	r1, r0
	bhs	.L08085A26
	lsls	r0, r1, #3
	ldr	r2, [pc, #0x20]
	adds	r1, r7, r2
	adds	r1, r1, r0
	ldr	r1, [r1]
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	r1, r0
	beq	.L08085A26
	b	.L08085428
.L08085A26:
	ldr	r0, [sp, #0x54]
	add	sp, #0x78
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x000006AC
	.size func_080853E4, .-func_080853E4

@ ------------------------------------------------------------
@ func_08085A3C  @ ROM 0x085A3C  (38 bytes, 18 ins)  [Stan: func_08085EC4 @ 08085EC4]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08085A3C
	.type func_08085A3C, %function
func_08085A3C:
	push	{r4, lr}
	sub	sp, #8
	adds	r0, r1, #0
	movs	r4, #0xa
	str	r4, [sp]
	movs	r1, #0x19
	bl	func_080D0692
	str	r0, [sp, #4]
	add	r1, sp, #4
	mov	r2, sp
	cmp	r4, r0
	bls	.L08085A58
	adds	r2, r1, #0
.L08085A58:
	ldr	r0, [r2]
	add	sp, #8
	pop	{r4}
	pop	{r1}
	bx	r1
	.size func_08085A3C, .-func_08085A3C

@ ------------------------------------------------------------
@ func_08085A64  @ ROM 0x085A64  (18 bytes, 9 ins)  [Stan: func_08085EEC @ 08085EEC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08085A64
	.type func_08085A64, %function
func_08085A64:
	push	{lr}
	ldr	r1, [pc, #0x10]
	adds	r0, r0, r1
	ldr	r0, [r0]
	cmp	r0, #1
	bls	.L08085A72
	ldr	r0, [pc, #8]
.L08085A72:
	pop	{r1}
	bx	r1
	.word	0x000043D8
	.word	0x000003E7
	.size func_08085A64, .-func_08085A64

@ ------------------------------------------------------------
@ func_08085A80  @ ROM 0x085A80  (56 bytes, 27 ins)  [Stan: func_08085F08 @ 08085F08]
@   refs: 0x08085AC0, 0x080FF53C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08085A80
	.type func_08085A80, %function
func_08085A80:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	mov	r8, r0
	lsls	r0, r1, #2
	adds	r0, r0, r1
	lsls	r0, r0, #2
	ldr	r2, [pc, #0x20]
	mov	r1, sp
	adds	r0, r0, r2
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	ldm	r0!, {r2, r3}
	stm	r1!, {r2, r3}
	ldr	r0, [sp, #0x10]
	cmp	r0, #4
	bls	.L08085AAC
	bl	func_08086434
.L08085AAC:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080FF53C
	.word	0x08085AC0
	.word	0x08085AD4
	.word	0x08085AFE
	.word	0x08085AE8
	.word	0x08085AFE
	.word	0x08085B0A
	.word	0x9900AC0A
	.word	0xF7881C20
	.word	0x1C20FA29
	.word	0xFA68F788
	.word	0xE00B1C01
	.word	0x3429466C
	.word	0x1C209900
	.word	0xF80CF788
	.word	0xF7881C20
	.word	0x1C01F839
	.word	0x9903E000
	.word	0xF0444640
	.word	0xF000FC7B
	.word	0x4644FC95
	.word	0x00C06920
	.word	0x44474F2C
	.word	0x68001838
	.word	0x01404682
	.word	0x00804450
	.word	0x4A291821
	.word	0x78001888
	.word	0x2800900B
	.word	0xF000D001
	.word	0x4B26FC77
	.word	0x4E2618CD
	.word	0xF04D1C30
	.word	0x1C04FBF9
	.word	0xD9002C7F
	.word	0x1C28247F
	.word	0x1C221C31
	.word	0xFAFEF04D
	.word	0xAC0B1928
	.word	0x70047824
	.word	0x69014640
	.word	0x44400088
	.word	0x00D222E6
	.word	0x68001880
	.word	0xD0002809
	.word	0x4643E21C
	.word	0x24BE6898
	.word	0x190000E4
	.word	0x187900C9
	.word	0xF7876809
	.word	0x900CFC17
	.word	0xF9DEF015
	.word	0x28000600
	.word	0x4F11D024
	.word	0xF04D1C28
	.word	0x182EFBCD
	.word	0x1A0D217F
	.word	0xD0562D00
	.word	0xF04D1C38
	.word	0x1C04FBC5
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFACAF04D
	.word	0xA90B1930
	.word	0x70017809
	.word	0x0000E045
	.word	0x000006AC
	.word	0x00003B98
	.word	0x00003B9C
	.word	0x080FF508
	.word	0x080FF61C
	.word	0xF015980C
	.word	0x0600F9AF
	.word	0xD01B2800
	.word	0x1C284F0C
	.word	0xFBA2F04D
	.word	0x217F182E
	.word	0x2D001A0D
	.word	0x1C38D02B
	.word	0xFB9AF04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF04D1C22
	.word	0x1930FA9F
	.word	0x7812AA0B
	.word	0xE01A7002
	.word	0x080FF634
	.word	0x1C284F46
	.word	0xFB86F04D
	.word	0x217F182E
	.word	0x2D001A0D
	.word	0x1C38D00F
	.word	0xFB7EF04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF04D1C22
	.word	0x1930FA83
	.word	0x781BAB0B
	.word	0x980C7003
	.word	0xF802F015
	.word	0xF04A2178
	.word	0x1C06FD1C
	.word	0x01644654
	.word	0x2E0946A1
	.word	0x4454DC1B
	.word	0x444400A4
	.word	0x18244833
	.word	0xF04D1C20
	.word	0x1827FB5D
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D482F
	.word	0x1C04FB55
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22492B
	.word	0xFA5AF04D
	.word	0x20001939
	.word	0xAC057008
	.word	0x1C211C30
	.word	0xF7C82200
	.word	0x4648FE71
	.word	0x00804450
	.word	0x18464641
	.word	0x18B64A21
	.word	0xF04D1C30
	.word	0x1837FB39
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04DA805
	.word	0x1C04FB31
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xFA36F04D
	.word	0x20001939
	.word	0x4F177008
	.word	0xF04D1C30
	.word	0x1836FB21
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D1C38
	.word	0x1C04FB19
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFA1EF04D
	.word	0x20001931
	.word	0x980C7008
	.word	0xFF9EF014
	.word	0x46431C04
	.word	0x7C416898
	.word	0x302A4668
	.word	0x1C067001
	.word	0xD80B2C1D
	.word	0x24001C25
	.word	0x0000E012
	.word	0x080FF64C
	.word	0x00003B9C
	.word	0x080FF664
	.word	0x080FF668
	.word	0x211E1C20
	.word	0xFCDBF04A
	.word	0x1C201C05
	.word	0xF04A211E
	.word	0x1C04FC9C
	.word	0x06417830
	.word	0x1C2A0EC9
	.word	0x1A8B3A1E
	.word	0xD8012B1D
	.word	0xE0003401
	.word	0x07803B1E
	.word	0x21040F80
	.word	0x1B004249
	.word	0x40102203
	.word	0x40117832
	.word	0x201F4301
	.word	0x009A4003
	.word	0x4240207D
	.word	0x43114001
	.word	0xAC0D7031
	.word	0x07897021
	.word	0x2E010F8E
	.word	0x2E01D02A
	.word	0x2E00DC02
	.word	0xE05BD005
	.word	0xD02F2E02
	.word	0xD0392E03
	.word	0x464CE056
	.word	0x00A44454
	.word	0x480C4444
	.word	0x1C201824
	.word	0xFAB4F04D
	.word	0x217F1827
	.word	0x2D001A0D
	.word	0x4808D048
	.word	0xFAACF04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x49041C38
	.word	0xF04D1C22
	.word	0x1938F9B1
	.word	0xE0397006
	.word	0x00003B9C
	.word	0x080FF680
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18644901
	.word	0xE0164F01
	.word	0x00003B9C
	.word	0x080FF684
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18A44A01
	.word	0xE00A4F01
	.word	0x00003B9C
	.word	0x080FF688
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18E44B59
	.word	0x1C204F59
	.word	0xFA7AF04D
	.word	0x217F1826
	.word	0x2D001A0D
	.word	0x1C38D00E
	.word	0xFA72F04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF04D1C22
	.word	0x1931F977
	.word	0x70082000
	.word	0x7824AC0D
	.word	0x0EC00660
	.word	0x2E091C46
	.word	0x464CDC1D
	.word	0x00A44454
	.word	0x48474444
	.word	0x4F481824
	.word	0xF04D1C20
	.word	0x1826FA55
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D1C38
	.word	0x1C04FA4D
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xF952F04D
	.word	0x20001931
	.word	0xA90D7008
	.word	0x06487809
	.word	0x30010EC0
	.word	0x2200A905
	.word	0xFD66F7C8
	.word	0x44504648
	.word	0x46420080
	.word	0x4B331886
	.word	0x1C3018F6
	.word	0xFA2EF04D
	.word	0x217F1837
	.word	0x2D001A0D
	.word	0x4830D00E
	.word	0xFA26F04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x492C1C38
	.word	0xF04D1C22
	.word	0x1939F92B
	.word	0x70082000
	.word	0xF04D1C30
	.word	0x1837FA17
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04DA805
	.word	0x1C04FA0F
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xF914F04D
	.word	0x20001939
	.word	0x4F1E7008
	.word	0xF04D1C30
	.word	0x1836F9FF
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D1C38
	.word	0x1C04F9F7
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xF8FCF04D
	.word	0x20001931
	.word	0x46447008
	.word	0x00C96921
	.word	0x00C020D6
	.word	0x18404440
	.word	0x1C306806
	.word	0x2200A905
	.word	0xFD0CF7C8
	.word	0x44504648
	.word	0x19060080
	.word	0x18364806
	.word	0xF04D1C30
	.word	0x1837F9D5
	.word	0x1A0D217F
	.word	0xD1002D00
	.word	0xA805E225
	.word	0x0000E215
	.word	0x00003B9C
	.word	0x080FF68C
	.word	0x080FF664
	.word	0x080FF690
	.word	0x68904642
	.word	0x00DB23BE
	.word	0x00C918C0
	.word	0x68091879
	.word	0xFA0EF787
	.word	0xF014900F
	.word	0x0600FFC1
	.word	0x46810E00
	.word	0xD01B2800
	.word	0x1C284F0C
	.word	0xF9AEF04D
	.word	0x217F182E
	.word	0x2D001A0D
	.word	0x1C38D04C
	.word	0xF9A6F04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF04D1C22
	.word	0x1930F8AB
	.word	0x7824AC0B
	.word	0xE03B7004
	.word	0x080FF61C
	.word	0xF014980F
	.word	0x0600FF99
	.word	0x2F000E07
	.word	0x4F0CD01A
	.word	0xF04D1C28
	.word	0x182EF98B
	.word	0x1A0D217F
	.word	0xD0292D00
	.word	0xF04D1C38
	.word	0x1C04F983
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xF888F04D
	.word	0x46491930
	.word	0xE0197001
	.word	0x080FF634
	.word	0x46914A46
	.word	0xF04D1C28
	.word	0x182EF96F
	.word	0x1A0D217F
	.word	0xD00D2D00
	.word	0xF04D4648
	.word	0x1C04F967
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224649
	.word	0xF86CF04D
	.word	0x70071930
	.word	0xF014980F
	.word	0x2178FDED
	.word	0xFB07F04A
	.word	0x46531C06
	.word	0x4699015B
	.word	0xDC1C2E09
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18244833
	.word	0xF04D1C20
	.word	0x1827F947
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D482F
	.word	0x1C04F93F
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22492B
	.word	0xF844F04D
	.word	0x20001939
	.word	0xAC057008
	.word	0x1C211C30
	.word	0xF7C82200
	.word	0x4648FC5B
	.word	0x00804450
	.word	0x18464641
	.word	0x18B64A21
	.word	0xF04D1C30
	.word	0x1837F923
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04DA805
	.word	0x1C04F91B
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xF820F04D
	.word	0x20001939
	.word	0x4F177008
	.word	0xF04D1C30
	.word	0x1836F90B
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D1C38
	.word	0x1C04F903
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xF808F04D
	.word	0x20001931
	.word	0x980F7008
	.word	0xFD88F014
	.word	0x46431C04
	.word	0x7C416898
	.word	0x302B4668
	.word	0x1C067001
	.word	0xD80B2C1D
	.word	0x24001C25
	.word	0x0000E012
	.word	0x080FF64C
	.word	0x00003B9C
	.word	0x080FF664
	.word	0x080FF668
	.word	0x211E1C20
	.word	0xFAC5F04A
	.word	0x1C201C05
	.word	0xF04A211E
	.word	0x1C04FA86
	.word	0x06417830
	.word	0x1C2A0EC9
	.word	0x1A8B3A1E
	.word	0xD8012B1D
	.word	0xE0003401
	.word	0x07803B1E
	.word	0x21040F80
	.word	0x1B004249
	.word	0x40102203
	.word	0x40117832
	.word	0x201F4301
	.word	0x009A4003
	.word	0x4240207D
	.word	0x43114001
	.word	0xAC107031
	.word	0x07897021
	.word	0x2E010F8E
	.word	0x2E01D02A
	.word	0x2E00DC02
	.word	0xE05BD005
	.word	0xD02F2E02
	.word	0xD0392E03
	.word	0x464CE056
	.word	0x00A44454
	.word	0x480C4444
	.word	0x1C201824
	.word	0xF89EF04D
	.word	0x217F1827
	.word	0x2D001A0D
	.word	0x4808D048
	.word	0xF896F04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x49041C38
	.word	0xF04C1C22
	.word	0x1938FF9B
	.word	0xE0397006
	.word	0x00003B9C
	.word	0x080FF680
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18644901
	.word	0xE0164F01
	.word	0x00003B9C
	.word	0x080FF684
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18A44A01
	.word	0xE00A4F01
	.word	0x00003B9C
	.word	0x080FF688
	.word	0x4454464C
	.word	0x444400A4
	.word	0x18E44B79
	.word	0x1C204F79
	.word	0xF864F04D
	.word	0x217F1826
	.word	0x2D001A0D
	.word	0x1C38D00E
	.word	0xF85CF04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x1C391C30
	.word	0xF04C1C22
	.word	0x1931FF61
	.word	0x70082000
	.word	0x7824AC10
	.word	0x0EC00660
	.word	0x2E091C46
	.word	0x464CDC1D
	.word	0x00A44454
	.word	0x48674444
	.word	0x4F681824
	.word	0xF04D1C20
	.word	0x1826F83F
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04D1C38
	.word	0x1C04F837
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFF3CF04C
	.word	0x20001931
	.word	0xA9107008
	.word	0x06487809
	.word	0x30010EC0
	.word	0x2200A905
	.word	0xFB50F7C8
	.word	0x44504648
	.word	0x46420080
	.word	0x4B531886
	.word	0x1C3018F6
	.word	0xF818F04D
	.word	0x217F1837
	.word	0x2D001A0D
	.word	0x4850D00E
	.word	0xF810F04D
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x494C1C38
	.word	0xF04C1C22
	.word	0x1939FF15
	.word	0x70082000
	.word	0xF04D1C30
	.word	0x1837F801
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04CA805
	.word	0x1C04FFF9
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xFEFEF04C
	.word	0x20001939
	.word	0x4F3E7008
	.word	0xF04C1C30
	.word	0x1836FFE9
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04C1C38
	.word	0x1C04FFE1
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFEE6F04C
	.word	0x20001931
	.word	0x46447008
	.word	0x00C96921
	.word	0x00C020D6
	.word	0x18404440
	.word	0xAC056806
	.word	0x1C211C30
	.word	0xF7C82200
	.word	0x4648FAF5
	.word	0x00804450
	.word	0x18464641
	.word	0x18B64A25
	.word	0xF04C1C30
	.word	0x1837FFBD
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04C1C20
	.word	0x1C04FFB5
	.word	0xD90042AC
	.word	0x1C381C2C
	.word	0x1C22A905
	.word	0xFEBAF04C
	.word	0x20001939
	.word	0x4F1D7008
	.word	0xF04C1C30
	.word	0x1836FFA5
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04C1C38
	.word	0x1C04FF9D
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C221C39
	.word	0xFEA2F04C
	.word	0x20001931
	.word	0x46537008
	.word	0x44500158
	.word	0x44400080
	.word	0x19004C0F
	.word	0x70012101
	.size func_08085A80, .-func_08085A80

@ ------------------------------------------------------------
@ func_08086420  @ ROM 0x086420  (20 bytes, 9 ins)  [Stan: sub_080868A8 @ 080868A8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08086420
	.type func_08086420, %function
func_08086420:
	mov	r0, sl
	lsls	r1, r0, #5
	add	r1, sl
	lsls	r1, r1, #2
	add	r1, r8
	ldr	r2, [pc, #0x18]
	adds	r1, r1, r2
	mov	r0, r8
	bl	func_080CA3FC
	.size func_08086420, .-func_08086420

@ ------------------------------------------------------------
@ func_08086434  @ ROM 0x086434  (16 bytes, 8 ins)  [Stan: sub_080868BC @ 080868BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08086434
	.type func_08086434, %function
func_08086434:
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00003B9C
	.word	0x080FF68C
	.word	0x080FF664
	.word	0x080FF6AC
	.word	0x080FF6A8
	.word	0x00003B98
	.size func_08086434, .-func_08086434

@ ------------------------------------------------------------
@ func_0808645C  @ ROM 0x08645C  (184 bytes, 38 ins)  [Stan: func_080868E4 @ 080868E4]
@   refs: 0x0808648C, 0x080864D8
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808645C
	.type func_0808645C, %function
func_0808645C:
	push	{r4, lr}
	ldr	r4, [pc, #0x24]
	cmp	r2, #0
	bne	.L080864B0
	ldr	r0, [r0, #8]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800D3B0
	bl	func_0809AF70
	cmp	r0, #4
	bhi	.L0808650C
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x00000BB8
	.word	0x0808648C
	.word	0x080864FC
	.word	0x08086504
	.word	0x0808650A
	.word	0x080864A8
	.word	0x080864A0
	.word	0xE0334C00
	.word	0x00001770
	.word	0xE02F4C00
	.word	0x00001B58
.L080864B0:
	cmp	r2, #1
	bne	.L0808650C
	ldr	r0, [r0, #8]
	movs	r2, #0xbe
	lsls	r2, r2, #3
	adds	r0, r0, r2
	bl	func_0800D3D8
	bl	func_0809AF70
	cmp	r0, #4
	bhi	.L0808650C
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080864D8
	.word	0x080864EC
	.word	0x080864F2
	.word	0x080864FC
	.word	0x0808650A
	.word	0x08086504
	.word	0x00E424FA
	.word	0x4C01E00C
	.word	0x0000E00A
	.word	0x000009C4
	.word	0xE0054C00
	.word	0x00000BB8
	.word	0x012424FA
	.word	0x4C02E000
.L0808650C:
	adds	r0, r4, #0
	pop	{r4}
	pop	{r1}
	bx	r1
	.word	0x00001388
	.size func_0808645C, .-func_0808645C

@ ------------------------------------------------------------
@ func_08086518  @ ROM 0x086518  (102 bytes, 45 ins)  [Stan: func_080869A0 @ 080869A0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08086518
	.type func_08086518, %function
func_08086518:
	push	{r4, r5, r6, r7, lr}
	adds	r4, r0, #0
	movs	r6, #0
	movs	r5, #0
	movs	r7, #0xbe
	lsls	r7, r7, #3
	b	.L0808656A
.L08086526:
	ldr	r0, [r4, #8]
	movs	r1, #0xbe
	lsls	r1, r1, #3
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0800D3B0
	cmp	r0, #0
	beq	.L08086544
	ldr	r0, [r4, #8]
	adds	r0, r0, r7
	adds	r1, r5, #0
	bl	func_0800D3B0
	b	.L0808655C
.L08086544:
	ldr	r0, [r4, #8]
	adds	r0, r0, r7
	adds	r1, r5, #0
	bl	func_0800D3D8
	cmp	r0, #0
	beq	.L08086568
	ldr	r0, [r4, #8]
	adds	r0, r0, r7
	adds	r1, r5, #0
	bl	func_0800D3D8
.L0808655C:
	bl	func_0809B2E8
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08086568
	adds	r6, #1
.L08086568:
	adds	r5, #1
.L0808656A:
	ldr	r0, [r4, #8]
	adds	r0, r0, r7
	bl	func_0800CE54
	cmp	r5, r0
	blo	.L08086526
	adds	r0, r6, #0
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08086518, .-func_08086518

@ ------------------------------------------------------------
@ func_08086580  @ ROM 0x086580  (1010 bytes, 471 ins)  [Stan: func_08086A08 @ 08086A08]
@   refs: 0x080E4FC0, 0x080FF53C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08086580
	.type func_08086580, %function
func_08086580:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0xb4
	adds	r7, r0, #0
	bl	func_0800872C
	adds	r0, r7, #0
	bl	func_080C7FC4
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080865B8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080865B2
	movs	r0, #0
	str	r0, [r2]
.L080865B2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080865B8:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080865D8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080865D2
	movs	r0, #1
	str	r0, [r2]
.L080865D2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080865D8:
	movs	r3, #0xa9
	lsls	r3, r3, #2
	adds	r1, r7, r3
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080865F8
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080865F2
	movs	r0, #2
	str	r0, [r2]
.L080865F2:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080865F8:
	movs	r4, #0xa9
	lsls	r4, r4, #2
	adds	r1, r7, r4
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08086618
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08086612
	movs	r0, #3
	str	r0, [r2]
.L08086612:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08086618:
	movs	r5, #0xa9
	lsls	r5, r5, #2
	adds	r1, r7, r5
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08086638
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08086632
	movs	r0, #4
	str	r0, [r2]
.L08086632:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08086638:
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08086658
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L08086652
	movs	r0, #5
	str	r0, [r2]
.L08086652:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08086658:
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x194]
	adds	r0, r0, r1
	movs	r1, #0x49
	bl	func_0800F90C
	mvns	r0, r0
	rsbs	r1, r0, #0
	orrs	r1, r0
	lsrs	r4, r1, #0x1f
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x184]
	adds	r0, r0, r2
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08086696
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x174]
	adds	r0, r0, r3
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x78
	strb	r1, [r0]
	bl	func_0800DB10
	cmp	r0, #0x49
	bne	.L08086696
	movs	r4, #1
.L08086696:
	ldr	r0, [r7, #8]
	movs	r5, #0xe0
	lsls	r5, r5, #2
	adds	r0, r0, r5
	movs	r1, #0x49
	bl	func_0800B524
	movs	r1, #1
	rsbs	r1, r1, #0
	cmp	r0, r1
	beq	.L080866AE
	movs	r4, #1
.L080866AE:
	cmp	r4, #0
	bne	.L080866D2
	movs	r6, #0xa9
	lsls	r6, r6, #2
	adds	r1, r7, r6
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080866D2
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080866CC
	movs	r0, #6
	str	r0, [r2]
.L080866CC:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080866D2:
	movs	r0, #0xa9
	lsls	r0, r0, #2
	adds	r1, r7, r0
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L080866F2
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L080866EC
	movs	r0, #7
	str	r0, [r2]
.L080866EC:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L080866F2:
	movs	r2, #0xa9
	lsls	r2, r2, #2
	adds	r1, r7, r2
	ldr	r0, [r1]
	cmp	r0, #0x27
	bhi	.L08086712
	lsls	r0, r0, #2
	adds	r0, #4
	adds	r2, r1, r0
	cmp	r2, #0
	beq	.L0808670C
	movs	r0, #8
	str	r0, [r2]
.L0808670C:
	ldr	r0, [r1]
	adds	r0, #1
	str	r0, [r1]
.L08086712:
	movs	r3, #0
	mov	sb, r3
	mov	r4, sp
	adds	r4, #0x7c
	str	r4, [sp, #0xac]
	mov	r5, sp
	adds	r5, #0x20
	str	r5, [sp, #0xa8]
.L08086722:
	mov	r6, sb
	lsls	r1, r6, #2
	add	r1, sb
	lsls	r1, r1, #2
	ldr	r2, [pc, #0xcc]
	add	r0, sp, #0xc
	adds	r1, r1, r2
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldm	r1!, {r5, r6}
	stm	r0!, {r5, r6}
	mov	r0, sb
	lsls	r4, r0, #1
	adds	r0, r4, r0
	lsls	r0, r0, #6
	add	r0, sb
	lsls	r5, r0, #2
	adds	r1, r5, r7
	movs	r2, #0xee
	lsls	r2, r2, #3
	adds	r1, r1, r2
	add	r0, sp, #0x7c
	movs	r3, #0xc
	strh	r3, [r0]
	movs	r0, #2
	ldr	r6, [sp, #0xac]
	strh	r0, [r6, #2]
	ldr	r0, [sp, #0x7c]
	adds	r1, #4
	movs	r2, #0
	bl	func_0804E5C8
	ldr	r0, [sp, #0x1c]
	cmp	r0, #0
	beq	.L08086796
	cmp	r0, #2
	beq	.L08086796
	adds	r1, r5, r7
	movs	r2, #0xee
	lsls	r2, r2, #3
	adds	r1, r1, r2
	ldr	r2, [sp, #0x10]
	add	r0, sp, #0x80
	movs	r3, #0xc
	strh	r3, [r0]
	movs	r5, #2
	strh	r5, [r0, #2]
	ldr	r0, [sp, #0x80]
	adds	r1, #4
	str	r2, [sp]
	movs	r6, #0
	str	r6, [sp, #4]
	movs	r2, #1
	str	r2, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	bl	func_0804E780
.L08086796:
	add	r4, sb
	lsls	r5, r4, #3
	adds	r5, #0xd0
	adds	r0, r7, #0
	bl	func_08008918
	lsls	r4, r4, #6
	add	r4, sb
	lsls	r4, r4, #2
	adds	r4, r4, r7
	ldr	r3, [pc, #0x50]
	adds	r4, r4, r3
	adds	r6, r0, #0
	lsls	r5, r5, #5
	movs	r0, #0xc0
	lsls	r0, r0, #0x13
	adds	r5, r5, r0
	add	r0, sp, #0x20
	adds	r1, r4, #0
	adds	r2, r5, #0
	movs	r3, #0xc0
	lsls	r3, r3, #2
	bl	func_08008F14
	ldr	r1, [sp, #0xa8]
	str	r1, [sp, #0x9c]
	ldr	r1, [r6, #4]
	ldr	r0, [r6, #0xc]
	cmp	r1, r0
	beq	.L08086800
	cmp	r1, #0
	beq	.L080867E2
	adds	r0, r1, #0
	ldr	r1, [sp, #0x9c]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L080867E2:
	ldr	r0, [r6, #4]
	adds	r0, #0x10
	str	r0, [r6, #4]
	movs	r5, #1
	add	sb, r5
	b	.L080868CE
	.word	0x1C380000
	.word	0x1C340000
	.word	0xF53C0000
	.word	0x0774080F
	.byte	0x00
	.byte	0x00
.L08086800:
	mov	r8, r1
	movs	r0, #1
	str	r0, [sp, #0x88]
	ldr	r0, [r6]
	subs	r0, r1, r0
	asrs	r4, r0, #4
	str	r4, [sp, #0x84]
	add	r1, sp, #0x88
	add	r0, sp, #0x84
	cmp	r4, #1
	bhs	.L08086818
	adds	r0, r1, #0
.L08086818:
	ldr	r0, [r0]
	adds	r0, r4, r0
	cmp	r0, #0
	beq	.L08086836
	lsls	r4, r0, #4
	adds	r0, r4, #0
	bl	func_080CFA7C
	mov	sl, r4
	cmp	r0, #0
	bne	.L0808683A
	mov	r0, sl
	bl	func_080D3378
	b	.L0808683A
.L08086836:
	movs	r0, #0
	mov	sl, r0
.L0808683A:
	adds	r5, r0, #0
	str	r5, [sp, #0xb0]
	ldr	r2, [r6]
	mov	ip, r5
	movs	r1, #1
	add	sb, r1
	cmp	r2, r8
	beq	.L08086866
.L0808684A:
	mov	r3, ip
	cmp	r3, #0
	beq	.L0808685C
	mov	r0, ip
	adds	r1, r2, #0
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808685C:
	adds	r2, #0x10
	movs	r4, #0x10
	add	ip, r4
	cmp	r2, r8
	bne	.L0808684A
.L08086866:
	mov	r5, ip
	ldr	r0, [sp, #0x88]
	cmp	r0, #1
	bne	.L08086882
	cmp	r5, #0
	beq	.L0808687E
	adds	r0, r5, #0
	ldr	r1, [sp, #0x9c]
	ldm	r1!, {r2, r3, r4}
	stm	r0!, {r2, r3, r4}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808687E:
	adds	r5, #0x10
	b	.L080868AA
.L08086882:
	mov	r8, r0
	adds	r2, r5, #0
	cmp	r0, #0
	beq	.L080868A8
.L0808688A:
	cmp	r2, #0
	beq	.L0808689A
	adds	r0, r2, #0
	ldr	r1, [sp, #0x9c]
	ldm	r1!, {r3, r4, r5}
	stm	r0!, {r3, r4, r5}
	ldr	r1, [r1]
	str	r1, [r0]
.L0808689A:
	movs	r5, #1
	rsbs	r5, r5, #0
	add	r8, r5
	adds	r2, #0x10
	mov	r0, r8
	cmp	r0, #0
	bne	.L0808688A
.L080868A8:
	adds	r5, r2, #0
.L080868AA:
	ldr	r2, [r6, #4]
	ldr	r0, [r6]
	adds	r1, r0, #0
	cmp	r0, r2
	beq	.L080868BA
.L080868B4:
	adds	r1, #0x10
	cmp	r1, r2
	bne	.L080868B4
.L080868BA:
	cmp	r0, #0
	beq	.L080868C2
	bl	func_080CFAE4
.L080868C2:
	ldr	r0, [sp, #0xb0]
	add	r0, sl
	ldr	r1, [sp, #0xb0]
	str	r1, [r6]
	str	r5, [r6, #4]
	str	r0, [r6, #0xc]
.L080868CE:
	mov	r2, sb
	cmp	r2, #8
	bhi	.L080868D6
	b	.L08086722
.L080868D6:
	movs	r2, #0
	movs	r1, #0xf
	ldr	r3, [pc, #0xcc]
	adds	r0, r7, r3
.L080868DE:
	strb	r2, [r0]
	subs	r0, #0x84
	subs	r1, #1
	cmp	r1, #0
	bge	.L080868DE
	adds	r0, r7, #0
	bl	func_080851B8
	adds	r5, r0, #0
	ldr	r0, [r7, #0x1c]
	movs	r4, #0xc
	ldrsh	r1, [r7, r4]
	bl	func_080758E4
	ldr	r0, [r7, #0x1c]
	adds	r1, r5, #0
	adds	r1, #8
	lsls	r1, r1, #0x13
	asrs	r1, r1, #0x10
	bl	func_08075A80
	ldr	r0, [r7, #0x10]
	lsls	r0, r0, #2
	adds	r0, r0, r7
	movs	r5, #0xaa
	lsls	r5, r5, #2
	adds	r0, r0, r5
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_08085A80
	adds	r0, r7, #0
	bl	func_08008920
	add	r1, sp, #0xc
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
	ldr	r0, [pc, #0x68]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0xc]
	ldr	r1, [pc, #0x5c]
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
	movs	r6, #0
	str	r6, [sp, #0xa0]
	.size func_08086580, .-func_08086580

@ ------------------------------------------------------------
@ func_08086972  @ ROM 0x086972  (90 bytes, 39 ins)  [Stan: sub_08086DFA @ 08086DFA]
@   refs: 0x080869D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08086972
	.type func_08086972, %function
func_08086972:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	ldr	r3, [sp, #0xc]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	bge	.L0808698E
	bl	func_08087C8C
.L0808698E:
	ldr	r0, [sp, #0xa0]
	cmp	r0, #0
	beq	.L080869B4
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	movs	r0, #1
	rsbs	r0, r0, #0
	bl	func_08087C96
	muls	r4, r2, r4
	movs	r0, r0
	ldr	r7, [pc, #0x300]
	lsrs	r6, r1, #0x20
	lsrs	r1, r1, #2
	movs	r0, r0
.L080869B4:
	ldr	r1, [pc, #0x14]
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #0xc
	bls	.L080869C2
	bl	func_08087C8C
.L080869C2:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x000006A4
	.word	0x080869D4
	.word	0x08086A08
	.word	0x080872DC
	.word	0x0808743C
	.word	0x08087638
	.word	0x080877F0
	.word	0x080879A0
	.word	0x080879A0
	.word	0x080879D0
	.word	0x08087A00
	.word	0x08087A2C
	.word	0x08087A9C
	.word	0x08087C24
	.word	0x08087C64
	.word	0x69396978
	.word	0xD0084288
	.word	0x19C00088
	.word	0x009222AA
	.word	0x68011880
	.word	0xF7FF1C38
	.word	0x6938F82F
	.word	0x23A96178
	.word	0x18FC009B
	.word	0x1C386821
	.word	0xFFFCF041
	.word	0x19784D10
	.word	0x28007800
	.word	0xF000D101
	.word	0xAB04FC23
	.word	0x00806938
	.word	0x18203004
	.word	0x00A16804
	.word	0x00891909
	.word	0x1C184A09
	.word	0xC9641889
	.word	0xC944C064
	.word	0x6918C044
	.word	0xD1002801
	.word	0x2801E248
	.word	0x2800DC08
	.word	0xF001D00E
	.word	0x0000F90B
	.word	0x000006A1
	.word	0x080FF53C
	.word	0xD1002802
	.word	0x2803E0C8
	.word	0xE289D100
	.word	0xF8FEF001
	.word	0x4B0C68B9
	.word	0x680218C8
	.word	0x98062300
	.word	0xD2004282
	.word	0x469A2301
	.word	0xD0132B00
	.word	0x1C384907
	.word	0xFC80F043
	.word	0x00A424D2
	.word	0x21B41938
	.word	0xF890F7CA
	.word	0x19794D03
	.word	0xFFE5F000
	.word	0x00001AA8
	.word	0x080FF6C4
	.word	0x000006A4
	.word	0x00F626BE
	.word	0xF7861988
	.word	0x4905F9B9
	.word	0xD90D4288
	.word	0x1C384904
	.word	0xFC64F043
	.word	0x18394803
	.word	0xFFCFF000
	.word	0x000003E6
	.word	0x080FF6E4
	.word	0x000006A4
	.word	0x21BE68B8
	.word	0x184000C9
	.word	0xF9A2F786
	.word	0x1A09493F
	.word	0x68B89129
	.word	0x00D222BE
	.word	0xF7861880
	.word	0xA90CF999
	.word	0xF7C72207
	.word	0xAD23FF35
	.word	0x1C289904
	.word	0xFA02F787
	.word	0x18FC4B37
	.word	0x70264656
	.word	0xF7871C28
	.word	0x4681F9FF
	.word	0x1C20464D
	.word	0xFBF6F04C
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF04C1C28
	.word	0x1C05FBED
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xFAF2F04C
	.word	0x19504642
	.word	0x70034653
	.word	0x46A94D27
	.word	0xF04C1C20
	.word	0x1826FBDB
	.word	0x216346B0
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFBD2F04C
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF04C1C2A
	.word	0x4640FAD7
	.word	0x20001941
	.word	0x481B7008
	.word	0x46816800
	.word	0xF04C1C20
	.word	0x1821FBBF
	.word	0x21634688
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFBB6F04C
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF04C1C2A
	.word	0x4642FABB
	.word	0x20001951
	.word	0x1C207008
	.word	0xFBA6F04C
	.word	0x46981823
	.word	0x1A0E2163
	.word	0xD1002E00
	.word	0xA80CE140
	.word	0xFB9CF04C
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0xA90C4640
	.word	0x0000E12F
	.word	0x000003E7
	.word	0x00003B34
	.word	0x080FF70C
	.word	0x08118A10
	.word	0x4D0C68BB
	.word	0x68011958
	.word	0x98062200
	.word	0xD2004281
	.word	0x2A002201
	.word	0x4908D014
	.word	0xF0431C38
	.word	0x26D2FBBD
	.word	0x19B800B6
	.word	0xF7C921B4
	.word	0x4804FFCD
	.word	0xF0001839
	.word	0x0000FF22
	.word	0x00001AA8
	.word	0x080FF6C4
	.word	0x000006A4
	.word	0xD2012C03
	.word	0xF816F001
	.word	0xD9042C05
	.word	0xD1002C06
	.word	0xF001E140
	.word	0x2500F80F
	.word	0x18584907
	.word	0xF788214A
	.word	0x1C06FE7B
	.word	0x4C0568B8
	.word	0xF7861900
	.word	0x0600FFC7
	.word	0xD0052800
	.word	0xE0212563
	.word	0x00001C38
	.word	0x00001C34
	.word	0x4A1B68B8
	.word	0xF7861880
	.word	0x1C01FFA7
	.word	0x308D4668
	.word	0xF7867001
	.word	0x2200FF31
	.word	0x42889904
	.word	0x2201D100
	.word	0xD00B2A00
	.word	0x190068B8
	.word	0xFFB2F786
	.word	0xD0052863
	.word	0x190068B8
	.word	0xFFACF786
	.word	0x1A0D2163
	.word	0x23E068B8
	.word	0x18C0009B
	.word	0xF7849904
	.word	0x1971FB87
	.word	0x91291809
	.word	0xD1132900
	.word	0x1C384907
	.word	0xFB5EF043
	.word	0x00A424D2
	.word	0x21B41938
	.word	0xFF6EF7C9
	.word	0x19794D03
	.word	0xFEC3F000
	.word	0x00001C34
	.word	0x080FF714
	.word	0x000006A4
	.word	0x4E6D68B8
	.word	0x99041980
	.word	0xFE5EF788
	.word	0x20001C06
	.word	0x68B84680
	.word	0x008921E0
	.word	0x99041840
	.word	0xFB90F784
	.word	0x68B81C04
	.word	0x19404D65
	.word	0xFF6AF786
	.word	0x28000600
	.word	0x68B8D115
	.word	0xF7861940
	.word	0x1C01FF51
	.word	0x308E4668
	.word	0xF7867001
	.word	0x2200FEDB
	.word	0x42889904
	.word	0x2201D100
	.word	0xD0042A00
	.word	0x194068B8
	.word	0xFF5CF786
	.word	0x46424680
	.word	0x190018B0
	.word	0x2207A909
	.word	0xFE06F7C7
	.word	0x358F466D
	.word	0x1C289904
	.word	0xFEC0F786
	.word	0x18FC4B51
	.word	0x46B22600
	.word	0x70204650
	.word	0xF7861C28
	.word	0x4681FEBB
	.word	0x1C20464D
	.word	0xFAC4F04C
	.word	0x46881821
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF04C1C28
	.word	0x1C05FABB
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2A4649
	.word	0xF9C0F04C
	.word	0x19504642
	.word	0x70034653
	.word	0x46A94D40
	.word	0xF04C1C20
	.word	0x1826FAA9
	.word	0x216346B0
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFAA0F04C
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF04C1C2A
	.word	0x4640F9A5
	.word	0x20001941
	.word	0x48347008
	.word	0x46816800
	.word	0xF04C1C20
	.word	0x1821FA8D
	.word	0x21634688
	.word	0x2E001A0E
	.word	0x4648D00F
	.word	0xFA84F04C
	.word	0x42B51C05
	.word	0x1C35D900
	.word	0x46494640
	.word	0xF04C1C2A
	.word	0x4642F989
	.word	0x20001951
	.word	0x1C207008
	.word	0xFA74F04C
	.word	0x46981823
	.word	0x1A0E2163
	.word	0xD00F2E00
	.word	0xF04CA809
	.word	0x1C05FA6B
	.word	0xD90042B5
	.word	0x46401C35
	.word	0x1C2AA909
	.word	0xF970F04C
	.word	0x19714646
	.word	0x70082000
	.word	0x6800481A
	.word	0x1C204680
	.word	0xFA58F04C
	.word	0x21631826
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xFA50F04C
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46411C30
	.word	0xF04C1C22
	.word	0x1931F955
	.word	0x70082000
	.word	0x1839480A
	.word	0xF0431C38
	.word	0x490CFAA5
	.word	0x99061878
	.word	0x23059A29
	.word	0xF8F2F043
	.word	0x18B94A09
	.word	0x60082002
	.word	0xFEE0F000
	.word	0x00001C38
	.word	0x00001C34
	.word	0x00003B34
	.word	0x080FF70C
	.word	0x08118A10
	.word	0x081189FC
	.word	0x00000684
	.word	0x000006A4
	.word	0x18F94B02
	.word	0x60082003
	.word	0xFECAF000
	.word	0x000006A4
	.word	0x4C0C68B9
	.word	0x68021908
	.word	0x98062300
	.word	0xD2004282
	.word	0x2B002301
	.word	0x4908D014
	.word	0xF0431C38
	.word	0x25D2FA4B
	.word	0x197800AD
	.word	0xF7C921B4
	.word	0x4E04FE5B
	.word	0xF00019B9
	.word	0x0000FDB0
	.word	0x00001AA8
	.word	0x080FF6C4
	.word	0x000006A4
	.word	0x00ED25BE
	.word	0xF7851948
	.word	0x1C04FF87
	.word	0x194068B8
	.word	0xF85AF786
	.word	0x1C381C05
	.word	0xFAE0F7FF
	.word	0x42841B64
	.word	0x4904D10C
	.word	0xF0431C38
	.word	0x4803FA25
	.word	0xF0001839
	.word	0x0000FD90
	.word	0x080FF740
	.word	0x000006A4
	.word	0x1C384907
	.word	0xFA18F043
	.word	0x008921D2
	.word	0x21B51878
	.word	0xFE28F7C9
	.word	0x18B94A03
	.word	0x60082004
	.word	0xFE7AF000
	.word	0x080FF758
	.word	0x000006A4
	.word	0x23019A04
	.word	0x210F425B
	.word	0x19384C09
	.word	0x38086003
	.word	0x29003901
	.word	0x2A07DAFA
	.word	0xE09FD000
	.word	0x24BE68B8
	.word	0x190000E4
	.word	0xF838F786
	.word	0x26004680
	.word	0x0000E01B
	.word	0x00000724
	.word	0x42402001
	.word	0xD0014580
	.word	0xD0114546
	.word	0x190068B8
	.word	0xF7861C31
	.word	0x1C05F9E3
	.word	0xD0092D00
	.word	0xF97AF014
	.word	0x28000600
	.word	0x1C28D104
	.word	0xFBE4F014
	.word	0xD0062802
	.word	0x68B83601
	.word	0xF7851900
	.word	0x4286FF23
	.word	0x68B8D3E0
	.word	0x00E424BE
	.word	0xF7851900
	.word	0x4286FF1B
	.word	0x4904D10C
	.word	0xF0431C38
	.word	0x4D03F9C3
	.word	0xF0001979
	.word	0x0000FD2E
	.word	0x080FF788
	.word	0x000006A4
	.word	0x19BA4E09
	.word	0x00C020E6
	.word	0x68101839
	.word	0x30040080
	.word	0x1A401810
	.word	0x68111080
	.word	0x60111A09
	.word	0x46892100
	.word	0x46A22600
	.word	0x0000E03C
	.word	0x0000072C
	.word	0x42402001
	.word	0xD0014580
	.word	0xD0324546
	.word	0x445068B8
	.word	0xF7861C31
	.word	0x1C05F999
	.word	0xD02A2D00
	.word	0xF930F014
	.word	0x28000600
	.word	0x1C28D125
	.word	0xFB9AF014
	.word	0xD1202802
	.word	0x4B162209
	.word	0x680818F9
	.word	0xD808280F
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x464D6008
	.word	0x490F00EC
	.word	0x19001878
	.word	0x1C386006
	.word	0x22001C31
	.word	0xF9C8F7FF
	.word	0x00D222D6
	.word	0x190918B9
	.word	0x23016008
	.word	0x36014499
	.word	0x445068B8
	.word	0xFEB8F785
	.word	0xD3BF4286
	.word	0xF7EE69F8
	.word	0x1C38FCA1
	.word	0xE0A2211E
	.word	0x0000072C
	.word	0x000006AC
	.word	0x24BE68B8
	.word	0x190000E4
	.word	0xFF98F785
	.word	0x26004680
	.word	0x2001E018
	.word	0x45804240
	.word	0x4546D001
	.word	0x68B8D011
	.word	0x1C311900
	.word	0xF95AF786
	.word	0x2D001C05
	.word	0xF014D009
	.word	0x0600F8DD
	.word	0xD1042800
	.word	0xF0141C28
	.word	0x2801FBED
	.word	0x3601D006
	.word	0x190068B8
	.word	0xFE86F785
	.word	0xD3E04286
	.word	0x24BE68B8
	.word	0x190000E4
	.word	0xFE7EF785
	.word	0xD1094286
	.word	0x1C384903
	.word	0xF926F043
	.word	0xF00034B4
	.word	0x0000FC91
	.word	0x080FF7A4
	.word	0x197A4D09
	.word	0x00F626E6
	.word	0x681019B9
	.word	0x30040080
	.word	0x1A401810
	.word	0x68111080
	.word	0x60111A09
	.word	0x46812000
	.word	0x46A02600
	.word	0x0000E046
	.word	0x0000072C
	.word	0x21BE68B8
	.word	0x184000C9
	.word	0xFF48F785
	.word	0x42492101
	.word	0xD0054288
	.word	0x444068B8
	.word	0xFF40F785
	.word	0xD0324286
	.word	0x444068B8
	.word	0xF7861C31
	.word	0x1C05F909
	.word	0xD02A2D00
	.word	0xF88CF014
	.word	0x28000600
	.word	0x1C28D125
	.word	0xFB9CF014
	.word	0xD1202801
	.word	0x4B26220A
	.word	0x680818F9
	.word	0xD808280F
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x464D6008
	.word	0x491F00EC
	.word	0x19001878
	.word	0x1C386006
	.word	0x22011C31
	.word	0xF924F7FF
	.word	0x00D222D6
	.word	0x190918B9
	.word	0x23016008
	.word	0x36014499
	.word	0x444068B8
	.word	0xFE14F785
	.word	0xD3B54286
	.word	0xF7EE69F8
	.word	0x1C38FBFD
	.word	0xF7FE211F
	.word	0x1C05F8D3
	.word	0x81BC2400
	.word	0x00F626C9
	.word	0x202819B9
	.word	0x69F86008
	.word	0x5EB9220C
	.word	0xFBDEF7EE
	.word	0x1C2969F8
	.word	0x04C93108
	.word	0xF7EE1409
	.word	0x613CFC0D
	.word	0x42402001
	.word	0x4B056178
	.word	0x200118F9
	.word	0xF0006008
	.word	0x0000FD09
	.word	0x0000072C
	.word	0x000006AC
	.word	0x000006A4
	.size func_08086972, .-func_08086972

@ ------------------------------------------------------------
@ func_08087288  @ ROM 0x087288  (76 bytes, 30 ins)  [Stan: sub_08087710 @ 08087710]
@   refs: 0x080FF7C0, 0x080FF7FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087288
	.type func_08087288, %function
func_08087288:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	bne	.L0808729A
	bl	func_08087C8C
.L0808729A:
	movs	r4, #0xd5
	lsls	r4, r4, #3
	adds	r0, r7, r4
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L080872B4
	ldr	r1, [pc, #8]
	adds	r0, r7, #0
	bl	func_080CA3B0
	b	.L080872BC
	.word	0x080FF7C0
.L080872B4:
	ldr	r1, [pc, #0x1c]
	adds	r0, r7, #0
	bl	func_080CA3B0
.L080872BC:
	movs	r5, #0xd2
	lsls	r5, r5, #2
	adds	r0, r7, r5
	movs	r1, #0xb4
	bl	func_08050BDC
	ldr	r6, [pc, #0xc]
	adds	r1, r7, r6
	movs	r0, #0xb
	str	r0, [r1]
	bl	func_08087C8C
	.word	0x080FF7FC
	.word	0x000006A4
	.word	0x69396978
	.word	0xD0084288
	.word	0x19C00088
	.word	0x00C921E6
	.word	0x68011840
	.word	0xF7FE1C38
	.word	0x6938FBC5
	.word	0x4A346178
	.word	0x680118B8
	.word	0xF0411C38
	.word	0x4B32FB93
	.word	0x780418F8
	.word	0xD06B2C00
	.word	0x197C4D30
	.word	0x46B22600
	.word	0x70204650
	.word	0x00C96939
	.word	0x00D222D6
	.word	0x184018B8
	.word	0xAB096800
	.word	0x46414698
	.word	0xF7C72200
	.word	0x1C20FB2B
	.word	0xFFFAF04B
	.word	0x46A91825
	.word	0x1A0E217F
	.word	0xD00F2E00
	.word	0xF04B4640
	.word	0x1C05FFF1
	.word	0xD90042B5
	.word	0x46481C35
	.word	0x1C2A4641
	.word	0xFEF6F04B
	.word	0x1970464E
	.word	0x70014651
	.word	0x46904A1B
	.word	0xF04B1C20
	.word	0x1826FFDF
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04B4640
	.word	0x1C04FFD7
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xFEDCF04B
	.word	0x20001931
	.word	0x4B0E7008
	.word	0x25D218F9
	.word	0x197C00AD
	.word	0x4B0E4A0D
	.word	0x90002000
	.word	0x90029001
	.word	0xF7C91C20
	.word	0x1C20FC03
	.word	0xF7C921B4
	.word	0x4E09FC0F
	.word	0x200A19B9
	.word	0xF0006008
	.word	0x0000FC61
	.word	0x0000072C
	.word	0x000006A1
	.word	0x00003AB4
	.word	0x080FF810
	.word	0x080FF820
	.word	0x080FF828
	.word	0x000006A4
	.word	0x18784912
	.word	0x28007800
	.word	0xF000D101
	.word	0x69F8FC4B
	.word	0xFB1AF7EE
	.word	0xF7FD1C38
	.word	0x1C05FEDB
	.word	0x22C981BC
	.word	0x18B900D2
	.word	0x60082028
	.word	0x230C69F8
	.word	0xF7EE5EF9
	.word	0x69F8FAFD
	.word	0x31081C29
	.word	0x140904C9
	.word	0xFB2CF7EE
	.word	0x19784D03
	.word	0x613C6004
	.word	0xFBF1F000
	.word	0x000006A3
	.word	0x000006A4
	.word	0xF7811C38
	.word	0x1C04FA49
	.word	0x40042001
	.word	0xD1002C00
	.word	0x4E1CE0D4
	.word	0x694119B8
	.word	0xF0424688
	.word	0xAB04FF55
	.word	0x009222A9
	.word	0x693818BC
	.word	0x30040080
	.word	0x68001820
	.word	0x18090081
	.word	0x4A140089
	.word	0x18891C18
	.word	0xC064C964
	.word	0xC060C960
	.word	0x491168B8
	.word	0x68991840
	.word	0x434A4642
	.word	0xF0131C11
	.word	0x1C38F933
	.word	0xFD6EF040
	.word	0x18F94B0C
	.word	0x60082007
	.word	0x00806938
	.word	0x18243004
	.word	0x2C006824
	.word	0x68B8D112
	.word	0x00E424BE
	.word	0x46411900
	.word	0xFEB0F785
	.word	0xE0824904
	.word	0x00000684
	.word	0x080FF53C
	.word	0x00001AA8
	.word	0x000006A4
	.word	0x080FF830
	.word	0xD9002C05
	.word	0x2C03E080
	.word	0xE07DD200
	.word	0x68B82400
	.word	0x19804E10
	.word	0xFB94F786
	.word	0x28000600
	.word	0x4645D01C
	.word	0xD9012D63
	.word	0x46802063
	.word	0x19AD68BD
	.word	0xAC24AE09
	.word	0x1C209904
	.word	0xFB00F786
	.word	0x1C307821
	.word	0xF7864642
	.word	0x1C28FB55
	.word	0x22021C31
	.word	0xFE16F04B
	.word	0x46882100
	.word	0x0000E02B
	.word	0x00001C34
	.word	0x4A2268B8
	.word	0xF7861880
	.word	0x1C01FB5D
	.word	0x30914668
	.word	0xF7867001
	.word	0x2200FAE7
	.word	0x42889904
	.word	0x2201D100
	.word	0xD0172A00
	.word	0x198068B8
	.word	0xFB68F786
	.word	0xD0112863
	.word	0x198068B8
	.word	0xFB62F786
	.word	0x1A0C2163
	.word	0xD20045A0
	.word	0x68B84644
	.word	0x1C211980
	.word	0xFB62F786
	.word	0x1B1B4643
	.word	0x24014698
	.word	0x2D004645
	.word	0x68B8D026
	.word	0x19804E0C
	.word	0x46429904
	.word	0xFC8AF788
	.word	0x45901C02
	.word	0x2401D000
	.word	0xD0192A00
	.word	0x21E068B8
	.word	0x18400089
	.word	0xF7839904
	.word	0x2C00FFED
	.word	0x4903D008
	.word	0x0000E007
	.word	0x00001C34
	.word	0x00001C38
	.word	0x080FF870
	.word	0x1C384902
	.word	0xFEF2F042
	.word	0x0000E006
	.word	0x080FF8BC
	.word	0x1C384907
	.word	0xFEEAF042
	.word	0x00D222D5
	.word	0x210118B8
	.word	0x23D27001
	.word	0x18F8009B
	.word	0xF7C921B4
	.word	0xE34BFAF5
	.word	0x080FF900
	.word	0xF7811C38
	.word	0x2102F96B
	.word	0x28004008
	.word	0x4D04D00C
	.word	0xF0421978
	.word	0x4E03FE7B
	.word	0x600419B8
	.word	0x0000E2FF
	.word	0x00000684
	.word	0x000006A4
	.word	0x18394804
	.word	0x28007A08
	.word	0xE32FD100
	.word	0xF0421C08
	.word	0xE32BFDB5
	.word	0x00000684
	.word	0x6938AC04
	.word	0x19C00080
	.word	0x008921AA
	.word	0x68001840
	.word	0x18090081
	.word	0x4A120089
	.word	0x18891C20
	.word	0xC02CC92C
	.word	0xC044C944
	.word	0x4B0F68B8
	.word	0xF78618C0
	.word	0x0600FAD7
	.word	0xD0192800
	.word	0x4C0B68BD
	.word	0xAE09192D
	.word	0x3492466C
	.word	0x21491C20
	.word	0xFA46F786
	.word	0x1C307821
	.word	0xF7862201
	.word	0x1C28FA9B
	.word	0x22021C31
	.word	0xFD5CF04B
	.word	0x0000E012
	.word	0x080FF53C
	.word	0x00001C34
	.word	0x4D0968B8
	.word	0x21491940
	.word	0xF962F788
	.word	0xD00F2800
	.word	0x194068B8
	.word	0x22012149
	.word	0xFBF6F788
	.word	0x1C384903
	.word	0xFE76F042
	.word	0x0000E02A
	.word	0x00001C38
	.word	0x080FF900
	.word	0x26E068B8
	.word	0x198000B6
	.word	0xF7832149
	.word	0x2800FE89
	.word	0x4906D110
	.word	0xF0421C38
	.word	0x21D2FE63
	.word	0x18780089
	.word	0xF7C921B4
	.word	0x4A02FA73
	.word	0xE1C818B9
	.word	0x080FF714
	.word	0x000006A4
	.word	0x23E068B8
	.word	0x18C0009B
	.word	0x22012149
	.word	0xFF3AF783
	.word	0x1C384933
	.word	0xFE4AF042
	.word	0x4C3268B8
	.word	0x99061900
	.word	0xFFE8F012
	.word	0xF0401C38
	.word	0x25D5FC23
	.word	0x197900ED
	.word	0x70082001
	.word	0x00B626D2
	.word	0x21B419B8
	.word	0xFA4CF7C9
	.word	0x008020A9
	.word	0x68081839
	.word	0xD0012800
	.word	0x60083801
	.word	0x28006808
	.word	0x3801D001
	.word	0x68086008
	.word	0xD0012800
	.word	0x60083801
	.word	0x68082207
	.word	0xD8082827
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x22086008
	.word	0x009B23A9
	.word	0x680818F9
	.word	0xD8082827
	.word	0x30040080
	.word	0x28001808
	.word	0x6002D000
	.word	0x30016808
	.word	0x69F86008
	.word	0xF944F7EE
	.word	0xF7FD1C38
	.word	0x1C05FD05
	.word	0x81BC2400
	.word	0x00F626C9
	.word	0x202819B9
	.word	0x69F86008
	.word	0x5EB9220C
	.word	0xF926F7EE
	.word	0x1C2969F8
	.word	0x04C93108
	.word	0xF7EE1409
	.word	0x4B05F955
	.word	0x613C18F9
	.word	0x42402001
	.word	0xE0EE6178
	.word	0x080FF8BC
	.word	0x00001AA8
	.word	0x000006A4
	.word	0x00A424D4
	.word	0x68061938
	.word	0xD0002E03
	.word	0xAB04E246
	.word	0x00806938
	.word	0x25AA19C0
	.word	0x194000AD
	.word	0x00816800
	.word	0x00891809
	.word	0x1C184A26
	.word	0xC9341889
	.word	0xC914C034
	.word	0x68B8C014
	.word	0x19404D23
	.word	0xF0126899
	.word	0x1C38FF65
	.word	0xFBA0F040
	.word	0x28019804
	.word	0xA90BD14A
	.word	0x880A2425
	.word	0x1C184B1D
	.word	0x43204010
	.word	0x25B88008
	.word	0x1C30784A
	.word	0x43284010
	.word	0x24017048
	.word	0x1C18884A
	.word	0x43204010
	.word	0x78C88048
	.word	0x432E4006
	.word	0x888870CE
	.word	0x43234003
	.word	0xAC09808B
	.word	0x1C202600
	.word	0xF04B2206
	.word	0x71A6FC67
	.word	0x490EAD10
	.word	0x9000200E
	.word	0x1C221C28
	.word	0xF013230E
	.word	0x68B8FF77
	.word	0x00C921BE
	.word	0x1C291840
	.word	0xFDC4F785
	.word	0x20011C04
	.word	0x42844240
	.word	0x4A05D10C
	.word	0xE08818B9
	.word	0x080FF53C
	.word	0x00001AA8
	.word	0xFFFFFC00
	.word	0x080FF508
	.word	0x000006A4
	.word	0x18F84B01
	.word	0xE0496006
	.word	0x000043D8
	.word	0xD0002802
	.word	0xA919E1DA
	.word	0x880A2425
	.word	0x1C184B1B
	.word	0x43204010
	.word	0x784A8008
	.word	0x40101C30
	.word	0x43202408
	.word	0x25027048
	.word	0x1C18884A
	.word	0x43284010
	.word	0x78C88048
	.word	0x43264006
	.word	0x888870CE
	.word	0x432B4003
	.word	0xAC17808B
	.word	0x1C202500
	.word	0xF04B2206
	.word	0x71A5FC19
	.word	0x490CAD09
	.word	0x9000200E
	.word	0x1C221C28
	.word	0xF013230E
	.word	0x68B8FFCF
	.word	0x00C921BE
	.word	0x1C291840
	.word	0xFD94F785
	.word	0x20011C04
	.word	0x42844240
	.word	0x4A03D108
	.word	0xE03A18B9
	.word	0xFFFFFC00
	.word	0x080FF508
	.word	0x000006A4
	.word	0x18F94B0D
	.word	0x60082001
	.word	0x490C9803
	.word	0x2201300C
	.word	0xF7812301
	.word	0x1C38FD09
	.word	0xFFEAF780
	.word	0x99036882
	.word	0xF04B6912
	.word	0x4D06FBA7
	.word	0x200C1979
	.word	0x4E056008
	.word	0x600419B8
	.word	0x0000E17E
	.word	0x000043D8
	.word	0x00000889
	.word	0x000006A4
	.word	0x000043DC
	.word	0x1C384909
	.word	0xFD04F042
	.word	0x008921D2
	.word	0x21B41878
	.word	0xF914F7C9
	.word	0x00D222D5
	.word	0x200118B9
	.word	0x4B037008
	.word	0x200718F9
	.word	0xE1616008
	.word	0x080FF910
	.word	0x000006A4
	.word	0x00A424D4
	.word	0x68001938
	.word	0xD0002803
	.word	0x4906E156
	.word	0xF0421C38
	.word	0x25D2FCE5
	.word	0x197800AD
	.word	0xF7C921B4
	.word	0x4E02F8F5
	.word	0xE04A19B9
	.word	0x080FF944
	.word	0x000006A4
	.word	0x008921D4
	.word	0x68001878
	.word	0xD0002803
	.word	0x2001E13E
	.word	0x61784240
	.word	0x009222D2
	.word	0xF7C918B8
	.word	0x4B02F8E5
	.word	0x200018F9
	.word	0xE1316008
	.word	0x000006A4
	.word	0x00A424D4
	.word	0x68001938
	.word	0xD0002803
	.word	0x69F8E128
	.word	0xFFF8F7ED
	.word	0xF7FD1C38
	.word	0x1C05FBB9
	.word	0x81BC2400
	.word	0x00F626C9
	.word	0x202819B9
	.word	0x69F86008
	.word	0x5EB9220C
	.word	0xFFDAF7ED
	.word	0x1C2969F8
	.word	0x04C93108
	.word	0xF7EE1409
	.word	0x613CF809
	.word	0x42402001
	.word	0x49076178
	.word	0xF0421C38
	.word	0x23D2FC99
	.word	0x18F8009B
	.word	0xF7C921B4
	.word	0x4C03F8A9
	.word	0x20081939
	.word	0xE0FB6008
	.word	0x080FF944
	.word	0x000006A4
	.word	0x00AD25D4
	.word	0x68001978
	.word	0xD0002803
	.word	0x26D2E0F0
	.word	0x19BC00B6
	.word	0xF7C91C20
	.word	0x2801F863
	.word	0x2802D003
	.word	0xE0A3D100
	.word	0x6938E0E4
	.word	0x19C000C0
	.word	0x18404948
	.word	0x68006841
	.word	0x6020AC25
	.word	0x68B86061
	.word	0x18804A45
	.word	0xF0126861
	.word	0x1C38FD97
	.word	0xFA46F040
	.word	0x23BE68B8
	.word	0x18C000DB
	.word	0xF7856821
	.word	0x4C3FFCD5
	.word	0x4E3F193D
	.word	0xF04B1C30
	.word	0x1C04FC17
	.word	0xD9002C7F
	.word	0x1C28247F
	.word	0x1C221C31
	.word	0xFB1CF04B
	.word	0x26001928
	.word	0x700646B1
	.word	0x46804837
	.word	0xF04B1C28
	.word	0x182EFC05
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04B4640
	.word	0x1C04FBFD
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xFB02F04B
	.word	0x46491930
	.word	0x68B87001
	.word	0xF7813014
	.word	0x4681FFD3
	.word	0x18BC4A26
	.word	0x1C2046C8
	.word	0xFBE6F04B
	.word	0x217F1826
	.word	0x2D001A0D
	.word	0x4640D00E
	.word	0xFBDEF04B
	.word	0x42AC1C04
	.word	0x1C2CD900
	.word	0x46491C30
	.word	0xF04B1C22
	.word	0x1931FAE3
	.word	0x70082000
	.word	0x18FC4B19
	.word	0x46A84D1B
	.word	0xF04B1C20
	.word	0x1826FBCB
	.word	0x1A0D217F
	.word	0xD00E2D00
	.word	0xF04B4640
	.word	0x1C04FBC3
	.word	0xD90042AC
	.word	0x1C301C2C
	.word	0x1C224641
	.word	0xFAC8F04B
	.word	0x20001931
	.word	0x4E0C7008
	.word	0x1C3819B9
	.word	0xFBF2F042
	.word	0x008921D2
	.word	0x21B51878
	.word	0xF802F7C9
	.word	0x18B94A0A
	.word	0x60082009
	.word	0x00DB23D5
	.word	0x200118F9
	.word	0xE04F7008
	.word	0x000006AC
	.word	0x00001AA8
	.word	0x00003AB4
	.word	0x080FF508
	.word	0x080FF960
	.word	0x080FF974
	.word	0x000006A4
	.word	0xF7C81C20
	.word	0x4C04FFED
	.word	0x21011938
	.word	0x20016001
	.word	0x61784240
	.word	0x0000E036
	.word	0x000006A4
	.word	0x00AD25D4
	.word	0x68001978
	.word	0xD12D2803
	.word	0x68119A03
	.word	0x43084248
	.word	0xDB272800
	.word	0x96282601
	.word	0x1C104907
	.word	0x2201300C
	.word	0xF7812301
	.word	0x1C38FB99
	.word	0xFE7AF780
	.word	0x99036882
	.word	0xF04B6912
	.word	0xE015FA37
	.word	0x00000889
	.word	0x68199B03
	.word	0x43084248
	.word	0xDB0D2800
	.word	0x18784905
	.word	0x68986804
	.word	0x1C1868C2
	.word	0xF04B2103
	.word	0x1C20FA25
	.word	0x0000E007
	.word	0x000043DC
	.word	0xF0411C38
	.word	0xF7FEFA1F
	.word	0xB02DFE6E
	.word	0x4698BC38
	.word	0x46AA46A1
	.word	0xBC02BCF0
	.word	0x00004708
	.size func_08087288, .-func_08087288

@ ------------------------------------------------------------
@ func_08087CA8  @ ROM 0x087CA8  (60 bytes, 28 ins)  [Stan: func_08088168 @ 08088168]
@   refs: 0x080E716C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087CA8
	.type func_08087CA8, %function
func_08087CA8:
	push	{r4, r5, r6, lr}
	mov	r6, r8
	push	{r6}
	adds	r4, r0, #0
	adds	r5, r1, #0
	mov	r8, r2
	adds	r6, r3, #0
	ldr	r0, [pc, #0x2c]
	str	r0, [r4]
	ldr	r0, [pc, #0x2c]
	bl	func_080005D4
	mov	r1, r8
	adds	r2, r6, #0
	bl	func_080850FC
	str	r0, [r4, #4]
	ldr	r1, [r5]
	movs	r0, #0
	str	r0, [r5]
	str	r1, [r4, #8]
	str	r6, [r4, #0xc]
	mov	r0, r8
	str	r0, [r4, #0x10]
	adds	r0, r4, #0
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E716C
	.word	0x000043E0
	.size func_08087CA8, .-func_08087CA8

@ ------------------------------------------------------------
@ func_08087CEC  @ ROM 0x087CEC  (60 bytes, 27 ins)  [Stan: func_080881AC @ 080881AC]
@   refs: 0x080E716C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087CEC
	.type func_08087CEC, %function
func_08087CEC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L08087D08
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08087D08:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L08087D1A
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L08087D1A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E716C
	.size func_08087CEC, .-func_08087CEC

@ ------------------------------------------------------------
@ func_08087D2C  @ ROM 0x087D2C  (192 bytes, 86 ins)  [Stan: func_080881EC @ 080881EC]
@   refs: 0x080E50A4, 0x080E51D4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087D2C
	.type func_08087D2C, %function
func_08087D2C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x14
	mov	r8, r0
	adds	r5, r1, #0
	ldr	r0, [r5, #4]
	bl	func_08086580
	mov	sb, r0
	movs	r0, #1
	rsbs	r0, r0, #0
	cmp	sb, r0
	beq	.L08087DD0
	ldr	r0, [r5, #4]
	bl	func_08085A64
	adds	r4, r0, #0
	movs	r0, #1
	mov	sl, r0
	cmp	r4, #0
	beq	.L08087D60
	movs	r1, #2
	mov	sl, r1
.L08087D60:
	movs	r0, #0x10
	bl	func_080005D4
	adds	r2, r0, #0
	ldr	r3, [r5, #8]
	movs	r6, #0
	str	r6, [r5, #8]
	str	r3, [sp, #4]
	movs	r7, #1
	cmp	r4, #0
	beq	.L08087D78
	movs	r7, #2
.L08087D78:
	add	r4, sp, #4
	ldr	r1, [r5, #0x10]
	ldr	r0, [pc, #0x48]
	str	r0, [r2]
	str	r6, [sp, #4]
	str	r3, [r2, #4]
	str	r1, [r2, #8]
	str	r7, [r2, #0xc]
	str	r2, [sp]
	movs	r0, #0x14
	bl	func_080005D4
	ldr	r3, [sp]
	str	r6, [sp]
	ldr	r2, [r5, #0x10]
	ldr	r1, [pc, #0x34]
	str	r1, [r0]
	str	r6, [sp, #8]
	str	r3, [r0, #4]
	str	r2, [r0, #8]
	mov	r1, sl
	str	r1, [r0, #0xc]
	mov	r1, sb
	strb	r1, [r0, #0x10]
	str	r4, [sp, #0xc]
	str	r0, [sp, #0x10]
	str	r6, [sp, #4]
	mov	r1, r8
	str	r0, [r1]
	ldr	r1, [sp]
	cmp	r1, #0
	beq	.L08087DDA
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
	b	.L08087DDA
	.word	0x51D40000
	.word	0x50A4080E
	.byte	0x0E
	.byte	0x08
.L08087DD0:
	ldr	r1, [r5, #8]
	movs	r0, #0
	str	r0, [r5, #8]
	mov	r0, r8
	str	r1, [r0]
.L08087DDA:
	mov	r0, r8
	add	sp, #0x14
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_08087D2C, .-func_08087D2C

@ ------------------------------------------------------------
@ func_08087DEC  @ ROM 0x087DEC  (78 bytes, 37 ins)  [Stan: func_080882AC @ 080882AC]
@   refs: 0x080E717C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087DEC
	.type func_08087DEC, %function
func_08087DEC:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	bl	func_080CD9AC
	ldr	r0, [pc, #0x44]
	str	r0, [r6, #4]
	adds	r0, r6, #0
	adds	r0, #0x98
	movs	r5, #0
	strb	r5, [r0]
	adds	r2, r6, #0
	adds	r2, #0xfc
	ldr	r0, [r6, #8]
	ldr	r3, [pc, #0x38]
	adds	r1, r0, r3
	str	r1, [r2]
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r2, r6, r1
	adds	r3, #0xc
	adds	r1, r0, r3
	str	r1, [r2]
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r4, r6, r1
	movs	r3, #0xfa
	lsls	r3, r3, #1
	adds	r0, r0, r3
	bl	func_0800C028
	str	r0, [r4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r6, r1
	str	r5, [r0]
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E717C
	.word	0x00001C2C
	.size func_08087DEC, .-func_08087DEC

@ ------------------------------------------------------------
@ func_08087E44  @ ROM 0x087E44  (14 bytes, 6 ins)  [Stan: func_08088304 @ 08088304]
@   refs: 0x080E717C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087E44
	.type func_08087E44, %function
func_08087E44:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080E2CA4
	pop	{r0}
	bx	r0
	.word	0x080E717C
	.size func_08087E44, .-func_08087E44

@ ------------------------------------------------------------
@ func_08087E58  @ ROM 0x087E58  (472 bytes, 83 ins)  [Stan: func_08088318 @ 08088318]
@   refs: 0x08087F14, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08087E58
	.type func_08087E58, %function
func_08087E58:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r5, #0
	cmp	r5, r7
	bhs	.L08087EE2
.L08087E66:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r0, [r0]
	adds	r1, r5, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08087EDC
	movs	r4, #0
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L08087E96
	cmp	r0, #1
	beq	.L08087EA8
	b	.L08087EBC
.L08087E96:
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DCC0
	b	.L08087EB8
.L08087EA8:
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	func_0800DF64
.L08087EB8:
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
.L08087EBC:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08087ECC
	movs	r4, #0xb0
	lsls	r4, r4, #1
.L08087ECC:
	ldr	r0, [r6, #0x78]
	movs	r1, #1
	str	r1, [sp]
	adds	r1, r5, #0
	ldr	r2, [pc, #0x34]
	adds	r3, r4, #0
	bl	func_080CAB14
.L08087EDC:
	adds	r5, #1
	cmp	r5, r7
	blo	.L08087E66
.L08087EE2:
	adds	r4, r6, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08087EF4
	b	.L08088028
.L08087EF4:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L08087F00
	b	.L08088028
.L08087F00:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x083ED9FC
	.word	0x08087F14
	.word	0x08087F2C
	.word	0x08087F64
	.word	0x08087FA0
	.word	0x08087FD4
	.word	0x0808801C
	.word	0x08088028
	.word	0xA8016821
	.word	0xF95CF787
	.word	0xF785A801
	.word	0x0400FEC3
	.word	0x68210C05
	.word	0xF787A801
	.word	0xA801F997
	.word	0xF8D8F787
	.word	0x28000600
	.word	0x25B0D001
	.word	0x6FB0006D
	.word	0x1C2A4901
	.word	0x0000E055
	.word	0x083ED9FC
	.word	0xF7876820
	.word	0x1C01F967
	.word	0x300D4668
	.word	0xF7857001
	.word	0x0400FFF7
	.word	0x68210C05
	.word	0xF787A801
	.word	0xA801F979
	.word	0xF8BAF787
	.word	0x28000600
	.word	0x25B0D001
	.word	0x6FB0006D
	.word	0x1C2A4901
	.word	0x0000E037
	.word	0x083ED9FC
	.word	0x4A0568B0
	.word	0xF0131880
	.word	0x2800FAE1
	.word	0x6FB0D10A
	.word	0x4A034902
	.word	0x0000E029
	.word	0x00001C70
	.word	0x08311B84
	.word	0x000003DA
	.word	0x49026FB0
	.word	0x009222DD
	.word	0x0000E01D
	.word	0x08311B84
	.word	0xF7876820
	.word	0x1C01F9A5
	.word	0x228268B0
	.word	0x188000D2
	.word	0xFC46F784
	.word	0xD01D2800
	.word	0xFB7AF013
	.word	0xD1072800
	.word	0x49016FB0
	.word	0xE0064A01
	.word	0x08311B84
	.word	0x0000073D
	.word	0x49036FB0
	.word	0x23014A03
	.word	0xF978F043
	.word	0x0000E00A
	.word	0x08311B84
	.word	0x00000734
	.word	0x49046FB0
	.word	0x23012235
	.word	0xF96CF043
.L08088028:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_08087E58, .-func_08087E58

@ ------------------------------------------------------------
@ func_08088034  @ ROM 0x088034  (126 bytes, 53 ins)  [Stan: func_080884F4 @ 080884F4]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08088034
	.type func_08088034, %function
func_08088034:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	mov	r8, r1
	movs	r5, #0
	add	r7, sp, #8
.L08088044:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r0, [r0]
	mov	r2, r8
	lsls	r1, r2, #3
	adds	r1, r1, r5
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08088098
	adds	r0, r7, #0
	add	r1, sp, #4
	bl	func_0800DE98
	adds	r0, r7, #0
	bl	func_0800DCC0
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	add	r0, sp, #4
	bl	func_0800DED0
	ldr	r1, [r6, #0x7c]
	str	r0, [sp]
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldr	r2, [pc, #8]
	adds	r3, r4, #0
	bl	func_080CBF38
	b	.L080880A0
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08088098:
	ldr	r0, [r6, #0x7c]
	adds	r1, r5, #0
	bl	func_080CC5FC
.L080880A0:
	adds	r5, #1
	cmp	r5, #7
	bls	.L08088044
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_08088034, .-func_08088034

@ ------------------------------------------------------------
@ func_080880B4  @ ROM 0x0880B4  (26 bytes, 11 ins)  [Stan: func_08088574 @ 08088574]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080880B4
	.type func_080880B4, %function
func_080880B4:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	bl	func_080CE390
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08088034
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080880B4, .-func_080880B4

@ ------------------------------------------------------------
@ func_080880D0  @ ROM 0x0880D0  (26 bytes, 11 ins)  [Stan: func_08088590 @ 08088590]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080880D0
	.type func_080880D0, %function
func_080880D0:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	bl	func_080CE3D0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_08088034
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_080880D0, .-func_080880D0

@ ------------------------------------------------------------
@ func_080880EC  @ ROM 0x0880EC  (216 bytes, 94 ins)  [Stan: func_080885AC @ 080885AC]
@   refs: 0x080FF9B0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080880EC
	.type func_080880EC, %function
func_080880EC:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #8
	adds	r5, r0, #0
	movs	r7, #0
	adds	r6, r5, #0
	adds	r6, #0x98
	strb	r7, [r6]
	cmp	r1, #0
	bne	.L0808811A
	adds	r4, r5, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808819A
	ldr	r2, [r4]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080CEF10
	b	.L08088198
.L0808811A:
	cmp	r1, #8
	bgt	.L08088154
	movs	r2, #0x80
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
	str	r0, [sp]
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808819A
	ldr	r2, [sp]
	str	r2, [sp, #4]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080CF2BC
	b	.L08088198
.L08088154:
	adds	r0, r5, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	adds	r0, r5, #0
	movs	r2, #0
	bl	func_080CD994
	lsls	r4, r4, #3
	adds	r6, r4, r0
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r0, [r4]
	adds	r1, r6, #0
	bl	func_0800B7EC
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808819A
	ldr	r0, [r4]
	adds	r1, r6, #0
	bl	func_0800B7EC
	adds	r1, r0, #0
	mov	r0, sp
	bl	func_0800DE98
	mov	r0, sp
	bl	func_0800DDB4
.L08088198:
	adds	r7, r0, #0
.L0808819A:
	cmp	r7, #0
	beq	.L080881AE
	adds	r0, r5, #0
	adds	r0, #0x80
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	b	.L080881BC
.L080881AE:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
.L080881BC:
	add	sp, #8
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FF9B0
	.size func_080880EC, .-func_080880EC

@ ------------------------------------------------------------
@ func_080881C8  @ ROM 0x0881C8  (1304 bytes, 432 ins)  [Stan: func_08088688 @ 08088688]
@   refs: 0x08088294, 0x080FF9B4, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080881C8
	.type func_080881C8, %function
func_080881C8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r7, r0, #0
	mov	r8, r1
	str	r2, [sp, #0x28]
	movs	r0, #1
	str	r0, [sp, #0x2c]
	cmp	r1, #0
	bne	.L080881E4
	b	.L080886CC
.L080881E4:
	cmp	r1, #8
	ble	.L080881EA
	b	.L080883B6
.L080881EA:
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	mov	sb, r4
	cmp	r0, #0
	beq	.L08088278
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L08088224
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	bne	.L08088226
.L08088224:
	movs	r1, #1
.L08088226:
	cmp	r1, #0
	beq	.L0808822C
	b	.L080886CC
.L0808822C:
	ldr	r0, [r7, #0x78]
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #0xc]
	movs	r3, #1
	bl	func_080CB5E4
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	add	r5, sp, #0x10
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800FCC4
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [sp, #0x10]
	str	r1, [sp, #0x14]
	bl	func_0800F3F8
	b	.L080886CC
.L08088278:
	mov	r3, sb
	ldr	r0, [r3]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L08088286
	b	.L080886CC
.L08088286:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x08088294
	.word	0x080882AC
	.word	0x080882AC
	.word	0x08088606
	.word	0x08088606
	.word	0x08088606
	.word	0x080886CC
	.word	0x1C386FBC
	.word	0x22004641
	.word	0xFB6EF045
	.word	0x1C201C01
	.word	0xFC1CF042
	.word	0xC81CA901
	.word	0xAC06C11C
	.word	0xF0426FB8
	.word	0xC80EFC1F
	.word	0x2100C40E
	.word	0x28009802
	.word	0x9803D002
	.word	0xD1002800
	.word	0x29002101
	.word	0x6FB8D13D
	.word	0x9A039902
	.word	0xF0432301
	.word	0x6FBCF979
	.word	0x46411C38
	.word	0xF0452200
	.word	0x1C01FB4B
	.word	0x9B089A07
	.word	0x90002001
	.word	0xF0421C20
	.word	0xA804FD9F
	.word	0x6821464C
	.word	0xFFAEF786
	.word	0xF7876820
	.word	0xAE05F829
	.word	0x00402080
	.word	0x682C183D
	.word	0x46411C38
	.word	0xF0452200
	.word	0x1C02FB31
	.word	0x1C211C30
	.word	0xFCC4F787
	.word	0x1C38682C
	.word	0x22004641
	.word	0xFB26F045
	.word	0x1C201C01
	.word	0xFCB6F787
	.word	0x60019904
	.word	0x68084649
	.word	0x91099905
	.word	0xF84CF787
	.word	0x6FB8E1B4
	.word	0xFAAEF043
	.word	0x1C386FBC
	.word	0x22004641
	.word	0xFB10F045
	.word	0x9A071C01
	.word	0x20019B08
	.word	0x1C209000
	.word	0xFD64F042
	.word	0x464AA809
	.word	0xF7866811
	.word	0x464BFF73
	.word	0xF7866818
	.word	0x2480FFED
	.word	0x19380064
	.word	0x1C386804
	.word	0x22004641
	.word	0xFAF6F045
	.word	0x1C201C01
	.word	0xFC86F787
	.word	0x60019909
	.byte	0x8A
	.byte	0xE1
.L080883B6:
	adds	r0, r7, #0
	mov	r1, r8
	ldr	r2, [sp, #0x28]
	bl	func_080CD994
	str	r0, [sp, #0x30]
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r0, [r1]
	ldr	r1, [sp, #0x30]
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080884B8
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080883F4
	b	.L080886CC
.L080883F4:
	ldr	r5, [r4]
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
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
	bl	func_0800F390
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [sp, #0x30]
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DF14
	ldr	r5, [r7, #0x78]
	ldr	r6, [pc, #0x5c]
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800DE98
	adds	r0, r4, #0
	bl	func_0800DCC0
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r3, #1
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r0, [r0]
	ldr	r3, [sp, #0x28]
	cmp	r0, r3
	beq	.L08088460
	b	.L080886CC
.L08088460:
	mov	r4, sl
	ldr	r0, [r4]
	ldr	r1, [sp, #0x30]
	bl	func_0800B7EC
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088490
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	b	.L080886CC
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08088490:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x30]
	bl	func_0800B7EC
	bl	func_0800DED0
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L080886CC
.L080884B8:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #4
	ble	.L080884C4
	b	.L080886CC
.L080884C4:
	cmp	r0, #1
	blt	.L080884CA
	b	.L080886C8
.L080884CA:
	cmp	r0, #0
	beq	.L080884D0
	b	.L080886CC
.L080884D0:
	add	r2, sp, #8
	mov	sb, r2
	ldr	r1, [r4]
	mov	r0, sb
	bl	func_0800F1EC
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080884EA
	b	.L08088610
.L080884EA:
	add	r0, sp, #4
	bl	func_0800DED0
	cmp	r0, #1
	bls	.L080884F6
	b	.L080886BC
.L080884F6:
	ldr	r0, [r4]
	bl	func_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080885CC
	ldr	r0, [r4]
	bl	func_0800F370
	ldr	r4, [r4]
	add	r5, sp, #0xc
	adds	r0, r5, #0
	add	r1, sp, #4
	bl	func_0800DE98
	ldrb	r1, [r5]
	mov	r0, sp
	adds	r0, #0xd
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0xe
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r4, #0
	bl	func_0800F390
	mov	r4, sl
	ldr	r0, [r4]
	ldr	r1, [sp, #0x30]
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r4, sp, #0x10
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	ldr	r4, [r7, #0x78]
	ldr	r6, [pc, #0x58]
	adds	r0, r5, #0
	add	r1, sp, #4
	bl	func_0800DE98
	adds	r0, r5, #0
	bl	func_0800DCC0
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r3, #1
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r0, [r0]
	ldr	r1, [sp, #0x28]
	cmp	r0, r1
	beq	.L0808859E
	b	.L080886CC
.L0808859E:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sb
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [sp, #0x2c]
	str	r2, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	bl	func_080CBF38
	b	.L080886CC
	.word	0x083ED9FC
.L080885CC:
	mov	r0, sb
	bl	func_0800DC94
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800DE98
	adds	r0, r4, #0
	bl	func_0800DC94
	eors	r0, r5
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L08088606
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r4, [sp, #0x2c]
	str	r4, [r0]
.L08088606:
	movs	r0, #0
	str	r0, [sp, #0x2c]
	b	.L080886CC
	.word	0x080FF9B4
.L08088610:
	ldr	r0, [r4]
	bl	func_0800F368
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080886A4
	ldr	r0, [r4]
	bl	func_0800F370
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x30]
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0xc
	add	r4, sp, #0x10
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r0, [r0]
	ldr	r2, [sp, #0x28]
	cmp	r0, r2
	bne	.L080886CC
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, r8
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sb
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x10]
	ldr	r0, [sp, #0x2c]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
	b	.L080886CC
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L080886A4:
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r2, [sp, #0x2c]
	str	r2, [r0]
.L080886BC:
	movs	r3, #0
	str	r3, [sp, #0x2c]
	b	.L080886CC
	.word	0xF9B40000
	.byte	0x0F
	.byte	0x08
.L080886C8:
	movs	r4, #0
	str	r4, [sp, #0x2c]
.L080886CC:
	add	r1, sp, #0x2c
	ldrb	r0, [r1]
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_080881C8, .-func_080881C8

@ ------------------------------------------------------------
@ func_080886E0  @ ROM 0x0886E0  (2594 bytes, 1087 ins)  [Stan: func_08088BA0 @ 08088BA0]
@   refs: 0x080FF9B4, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_080886E0
	.type func_080886E0, %function
func_080886E0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x60
	adds	r7, r0, #0
	str	r1, [sp, #0x2c]
	mov	sl, r2
	movs	r0, #1
	str	r0, [sp, #0x30]
	cmp	r2, #0
	bne	.L0808870C
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	b	.L08088870
.L0808870C:
	ldr	r1, [sp, #0x2c]
	cmp	r1, #0
	beq	.L08088714
	b	.L080888F4
.L08088714:
	mov	r2, sl
	cmp	r2, #8
	bgt	.L08088728
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080881C8
	bl	func_08089600
.L08088728:
	movs	r3, #0xfc
	adds	r3, r3, r7
	mov	r8, r3
	ldr	r0, [r3]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088750
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sl
	bl	func_080881C8
	bl	func_08089600
.L08088750:
	mov	r4, r8
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #0
	beq	.L0808875E
	b	.L0808887E
.L0808875E:
	mov	r2, r8
	ldr	r1, [r2]
	add	r0, sp, #4
	bl	func_0800F274
	mov	r3, sp
	adds	r3, #8
	str	r3, [sp, #0x34]
	adds	r0, r3, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r4, r7, #0
	adds	r4, #0x94
	str	r4, [sp, #0x3c]
	ldr	r0, [r4]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sl
	bl	func_080CD994
	str	r0, [sp, #0x38]
	add	r6, sp, #0xc
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	sb, r0
	ldr	r0, [r0]
	ldr	r1, [sp, #0x38]
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #0xc]
	adds	r0, r6, #0
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088838
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08088816
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_0800F370
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [sp, #0x38]
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0x10
	add	r4, sp, #0x14
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x15
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x16
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x10]
	str	r0, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [sp, #0x34]
	bl	func_08089102
.L08088816:
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r2, [sp, #0x30]
	str	r2, [r0]
	bl	func_08089160
	movs	r0, r0
	.word	0x080FF9B4
.L08088838:
	ldr	r0, [sp, #0x34]
	bl	func_0800DC94
	adds	r5, r0, #0
	add	r4, sp, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	bl	func_0800DE98
	adds	r0, r4, #0
	bl	func_0800DC94
	eors	r0, r5
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L08088886
	adds	r0, r6, #0
	bl	func_0800DED0
	cmp	r0, #1
	bne	.L0808887E
	ldr	r4, [sp, #0x3c]
	ldr	r0, [r4]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sl
.L08088870:
	bl	func_080881C8
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x30]
	bl	func_08089600
.L0808887E:
	movs	r0, #0
	str	r0, [sp, #0x30]
	bl	func_08089600
.L08088886:
	adds	r0, r6, #0
	bl	func_0800DED0
	cmp	r0, #0x63
	bne	.L08088894
	bl	func_08089120
.L08088894:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L080888D6
	mov	r2, r8
	ldr	r0, [r2]
	bl	func_0800F370
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [sp, #0x38]
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DEE4
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r1, sb
	ldr	r0, [r1]
	ldr	r1, [sp, #0x38]
	bl	func_0808954C
.L080888D6:
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldr	r3, [sp, #0x30]
	str	r3, [r0]
	b	.L08088E6C
	.word	0x080FF9B4
.L080888F4:
	ldr	r0, [sp, #0x2c]
	cmp	r0, #8
	ble	.L080888FC
	b	.L08088EDA
.L080888FC:
	mov	r1, sl
	cmp	r1, #8
	ble	.L08088904
	b	.L08088ACE
.L08088904:
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r4, sp, #0x18
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_080CAAF8
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	add	r4, sp, #0x10
	mov	r8, r4
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r5, r7, r0
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0x10]
	add	r6, sp, #0x24
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0x24]
	mov	r0, r8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088990
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088990
	bl	func_08089600
.L08088990:
	mov	r0, r8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088A08
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x28
	bl	func_0800EFCC
	ldr	r0, [sp, #0x28]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x1c]
	ldr	r3, [sp, #0x20]
	ldr	r0, [sp, #0x30]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CAE4C
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	bl	func_08089600
.L08088A08:
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088A62
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x28
	bl	func_0800EFCC
	ldr	r0, [sp, #0x28]
	str	r0, [r4]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x10]
	str	r1, [r0]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L08088AAE
.L08088A62:
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x24]
	str	r1, [r0]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x10]
	str	r1, [r0]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x1c]
	ldr	r3, [sp, #0x20]
	ldr	r0, [sp, #0x30]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CAE4C
.L08088AAE:
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #0xc]
	ldr	r0, [sp, #0x30]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CAE4C
	bl	func_08089600
.L08088ACE:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r7, r1
	str	r1, [sp, #0x40]
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sl
	bl	func_080CD994
	mov	sb, r0
	add	r4, sp, #8
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r2, r7, r2
	str	r2, [sp, #0x44]
	ldr	r0, [r2]
	mov	r1, sb
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #8]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	mov	r8, r4
	cmp	r0, #0
	beq	.L08088BFC
	mov	r0, r8
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088B36
	bl	func_08089600
.L08088B36:
	add	r5, sp, #0xc
	adds	r0, r5, #0
	mov	r1, r8
	bl	func_0800DE98
	ldr	r3, [sp, #0x40]
	ldr	r4, [r3]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	mov	r8, r0
	add	r6, sp, #0x10
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x15
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x16
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r6, #0
	bl	func_0800EFE4
	ldr	r0, [sp, #0x10]
	mov	r4, r8
	str	r0, [r4]
	ldr	r1, [sp, #0x44]
	ldr	r0, [r1]
	mov	r1, sb
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DF14
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x2c]
	ldr	r0, [sp, #0x30]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080CAB14
	ldr	r1, [sp, #0x44]
	ldr	r0, [r1]
	mov	r1, sb
	bl	func_0800B7EC
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088BE4
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	bl	func_080894BE
	movs	r0, r0
	.word	0x083ED9FC
.L08088BE4:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r2, [sp, #0x44]
	ldr	r0, [r2]
	mov	r1, sb
	bl	func_0808954C
.L08088BFC:
	mov	r0, r8
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088CE0
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L08088C14
	b	func_08089160
.L08088C14:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088C3C
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r4, #0x84
	lsls	r4, r4, #1
	adds	r0, r7, r4
	ldr	r1, [sp, #0x30]
	b	func_080891AA
	.word	0x080FF9B4
.L08088C3C:
	add	r6, sp, #0xc
	adds	r0, r6, #0
	add	r1, sp, #4
	bl	func_0800F084
	ldr	r3, [sp, #0x44]
	ldr	r0, [r3]
	mov	r1, sb
	bl	func_0800B7EC
	mov	r8, r0
	add	r5, sp, #0x10
	add	r4, sp, #0x14
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x15
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x16
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x10]
	mov	r4, r8
	str	r0, [r4]
	ldr	r0, [sp, #0x40]
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0x10]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #4]
	ldr	r1, [sp, #0x30]
	str	r1, [sp]
	b	func_08089112
	.word	0x083ED9FC
.L08088CE0:
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L08088CEC
	b	func_080891AC
.L08088CEC:
	add	r5, sp, #0xc
	adds	r0, r5, #0
	add	r1, sp, #4
	bl	func_0800F084
	add	r4, sp, #0x10
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0800DE98
	adds	r0, r5, #0
	bl	func_0800DC94
	adds	r6, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC94
	cmp	r6, r0
	beq	.L08088D1E
	mov	r0, r8
	bl	func_0800DED0
	cmp	r0, #1
	beq	.L08088D1E
	b	func_08089160
.L08088D1E:
	add	r0, sp, #0xc
	bl	func_0800DC94
	adds	r4, r0, #0
	add	r0, sp, #0x10
	bl	func_0800DC94
	cmp	r4, r0
	bne	.L08088D32
	b	.L08088E3C
.L08088D32:
	mov	r0, r8
	bl	func_0800DED0
	str	r0, [sp, #0x48]
	cmp	r0, #1
	beq	.L08088D40
	b	.L08088E3C
.L08088D40:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088D68
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r4, #0x84
	lsls	r4, r4, #1
	adds	r0, r7, r4
	ldr	r1, [sp, #0x48]
	b	func_080891AA
	.word	0x080FF9B4
.L08088D68:
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r0, [r0]
	mov	r1, sb
	bl	func_0800B7EC
	adds	r4, r0, #0
	add	r0, sp, #0x14
	mov	sb, r0
	add	r5, sp, #0x18
	adds	r0, r5, #0
	add	r1, sp, #0xc
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r5]
	movs	r2, #0x19
	add	r2, sp, r2
	mov	r8, r2
	ldrb	r0, [r2]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r6, sp
	adds	r6, #0x1a
	ldrb	r1, [r6]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	mov	r0, sb
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x14]
	str	r0, [r4]
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	add	r1, sp, #0x10
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r5]
	mov	r2, r8
	ldrb	r0, [r2]
	lsls	r0, r0, #8
	orrs	r0, r1
	ldrb	r1, [r6]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	mov	r0, sb
	bl	func_0800EFE4
	ldr	r0, [sp, #0x14]
	str	r0, [r4]
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #0x10
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r6, [pc, #0x30]
	ldr	r0, [sp, #0x48]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	bl	func_080CAB14
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r1, [sp, #0x48]
	str	r1, [sp]
	b	func_0808929C
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08088E3C:
	mov	r0, r8
	bl	func_0800DED0
	cmp	r0, #0x63
	bne	.L08088E48
	b	func_080891AC
.L08088E48:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088E78
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r1, r7, r3
	movs	r0, #1
	str	r0, [r1]
.L08088E6C:
	movs	r4, #0
	str	r4, [sp, #0x30]
	b	func_08089600
	.word	0xF9B40000
	.byte	0x0F
	.byte	0x08
.L08088E78:
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r6, r7, r0
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DEE4
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x14
	bl	func_0800EFCC
	ldr	r0, [sp, #0x14]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sb
	b	func_0808954C
.L08088EDA:
	adds	r2, r7, #0
	adds	r2, #0x90
	str	r2, [sp, #0x50]
	ldr	r0, [r2]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	bl	func_080CD994
	str	r0, [sp, #0x4c]
	ldr	r3, [sp, #0x50]
	str	r3, [sp, #0x5c]
	mov	r4, sl
	cmp	r4, #8
	ble	.L08088EFE
	b	func_080892AC
.L08088EFE:
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	sb, r0
	ldr	r0, [r0]
	ldr	r1, [sp, #0x4c]
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r5, sp, #8
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r6, r7, r1
	ldr	r4, [r6]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #8]
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	mov	r8, r5
	cmp	r0, #0
	beq	.L08088F4E
	mov	r0, r8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08088F4E
	b	func_08089600
.L08088F4E:
	mov	r0, r8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089024
	ldr	r4, [r6]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r6, r0, #0
	add	r5, sp, #0xc
	add	r4, sp, #0x10
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800DE98
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	bl	func_0800EFE4
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [sp, #0x4c]
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DF14
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r5, #0
	add	r1, sp, #4
	bl	func_0800DE98
	adds	r0, r5, #0
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x50]
	ldr	r0, [sp, #0x30]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080CAB14
	ldr	r1, [sp, #0x50]
	ldr	r0, [r1]
	bl	func_080CE864
	adds	r1, r7, #0
	adds	r1, #0x94
	ldr	r1, [r1]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L08088FF4
	b	func_08089600
.L08088FF4:
	mov	r2, sb
	ldr	r0, [r2]
	ldr	r1, [sp, #0x4c]
	bl	func_0800B7EC
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808900A
	b	func_080894B8
.L0808900A:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r3, sb
	ldr	r0, [r3]
	b	func_0808954A
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08089024:
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	func_08089126
	mov	r0, r8
	bl	func_0800F07C
	cmp	r0, #0
	bne	func_08089120
	mov	r0, r8
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089064
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r4, #0x84
	lsls	r4, r4, #1
	adds	r0, r7, r4
	ldr	r1, [sp, #0x30]
	b	func_080891AA
	.word	0xF9B40000
	.byte	0x0F
	.byte	0x08
.L08089064:
	ldr	r4, [r6]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r6, sp, #0xc
	adds	r0, r6, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	mov	r3, sb
	ldr	r0, [r3]
	ldr	r1, [sp, #0x4c]
	bl	func_0800B7EC
	adds	r5, r0, #0
	add	r4, sp, #0x10
	adds	r0, r4, #0
	mov	r1, r8
	bl	func_0800F084
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r5]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r4, [sp, #0x50]
	ldr	r0, [r4]
	bl	func_080CE864
	adds	r1, r7, #0
	adds	r1, #0x94
	ldr	r1, [r1]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L080890EA
	b	func_08089600
.L080890EA:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r6, #0
	mov	r1, r8
	bl	func_0800F084
	adds	r0, r6, #0
	.size func_080886E0, .-func_080886E0

@ ------------------------------------------------------------
@ func_08089102  @ ROM 0x089102  (1298 bytes, 21 ins)  [Stan: sub_080895C2 @ 080895C2]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08089102
	.type func_08089102, %function
func_08089102:
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0xc]
	ldr	r0, [sp, #0x30]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
	b	.L08089600
	.word	0x083ED9FC
	.word	0x910C2100
	.word	0x4640E26C
	.word	0xFFA8F785
	.word	0xD13D2800
	.word	0x1C28AD03
	.word	0xF7854641
	.word	0xAC04FFA5
	.word	0xA9011C20
	.word	0xFEAAF784
	.word	0xF7841C20
	.word	0x1C06FDA5
	.word	0xF7841C28
	.word	0x4286FDA1
	.word	0xA801D007
	.word	0xFEBAF784
	.word	0xD0022801
	.word	0x930C2300
	.word	0xA804E24C
	.word	0xFD94F784
	.word	0xA8031C04
	.word	0xFD90F784
	.word	0xD1004284
	.word	0xA801E242
	.word	0xFEA8F784
	.word	0x28019015
	.word	0xE23BD000
	.word	0xF7854640
	.word	0x0600FFB7
	.word	0xD0112800
	.word	0x30801C38
	.word	0x22004906
	.word	0xF7C72300
	.word	0x2484FCD9
	.word	0x19380064
	.word	0x60019915
	.word	0x920C2200
	.word	0x0000E226
	.word	0x080FF9B4
	.word	0x005B2382
	.word	0x680018F8
	.word	0xF7829913
	.word	0x1C04FB13
	.word	0x4681A805
	.word	0x1C28AD06
	.word	0x2203A903
	.word	0xFFBAF049
	.word	0x22197829
	.word	0x4690446A
	.word	0x02007810
	.word	0x466E4308
	.word	0x7831361A
	.word	0x43010409
	.word	0x22014648
	.word	0xFE34F784
	.word	0x60209805
	.word	0x005B2380
	.word	0x680418F8
	.word	0x46511C38
	.word	0xF0442200
	.word	0x1C01FBC3
	.word	0xF7861C20
	.word	0x1C04FD53
	.word	0xA9041C28
	.word	0xF0492203
	.word	0x7829FF95
	.word	0x78104642
	.word	0x43080200
	.word	0x04097831
	.word	0x46484301
	.word	0xFED6F785
	.word	0x60209805
	.word	0x1C386FBD
	.word	0x22004651
	.word	0xFBA6F044
	.word	0xA8041C04
	.word	0xFD38F784
	.word	0x041B1C03
	.word	0x4E140C1B
	.word	0x90009815
	.word	0x1C211C28
	.word	0xF0411C32
	.word	0x9917FC57
	.word	0xF0456808
	.word	0x1C39FAFB
	.word	0x68093194
	.word	0x680931BC
	.word	0xD0004288
	.word	0x6FFDE1C0
	.word	0x990B1C38
	.word	0xF0442200
	.word	0x1C04FB85
	.word	0xF784A803
	.word	0x1C03FD17
	.word	0x0C1B041B
	.word	0x92009A15
	.word	0x1C211C28
	.word	0xF0421C32
	.word	0xE1ABFE49
	.word	0x083ED9FC
	.word	0x33941C3B
	.word	0x68189316
	.word	0x680230BC
	.word	0x46511C38
	.word	0xFB6AF044
	.word	0x24824680
	.word	0x193E0064
	.word	0x99136830
	.word	0xFA8EF782
	.word	0x90016800
	.word	0x4681A802
	.word	0x46416830
	.word	0xFA86F782
	.word	0x90026800
	.word	0xF784A801
	.word	0x0600FDE9
	.word	0xD0062800
	.word	0xF7844648
	.word	0x0600FDE3
	.word	0xD0002800
	.word	0xA801E180
	.word	0xFDDCF784
	.word	0x28000600
	.word	0x6830D044
	.word	0xF7829913
	.word	0x9902FA6D
	.word	0x68306001
	.word	0xF7824641
	.word	0x1C04FA67
	.word	0x4688A903
	.word	0xF7844640
	.word	0x9803FD8F
	.word	0x6FFC6020
	.word	0x46511C38
	.word	0xF0442200
	.word	0x1C01FB2D
	.word	0xF0431C20
	.word	0x9A14F95D
	.word	0xF0456810
	.word	0x9B16FA8D
	.word	0x31BC6819
	.word	0x42886809
	.word	0xE153D000
	.word	0x1C386FFE
	.word	0x2200990B
	.word	0xFB18F044
	.word	0x46401C05
	.word	0xF7844649
	.word	0x4640FD95
	.word	0xFCA6F784
	.word	0x04241C04
	.word	0x46480C24
	.word	0xFDA8F784
	.word	0x90004A03
	.word	0x1C291C30
	.word	0xF0421C23
	.word	0xE137FDD5
	.word	0x083ED9FC
	.word	0xF7844648
	.word	0x0600FD91
	.word	0xD0352800
	.word	0x99136830
	.word	0xFA22F782
	.word	0xAD031C04
	.word	0xF7841C28
	.word	0x9803FD4B
	.word	0x68306020
	.word	0xF7824641
	.word	0x9901FA17
	.word	0x6FFC6001
	.word	0x1C3846A0
	.word	0x22004651
	.word	0xFAE2F044
	.word	0x1C281C06
	.word	0xF784A901
	.word	0x1C28FD5F
	.word	0xFC70F784
	.word	0x04241C04
	.word	0xA8010C24
	.word	0xFD72F784
	.word	0x90004A06
	.word	0x1C314640
	.word	0xF0421C23
	.word	0x9914FD9F
	.word	0xF0456808
	.word	0x9A16FA31
	.word	0xE0526811
	.word	0x083ED9FC
	.word	0x1C20AC03
	.word	0xF784A901
	.word	0x1C20FD41
	.word	0xFC3CF784
	.word	0xAC041C05
	.word	0x46491C20
	.word	0xFD38F784
	.word	0xF7841C20
	.word	0x2100FC33
	.word	0xD1004285
	.word	0x29002101
	.word	0xE091D100
	.word	0xF7844648
	.word	0x1C04FD47
	.word	0x1B2C2563
	.word	0xF784A801
	.word	0x4284FD41
	.word	0x6830D33D
	.word	0xF7829913
	.word	0x1C04F9C9
	.word	0xF784A805
	.word	0x9805FCF3
	.word	0x68306020
	.word	0xF7824641
	.word	0x1C04F9BF
	.word	0xF784A801
	.word	0x1C01FD2D
	.word	0xF7841C20
	.word	0x6FFDFD33
	.word	0x46511C38
	.word	0xF0442200
	.word	0x1C04FA85
	.word	0x46416830
	.word	0xF9ACF782
	.word	0xFD1CF784
	.word	0x1C281C02
	.word	0xF0431C21
	.word	0x9B14F85B
	.word	0xF0456818
	.word	0x9C16F9DD
	.word	0x31BC6821
	.word	0x42886809
	.word	0xE0A3D000
	.word	0x1C386FFC
	.word	0x2200990B
	.word	0xFA68F044
	.word	0x1C201C01
	.word	0xF898F043
	.word	0x6830E098
	.word	0xF7829913
	.word	0x1C04F98B
	.word	0xF7844648
	.word	0x1C01FCF9
	.word	0x1C201A69
	.word	0xFD16F784
	.word	0x46416830
	.word	0xF97EF782
	.word	0x46481C04
	.word	0xFCECF784
	.word	0x1A691C01
	.word	0xF7841C20
	.word	0x6FFDFCF1
	.word	0x46511C38
	.word	0xF0442200
	.word	0x1C04FA43
	.word	0x46416830
	.word	0xF96AF782
	.word	0xFCDAF784
	.word	0x1C281C02
	.word	0xF0431C21
	.word	0x9914F819
	.word	0xF0456808
	.word	0x9A16F99B
	.word	0x31BC6811
	.word	0x42886809
	.word	0x6FFDD162
	.word	0x990B1C38
	.word	0xF0442200
	.word	0x1C04FA27
	.word	0x99136830
	.word	0xF94EF782
	.word	0xFCBEF784
	.word	0x1C281C02
	.word	0xF0421C21
	.word	0xE04FFFFD
	.word	0x99136830
	.word	0xF942F782
	.word	0x60019902
	.word	0x46416830
	.word	0xF93CF782
	.word	0x60019901
	.word	0x1C386FFE
	.word	0x22004651
	.word	0xFA08F044
	.word	0xAB051C05
	.word	0x46404698
	.word	0xF784A901
	.word	0x4640FC83
	.word	0xFB94F784
	.word	0x04241C04
	.word	0xA8010C24
	.word	0xFC96F784
	.word	0x468A491B
	.word	0x1C309000
	.word	0x46521C29
	.word	0xF0421C23
	.word	0x9A14FCC1
	.word	0xF0456810
	.word	0x9B16F953
	.word	0x31BC6819
	.word	0x42886809
	.word	0x6FFED11A
	.word	0x990B1C38
	.word	0xF0442200
	.word	0x1C05F9DF
	.word	0x46494640
	.word	0xFC5CF784
	.word	0xF7844640
	.word	0x1C04FB6D
	.word	0x0C240424
	.word	0xF7844648
	.word	0x9000FC6F
	.word	0x1C291C30
	.word	0x1C234652
	.word	0xFC9CF042
.L08089600:
	add	r4, sp, #0x30
	ldrb	r0, [r4]
	add	sp, #0x60
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x083ED9FC
	.size func_08089102, .-func_08089102

@ ------------------------------------------------------------
@ func_08089618  @ ROM 0x089618  (2072 bytes, 882 ins)  [Stan: func_08089AD8 @ 08089AD8]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08089618
	.type func_08089618, %function
func_08089618:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x38
	adds	r7, r0, #0
	str	r1, [sp, #0x1c]
	str	r2, [sp, #0x20]
	cmp	r1, #0
	beq	.L08089630
	b	.L080897CE
.L08089630:
	movs	r0, #0xfc
	adds	r0, r0, r7
	mov	sl, r0
	ldr	r1, [r0]
	add	r0, sp, #4
	bl	func_0800F1EC
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	bl	func_080CD994
	mov	r8, r0
	add	r4, sp, #8
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r6, r7, r1
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089674
	b	.L08089784
.L08089674:
	add	r0, sp, #0xc
	mov	sb, r0
	adds	r1, r4, #0
	bl	func_0800DE98
	add	r0, sp, #4
	bl	func_0800DC94
	adds	r4, r0, #0
	mov	r0, sb
	bl	func_0800DC94
	cmp	r4, r0
	bne	.L080896D2
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DEE4
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800F370
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	bl	func_0800DED0
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L08089A24
.L080896D2:
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0x10
	add	r4, sp, #0x14
	adds	r0, r4, #0
	add	r1, sp, #4
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x15
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x16
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x10]
	str	r0, [r6]
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800F370
	mov	r0, sl
	ldr	r4, [r0]
	adds	r0, r5, #0
	mov	r1, sb
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r5]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r4, #0
	bl	func_0800F390
	ldr	r4, [r7, #0x78]
	ldr	r6, [pc, #0x3c]
	mov	r0, sb
	bl	func_0800DCC0
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r3, #1
	bl	func_080CB300
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	b	.L08089A20
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08089784:
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0xc
	add	r4, sp, #0x10
	adds	r0, r4, #0
	add	r1, sp, #4
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800F370
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	b	.L080899FC
.L080897CE:
	ldr	r0, [sp, #0x1c]
	cmp	r0, #8
	ble	.L080897D6
	b	.L08089A30
.L080897D6:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r1, r0, #0
	add	r0, sp, #4
	bl	func_0800F084
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	bl	func_080CD994
	mov	r8, r0
	add	r4, sp, #8
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r6, r7, r0
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #8]
	adds	r0, r4, #0
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089830
	b	.L0808998C
.L08089830:
	add	r1, sp, #0xc
	mov	sb, r1
	mov	r0, sb
	adds	r1, r4, #0
	bl	func_0800DE98
	add	r0, sp, #4
	bl	func_0800DC94
	adds	r4, r0, #0
	mov	r0, sb
	bl	func_0800DC94
	cmp	r4, r0
	bne	.L080898B8
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	movs	r1, #1
	bl	func_0800DEE4
	mov	r0, sl
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x10
	bl	func_0800EFCC
	ldr	r0, [sp, #0x10]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	bl	func_0800DED0
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L08089A24
.L080898B8:
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	adds	r5, r0, #0
	add	r6, sp, #0x10
	add	r4, sp, #0x18
	adds	r0, r4, #0
	add	r1, sp, #4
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
	adds	r0, r6, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x10]
	str	r0, [r5]
	mov	r1, sl
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	add	r4, sp, #0x14
	adds	r0, r4, #0
	mov	r1, sb
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x15
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x16
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r6, #0
	bl	func_0800EFE4
	ldr	r0, [sp, #0x10]
	str	r0, [r5]
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sb
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r0, [pc, #0x34]
	mov	r8, r0
	movs	r5, #1
	str	r5, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CAB14
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	str	r5, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, r8
	b	.L08089A20
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808998C:
	ldr	r0, [r6]
	mov	r1, r8
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0xc
	add	r4, sp, #0x10
	adds	r0, r4, #0
	add	r1, sp, #4
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	mov	r1, sl
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
.L080899FC:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x14]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
.L08089A20:
	bl	func_080CBF38
.L08089A24:
	adds	r7, #0x90
	str	r7, [sp, #0x34]
	b	.L08089E18
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08089A30:
	ldr	r0, [sp, #0x1c]
	ldr	r1, [sp, #0x20]
	cmp	r0, r1
	bne	.L08089A3C
	movs	r0, #0
	str	r0, [sp, #0x20]
.L08089A3C:
	adds	r4, r7, #0
	adds	r4, #0x90
	ldr	r0, [r4]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	bl	func_080CD994
	str	r0, [sp, #0x24]
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	str	r4, [sp, #0x34]
	ldr	r0, [sp, #0x20]
	cmp	r0, #0
	beq	.L08089A70
	b	.L08089C18
.L08089A70:
	mov	r1, sp
	adds	r1, #8
	str	r1, [sp, #0x28]
	movs	r0, #0xfc
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #0x28]
	bl	func_0800F1EC
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08089B88
	add	r1, sp, #0xc
	mov	sb, r1
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	adds	r1, r0, #0
	mov	r0, sb
	bl	func_0800DE98
	mov	r0, sb
	bl	func_0800DC94
	adds	r4, r0, #0
	ldr	r0, [sp, #0x28]
	bl	func_0800DC94
	cmp	r4, r0
	bne	.L08089ABA
	b	.L08089E18
.L08089ABA:
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_0800F370
	mov	r0, r8
	ldr	r4, [r0]
	add	r5, sp, #0x10
	adds	r0, r5, #0
	mov	r1, sb
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r5]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r4, #0
	bl	func_0800F390
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r4, sp, #0x14
	adds	r0, r4, #0
	ldr	r1, [sp, #0x28]
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x15
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x16
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x10]
	str	r0, [r6]
	ldr	r4, [r7, #0x78]
	ldr	r6, [pc, #0x58]
	mov	r0, sb
	bl	func_0800DCC0
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r3, #1
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L08089B5A
	b	.L08089E18
.L08089B5A:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [sp, #0x28]
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	bl	func_080CBF38
	b	.L08089E18
	.word	0x083ED9FC
.L08089B88:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0xc
	add	r4, sp, #0x10
	adds	r0, r4, #0
	ldr	r1, [sp, #0x28]
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_0800F370
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L08089BEA
	b	.L08089E18
.L08089BEA:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [sp, #0x28]
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0xc]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
	b	.L08089E18
	.word	0x083ED9FC
.L08089C18:
	mov	r0, sp
	adds	r0, #8
	str	r0, [sp, #0x2c]
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r1, r0, #0
	ldr	r0, [sp, #0x2c]
	bl	func_0800F084
	add	r0, sp, #4
	bl	func_0800DEBC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089C50
	b	.L08089D68
.L08089C50:
	mov	r0, sp
	adds	r0, #0xc
	str	r0, [sp, #0x30]
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	adds	r1, r0, #0
	ldr	r0, [sp, #0x30]
	bl	func_0800DE98
	ldr	r0, [sp, #0x30]
	bl	func_0800DC94
	adds	r4, r0, #0
	ldr	r0, [sp, #0x2c]
	bl	func_0800DC94
	cmp	r4, r0
	bne	.L08089C7C
	b	.L08089E18
.L08089C7C:
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	mov	r8, r0
	add	r1, sp, #0x10
	mov	sb, r1
	add	r4, sp, #0x14
	adds	r0, r4, #0
	ldr	r1, [sp, #0x30]
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r6, sp
	adds	r6, #0x15
	ldrb	r0, [r6]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r5, sp
	adds	r5, #0x16
	ldrb	r1, [r5]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	mov	r0, sb
	bl	func_0800EFE4
	ldr	r0, [sp, #0x10]
	mov	r1, r8
	str	r0, [r1]
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	mov	r8, r0
	adds	r0, r4, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	ldrb	r0, [r6]
	lsls	r0, r0, #8
	orrs	r0, r1
	ldrb	r1, [r5]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	mov	r0, sb
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0x10]
	mov	r1, r8
	str	r0, [r1]
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [sp, #0x30]
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r0, [pc, #0x50]
	mov	r8, r0
	movs	r6, #1
	str	r6, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CAB14
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L08089E18
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [sp, #0x2c]
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	str	r6, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CBF38
	b	.L08089E18
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L08089D68:
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x24]
	bl	func_0800B7EC
	adds	r6, r0, #0
	add	r5, sp, #0xc
	add	r4, sp, #0x10
	adds	r0, r4, #0
	ldr	r1, [sp, #0x2c]
	movs	r2, #3
	bl	func_080D314C
	ldrb	r1, [r4]
	mov	r0, sp
	adds	r0, #0x11
	ldrb	r0, [r0]
	lsls	r0, r0, #8
	orrs	r0, r1
	mov	r1, sp
	adds	r1, #0x12
	ldrb	r1, [r1]
	lsls	r1, r1, #0x10
	orrs	r1, r0
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800DE60
	ldr	r0, [sp, #0xc]
	str	r0, [r6]
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x20]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L08089E18
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [sp, #0x2c]
	bl	func_0800DCC0
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x24]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
.L08089E18:
	ldr	r1, [sp, #0x34]
	ldr	r0, [r1]
	bl	func_080CE4E0
	add	sp, #0x38
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_08089618, .-func_08089618

@ ------------------------------------------------------------
@ func_08089E34  @ ROM 0x089E34  (448 bytes, 180 ins)  [Stan: func_0808A2F4 @ 0808A2F4]
@   refs: 0x080FF9F4, 0x080FF9FC, 0x08118CB0, 0x08118CCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_08089E34
	.type func_08089E34, %function
func_08089E34:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	adds	r7, r1, #0
	cmp	r7, #0
	bne	.L08089EC0
	adds	r4, r5, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089E52
	b	.L08089FEC
.L08089E52:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #0
	beq	.L08089E62
	cmp	r0, #1
	beq	.L08089E84
	b	.L08089F36
.L08089E62:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x10]
	ldr	r3, [pc, #0x10]
	str	r7, [sp]
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	b	.L08089FDE
	.word	0x8CB00000
	.word	0xF9F40811
	.word	0xF9FC080F
	.byte	0x0F
	.byte	0x08
.L08089E84:
	ldr	r0, [r4]
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x10
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L08089F36
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x10]
	ldr	r3, [pc, #0x10]
	str	r7, [sp]
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	b	.L08089FDE
	.word	0x8CB00000
	.word	0xF9F40811
	.word	0xF9FC080F
	.byte	0x0F
	.byte	0x08
.L08089EC0:
	cmp	r7, #8
	bgt	.L08089FA0
	ldr	r4, [r5, #0x78]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L08089EE8
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L08089EEA
.L08089EE8:
	movs	r2, #1
.L08089EEA:
	adds	r6, r2, #0
	cmp	r6, #0
	beq	.L08089EF2
	b	.L08089FEC
.L08089EF2:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0xc]
	add	r0, sp, #0xc
	bl	func_0800F07C
	cmp	r0, #1
	bne	.L08089F80
	add	r0, sp, #0xc
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x11
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08089F60
.L08089F36:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #4
	str	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L08089FEC
	.word	0x08118CCC
.L08089F60:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0xc]
	ldr	r1, [r1]
	ldr	r2, [pc, #0xc]
	ldr	r3, [pc, #0x10]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	b	.L08089FDE
	.word	0x08118CB0
	.word	0x080FF9F4
	.word	0x080FF9FC
.L08089F80:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0xc]
	ldr	r1, [r1]
	ldr	r2, [pc, #0xc]
	ldr	r3, [pc, #0x10]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	b	.L08089FDE
	.word	0x08118CB0
	.word	0x080FF9F4
	.word	0x080FF9FC
.L08089FA0:
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L08089FC4
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L08089FC6
.L08089FC4:
	movs	r2, #1
.L08089FC6:
	adds	r4, r2, #0
	cmp	r4, #0
	bne	.L08089FEC
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x20]
	ldr	r3, [pc, #0x24]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
.L08089FDE:
	bl	func_08050BBC
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #3
	str	r0, [r1]
.L08089FEC:
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118CB0
	.word	0x080FF9F4
	.word	0x080FF9FC
	.size func_08089E34, .-func_08089E34

@ ------------------------------------------------------------
@ func_0808A000  @ ROM 0x08A000  (154 bytes, 66 ins)  [Stan: func_0808A4C0 @ 0808A4C0]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A000
	.type func_0808A000, %function
func_0808A000:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	cmp	r6, #0
	bne	.L0808A01C
	adds	r0, #0xfc
	ldr	r0, [r0]
	bl	func_0800F370
	ldr	r0, [r5, #0x78]
	bl	func_080CB8C4
	b	.L0808A092
.L0808A01C:
	cmp	r6, #8
	bgt	.L0808A052
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_0800FCC4
	ldr	r4, [r5, #0x78]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L0808A092
.L0808A052:
	adds	r0, r5, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080CD994
	adds	r1, r0, #0
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r5, r2
	ldr	r0, [r0]
	bl	func_0800B7EC
	adds	r4, r0, #0
	mov	r0, sp
	bl	func_0800DE48
	ldr	r0, [sp]
	str	r0, [r4]
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
.L0808A092:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0808A000, .-func_0808A000

@ ------------------------------------------------------------
@ func_0808A09C  @ ROM 0x08A09C  (1500 bytes, 277 ins)  [Stan: func_0808A55C @ 0808A55C]
@   refs: 0x0808A320, 0x080E4E68, 0x080E4FC0, 0x080FFA04, 0x080FFA0C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A09C
	.type func_0808A09C, %function
func_0808A09C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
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
	ldr	r0, [pc, #0x228]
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
	beq	.L0808A114
	cmp	r1, #0
	beq	.L0808A114
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808A114:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_08087E58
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
	ldr	r0, [pc, #0x1cc]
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
	beq	.L0808A174
	cmp	r1, #0
	beq	.L0808A174
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808A174:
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
	str	r4, [sp, #0x18]
	cmp	r5, r0
	beq	.L0808A1A0
	cmp	r0, #0
	beq	.L0808A1A0
	movs	r1, #3
	bl	func_080CDBEC
.L0808A1A0:
	str	r5, [r4]
	ldr	r1, [sp, #0x18]
	ldr	r0, [r1]
	adds	r0, #0xbc
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_08088034
	ldr	r2, [sp, #0x18]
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
	beq	.L0808A20A
	cmp	r5, #0
	beq	.L0808A20A
	ldr	r0, [pc, #0x134]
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
.L0808A20A:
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
	beq	.L0808A260
	cmp	r5, #0
	beq	.L0808A260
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
	ldr	r0, [pc, #0xb8]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L0808A260:
	mov	r2, sl
	mov	r0, r8
	str	r2, [r0]
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_080880EC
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
	ldr	r0, [pc, #0x7c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0x14]
	ldr	r1, [pc, #0x70]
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
	movs	r1, #0
	mov	r8, r1
.L0808A2C6:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080CDAD4
	ldr	r3, [sp, #0x14]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0808A2C6
	mov	r2, r8
	cmp	r2, #0
	beq	.L0808A2EC
	b	.L0808A65C
.L0808A2EC:
	ldr	r0, [r6]
	ldr	r5, [r0, #4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #4
	bhi	.L0808A2C6
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080FFA04
	.word	0x080FFA0C
	.word	0x080E4E68
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0808A320
	.word	0x0808A334
	.word	0x0808A592
	.word	0x0808A5C8
	.word	0x0808A606
	.word	0x0808A63A
	.word	0xF77E1C38
	.word	0x2140FAD1
	.word	0x28004008
	.word	0x6830D00C
	.word	0x28096840
	.word	0x280DDD04
	.word	0x1C38DC02
	.word	0xFEBEF7FD
	.word	0xF0426830
	.word	0xE03EFF7D
	.word	0xF77E1C38
	.word	0x2180FABD
	.word	0x28004008
	.word	0x6830D00A
	.word	0x280D6840
	.word	0x1C38DD02
	.word	0xFE9EF7FD
	.word	0xF0426830
	.word	0xE02CFFCD
	.word	0xF77E1C38
	.word	0x2110FAAB
	.word	0x28004008
	.word	0x6830D003
	.word	0xF8A6F043
	.word	0x1C38E021
	.word	0xFAA0F77E
	.word	0x40082120
	.word	0xD0032800
	.word	0xF0436830
	.word	0xE016F833
	.word	0x1C382400
	.word	0xFA94F77E
	.word	0x21010A00
	.word	0x29004001
	.word	0x1C38D107
	.word	0xFA8CF77E
	.word	0x21020A00
	.word	0x29004001
	.word	0x2401D000
	.word	0xD0082C00
	.word	0xF0436830
	.word	0x1C38F8D9
	.word	0x21CB300C
	.word	0xFBC8F77E
	.word	0x1C38E0CC
	.word	0xFA74F77E
	.word	0x40082101
	.word	0xD1002800
	.word	0x464AE08B
	.word	0x1C186813
	.word	0x78003084
	.word	0xD1102800
	.word	0x68416830
	.word	0xDC042908
	.word	0x22001C18
	.word	0xF840F044
	.word	0x9A06E0B4
	.word	0x30BC6810
	.word	0x1C186802
	.word	0xF838F044
	.word	0x6830E0AC
	.word	0x1C186844
	.word	0xFA18F044
	.word	0xD1444284
	.word	0x68084649
	.word	0xFA12F044
	.word	0xDD1A2809
	.word	0x68109A06
	.word	0x680430BC
	.word	0x68084649
	.word	0xFA0AF044
	.word	0xD0104284
	.word	0x6810464A
	.word	0xFA02F044
	.word	0x68301C01
	.word	0x1C386842
	.word	0xF93CF7FE
	.word	0x28000600
	.word	0x2284D114
	.word	0x18B80052
	.word	0x4649E042
	.word	0xF0446808
	.word	0x1C04F9F1
	.word	0x6810464A
	.word	0xF9EEF044
	.word	0x1C381C02
	.word	0xF7FD1C21
	.word	0x0600FE9B
	.word	0xD00E2800
	.word	0x68416830
	.word	0xF7FD1C38
	.word	0x1C38FE25
	.word	0x21C5300C
	.word	0xFB64F77E
	.word	0x68084649
	.word	0xF816F044
	.word	0x2284E064
	.word	0x18B80052
	.word	0x4649E01E
	.word	0xF0446808
	.word	0x1C01F9CD
	.word	0x68426830
	.word	0xF7FE1C38
	.word	0x0600F907
	.word	0xD00E2800
	.word	0x68416830
	.word	0xF7FD1C38
	.word	0x1C38FE05
	.word	0x21C5300C
	.word	0xFB44F77E
	.word	0x6810464A
	.word	0xFFF6F043
	.word	0x2184E044
	.word	0x18780049
	.word	0x28016800
	.word	0x1C38D03E
	.word	0x21C7300C
	.word	0xFB34F77E
	.word	0x1C38E038
	.word	0xF9E0F77E
	.word	0x40082102
	.word	0xD0252800
	.word	0x6811464A
	.word	0x30841C08
	.word	0x28007800
	.word	0x1C08D003
	.word	0xFFD8F043
	.word	0x9A05E026
	.word	0x42486811
	.word	0x28004308
	.word	0x2001DB20
	.word	0x49084680
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFF18F77E
	.word	0xF77E1C38
	.word	0x6882F9F9
	.word	0x69129905
	.word	0xFDB6F048
	.word	0x0000E00E
	.word	0x00000889
	.word	0xF77E1C38
	.word	0x2108F9B3
	.word	0x28004008
	.word	0x6830D004
	.word	0x1C386841
	.word	0xFC5AF7FF
	.word	0x68416830
	.word	0xD100428D
	.word	0x1C38E69D
	.word	0xFDAEF7FD
	.word	0x1C38E699
	.word	0x68003088
	.word	0xD0002803
	.word	0x1C38E693
	.word	0x49073080
	.word	0x23004A07
	.word	0x93019300
	.word	0x93039302
	.word	0xFAF2F7C6
	.word	0x00522284
	.word	0x200218B9
	.word	0xE6826008
	.word	0x080FF9F4
	.word	0x080FF9FC
	.word	0x30881C38
	.word	0x28036800
	.word	0xE678D000
	.word	0x30801C38
	.word	0xFAD0F7C6
	.word	0xD0022801
	.word	0xD00B2802
	.word	0x4649E02F
	.word	0xF0446808
	.word	0x1C01F939
	.word	0x68426830
	.word	0xF7FF1C38
	.word	0xE024F80F
	.word	0x6810464A
	.word	0xFF6EF043
	.word	0x1C38E01F
	.word	0x68003088
	.word	0xD0002803
	.word	0x1C38E659
	.word	0xF7C63080
	.word	0x2801FAB1
	.word	0x6830D104
	.word	0x1C386841
	.word	0xFCECF7FF
	.word	0x68416830
	.word	0xF7FD1C38
	.word	0x2284FD5D
	.word	0x18B90052
	.word	0x1C38E00D
	.word	0x68003088
	.word	0xD0002803
	.word	0x6830E63F
	.word	0x1C386841
	.word	0xFD4EF7FD
	.word	0x00402084
	.word	0x20001839
	.word	0xE6346008
.L0808A65C:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0808A09C, .-func_0808A09C

@ ------------------------------------------------------------
@ func_0808A678  @ ROM 0x08A678  (44 bytes, 20 ins)  [Stan: func_0808AB38 @ 0808AB38]
@   refs: 0x080E7188
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A678
	.type func_0808A678, %function
func_0808A678:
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
	bl	func_08087DEC
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E7188
	.size func_0808A678, .-func_0808A678

@ ------------------------------------------------------------
@ func_0808A6A8  @ ROM 0x08A6A8  (60 bytes, 27 ins)  [Stan: func_0808AB68 @ 0808AB68]
@   refs: 0x080E7188
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A6A8
	.type func_0808A6A8, %function
func_0808A6A8:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0808A6C4
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808A6C4:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0808A6D6
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808A6D6:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E7188
	.size func_0808A6A8, .-func_0808A6A8

@ ------------------------------------------------------------
@ func_0808A6E8  @ ROM 0x08A6E8  (28 bytes, 13 ins)  [Stan: func_0808ABA8 @ 0808ABA8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A6E8
	.type func_0808A6E8, %function
func_0808A6E8:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0808A09C
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0808A6E8, .-func_0808A6E8

@ ------------------------------------------------------------
@ func_0808A704  @ ROM 0x08A704  (72 bytes, 35 ins)  [Stan: func_0808ABC4 @ 0808ABC4]
@   refs: 0x080E7198
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A704
	.type func_0808A704, %function
func_0808A704:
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
	.word	0x080E7198
	.word	0x00001C34
	.size func_0808A704, .-func_0808A704

@ ------------------------------------------------------------
@ func_0808A754  @ ROM 0x08A754  (14 bytes, 6 ins)  [Stan: func_0808AC14 @ 0808AC14]
@   refs: 0x080E7198
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A754
	.type func_0808A754, %function
func_0808A754:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080E2CA4
	pop	{r0}
	bx	r0
	.word	0x080E7198
	.size func_0808A754, .-func_0808A754

@ ------------------------------------------------------------
@ func_0808A768  @ ROM 0x08A768  (1348 bytes, 446 ins)  [Stan: func_0808AC28 @ 0808AC28]
@   refs: 0x0808AB6C, 0x08118CF0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808A768
	.type func_0808A768, %function
func_0808A768:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x3c
	adds	r7, r0, #0
	mov	sb, r1
	movs	r0, #1
	str	r0, [sp, #0x34]
	cmp	r1, #9
	bne	.L0808A782
	b	.L0808AC98
.L0808A782:
	cmp	r1, #0
	bne	.L0808A788
	b	.L0808AC98
.L0808A788:
	cmp	r1, #8
	ble	.L0808A78E
	b	.L0808AAC0
.L0808A78E:
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	mov	sl, r4
	cmp	r0, #0
	beq	.L0808A822
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0808A7C8
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	bne	.L0808A7CA
.L0808A7C8:
	movs	r1, #1
.L0808A7CA:
	cmp	r1, #0
	beq	.L0808A7D0
	b	.L0808AC98
.L0808A7D0:
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	add	r5, sp, #0x10
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800FE04
	mov	r2, sl
	ldr	r0, [r2]
	adds	r1, r5, #0
	b	.L0808AAB8
.L0808A822:
	ldr	r0, [r7, #0x78]
	bl	func_080CAB0C
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r5, sp, #0x14
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	adds	r1, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r4, sp, #0x20
	mov	r3, sl
	ldr	r1, [r3]
	adds	r0, r4, #0
	movs	r2, #2
	bl	func_080D314C
	adds	r0, r4, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_080CD9D4
	lsls	r0, r0, #0x18
	mov	r8, r5
	cmp	r0, #0
	beq	.L0808A894
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x1c]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r4, #0x84
	lsls	r4, r4, #1
	adds	r1, r7, r4
	movs	r0, #2
	str	r0, [r1]
	movs	r0, #0
	str	r0, [sp, #0x34]
	b	.L0808AC98
	.word	0x8CF00000
	.byte	0x11
	.byte	0x08
.L0808A894:
	movs	r1, #0
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	beq	.L0808A8A2
	ldr	r0, [sp, #0x1c]
	cmp	r0, #0
	bne	.L0808A8A4
.L0808A8A2:
	movs	r1, #1
.L0808A8A4:
	cmp	r1, #0
	beq	.L0808A8AA
	b	.L0808AA58
.L0808A8AA:
	add	r6, sp, #0x24
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r7, r1
	str	r1, [sp, #0x38]
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	adds	r0, r6, #0
	movs	r2, #2
	bl	func_080D314C
	add	r5, sp, #0x20
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x30
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x31
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808A900
	movs	r1, #1
.L0808A900:
	cmp	r1, #0
	beq	.L0808A9D6
	adds	r0, r5, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	adds	r0, r6, #0
	bl	func_0800DC28
	cmp	r5, r0
	blo	.L0808A96A
	mov	r2, sl
	ldr	r4, [r2]
	adds	r0, r6, #0
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	ldr	r3, [sp, #0x38]
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x28
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L0808AC98
.L0808A96A:
	mov	r2, sl
	ldr	r0, [r2]
	adds	r1, r5, #0
	bl	func_0800DC3C
	ldr	r3, [sp, #0x38]
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC6C
	ldr	r4, [r7, #0x78]
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	ldr	r2, [sp, #0x38]
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	b	.L0808AC98
.L0808A9D6:
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #0x18]
	ldr	r6, [sp, #0x1c]
	mov	r0, r8
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r3, [r7, #0x78]
	mov	r8, r3
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	mov	r4, sl
	ldr	r6, [r4]
	ldr	r0, [sp, #0x38]
	ldr	r5, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r4, sp, #0x28
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800FE04
	adds	r0, r6, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r1, [sp, #0x38]
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #0x20
	b	.L0808AAB8
.L0808AA58:
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r2, [r7, #0x78]
	mov	r8, r2
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	mov	r4, sl
	ldr	r1, [r4]
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r4]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
.L0808AAB8:
	movs	r2, #2
	bl	func_080D314C
	b	.L0808AC98
.L0808AAC0:
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r4, r7, r0
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808AB52
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0808AAFA
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	bne	.L0808AAFC
.L0808AAFA:
	movs	r1, #1
.L0808AAFC:
	cmp	r1, #0
	beq	.L0808AB02
	b	.L0808AC98
.L0808AB02:
	ldr	r0, [r7, #0x7c]
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #0xc]
	movs	r3, #1
	bl	func_080CC95C
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	add	r5, sp, #0x10
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800FCC4
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldr	r0, [r0]
	ldr	r1, [sp, #0x10]
	str	r1, [sp, #0x14]
	bl	func_0800F3F8
	b	.L0808AC98
.L0808AB52:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L0808AB5E
	b	.L0808AC98
.L0808AB5E:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0808AB6C
	.word	0x0808AB84
	.word	0x0808AB84
	.word	0x0808AC94
	.word	0x0808AC94
	.word	0x0808AC94
	.word	0x0808AC98
	.word	0x1C386FFC
	.word	0x22004649
	.word	0xFF02F042
	.word	0x1C201C01
	.word	0xF9C2F041
	.word	0xC81CA901
	.word	0xAC04C11C
	.word	0xF0416FF8
	.word	0xC80EF9C5
	.word	0x2100C40E
	.word	0x28009802
	.word	0x9803D002
	.word	0xD1002800
	.word	0x29002101
	.word	0x6FF8D13F
	.word	0x9A039902
	.word	0xF0412301
	.word	0x6FFCFEC9
	.word	0x46491C38
	.word	0xF0422200
	.word	0x1C01FEDF
	.word	0x9B069A05
	.word	0x90002001
	.word	0xF0411C20
	.word	0xA807FB35
	.word	0x005B2380
	.word	0x683118FE
	.word	0xFB40F784
	.word	0xF7846830
	.word	0xAC08FBBB
	.word	0x208246A0
	.word	0x183D0040
	.word	0x1C38682C
	.word	0x22004649
	.word	0xFEC2F042
	.word	0x46401C02
	.word	0xF7851C21
	.word	0x682CF855
	.word	0x46491C38
	.word	0xF0422200
	.word	0x1C01FEB7
	.word	0xF7851C20
	.word	0x9907F847
	.word	0x68306001
	.word	0x910B9908
	.word	0xFBDEF784
	.word	0x6FF8E02C
	.word	0xF850F042
	.word	0x1C386FFC
	.word	0x22004649
	.word	0xFEA2F042
	.word	0x9A051C01
	.word	0x20019B06
	.word	0x1C209000
	.word	0xFAF8F041
	.word	0x2180A807
	.word	0x187C0049
	.word	0xF7846821
	.word	0x6820FB03
	.word	0xFB7EF784
	.word	0x00522282
	.word	0x680418B8
	.word	0x46491C38
	.word	0xF0422200
	.word	0x1C01FE87
	.word	0xF7851C20
	.word	0x9907F817
	.word	0xE0016001
	.word	0x930D2300
.L0808AC98:
	add	r4, sp, #0x34
	ldrb	r0, [r4]
	add	sp, #0x3c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0808A768, .-func_0808A768

@ ------------------------------------------------------------
@ func_0808ACAC  @ ROM 0x08ACAC  (2290 bytes, 961 ins)  [Stan: func_0808B16C @ 0808B16C]
@   refs: 0x08118CF0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808ACAC
	.type func_0808ACAC, %function
func_0808ACAC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x48
	adds	r7, r0, #0
	mov	sl, r1
	mov	sb, r2
	movs	r0, #1
	str	r0, [sp, #0x38]
	cmp	r2, #0
	beq	.L0808ACCA
	cmp	r2, #9
	bne	.L0808ACD0
.L0808ACCA:
	adds	r0, r7, #0
	mov	r1, sl
	b	.L0808B3A0
.L0808ACD0:
	mov	r1, sl
	cmp	r1, #0
	beq	.L0808ACD8
	b	.L0808B010
.L0808ACD8:
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	str	r4, [sp, #0x44]
	cmp	r0, #0
	beq	.L0808AD6E
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0808AD12
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	bne	.L0808AD14
.L0808AD12:
	movs	r1, #1
.L0808AD14:
	cmp	r1, #0
	beq	.L0808AD1C
	bl	.L0808B58A
.L0808AD1C:
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	add	r5, sp, #0x10
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r2, [sp, #0x44]
	ldr	r0, [r2]
	adds	r1, r5, #0
	b	.L0808B008
.L0808AD6E:
	ldr	r0, [r7, #0x78]
	bl	func_080CAB0C
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r5, sp, #0x14
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	adds	r1, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r4, sp, #0x20
	ldr	r3, [sp, #0x44]
	ldr	r1, [r3]
	adds	r0, r4, #0
	movs	r2, #2
	bl	func_080D314C
	adds	r0, r4, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_080CD9D4
	lsls	r0, r0, #0x18
	mov	r8, r5
	cmp	r0, #0
	beq	.L0808ADE0
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x1c]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r4, #0x84
	lsls	r4, r4, #1
	adds	r1, r7, r4
	movs	r0, #2
	str	r0, [r1]
	movs	r0, #0
	str	r0, [sp, #0x38]
	b	.L0808B58A
	.word	0x8CF00000
	.byte	0x11
	.byte	0x08
.L0808ADE0:
	movs	r1, #0
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	beq	.L0808ADEE
	ldr	r0, [sp, #0x1c]
	cmp	r0, #0
	bne	.L0808ADF0
.L0808ADEE:
	movs	r1, #1
.L0808ADF0:
	cmp	r1, #0
	beq	.L0808ADF6
	b	.L0808AFA6
.L0808ADF6:
	add	r5, sp, #0x24
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	adds	r0, r5, #0
	movs	r2, #2
	bl	func_080D314C
	add	r6, sp, #0x20
	adds	r0, r6, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x34
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x35
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808AE4C
	movs	r1, #1
.L0808AE4C:
	cmp	r1, #0
	beq	.L0808AF24
	adds	r0, r5, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	adds	r0, r6, #0
	bl	func_0800DC28
	cmp	r5, r0
	blo	.L0808AEDA
	mov	r2, sl
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	ldr	r3, [sp, #0x44]
	ldr	r5, [r3]
	add	r4, sp, #0x28
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, sl
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	b	.L0808B58A
.L0808AEDA:
	mov	r1, sl
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC3C
	ldr	r2, [sp, #0x44]
	ldr	r0, [r2]
	adds	r1, r5, #0
	bl	func_0800DC6C
	ldr	r4, [r7, #0x78]
	ldr	r3, [sp, #0x44]
	ldr	r0, [r3]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, sl
	b	.L0808B2E4
.L0808AF24:
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #0x18]
	ldr	r6, [sp, #0x1c]
	mov	r0, r8
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r1, [r7, #0x78]
	mov	r8, r1
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	ldr	r2, [sp, #0x44]
	ldr	r6, [r2]
	mov	r3, sl
	ldr	r5, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r4, sp, #0x28
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800FE04
	adds	r0, r6, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r0, sl
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #0x20
	b	.L0808B008
.L0808AFA6:
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r1, [r7, #0x78]
	mov	r8, r1
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	ldr	r3, [sp, #0x44]
	ldr	r1, [r3]
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [sp, #0x44]
	ldr	r5, [r4]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
.L0808B008:
	movs	r2, #2
	bl	func_080D314C
	b	.L0808B58A
.L0808B010:
	mov	r0, sl
	cmp	r0, #9
	bne	.L0808B018
	b	.L0808B39C
.L0808B018:
	mov	r1, sl
	cmp	r1, #8
	ble	.L0808B020
	b	.L0808B396
.L0808B020:
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	r8, r2
	ldr	r4, [r2]
	adds	r0, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r5, sp, #8
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	adds	r0, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r4, sp
	adds	r4, #0xc
	str	r4, [sp, #0x3c]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	ldr	r1, [sp, #0x3c]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	mov	r0, sp
	adds	r0, #0x18
	str	r0, [sp, #0x40]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	ldr	r1, [sp, #0x40]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B0C0
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B0C0
	b	.L0808B58A
.L0808B0C0:
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B12E
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r1, r8
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x2c
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r2, [r7, #0x78]
	mov	r8, r2
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x1c]
	ldr	r6, [sp, #0x20]
	ldr	r0, [sp, #0x40]
	b	.L0808B382
.L0808B12E:
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B18A
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x2c
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r1, [r7, #0x78]
	mov	r8, r1
	b	.L0808B370
.L0808B18A:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x36
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x37
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808B1B8
	movs	r1, #1
.L0808B1B8:
	cmp	r1, #0
	bne	.L0808B1BE
	b	.L0808B308
.L0808B1BE:
	adds	r0, r5, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	add	r0, sp, #4
	bl	func_0800DC28
	cmp	r5, r0
	bls	.L0808B26A
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r5, r0, #0
	add	r4, sp, #0x2c
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L0808B58A
.L0808B26A:
	mov	r1, r8
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC3C
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC6C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
.L0808B2E4:
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	b	.L0808B58A
.L0808B308:
	mov	r1, r8
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r3, [r7, #0x78]
	mov	r8, r3
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x1c]
	ldr	r6, [sp, #0x20]
	ldr	r0, [sp, #0x40]
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	ldr	r4, [r7, #0x78]
	mov	r8, r4
.L0808B370:
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x10]
	ldr	r6, [sp, #0x14]
	ldr	r0, [sp, #0x3c]
.L0808B382:
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	b	.L0808B58A
.L0808B396:
	mov	r0, sl
	cmp	r0, #9
	bne	.L0808B3AC
.L0808B39C:
	adds	r0, r7, #0
	mov	r1, sb
.L0808B3A0:
	bl	func_0808A768
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x38]
	b	.L0808B58A
.L0808B3AC:
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r4, sp, #0x10
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_080CBF1C
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	add	r4, sp, #0x1c
	mov	r8, r4
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r5, r7, r0
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0x1c]
	add	r6, sp, #0x20
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0x20]
	mov	r0, r8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B436
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B436
	b	.L0808B58A
.L0808B436:
	mov	r0, r8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B4AC
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x20]
	str	r1, [r0]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x30
	bl	func_0800EFCC
	ldr	r0, [sp, #0x30]
	str	r0, [r4]
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x14]
	ldr	r3, [sp, #0x18]
	ldr	r0, [sp, #0x38]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CC250
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	b	.L0808B58A
.L0808B4AC:
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B522
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x30
	bl	func_0800EFCC
	ldr	r0, [sp, #0x30]
	str	r0, [r4]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x1c]
	str	r1, [r0]
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #0xc]
	ldr	r0, [sp, #0x38]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CC250
	b	.L0808B58A
.L0808B522:
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x20]
	str	r1, [r0]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #0x1c]
	str	r1, [r0]
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sl
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x14]
	ldr	r3, [sp, #0x18]
	ldr	r0, [sp, #0x38]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CC250
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #0xc]
	ldr	r0, [sp, #0x38]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CC250
.L0808B58A:
	add	r1, sp, #0x38
	ldrb	r0, [r1]
	add	sp, #0x48
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0808ACAC, .-func_0808ACAC

@ ------------------------------------------------------------
@ func_0808B5A0  @ ROM 0x08B5A0  (424 bytes, 179 ins)  [Stan: func_0808BA60 @ 0808BA60]
@   refs: 0x080FFA20, 0x080FFA28, 0x08118CB0, 0x08118CCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808B5A0
	.type func_0808B5A0, %function
func_0808B5A0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	adds	r7, r1, #0
	cmp	r7, #8
	bgt	.L0808B5E6
	cmp	r7, #0
	bne	.L0808B5B8
	ldr	r0, [r5, #0x78]
	bl	func_080CAB0C
	b	.L0808B5CC
.L0808B5B8:
	ldr	r4, [r5, #0x78]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
.L0808B5CC:
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0808B5DC
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L0808B5DE
.L0808B5DC:
	movs	r2, #1
.L0808B5DE:
	cmp	r2, #0
	beq	.L0808B5E4
	b	.L0808B740
.L0808B5E4:
	b	.L0808B6CA
.L0808B5E6:
	cmp	r7, #9
	bne	.L0808B658
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r4, r5, r1
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B5FE
	b	.L0808B740
.L0808B5FE:
	ldr	r0, [r4]
	bl	func_0800F1E4
	adds	r6, r0, #0
	cmp	r6, #0
	bne	.L0808B60C
	b	.L0808B720
.L0808B60C:
	cmp	r6, #1
	bne	.L0808B6CA
	ldr	r0, [r4]
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x10
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
	cmp	r4, #0
	bne	.L0808B6CA
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x18]
	ldr	r3, [pc, #0x1c]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl	func_08050BBC
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r5, r1
	str	r6, [r0]
	b	.L0808B740
	.word	0x08118CB0
	.word	0x080FFA20
	.word	0x080FFA28
.L0808B658:
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0808B67C
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L0808B67E
.L0808B67C:
	movs	r2, #1
.L0808B67E:
	adds	r6, r2, #0
	cmp	r6, #0
	bne	.L0808B740
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0xc]
	add	r0, sp, #0xc
	bl	func_0800F07C
	adds	r4, r0, #0
	cmp	r4, #1
	bne	.L0808B720
	add	r0, sp, #0xc
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x11
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B6F4
.L0808B6CA:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #2
	str	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L0808B740
	.word	0x08118CCC
.L0808B6F4:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x18]
	ldr	r3, [pc, #0x1c]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	bl	func_08050BBC
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r5, r1
	str	r4, [r0]
	b	.L0808B740
	.word	0x08118CB0
	.word	0x080FFA20
	.word	0x080FFA28
.L0808B720:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x20]
	ldr	r3, [pc, #0x24]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	bl	func_08050BBC
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #1
	str	r0, [r1]
.L0808B740:
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118CB0
	.word	0x080FFA20
	.word	0x080FFA28
	.size func_0808B5A0, .-func_0808B5A0

@ ------------------------------------------------------------
@ func_0808B754  @ ROM 0x08B754  (182 bytes, 74 ins)  [Stan: func_0808BC14 @ 0808BC14]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808B754
	.type func_0808B754, %function
func_0808B754:
	push	{r4, r5, r6, lr}
	sub	sp, #8
	adds	r5, r0, #0
	adds	r6, r1, #0
	cmp	r6, #9
	bne	.L0808B7A8
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #1
	bne	.L0808B78E
	ldr	r0, [r4]
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #4
	strb	r1, [r0]
	bl	func_0800DF34
	cmp	r0, #0x35
	bne	.L0808B78E
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	bl	func_0800ED0C
.L0808B78E:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	bl	func_0800F370
	ldr	r0, [r5, #0x7c]
	bl	func_080CCCE4
	b	.L0808B802
	.word	0x1BD80000
	.byte	0x00
	.byte	0x00
.L0808B7A8:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_0800FCC4
	mov	r0, sp
	bl	func_0800F07C
	cmp	r0, #1
	bne	.L0808B7EE
	mov	r0, sp
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #5
	strb	r1, [r0]
	bl	func_0800DF34
	cmp	r0, #0x35
	bne	.L0808B7EE
	ldr	r0, [r5, #8]
	ldr	r1, [pc, #0x24]
	adds	r0, r0, r1
	bl	func_0800ED0C
.L0808B7EE:
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
.L0808B802:
	add	sp, #8
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.word	0x00001BD8
	.size func_0808B754, .-func_0808B754

@ ------------------------------------------------------------
@ func_0808B810  @ ROM 0x08B810  (198 bytes, 85 ins)  [Stan: func_0808BCD0 @ 0808BCD0]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808B810
	.type func_0808B810, %function
func_0808B810:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r5, r0, #0
	mov	r8, r1
	movs	r7, #0
	cmp	r1, #0
	beq	.L0808B882
.L0808B822:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r1, r7, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808B87C
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r5, #8]
	ldr	r2, [pc, #0x84]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DB40
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	ldr	r4, [r5, #0x78]
	add	r0, sp, #4
	bl	func_0800DC28
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r7, #0
	ldr	r2, [pc, #0x64]
	adds	r3, r6, #0
	bl	func_080CAB14
.L0808B87C:
	adds	r7, #1
	cmp	r7, r8
	blo	.L0808B822
.L0808B882:
	adds	r7, r5, #0
	adds	r7, #0xfc
	ldr	r0, [r7]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808B8CA
	ldr	r0, [r7]
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r5, #8]
	ldr	r2, [pc, #0x38]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #9
	strb	r1, [r0]
	bl	func_0800DB40
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	ldr	r4, [r5, #0x78]
	ldr	r5, [pc, #0x24]
	ldr	r0, [r7]
	bl	func_0800DC28
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB300
.L0808B8CA:
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001BD8
	.word	0x083ED9FC
	.size func_0808B810, .-func_0808B810

@ ------------------------------------------------------------
@ func_0808B8E0  @ ROM 0x08B8E0  (488 bytes, 83 ins)  [Stan: func_0808BDA0 @ 0808BDA0]
@   refs: 0x0808B99C, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808B8E0
	.type func_0808B8E0, %function
func_0808B8E0:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r5, r0, #0
	adds	r7, r1, #0
	movs	r6, #0
	cmp	r6, r7
	bhs	.L0808B96A
.L0808B8EE:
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
	bne	.L0808B964
	movs	r4, #0
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L0808B91E
	cmp	r0, #1
	beq	.L0808B930
	b	.L0808B944
.L0808B91E:
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DCC0
	b	.L0808B940
.L0808B930:
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	func_0800DF64
.L0808B940:
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
.L0808B944:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B954
	movs	r4, #0xb0
	lsls	r4, r4, #1
.L0808B954:
	ldr	r0, [r5, #0x7c]
	movs	r1, #1
	str	r1, [sp]
	adds	r1, r6, #0
	ldr	r2, [pc, #0x34]
	adds	r3, r4, #0
	bl	func_080CBF38
.L0808B964:
	adds	r6, #1
	cmp	r6, r7
	blo	.L0808B8EE
.L0808B96A:
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r4, r5, r2
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808B97E
	b	.L0808BAC0
.L0808B97E:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L0808B98A
	b	.L0808BAC0
.L0808B98A:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x083ED9FC
	.word	0x0808B99C
	.word	0x0808B9B4
	.word	0x0808B9F0
	.word	0x0808BA30
	.word	0x0808BA64
	.word	0x0808BAB4
	.word	0x0808BAC0
	.word	0x00402080
	.word	0x6821182C
	.word	0xF783A801
	.word	0xA801FC15
	.word	0xF97CF782
	.word	0x0C060400
	.word	0xA8016821
	.word	0xFC50F783
	.word	0xF783A801
	.word	0x0600FB91
	.word	0xD0012800
	.word	0x007626B0
	.word	0x49016FE8
	.word	0xE05A1C32
	.word	0x083ED9FC
	.word	0x00492180
	.word	0x6820186C
	.word	0xFC1EF783
	.word	0x46681C01
	.word	0x7001300D
	.word	0xFAAEF782
	.word	0x0C060400
	.word	0xA8016821
	.word	0xFC30F783
	.word	0xF783A801
	.word	0x0600FB71
	.word	0xD0012800
	.word	0x007626B0
	.word	0x49016FE8
	.word	0xE03A1C32
	.word	0x083ED9FC
	.word	0x4A0568A8
	.word	0xF00F1880
	.word	0x2800FD99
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
	.word	0xFC5AF783
	.word	0x68A81C01
	.word	0x00D22282
	.word	0xF7801880
	.word	0x2800FEFB
	.word	0xF00FD01E
	.word	0x2800FE2F
	.word	0x6FE8D108
	.word	0x4A024901
	.word	0x0000E007
	.word	0x08311B84
	.word	0x0000073D
	.word	0x49036FE8
	.word	0x23014A03
	.word	0xFDE0F040
	.word	0x0000E00A
	.word	0x08311B84
	.word	0x00000734
	.word	0x49046FE8
	.word	0x23012235
	.word	0xFDD4F040
.L0808BAC0:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_0808B8E0, .-func_0808B8E0

@ ------------------------------------------------------------
@ func_0808BACC  @ ROM 0x08BACC  (300 bytes, 132 ins)  [Stan: func_0808BF8C @ 0808BF8C]
@   refs: 0x080FFA30
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808BACC
	.type func_0808BACC, %function
func_0808BACC:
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
	beq	.L0808BB1A
	cmp	r7, #9
	beq	.L0808BB40
	cmp	r7, #8
	bgt	.L0808BB8E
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
	bne	.L0808BBC6
	b	.L0808BB5E
.L0808BB1A:
	adds	r4, r6, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808BBC6
	ldr	r0, [r4]
	bl	func_0800DBF0
	add	r2, sp, #8
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	movs	r3, #1
	bl	func_080CE86C
	b	.L0808BBC4
.L0808BB40:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r4, r6, r1
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808BBC6
	ldr	r2, [r4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CEF10
	b	.L0808BBC4
.L0808BB5E:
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
	b	.L0808BBC4
.L0808BB8E:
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
	bne	.L0808BBC6
	ldr	r2, [sp]
	str	r2, [sp, #4]
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CF2BC
.L0808BBC4:
	mov	r8, r0
.L0808BBC6:
	mov	r0, r8
	cmp	r0, #0
	beq	.L0808BBDC
	adds	r0, r6, #0
	adds	r0, #0x80
	mov	r1, r8
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	b	.L0808BBEA
.L0808BBDC:
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
.L0808BBEA:
	add	sp, #0xc
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FFA30
	.size func_0808BACC, .-func_0808BACC

@ ------------------------------------------------------------
@ func_0808BBFC  @ ROM 0x08BBFC  (1200 bytes, 506 ins)  [Stan: func_0808C0BC @ 0808C0BC]
@   refs: 0x080E4E68, 0x080E4FC0, 0x080FFA34, 0x080FFA3C
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808BBFC
	.type func_0808BBFC, %function
func_0808BBFC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x10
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
	ldr	r0, [pc, #0x1f0]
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
	beq	.L0808BC74
	cmp	r1, #0
	beq	.L0808BC74
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808BC74:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0808B810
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
	ldr	r0, [pc, #0x194]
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
	beq	.L0808BCD4
	cmp	r1, #0
	beq	.L0808BCD4
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808BCD4:
	str	r4, [r5]
	ldr	r0, [r7, #0x7c]
	bl	func_080CBB20
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0808B8E0
	movs	r0, #0x8c
	bl	func_080005D4
	adds	r1, r7, #0
	movs	r2, #1
	bl	func_080CD1C0
	adds	r6, r7, #0
	adds	r6, #0x8c
	mov	sb, r0
	ldr	r5, [r6]
	mov	r8, r6
	cmp	sb, r5
	beq	.L0808BD34
	cmp	r5, #0
	beq	.L0808BD34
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
.L0808BD34:
	mov	r0, sb
	str	r0, [r6]
	movs	r0, #0x88
	bl	func_080005D4
	adds	r1, r7, #0
	bl	func_080CE410
	adds	r6, r7, #0
	adds	r6, #0x90
	mov	sl, r0
	ldr	r5, [r6]
	mov	sb, r6
	cmp	sl, r5
	beq	.L0808BD86
	cmp	r5, #0
	beq	.L0808BD86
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
	ldr	r0, [pc, #0xb8]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L0808BD86:
	mov	r1, sl
	str	r1, [r6]
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808BACC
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
	ldr	r0, [pc, #0x7c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0xc]
	ldr	r1, [pc, #0x70]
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
	movs	r0, #0
	mov	sl, r0
.L0808BDEC:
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
	blt	.L0808BDEC
	mov	r1, sl
	cmp	r1, #0
	beq	.L0808BE12
	b	.L0808C090
.L0808BE12:
	mov	r4, r8
	ldr	r0, [r4]
	ldr	r6, [r0, #4]
	movs	r2, #0x84
	lsls	r2, r2, #1
	adds	r5, r7, r2
	ldr	r0, [r5]
	cmp	r0, #1
	bne	.L0808BE26
	b	.L0808C042
.L0808BE26:
	cmp	r0, #1
	bgt	.L0808BE44
	cmp	r0, #0
	beq	.L0808BE4C
	b	.L0808BDEC
	.word	0x080FFA34
	.word	0x080FFA3C
	.word	0x080E4E68
	.word	0x080E4FC0
	.word	0x00000889
.L0808BE44:
	cmp	r0, #2
	bne	.L0808BE4A
	b	.L0808C076
.L0808BE4A:
	b	.L0808BDEC
.L0808BE4C:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x40
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808BE62
	ldr	r0, [r4]
	bl	func_080CD254
	b	.L0808BED4
.L0808BE62:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x80
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808BE78
	ldr	r0, [r4]
	bl	func_080CD318
	b	.L0808BED4
.L0808BE78:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x10
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808BE8E
	ldr	r0, [r4]
	bl	func_080CD4E0
	b	.L0808BED4
.L0808BE8E:
	adds	r0, r7, #0
	bl	func_080088DC
	movs	r1, #0x20
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808BEA4
	ldr	r0, [r4]
	bl	func_080CD410
	b	.L0808BED4
.L0808BEA4:
	movs	r4, #0
	adds	r0, r7, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #1
	ands	r1, r0
	cmp	r1, #0
	bne	.L0808BEC6
	adds	r0, r7, #0
	bl	func_080088DC
	lsrs	r0, r0, #8
	movs	r1, #2
	ands	r1, r0
	cmp	r1, #0
	beq	.L0808BEC8
.L0808BEC6:
	movs	r4, #1
.L0808BEC8:
	cmp	r4, #0
	beq	.L0808BEE0
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_080CD58C
.L0808BED4:
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xcb
	bl	func_08008B74
	b	.L0808C02E
.L0808BEE0:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #1
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808BFBA
	mov	r0, sb
	ldr	r2, [r0]
	adds	r0, r2, #0
	adds	r0, #0x84
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.L0808BF0C
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r2, #0
	movs	r2, #0
	bl	func_080CE494
	b	.L0808C02E
.L0808BF0C:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r4, [r0, #4]
	adds	r0, r2, #0
	bl	func_080CE860
	cmp	r4, r0
	bne	.L0808BF46
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808A768
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808BFAE
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808BACC
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xc5
	bl	func_08008B74
	b	.L0808BFA4
.L0808BF46:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r0, [r0, #4]
	cmp	r0, #8
	bgt	.L0808BF66
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CE860
	cmp	r0, #8
	bgt	.L0808BFAE
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r0, [r0, #4]
	cmp	r0, #8
	ble	.L0808BF72
.L0808BF66:
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CE860
	cmp	r0, #8
	ble	.L0808BFAE
.L0808BF72:
	mov	r1, sb
	ldr	r0, [r1]
	bl	func_080CE860
	adds	r1, r0, #0
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r2, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808ACAC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808BFAE
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xc5
	bl	func_08008B74
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808BACC
.L0808BFA4:
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_080CE4E0
	b	.L0808C02E
.L0808BFAE:
	adds	r0, r7, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L0808C02E
.L0808BFBA:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #2
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808C014
	mov	r0, sb
	ldr	r1, [r0]
	adds	r0, r1, #0
	adds	r0, #0x84
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.L0808BFDE
	adds	r0, r1, #0
	bl	func_080CE4E0
	b	.L0808C02E
.L0808BFDE:
	ldr	r2, [sp, #0xc]
	ldr	r1, [r2]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0808C02E
	movs	r1, #1
	mov	sl, r1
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
	b	.L0808C02E
	.word	0x08890000
	.byte	0x00
	.byte	0x00
.L0808C014:
	adds	r0, r7, #0
	bl	func_080088D4
	movs	r1, #8
	ands	r0, r1
	cmp	r0, #0
	beq	.L0808C02E
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808B5A0
.L0808C02E:
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [r0, #4]
	cmp	r6, r1
	bne	.L0808C03A
	b	.L0808BDEC
.L0808C03A:
	adds	r0, r7, #0
	bl	func_0808BACC
	b	.L0808BDEC
.L0808C042:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L0808C04E
	b	.L0808BDEC
.L0808C04E:
	adds	r0, r7, #0
	adds	r0, #0x80
	bl	func_08050B7C
	cmp	r0, #1
	bne	.L0808C064
	ldr	r0, [r4]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808B754
.L0808C064:
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808BACC
	mov	r0, sl
	str	r0, [r5]
	b	.L0808BDEC
.L0808C076:
	adds	r0, r7, #0
	adds	r0, #0x88
	ldr	r0, [r0]
	cmp	r0, #3
	beq	.L0808C082
	b	.L0808BDEC
.L0808C082:
	adds	r0, r7, #0
	adds	r1, r6, #0
	bl	func_0808BACC
	mov	r1, sl
	str	r1, [r5]
	b	.L0808BDEC
.L0808C090:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x10
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0808BBFC, .-func_0808BBFC

@ ------------------------------------------------------------
@ func_0808C0AC  @ ROM 0x08C0AC  (44 bytes, 20 ins)  [Stan: func_0808C56C @ 0808C56C]
@   refs: 0x080E71A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C0AC
	.type func_0808C0AC, %function
func_0808C0AC:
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
	bl	func_0808A704
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E71A4
	.size func_0808C0AC, .-func_0808C0AC

@ ------------------------------------------------------------
@ func_0808C0DC  @ ROM 0x08C0DC  (60 bytes, 27 ins)  [Stan: func_0808C59C @ 0808C59C]
@   refs: 0x080E71A4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C0DC
	.type func_0808C0DC, %function
func_0808C0DC:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0808C0F8
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808C0F8:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0808C10A
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808C10A:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E71A4
	.size func_0808C0DC, .-func_0808C0DC

@ ------------------------------------------------------------
@ func_0808C11C  @ ROM 0x08C11C  (28 bytes, 13 ins)  [Stan: func_0808C5DC @ 0808C5DC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C11C
	.type func_0808C11C, %function
func_0808C11C:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0808BBFC
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0808C11C, .-func_0808C11C

@ ------------------------------------------------------------
@ func_0808C138  @ ROM 0x08C138  (78 bytes, 37 ins)  [Stan: func_0808C5F8 @ 0808C5F8]
@   refs: 0x080E71B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C138
	.type func_0808C138, %function
func_0808C138:
	push	{r4, r5, r6, lr}
	adds	r6, r0, #0
	bl	func_080CD9AC
	ldr	r0, [pc, #0x44]
	str	r0, [r6, #4]
	adds	r0, r6, #0
	adds	r0, #0x98
	movs	r5, #0
	strb	r5, [r0]
	adds	r2, r6, #0
	adds	r2, #0xfc
	ldr	r0, [r6, #8]
	ldr	r3, [pc, #0x38]
	adds	r1, r0, r3
	str	r1, [r2]
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r2, r6, r1
	adds	r3, #0xc
	adds	r1, r0, r3
	str	r1, [r2]
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r4, r6, r1
	movs	r3, #0xfa
	lsls	r3, r3, #1
	adds	r0, r0, r3
	bl	func_0800C040
	str	r0, [r4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r6, r1
	str	r5, [r0]
	adds	r0, r6, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E71B4
	.word	0x00001C2C
	.size func_0808C138, .-func_0808C138

@ ------------------------------------------------------------
@ func_0808C190  @ ROM 0x08C190  (14 bytes, 6 ins)  [Stan: func_0808C650 @ 0808C650]
@   refs: 0x080E71B4
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C190
	.type func_0808C190, %function
func_0808C190:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080E2CA4
	pop	{r0}
	bx	r0
	.word	0x080E71B4
	.size func_0808C190, .-func_0808C190

@ ------------------------------------------------------------
@ func_0808C1A4  @ ROM 0x08C1A4  (472 bytes, 83 ins)  [Stan: func_0808C664 @ 0808C664]
@   refs: 0x0808C260, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C1A4
	.type func_0808C1A4, %function
func_0808C1A4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x10
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r5, #0
	cmp	r5, r7
	bhs	.L0808C22E
.L0808C1B2:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r0, [r0]
	adds	r1, r5, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808C228
	movs	r4, #0
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #0
	beq	.L0808C1E2
	cmp	r0, #1
	beq	.L0808C1F4
	b	.L0808C208
.L0808C1E2:
	add	r4, sp, #8
	adds	r0, r4, #0
	add	r1, sp, #4
	bl	func_0800F084
	adds	r0, r4, #0
	bl	func_0800DCC0
	b	.L0808C204
.L0808C1F4:
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	add	r0, sp, #0xc
	strb	r1, [r0]
	bl	func_0800DF64
.L0808C204:
	lsls	r0, r0, #0x10
	lsrs	r4, r0, #0x10
.L0808C208:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808C218
	movs	r4, #0xb0
	lsls	r4, r4, #1
.L0808C218:
	ldr	r0, [r6, #0x78]
	movs	r1, #1
	str	r1, [sp]
	adds	r1, r5, #0
	ldr	r2, [pc, #0x34]
	adds	r3, r4, #0
	bl	func_080CAB14
.L0808C228:
	adds	r5, #1
	cmp	r5, r7
	blo	.L0808C1B2
.L0808C22E:
	adds	r4, r6, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808C240
	b	.L0808C374
.L0808C240:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L0808C24C
	b	.L0808C374
.L0808C24C:
	lsls	r0, r0, #2
	ldr	r1, [pc, #0xc]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x083ED9FC
	.word	0x0808C260
	.word	0x0808C278
	.word	0x0808C2B0
	.word	0x0808C2EC
	.word	0x0808C320
	.word	0x0808C368
	.word	0x0808C374
	.word	0xA8016821
	.word	0xFFB6F782
	.word	0xF781A801
	.word	0x0400FD1D
	.word	0x68210C05
	.word	0xF782A801
	.word	0xA801FFF1
	.word	0xFF32F782
	.word	0x28000600
	.word	0x25B0D001
	.word	0x6FB0006D
	.word	0x1C2A4901
	.word	0x0000E055
	.word	0x083ED9FC
	.word	0xF7826820
	.word	0x1C01FFC1
	.word	0x300D4668
	.word	0xF7817001
	.word	0x0400FE51
	.word	0x68210C05
	.word	0xF782A801
	.word	0xA801FFD3
	.word	0xFF14F782
	.word	0x28000600
	.word	0x25B0D001
	.word	0x6FB0006D
	.word	0x1C2A4901
	.word	0x0000E037
	.word	0x083ED9FC
	.word	0x4A0568B0
	.word	0xF00F1880
	.word	0x2800F93B
	.word	0x6FB0D10A
	.word	0x4A034902
	.word	0x0000E029
	.word	0x00001C70
	.word	0x08311B84
	.word	0x000003DA
	.word	0x49026FB0
	.word	0x009222DD
	.word	0x0000E01D
	.word	0x08311B84
	.word	0xF7826820
	.word	0x1C01FFFF
	.word	0x228268B0
	.word	0x188000D2
	.word	0xFAA0F780
	.word	0xD01D2800
	.word	0xF9D4F00F
	.word	0xD1072800
	.word	0x49016FB0
	.word	0xE0064A01
	.word	0x08311B84
	.word	0x0000073D
	.word	0x49036FB0
	.word	0x23014A03
	.word	0xFFD2F03E
	.word	0x0000E00A
	.word	0x08311B84
	.word	0x00000734
	.word	0x49046FB0
	.word	0x23012235
	.word	0xFFC6F03E
.L0808C374:
	add	sp, #0x10
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_0808C1A4, .-func_0808C1A4

@ ------------------------------------------------------------
@ func_0808C380  @ ROM 0x08C380  (122 bytes, 50 ins)  [Stan: func_0808C840 @ 0808C840]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C380
	.type func_0808C380, %function
func_0808C380:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r5, #0
.L0808C38A:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r0, [r0]
	lsls	r1, r7, #3
	adds	r1, r1, r5
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808C3E4
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	add	r0, sp, #4
	bl	func_0800E070
	ldr	r1, [r6, #0x7c]
	str	r0, [sp]
	adds	r0, r1, #0
	adds	r1, r5, #0
	ldr	r2, [pc, #8]
	adds	r3, r4, #0
	bl	func_080CBF38
	b	.L0808C3EC
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808C3E4:
	ldr	r0, [r6, #0x7c]
	adds	r1, r5, #0
	bl	func_080CC5FC
.L0808C3EC:
	adds	r5, #1
	cmp	r5, #7
	bls	.L0808C38A
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0808C380, .-func_0808C380

@ ------------------------------------------------------------
@ func_0808C3FC  @ ROM 0x08C3FC  (26 bytes, 11 ins)  [Stan: func_0808C8BC @ 0808C8BC]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C3FC
	.type func_0808C3FC, %function
func_0808C3FC:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	bl	func_080CE390
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0808C380
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0808C3FC, .-func_0808C3FC

@ ------------------------------------------------------------
@ func_0808C418  @ ROM 0x08C418  (26 bytes, 11 ins)  [Stan: func_0808C8D8 @ 0808C8D8]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C418
	.type func_0808C418, %function
func_0808C418:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	bl	func_080CE3D0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0808C380
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0808C418, .-func_0808C418

@ ------------------------------------------------------------
@ func_0808C434  @ ROM 0x08C434  (216 bytes, 94 ins)  [Stan: func_0808C8F4 @ 0808C8F4]
@   refs: 0x080FFA50
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C434
	.type func_0808C434, %function
func_0808C434:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0xc
	adds	r5, r0, #0
	movs	r7, #0
	adds	r6, r5, #0
	adds	r6, #0x98
	strb	r7, [r6]
	cmp	r1, #0
	bne	.L0808C462
	adds	r4, r5, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808C4E2
	ldr	r2, [r4]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080CEF10
	b	.L0808C4E0
.L0808C462:
	cmp	r1, #8
	bgt	.L0808C49C
	movs	r2, #0x80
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
	str	r0, [sp]
	mov	r0, sp
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808C4E2
	ldr	r2, [sp]
	str	r2, [sp, #4]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080CF2BC
	b	.L0808C4E0
.L0808C49C:
	adds	r0, r5, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	adds	r0, r5, #0
	movs	r2, #0
	bl	func_080CD994
	lsls	r4, r4, #3
	adds	r6, r4, r0
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r4, r5, r0
	ldr	r0, [r4]
	adds	r1, r6, #0
	bl	func_0800BA80
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808C4E2
	ldr	r0, [r4]
	adds	r1, r6, #0
	bl	func_0800BA80
	bl	func_0800E038
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DFB4
.L0808C4E0:
	adds	r7, r0, #0
.L0808C4E2:
	cmp	r7, #0
	beq	.L0808C4F6
	adds	r0, r5, #0
	adds	r0, #0x80
	adds	r1, r7, #0
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	b	.L0808C504
.L0808C4F6:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
.L0808C504:
	add	sp, #0xc
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FFA50
	.size func_0808C434, .-func_0808C434

@ ------------------------------------------------------------
@ func_0808C510  @ ROM 0x08C510  (1268 bytes, 207 ins)  [Stan: func_0808C9D0 @ 0808C9D0]
@   refs: 0x0808C5DC, 0x0808C808, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808C510
	.type func_0808C510, %function
func_0808C510:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x34
	adds	r7, r0, #0
	mov	sb, r1
	str	r2, [sp, #0x2c]
	movs	r0, #1
	str	r0, [sp, #0x30]
	cmp	r1, #0
	bne	.L0808C52C
	b	.L0808C9F0
.L0808C52C:
	cmp	r1, #8
	ble	.L0808C532
	b	.L0808C6FE
.L0808C532:
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	mov	r8, r4
	cmp	r0, #0
	beq	.L0808C5C0
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0808C56C
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	bne	.L0808C56E
.L0808C56C:
	movs	r1, #1
.L0808C56E:
	cmp	r1, #0
	beq	.L0808C574
	b	.L0808C9F0
.L0808C574:
	ldr	r0, [r7, #0x78]
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #0xc]
	movs	r3, #1
	bl	func_080CB5E4
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	add	r5, sp, #0x10
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800FCC4
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [sp, #0x10]
	str	r1, [sp, #0x14]
	bl	func_0800F3F8
	b	.L0808C9F0
.L0808C5C0:
	mov	r3, r8
	ldr	r0, [r3]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L0808C5CE
	b	.L0808C9F0
.L0808C5CE:
	lsls	r0, r0, #2
	ldr	r1, [pc, #4]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	.word	0x0808C5DC
	.word	0x0808C5F4
	.word	0x0808C5F4
	.word	0x0808C93E
	.word	0x0808C93E
	.word	0x0808C93E
	.word	0x0808C9F0
	.word	0x1C386FBC
	.word	0x22004649
	.word	0xF9CAF041
	.word	0x1C201C01
	.word	0xFA78F03E
	.word	0xC81CA901
	.word	0xAC06C11C
	.word	0xF03E6FB8
	.word	0xC80EFA7B
	.word	0x2100C40E
	.word	0x28009802
	.word	0x9803D002
	.word	0xD1002800
	.word	0x29002101
	.word	0x6FB8D13D
	.word	0x9A039902
	.word	0xF03E2301
	.word	0x6FBCFFD5
	.word	0x46491C38
	.word	0xF0412200
	.word	0x1C01F9A7
	.word	0x9B089A07
	.word	0x90002001
	.word	0xF03E1C20
	.word	0xA804FBFB
	.word	0x68214644
	.word	0xFE0AF782
	.word	0xF7826820
	.word	0xAE05FE85
	.word	0x00402080
	.word	0x682C183D
	.word	0x46491C38
	.word	0xF0412200
	.word	0x1C02F98D
	.word	0x1C211C30
	.word	0xFB20F783
	.word	0x1C38682C
	.word	0x22004649
	.word	0xF982F041
	.word	0x1C201C01
	.word	0xFB12F783
	.word	0x60019904
	.word	0x68084641
	.word	0x91099905
	.word	0xFEA8F782
	.word	0x6FB8E1A2
	.word	0xF90AF03F
	.word	0x1C386FBC
	.word	0x22004649
	.word	0xF96CF041
	.word	0x9A071C01
	.word	0x20019B08
	.word	0x1C209000
	.word	0xFBC0F03E
	.word	0x4642A809
	.word	0xF7826811
	.word	0x4643FDCF
	.word	0xF7826818
	.word	0x2480FE49
	.word	0x19380064
	.word	0x1C386804
	.word	0x22004649
	.word	0xF952F041
	.word	0x1C201C01
	.word	0xFAE2F783
	.word	0x60019909
	.byte	0x78
	.byte	0xE1
.L0808C6FE:
	adds	r0, r7, #0
	mov	r1, sb
	ldr	r2, [sp, #0x2c]
	bl	func_080CD994
	mov	sl, r0
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r6, r7, r1
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	mov	r8, r4
	cmp	r0, #0
	beq	.L0808C7EA
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808C742
	b	.L0808C9F0
.L0808C742:
	ldr	r4, [r4]
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800F3C8
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E0B4
	ldr	r4, [r7, #0x78]
	ldr	r5, [pc, #0x5c]
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	add	r0, sp, #0x28
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r3, #1
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r0, [r0]
	ldr	r2, [sp, #0x2c]
	cmp	r0, r2
	beq	.L0808C796
	b	.L0808C9F0
.L0808C796:
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808C7C4
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	b	.L0808C9F0
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808C7C4:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E070
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L0808C9F0
.L0808C7EA:
	mov	r3, r8
	ldr	r0, [r3]
	bl	func_0800F1E4
	cmp	r0, #5
	bls	.L0808C7F8
	b	.L0808C9F0
.L0808C7F8:
	lsls	r0, r0, #2
	ldr	r1, [pc, #8]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x0808C808
	.word	0x0808C9EC
	.word	0x0808C820
	.word	0x0808C9EC
	.word	0x0808C9EC
	.word	0x0808C9EC
	.word	0x0808C9F0
	.word	0x68204644
	.word	0xFD08F782
	.word	0x362A466E
	.word	0xA8017030
	.word	0xFC14F781
	.word	0x28000600
	.word	0xE085D000
	.word	0xF781A801
	.word	0x2801FC17
	.word	0x2400D902
	.word	0xE0D1940C
	.word	0xF7826820
	.word	0x0600FD8B
	.word	0xD1532800
	.word	0xF7826820
	.word	0x6824FD89
	.word	0xF781A801
	.word	0x1C01FBE9
	.word	0xF7821C20
	.word	0x2182FDAD
	.word	0x18780049
	.word	0x46516800
	.word	0xF902F77F
	.word	0xAC021C05
	.word	0x446A222A
	.word	0x1C207811
	.word	0xF7812201
	.word	0x1C28FBBD
	.word	0x22021C21
	.word	0xFC5AF046
	.word	0x4E186FBC
	.word	0xF781A801
	.word	0x1C01FBCB
	.word	0x30294668
	.word	0xF7817001
	.word	0x1C02FB5B
	.word	0x0C120412
	.word	0x1C311C20
	.word	0xF03E2301
	.word	0x1C38FD21
	.word	0x68003094
	.word	0x680030BC
	.word	0x42989B0B
	.word	0xE08FD000
	.word	0x1C386FFD
	.word	0x22004649
	.word	0xF85CF041
	.word	0x46681C04
	.word	0xF781302A
	.word	0x1C03FB3F
	.word	0x0C1B041B
	.word	0x90002001
	.word	0x1C211C28
	.word	0xF03F1C32
	.word	0xE079FB1F
	.word	0x083ED9FC
	.word	0x302A4668
	.word	0xFB16F781
	.word	0xA8011C04
	.word	0xFB94F781
	.word	0x46681C01
	.word	0x7001302B
	.word	0xFB0CF781
	.word	0x42414060
	.word	0x29004301
	.word	0x1C38DA0B
	.word	0x49063080
	.word	0x23002200
	.word	0xF910F7C4
	.word	0x00642484
	.word	0x20011939
	.word	0x20006008
	.word	0xE055900C
	.word	0x080FFA54
	.word	0x68084641
	.word	0xFD0CF782
	.word	0x28000600
	.word	0x4642D138
	.word	0xF7826810
	.word	0x2382FD09
	.word	0x18F8005B
	.word	0x46516800
	.word	0xF88AF77F
	.word	0xAC021C05
	.word	0x1C207831
	.word	0xF7812201
	.word	0x1C28FB47
	.word	0x22021C21
	.word	0xFBE4F046
	.word	0xF03E6FB8
	.word	0x1C38FF9D
	.word	0x68003094
	.word	0x680030BC
	.word	0x42A09C0B
	.word	0x6FFDD12A
	.word	0x46491C38
	.word	0xF0402200
	.word	0x1C04FFF7
	.word	0xF7811C30
	.word	0x1C03FADB
	.word	0x0C1B041B
	.word	0x20014A03
	.word	0x1C289000
	.word	0xF03F1C21
	.word	0xE015FABB
	.word	0x083ED9FC
	.word	0x30801C38
	.word	0x22004906
	.word	0xF7C42300
	.word	0x2084F8BF
	.word	0x18390040
	.word	0x60082001
	.word	0x910C2100
	.word	0x0000E004
	.word	0x080FFA54
	.word	0x920C2200
.L0808C9F0:
	add	r3, sp, #0x30
	ldrb	r0, [r3]
	add	sp, #0x34
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.size func_0808C510, .-func_0808C510

@ ------------------------------------------------------------
@ func_0808CA04  @ ROM 0x08CA04  (3722 bytes, 1530 ins)  [Stan: func_0808CEC4 @ 0808CEC4]
@   refs: 0x080FFA54, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808CA04
	.type func_0808CA04, %function
func_0808CA04:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x5c
	adds	r7, r0, #0
	str	r1, [sp, #0x3c]
	mov	sb, r2
	movs	r0, #1
	str	r0, [sp, #0x40]
	cmp	r2, #0
	bne	.L0808CA30
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	b	.L0808CB82
.L0808CA30:
	ldr	r1, [sp, #0x3c]
	cmp	r1, #0
	beq	.L0808CA38
	b	.L0808CC00
.L0808CA38:
	mov	r2, sb
	cmp	r2, #8
	bgt	.L0808CA4C
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_0808C510
	bl	.L0808D87A
.L0808CA4C:
	adds	r6, r7, #0
	adds	r6, #0xfc
	ldr	r0, [r6]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CA72
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_0808C510
	bl	.L0808D87A
.L0808CA72:
	ldr	r0, [r6]
	bl	func_0800F1E4
	cmp	r0, #1
	beq	.L0808CA80
	bl	.L0808D3E2
.L0808CA80:
	ldr	r1, [r6]
	add	r0, sp, #4
	bl	func_0800F274
	add	r0, sp, #4
	bl	func_0800F0C8
	add	r4, sp, #0x2c
	strb	r0, [r4]
	adds	r0, r7, #0
	adds	r0, #0x94
	str	r0, [sp, #0x44]
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080CD994
	mov	sl, r0
	add	r5, sp, #8
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	adds	r1, r0, #0
	adds	r0, r5, #0
	movs	r2, #2
	bl	func_080D314C
	adds	r0, r5, #0
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CB44
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808CB24
	ldr	r0, [r6]
	bl	func_0800F370
	mov	r2, r8
	ldr	r0, [r2]
	mov	r1, sl
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	add	r0, sp, #4
	bl	func_0800F0C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #0x2c
	bl	.L0808D37C
.L0808CB24:
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r2, [sp, #0x40]
	str	r2, [r0]
	bl	.L0808D3E2
	.word	0x080FFA54
.L0808CB44:
	adds	r0, r4, #0
	bl	func_0800DF34
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x2d
	strb	r1, [r0]
	bl	func_0800DF34
	eors	r0, r4
	rsbs	r1, r0, #0
	orrs	r1, r0
	cmp	r1, #0
	bge	.L0808CB90
	adds	r0, r5, #0
	bl	func_0800E070
	cmp	r0, #1
	beq	.L0808CB76
	bl	.L0808D42C
.L0808CB76:
	ldr	r1, [sp, #0x44]
	ldr	r0, [r1]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
.L0808CB82:
	bl	func_0808C510
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x40]
	bl	.L0808D87A
.L0808CB90:
	adds	r0, r5, #0
	bl	func_0800E070
	cmp	r0, #0x63
	bne	.L0808CB9E
	bl	.L0808D3E2
.L0808CB9E:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808CBDE
	ldr	r0, [r6]
	bl	func_0800F370
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E084
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r2, r8
	ldr	r0, [r2]
	mov	r1, sl
	bl	.L0808D7BA
.L0808CBDE:
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r1, [sp, #0x40]
	str	r1, [r0]
	bl	.L0808D42C
	movs	r0, r0
	.word	0x080FFA54
.L0808CC00:
	ldr	r3, [sp, #0x3c]
	cmp	r3, #8
	ble	.L0808CC08
	b	.L0808D176
.L0808CC08:
	mov	r0, sb
	cmp	r0, #8
	ble	.L0808CC10
	b	.L0808CDD6
.L0808CC10:
	add	r4, sp, #0x10
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	adds	r1, r3, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_080CAAF8
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	add	r4, sp, #0x1c
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_080CAAF8
	ldm	r0!, {r1, r2, r3}
	stm	r4!, {r1, r2, r3}
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r5, r7, r0
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	add	r6, sp, #8
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #8]
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CC98
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CC98
	bl	.L0808D87A
.L0808CC98:
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CD10
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #8]
	str	r1, [r0]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x28
	bl	func_0800EFCC
	ldr	r0, [sp, #0x28]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x20]
	ldr	r3, [sp, #0x24]
	ldr	r0, [sp, #0x40]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CAE4C
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	bl	.L0808D87A
.L0808CD10:
	adds	r0, r6, #0
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CD6A
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0x28
	bl	func_0800EFCC
	ldr	r0, [sp, #0x28]
	str	r0, [r4]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #4]
	str	r1, [r0]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L0808CDB6
.L0808CD6A:
	ldr	r4, [r5]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #8]
	str	r1, [r0]
	ldr	r4, [r5]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r1, [sp, #4]
	str	r1, [r0]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x20]
	ldr	r3, [sp, #0x24]
	ldr	r0, [sp, #0x40]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CAE4C
.L0808CDB6:
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	ldr	r2, [sp, #0x14]
	ldr	r3, [sp, #0x18]
	ldr	r0, [sp, #0x40]
	str	r0, [sp]
	adds	r0, r4, #0
	bl	func_080CAE4C
	bl	.L0808D87A
.L0808CDD6:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r7, r1
	str	r1, [sp, #0x48]
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #4]
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080CD994
	mov	sl, r0
	add	r4, sp, #8
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	r8, r2
	ldr	r0, [r2]
	mov	r1, sl
	bl	func_0800BA80
	adds	r1, r0, #0
	adds	r0, r4, #0
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CEE4
	add	r0, sp, #8
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CE42
	bl	.L0808D87A
.L0808CE42:
	add	r0, sp, #8
	bl	func_0800E038
	mov	r5, sp
	adds	r5, #0x2e
	strb	r0, [r5]
	ldr	r3, [sp, #0x48]
	ldr	r4, [r3]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0xc
	ldrb	r1, [r5]
	bl	func_0800F020
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E0B4
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x28]
	ldr	r0, [sp, #0x40]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	bl	func_080CAB14
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CECC
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	bl	.L0808D72C
	.word	0x083ED9FC
.L0808CECC:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r2, r8
	ldr	r0, [r2]
	mov	r1, sl
	bl	.L0808D7BA
.L0808CEE4:
	add	r0, sp, #8
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CF9E
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #1
	beq	.L0808CEFC
	b	.L0808D3E2
.L0808CEFC:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808CF28
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r2, [sp, #0x40]
	str	r2, [r0]
	b	.L0808D3E2
	.word	0xFA540000
	.byte	0x0F
	.byte	0x08
.L0808CF28:
	add	r0, sp, #4
	bl	func_0800F0C8
	mov	r6, sp
	adds	r6, #0x2f
	strb	r0, [r6]
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	adds	r4, r0, #0
	add	r5, sp, #0xc
	ldrb	r1, [r6]
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r2, [sp, #0x48]
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r6, #0
	b	.L0808D37C
.L0808CF9E:
	add	r0, sp, #4
	bl	func_0800F07C
	cmp	r0, #1
	beq	.L0808CFAA
	b	.L0808D39C
.L0808CFAA:
	add	r0, sp, #4
	bl	func_0800F0C8
	add	r5, sp, #0x30
	strb	r0, [r5]
	add	r0, sp, #8
	bl	func_0800E038
	mov	r4, sp
	adds	r4, #0x31
	strb	r0, [r4]
	adds	r0, r5, #0
	bl	func_0800DF34
	adds	r6, r0, #0
	adds	r0, r4, #0
	bl	func_0800DF34
	cmp	r6, r0
	beq	.L0808CFDE
	add	r0, sp, #8
	bl	func_0800E070
	cmp	r0, #1
	beq	.L0808CFDE
	b	.L0808D42C
.L0808CFDE:
	add	r0, sp, #0x30
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x31
	bl	func_0800DF34
	cmp	r4, r0
	beq	.L0808D0D8
	add	r0, sp, #8
	bl	func_0800E070
	mov	r8, r0
	cmp	r0, #1
	bne	.L0808D0D8
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D028
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r0, r7, r3
	mov	r1, r8
	str	r1, [r0]
	b	.L0808D42C
	.word	0x080FFA54
.L0808D028:
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r0, [r0]
	mov	r1, sl
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	add	r0, sp, #0x30
	ldrb	r1, [r0]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r5, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	movs	r2, #0x31
	add	r2, sp, r2
	ldrb	r1, [r2]
	adds	r0, r4, #0
	bl	func_0800F020
	ldr	r0, [sp, #0xc]
	str	r0, [r5]
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x31
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r6, [pc, #0x38]
	mov	r0, r8
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	bl	func_080CAB14
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #0x30
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	mov	r1, r8
	str	r1, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	bl	func_080CBF38
	b	.L0808D87A
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808D0D8:
	add	r0, sp, #8
	bl	func_0800E070
	cmp	r0, #0x63
	bne	.L0808D0E4
	b	.L0808D42C
.L0808D0E4:
	add	r0, sp, #4
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D114
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r1, r7, r3
	movs	r0, #1
	str	r0, [r1]
	movs	r0, #0
	str	r0, [sp, #0x40]
	b	.L0808D87A
	.word	0xFA540000
	.byte	0x0F
	.byte	0x08
.L0808D114:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r6, r7, r1
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E084
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	b	.L0808D7BA
.L0808D176:
	adds	r3, r7, #0
	adds	r3, #0x90
	str	r3, [sp, #0x50]
	ldr	r0, [r3]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	bl	func_080CD994
	str	r0, [sp, #0x4c]
	ldr	r0, [sp, #0x50]
	str	r0, [sp, #0x58]
	mov	r1, sb
	cmp	r1, #8
	ble	.L0808D19A
	b	.L0808D4F8
.L0808D19A:
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	r8, r2
	ldr	r0, [r2]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r6, r7, r3
	ldr	r4, [r6]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #8]
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D1EC
	add	r0, sp, #8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D1EC
	b	.L0808D87A
.L0808D1EC:
	add	r0, sp, #8
	bl	func_0800F04C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D2AC
	ldr	r4, [r6]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	add	r4, sp, #0xc
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800F020
	ldr	r0, [sp, #0xc]
	str	r0, [r5]
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E0B4
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x32
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x4c]
	ldr	r0, [sp, #0x40]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CAB14
	ldr	r1, [sp, #0x50]
	ldr	r0, [r1]
	bl	func_080CE864
	adds	r1, r7, #0
	adds	r1, #0x94
	ldr	r1, [r1]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L0808D27E
	b	.L0808D87A
.L0808D27E:
	mov	r2, r8
	ldr	r0, [r2]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D294
	b	.L0808D726
.L0808D294:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r3, r8
	ldr	r0, [r3]
	b	.L0808D7B8
	.word	0x083ED9FC
.L0808D2AC:
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D3A2
	add	r0, sp, #8
	bl	func_0800F07C
	cmp	r0, #1
	bne	.L0808D39C
	add	r0, sp, #8
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D2EC
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x14]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r2, [sp, #0x40]
	str	r2, [r0]
	b	.L0808D3E2
	.word	0x080FFA54
.L0808D2EC:
	ldr	r4, [r6]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r5]
	mov	r1, r8
	ldr	r0, [r1]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r0, sp, #8
	bl	func_0800F0C8
	adds	r1, r0, #0
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r2, [sp, #0x50]
	ldr	r0, [r2]
	bl	func_080CE864
	adds	r1, r7, #0
	adds	r1, #0x94
	ldr	r1, [r1]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L0808D360
	b	.L0808D87A
.L0808D360:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #8
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x33
	strb	r1, [r0]
.L0808D37C:
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x10]
	ldr	r0, [sp, #0x40]
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
	b	.L0808D87A
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808D39C:
	movs	r1, #0
	str	r1, [sp, #0x40]
	b	.L0808D87A
.L0808D3A2:
	add	r0, sp, #8
	bl	func_0800F07C
	cmp	r0, #1
	bne	.L0808D42C
	add	r0, sp, #8
	bl	func_0800F0C8
	mov	r5, sp
	adds	r5, #0x35
	strb	r0, [r5]
	add	r0, sp, #4
	bl	func_0800E038
	add	r4, sp, #0x34
	strb	r0, [r4]
	adds	r0, r4, #0
	bl	func_0800DF34
	adds	r6, r0, #0
	adds	r0, r5, #0
	bl	func_0800DF34
	mov	sl, r5
	mov	r8, r4
	cmp	r6, r0
	beq	.L0808D3E8
	add	r0, sp, #4
	bl	func_0800E070
	cmp	r0, #1
	beq	.L0808D3E8
.L0808D3E2:
	movs	r3, #0
	str	r3, [sp, #0x40]
	b	.L0808D87A
.L0808D3E8:
	mov	r0, r8
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_0800DF34
	cmp	r4, r0
	bne	.L0808D3FC
	b	.L0808D87A
.L0808D3FC:
	add	r0, sp, #4
	bl	func_0800E070
	adds	r6, r0, #0
	cmp	r6, #1
	beq	.L0808D40A
	b	.L0808D87A
.L0808D40A:
	add	r0, sp, #8
	bl	func_0800F0FC
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D438
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	str	r6, [r0]
.L0808D42C:
	movs	r2, #0
	str	r2, [sp, #0x40]
	b	.L0808D87A
	.word	0xFA540000
	.byte	0x0F
	.byte	0x08
.L0808D438:
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r0, [r0]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	mov	r0, sl
	ldrb	r1, [r0]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r5, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	mov	r2, r8
	ldrb	r1, [r2]
	adds	r0, r4, #0
	bl	func_0800F020
	ldr	r0, [sp, #0xc]
	str	r0, [r5]
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r0, [pc, #0x4c]
	mov	r8, r0
	str	r6, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CAB14
	ldr	r1, [sp, #0x58]
	ldr	r0, [r1]
	bl	func_080CE864
	adds	r1, r7, #0
	adds	r1, #0x94
	ldr	r1, [r1]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L0808D4CC
	b	.L0808D87A
.L0808D4CC:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	str	r6, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CBF38
	b	.L0808D87A
	.word	0x083ED9FC
.L0808D4F8:
	adds	r2, r7, #0
	adds	r2, #0x94
	str	r2, [sp, #0x54]
	ldr	r0, [r2]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080CD994
	mov	sl, r0
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r6, r7, r3
	ldr	r0, [r6]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #8
	mov	r8, r0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	adds	r1, r0, #0
	mov	r0, r8
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D556
	mov	r0, r8
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D556
	b	.L0808D87A
.L0808D556:
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D5F8
	ldr	r0, [r6]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	mov	r1, r8
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DFF0
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	ldr	r1, [sp, #0x50]
	ldr	r0, [r1]
	bl	func_080CE864
	ldr	r2, [sp, #0x54]
	ldr	r1, [r2]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L0808D5B8
	b	.L0808D87A
.L0808D5B8:
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x36
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	mov	r0, r8
	bl	func_0800E070
	ldr	r2, [pc, #0xc]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r3, r4, #0
	bl	func_080CBF38
	b	.L0808D87A
	.word	0x083ED9FC
.L0808D5F8:
	mov	r0, r8
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808D670
	ldr	r0, [r6]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DFF0
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x37
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	add	r0, sp, #4
	bl	func_0800E070
	ldr	r2, [pc, #0xc]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r3, r4, #0
	bl	func_080CBF38
	b	.L0808D710
	.word	0x083ED9FC
.L0808D670:
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	add	r0, sp, #0x38
	strb	r1, [r0]
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x39
	strb	r1, [r0]
	bl	func_0800DF34
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808D69C
	movs	r1, #1
.L0808D69C:
	cmp	r1, #0
	bne	.L0808D6A2
	b	.L0808D7CE
.L0808D6A2:
	mov	r0, r8
	bl	func_0800E070
	adds	r4, r0, #0
	movs	r5, #0x63
	subs	r4, r5, r4
	add	r0, sp, #4
	bl	func_0800E070
	cmp	r4, r0
	blo	.L0808D73C
	ldr	r0, [r6]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DFF0
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800E070
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800E084
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E070
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
.L0808D710:
	ldr	r3, [sp, #0x50]
	ldr	r0, [r3]
	bl	func_080CE864
	ldr	r2, [sp, #0x54]
	ldr	r1, [r2]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	beq	.L0808D726
	b	.L0808D87A
.L0808D726:
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
.L0808D72C:
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	b	.L0808D87A
.L0808D73C:
	ldr	r0, [r6]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800E070
	adds	r1, r0, #0
	subs	r1, r5, r1
	adds	r0, r4, #0
	bl	func_0800E0B4
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800E070
	adds	r1, r0, #0
	subs	r1, r5, r1
	adds	r0, r4, #0
	bl	func_0800E084
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E070
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	ldr	r3, [sp, #0x50]
	ldr	r0, [r3]
	bl	func_080CE864
	ldr	r2, [sp, #0x54]
	ldr	r1, [r2]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	bne	.L0808D87A
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
.L0808D7B8:
	ldr	r1, [sp, #0x4c]
.L0808D7BA:
	bl	func_0800BA80
	bl	func_0800E070
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L0808D87A
.L0808D7CE:
	ldr	r0, [r6]
	ldr	r1, [sp, #0x4c]
	bl	func_0800BA80
	mov	r1, r8
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800BA80
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	add	r0, sp, #4
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3a
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	add	r0, sp, #4
	bl	func_0800E070
	ldr	r3, [pc, #0x74]
	mov	sb, r3
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r2, sb
	adds	r3, r4, #0
	bl	func_080CBF38
	ldr	r1, [sp, #0x50]
	ldr	r0, [r1]
	bl	func_080CE864
	ldr	r2, [sp, #0x54]
	ldr	r1, [r2]
	adds	r1, #0xbc
	ldr	r1, [r1]
	cmp	r0, r1
	bne	.L0808D87A
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x3c]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3b
	strb	r1, [r0]
	bl	func_0800DF64
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	mov	r0, r8
	bl	func_0800E070
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r2, sb
	adds	r3, r4, #0
	bl	func_080CBF38
.L0808D87A:
	add	r3, sp, #0x40
	ldrb	r0, [r3]
	add	sp, #0x5c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x083ED9FC
	.size func_0808CA04, .-func_0808CA04

@ ------------------------------------------------------------
@ func_0808D894  @ ROM 0x08D894  (1770 bytes, 733 ins)  [Stan: func_0808DD54 @ 0808DD54]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808D894
	.type func_0808D894, %function
func_0808D894:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x24
	adds	r7, r0, #0
	str	r1, [sp, #0x18]
	str	r2, [sp, #0x1c]
	cmp	r1, #0
	beq	.L0808D8AC
	b	.L0808DA06
.L0808D8AC:
	movs	r0, #0xfc
	adds	r0, r0, r7
	mov	sl, r0
	ldr	r0, [r0]
	bl	func_0800F238
	add	r1, sp, #0x10
	mov	r8, r1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	bl	func_080CD994
	mov	sb, r0
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r6, r7, r2
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808D9D4
	add	r0, sp, #4
	bl	func_0800E038
	movs	r1, #0x11
	add	r1, sp, r1
	mov	r8, r1
	strb	r0, [r1]
	add	r0, sp, #0x10
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DF34
	cmp	r4, r0
	bne	.L0808D958
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E084
	mov	r2, sl
	ldr	r0, [r2]
	bl	func_0800F370
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	bl	func_0800E070
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L0808DC1C
.L0808D958:
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #8
	mov	r0, sp
	ldrb	r1, [r0, #0x10]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800F370
	mov	r2, sl
	ldr	r0, [r2]
	mov	r2, r8
	ldrb	r1, [r2]
	bl	func_0800F3C8
	ldr	r4, [r7, #0x78]
	ldr	r6, [pc, #0x3c]
	mov	r0, r8
	bl	func_0800DF64
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	adds	r1, r6, #0
	movs	r3, #1
	bl	func_080CB300
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	add	r0, sp, #0x10
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	adds	r2, r6, #0
	b	.L0808DC18
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808D9D4:
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #8
	mov	r0, r8
	ldrb	r1, [r0]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800F370
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	b	.L0808DBF4
.L0808DA06:
	ldr	r2, [sp, #0x18]
	cmp	r2, #8
	ble	.L0808DA0E
	b	.L0808DC28
.L0808DA0E:
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	sl, r0
	ldr	r4, [r0]
	adds	r0, r7, #0
	adds	r1, r2, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	bl	func_0800F0C8
	movs	r1, #0x12
	add	r1, sp, r1
	mov	r8, r1
	strb	r0, [r1]
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	bl	func_080CD994
	mov	sb, r0
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r6, r7, r2
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808DA70
	b	.L0808DB9C
.L0808DA70:
	add	r0, sp, #4
	bl	func_0800E038
	movs	r1, #0x13
	add	r1, sp, r1
	mov	r8, r1
	strb	r0, [r1]
	mov	r0, sp
	adds	r0, #0x12
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DF34
	cmp	r4, r0
	bne	.L0808DAFC
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	movs	r1, #1
	bl	func_0800E084
	mov	r2, sl
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	add	r0, sp, #0xc
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	bl	func_0800E070
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L0808DC1C
.L0808DAFC:
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #0xc
	mov	r0, sp
	ldrb	r1, [r0, #0x12]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r1, sl
	ldr	r5, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r5, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	mov	r2, r8
	ldrb	r1, [r2]
	adds	r0, r4, #0
	bl	func_0800F020
	ldr	r0, [sp, #0xc]
	str	r0, [r5]
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r0, [pc, #0x38]
	mov	r8, r0
	movs	r5, #1
	str	r5, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CAB14
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x12
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	str	r5, [sp]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, r8
	b	.L0808DC18
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808DB9C:
	ldr	r0, [r6]
	mov	r1, sb
	bl	func_0800BA80
	adds	r4, r0, #0
	add	r5, sp, #0xc
	mov	r2, r8
	ldrb	r1, [r2]
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r0, sl
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #0xc]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
.L0808DBF4:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x14]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
.L0808DC18:
	bl	func_080CBF38
.L0808DC1C:
	adds	r7, #0x90
	str	r7, [sp, #0x20]
	b	.L0808DF66
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808DC28:
	ldr	r1, [sp, #0x18]
	ldr	r2, [sp, #0x1c]
	cmp	r1, r2
	bne	.L0808DC34
	movs	r0, #0
	str	r0, [sp, #0x1c]
.L0808DC34:
	adds	r4, r7, #0
	adds	r4, #0x90
	ldr	r0, [r4]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	bl	func_080CD994
	mov	sl, r0
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	str	r4, [sp, #0x20]
	ldr	r2, [sp, #0x1c]
	cmp	r2, #0
	beq	.L0808DC6E
	b	.L0808DDBC
.L0808DC6E:
	movs	r0, #0xfc
	adds	r0, r0, r7
	mov	sb, r0
	ldr	r0, [r0]
	bl	func_0800F238
	mov	r6, sp
	adds	r6, #0x15
	strb	r0, [r6]
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808DD44
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E038
	add	r6, sp, #0x14
	strb	r0, [r6]
	adds	r0, r6, #0
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x15
	bl	func_0800DF34
	cmp	r4, r0
	bne	.L0808DCB4
	b	.L0808DF66
.L0808DCB4:
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_0800F370
	mov	r1, sb
	ldr	r0, [r1]
	ldrb	r1, [r6]
	bl	func_0800F3C8
	mov	r2, r8
	ldr	r0, [r2]
	mov	r1, sl
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #8
	mov	r0, sp
	ldrb	r1, [r0, #0x15]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x78]
	ldr	r1, [pc, #0x50]
	mov	r8, r1
	adds	r0, r6, #0
	bl	func_0800DF64
	adds	r2, r0, #0
	lsls	r2, r2, #0x10
	lsrs	r2, r2, #0x10
	adds	r0, r4, #0
	mov	r1, r8
	movs	r3, #1
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r2, [sp, #0x20]
	ldr	r0, [r2]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808DD1E
	b	.L0808DF66
.L0808DD1E:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x15
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	movs	r0, #1
	str	r0, [sp]
	b	.L0808DEC0
	.word	0x083ED9FC
.L0808DD44:
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	adds	r5, r0, #0
	add	r4, sp, #8
	ldrb	r1, [r6]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r2, sb
	ldr	r0, [r2]
	bl	func_0800F370
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x20]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808DD8C
	b	.L0808DF66
.L0808DD8C:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x10]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
	b	.L0808DF66
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808DDBC:
	movs	r2, #0x80
	lsls	r2, r2, #1
	adds	r2, r2, r7
	mov	sb, r2
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	bl	func_0800F0C8
	mov	r6, sp
	adds	r6, #0x17
	strb	r0, [r6]
	add	r0, sp, #4
	bl	func_0800E05C
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808DED0
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	bl	func_0800E038
	mov	r6, sp
	adds	r6, #0x16
	strb	r0, [r6]
	adds	r0, r6, #0
	bl	func_0800DF34
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x17
	bl	func_0800DF34
	cmp	r4, r0
	bne	.L0808DE18
	b	.L0808DF66
.L0808DE18:
	mov	r2, sb
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r5, r0, #0
	add	r4, sp, #8
	ldrb	r1, [r6]
	adds	r0, r4, #0
	bl	func_0800F020
	ldr	r0, [sp, #8]
	str	r0, [r5]
	mov	r1, r8
	ldr	r0, [r1]
	mov	r1, sl
	bl	func_0800BA80
	adds	r5, r0, #0
	mov	r2, sp
	ldrb	r1, [r2, #0x17]
	adds	r0, r4, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r0, [pc, #0x50]
	mov	r8, r0
	movs	r6, #1
	str	r6, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CAB14
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x20]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L0808DF66
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r0, sp
	adds	r0, #0x17
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	str	r6, [sp]
.L0808DEC0:
	adds	r0, r5, #0
	adds	r1, r4, #0
	mov	r2, r8
	bl	func_080CBF38
	b	.L0808DF66
	.word	0x083ED9FC
.L0808DED0:
	mov	r2, r8
	ldr	r0, [r2]
	mov	r1, sl
	bl	func_0800BA80
	adds	r4, r0, #0
	add	r5, sp, #8
	ldrb	r1, [r6]
	adds	r0, r5, #0
	movs	r2, #1
	bl	func_0800E008
	adds	r0, r4, #0
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r0, sb
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800EFCC
	ldr	r0, [sp, #8]
	str	r0, [r4]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x1c]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x20]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L0808DF66
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x18]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DF64
	adds	r3, r0, #0
	lsls	r3, r3, #0x10
	lsrs	r3, r3, #0x10
	ldr	r2, [pc, #0x24]
	movs	r0, #1
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CBF38
.L0808DF66:
	ldr	r2, [sp, #0x20]
	ldr	r0, [r2]
	bl	func_080CE4E0
	add	sp, #0x24
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x083ED9FC
	.size func_0808D894, .-func_0808D894

@ ------------------------------------------------------------
@ func_0808DF84  @ ROM 0x08DF84  (524 bytes, 212 ins)  [Stan: func_0808E444 @ 0808E444]
@   refs: 0x080FFA94, 0x080FFA9C, 0x08118CB0, 0x08118CCC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808DF84
	.type func_0808DF84, %function
func_0808DF84:
	push	{r4, r5, r6, r7, lr}
	sub	sp, #0x14
	adds	r5, r0, #0
	adds	r7, r1, #0
	cmp	r7, #0
	bne	.L0808E010
	adds	r4, r5, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800F170
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808DFA2
	b	.L0808E188
.L0808DFA2:
	ldr	r0, [r4]
	bl	func_0800F1E4
	cmp	r0, #0
	beq	.L0808DFB2
	cmp	r0, #1
	beq	.L0808DFD4
	b	.L0808E13C
.L0808DFB2:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x10]
	ldr	r3, [pc, #0x10]
	str	r7, [sp]
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	b	.L0808E17A
	.word	0x8CB00000
	.word	0xFA940811
	.word	0xFA9C080F
	.byte	0x0F
	.byte	0x08
.L0808DFD4:
	ldr	r0, [r4]
	bl	func_0800F238
	adds	r1, r0, #0
	add	r0, sp, #0x10
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808DFF0
	b	.L0808E13C
.L0808DFF0:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0xc]
	ldr	r1, [r1]
	ldr	r2, [pc, #0xc]
	ldr	r3, [pc, #0x10]
	str	r7, [sp]
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	b	.L0808E17A
	.word	0x08118CB0
	.word	0x080FFA94
	.word	0x080FFA9C
.L0808E010:
	cmp	r7, #8
	bgt	.L0808E0C8
	ldr	r4, [r5, #0x78]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0808E038
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L0808E03A
.L0808E038:
	movs	r2, #1
.L0808E03A:
	adds	r6, r2, #0
	cmp	r6, #0
	beq	.L0808E042
	b	.L0808E188
.L0808E042:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FCBC
	ldr	r0, [r0]
	str	r0, [sp, #0xc]
	add	r0, sp, #0xc
	bl	func_0800F07C
	cmp	r0, #1
	bne	.L0808E0A8
	add	r0, sp, #0xc
	bl	func_0800F0C8
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x11
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808E13C
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x10]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x10]
	ldr	r3, [pc, #0x10]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	b	.L0808E17A
	.word	0x8CB00000
	.word	0xFA940811
	.word	0xFA9C080F
	.byte	0x0F
	.byte	0x08
.L0808E0A8:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0xc]
	ldr	r1, [r1]
	ldr	r2, [pc, #0xc]
	ldr	r3, [pc, #0x10]
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	b	.L0808E17A
	.word	0x08118CB0
	.word	0x080FFA94
	.word	0x080FFA9C
.L0808E0C8:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r5, #0
	adds	r1, r7, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800BA80
	adds	r1, r0, #0
	add	r0, sp, #0xc
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r7, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	adds	r1, r0, #0
	movs	r2, #0
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq	.L0808E118
	ldr	r0, [r1, #8]
	cmp	r0, #0
	bne	.L0808E11A
.L0808E118:
	movs	r2, #1
.L0808E11A:
	cmp	r2, #0
	bne	.L0808E188
	add	r0, sp, #0xc
	bl	func_0800E038
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x12
	strb	r1, [r0]
	bl	func_0800DF90
	movs	r1, #1
	eors	r0, r1
	lsls	r0, r0, #0x18
	lsrs	r4, r0, #0x18
	cmp	r4, #0
	beq	.L0808E168
.L0808E13C:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #4
	str	r0, [r1]
	adds	r0, r5, #0
	adds	r0, #0xc
	movs	r1, #0xc7
	bl	func_08008B74
	b	.L0808E188
	.word	0x8CCC0000
	.byte	0x11
	.byte	0x08
.L0808E168:
	adds	r0, r5, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x20]
	ldr	r1, [r1]
	ldr	r2, [pc, #0x20]
	ldr	r3, [pc, #0x24]
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
.L0808E17A:
	bl	func_08050BBC
	movs	r0, #0x84
	lsls	r0, r0, #1
	adds	r1, r5, r0
	movs	r0, #3
	str	r0, [r1]
.L0808E188:
	add	sp, #0x14
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x08118CB0
	.word	0x080FFA94
	.word	0x080FFA9C
	.size func_0808DF84, .-func_0808DF84

@ ------------------------------------------------------------
@ func_0808E19C  @ ROM 0x08E19C  (160 bytes, 68 ins)  [Stan: func_0808E65C @ 0808E65C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E19C
	.type func_0808E19C, %function
func_0808E19C:
	push	{r4, r5, r6, lr}
	sub	sp, #4
	adds	r5, r0, #0
	adds	r6, r1, #0
	cmp	r6, #0
	bne	.L0808E1B8
	adds	r0, #0xfc
	ldr	r0, [r0]
	bl	func_0800F370
	ldr	r0, [r5, #0x78]
	bl	func_080CB8C4
	b	.L0808E234
.L0808E1B8:
	cmp	r6, #8
	bgt	.L0808E1EE
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r4, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	mov	r0, sp
	adds	r1, r4, #0
	bl	func_0800FCC4
	ldr	r4, [r5, #0x78]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L0808E234
.L0808E1EE:
	adds	r0, r5, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r5, #0
	adds	r1, r6, #0
	bl	func_080CD994
	adds	r1, r0, #0
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r5, r2
	ldr	r0, [r0]
	bl	func_0800BA80
	adds	r4, r0, #0
	mov	r0, sp
	bl	func_0800DFF0
	adds	r0, r4, #0
	mov	r1, sp
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r5, #0x7c]
	adds	r0, r5, #0
	adds	r1, r6, #0
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
.L0808E234:
	add	sp, #4
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
	.size func_0808E19C, .-func_0808E19C

@ ------------------------------------------------------------
@ func_0808E23C  @ ROM 0x08E23C  (1500 bytes, 277 ins)  [Stan: func_0808E6FC @ 0808E6FC]
@   refs: 0x0808E4C0, 0x080E4E68, 0x080E4FC0, 0x080FFAA4, 0x080FFAAC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E23C
	.type func_0808E23C, %function
func_0808E23C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x1c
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
	ldr	r0, [pc, #0x228]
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
	beq	.L0808E2B4
	cmp	r1, #0
	beq	.L0808E2B4
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808E2B4:
	str	r5, [r6]
	ldr	r0, [r7, #0x78]
	bl	func_080CA8A0
	adds	r0, r7, #0
	mov	r1, r8
	bl	func_0808C1A4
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
	ldr	r0, [pc, #0x1cc]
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
	beq	.L0808E314
	cmp	r1, #0
	beq	.L0808E314
	movs	r2, #0x84
	lsls	r2, r2, #2
	adds	r0, r1, r2
	ldr	r0, [r0]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808E314:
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
	str	r4, [sp, #0x18]
	cmp	r5, r0
	beq	.L0808E340
	cmp	r0, #0
	beq	.L0808E340
	movs	r1, #3
	bl	func_080CDBEC
.L0808E340:
	str	r5, [r4]
	ldr	r1, [sp, #0x18]
	ldr	r0, [r1]
	adds	r0, #0xbc
	ldr	r1, [r0]
	adds	r0, r7, #0
	bl	func_0808C380
	ldr	r2, [sp, #0x18]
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
	beq	.L0808E3AA
	cmp	r5, #0
	beq	.L0808E3AA
	ldr	r0, [pc, #0x134]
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
.L0808E3AA:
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
	beq	.L0808E400
	cmp	r5, #0
	beq	.L0808E400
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
	ldr	r0, [pc, #0xb8]
	str	r0, [r5, #4]
	adds	r0, r5, #0
	bl	func_08000608
.L0808E400:
	mov	r2, sl
	mov	r0, r8
	str	r2, [r0]
	ldr	r0, [r6]
	ldr	r1, [r0, #4]
	adds	r0, r7, #0
	bl	func_0808C434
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
	ldr	r0, [pc, #0x7c]
	str	r0, [r4, #8]
	adds	r5, r4, #0
	adds	r5, #0xc
	adds	r0, r5, #0
	bl	func_08009308
	str	r4, [sp, #0x14]
	ldr	r1, [pc, #0x70]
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
	movs	r1, #0
	mov	r8, r1
.L0808E466:
	adds	r0, r7, #0
	bl	func_080087D0
	adds	r0, r7, #0
	bl	func_080088C0
	adds	r0, r7, #0
	bl	func_080CDAD4
	ldr	r3, [sp, #0x14]
	ldr	r1, [r3]
	rsbs	r0, r1, #0
	orrs	r0, r1
	cmp	r0, #0
	blt	.L0808E466
	mov	r2, r8
	cmp	r2, #0
	beq	.L0808E48C
	b	.L0808E7FC
.L0808E48C:
	ldr	r0, [r6]
	ldr	r5, [r0, #4]
	movs	r1, #0x84
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	cmp	r0, #4
	bhi	.L0808E466
	lsls	r0, r0, #2
	ldr	r1, [pc, #0x1c]
	adds	r0, r0, r1
	ldr	r0, [r0]
	mov	pc, r0
	movs	r0, r0
	.word	0x080FFAA4
	.word	0x080FFAAC
	.word	0x080E4E68
	.word	0x080E4FC0
	.word	0x00000889
	.word	0x0808E4C0
	.word	0x0808E4D4
	.word	0x0808E732
	.word	0x0808E768
	.word	0x0808E7A6
	.word	0x0808E7DA
	.word	0xF77A1C38
	.word	0x2140FA01
	.word	0x28004008
	.word	0x6830D00C
	.word	0x28096840
	.word	0x280DDD04
	.word	0x1C38DC02
	.word	0xFF92F7FD
	.word	0xF03E6830
	.word	0xE03EFEAD
	.word	0xF77A1C38
	.word	0x2180F9ED
	.word	0x28004008
	.word	0x6830D00A
	.word	0x280D6840
	.word	0x1C38DD02
	.word	0xFF72F7FD
	.word	0xF03E6830
	.word	0xE02CFEFD
	.word	0xF77A1C38
	.word	0x2110F9DB
	.word	0x28004008
	.word	0x6830D003
	.word	0xFFD6F03E
	.word	0x1C38E021
	.word	0xF9D0F77A
	.word	0x40082120
	.word	0xD0032800
	.word	0xF03E6830
	.word	0xE016FF63
	.word	0x1C382400
	.word	0xF9C4F77A
	.word	0x21010A00
	.word	0x29004001
	.word	0x1C38D107
	.word	0xF9BCF77A
	.word	0x21020A00
	.word	0x29004001
	.word	0x2401D000
	.word	0xD0082C00
	.word	0xF03F6830
	.word	0x1C38F809
	.word	0x21CB300C
	.word	0xFAF8F77A
	.word	0x1C38E0CC
	.word	0xF9A4F77A
	.word	0x40082101
	.word	0xD1002800
	.word	0x464AE08B
	.word	0x1C186813
	.word	0x78003084
	.word	0xD1102800
	.word	0x68416830
	.word	0xDC042908
	.word	0x22001C18
	.word	0xFF70F03F
	.word	0x9A06E0B4
	.word	0x30BC6810
	.word	0x1C186802
	.word	0xFF68F03F
	.word	0x6830E0AC
	.word	0x1C186844
	.word	0xF948F040
	.word	0xD1444284
	.word	0x68084649
	.word	0xF942F040
	.word	0xDD1A2809
	.word	0x68109A06
	.word	0x680430BC
	.word	0x68084649
	.word	0xF93AF040
	.word	0xD0104284
	.word	0x6810464A
	.word	0xF932F040
	.word	0x68301C01
	.word	0x1C386842
	.word	0xF9FEF7FE
	.word	0x28000600
	.word	0x2284D114
	.word	0x18B80052
	.word	0x4649E042
	.word	0xF0406808
	.word	0x1C04F921
	.word	0x6810464A
	.word	0xF91EF040
	.word	0x1C381C02
	.word	0xF7FD1C21
	.word	0x0600FF6F
	.word	0xD00E2800
	.word	0x68416830
	.word	0xF7FD1C38
	.word	0x1C38FEF9
	.word	0x21C5300C
	.word	0xFA94F77A
	.word	0x68084649
	.word	0xFF46F03F
	.word	0x2284E064
	.word	0x18B80052
	.word	0x4649E01E
	.word	0xF0406808
	.word	0x1C01F8FD
	.word	0x68426830
	.word	0xF7FE1C38
	.word	0x0600F9C9
	.word	0xD00E2800
	.word	0x68416830
	.word	0xF7FD1C38
	.word	0x1C38FED9
	.word	0x21C5300C
	.word	0xFA74F77A
	.word	0x6810464A
	.word	0xFF26F03F
	.word	0x2184E044
	.word	0x18780049
	.word	0x28016800
	.word	0x1C38D03E
	.word	0x21C7300C
	.word	0xFA64F77A
	.word	0x1C38E038
	.word	0xF910F77A
	.word	0x40082102
	.word	0xD0252800
	.word	0x6811464A
	.word	0x30841C08
	.word	0x28007800
	.word	0x1C08D003
	.word	0xFF08F03F
	.word	0x9A05E026
	.word	0x42486811
	.word	0x28004308
	.word	0x2001DB20
	.word	0x49084680
	.word	0x300C1C10
	.word	0x23012201
	.word	0xFE48F77A
	.word	0xF77A1C38
	.word	0x6882F929
	.word	0x69129905
	.word	0xFCE6F044
	.word	0x0000E00E
	.word	0x00000889
	.word	0xF77A1C38
	.word	0x2108F8E3
	.word	0x28004008
	.word	0x6830D004
	.word	0x1C386841
	.word	0xFC32F7FF
	.word	0x68416830
	.word	0xD100428D
	.word	0x1C38E69D
	.word	0xFE82F7FD
	.word	0x1C38E699
	.word	0x68003088
	.word	0xD0002803
	.word	0x1C38E693
	.word	0x49073080
	.word	0x23004A07
	.word	0x93019300
	.word	0x93039302
	.word	0xFA22F7C2
	.word	0x00522284
	.word	0x200218B9
	.word	0xE6826008
	.word	0x080FFA94
	.word	0x080FFA9C
	.word	0x30881C38
	.word	0x28036800
	.word	0xE678D000
	.word	0x30801C38
	.word	0xFA00F7C2
	.word	0xD0022801
	.word	0xD00B2802
	.word	0x4649E02F
	.word	0xF0406808
	.word	0x1C01F869
	.word	0x68426830
	.word	0xF7FF1C38
	.word	0xE024F87D
	.word	0x6810464A
	.word	0xFE9EF03F
	.word	0x1C38E01F
	.word	0x68003088
	.word	0xD0002803
	.word	0x1C38E659
	.word	0xF7C23080
	.word	0x2801F9E1
	.word	0x6830D104
	.word	0x1C386841
	.word	0xFCEAF7FF
	.word	0x68416830
	.word	0xF7FD1C38
	.word	0x2284FE31
	.word	0x18B90052
	.word	0x1C38E00D
	.word	0x68003088
	.word	0xD0002803
	.word	0x6830E63F
	.word	0x1C386841
	.word	0xFE22F7FD
	.word	0x00402084
	.word	0x20001839
	.word	0xE6346008
.L0808E7FC:
	ldr	r0, [r3, #8]
	ldr	r2, [r0, #0xc]
	adds	r0, r3, #0
	movs	r1, #3
	bl	func_080D30CC
	add	sp, #0x1c
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0808E23C, .-func_0808E23C

@ ------------------------------------------------------------
@ func_0808E818  @ ROM 0x08E818  (44 bytes, 20 ins)  [Stan: func_0808ECD8 @ 0808ECD8]
@   refs: 0x080E71C0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E818
	.type func_0808E818, %function
func_0808E818:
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
	bl	func_0808C138
	str	r0, [r4, #4]
	ldr	r1, [r6]
	movs	r0, #0
	str	r0, [r6]
	str	r1, [r4, #8]
	adds	r0, r4, #0
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
	.word	0x080E71C0
	.size func_0808E818, .-func_0808E818

@ ------------------------------------------------------------
@ func_0808E848  @ ROM 0x08E848  (60 bytes, 27 ins)  [Stan: func_0808ED08 @ 0808ED08]
@   refs: 0x080E71C0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E848
	.type func_0808E848, %function
func_0808E848:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	adds	r5, r1, #0
	ldr	r0, [pc, #0x34]
	str	r0, [r4]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq	.L0808E864
	ldr	r0, [r1]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808E864:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.L0808E876
	ldr	r0, [r1, #4]
	ldr	r2, [r0, #8]
	adds	r0, r1, #0
	movs	r1, #3
	bl	func_080D30CC
.L0808E876:
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_080007EC
	pop	{r4, r5}
	pop	{r0}
	bx	r0
	.word	0x080E71C0
	.size func_0808E848, .-func_0808E848

@ ------------------------------------------------------------
@ func_0808E888  @ ROM 0x08E888  (28 bytes, 13 ins)  [Stan: func_0808ED48 @ 0808ED48]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E888
	.type func_0808E888, %function
func_0808E888:
	push	{r4, r5, lr}
	adds	r5, r0, #0
	adds	r4, r1, #0
	ldr	r0, [r4, #4]
	bl	func_0808E23C
	ldr	r1, [r4, #8]
	movs	r0, #0
	str	r0, [r4, #8]
	str	r1, [r5]
	adds	r0, r5, #0
	pop	{r4, r5}
	pop	{r1}
	bx	r1
	.size func_0808E888, .-func_0808E888

@ ------------------------------------------------------------
@ func_0808E8A4  @ ROM 0x08E8A4  (74 bytes, 36 ins)  [Stan: func_0808ED64 @ 0808ED64]
@   refs: 0x080E71D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E8A4
	.type func_0808E8A4, %function
func_0808E8A4:
	push	{r4, r5, lr}
	adds	r4, r0, #0
	bl	func_080CD9AC
	ldr	r0, [pc, #0x40]
	str	r0, [r4, #4]
	adds	r0, r4, #0
	adds	r0, #0x98
	movs	r3, #0
	strb	r3, [r0]
	adds	r2, r4, #0
	adds	r2, #0xfc
	ldr	r1, [r4, #8]
	ldr	r5, [pc, #0x34]
	adds	r0, r1, r5
	str	r0, [r2]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r2, r4, r0
	adds	r5, #4
	adds	r0, r1, r5
	str	r0, [r2]
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r4, r2
	movs	r5, #0xe0
	lsls	r5, r5, #2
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
	.word	0x080E71D0
	.word	0x00001C34
	.size func_0808E8A4, .-func_0808E8A4

@ ------------------------------------------------------------
@ func_0808E8F8  @ ROM 0x08E8F8  (14 bytes, 6 ins)  [Stan: func_0808EDB8 @ 0808EDB8]
@   refs: 0x080E71D0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E8F8
	.type func_0808E8F8, %function
func_0808E8F8:
	push	{lr}
	ldr	r2, [pc, #0xc]
	str	r2, [r0, #4]
	bl	func_080E2CA4
	pop	{r0}
	bx	r0
	.word	0x080E71D0
	.size func_0808E8F8, .-func_0808E8F8

@ ------------------------------------------------------------
@ func_0808E90C  @ ROM 0x08E90C  (198 bytes, 85 ins)  [Stan: func_0808EDCC @ 0808EDCC]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E90C
	.type func_0808E90C, %function
func_0808E90C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r5, r0, #0
	mov	r8, r1
	movs	r7, #0
	cmp	r1, #0
	beq	.L0808E97E
.L0808E91E:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r5, r1
	ldr	r0, [r0]
	adds	r1, r7, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808E978
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r5, #8]
	ldr	r2, [pc, #0x84]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DB40
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	ldr	r4, [r5, #0x78]
	add	r0, sp, #4
	bl	func_0800DC28
	str	r0, [sp]
	adds	r0, r4, #0
	adds	r1, r7, #0
	ldr	r2, [pc, #0x64]
	adds	r3, r6, #0
	bl	func_080CAB14
.L0808E978:
	adds	r7, #1
	cmp	r7, r8
	blo	.L0808E91E
.L0808E97E:
	adds	r7, r5, #0
	adds	r7, #0xfc
	ldr	r0, [r7]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808E9C6
	ldr	r0, [r7]
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r5, #8]
	ldr	r2, [pc, #0x38]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #9
	strb	r1, [r0]
	bl	func_0800DB40
	lsls	r0, r0, #0x10
	lsrs	r6, r0, #0x10
	ldr	r4, [r5, #0x78]
	ldr	r5, [pc, #0x24]
	ldr	r0, [r7]
	bl	func_0800DC28
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB300
.L0808E9C6:
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x00001BD8
	.word	0x083ED9FC
	.size func_0808E90C, .-func_0808E90C

@ ------------------------------------------------------------
@ func_0808E9DC  @ ROM 0x08E9DC  (146 bytes, 60 ins)  [Stan: func_0808EE9C @ 0808EE9C]
@   refs: 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808E9DC
	.type func_0808E9DC, %function
func_0808E9DC:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	push	{r7}
	sub	sp, #0xc
	adds	r6, r0, #0
	mov	r8, r1
	movs	r7, #0
.L0808E9EA:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r0, [r0]
	mov	r2, r8
	lsls	r1, r2, #3
	adds	r1, r1, r7
	bl	func_0800B580
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808EA54
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r6, #8]
	ldr	r2, [pc, #0x2c]
	adds	r0, r0, r2
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #8
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r5, [r6, #0x7c]
	add	r0, sp, #4
	bl	func_0800DC28
	str	r0, [sp]
	adds	r0, r5, #0
	adds	r1, r7, #0
	ldr	r2, [pc, #0xc]
	adds	r3, r4, #0
	bl	func_080CBF38
	b	.L0808EA5C
	.word	0x00001BD8
	.word	0x083ED9FC
.L0808EA54:
	ldr	r0, [r6, #0x7c]
	adds	r1, r7, #0
	bl	func_080CC5FC
.L0808EA5C:
	adds	r7, #1
	cmp	r7, #7
	bls	.L0808E9EA
	add	sp, #0xc
	pop	{r3}
	mov	r8, r3
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size func_0808E9DC, .-func_0808E9DC

@ ------------------------------------------------------------
@ func_0808EA70  @ ROM 0x08EA70  (26 bytes, 11 ins)  [Stan: func_0808EF30 @ 0808EF30]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808EA70
	.type func_0808EA70, %function
func_0808EA70:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	bl	func_080CE390
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0808E9DC
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0808EA70, .-func_0808EA70

@ ------------------------------------------------------------
@ func_0808EA8C  @ ROM 0x08EA8C  (26 bytes, 11 ins)  [Stan: func_0808EF4C @ 0808EF4C]
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808EA8C
	.type func_0808EA8C, %function
func_0808EA8C:
	push	{r4, lr}
	adds	r4, r0, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	bl	func_080CE3D0
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0808E9DC
	pop	{r4}
	pop	{r0}
	bx	r0
	.size func_0808EA8C, .-func_0808EA8C

@ ------------------------------------------------------------
@ func_0808EAA8  @ ROM 0x08EAA8  (274 bytes, 122 ins)  [Stan: func_0808EF68 @ 0808EF68]
@   refs: 0x080FFAC0
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808EAA8
	.type func_0808EAA8, %function
func_0808EAA8:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sb
	mov	r6, r8
	push	{r6, r7}
	sub	sp, #4
	adds	r6, r0, #0
	adds	r7, r1, #0
	movs	r0, #0
	mov	sb, r0
	cmp	r7, #0
	bne	.L0808EAE6
	adds	r5, r6, #0
	adds	r5, #0xfc
	ldr	r0, [r5]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808EB88
	adds	r4, r6, #0
	adds	r4, #0x98
	ldr	r0, [r5]
	bl	func_0800DBF0
	mov	r1, sp
	strb	r0, [r1]
	adds	r0, r6, #0
	adds	r1, r4, #0
	mov	r2, sp
	movs	r3, #1
	b	.L0808EB82
.L0808EAE6:
	cmp	r7, #9
	beq	.L0808EB88
	cmp	r7, #8
	bgt	.L0808EB3E
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r1, r6
	mov	r8, r1
	ldr	r4, [r1]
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
	bne	.L0808EB88
	adds	r5, r6, #0
	adds	r5, #0x98
	mov	r0, r8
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
	adds	r2, #1
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r5, #0
	b	.L0808EB80
.L0808EB3E:
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r6, r1
	ldr	r4, [r0]
	adds	r0, r6, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r6, #0
	adds	r1, r7, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800B580
	adds	r5, r0, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	bne	.L0808EB88
	adds	r4, r6, #0
	adds	r4, #0x98
	adds	r0, r5, #0
	bl	func_0800DBF0
	mov	r2, sp
	adds	r2, #2
	strb	r0, [r2]
	adds	r0, r6, #0
	adds	r1, r4, #0
.L0808EB80:
	movs	r3, #0
.L0808EB82:
	bl	func_080CE86C
	mov	sb, r0
.L0808EB88:
	mov	r0, sb
	cmp	r0, #0
	beq	.L0808EB9E
	adds	r0, r6, #0
	adds	r0, #0x80
	mov	r1, sb
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	b	.L0808EBAC
.L0808EB9E:
	adds	r0, r6, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x18]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
.L0808EBAC:
	add	sp, #4
	pop	{r3, r4}
	mov	r8, r3
	mov	sb, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.word	0x080FFAC0
	.size func_0808EAA8, .-func_0808EAA8

@ ------------------------------------------------------------
@ func_0808EBC0  @ ROM 0x08EBC0  (1786 bytes, 744 ins)  [Stan: func_0808F080 @ 0808F080]
@   refs: 0x08118CF0, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808EBC0
	.type func_0808EBC0, %function
func_0808EBC0:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x44
	adds	r7, r0, #0
	mov	sb, r1
	str	r2, [sp, #0x34]
	movs	r0, #1
	str	r0, [sp, #0x38]
	cmp	r1, #0
	bne	.L0808EBDC
	b	.L0808F2A6
.L0808EBDC:
	cmp	r1, #8
	ble	.L0808EBE2
	b	.L0808EF0E
.L0808EBE2:
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	mov	sl, r4
	cmp	r0, #0
	beq	.L0808EC76
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	movs	r1, #0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L0808EC1C
	ldr	r0, [sp, #0xc]
	cmp	r0, #0
	bne	.L0808EC1E
.L0808EC1C:
	movs	r1, #1
.L0808EC1E:
	cmp	r1, #0
	beq	.L0808EC24
	b	.L0808F2A6
.L0808EC24:
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	add	r5, sp, #0x10
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_0800FE04
	mov	r2, sl
	ldr	r0, [r2]
	adds	r1, r5, #0
	b	.L0808F202
.L0808EC76:
	ldr	r0, [r7, #0x78]
	bl	func_080CAB0C
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r5, sp, #0x14
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	adds	r1, r5, #0
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r4, sp, #0x20
	mov	r3, sl
	ldr	r1, [r3]
	adds	r0, r4, #0
	movs	r2, #2
	bl	func_080D314C
	adds	r0, r4, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_080CD9D4
	lsls	r0, r0, #0x18
	mov	r8, r5
	cmp	r0, #0
	beq	.L0808ECE8
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x1c]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r4, #0x84
	lsls	r4, r4, #1
	adds	r0, r7, r4
	ldr	r1, [sp, #0x38]
	str	r1, [r0]
	movs	r2, #0
	str	r2, [sp, #0x38]
	b	.L0808F2A6
	.word	0x8CF00000
	.byte	0x11
	.byte	0x08
.L0808ECE8:
	movs	r1, #0
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	beq	.L0808ECF6
	ldr	r0, [sp, #0x1c]
	cmp	r0, #0
	bne	.L0808ECF8
.L0808ECF6:
	movs	r1, #1
.L0808ECF8:
	cmp	r1, #0
	beq	.L0808ECFE
	b	.L0808EEAC
.L0808ECFE:
	add	r6, sp, #0x24
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r3, r7, r3
	str	r3, [sp, #0x3c]
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	adds	r0, r6, #0
	movs	r2, #2
	bl	func_080D314C
	add	r5, sp, #0x20
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x2c
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r0, r6, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x2d
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808ED54
	movs	r1, #1
.L0808ED54:
	cmp	r1, #0
	beq	.L0808EE2A
	adds	r0, r5, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	adds	r0, r6, #0
	bl	func_0800DC28
	cmp	r5, r0
	blo	.L0808EDBE
	mov	r0, sl
	ldr	r4, [r0]
	adds	r0, r6, #0
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	ldr	r1, [sp, #0x3c]
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x28
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	mov	r2, sl
	ldr	r0, [r2]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	b	.L0808F2A6
.L0808EDBE:
	mov	r3, sl
	ldr	r0, [r3]
	adds	r1, r5, #0
	bl	func_0800DC3C
	ldr	r0, [sp, #0x3c]
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC6C
	ldr	r4, [r7, #0x78]
	mov	r1, sl
	ldr	r0, [r1]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	ldr	r2, [sp, #0x3c]
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	b	.L0808F2A6
.L0808EE2A:
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #0x18]
	ldr	r6, [sp, #0x1c]
	mov	r0, r8
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r3, [r7, #0x78]
	mov	r8, r3
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	mov	r4, sl
	ldr	r6, [r4]
	ldr	r0, [sp, #0x3c]
	ldr	r5, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r4, sp, #0x28
	adds	r0, r4, #0
	adds	r1, r5, #0
	bl	func_0800FE04
	adds	r0, r6, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r1, [sp, #0x3c]
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #0x20
	b	.L0808F202
.L0808EEAC:
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r2, [r7, #0x78]
	mov	r8, r2
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	movs	r3, #0x80
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	mov	r4, sl
	ldr	r1, [r4]
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r4]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	b	.L0808F202
.L0808EF0E:
	adds	r0, r7, #0
	mov	r1, sb
	ldr	r2, [sp, #0x34]
	bl	func_080CD994
	str	r0, [sp, #0x40]
	movs	r0, #0x82
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	sl, r0
	ldr	r0, [r0]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	movs	r1, #0xfc
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r0, [r1]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808EFD8
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808EF54
	b	.L0808F2A6
.L0808EF54:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r6, r0, #0
	mov	r2, r8
	ldr	r0, [r2]
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #8
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x44]
	adds	r0, r0, r4
	adds	r1, r6, #0
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x2e
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r5, [r7, #0x78]
	ldr	r6, [pc, #0x2c]
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r3, r0, #0
	adds	r0, r5, #0
	adds	r1, r6, #0
	adds	r2, r4, #0
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r0, [r0]
	ldr	r1, [sp, #0x34]
	cmp	r0, r1
	beq	.L0808EFCC
	b	.L0808F2A6
.L0808EFCC:
	b	.L0808F0C6
	.word	0x1BD80000
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808EFD8:
	mov	r2, r8
	ldr	r0, [r2]
	bl	func_0800DBF0
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_080CD9D4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F014
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x1c]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r4, [sp, #0x38]
	str	r4, [r0]
	movs	r0, #0
	str	r0, [sp, #0x38]
	b	.L0808F2A6
	.word	0x8CF00000
	.byte	0x11
	.byte	0x08
.L0808F014:
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F022
	b	.L0808F214
.L0808F022:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x2f
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x30
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808F050
	movs	r1, #1
.L0808F050:
	cmp	r1, #0
	beq	.L0808F14A
	mov	r2, r8
	ldr	r0, [r2]
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r4, r1, r0
	add	r0, sp, #4
	bl	func_0800DC28
	cmp	r4, r0
	blo	.L0808F0DC
	mov	r3, r8
	ldr	r4, [r3]
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	mov	r4, sl
	ldr	r0, [r4]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #8
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x78]
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808F0C6
	b	.L0808F2A6
.L0808F0C6:
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	b	.L0808F2A6
.L0808F0DC:
	mov	r2, r8
	ldr	r0, [r2]
	adds	r1, r4, #0
	bl	func_0800DC3C
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	adds	r1, r4, #0
	bl	func_0800DC6C
	ldr	r4, [r7, #0x78]
	mov	r1, r8
	ldr	r0, [r1]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808F122
	b	.L0808F2A6
.L0808F122:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L0808F2A6
.L0808F14A:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r4, r0, #0
	mov	r3, r8
	ldr	r0, [r3]
	bl	func_0800DBF0
	adds	r6, r0, #0
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0xac]
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x31
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r5, [r7, #0x78]
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r3, r0, #0
	adds	r0, r5, #0
	ldr	r1, [pc, #0x88]
	adds	r2, r4, #0
	bl	func_080CB300
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L0808F1E8
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x60]
	adds	r0, r0, r2
	adds	r1, r6, #0
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x32
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r3, r8
	ldr	r0, [r3]
	bl	func_0800DC28
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	ldr	r2, [pc, #0x2c]
	adds	r3, r4, #0
	bl	func_080CBF38
.L0808F1E8:
	mov	r4, sl
	ldr	r0, [r4]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	mov	r2, r8
	ldr	r1, [r2]
	movs	r2, #2
	bl	func_080D314C
	mov	r3, r8
	ldr	r0, [r3]
	add	r1, sp, #4
.L0808F202:
	movs	r2, #2
	bl	func_080D314C
	b	.L0808F2A6
	.word	0x1BD80000
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808F214:
	mov	r4, r8
	ldr	r0, [r4]
	bl	func_0800DBF0
	adds	r5, r0, #0
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L0808F27E
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x7c]
	adds	r0, r0, r1
	adds	r1, r5, #0
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x33
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r2, r8
	ldr	r0, [r2]
	bl	func_0800DC28
	ldr	r2, [pc, #0x4c]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r3, r4, #0
	bl	func_080CBF38
.L0808F27E:
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x40]
	bl	func_0800B580
	mov	r4, r8
	ldr	r1, [r4]
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r4]
	add	r4, sp, #8
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
.L0808F2A6:
	add	r1, sp, #0x38
	ldrb	r0, [r1]
	add	sp, #0x44
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001BD8
	.word	0x083ED9FC
	.size func_0808EBC0, .-func_0808EBC0

@ ------------------------------------------------------------
@ func_0808F2C4  @ ROM 0x08F2C4  (4416 bytes, 1816 ins)  [Stan: func_0808F784 @ 0808F784]
@   refs: 0x08118CF0, 0x083ED9FC
@ ------------------------------------------------------------
	.thumb
	.thumb_func
	.global func_0808F2C4
	.type func_0808F2C4, %function
func_0808F2C4:
	push	{r4, r5, r6, r7, lr}
	mov	r7, sl
	mov	r6, sb
	mov	r5, r8
	push	{r5, r6, r7}
	sub	sp, #0x74
	adds	r7, r0, #0
	str	r1, [sp, #0x48]
	mov	sb, r2
	movs	r0, #1
	str	r0, [sp, #0x4c]
	cmp	r2, #0
	bne	.L0808F2F0
	adds	r0, r7, #0
	adds	r0, #0x90
	ldr	r0, [r0]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	b	.L0808F304
.L0808F2F0:
	ldr	r1, [sp, #0x48]
	cmp	r1, #0
	beq	.L0808F2F8
	b	.L0808F578
.L0808F2F8:
	mov	r2, sb
	cmp	r2, #8
	bgt	.L0808F312
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
.L0808F304:
	bl	func_0808EBC0
	lsls	r0, r0, #0x18
	lsrs	r0, r0, #0x18
	str	r0, [sp, #0x4c]
	bl	.L080903F0
.L0808F312:
	ldr	r0, [r7, #0x78]
	bl	func_080CAB0C
	add	r1, sp, #4
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r3, sp, #0x10
	mov	r8, r3
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	mov	r1, r8
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r6, sp, #0x1c
	adds	r4, r7, #0
	adds	r4, #0xfc
	ldr	r1, [r4]
	adds	r0, r6, #0
	movs	r2, #2
	bl	func_080D314C
	adds	r0, r7, #0
	adds	r0, #0x94
	str	r0, [sp, #0x50]
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080CD994
	mov	sl, r0
	add	r5, sp, #0x20
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r0, r7, r1
	ldr	r0, [r0]
	mov	r1, sl
	bl	func_0800B580
	adds	r1, r0, #0
	adds	r0, r5, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r4]
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	mov	r8, r4
	cmp	r0, #0
	beq	.L0808F39E
	ldr	r2, [sp, #0x50]
	ldr	r0, [r2]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_0808EBC0
	bl	.L080903F0
.L0808F39E:
	add	r0, sp, #0x1c
	bl	func_0800DBF0
	adds	r1, r0, #0
	adds	r0, r7, #0
	bl	func_080CD9D4
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F3D8
	adds	r0, r7, #0
	adds	r0, #0x80
	ldr	r1, [pc, #0x1c]
	ldr	r1, [r1]
	movs	r2, #0
	movs	r3, #0
	bl	func_08050B54
	movs	r3, #0x84
	lsls	r3, r3, #1
	adds	r0, r7, r3
	ldr	r4, [sp, #0x4c]
	str	r4, [r0]
	movs	r0, #0
	str	r0, [sp, #0x4c]
	bl	.L080903F0
	.word	0x08118CF0
.L0808F3D8:
	movs	r1, #0
	ldr	r0, [sp, #0x14]
	cmp	r0, #0
	beq	.L0808F3E6
	ldr	r0, [sp, #0x18]
	cmp	r0, #0
	bne	.L0808F3E8
.L0808F3E6:
	movs	r1, #1
.L0808F3E8:
	cmp	r1, #0
	beq	.L0808F3EE
	b	.L0808F52E
.L0808F3EE:
	add	r0, sp, #0x1c
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x34
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r6, r5, #0
	adds	r0, r6, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x35
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808F41C
	movs	r1, #1
.L0808F41C:
	cmp	r1, #0
	beq	.L0808F4DC
	adds	r0, r6, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r4, r1, r0
	add	r0, sp, #0x1c
	bl	func_0800DC28
	cmp	r4, r0
	blo	.L0808F496
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r6, r7, r1
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	adds	r4, r0, #0
	add	r0, sp, #0x1c
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	mov	r2, r8
	ldr	r5, [r2]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	bl	.L080903F0
.L0808F496:
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r6, r7, r3
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	adds	r1, r4, #0
	bl	func_0800DC3C
	mov	r1, r8
	ldr	r0, [r1]
	adds	r1, r4, #0
	bl	func_0800DC6C
	ldr	r4, [r7, #0x78]
	mov	r2, r8
	ldr	r0, [r2]
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB1EC
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	.L08090316
.L0808F4DC:
	mov	r3, r8
	ldr	r0, [r3]
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	movs	r4, #0x82
	lsls	r4, r4, #1
	adds	r0, r7, r4
	ldr	r0, [r0]
	mov	r1, sl
	bl	func_0800B580
	add	r1, sp, #0x1c
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x78]
	ldr	r5, [sp, #0x14]
	ldr	r6, [sp, #0x18]
	add	r0, sp, #0x10
	bl	func_080CA524
	adds	r3, r0, #0
	adds	r0, r4, #0
	adds	r1, r5, #0
	adds	r2, r6, #0
	bl	func_080CB5E4
	ldr	r0, [r7, #0x7c]
	mov	r8, r0
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	b	.L0808FC22
.L0808F52E:
	mov	r1, r8
	ldr	r5, [r1]
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	movs	r2, #0x82
	lsls	r2, r2, #1
	adds	r0, r7, r2
	ldr	r0, [r0]
	mov	r1, sl
	bl	func_0800B580
	add	r1, sp, #0x1c
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r7, #0x78]
	bl	func_080CB8C4
	ldr	r3, [r7, #0x7c]
	mov	r8, r3
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #8]
	ldr	r6, [sp, #0xc]
	add	r0, sp, #4
	b	.L0808FC22
.L0808F578:
	ldr	r4, [sp, #0x48]
	cmp	r4, #8
	ble	.L0808F580
	b	.L0808FC36
.L0808F580:
	mov	r0, sb
	cmp	r0, #8
	ble	.L0808F588
	b	.L0808F8EE
.L0808F588:
	movs	r1, #0x80
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	r8, r1
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r5, sp, #8
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	adds	r0, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r3, sp
	adds	r3, #0xc
	str	r3, [sp, #0x54]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	ldr	r1, [sp, #0x54]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r4, sp, #0x28
	mov	sl, r4
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	mov	r1, sl
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F62A
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F62A
	bl	.L080903F0
.L0808F62A:
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F698
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r1, r8
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x18
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r2, [r7, #0x78]
	mov	r8, r2
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x2c]
	ldr	r6, [sp, #0x30]
	mov	r0, sl
	b	.L0808FA12
.L0808F698:
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F706
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x18
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r1, [r7, #0x78]
	mov	r8, r1
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x10]
	ldr	r6, [sp, #0x14]
	ldr	r0, [sp, #0x54]
	b	.L0808FA12
.L0808F706:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x36
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x37
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808F734
	movs	r1, #1
.L0808F734:
	cmp	r1, #0
	bne	.L0808F73A
	b	.L0808F872
.L0808F73A:
	adds	r0, r5, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	add	r0, sp, #4
	bl	func_0800DC28
	cmp	r5, r0
	bls	.L0808F7D2
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r5, r0, #0
	add	r4, sp, #0x18
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	b	.L0808FB28
.L0808F7D2:
	mov	r1, r8
	ldr	r4, [r1]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC3C
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC6C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	bl	.L080903F0
.L0808F872:
	mov	r1, r8
	ldr	r4, [r1]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r3, [r7, #0x78]
	mov	r8, r3
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x2c]
	ldr	r6, [sp, #0x30]
	mov	r0, sl
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	ldr	r4, [r7, #0x78]
	mov	r8, r4
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x10]
	ldr	r6, [sp, #0x14]
	ldr	r0, [sp, #0x54]
	b	.L0808FA12
.L0808F8EE:
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080CD994
	str	r0, [sp, #0x58]
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r5, sp, #8
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r1, r1, r7
	mov	sl, r1
	ldr	r0, [r1]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	adds	r1, r0, #0
	adds	r0, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r2, sp
	adds	r2, #0xc
	str	r2, [sp, #0x5c]
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CAAF8
	ldr	r1, [sp, #0x5c]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	mov	r3, sp
	adds	r3, #0x18
	str	r3, [sp, #0x60]
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CBF1C
	ldr	r1, [sp, #0x60]
	ldm	r0!, {r2, r3, r4}
	stm	r1!, {r2, r3, r4}
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F9A0
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808F9A0
	bl	.L080903F0
.L0808F9A0:
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808FA28
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	ldr	r2, [r7, #0x78]
	mov	r8, r2
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x1c]
	ldr	r6, [sp, #0x20]
	ldr	r0, [sp, #0x60]
.L0808FA12:
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	bl	.L080903F0
.L0808FA28:
	adds	r0, r5, #0
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808FA78
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r2, r0, #0
	add	r0, sp, #0x24
	adds	r1, r4, #0
	bl	func_0800FE04
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	ldr	r1, [r7, #0x7c]
	mov	r8, r1
	b	.L0808FC10
.L0808FA78:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x38
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	adds	r0, r5, #0
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x39
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808FAA4
	movs	r1, #1
.L0808FAA4:
	cmp	r1, #0
	bne	.L0808FAAA
	b	.L0808FBB4
.L0808FAAA:
	adds	r0, r5, #0
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	add	r0, sp, #4
	bl	func_0800DC28
	cmp	r5, r0
	bls	.L0808FB40
	mov	r2, sl
	ldr	r0, [r2]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r5, r0, #0
	add	r4, sp, #0x24
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
.L0808FB28:
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	bl	.L080903F0
.L0808FB40:
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC6C
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	adds	r1, r5, #0
	bl	func_0800DC3C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	mov	r1, sl
	ldr	r0, [r1]
	ldr	r1, [sp, #0x58]
	b	.L08090316
.L0808FBB4:
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r3, sl
	ldr	r0, [r3]
	ldr	r1, [sp, #0x58]
	bl	func_0800B580
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [r7, #0x78]
	mov	r8, r4
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x1c]
	ldr	r6, [sp, #0x20]
	ldr	r0, [sp, #0x60]
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CAE4C
	ldr	r0, [r7, #0x7c]
	mov	r8, r0
.L0808FC10:
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r5, [sp, #0x10]
	ldr	r6, [sp, #0x14]
	ldr	r0, [sp, #0x5c]
.L0808FC22:
	bl	func_080CA524
	str	r0, [sp]
	mov	r0, r8
	adds	r1, r4, #0
	adds	r2, r5, #0
	adds	r3, r6, #0
	bl	func_080CC250
	b	.L080903F0
.L0808FC36:
	adds	r1, r7, #0
	adds	r1, #0x90
	str	r1, [sp, #0x68]
	ldr	r0, [r1]
	bl	func_080CE864
	adds	r2, r0, #0
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	bl	func_080CD994
	str	r0, [sp, #0x64]
	mov	r2, sb
	cmp	r2, #8
	ble	.L0808FC56
	b	.L08090040
.L0808FC56:
	movs	r3, #0x82
	lsls	r3, r3, #1
	adds	r3, r7, r3
	str	r3, [sp, #0x6c]
	ldr	r0, [r3]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r4, sp, #8
	mov	sl, r4
	movs	r0, #0x80
	lsls	r0, r0, #1
	adds	r0, r0, r7
	mov	r8, r0
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r0, #0
	mov	r0, sl
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808FCB4
	mov	r0, sl
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808FCB4
	b	.L080903F0
.L0808FCB4:
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808FD64
	ldr	r1, [sp, #0x6c]
	ldr	r0, [r1]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	mov	r1, sl
	movs	r2, #2
	bl	func_080D314C
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r0, sl
	bl	func_0800DBF0
	adds	r5, r0, #0
	ldr	r4, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CB270
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r3, [sp, #0x68]
	ldr	r0, [r3]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808FD30
	b	.L080903F0
.L0808FD30:
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x2c]
	adds	r0, r0, r4
	adds	r1, r5, #0
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3a
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, sl
	b	.L08090134
	.word	0x00001BD8
.L0808FD64:
	mov	r0, sl
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0808FE0C
	ldr	r1, [sp, #0x6c]
	ldr	r0, [r1]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x4c]
	adds	r0, r0, r3
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3b
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	ldr	r2, [pc, #0x20]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r3, r4, #0
	bl	func_080CAB14
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	b	.L08090290
	.word	0x1BD80000
	.word	0xD9FC0000
	.byte	0x3E
	.byte	0x08
.L0808FE0C:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	add	r0, sp, #0x3c
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3d
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L0808FE38
	movs	r1, #1
.L0808FE38:
	cmp	r1, #0
	bne	.L0808FE3E
	b	.L0808FF62
.L0808FE3E:
	mov	r0, sl
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r5, r1, r0
	add	r0, sp, #4
	bl	func_0800DC28
	cmp	r5, r0
	bls	.L0808FED8
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	ldr	r3, [sp, #0x6c]
	ldr	r0, [r3]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	b	.L08090290
.L0808FED8:
	mov	r2, r8
	ldr	r4, [r2]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	adds	r1, r5, #0
	bl	func_0800DC3C
	ldr	r3, [sp, #0x6c]
	ldr	r0, [r3]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r1, r5, #0
	bl	func_0800DC6C
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	ldr	r4, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r6, #0
	adds	r1, r5, #0
	bl	func_080CB158
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808FF4E
	b	.L080903F0
.L0808FF4E:
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r2, [sp, #0x6c]
	ldr	r0, [r2]
	b	.L08090314
.L0808FF62:
	mov	r3, r8
	ldr	r4, [r3]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800FDF8
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r4, [sp, #0x6c]
	ldr	r0, [r4]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	mov	r1, sl
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r4, r0, #0
	mov	r0, sl
	bl	func_0800DBF0
	mov	r8, r0
	ldr	r0, [r7, #8]
	ldr	r1, [pc, #0x90]
	adds	r0, r0, r1
	adds	r1, r4, #0
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3e
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x78]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	ldr	r2, [pc, #0x64]
	mov	sb, r2
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r3, r4, #0
	bl	func_080CAB14
	adds	r0, r7, #0
	adds	r0, #0x94
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r3, [sp, #0x68]
	ldr	r0, [r3]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0808FFFC
	b	.L080903F0
.L0808FFFC:
	ldr	r0, [r7, #8]
	ldr	r4, [pc, #0x38]
	adds	r0, r0, r4
	mov	r1, r8
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x3f
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, sl
	bl	func_0800DC28
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r2, sb
	b	.L08090140
	.word	0x00001BD8
	.word	0x083ED9FC
.L08090040:
	adds	r0, r7, #0
	adds	r0, #0x94
	str	r0, [sp, #0x70]
	ldr	r0, [r0]
	adds	r0, #0xbc
	ldr	r2, [r0]
	adds	r0, r7, #0
	mov	r1, sb
	bl	func_080CD994
	mov	sl, r0
	movs	r1, #0x82
	lsls	r1, r1, #1
	adds	r6, r7, r1
	ldr	r0, [r6]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r1, r0, #0
	add	r0, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r2, sp, #8
	mov	r8, r2
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	adds	r1, r0, #0
	mov	r0, r8
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809009E
	mov	r0, r8
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L0809009E
	b	.L080903F0
.L0809009E:
	add	r0, sp, #4
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L08090150
	ldr	r0, [r6]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	mov	r1, r8
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	mov	r0, r8
	bl	func_0800DBF0
	adds	r5, r0, #0
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	ldr	r3, [sp, #0x70]
	ldr	r0, [r3]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	beq	.L08090108
	b	.L080903F0
.L08090108:
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x3c]
	adds	r0, r0, r2
	adds	r1, r5, #0
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #0x40
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
.L08090134:
	bl	func_0800DC28
	ldr	r2, [pc, #0x10]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
.L08090140:
	adds	r3, r4, #0
	bl	func_080CBF38
	b	.L080903F0
	.word	0x00001BD8
	.word	0x083ED9FC
.L08090150:
	mov	r0, r8
	bl	func_0800DC14
	lsls	r0, r0, #0x18
	cmp	r0, #0
	beq	.L080901E4
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	ldr	r0, [r7, #8]
	ldr	r3, [pc, #0x48]
	adds	r0, r0, r3
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x41
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	ldr	r2, [pc, #0x1c]
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	adds	r3, r4, #0
	bl	func_080CBF38
	ldr	r4, [sp, #0x70]
	ldr	r0, [r4]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	b	.L08090290
	.word	0x00001BD8
	.word	0x083ED9FC
.L080901E4:
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x42
	strb	r1, [r0]
	bl	func_0800DB10
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DBF0
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x43
	strb	r1, [r0]
	bl	func_0800DB10
	movs	r1, #0
	cmp	r4, r0
	bne	.L08090212
	movs	r1, #1
.L08090212:
	cmp	r1, #0
	bne	.L08090218
	b	.L0809032A
.L08090218:
	mov	r0, r8
	bl	func_0800DC28
	movs	r1, #0x63
	subs	r4, r1, r0
	add	r0, sp, #4
	bl	func_0800DC28
	cmp	r4, r0
	bls	.L080902B0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	adds	r4, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_0800DC3C
	ldr	r0, [r6]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r5, r0, #0
	add	r4, sp, #0xc
	adds	r0, r4, #0
	bl	func_0800DBA8
	adds	r0, r5, #0
	adds	r1, r4, #0
	movs	r2, #2
	bl	func_080D314C
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	ldr	r2, [sp, #0x70]
	ldr	r0, [r2]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r3, [sp, #0x68]
	ldr	r0, [r3]
.L08090290:
	bl	func_080CE864
	cmp	r4, r0
	beq	.L0809029A
	b	.L080903F0
.L0809029A:
	ldr	r4, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r1, r0, #0
	adds	r0, r4, #0
	bl	func_080CC5FC
	b	.L080903F0
.L080902B0:
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	adds	r1, r4, #0
	bl	func_0800DC3C
	ldr	r0, [r6]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	adds	r1, r4, #0
	bl	func_0800DC6C
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	ldr	r4, [sp, #0x70]
	ldr	r0, [r4]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L080903F0
	ldr	r5, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r4, r0, #0
	ldr	r0, [r6]
.L08090314:
	ldr	r1, [sp, #0x64]
.L08090316:
	bl	func_0800B580
	bl	func_0800DC28
	adds	r2, r0, #0
	adds	r0, r5, #0
	adds	r1, r4, #0
	bl	func_080CC558
	b	.L080903F0
.L0809032A:
	ldr	r0, [r6]
	ldr	r1, [sp, #0x64]
	bl	func_0800B580
	mov	r1, r8
	movs	r2, #2
	bl	func_080D314C
	ldr	r0, [r6]
	mov	r1, sl
	bl	func_0800B580
	add	r1, sp, #4
	movs	r2, #2
	bl	func_080D314C
	add	r0, sp, #4
	bl	func_0800DBF0
	adds	r4, r0, #0
	mov	r0, r8
	bl	func_0800DBF0
	mov	sl, r0
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0xa4]
	adds	r0, r0, r2
	adds	r1, r4, #0
	bl	func_0800E530
	adds	r1, r0, #0
	add	r0, sp, #0x44
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	mov	r1, sb
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	add	r0, sp, #4
	bl	func_0800DC28
	ldr	r3, [pc, #0x7c]
	mov	sb, r3
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r2, sb
	adds	r3, r4, #0
	bl	func_080CBF38
	ldr	r4, [sp, #0x70]
	ldr	r0, [r4]
	adds	r0, #0xbc
	ldr	r4, [r0]
	ldr	r1, [sp, #0x68]
	ldr	r0, [r1]
	bl	func_080CE864
	cmp	r4, r0
	bne	.L080903F0
	ldr	r0, [r7, #8]
	ldr	r2, [pc, #0x50]
	adds	r0, r0, r2
	mov	r1, sl
	bl	func_0800E530
	adds	r1, r0, #0
	mov	r0, sp
	adds	r0, #0x45
	strb	r1, [r0]
	bl	func_0800DB40
	adds	r4, r0, #0
	lsls	r4, r4, #0x10
	lsrs	r4, r4, #0x10
	ldr	r6, [r7, #0x7c]
	adds	r0, r7, #0
	ldr	r1, [sp, #0x48]
	movs	r2, #0
	bl	func_080CD994
	adds	r5, r0, #0
	mov	r0, r8
	bl	func_0800DC28
	str	r0, [sp]
	adds	r0, r6, #0
	adds	r1, r5, #0
	mov	r2, sb
	adds	r3, r4, #0
	bl	func_080CBF38
.L080903F0:
	add	r3, sp, #0x4c
	ldrb	r0, [r3]
	add	sp, #0x74
	pop	{r3, r4, r5}
	mov	r8, r3
	mov	sb, r4
	mov	sl, r5
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
	.word	0x00001BD8
	.word	0x083ED9FC
	.size func_0808F2C4, .-func_0808F2C4
