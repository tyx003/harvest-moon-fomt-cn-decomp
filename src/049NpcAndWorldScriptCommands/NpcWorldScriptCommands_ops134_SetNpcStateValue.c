/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops134_SetNpcStateValue func_08015744
#include "prelude.h"
//建议名Mine_EnterFloor（脚本 call 0x134），用 3 组矩形（74/43/75）收集排除点→调生成函数生成该层
typedef struct { i8 x, y; i16 pad; struct { u8 q[3]; } e[0]; } Tile159;
typedef struct { u32 count; Tile159 data[12]; } Vec159;
typedef struct { i16 x, y, x2, y2; struct { u8 q[3]; } e[0]; } Rect159;
i32 *sub_0809CF64(i32 *, i32 *, i32, i32, i32 *, u32);
static inline void push159(Vec159 *v, Tile159 *t) {
    if (v->count <= 11) { Tile159 *p = &v->data[v->count]; if (p) *p = *t; v->count++; }
}
static inline u8 test159(u8 *p, i32 a, i32 b) {
    i32 id = *(u16 *)(p + 4);
    u8 flag[1];
    if (a == 0 && id > 51 && id <= 307) {
        if (b == id - 52) { flag[0] = 1; goto done; }
    } else if (a == 1 && id > 307 && id <= 563) {
        i32 t = id - 308;
        flag[0] = 1;
        if (b == t) goto done;
    }
    flag[0] = 0;
done:
    return flag[0];
}
static inline u8 *Find159(u8 *g, i32 id) {
    u8 *m = *(u8 **)(g + 168);
    return ((u8 *(*)(u8 *, i32))(*(void **)(*(u8 **)m + 64)))(m, id);
}
#define MK(t, a, b) { i32 x = (a) / 8, y = (b) / 8; t.x = x; t.y = y; }
#define GROUP(ID, r, t0, t1, t2, t3) \
    p = Find159(g, ID); \
    if (p && test159(p, a, b)) { \
        { u8 *o20 = *(u8 **)(p + 20); r = ((Rect159 (*)(u8 *))(*(void **)(o20 + 12)))(p); } \
        MK(t0, r.x, r.y); push159(&v, &t0); \
        MK(t1, r.x2, r.y); push159(&v, &t1); \
        MK(t2, r.x, r.y2); push159(&v, &t2); \
        MK(t3, r.x2, r.y2); push159(&v, &t3); \
    }
static inline void Dtor159(Tile159 *first, Tile159 *last) { for (; first != last; first++) {} }
static inline void Call159(u32 *o, u8 *g, i32 a, i32 b, Tile159 *d, u32 n) { sub_0809CF64((i32 *)o, (i32 *)(*(u8 **)(g + 140) + 11864), a, b, (i32 *)d, n); }
void NpcWorldScriptCommands_ops134_SetNpcStateValue(u8 *obj, i32 a, i32 b) {
    Vec159 v;
    Rect159 r1; Tile159 t0, t1, t2, t3;
    Rect159 r2; Tile159 t4, t5, t6, t7;
    Rect159 r3; Tile159 t8, t9, t10, t11;
    u8 *g;
    u8 *p;
    u8 out[3];
    g = *(u8 **)(obj + 4);
    v.count = 0;
    GROUP(74, r1, t0, t1, t2, t3)
    GROUP(43, r2, t4, t5, t6, t7)
    GROUP(75, r3, t8, t9, t10, t11)
    {
        u32 n = v.count;
        Tile159 *d = 0;
        Tile159 *it = v.data;
        Tile159 *end;
        if (n) d = it;
Call159((u32*)out, g, a, b, d, n); {Tile159 *e=&v.data[v.count]; Tile159 *f=it; while (f != e) f++;}
    }
}
