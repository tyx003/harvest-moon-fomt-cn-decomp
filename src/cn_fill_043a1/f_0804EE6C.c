#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0804E5C8(u32,void*,u32);
typedef struct { u32 x0, x4; void *rows[3]; u16 h14, h16; u8 p18, f19, f1A, f1B; } Obj;

void func_0804EE6C(Obj *arg0)
{
    Obj *var_r3 = arg0;
    i32 outer = 0, nextOuter;
    u16 *sptr;
    u16 ten;
    i32 sp0;
    void *sp4;
    i32 first, val;
    i32 *r6;
    u8 *r5;
    i32 *r4;
    i32 inner;
    u8 *off;

    sptr = (u16 *)&sp0;
    ten = 2;
    while (1) {
        inner = 0;
        off = (u8 *)(outer * 4);
        nextOuter = outer + 1;
        r6 = (i32 *)(off + (i32)var_r3);
        r6 = (i32 *)((u8 *)r6 + 8);
        while (1) {
            r5 = (u8 *)(*r6);
            r5 += inner * 16;
            first = *(i32 *)r5;
            r4 = (i32 *)(r5 + 4);
            sptr[0] = 4;
            sptr[1] = ten;
            sp4 = var_r3;
            func_0804E5C8(sp0, (void *)(first + 4), 0);
            do{do{val = r4[1];}while(0);}while(0);
            r5[12] = (val != 0);
            var_r3 = *(Obj **)&sp4;
            inner++;
            if (inner > 6) break;
        }
        outer = nextOuter;
        if (outer > 2) break;
    }
    var_r3->h16 = 0;
    var_r3->h14 = 0;
    var_r3->f19 = 1;
    var_r3->f1A = 1;
    var_r3->f1B = 0;
}
