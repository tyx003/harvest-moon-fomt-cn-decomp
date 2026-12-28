#define MovingActorVtable669C_ChooseIdleAction func_0803757C
#define MovingActorVtable669C_LookupIdleAnimation func_08037680
#define MovingActorVtable669C_GetIdleActionSpeed func_08037690
#include "prelude.h"

// 0x0803757C (164 bytes)
// Sibling of 0x08037228: table 0x080F0E14 (stride 52 = 13 * 4, 13 entries,
// hence `movs r0,#52; muls`), direction helper 0x08037690 (a switch),
// anim table 0x08037680.

EC u8 * func_080D30C8(void * obj, void * fn);
EC u32 func_080AB264(u32 base, u32 n);
EC u32 func_080AB1C0(u32 max);
EC u32 func_080AB1DC(u32 a);
EC void func_08031F2C(void * self);
EC u32 MovingActorVtable669C_GetIdleActionSpeed(void * self, u32 i);
EC void func_08036E2C(void * self, u32 v);
EC u32 MovingActorVtable669C_LookupIdleAnimation(void * self, u32 i);
EC void func_08031F44(void * self, u32 anim);

struct Unk_0803757C_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_0803757C_Obj
{
    /* +00 */ Unk_0803757C_Vt * vt;
};

EC u32 MovingActorVtable669C_ChooseIdleAction(void * self)
{
    Unk_0803757C_Obj * obj = *(Unk_0803757C_Obj **)self;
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

    base = (u8 *)0x080F0E14 + k * 52;
    t = func_080AB264((u32)base, 13);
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

    func_08036E2C(self, MovingActorVtable669C_GetIdleActionSpeed(self, r));

    anim = MovingActorVtable669C_LookupIdleAnimation(self, r);
    if (*(u16 *)((char *)self + 34) != anim)
        func_08031F44(self, anim);

    return delay;
}
