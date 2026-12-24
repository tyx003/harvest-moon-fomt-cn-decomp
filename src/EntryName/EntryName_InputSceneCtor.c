/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputConstruct func_0800592C
#define EntryName_InputSceneCtor func_08007080
// 0x08007080 —— 名牌场景工厂（cn_fill_011 第 47 函数），中文版
// 来源：美版 src/sub_0800708C.c（美版 0x0800708C，44B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 EntryName_InputConstruct(void *, i32, i32);

EC void * EntryName_InputSceneCtor(void *arg0, i32 arg1, i32 arg2)
{
    *(i32 *)arg0 = 0x080E4F00;
    *(i32 *)((u8 *)arg0 + 4) = EntryName_InputConstruct(__builtin_new(0x4580), arg1, arg2);
    return arg0;
}
