#define MovingActorBase_GetBounds func_08037204
#include "prelude.h"

// CN 0x08037204（34 字节 + 2 字节对齐填充）——「从源对象算出命中框」。
//
// 返回一个 8 字节的矩形（x1, y1, x2, y2 各 i16）。agbcc 对 8 字节结构体返回值
// 走隐藏指针（r0 = 返回槽），所以正文直接往 [r0+0..6] 写；也正因为 r0/r1 在
// 尾声都算活，尾声是 `pop {r4}; pop {r2}; bx r2`（不是常见的 pop {r0}/{r1}）。
// 同型函数在 ROM 里还有 0x08037C64 / 0x080380E0，那两处源码已确认是返回 Box。
//
// 源矩形中心在 +0x0A / +0x0E（有符号 16 位），偏移量全是常数，所以：
//   movs r3,#10; ldrsh r2,[r1,r3]; movs r4,#14; ldrsh r3,[r1,r4]
// 注意 i16 字段必须先用 i32 承接，否则 gcc 会退化成 ldrh + lsls/asrs。

struct Unk_08037204
{
    STRUCT_PAD(0x00, 0x0A);
    /* +0A */ i16 unk_0A;
    STRUCT_PAD(0x0C, 0x0E);
    /* +0E */ i16 unk_0E;
};

struct Box_08037204
{
    Box_08037204() {}

    // 赋值写在函数体里（不是成员初始化表），gcc 才会边算边写回返回槽。
    Box_08037204(Unk_08037204 const & src)
    {
        i32 x = src.unk_0A;
        i32 y = src.unk_0E;

        x1 = x - 7;
        y1 = y - 9;
        x2 = x + 7;
        y2 = y + 5;
    }

    /* +00 */ i16 x1, y1;
    /* +04 */ i16 x2, y2;
};

EC Box_08037204 MovingActorBase_GetBounds(Unk_08037204 const & src)
{
    return Box_08037204(src);
}
