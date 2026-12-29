#include "prelude.h"
#undef EC

extern i32 D_08117890;
extern i32 D_08117894[];

void func_080CCD68(i32 *arg0);

void func_080CCD44(i32 *arg0, i32 arg2);

extern i32 func_080CA600(void *object, i32 arg);

void func_080CD160(i32 *p, i32 f) {
    u8 *base;
    u8 *end;
    u8 *it;
    p[0x84] = 0x080E79EC;
    base = (u8 *)&p[0x85];
    end = base + (*(u32 *)base * 12 + 4);
    it = (u8 *)&p[0x86];
    while (it != end)
        it += 12;
    func_080CA600(p, f);
}

i32 func_080CD58C(void *self);
