/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_CursorSetStable func_08003E08
#define SceneContext_GetResourceQueue func_08008928
//菜单时候的光标指针，白色手套那个
//放到精灵槽位0~5
//0~5是不会动的那几个光标
//MenuCursor_SetStable可能？
#include "prelude.h"
#undef EC
#define EC

extern void * SceneContext_GetResourceQueue(void *);

EC void DiaryMenu_CursorSetStable(u8 *obj, i32 idx, u32 arg2, u32 arg3)
{
    volatile u32 tmp[2];
    u32 m;
    u32 n;
    u32 b;
    u32 v;
    u32 w;
    u32 o;
    u32 c;
    u32 sel;
    u8 *p;
    u8 *d2;
    u8 *s;
    u32 *r;
    i32 k;

    tmp[0] = arg2;
    tmp[1] = arg3;
    k = ((u8 *)tmp)[0] + 8;
    n = (u8)(k + (idx * 2 + 1) * 8);
    m = 0xFFFFFF00;
    b = (m & *(volatile u32 *)tmp) | n;
    *(volatile u32 *)tmp = b;
    v = (b << 7) >> 23;
    p = obj + 0x84;
    sel = p[idx];
    w = v + 0x80;
    if (sel != 0)
        w = w + 0x40;
    w &= 0x1FF;
    o = w << 16;
    c = (0xFE00FFFF & b) | o;
    *(volatile u32 *)tmp = c;
    if (idx == 1 && *(u32 *)(obj + 0x80) != 1) {
        c = (0xFFFFFCFF & c) | 0x200;
        *(volatile u32 *)tmp = c;
    }
    d2 = (u8 *)SceneContext_GetResourceQueue(obj);
    s = (u8 *)tmp;
    r = (u32 *)(d2 + ((idx & 0x7F) * 8 + 4));
    *r = *(volatile u32 *)s;
    *(u16 *)((u8 *)r + 4) = *(u16 *)(s + 4);
}
