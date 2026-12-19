#include "prelude.h"

// 0x08037A84  24 bytes -- factory: new(0x54) + ctor func_08037A9C
EC void * __builtin_new(u32 size);

EC void * func_08037A9C(void * self, void * owner);

EC void * func_08037A84(void * owner)
{
    return func_08037A9C(__builtin_new(0x54), owner);
}
