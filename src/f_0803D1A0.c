#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 __umodsi3(u32, u32);
typedef struct __attribute__((packed)) { unsigned a:2; unsigned b:5; unsigned c:1; } Rec1;
typedef struct __attribute__((packed)) { u8 a:3; u8 b:5; } Rec0;
typedef struct __attribute__((packed)) { u8 a:3; u8 b:5; } St;
typedef struct { u32 limit; u32 value; u8 cell; } Work;
static inline void DecDay(Rec1 *p0){ Rec1 *p = p0; i32 k = p->b; if (k == 0) { {u32 a = p->a; u32 keep = -4; a -= 1; a &= 3; *(u8*)p = (keep & *(u8*)p) | a;} k = 29; } else k--; p->b = k; }
static inline u32 *minptr(u32 *a, u32 *b) { return *a > *b ? b : a; }
u8 *func_0803D1A0(u8 *out, u8 *in) {
    Work w;
    u8 *cell; u8 byte;
    Rec1 *pc; Rec1 *copy;
    St state;
    u32 n;
    u32 v; u32 day, month, year;
    i32 k; u32 g1, g2;
    byte = in[1]; cell = &w.cell; copy = (Rec1 *)cell; *(u8 *)copy = byte;
    day=((Rec0 *)in)->a; month=copy->a; year=copy->b; day+=6; v=year+(month*30+day*120);
    pc = (Rec1 *)cell;
    if (v > 6) v = __umodsi3(v, 7);
    {u32 keep = -8, m = 7; m &= v; *(u8*)&state = keep & *(u8*)&state; *(u8*)&state |= m;}
    w.limit = 0xC8;
    w.value = ((Rec0 *)in)->b * 7 + ((Rec0 *)in)->a;
    {u32 *b; u32 *r; do{b=&w.value;}while(0); r=&w.limit; if(*r > *b) r=b; n=*r;}
    if ((*(u32 *)in << 11) >> 27 <= 5) {
        DecDay(pc);
        if (pc->a == 3) { if (pc->b == 29) n -= 1; }
        {i32 current = state.a; k = 6; if (current > 1) k = current - 1; state.a = k;}
    }
    {u32 t = n | (g1 << 8); out[0] = t;}
    out[1] = pc->a;
    {u32 k = ((u32)(u16)n >> 16) + 8; out[2] = ((Rec1 *)((u8*)&w + k))->b + 1;}
    {u32 t = state.a | (g2 << 8); out[3] = t;}
    return out;
}
