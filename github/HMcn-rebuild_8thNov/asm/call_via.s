@ libgcc 的 _call_via_rN 桩（从 CN ROM 0x080D30C4 逐字节还原）
	.section .text
	.align 2, 0
	.globl	_call_via_r0
	.thumb_func
_call_via_r0:
	bx	r0
	nop
	.globl	_call_via_r1
	.thumb_func
_call_via_r1:
	bx	r1
	nop
	.globl	_call_via_r2
	.thumb_func
_call_via_r2:
	bx	r2
	nop
	.globl	_call_via_r3
	.thumb_func
_call_via_r3:
	bx	r3
	nop
	.globl	_call_via_r4
	.thumb_func
_call_via_r4:
	bx	r4
	nop
	.globl	_call_via_r5
	.thumb_func
_call_via_r5:
	bx	r5
	nop
	.globl	_call_via_r6
	.thumb_func
_call_via_r6:
	bx	r6
	nop
	.globl	_call_via_r7
	.thumb_func
_call_via_r7:
	bx	r7
	nop
	.globl	_call_via_r8
	.thumb_func
_call_via_r8:
	bx	r8
	nop
	.globl	_call_via_r9
	.thumb_func
_call_via_r9:
	bx	r9
	nop
	.globl	_call_via_sl
	.thumb_func
_call_via_sl:
	bx	sl
	nop
	.globl	_call_via_fp
	.thumb_func
_call_via_fp:
	bx	fp
	nop
	.globl	_call_via_ip
	.thumb_func
_call_via_ip:
	bx	ip
	nop
	.globl	_call_via_sp
	.thumb_func
_call_via_sp:
	bx	sp
	nop
	.globl	_call_via_lr
	.thumb_func
_call_via_lr:
	bx	lr
	nop
