// 0x08004B70 —— 场景节点工厂 A（cn_fill_011 第 13 函数），中文版
// 来源：美版 src/sub_08004B6C.c（美版 0x08004B6C，60B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 func_080041F4(i32 *, i32, void *);

EC void * func_08004B70(void *arg0)
{
    i32 *sp0;
    i32 *temp_r0;

    *(i32 *)arg0 = 0x080E4EA8;
    temp_r0 = __builtin_new(4);
    *temp_r0 = 0x080E4E7C;
    sp0 = temp_r0;
    *(i32 *)((u8 *)arg0 + 4) = func_080041F4(__builtin_new(0x1A0), 0, (void *)&sp0);
    return arg0;
}
