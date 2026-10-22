@ ==================================================================
@ 01_code fill 0x00059C-0x0005CC (0x30 bytes)
@ ==================================================================

	.section .cn_fill_005,"a",%progbits

	.incbin "HMCN.gba", 0x59C, 0x28

	.global set_new_handler__FPFv_v
	.thumb_func
set_new_handler__FPFv_v:

	.incbin "HMCN.gba", 0x5C4, 0x8

