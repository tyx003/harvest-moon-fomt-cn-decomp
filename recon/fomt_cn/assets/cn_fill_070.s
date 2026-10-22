@ ==================================================================
@ 02_rodata fill 0x0E8AB4-0x0F0000 (0x754C bytes)
@ ==================================================================

	.section .cn_fill_070,"a",%progbits

	.incbin "HMCN.gba", 0xE8AB4, 0x1438

	.global gToolInfo
	.thumb_func
gToolInfo:

	.incbin "HMCN.gba", 0xE9EEC, 0x34EC

	.global gFoodInfo
	.thumb_func
gFoodInfo:

	.incbin "HMCN.gba", 0xED3D8, 0x2360

	.global gArticleInfo
	.thumb_func
gArticleInfo:

	.incbin "HMCN.gba", 0xEF738, 0x474

	.global gProductInfo
	.thumb_func
gProductInfo:

	.incbin "HMCN.gba", 0xEFBAC, 0x454

