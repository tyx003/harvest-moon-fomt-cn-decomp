#include "prelude.h"
#undef EC

void func_080CCD68(i32 *arg0);

void func_080CCD44(i32 *arg0, void *arg1, i32 arg2) {
    i32 v = *(i32 *)((i32 *)0x08118A24 + arg2);
    u8 t = v + 0x78;
    *arg0 = (v & 0xFFFFFF00) | t;
}

i32 func_080CD58C(void *self);
