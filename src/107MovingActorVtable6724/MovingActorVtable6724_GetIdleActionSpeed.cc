#define MovingActorVtable6724_GetIdleActionSpeed func_080373BC
#include "prelude.h"

// 0x080373BC (20 bytes: 18 code + 2 alignment)
EC u32 MovingActorVtable6724_GetIdleActionSpeed(void * self, u32 dir)
{
    if (dir == 1)
        return 0x8000;
    return 0;
}