/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmSceneDtor func_080058A4
// 0x080058A4 —— 窗口节点释放 B（cn_fill_011 第 28 函数），中文版
// 来源：美版 src/sub_080059E4.c（美版 0x080059E4，48B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void func_080007EC(void *, u32);

EC void EntryName_ProfileConfirmSceneDtor(void *arg0, i32 arg1)
{
    void *temp_r1;

    *(i32 *)arg0 = 0x080E4EE4;
    temp_r1 = *(void **)((u8 *)arg0 + 4);
    if (temp_r1 != 0) {
        ((void (*)(void *, u32)) * (void **)(*(u32 *)((u8 *)temp_r1 + 4) + 8))(temp_r1, 3);
    }
    func_080007EC(arg0, arg1);
}
