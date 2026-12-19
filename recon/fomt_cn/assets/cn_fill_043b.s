@ fill043b 未迁移函数与对齐填充（MATCH 源码通过 src/cn_fill_043b/ 编译）

	.section .cn_043b_08050CFC,"a",%progbits
	.incbin "rom/HMCN_original.gba", 0x50CFC, 0x4

	.section .cn_043b_08079B28,"a",%progbits
	.global func_08079B28
	.thumb_func
func_08079B28:
	.incbin "rom/HMCN_original.gba", 0x79B28, 0x32C

	.section .cn_043b_08093698,"a",%progbits
	.incbin "rom/HMCN_original.gba", 0x93698, 0x4

	.section .cn_043b_08093700,"a",%progbits
	.incbin "rom/HMCN_original.gba", 0x93700, 0x4

