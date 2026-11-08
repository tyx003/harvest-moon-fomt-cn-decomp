@ ==================================================================
@ 08_pad1 fill 0x77FE58-0x780000 (0x1A8 bytes)
@ ==================================================================

	.section .cn_fill_084,"a",%progbits

	.global gUnk_0877FE58
	.thumb_func
gUnk_0877FE58:

	.incbin "rom/HMCN_original.gba", 0x77FE58, 0x1A8

