    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x08038100..0x08038108（8 字节）—— 占位：从 ROM 原样搬运
    @ 反编译完成后用同名 .cc 替换

    .align 2, 0
    .thumb_func
    .globl func_08038100
func_08038100:
    .byte 0x1e, 0x21, 0x40, 0x5e, 0x70, 0x47, 0x00, 0x00
    .align 2, 0
