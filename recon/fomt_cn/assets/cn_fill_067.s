@ ==================================================================
@ 02_rodata fill 0x0E7A40-0x0E8A6C (0x102C bytes)
@ ==================================================================

	.section .cn_fill_067,"a",%progbits

	.global gUnk_080E7A40
	.thumb_func
gUnk_080E7A40:

	.incbin "rom/HMCN_original.gba", 0xE7A40, 0x1C

	.global gUnk_080E862C
	.thumb_func
gUnk_080E862C:

	.incbin "rom/HMCN_original.gba", 0xE7A5C, 0x748

	.global gUnk_080E8D14
	.thumb_func
gUnk_080E8D14:

	.incbin "rom/HMCN_original.gba", 0xE81A4, 0x6F4

	.global gUnk_080E93F8
	.thumb_func
gUnk_080E93F8:

	.incbin "rom/HMCN_original.gba", 0xE8898, 0x1D4
