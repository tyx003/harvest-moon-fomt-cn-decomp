/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_CursorSetActive func_08003EA0
#define SceneContext_GetResourceQueue func_08008928
//MenuCursor_SetActive（菜单光标_写当前/手套）
#include "prelude.h"
#undef EC
#define EC

extern void * SceneContext_GetResourceQueue(void *);

static inline u32 Mask3(volatile u32 *v) { u32 m = 0xFFFFFF00; m &= *v; return m; }

EC void DiaryMenu_CursorSetActive(void *obj, i32 idx, u32 arg2, u32 arg3)
{
    volatile union { struct { u32 lo, hi; } s; u8 b[8]; } tmp;
    u32 y, n, t, v, w, o, c;
    u8 *d2;
    u16 *hp;
    if (idx == 1) idx = 0;
    tmp.s.lo = arg2; tmp.s.hi = arg3;
    y = tmp.b[0] + 8; n = (u8)(y + (idx * 2 + 1) * 8);
    t = Mask3(&tmp.s.lo); t |= n; v = (t << 7) >> 23; w = v + 16; w &= 511; o = w << 16; c = 0xFE00FFFF; c &= t; c |= o; tmp.s.lo = c;
    d2 = (u8 *)SceneContext_GetResourceQueue(obj); hp = (u16 *)&tmp;
    *(u32 *)(d2 + 0x34) = tmp.s.lo; *(u16 *)(d2 + 0x38) = hp[2];
}
