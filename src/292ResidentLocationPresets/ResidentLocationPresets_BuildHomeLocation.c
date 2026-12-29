#include "prelude.h"
#undef EC

void *func_080D314C(void *dst, const void *src, u32 n);

typedef union {
    u8 b[6];
    struct {
        u16 a:10;
        u16 q1:6;
        u16 c:10;
        u16 q2:6;
        u16 e:10;
        u16 q3:6;
    } h;
} SpriteDesc;

void *func_080A11D8(void *arg0, u32 arg1) {
    SpriteDesc v;
    u32 z;

    switch (arg1) {
    default:
    case 0: {
        SpriteDesc *d = &v;
        u32 t;
        t = 7;
        d->h.a = t;
        t = 0x20;
        d->b[1] = (d->b[1] & 3) | t;
        t = 6;
        d->h.c = t;
        t = 0x60;
        d->b[3] = (d->b[3] & 3) | t;
        t = 5;
        d->h.e = t;
        break;
    }
    case 1: {
        SpriteDesc *d = &v;
        u32 t;
        u32 u;
        t = 7;
        d->h.a = t;
        t = 0xE0;
        d->b[1] = (d->b[1] & 3) | t;
        t = 5;
        d->h.c = t;
        u = 0xA0;
        d->b[3] = (d->b[3] & 3) | u;
        t = 4;
        d->h.e = t;
        break;
    }
    case 2: {
        SpriteDesc *d = &v;
        u32 t;
        t = 7;
        d->h.a = t;
        t = 0x20;
        d->b[1] = (d->b[1] & 3) | t;
        t = 6;
        d->h.c = t;
        t = 0xE0;
        d->b[3] = (d->b[3] & 3) | t;
        t = 3;
        d->h.e = t;
        break;
    }
    }

    z = 0;
    func_080D314C(arg0, &v, 6);
    *((u8 *)arg0 + 6) = z;
    return arg0;
}
