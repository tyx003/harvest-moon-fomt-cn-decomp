#define MovingActorVtable6658_LookupIdleAnimation func_080377CC
#include "prelude.h"

// 0x080377CC (16 bytes)
// u16 table lookup; the table sits at CN 0x080F0EA4.
extern u16 gUnk_080F1644[];

EC u32 MovingActorVtable6658_LookupIdleAnimation(void * self, u32 i)
{
    return gUnk_080F1644[i];
}