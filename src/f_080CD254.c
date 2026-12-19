#include "prelude.h"
#undef EC

extern u32 D_08118A74[];

typedef struct { u8 pad[0x27C]; u8 flag; u8 pad2[0x1B]; u32 v; } V;
typedef struct { u8 pad[0x78]; V *p78; V *p7C; } Sub;
typedef struct { Sub *sub; i32 unk4; i32 unk8; i32 unkC; i32 unk10; } S;

static inline i32 getV(V *p) { return p->v; }
i32 func_080CD254(S *arg0) {
    u32 *table;
    i32 v;
    i32 d;
    i32 x;
    i32 r2;
    i32 r4;

    arg0->unkC = getV(arg0->sub->p78);
    arg0->unk10 = getV(arg0->sub->p7C) + 9;
    table=D_08118A74;
    x = arg0->unk4;
    v = table[x * 4];
    if (x == 0) {
        x = arg0->unk8;
        if (x == 9)
            goto common;
        d = x - 5;
    } else if (x == 9) {
        x = arg0->unk8;
        if (x == 0)
            goto common;
        d = x - 0xE;
    } else {
        goto common;
    }
    v = x + 4;
    if ((u32)d <= 3)
        v = x;
common:
    if (v <= 8) {
        r4 = arg0->unk4;
        if (v == 0 && arg0->sub->p78->flag == 0)
            v = r4 + 4;
        r2 = arg0->unkC;
        while (v > r2)
            v = D_08118A74[v * 4];
    } else {
        r4 = arg0->unk4;
        if (v == 9 && arg0->sub->p7C->flag == 0)
            v = r4 + 4;
        r2 = arg0->unk10;
        while (v > r2)
            v = D_08118A74[v * 4];
    }
    if (v != r4) {
        arg0->unk8 = r4;
        arg0->unk4 = v;
    }
    return v;
}
