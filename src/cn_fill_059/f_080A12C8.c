#include "prelude.h"
#undef EC

void *func_080D314C(void *dst, const void *src, u32 n);
typedef union { u8 b[6]; struct { u16 a:10; u16 q1:6; u16 c:10; u16 q2:6; u16 e:10; u16 q3:6; } h; } SpriteDesc18;
void *func_080A12C8(void *arg0, u32 arg1) {
    SpriteDesc18 v;
    u32 z;
    u32 z2;
    switch (arg1) {
    default:
    case 0: {
        SpriteDesc18 *d = &v;
        u32 t;
        t = 7; d->h.a = t;
        z = 0;
        t = 0; d->b[1] = (d->b[1] & 3) | t;
        t = 15; d->h.c = t;
        t = 0x60; d->b[3] = (d->b[3] & 3) | t;
        t = 6; d->h.e = t;
        func_080D314C(arg0, &v, 6); *((u8 *)arg0 + 6) = z;
        goto done;
    }
    case 1: {
        SpriteDesc18 *d = &v;
        u32 t;
        u32 u;
        t = 7; d->h.a = t;
        t = 0x20; d->b[1] = (d->b[1] & 3) | t;
        t = 0x11; d->h.c = t;
        u = 0x80; d->b[3] = (d->b[3] & 3) | u;
        t = 6; d->h.e = t;
        break;
    }
    case 2: {
        SpriteDesc18 *d = &v;
        u32 t;
        t = 7; d->h.a = t;
        t = 0x60; d->b[1] = (d->b[1] & 3) | t;
        t = 0x12; d->h.c = t;
        t = 0x60; d->b[3] = (d->b[3] & 3) | t;
        t = 5; d->h.e = t;
        break;
    }
    }
    z2 = 0;
    func_080D314C(arg0, &v, 6);
    *((u8 *)arg0 + 6) = z2;
done:
    return arg0;
}
