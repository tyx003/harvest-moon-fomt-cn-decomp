/* HMcn semantic names: generated ABI aliases */
#define GameScene_GetLocationArray func_080100D0
// 0x080100D0 —— getter（0x14）：返回句柄池基址 + 0x524
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_0300040C[];

EC void * GameScene_GetLocationArray(void)
{
    return (u8 *)*(u32 *)gUnk_0300040C + 0x524;
}
