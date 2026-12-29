#define AnimalBehaviorQueries_FindNearestEligibleAnimalSlot func_08038EC8
// 0x08038EC8 -- 逐字节 MATCH（见 ../NOTES.md）
// 140 B: 46..69 最近目标搜索（i32 循环 + best_dist > d）

#include "prelude.h"

struct UnkElem_08038EC8;

struct UnkSelf_08038EC8
{
    /* +00 */ void ** vtable;
};

struct UnkElem_08038EC8
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x0A);
    /* +0A */ i16 unk_0A;
    STRUCT_PAD(0x0C, 0x0E);
    /* +0E */ i16 unk_0E;
    STRUCT_PAD(0x10, 0x14);
    /* +14 */ void * unk_14;
};

EC u32 AnimalBehaviorQueries_FindNearestEligibleAnimalSlot(UnkSelf_08038EC8 * self, u32 arg1, i32 x, i32 y)
{
    u32 best = 100;
    i32 best_dist = 0;

    for (i32 i = 46; i <= 69; i++)
    {
        UnkElem_08038EC8 * p = ((UnkElem_08038EC8 * (*)(void *, u32)) self->vtable[16])(self, i);

        if (p == nullptr)
            continue;

        if (p->unk_04 != arg1)
            continue;

        if (((bool (*)(void *))(*(void ***)((char *)p + 0x14))[24])(p) == 0)
            continue;

        i32 dx = p->unk_0A - x;
        i32 dy = p->unk_0E - y;
        i32 d = dx * dx + dy * dy;
        i32 nd = d;

        if (best == 100 || best_dist > d)
        {
            best = i;
            best_dist = nd;
        }
    }

    return best;
}
