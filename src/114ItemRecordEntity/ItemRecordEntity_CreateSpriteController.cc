#define ItemRecordEntity_CreateSpriteController func_08037C30
#include "prelude.h"

// 0x08037C30  24 bytes -- factory: new(0x58) + ctor func_08037C84
EC void * __builtin_new(u32 size);

EC void * func_08037C84(void * self, void * owner);

EC void * ItemRecordEntity_CreateSpriteController(void * owner)
{
    return func_08037C84(__builtin_new(0x58), owner);
}
