#include "prelude.h"

// 0x08037558 (16 bytes)
// u16 table lookup; the table sits at CN 0x080F0E04.
extern u16 gUnk_080F15A4[];

EC u32 func_08037558(void * self, u32 i)
{
    return gUnk_080F15A4[i];
}