#include "prelude.h"

// 0x08036CA0 (92 bytes)
//
// "start schedule": refresh the entity, then allocate the 140-byte base
// entity and register it through func_08032250 with the variant flag taken
// from the actor state.

EC void * __builtin_new(u32 size);
EC u32 func_0809FDBC(void * p);
EC bool func_0809E518(void * p);
EC void func_08036C04(void * self);
EC void * func_08032250(void * obj, void * self, u32 a, u32 b, u32 c, u32 d,
                        u32 e, bool f);

EC void * func_08036CA0(void * self)
{
    u8 * p = *(u8 **)((char *)self + 0x34);
    void * r = (void *)func_0809FDBC(p + 0x1CD4);
    void * o;

    if (r != 0)
    {
        func_08036C04(self);

        u32 v = func_0809E518(r) ? 4 : 1;

        o = func_08032250(__builtin_new(140), self, 4, 0x1B, 0, v, 0, false);
    }
    else
    {
        o = 0;
    }

    return o;
}
