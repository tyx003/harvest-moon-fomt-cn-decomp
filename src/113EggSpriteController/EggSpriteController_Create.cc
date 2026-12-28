#define EggSpriteController_Create func_08037A84
#define EggSpriteController_Construct func_08037A9C
#include "prelude.h"

// 0x08037A84  24 bytes -- factory: new(0x54) + ctor EggSpriteController_Construct
EC void * __builtin_new(u32 size);

EC void * EggSpriteController_Construct(void * self, void * owner);

EC void * EggSpriteController_Create(void * owner)
{
    return EggSpriteController_Construct(__builtin_new(0x54), owner);
}
