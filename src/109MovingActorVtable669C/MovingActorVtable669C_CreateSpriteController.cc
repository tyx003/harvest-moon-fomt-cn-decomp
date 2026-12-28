#define MovingActorVtable669C_CreateSpriteController func_08037620
#include "prelude.h"

// 0x08037620 (44 bytes)
EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * MovingActorVtable669C_CreateSpriteController(void * self)
{
    return func_08032250(__builtin_new(140), self, 2, 27, 0, 8, 0, false);
}