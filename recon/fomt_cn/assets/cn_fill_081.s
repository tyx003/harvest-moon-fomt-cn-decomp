@ ==================================================================
@ 05_unk fill 0x7515A8-0x75B900 (0xA358 bytes)
@ ==================================================================

	.section .cn_fill_081,"a",%progbits

	.global gUnk_087515A8
	.thumb_func
gUnk_087515A8:

	.incbin "rom/HMCN_original.gba", 0x7515A8, 0x16D4
	.section .cn_after_half_index,"a",%progbits
	.incbin "rom/HMCN_original.gba", 0x752E7C, 0x8A84

