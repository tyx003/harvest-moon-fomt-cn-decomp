// 0x08004BF4 —— 场景节点释放（cn_fill_011 第 15 函数），中文版
// 来源：美版 src/sub_08004BF0.c（美版 0x08004BF0，48B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void func_080007EC(void *, u32);

EC void func_08004BF4(void *arg0, i32 arg1)
{
    void *temp_r1;

    *(i32 *)arg0 = 0x080E4EA8;
    temp_r1 = *(void **)((u8 *)arg0 + 4);
    if (temp_r1 != 0) {
        ((void (*)(void *, u32)) * (void **)(*(u32 *)((u8 *)temp_r1 + 4) + 8))(temp_r1, 3);
    }
    func_080007EC(arg0, arg1);
}
