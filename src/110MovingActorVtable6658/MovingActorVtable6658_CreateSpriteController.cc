#define MovingActorVtable6658_CreateSpriteController func_0803776C
#include "prelude.h"

// 0x0803776C (44 bytes) -- byte-identical to func_08037620 except the bl target.
EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * MovingActorVtable6658_CreateSpriteController(void * self)
{
    return func_08032250(__builtin_new(140), self, 2, 27, 0, 8, 0, false);
}