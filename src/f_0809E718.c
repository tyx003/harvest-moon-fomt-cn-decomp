#include "prelude.h"
#undef EC

i32 func_0809E73C(void *p);

u32 func_0809E718(void *p) {
    u32 result = 0;
    u32 v = ((u8 *)p)[20];
    if ((v << 26) != 0) {
        u16 w = *(u16 *)((u8 *)p + 20);
        u32 mask = 0xE0;
        mask <<= 1;
        mask &= w;
        if (!mask) result = 1;
    }
    return result;
}
