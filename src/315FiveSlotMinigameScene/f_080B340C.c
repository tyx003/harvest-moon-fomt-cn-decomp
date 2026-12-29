#include "prelude.h"
#undef EC

extern u16 D_0810738E[];
struct S { u8 pad[0x848]; i32 arr[1]; };
u16 func_080B340C(struct S *p, i32 i) {
    return D_0810738E[p->arr[i]];
}
