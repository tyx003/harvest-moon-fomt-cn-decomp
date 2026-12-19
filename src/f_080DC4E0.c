#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080DBFF4(void *p, void *s);

typedef struct { u8 a[20]; } S20;

typedef struct {
    u8 pad0[0x24];
    void *vt;
    u8 arr[0x14];
    u8 b0, b1, b2, b3;
    u32 w40;
    u16 h44;
    u32 w48;
    u8 b4C, b4D;
} T;

extern u8 D_080E5C5C[];

void *func_080DC4E0(T *d, T *s) {
    func_080DBFF4(d, s);
    d->vt = D_080E5C5C;
    *(S20 *)(d->arr) = *(S20 *)(s->arr);
    d->b0 = s->b0;
    d->b1 = s->b1;
    d->b2 = s->b2;
    d->b3 = s->b3;
    d->w40 = s->w40;
    d->h44 = s->h44;
    d->w48 = s->w48;
    d->b4C = s->b4C;
    d->b4D = s->b4D;
    return d;
}
