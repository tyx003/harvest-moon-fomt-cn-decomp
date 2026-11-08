    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x080390A0..0x080390A4（4 字节）—— 占位：从 ROM 原样搬运
    @ 反编译完成后用同名 .cc 替换

    .align 2, 0
    .thumb_func
    .globl func_080390A0
func_080390A0:
    .byte 0x01, 0x20, 0x70, 0x47
    .align 2, 0
