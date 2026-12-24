/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_SceneDtor func_08004BF4
//DiaryScene_Dtor
#include "prelude.h"
#undef EC
#define EC

EC void func_080007EC(void *, u32);

EC void DiaryMenu_SceneDtor(void *arg0, i32 arg1)
{
    void *temp_r1;

    *(i32 *)arg0 = 0x080E4EA8;
    temp_r1 = *(void **)((u8 *)arg0 + 4);
    if (temp_r1 != 0) {
        ((void (*)(void *, u32)) * (void **)(*(u32 *)((u8 *)temp_r1 + 4) + 8))(temp_r1, 3);
    }
    func_080007EC(arg0, arg1);
}
