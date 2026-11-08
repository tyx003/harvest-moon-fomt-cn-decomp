@ ==================================================================
@ 07_iwram fill 0x77F610-0x77FE58 (0x848 bytes)
@ ==================================================================

	.section .cn_fill_083,"a",%progbits

	.global gIwramImage
	.thumb_func
gIwramImage:

	.incbin "rom/HMCN_original.gba", 0x77F610, 0x848

