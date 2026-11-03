@ ==================================================================
@ 01_code fill 0x000638-0x00063C (0x4 bytes)
@ ==================================================================

	.section .cn_fill_006,"a",%progbits

	.global __pure_virtual
	.thumb_func
__pure_virtual:

	.incbin "rom/HMCN_original.gba", 0x638, 0x4

