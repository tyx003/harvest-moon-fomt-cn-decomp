/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_ConstructTask func_080041F4
#define DiaryMenu_SceneCtorWithOwner func_08004BAC
//DiaryScene_CtorWithOwner
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 DiaryMenu_ConstructTask(i32 *, i32, void *);

EC void * DiaryMenu_SceneCtorWithOwner(void *arg0, i32 arg1, void ***arg2)
{
    void **sp0;
    void **temp_r1;
    void **temp_r4;

    *(i32 *)arg0 = 0x080E4EA8;
    temp_r1 = *arg2;
    *arg2 = 0;
    sp0 = temp_r1;
    *(i32 *)((u8 *)arg0 + 4) = DiaryMenu_ConstructTask(__builtin_new(0x1A0), arg1, (void *)&sp0);
    temp_r4 = *arg2;
    if (temp_r4 != 0) {
        ((void (*)(void *, u32)) * (void **)(*(u32 *)temp_r4 + 8))(temp_r4, 3);
    }
    return arg0;
}
