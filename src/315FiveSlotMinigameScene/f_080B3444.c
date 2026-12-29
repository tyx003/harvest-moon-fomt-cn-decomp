#include "prelude.h"
#undef EC

extern u32 D_08100AF0;
u32 sub_08094910(void);

i32 sub_08094928(i32 arg0);

void func_080C7D94(void *, i32);
void sub_08083C64(void *p, i32 a);

extern u16 D_0810739E[];
struct S080B3A40 { u8 pad[0x934]; i32 v; };
u16 func_080B3444(struct S080B3A40 *p) {
    return D_0810739E[p->v];
}
