/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmReset func_080052D0
// 0x080052D0 —— 状态复位（cn_fill_011 第 24 函数），中文版
// 来源：美版 src/sub_08005274.c（美版 0x08005274，24B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void EntryName_ProfileConfirmReset(void *arg0)
{
    *(i8 *)((u8 *)arg0 + 0x1875) = 0;
    *(i8 *)((u8 *)arg0 + 0x1874) = 0;
}
