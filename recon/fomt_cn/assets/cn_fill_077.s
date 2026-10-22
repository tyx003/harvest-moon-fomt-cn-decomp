@ ==================================================================
@ 09_boot fill 0x780000-0x792D20 (0x12D20 bytes)
@ ==================================================================

	.section .cn_fill_077,"a",%progbits

	.global gBootPatch
	.thumb_func
gBootPatch:

	.incbin "HMCN.gba", 0x780000, 0x12D20

