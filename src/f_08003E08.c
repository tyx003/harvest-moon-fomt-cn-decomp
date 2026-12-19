// 0x08003E08 —— 菜单位域写入 A（cn_fill_011 第 6 函数），中文版
// 来源：美版 src/sub_08003E04.c（美版 0x08003E04，152B 同长）
// 映射：GetSceneResQueue->func_08008928
#include "prelude.h"
#undef EC
#define EC

extern void * func_08008928(void *);

EC void func_08003E08(u8 *obj, i32 idx, u32 arg2, u32 arg3)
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
    d2 = (u8 *)func_08008928(obj);
    s = (u8 *)tmp;
    r = (u32 *)(d2 + ((idx & 0x7F) * 8 + 4));
    *r = *(volatile u32 *)s;
    *(u16 *)((u8 *)r + 4) = *(u16 *)(s + 4);
}
