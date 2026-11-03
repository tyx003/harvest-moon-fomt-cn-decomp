@ ==================================================================
@ 06_font fill 0x75B900-0x77F610 (0x23D10 bytes)
@ ==================================================================

	.section .cn_fill_082,"a",%progbits

	.global gFont_CN
	.thumb_func
gFont_CN:

	.incbin "rom/HMCN_original.gba", 0x75B900, 0x23D10

