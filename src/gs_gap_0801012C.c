// 0x0801012C —— getter（0xC）：返回句柄池基址 + 8
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_0300040C[];

EC void * func_0801012C(void)
{
    return (u8 *)*(u32 *)gUnk_0300040C + 8;
}
