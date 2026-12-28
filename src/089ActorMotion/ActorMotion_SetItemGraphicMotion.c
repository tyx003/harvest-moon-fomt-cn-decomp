#include "prelude.h"
#define ActorMotion_SelectAnimation func_0802B9DC
#define ActorMotion_SetItemGraphicMotion func_0802BA38
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800DB0C(i8 *out, i32 id);
u16 func_0800DB40(void *p);
u16 ActorMotion_SelectAnimation(u8 *obj);
void func_08031F44(void *obj, u16 v);
void func_0805E594(void *obj, i32 a, u16 b);
i32 func_080D30C8(void *a, void *b);

void ActorMotion_SetItemGraphicMotion(void *arg0, i32 arg1) {
    u8 *p;
    u8 *q;
    i32 z;
    i32 one;
    i32 r1v;
    i32 r2v;
    void *r5;
    i8 sp0;
    u16 u;
    void *a;
    void *b;
    void *c;
    i32 val;

    p = (u8 *)arg0 + 0x38;
    z = 0;
    one = 1;
    *p = one;
    p[1] = z;
    r1v = (i32)0xFFF80000;
    r2v = 0x88;
    r2v = r2v << 13;
    *(i32 *)(p + 4) = r1v;
    *(i32 *)(p + 8) = z;
    *(i32 *)(p + 0x14) = r2v;

    r5 = *(void **)((u8 *)arg0 + 0x10);
    if (r5 != NULL) {
        func_0800DB0C(&sp0, arg1);
        u = func_0800DB40(&sp0);

        a = *(void **)r5;
        b = *(void **)a;
        c = *(void **)b;
        val = func_080D30C8(b, *(void **)((u8 *)c + 0x64));

        func_0805E594((u8 *)r5 + 0xB4, val, u);

        q = (u8 *)r5 + 0xC8;
        *q = one;
        q += 2;
        *q = z;
        q += 1;
        *q = one;
        q += 1;
        *(u16 *)q = u;
    }

    *(u8 *)((u8 *)arg0 + 0x34) = 4;
    *(u8 *)((u8 *)arg0 + 0x35) = 0x14;
    *(u8 *)((u8 *)arg0 + 0x58) = one;
    func_08031F44(arg0, ActorMotion_SelectAnimation(arg0));
    *(u8 *)((u8 *)arg0 + 0x54) = one;
}
