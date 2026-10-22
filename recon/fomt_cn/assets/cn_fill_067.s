@ ==================================================================
@ 02_rodata fill 0x0E7A40-0x0E8A6C (0x102C bytes)
@ ==================================================================

	.section .cn_fill_067,"a",%progbits

	.global gUnk_080E7A40
	.thumb_func
gUnk_080E7A40:

	.incbin "HMCN.gba", 0xE7A40, 0x1C

	.global gUnk_080E862C
	.thumb_func
gUnk_080E862C:

	.incbin "HMCN.gba", 0xE7A5C, 0x1010

