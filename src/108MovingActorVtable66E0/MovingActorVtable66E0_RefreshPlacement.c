#define MovingActorVtable66E0_RefreshPlacement func_080374A8
#include "prelude.h"
extern void sub_0803762C();


typedef u8 *(*Fn)(u8 *);
typedef struct { u8 pad[8]; u8 a:3; u8 extra:5; u8 b:2; u8 c:5; u8 spare:1; u8 kind:5; u8 hi:3; } Rec;
void *sub_080A17D0(void *arg0, u32 arg1);
struct __attribute__((packed,aligned(2))) Position327 { u32 id:10; i32 x:16; i32 y:16; };
void sub_08032130(u8 *p, struct Position327 *q);
void func_08031F44(void *arg0, i32 arg1);
void func_0801FCCC(void *arg0, i32 arg1);
u32 func_080D0706(u32 a, u32 b);
void MovingActorVtable66E0_RefreshPlacement(u8 *arg0) {
    u8 *obj = arg0;
    u8 *base = *(u8 **)obj;
    Fn fp = *(Fn *)(*(u8 **)base + 0x144);
    u8 *t = fp(base);
    u8 *q = t;
    u32 kind = ((Rec *)q)->kind;
    u16 rec[4];
    u16 fallback = 0x234;
    u32 seven = 7;
    i32 a, b, c, x, v;
    struct { u32 day:3; } weekday;
    if (kind - 6 > 9) goto fail;
    a = ((Rec *)q)->a;
    b = ((Rec *)q)->b;
    c = ((Rec *)q)->c;
    a += 6;
    x = c + (b * 30 + a * 120);
    if ((u32)x > 6) x = func_080D0706(x, seven);
    weekday.day = x;
    if (weekday.day == 1 || *(u32 *)q != 0) goto fail;
    sub_080A17D0(rec, ((u32)obj[0x44] << 0x1E) >> 0x1E);
    sub_08032130(obj, (struct Position327 *)rec);
    v = ((i32 (*)(void *, i32))sub_0803762C)(obj, 0);
    if (*(u16 *)(obj + 0x22) != v) func_08031F44(obj, v);
    return;
fail:
    func_0801FCCC(obj, fallback);
}
