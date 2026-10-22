@ ==================================================================
@ 03_gfx fill 0x0F0000-0x4E0CE0 (0x3F0CE0 bytes)
@ ==================================================================

	.section .cn_fill_071,"a",%progbits

	.global gGfx_080F0000
	.thumb_func
gGfx_080F0000:

	.incbin "HMCN.gba", 0xF0000, 0x13194

	.global gUnk_08103658
	.thumb_func
gUnk_08103658:

	.incbin "HMCN.gba", 0x103194, 0x8

	.global gUnk_08103660
	.thumb_func
gUnk_08103660:

	.incbin "HMCN.gba", 0x10319C, 0x20

	.global gUnk_08103680
	.thumb_func
gUnk_08103680:

	.incbin "HMCN.gba", 0x1031BC, 0x20

	.global gUnk_081036A0
	.thumb_func
gUnk_081036A0:

	.incbin "HMCN.gba", 0x1031DC, 0x37A80

	.global gScaleTable
	.thumb_func
gScaleTable:

	.incbin "HMCN.gba", 0x13AC5C, 0xB4

	.global gFreqTable
	.thumb_func
gFreqTable:

	.incbin "HMCN.gba", 0x13AD10, 0x30

	.global gPcmSamplesPerVBlankTable
	.thumb_func
gPcmSamplesPerVBlankTable:

	.incbin "HMCN.gba", 0x13AD40, 0x18

	.global gCgbScaleTable
	.thumb_func
gCgbScaleTable:

	.incbin "HMCN.gba", 0x13AD58, 0x84

	.global gCgbFreqTable
	.thumb_func
gCgbFreqTable:

	.incbin "HMCN.gba", 0x13ADDC, 0x18

	.global gNoiseTable
	.thumb_func
gNoiseTable:

	.incbin "HMCN.gba", 0x13ADF4, 0x3C

	.global gCgb3Vol
	.thumb_func
gCgb3Vol:

	.incbin "HMCN.gba", 0x13AE30, 0x44

	.global gXcmdTable
	.thumb_func
gXcmdTable:

	.incbin "HMCN.gba", 0x13AE74, 0xE84

	.global gMusicPlayerTable
	.thumb_func
gMusicPlayerTable:

	.incbin "HMCN.gba", 0x13BCF8, 0x3C

	.global gSongTable
	.thumb_func
gSongTable:

	.incbin "HMCN.gba", 0x13BD34, 0x3A4FAC

