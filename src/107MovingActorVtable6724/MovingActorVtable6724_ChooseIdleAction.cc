#define MovingActorVtable6724_ChooseIdleAction func_08037228
#define MovingActorVtable6724_LookupIdleAnimation func_080373AC
#define MovingActorVtable6724_GetIdleActionSpeed func_080373BC
#include "prelude.h"

// 0x08037228 (168 bytes)
//
// "random idle" tick for one NPC family.  Picks one entry out of a
// per-family table (stride 0x14 = 5 * 4, 5 entries), derives a delay from
// the entry's two bytes * 60, sometimes re-rolls the facing byte, then
// pushes the direction + anim through the shared helpers.
//
// Byte-exact notes:
//   * the ROM table base is an absolute pool word, so it is written as a
//     literal pointer (an extern array would need a relocation).
//   * `k * 5 * 4` (not `* 20`) so agbcc emits lsls #2 / adds / lsls #2.
//   * the random roll has to reuse ONE variable for both the `% 4` result
//     and the re-rolled facing value; that is what makes agbcc keep it in
//     r1 (`adds r1, r0, #0`) instead of r0.

EC u8 * func_080D30C8(void * obj, void * fn);
EC u32 func_080AB264(u32 base, u32 n);
EC u32 func_080AB1C0(u32 max);
EC u32 func_080AB1DC(u32 a);
EC void func_08031F2C(void * self);
EC u32 MovingActorVtable6724_GetIdleActionSpeed(void * self, u32 dir);
EC void func_08036E2C(void * self, u32 v);
EC u32 MovingActorVtable6724_LookupIdleAnimation(void * self, u32 i);
EC void func_08031F44(void * self, u32 anim);

struct Unk_08037228_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_08037228_Obj
{
    /* +00 */ Unk_08037228_Vt * vt;
};

EC u32 MovingActorVtable6724_ChooseIdleAction(void * self)
{
    Unk_08037228_Obj * obj = *(Unk_08037228_Obj **)self;
    u8 * info = func_080D30C8(obj, obj->vt->unk_144);
    u32 idx;
    u32 k;
    u8 * base;
    u32 r;
    u8 * entry;
    u32 m;
    u32 delay;
    u32 v;
    u8 * pf;
    u32 anim;
    u32 t;

    idx = ((u32)info[10] << 27) >> 27;
    k = 0;
    if (idx - 6 > 14)
        k = 1;

    base = (u8 *)0x080F0D98 + k * 5 * 4;
    t = func_080AB264((u32)base, 5);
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

    func_08036E2C(self, MovingActorVtable6724_GetIdleActionSpeed(self, r));

    anim = MovingActorVtable6724_LookupIdleAnimation(self, r);
    if (*(u16 *)((char *)self + 34) != anim)
        func_08031F44(self, anim);

    return delay;
}
