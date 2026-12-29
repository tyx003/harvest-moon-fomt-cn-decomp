#include "prelude.h"
#undef EC

extern i32 D_08118A20;
extern i32 D_08117894[];

void func_080CCD68(i32 *arg0) {
    i32 v = D_08118A20;
    u8 t = v + 0x78;
    *arg0 = (v & 0xFFFFFF00) | t;
}

void func_080CCD44(i32 *arg0, i32 arg2);

extern i32 func_080CA600(void *object, i32 arg);

void func_080CD160(i32 *p, i32 f);

i32 func_080CD58C(void *self);
