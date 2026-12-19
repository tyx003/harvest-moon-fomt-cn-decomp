#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a:5;u16 b:6;u16 c:5;} Bits;
extern u8 D_080E5038[];
extern u8 D_0300040C[];

typedef struct O { void **vt; void *f4; u8 pad[0x35C]; u8 f364; u8 pad2[7]; u8 f36C; u8 pad3[3];
    i32 f370; u8 f374; u8 f375; u8 pad4[2]; i32 f378; u8 pad5[0x10]; i32 f38C; u8 pad6[0x140];
    i32 f4D0; u8 pad7[8]; u8 entries[0x78]; } O;
typedef struct {O **volatile ref; O *saved;} Transfer;
typedef struct F { O *p; u32 aux; O **volatile ref; O *saved; O **out; } F;

void *func_080005D4(i32);
void func_0803F478(void *);
void func_080D38E8(void *);
void func_080D3884(void *);
void func_080D3C38(void *, i32);
void func_080D30CC(void *, i32, void *);

O **func_080D36AC(O **out, O *in)
{
    F f;
    F *fp;
    Transfer *tp;
    O *p, *q, *raw, *last;
    u8 *e;
    void *a;
    i32 i;

    f.out = out;
    fp = &f;
    raw = func_080005D4(0x554);
    a = *(void **)((u8 *)in + 4);
    *(void **)((u8 *)in + 4) = 0;
    p = raw;
    p->vt = (void **)D_080E5038;
    f.aux = 0;
    p->f4 = a;
    func_0803F478((u8 *)p + 8);
    p->f364 = 0;
    { u8 *t = (u8 *)p + 0x36C; *t = 0; *(u32 *)(t+4) = 0x1D; }
    ((Bits *)((u8 *)p+0x374))->a = 6;
    ((Bits *)((u8 *)p+0x374))->b = 0;
    p->f378 = 0;
    p->f38C = 0;
    p->f4D0 = 0;
    e = (u8 *)p + 0x4DC;
    i=5;
    tp = (Transfer *)&f.ref;
    do {
        func_080D38E8(e);
        e += 12;
        i--;
    } while(i != -1);
    e = (u8 *)p + 0x524;
    for (i = 3; i != -1; i--) {
        func_080D3884(e);
        e += 12;
    }
    *(void **)D_0300040C = p;
    if (f.aux != 0)
        func_080D3C38((void *)f.aux, 3);
    fp->p = p;
    q = *(O *volatile *)&f.p;
    f.ref = &f.p;
    tp->saved = q;
    *(O *volatile *)f.ref = 0;
    *f.out = q;
    last = *(O *volatile *)&f.p;
    if (last)
        func_080D30CC(last, 3, last->vt[2]);
    return out;
}
