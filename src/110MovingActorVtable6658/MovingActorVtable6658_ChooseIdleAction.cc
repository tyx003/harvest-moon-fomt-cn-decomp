#define MovingActorVtable6658_ChooseIdleAction func_080376EC
#define MovingActorVtable6658_LookupIdleAnimation func_080377CC
#define MovingActorVtable6658_GetIdleActionSpeed func_080377DC
#include "prelude.h"

// 0x080376EC (128 bytes)
// Sibling of 0x08037228 without the info-record gate: the entry is simply
// 0x080F0E98[r] (3 entries), direction helper 0x080377DC, anim table
// 0x080377CC.
//
// Byte-exact note (the "register copy sinking" class): the call result must go
// through a *temporary* first --
//     t = func_080AB264(base, 3);
//     entry = base + t * 4;
//     r = t;                    // <- the copy into the callee-saved reg
//                               //    must be a separate statement AFTER the
//                               //    address computation
// Writing `r = func(...); entry = base + r * 4;` makes agbcc emit
// `adds r7, r0, #0` immediately after the bl (6 bytes early).

EC u32 func_080AB264(u32 base, u32 n);
EC u32 func_080AB1C0(u32 max);
EC u32 func_080AB1DC(u32 a);
EC void func_08031F2C(void * self);
EC u32 MovingActorVtable6658_GetIdleActionSpeed(void * self, u32 dir);
EC void func_08036E2C(void * self, u32 v);
EC u32 MovingActorVtable6658_LookupIdleAnimation(void * self, u32 i);
EC void func_08031F44(void * self, u32 anim);

EC u32 MovingActorVtable6658_ChooseIdleAction(void * self)
{
    u8 * base = (u8 *)0x080F0E98;
    u32 r;
    u8 * entry;
    u32 m;
    u32 delay;
    u32 v;
    u8 * pf;
    u32 anim;
    u32 t;

    t = func_080AB264((u32)base, 3);
    entry = base + t * 4;
    r = t;

    m = 60;
    delay = entry[1] * m + func_080AB1C0(entry[2] * m);

    v = func_080AB1C0(4);
    if (v != 0 && v != 3)
    {
        pf = (u8 *)((char *)self + 32);
        v = func_080AB1DC(*pf);
        if (*pf != v)
            func_08031F2C(self);
    }

    func_08036E2C(self, MovingActorVtable6658_GetIdleActionSpeed(self, r));

    anim = MovingActorVtable6658_LookupIdleAnimation(self, r);
    if (*(u16 *)((char *)self + 34) != anim)
        func_08031F44(self, anim);

    return delay;
}
