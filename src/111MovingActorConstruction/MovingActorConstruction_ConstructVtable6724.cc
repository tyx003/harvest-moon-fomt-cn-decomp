#define MovingActorConstruction_ConstructVtable6724 func_080379FC
#include "prelude.h"

// 0x080379FC (92 bytes)
//
// Factory twin of 0x080377F0 (same 72-byte entity, same tag 0x71C / vtable
// 0x080E6724 / same default box).
//
// Byte-exact notes:
//   * the +0x44 sub-kind is a 2-bit bitfield write (agbcc emits the
//     `movs r0,#3 / ands / ldrb / movs r0,#4 / negs / ands / orrs / strb`
//     insert sequence only for a bitfield store).
//   * the default box is `Box(352, 216)` widened afterwards; the extra `x`
//     local keeps 352 live so the `x2` store reuses it (`adds r1, #56`)
//     instead of materialising 408 from scratch.

EC void * func_08036D9C(void * self, void * game_object, void * actor, u32 arg,
                        u32 unk_3C);
EC void func_08036FD8(void * self, void * loc);

struct UnkFlag_080379FC
{
    /* +0 */ u32 unk_00 : 2;
    /* +0 */ u32 unk_02 : 6;
};

struct Box_080379FC
{
    /* +0 */ i16 x1, y1, x2, y2;

    Box_080379FC() {}
    Box_080379FC(u32 x, u32 y) : x1(x), y1(y), x2(x), y2(y) {}
};

EC void * MovingActorConstruction_ConstructVtable6724(void * self, void * a1, void * a2,
                                                  u32 a3)
{
    func_08036D9C(self, a1, a2, 0x71C, 0);
    *(void **)((char *)self + 0x14) = (void *)0x080E6724;

    ((UnkFlag_080379FC *)((char *)self + 0x44))->unk_00 = a3;

    Box_080379FC box(352, 216);
    u32 x = 352;

    box.x2 = x + 56;
    box.y2 = 232;

    func_08036FD8(self, &box);

    return self;
}
