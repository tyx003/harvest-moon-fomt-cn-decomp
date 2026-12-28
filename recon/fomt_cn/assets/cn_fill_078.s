@ ==================================================================
@ 02_rodata fill 0x0EFD48-0x0F0000 (0x2B8 bytes)
@ ==================================================================

	.section .cn_fill_078,"a",%progbits

	.incbin "rom/HMCN_original.gba", 0xEFD48, 0xA

	.global gSeasonNames
	.thumb_func
gSeasonNames:

	.incbin "rom/HMCN_original.gba", 0xEFD52, 0xE

	.global gSeasonNameNone
	.thumb_func
gSeasonNameNone:

	.incbin "rom/HMCN_original.gba", 0xEFD60, 3
	.global gWeekdayNames
gWeekdayNames:
	.incbin "rom/HMCN_original.gba", 0xEFD63, 0x29D
