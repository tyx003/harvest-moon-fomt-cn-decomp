/* HMcn semantic names: generated ABI aliases */
#define GameScene_GetScriptEngine func_0801012C
// 0x0801012C —— getter（0xC）：返回句柄池基址 + 8
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_0300040C[];

EC void * GameScene_GetScriptEngine(void)
{
    return (u8 *)*(u32 *)gUnk_0300040C + 8;
}
