#define MovingActorVtable669C_LookupIdleAnimation func_08037680
#include "prelude.h"

// 0x08037680 (16 bytes)
// u16 table lookup; the table sits at CN 0x080F0E7C.
extern u16 gUnk_080F161C[];

EC u32 MovingActorVtable669C_LookupIdleAnimation(void * self, u32 i)
{
    return gUnk_080F161C[i];
}