@ ==================================================================
@  padding
@ ==================================================================

	.section .cn_pad1,"a",%progbits

@ padding 0x77FE58-0x780000
	.global gUnk_0877FE58
gUnk_0877FE58:
	.incbin "rom/HMCN_original.gba", 0x77FE58, 0x1A8

