#define MovingActorBase_ApplyClampedMotion func_08036EAC
#include "prelude.h"

// CN 0x08036EAC（300 字节）——把「位置 + 尺寸」（16.16 定点）算成另一角，再按
// 传入对象给出的四个边界做一次夹紧，最后写回 +0x08/+0x0C。
//
// 结构：
//   x1 = self->+08; y1 = self->+0C; x2 = x1 + self->+18; y2 = y1 + self->+1C;
//   sx = x1 >> 16; sy = y1 >> 16; dy = (y2 >> 16) - sy; dx = (x2 >> 16) - sx;
//   dy > 0 且 dy > G0(arg) → y2 = (sy + G0(arg)) << 16
//   dy < 0 且 dy < G1(arg) → y2 = (sy + G1(arg)) << 16
//   dx < 0 且 dx < G2(arg) → x2 = (sx + G2(arg)) << 16
//   dx > 0 且 dx > G3(arg) → x2 = (sx + G3(arg)) << 16
//
// 技巧：
//   * G0..G3 是「读一次 → 超过阈值就先调用刷新函数 → 再读一次」的内联 getter；
//     写成 `i32 a = p->x; if (a > p->lim) { f(p); return p->x; } return a;`
//     才会出现 `ldr r1,[r4,#n]; ldr r0,[r4,#28]; cmp/cmn; ...; bl`。
//   * 阈值 0x080AB308 / 0x080AB380 两处的判断是 `a < -lim`（生成 `cmn`），
//     写成 `a + lim < 0` 会变成 `adds; cmp`，差 2 字节。
//   * dy 必须先于 dx 计算（源码里 dy 的声明在前），否则前 0x34 字节的调度不同。

struct Unk_08036EAC
{
    STRUCT_PAD(0x00, 0x08);
    /* +08 */ i32 unk_08;
    /* +0C */ i32 unk_0C;
    STRUCT_PAD(0x10, 0x18);
    /* +18 */ i32 unk_18;
    /* +1C */ i32 unk_1C;
};

struct Arg_08036EAC
{
    /* +00 */ i32 unk_00;
    /* +04 */ i32 unk_04;
    /* +08 */ i32 unk_08;
    /* +0C */ i32 unk_0C;
    STRUCT_PAD(0x10, 0x28);
    /* +28 */ i32 unk_28;
};

EC void func_080AB294(Arg_08036EAC * p);
EC void func_080AB308(Arg_08036EAC * p);
EC void func_080AB380(Arg_08036EAC * p);
EC void func_080AB3FC(Arg_08036EAC * p);

static inline i32 G0(Arg_08036EAC * p)
{
    i32 a = p->unk_00;
    if (a > p->unk_28)
    {
        func_080AB294(p);
        return p->unk_00;
    }
    return a;
}

static inline i32 G1(Arg_08036EAC * p)
{
    i32 a = p->unk_04;
    if (a < -p->unk_28)
    {
        func_080AB308(p);
        return p->unk_04;
    }
    return a;
}

static inline i32 G2(Arg_08036EAC * p)
{
    i32 a = p->unk_08;
    if (a < -p->unk_28)
    {
        func_080AB380(p);
        return p->unk_08;
    }
    return a;
}

static inline i32 G3(Arg_08036EAC * p)
{
    i32 a = p->unk_0C;
    if (a > p->unk_28)
    {
        func_080AB3FC(p);
        return p->unk_0C;
    }
    return a;
}

EC void MovingActorBase_ApplyClampedMotion(Unk_08036EAC * self, Arg_08036EAC * arg)
{
    i32 x1 = self->unk_08;
    i32 y1 = self->unk_0C;
    i32 x2 = x1 + self->unk_18;
    i32 y2 = y1 + self->unk_1C;

    i32 sx = x1 >> 16;
    i32 sy = y1 >> 16;

    i32 dy = (y2 >> 16) - sy;
    i32 dx = (x2 >> 16) - sx;

    if (dy > 0)
    {
        if (dy > G0(arg))
            y2 = (sy + G0(arg)) << 16;
    }

    if (dy < 0)
    {
        if (dy < G1(arg))
            y2 = (sy + G1(arg)) << 16;
    }

    if (dx < 0)
    {
        if (dx < G2(arg))
            x2 = (sx + G2(arg)) << 16;
    }

    if (dx > 0)
    {
        if (dx > G3(arg))
            x2 = (sx + G3(arg)) << 16;
    }

    self->unk_08 = x2;
    self->unk_0C = y2;
}
