// 0x08007080 —— 名牌场景工厂（cn_fill_011 第 47 函数），中文版
// 来源：美版 src/sub_0800708C.c（美版 0x0800708C，44B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 func_0800592C(void *, i32, i32);

EC void * func_08007080(void *arg0, i32 arg1, i32 arg2)
{
    *(i32 *)arg0 = 0x080E4F00;
    *(i32 *)((u8 *)arg0 + 4) = func_0800592C(__builtin_new(0x4580), arg1, arg2);
    return arg0;
}
