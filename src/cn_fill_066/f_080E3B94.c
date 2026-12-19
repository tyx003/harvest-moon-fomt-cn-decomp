#include "prelude.h"
#undef EC
typedef volatile u32 vu32;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080CFA7C(i32);
i32 func_080D3378(i32);

typedef struct { u8 *n; int unused; } NodeInit;
static inline NodeInit initNode(void) {
    NodeInit r;
    volatile int dummy[2];
    u8 *n = (u8 *)func_080CFA7C(0x18);
    if (!n) n = (u8 *)func_080D3378(0x18);
    r.n = n;
    return r;
}

void *func_080E3B94(void *p) {
    u8 *q = (u8 *)p + 8;
    u8 *n;
    *(void **)(q + 4) = 0;
    n = initNode().n;
    *(void **)(q + 4) = n;
    *(void **)(q + 8) = 0;
    *(void **)(q + 12) = 0;
    *(u8 *)n = 0;
    *(u32 *)(n + 4) = 0;
    *(u32 *)(*(u8 **)(q + 4) + 8) = *(u32 *)(q + 4);
    {
        vu32 *vp = (vu32 *)*(vu32 *)(q + 4);
        vp[3] = (u32)vp;
    }
    return p;
}

void *func_080E1AF4(void *x);
