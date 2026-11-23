    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x08004C60..0x08004C6C（12 字节）—— 占位：从 ROM 原样搬运
    @ 美版对应: sub_08004C5C ; ref 确认
    @ 反编译完成后用同名 .c/.cc 替换

    .align 2, 0
    .thumb_func
    .globl func_08004C60
func_08004C60:
    .byte 0x01, 0x49, 0x01, 0x60, 0x70, 0x47, 0x00, 0x00, 0xc8, 0x4e, 0x0e, 0x08
