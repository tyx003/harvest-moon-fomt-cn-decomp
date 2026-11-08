    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x08038F90..0x08038F94（4 字节）—— 占位：从 ROM 原样搬运
    @ 反编译完成后用同名 .cc 替换

    .align 2, 0
    .thumb_func
    .globl func_08038F90
func_08038F90:
    .byte 0x70, 0x47, 0x00, 0x00
    .align 2, 0
