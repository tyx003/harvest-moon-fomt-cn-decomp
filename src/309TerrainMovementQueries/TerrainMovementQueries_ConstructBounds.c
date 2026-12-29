#include "prelude.h"
#undef EC

u32 func_080AB1C0(i32);
void *func_080D314C(void *, const void *, u32);

typedef struct {
    i32 a, b, c, d;
    u8 e[4];
    i32 f, g;
    i16 h, i;
    i16 j[4];
    i32 k, l, m;
} UnkABA6C;

i32 func_080AB474(i32 self) {
    UnkABA6C s;
    u8 *pb;
    u32 *w;
    i16 *pj;
    pb = (u8 *)&s;
    s.a = 0;
    s.b = 0;
    s.c = 0;
    s.d = 0;
    pb[0x10] = 0;
    pb[0x11] = 0;
    pb[0x12] = 0;
    pb[0x13] = 0;
    w = (u32 *)((u8 *)&s + 0x14);
    s.f = 0;
    w[1] = 0;
    ((i16 *)w)[4] = 0;
    ((i16 *)w)[5] = 0;
    pj = (i16 *)((u8 *)&s + 0x20);
    pj[0] = 0;
    pj[1] = 0;
    pj[2] = 0;
    pj[3] = 0;
    s.k = 1;
    s.l = 0;
    s.m = 0;
    s.e[0] = 1;
    s.e[1] = 1;
    s.e[2] = 1;
    s.e[3] = 1;
    func_080D314C((void *)self, &s, 0x34);
    return self;
}

u32 func_080AB264(u8 *table, u32 count);
