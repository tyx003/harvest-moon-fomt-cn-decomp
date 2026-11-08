@ ==================================================================
@  padding
@ ==================================================================

	.section .cn_pad2,"a",%progbits

@ 0xFF padding 0x792D20-0x7B0000
	.global gUnk_08792D20
gUnk_08792D20:
	.incbin "rom/HMCN_original.gba", 0x792D20, 0x1D2E0

