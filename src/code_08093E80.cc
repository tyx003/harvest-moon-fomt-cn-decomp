#include "prelude.h"

// 0x08093E80  ldrb r0, [r0, #13] ; bx lr
// 0x08093E84  ldr  r0, [r0, #16] ; bx lr
//
// Same two bodies as 0x080939E4 -- a different class with an identical layout.

struct Unk08093E80
{
    u8 pad_00[0x0D];
    u8 unk_0D;
    u8 pad_0E[2];
    u32 unk_10;
};

EC u32 func_08093E80(Unk08093E80 const * self)
{
    return self->unk_0D;
}

EC u32 func_08093E84(Unk08093E80 const * self)
{
    return self->unk_10;
}
