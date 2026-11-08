    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x08037E9C..0x08037EA4（8 字节）—— 占位：从 ROM 原样搬运
    @ 反编译完成后用同名 .cc 替换

    .align 2, 0
    .thumb_func
    .globl func_08037E9C
func_08037E9C:
    .byte 0x25, 0x30, 0x00, 0x78, 0x70, 0x47, 0x00, 0x00
    .align 2, 0
