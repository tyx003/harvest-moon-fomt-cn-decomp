#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 lo, hi; } Pair21610;
Pair21610 func_08021390(i16 *out, i16 *in);

static inline void destroyOwned_1FE34(void *q) {
    if (q)
        ((void (*)(void *, i32))(*(void ***)((u8 *)q + 4))[2])(q, 3);
}
void func_0801FBB4(u8 *p);

i32 _0800C1B4(i32);
void sub_0801F3F8(void *);
void sub_0801F604(u8 *p);

typedef struct {
    u8 pad0[0x10];
    void *q;
    u8 pad2[0x10];
    u16 n;
    u16 max;
    u8 pad3[8];
    u8 flag;
} Obj245B0;
void func_08024330(Obj245B0 *p) {
    u16 n;
    p->flag = 0;
    n = p->n;
    if (n)
        p->n = n - 1;
    else
        p->n = p->max;
    if (p->q)
        ((void (*)(void *))(*(void ***)((u8 *)p->q + 4))[3])(p->q);
}
