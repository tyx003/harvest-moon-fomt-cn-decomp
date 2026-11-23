// 0x08004BAC —— 场景节点工厂 B（cn_fill_011 第 14 函数），中文版
// 来源：美版 src/sub_08004BA8.c（美版 0x08004BA8，72B 同长）
// 尾部 sub_080D3960(t,3,vt[2]) 在 CN 形为虚表槽间接调用（_call_via_r2）
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 func_080041F4(i32 *, i32, void *);

EC void * func_08004BAC(void *arg0, i32 arg1, void ***arg2)
{
    void **sp0;
    void **temp_r1;
    void **temp_r4;

    *(i32 *)arg0 = 0x080E4EA8;
    temp_r1 = *arg2;
    *arg2 = 0;
    sp0 = temp_r1;
    *(i32 *)((u8 *)arg0 + 4) = func_080041F4(__builtin_new(0x1A0), arg1, (void *)&sp0);
    temp_r4 = *arg2;
    if (temp_r4 != 0) {
        ((void (*)(void *, u32)) * (void **)(*(u32 *)temp_r4 + 8))(temp_r4, 3);
    }
    return arg0;
}
