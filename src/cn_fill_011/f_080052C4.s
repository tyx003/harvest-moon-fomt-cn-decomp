    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x080052C4..0x080052D0（12 字节）—— 占位：从 ROM 原样搬运
    @ 美版对应: sub_08005268 ; ref 确认
    @ 反编译完成后用同名 .c/.cc 替换

    .align 2, 0
    .thumb_func
    .globl func_080052C4
func_080052C4:
    .byte 0x00, 0xb5, 0x03, 0xf0, 0x31, 0xfa, 0x01, 0xbc, 0x00, 0x47, 0x00, 0x00
