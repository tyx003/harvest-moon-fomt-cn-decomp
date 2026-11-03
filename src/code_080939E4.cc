#include "prelude.h"

// 0x080939E4  ldrb r0, [r0, #13] ; bx lr
// 0x080939E8  ldr  r0, [r0, #16] ; bx lr

struct Unk080939E4
{
    u8 pad_00[0x0D];
    u8 unk_0D;
    u8 pad_0E[2];
    u32 unk_10;
};

EC u32 func_08093F20(Unk080939E4 const * self)
{
    return self->unk_0D;
}

EC u32 func_08093F24(Unk080939E4 const * self)
{
    return self->unk_10;
}
