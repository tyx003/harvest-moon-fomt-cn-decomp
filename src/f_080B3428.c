#include "prelude.h"
#undef EC

extern u16 D_08107398[];
struct S2 { u8 pad[0x85C]; i32 arr[1]; };
u16 func_080B3428(struct S2 *p, i32 i) {
    return D_08107398[p->arr[i]];
}
