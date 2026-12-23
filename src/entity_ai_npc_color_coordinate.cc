#include "prelude.h"

// CN 0x08039ED8 (60 bytes): take the {x, y} table entry for a colour index,
// write it to arg, and return the index.
//
// ROM epilogue is `pop {r1}; bx r1` (has a return value) -- the return value is
// the sign-extended index, which is why `(i8)v` lands in r0 rather than in an
// address-computation register.
//
// Keep the original halfword indexing: agbcp emits a different address
// calculation for pair.y. The data itself is defined in cn_animation.c.
extern u16 gUnk_080F0F22[];

struct UnkArg_08039ED8
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u16 unk_04;
    /* +06 */ u16 unk_06;
};

EC u32 func_080AB1C0(u32 n);

EC i8 func_08039ED8(void * self, UnkArg_08039ED8 * arg, i8 index)
{
    u8 v = (u8)index;

    if (index < 0)
        v = func_080AB1C0(3);

    i8 c = (i8)v;

    arg->unk_04 = gUnk_080F0F22[c * 2];
    arg->unk_06 = gUnk_080F0F22[c * 2 + 1];

    return c;
}
