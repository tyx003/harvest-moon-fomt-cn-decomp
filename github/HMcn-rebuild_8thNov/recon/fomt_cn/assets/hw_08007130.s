@ ==================================================================
@ hardware 对象 0x08007130..0x08007374 (0x244 bytes)
@ 由仓库内 .incbin 资产提供（不依赖任何外部仓库）
@ 符号名沿用原名（func_08007130 实际位于 0x08007130）
@ ==================================================================

	.text
	.align 2, 0

	.global func_08007130
	.thumb_func
func_08007130:
	.incbin "rom/HMCN_original.gba", 0x7130, 0x4C

	.global func_0800717C
	.thumb_func
func_0800717C:
	.incbin "rom/HMCN_original.gba", 0x717C, 0x10

	.global _._14Unk_hardware_H
	.thumb_func
_._14Unk_hardware_H:

	.global func_0800718C
	.thumb_func
func_0800718C:
	.incbin "rom/HMCN_original.gba", 0x718C, 0x38

	.global func_080071C4
	.thumb_func
func_080071C4:
	.incbin "rom/HMCN_original.gba", 0x71C4, 0x1B0
