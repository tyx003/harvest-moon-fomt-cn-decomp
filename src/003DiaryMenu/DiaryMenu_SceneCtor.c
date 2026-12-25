/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_ConstructTask func_080041F4
#define DiaryMenu_SceneCtor func_08004B70
//DiaryScene_Ctor
#include "prelude.h"
#undef EC
#define EC

EC void * __builtin_new(u32);
EC i32 DiaryMenu_ConstructTask(i32 *, i32, void *);

EC void * DiaryMenu_SceneCtor(void *arg0)
{
    i32 *sp0;
    i32 *temp_r0;

    *(i32 *)arg0 = 0x080E4EA8;
    temp_r0 = __builtin_new(4);
    *temp_r0 = 0x080E4E7C;
    sp0 = temp_r0;
    *(i32 *)((u8 *)arg0 + 4) = DiaryMenu_ConstructTask(__builtin_new(0x1A0), 0, (void *)&sp0);
    return arg0;
}
