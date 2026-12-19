#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080DB49C (matched), with its names changed by decomp.wtf */
void *func_080005D4(i32);
void func_080D30CC(void *a, i32 b, void *c);
void *func_0807CBD8(void *object, i32 *ownedValue, i32 arg2, i32 arg3);
typedef struct O { void **vt; i32 a, b, c; } O;
typedef struct F { O *p; i32 aux; O **ref; O *saved; } F;

O **func_080DB50C(O **out, O *in) {
    F f;
    O *p, *q;
    i32 a;
    a = in->a;
    in->a = 0;
    f.aux = a;
    p = func_0807CBD8(func_080005D4(20), &f.aux, in->b, in->c);
    f.p = p;
    f.ref = &f.p;
    f.saved = p;
    *(O *volatile *)((u8 *)f.ref + (u32)p - (u32)f.saved) = 0;
    *out = p;
    q = *(O *volatile *)&f.p;
    if (q) func_080D30CC(q, 3, (void *)q->vt[2]);
    return out;
}
