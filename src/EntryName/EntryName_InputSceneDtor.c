/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputSceneDtor func_080070AC
// 0x080070AC —— 名牌场景释放（cn_fill_011 第 48 函数），中文版
// 来源：美版 src/sub_080070B8.c（美版 0x080070B8，48B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void func_080007EC(void *, u32);

EC void EntryName_InputSceneDtor(void *arg0, i32 arg1)
{
    void *temp_r1;

    *(i32 *)arg0 = 0x080E4F00;
    temp_r1 = *(void **)((u8 *)arg0 + 4);
    if (temp_r1 != 0) {
        ((void (*)(void *, u32)) * (void **)(*(u32 *)((u8 *)temp_r1 + 4) + 8))(temp_r1, 3);
    }
    func_080007EC(arg0, arg1);
}
