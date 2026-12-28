#define AirborneRecordEntity_CreateSpriteController func_080380C8
#include "prelude.h"

// 0x080380C8  24 bytes -- factory: new(0x48) + ctor func_080382D0
EC void * __builtin_new(u32 size);

EC void * func_080382D0(void * self, void * owner);

EC void * AirborneRecordEntity_CreateSpriteController(void * owner)
{
    return func_080382D0(__builtin_new(0x48), owner);
}
