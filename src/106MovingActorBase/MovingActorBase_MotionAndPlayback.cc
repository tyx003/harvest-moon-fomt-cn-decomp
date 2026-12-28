#define MovingActorBase_SetSpeedAlongFacing func_08036E2C
#define MovingActorBase_IsControllerPlaybackFinished func_08036E6C
#include "prelude.h"

// CN 0x08036E2C（128 字节）——一个切片里两个函数：
//   0x08036E2C  62 字节  按方向（+0x20 的 u8）把速度拆成 (dx, dy) 存到 +0x18/+0x1C
//   （2 字节 .align 填充 00 00）
//   0x08036E6C  62 字节  一个"能不能通行"的谓词，返回 bool
//   （2 字节 .align 填充 00 00）
//
// 技巧记录：
//   * 0x20 的 u8 必须先落到局部量 `dir`，switch 才会生成
//     `adds r2, r0, #0` 这份副本（比较树后半段用 r2 而不是 r0）。
//   * `i32 dx = 0; i32 dy = 0;` 一定要写在 `u8 dir = ...` 之前，
//     否则两条 `movs r4/r5, #0` 会排到 ldrb 之后。
//   * 0x08036E6C 的 `return true` 写在 if 块**之后**（而不是提前 return），
//     gcc 才会把 `movs r0, #1` 排到函数尾部共用。

struct Unk_08036E2C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
    STRUCT_PAD(0x14, 0x18);
    /* +18 */ i32 unk_18;
    /* +1C */ i32 unk_1C;
    /* +20 */ u8 unk_20;
};

EC bool func_0805E5D8(void * obj);

EC void MovingActorBase_SetSpeedAlongFacing(Unk_08036E2C * self, i32 v)
{
    i32 dx = 0;
    i32 dy = 0;
    u8 dir = self->unk_20;

    switch (dir)
    {
    case 0:
        dy = v;
        break;

    case 1:
        dy = -v;
        break;

    case 2:
        dx = -v;
        break;

    case 3:
        dx = v;
        break;
    }

    self->unk_18 = dx;
    self->unk_1C = dy;
}

EC bool MovingActorBase_IsControllerPlaybackFinished(Unk_08036E2C * self)
{
    u8 * p = (u8 *)self->unk_10;

    if (p != 0)
    {
        bool result = false;
        u8 * q = p + 48;

        bool cond = *(u16 *)(q + 14) != 0 && *(i16 *)(q + 16) != 0;

        if (!cond || (u8)func_0805E5D8(q) != 0)
            result = true;

        return result;
    }

    return true;
}
