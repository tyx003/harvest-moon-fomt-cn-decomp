@ ==================================================================
@ 0C_pad3 fill 0x7BB100-0x800000 (0x44F00 bytes)
@ ==================================================================

	.section .cn_fill_088,"a",%progbits

	.global gUnk_087BB100
	.thumb_func
gUnk_087BB100:

	.incbin "rom/HMCN_original.gba", 0x7BB100, 0x44F00

