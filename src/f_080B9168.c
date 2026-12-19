#include "prelude.h"
#undef EC

typedef struct {
    u8 pad00[0x80];
    i32 f80;
    u8 pad84[0x0A];
    u8 f8E;
    u8 pad8F[0x0C];
    u8 f9B;
    u8 pad9C[0x0F];
    u8 fAB;
    u8 padAC[0x14];
    i32 fC0;
    u8 padC4[0x0A];
    u8 fCE;
    u8 padCF[0x1C];
    u8 fEB;
    u8 padEC[0x830];
    i32 f91C;
    i32 f920;
} Obj;

void func_0805E5A4(void *object, i32 sequence);
u32 func_080D099C(void);

#define BLOCK_A(o)                       \
    do {                                 \
        q = (u8 *)&o->f80;               \
        *(i32 *)q = 3;                   \
        func_0805E5A4((void *)o->f920, 2); \
        o->fEB = 1;                      \
        o->fC0 = 5;                      \
    } while (0)

void func_080B9168(Obj *o) {
    i32 scale = 100;
    u32 v;
    u32 w;
    u32 t;
    u8 *p;
    u8 *q;
    i32 i;

    v = func_080D099C() & 0xFFFF;
    w = v * scale;
    t = w >> 16;

    if (o->f8E > o->fCE) {
        if (t <= 0x59) {
            BLOCK_A(o);
        } else {
            goto common;
        }
    } else if (t > 0x59) {
        BLOCK_A(o);
    } else {
    common:
        q = (u8 *)&o->f80;
        *(i32 *)q = 5;
        func_0805E5A4((void *)o->f91C, 2);
        o->fAB = 1;
        o->fC0 = 3;
    }

    {
        u8 zero = 0;
        u8 one = 1;
        p = (u8 *)&o->f9B;
        i = 1;
        do {
            if (*(i32 *)q == 5) {
                *p = zero;
            } else {
                *p = one;
            }
            p += 0x40;
            q += 0x40;
        } while (--i >= 0);
    }
}
