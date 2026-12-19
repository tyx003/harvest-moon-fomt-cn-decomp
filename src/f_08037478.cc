#include "prelude.h"

// 0x08037478 (48 bytes: 46 + 2 alignment)
EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * func_08037478(void * self)
{
    return func_08032250(__builtin_new(140), self, 4, 12, 2, 12, 0, false);
}