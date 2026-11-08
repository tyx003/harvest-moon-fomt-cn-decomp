@ ==================================================================
@ 0A_pad2 fill 0x792D20-0x7B0000 (0x1D2E0 bytes)
@ ==================================================================

	.section .cn_fill_086,"a",%progbits

	.global gUnk_08792D20
	.thumb_func
gUnk_08792D20:

	.incbin "rom/HMCN_original.gba", 0x792D20, 0x1D2E0

