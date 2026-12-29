#include "prelude.h"
#undef EC

typedef struct { u32 v; } P4;

void func_080B04E4(u8 *p)
{
    i32 i;
    u32 one;
    u32 off;u32 zero;u32 idx;u8*dst;
    u32 *a;
    u8 *b;
    u16 *t;
    P4 *q;
    P4 z;

    *(u32 *)(p + 0x844) = 0;
    i = 0;
    z.v = 0;
    one = 1;
    a = (u32 *)(p + 0x848);
    b = p + 0x8E1;
    t = (u16 *)(p + 0x8F0);
    q = (P4 *)(p + 0x85C);
    for (; i <= 4; i++) {
        a[0] = z.v;
        a[0xA] = z.v;
        *q++ = z;
        b[i] = 0x70;
        idx=i*2;t[0] = z.v;
        off = 0x915; *(u8 *)(p + off + i) = one;
        off = 0x8FC; *(u16 *)(p + off + idx) = z.v;
        off = 0x906; *(u8 *)(p + off + i) = z.v;
        off = 0x91A; *(u8 *)(p + off + i) = one;
        off = 0x91F; *(u8 *)(p + off + i) = one;
        off = 0x924; *(u8 *)(p + off + i) = one;
        a++;
        t++;
    }
    off = 0x8E0;dst=p+off;zero=0;*dst=0x78;
    off = 0x90B; p[off] = 0x3C;
    off = 0x8FA; p[off] = zero;
    off = 0x90C; p[off] = zero;
    off = 0x90D; p[off] = zero;
    off = 0x884; *(u32 *)(p + off) = 2;
    off = 0x838; *(u32 *)(p + off) = zero;
    off = 0x83C; *(u32 *)(p + off) = zero;
    off = 0x840; *(u32 *)(p + off) = zero;
    off = 0x914; p[off] = 1;
    off = 0x929; p[off] = 1;
    off = 0x92A; p[off] = zero;
    off = 0x92B; p[off] = zero;
    off = 0x92C; p[off] = zero;
}
