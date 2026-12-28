#define MovingActorVtable6724_CreateSpriteController func_080372D0
#include "prelude.h"

// 0x080372D0 (44 bytes)
EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * MovingActorVtable6724_CreateSpriteController(void * self)
{
    return func_08032250(__builtin_new(140), self, 2, 9, 0, 7, 0, false);
}