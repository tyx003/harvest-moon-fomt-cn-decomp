/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080DAB48 (matched), with its names changed by decomp.wtf */
void func_080D6650(void *p);

void func_080D6664(void *arg0);

void func_080D6684(void *arg0);

typedef struct O { void **vt; i32 a, b, c; } O;
typedef struct F { O *p; i32 aux; O **ref; O *saved; } F;
void *func_080005D4(i32);
O *func_080815B8(void *, u32 *, u32);
void func_080D30CC(void *, i32, void *);

O **func_080DB350(O **out, O *in) {
    F f;
    O *p, *q;
    i32 a;
    a = in->a;
    in->a = 0;
    f.aux = a;
    p = func_080815B8(func_080005D4(12), &f.aux, in->b);
    f.p = p;
    f.ref = &f.p;
    f.saved = p;
    *(O *volatile *)((u8 *)f.ref + (u32)p - (u32)f.saved) = 0;
    *out = p;
    q = *(O *volatile *)&f.p;
    if (q) func_080D30CC(q, 3, (void *)q->vt[2]);
    return out;
}

i32 DmaTransfer_CopyMemoryDma3(i32, i32, i32);

i32 sub_080E0D98(void *arg0);
