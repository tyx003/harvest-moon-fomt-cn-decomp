    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x080371C4..0x080371C8（4 字节）—— 占位：从 ROM 原样搬运
    @ 反编译完成后用同名 .cc 替换

    .align 2, 0
    .thumb_func
    .globl func_080371C4
func_080371C4:
    .byte 0x80, 0x8f, 0x70, 0x47
    .align 2, 0
