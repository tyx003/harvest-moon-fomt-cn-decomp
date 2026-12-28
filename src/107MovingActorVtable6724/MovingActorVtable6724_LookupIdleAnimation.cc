#define MovingActorVtable6724_LookupIdleAnimation func_080373AC
#include "prelude.h"

// 0x080373AC (16 bytes)
// u16 table lookup; the table sits at CN 0x080F0DC0.
extern u16 gUnk_080F1560[];

EC u32 MovingActorVtable6724_LookupIdleAnimation(void * self, u32 i)
{
    return gUnk_080F1560[i];
}