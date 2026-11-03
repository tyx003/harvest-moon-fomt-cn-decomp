@ ==================================================================
@ hardware 对象 0x08007130..0x08007374 (0x244 bytes)
@ 由仓库内 .incbin 资产提供（不依赖任何外部仓库）
@ 符号名沿用原名（func_08007128 实际位于 0x08007130）
@ ==================================================================

	.text
	.align 2, 0

	.global func_08007128
	.thumb_func
func_08007128:
	.incbin "rom/HMCN_original.gba", 0x7130, 0x4C

	.global func_08007174
	.thumb_func
func_08007174:
	.incbin "rom/HMCN_original.gba", 0x717C, 0x10

	.global _._14Unk_hardware_H
	.thumb_func
_._14Unk_hardware_H:

	.global func_08007184
	.thumb_func
func_08007184:
	.incbin "rom/HMCN_original.gba", 0x718C, 0x38

	.global func_080071BC
	.thumb_func
func_080071BC:
	.incbin "rom/HMCN_original.gba", 0x71C4, 0x1B0
