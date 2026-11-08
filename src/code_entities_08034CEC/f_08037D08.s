    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x08037D08..0x08037D10（8 字节）—— 占位：从 ROM 原样搬运
    @ 反编译完成后用同名 .cc 替换

    .align 2, 0
    .thumb_func
    .globl func_08037D08
func_08037D08:
    .byte 0x54, 0x30, 0x0a, 0x21, 0x01, 0x70, 0x70, 0x47
    .align 2, 0
