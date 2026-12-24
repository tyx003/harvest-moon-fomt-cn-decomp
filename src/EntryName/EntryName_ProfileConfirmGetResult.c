/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmGetResult func_08005910
// 0x08005910 —— 窗口标志读取（经指针，cn_fill_011 第 30 函数），中文版
// 来源：美版 src/sub_08005A50.c（美版 0x08005A50，28B 单函数；
// CN 拆为 16B+12B 两函数，此处为前者）
#include "prelude.h"
#undef EC
#define EC

EC u8 EntryName_ProfileConfirmGetResult(void *arg0)
{
    return *(u8 *)((u8 *)*(void **)((u8 *)arg0 + 4) + 0x1876);
}
