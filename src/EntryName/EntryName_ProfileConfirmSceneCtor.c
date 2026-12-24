/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmConstruct func_08004F14
#define EntryName_ProfileConfirmSceneCtor func_08005860
// 0x08005860 —— 文本框工厂（cn_fill_011 第 27 函数），中文版
// 来源：美版 src/sub_080059A0.c（美版 0x080059A0，68B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 EntryName_ProfileConfirmConstruct(void *, i32, i32, i32, i32);

EC void * EntryName_ProfileConfirmSceneCtor(void *arg0, i32 arg1, i32 arg2, i32 arg3, i32 arg4)
{
    *(i32 *)arg0 = 0x080E4EE4;
    *(i32 *)((u8 *)arg0 + 4) = EntryName_ProfileConfirmConstruct(__builtin_new(0x1878), arg1, arg2, arg3, arg4);
    return arg0;
}
