@ ==================================================================
@ 02_rodata fill 0x0EFD48-0x0F0000 (0x2B8 bytes)
@ ==================================================================

	.section .cn_fill_078,"a",%progbits

	.incbin "rom/HMCN_original.gba", 0xEFD48, 0xA

	.global gUnk_080F04EE
	.thumb_func
gUnk_080F04EE:

	.incbin "rom/HMCN_original.gba", 0xEFD52, 0xE

	.global gUnk_080F050C
	.thumb_func
gUnk_080F050C:

	.incbin "rom/HMCN_original.gba", 0xEFD60, 0x2A0

