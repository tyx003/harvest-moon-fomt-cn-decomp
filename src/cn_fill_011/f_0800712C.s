    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    @ 0x0800712C..0x08007130（4 字节）—— 占位：从 ROM 原样搬运
    @ 美版对应: (CN 独有) ; push 序言
    @ 反编译完成后用同名 .c/.cc 替换

    .align 2, 0
    .thumb_func
    .globl func_0800712C
func_0800712C:
    .byte 0x5c, 0x45, 0x00, 0x00
