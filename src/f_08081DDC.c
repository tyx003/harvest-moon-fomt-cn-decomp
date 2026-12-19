#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { void *vt; u8 *p4, *p8, *pC, *p10, *p14, *p18, *p1C; u16 c20, c22, c24, c26, c28, c2A, c2C; } Sprite;
typedef struct { void *f0; void *f4; u8 pad0[4]; u16 cC, cE, c10; u8 c12; } Sub;
typedef struct { u16 a, b, c, d, e, pad; i32 f; u8 g, h; u16 pad1; i32 i; u8 j; } State;
typedef struct { i32 x; u16 y; } Pos;
typedef struct { Pos a, b, c, d; } Quad;
typedef struct { u16 type; u16 pad; i32 val; i32 w1; i32 w2; } Rec;
void *func_0805E410(void *, u8 *);
void *func_0805E568(u8 *, u8 *, i32, i32);
static inline void InitSub(u8 *a,u8 *b){func_0805E568(b,a,0,256);}
typedef struct {u8 *frames;u16 count,pad;} AI; typedef struct {void *manager;AI anim;u16 frame,timer;i16 speed;u8 active;} SA;
void func_0805E5A4(SA *, i32);
void *func_080D314C(void *, const void *, u32);
static inline void InitPos(Pos *p, u32 z) { p->x=z; p->y=z; }
void func_08081DDC(void *arg0, i32 arg1, i32 arg2, u16 arg3, u8 *arg4) {
    Rec rec;
    Sprite a;
    u16 mk[2];
    Sub b;
    State c;
    volatile u8 flag;
    Quad t;
    Quad v;
    u8 z8;
    u32 z32;
Pos *pb, *pc;
Sub *bp;
    void *m;
    void *vt;
    u16 val;
    void (*fn)(void *, void *, i32);
    Rec *slot;
void *out;
u8 *list;
    rec.val = arg2;
    rec.type = arg3;
    z8 = 0;
    z32 = 0;
    func_0805E410(&a, arg4);
    mk[0] = z32;
    mk[1] = z32;
    InitSub((u8 *)&a,(u8 *)&b);
    c.a = z32; c.b = z32; c.c = z32; c.d = z32; c.e = z32; c.f = z32;
    c.g = z8; c.h = z8; c.i = z32; c.j = z8;
    flag = z8;
    InitPos(&t.a,z32); pb = &t.b; InitPos(pb,z32); pc = &t.c; InitPos(pc,z32); InitPos(&t.d,z32);
    bp = &b; func_0805E5A4((SA *)bp, arg1);
    m = b.f0;
    vt = *(void **)m;
    val = *(u16 *)(*(u8 * volatile *)&b.f4 + ((u32)b.cC << 2));
    out=&v;
(*(void (**)(void *, void *, i32))((u8 *)vt + 0x10))(out, m, val);
    out = &t; func_080D314C(&v, &v, sizeof(*(Quad *)out));
    t = v;
    rec.w1 = pb->x;
    rec.w2 = pc->x;
    list = (u8 *)arg0+0x20;
if (*(u32 *)list <= 0x27) {
        slot = (Rec *)(list + (*(u32 *)list * 16 + 4));
        if (slot != 0) {
            *slot = rec;
        }
        *(u32 *)((u8 *)arg0 + 0x20) += 1;
    }
    a.vt = (void *)0x080E4E68;
}
