/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputReset func_08006208
// 0x08006208 —— 登记状态复位（cn_fill_011 第 36 函数），中文版
// 来源：美版 src/sub_08006348.c（美版 0x08006348，72B 同长）
// CN ctx 偏移全部 -0xC0（0x4639->0x4579 等，由 ROM 字面池核对）
#include "prelude.h"
#undef EC
#define EC

EC void EntryName_InputReset(u8 *p)
{
    u8 *a = p + 0x4579;
    u32 z = 0;
    *a = z;
    p[0x4578] = z;
    p[0x4576] = z;
    p[0x4577] = z;
    p[0x4545] = z;
    p[0x4544] = z;
    *(i32 *)(p + 0x4540) = z;
    p[0x4550] = z;
    *(i32 *)(p + 0x457C) = z;
}
