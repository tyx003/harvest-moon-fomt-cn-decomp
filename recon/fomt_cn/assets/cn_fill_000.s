@ ==================================================================
@ 00_header fill 0x000000-0x0000C0 (0xC0 bytes)
@ ==================================================================

	.section .cn_fill_000,"a",%progbits

	.global gRomHeader
	.thumb_func
gRomHeader:

	.incbin "rom/HMCN_original.gba", 0x0, 0xC0

