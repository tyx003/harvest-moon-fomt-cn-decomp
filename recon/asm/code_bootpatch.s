@ ============================================================
@  CN patch boot splash loader (Mode 3)
@  ROM offset : 0x087800BC (file 0x7800BC)
@  sets DISPCNT=0x0403, copies 0x12C00 bytes
@    from 0x08780120 to VRAM 0x06000000,
@  then waits for key and branches to 0x080000C0
@ ============================================================

	.syntax unified
	.arm
	.section .text

func_087800BC:
	.global func_087800BC
	.type func_087800BC, %function
	ldr	r1, [pc, #0x44]
	ldr	r0, [pc, #0x44]
	strt	r0, [r1], #0
	ldr	r0, [pc, #0x40]
	ldr	r1, [pc, #0x40]
	ldr	r3, [pc, #0x40]
	ldrt	r2, [r1], #4
	strt	r2, [r0], #4
	subs	r3, r3, #1
	bne	loc_087800D4
	ldr	r8, [pc, #0x30]
	ldrt	r6, [r8], #0
	ands	r7, r6, #1
	beq	func_080000C0
	ands	r7, r6, #2
	beq	func_080000C0
	ands	r7, r6, #8
	beq	func_080000C0
	b	loc_087800E4
	.size func_087800BC, .-func_087800BC
