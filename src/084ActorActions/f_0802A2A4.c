#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i8 func_0800E530(void *, i32);
u16 func_0800DB40(void *);
i32 func_0800DBF0(void *);
i32 func_080D30C8(void *, void *);
void func_0805E594(void *, i32, u16);

void func_0802A2A4(void *arg0) {
    u8 *p;
    i32 r6;
    i32 r7;
    i32 r1v;
    i32 r2v;
    void *r5;
    void *r4;
    i8 sp0;
    i32 x;
    u16 u;
    void *a;
    void *b;
    void *cc;
    void *fp;
    i32 val;

    p = (u8 *)arg0 + 0x88;
    r6 = 0;
    r7 = 1;
    *p = r7;
    p[1] = r6;
    r1v = (i32)0xFFF80000;
    r2v = 0x88;
    r2v = r2v << 13;
    *(i32 *)(p + 4) = r1v;
    *(i32 *)(p + 8) = r6;
    *(i32 *)(p + 0x14) = r2v;

    r5 = *(void **)((u8 *)arg0 + 0x10);
    if (r5 != NULL) {
        r4 = *(void **)((u8 *)arg0 + 0x38);
        x = func_0800DBF0((u8 *)r4 + 0x5C);
        sp0 = func_0800E530(r4, x);
        u = func_0800DB40(&sp0);

        a = *(void **)r5;
        b = *(void **)a;
        cc = *(void **)b;
        fp = *(void **)((u8 *)cc + 0x64);
        val = func_080D30C8(b, fp);

        func_0805E594((u8 *)r5 + 0xB4, val, u);

        *(u8 *)((u8 *)r5 + 0xC8) = r7;
        *(u8 *)((u8 *)r5 + 0xCA) = r6;
        *(u8 *)((u8 *)r5 + 0xCB) = r7;
    }
}
