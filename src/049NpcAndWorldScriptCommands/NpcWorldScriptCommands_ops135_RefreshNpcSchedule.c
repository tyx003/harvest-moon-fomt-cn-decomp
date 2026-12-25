/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops135_RefreshNpcSchedule func_08015BC4
#include "prelude.h"
//建议名:Mine_DescendToNextFloor（脚本 call 0x135） next=id+1，生成下一层，取到达坐标并写位置
typedef struct { u8 x, y; i16 pad; struct { u8 q[3]; } e[0]; } Tile15;
typedef struct { u32 count; Tile15 data[12]; } Vec15;
typedef struct { i16 x, y, x2, y2; struct { u8 q[3]; } e[0]; } Rect15;
typedef struct __attribute__((packed, aligned(2))) { u32 a:10; u16 x:16; u16 y:16; } Pos15;
i32 *sub_0809CF64(i32 *, i32 *, i32, i32, i32 *, u32);
extern u32 D_0809D2D8(void*);
extern void D_080D76C0(void*);
extern void D_080D7754(void*,i32,i32,i32,i32,i32);
static inline void push15(Vec15 *v, Tile15 *t) {
    if (v->count <= 11) { Tile15 *p = &v->data[v->count]; if (p) *p = *t; v->count++; }
}
static inline u8 test15(u8 *p, i32 a, i32 b) {
    i32 id = *(u16 *)(p + 4);
    u8 flag[1];
    if (a == 0 && id > 51 && id <= 307) {
        if (b == id - 52) { flag[0] = 1; goto done; }
    } else if (a == 1 && id > 307 && id <= 563) {
        if (b == id - 308) { flag[0] = 1; goto done; }
    }
    flag[0] = 0;
done:
    return flag[0];
}
static inline u8 *Find15(u8 *g, i32 id) {
    u8 *m = *(u8 **)(g + 168);
    return ((u8 *(*)(u8 *, i32))(*(void **)(*(u8 **)m + 64)))(m, id);
}
static inline Rect15 *const AsR15(void *p) { return (Rect15 *)p; }
#define MK(t, a, b) { i32 x = (a) / 8, y = (b) / 8; t.x = x; t.y = y; }
#define MK4_0(t, a, b) { i32 x = (a) / 8, y = (b); if (y < 0) y += 7; y >>= 3; t.x = x; t.y = y; }
#define MK4_1(t, a, b) MK(t, a, b)
#define GROUP(a, ID, r, t0, t1, t2, t3) \
    p = Find15(g, ID); \
    if (p && test15(p, a, b)) { \
        { Rect15 *q; { u8 *o20 = *(u8 **)(p + 20); q = &r; *AsR15(q) = ((Rect15 (*)(u8 *))(*(void **)(o20 + 12)))(p); } \
        MK(t0, q->x, q->y); push15(&v, &t0); \
        MK(t1, q->x2, q->y); push15(&v, &t1); \
        MK(t2, q->x, q->y2); push15(&v, &t2); \
        MK4_##a(t3, q->x2, q->y2); push15(&v, &t3); } \
    }
static inline void Call15(Tile15 *o, u8 *g, i32 a, i32 b, Tile15 *d, u32 n) { sub_0809CF64((i32 *)o, (i32 *)(*(u8 **)(g + 140) + 11864), a, b, (i32 *)d, n); }
#define COLLECT(A, B, ra, ta0, ta1, ta2, ta3, rb, tb0, tb1, tb2, tb3, rc, tc0, tc1, tc2, tc3, out) \
    { i32 b = B; u8 *p; \
    v.count = 0; \
    GROUP(A, 74, ra, ta0, ta1, ta2, ta3) \
    GROUP(A, 43, rb, tb0, tb1, tb2, tb3) \
    GROUP(A, 75, rc, tc0, tc1, tc2, tc3) \
    { \
        Tile15 *d = 0; \
        u32 n = v.count; \
        Tile15 *it = v.data; \
        if (n) d = it; \
        Call15(&out, g, A, b, d, n); {Tile15 *e=&v.data[v.count]; Tile15 *f=it; while (f != e) f++;} \
    } \
    result = out; }
static inline i32 GetId15(u8 *g) {
    u8 *m = *(u8 **)(g + 168);
    return ((i32 (*)(u8 *))(*(void **)(*(u8 **)m + 20)))(m);
}
void _call_via_r3(void *a, void *b, i32 c, void *d);
static inline void initDesc(Pos15 *loc,i32 arg1,i32 arg2,i32 arg3){
    loc->a = arg1;
    loc->x = arg2;
    loc->y = arg3;
}
static inline void SetPos15(void *arg0, i32 arg1, i32 arg2, i32 arg3)
{
    void *obj4;
    void *p;
    u32 cb;
    Pos15 loc;

    obj4 = arg0;
    p = *(void **)((u8 *)obj4 + 0xA8);
    cb = *(u32 *)p + 0xB4;
    initDesc(&loc,arg1,arg2,arg3);
    _call_via_r3(p, &loc, 1, (void *)*(u32 *)cb);
    D_080D76C0(obj4);
}
i32 _call_via_r1(void**,i32);
static inline void SetAct15(u8 *p,i32 a,i32 b,i32 c,i32 d){void **q=*(void***)(p+168);i32 v=_call_via_r1(q,*(i32*)((u8*)*q+20));D_080D7754(p,a,v,b,c,d);}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void NpcWorldScriptCommands_ops135_RefreshNpcSchedule(u8 *self) {
    u8 *g = *(u8 **)(self + 4);
    i32 next;
    i32 x, y;
    ({

    Vec15 v;
    Tile15 result;
    Rect15 r1; Tile15 t0, t1, t2, t3;
    Rect15 r2; Tile15 t4, t5, t6, t7;
    Rect15 r3; Tile15 t8, t9, t10, t11;
    Tile15 out1;
    Rect15 r4; Tile15 t12, t13, t14, t15;
    Rect15 r5; Tile15 t16, t17, t18, t19;
    Rect15 r6; Tile15 t20, t21, t22, t23;
    Tile15 out2;
    i32 id; { u8 *m = *(u8 **)(g + 168); id = ((i32 (*)(u8 *))(*(void **)(*(u8 **)m + 20)))(m); }
    result.x = 0; result.y = 0;
    if ((u32)(id - 52) <= 255) {
        next = id + 1;
        COLLECT(0, id - 51, r1, t0, t1, t2, t3, r2, t4, t5, t6, t7, r3, t8, t9, t10, t11, out1)
    } else if ((u32)(id - 308) <= 255) {
        next = id + 1;
        COLLECT(1, id - 307, r4, t12, t13, t14, t15, r5, t16, t17, t18, t19, r6, t20, t21, t22, t23, out2)
    } else return;
    switch (D_0809D2D8(*(u8 **)(g + 140) + 11864)) {
    case 0: x = result.x * 16 + 16; y = ((Tile15*)((u8*)&v+(HZ(x)+52)))->y * 16 + 56; break;
    case 1: x = result.x * 16 + 16; y = ((Tile15*)((u8*)&v+(HZ(x)+52)))->y * 16 + 56; break;
    case 2: x = result.x * 16 + 16; y = ((Tile15*)((u8*)&v+(HZ(x)+52)))->y * 16 + 56; break;
    case 3: x = result.x * 16 + 16; y = ((Tile15*)((u8*)&v+(HZ(x)+52)))->y * 16 + 56; break;
    case 4: x = result.x * 16 + 16; y = ((Tile15*)((u8*)&v+(HZ(x)+52)))->y * 16 + 56; break;
    default: return;
    }
    0;
    });
    do{x += 8;}while(0); y += 8;
    SetPos15(g, next, x, y);
    SetAct15(g, 0, x, y, 0);
}
