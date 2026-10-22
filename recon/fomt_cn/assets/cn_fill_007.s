@ ==================================================================
@ 01_code fill 0x0005D0-0x00063C (0x6C bytes)
@ ==================================================================

	.section .cn_fill_007,"a",%progbits

	.incbin "HMCN.gba", 0x5D0, 0x4

	.global __builtin_new
	.thumb_func
__builtin_new:

	.incbin "HMCN.gba", 0x5D4, 0x1C

	.global __nw__FUlRC9nothrow_t
	.thumb_func
__nw__FUlRC9nothrow_t:

	.incbin "HMCN.gba", 0x5F0, 0xC

	.global __vn__FUlRC9nothrow_t
	.thumb_func
__vn__FUlRC9nothrow_t:

	.incbin "HMCN.gba", 0x5FC, 0xC

	.global __builtin_delete
	.thumb_func
__builtin_delete:

	.incbin "HMCN.gba", 0x608, 0xC

	.global __builtin_vec_delete
	.thumb_func
__builtin_vec_delete:

	.incbin "HMCN.gba", 0x614, 0xC

	.global __dl__FPvRC9nothrow_t
	.thumb_func
__dl__FPvRC9nothrow_t:

	.incbin "HMCN.gba", 0x620, 0xC

	.global __vd__FPvRC9nothrow_t
	.thumb_func
__vd__FPvRC9nothrow_t:

	.incbin "HMCN.gba", 0x62C, 0x10

