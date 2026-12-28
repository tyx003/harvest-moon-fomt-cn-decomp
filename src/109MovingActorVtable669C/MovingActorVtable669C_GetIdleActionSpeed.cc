#define MovingActorVtable669C_GetIdleActionSpeed func_08037690
#include "prelude.h"

// 0x08037690 (92 bytes: 22 code + 13-word jump table + 16 code)
// switch over a 0..12 state code.
EC u32 MovingActorVtable669C_GetIdleActionSpeed(void * self, u32 i)
{
    switch (i)
    {
    case 0:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
    case 12:
    default:
        return 0;
    case 1:
        return 0x8000;
    case 2:
    case 11:
        return 0x10000;
    }
}