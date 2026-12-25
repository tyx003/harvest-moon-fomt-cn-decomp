/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputDtor func_08005A0C
#define SceneContext_Destroy func_080086C4
// 0x08005A0C —— 窗口节点释放 C（cn_fill_011 第 32 函数），中文版
// 来源：美版 src/sub_08005B4C.c（美版 0x08005B4C，48B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void SceneContext_Destroy(void *, i32);
EC void func_08050A98(i32, i32);

EC void EntryName_InputDtor(void *arg0, i32 arg1)
{
    i32 temp_r0;

    *(i32 *)((u8 *)arg0 + 4) = 0x080E4EF4;
    temp_r0 = *(i32 *)((u8 *)arg0 + 0x4538);
    if (temp_r0 != 0) {
        func_08050A98(temp_r0, 3);
    }
    SceneContext_Destroy(arg0, arg1);
}
