@ reconstruction of code_lib_syscall.s
@ functions: 1   rom range: 0x0D2F14 - 0x0D2F24
@ labels follow the Stan (US) naming; "ours" is this ROM address

@ ============================================================
@ SoftReset   stan 0x080D375C   ours 0x080D2F14 (rom 0x0D2F14)
@ ============================================================
	.thumb
	.thumb_func
	.global SoftReset
	.type SoftReset, %function
SoftReset:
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
	.size SoftReset, .-SoftReset
