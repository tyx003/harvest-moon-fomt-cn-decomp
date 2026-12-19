#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080DB120 (matched), with its names changed by decomp.wtf */
typedef struct O { void **vt; u32 a,b,c; } O;
typedef struct F { O *p; u32 aux; O **ref; O *saved; } F;
void *func_080005D4(i32);
O *func_0809203C(void*,u32*,u32,u8);
void func_080D30CC(void*,i32,void*);

O **func_080E2C34(O **out,O *in) {
    F f; O *p,*q; u32 a;
    a = in->a;
    in->a = 0;
    f.aux = a;
    p = func_0809203C(func_080005D4(12), &f.aux, in->b, *(u8 *)&in->c);
    f.p = p;
    f.ref = &f.p;
    f.saved = p;
    *(O *volatile *)((u8 *)f.ref + (u32)p - (u32)f.saved) = 0;
    *out = p;
    q = *(O *volatile *)&f.p;
    if (q) func_080D30CC(q, 3, q->vt[2]);
    return out;
}
