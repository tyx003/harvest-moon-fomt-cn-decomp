#include "prelude.h"
#undef EC

extern u16 D_03000430[];
u32 func_080D07D4(u32 i, u16 v) {
    u16 *p = D_03000430;
    u16 old;
    p = (u16 *)((char *)p - -(i * 2));
    old = *p;
    *p = v;
    return old;
}
