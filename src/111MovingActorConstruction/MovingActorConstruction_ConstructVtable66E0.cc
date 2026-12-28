#define MovingActorConstruction_ConstructVtable66E0 func_0803799C
#include "prelude.h"

// 0x0803799C (96 bytes)
//
// Factory with the +0x44 sub-kind bitfield and a 4 x i16 box that is widened
// after a Box(920, 288) construction.

EC void * func_08036D9C(void * self, void * game_object, void * actor, u32 arg,
                        u32 unk_3C);
EC void func_08036FD8(void * self, void * loc);

struct UnkFlag_0803799C
{
    /* +0 */ u32 unk_00 : 2;
    /* +0 */ u32 unk_02 : 6;
};

struct Box_0803799C
{
    /* +0 */ i16 x1, y1, x2, y2;

    Box_0803799C() {}
    Box_0803799C(u32 x, u32 y) : x1(x), y1(y), x2(x), y2(y) {}
};

EC void * MovingActorConstruction_ConstructVtable66E0(void * self, void * a1, void * a2,
                                                  u32 a3)
{
    func_08036D9C(self, a1, a2, 0x2AC, 11);
    *(void **)((char *)self + 0x14) = (void *)0x080E66E0;

    ((UnkFlag_0803799C *)((char *)self + 0x44))->unk_00 = a3;

    Box_0803799C box(920, 288);
    u32 x = 920;
    u32 y = 288;

    box.x2 = x + 328;
    box.y2 = y + 8;

    func_08036FD8(self, &box);

    return self;
}
