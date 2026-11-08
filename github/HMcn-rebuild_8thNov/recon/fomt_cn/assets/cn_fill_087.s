@ ==================================================================
@ 0B_unknown fill 0x7B0000-0x7BB100 (0xB100 bytes)
@ ==================================================================

	.section .cn_fill_087,"a",%progbits

	.global gUnk_087B0000
	.thumb_func
gUnk_087B0000:

	.incbin "rom/HMCN_original.gba", 0x7B0000, 0xB100

