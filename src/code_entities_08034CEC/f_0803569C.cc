#include "prelude.h"

// CN 0x0803569C（56 字节）
//
// ANpcEntity 家族的一个「状态字」设置器：先比 +0x44，值相同就直接返回；
// 不同就存进去，然后问一次虚函数（+0x14 指向的对象的 +0x28 槽），
// 只有「+0x22 之前等于旧值、现在不等于新值」时，才把新值交给
// AActorEntity::SetAnim（0x08031F44）去改动画。

struct Unk_0803569C_14
{
    STRUCT_PAD(0x00, 0x28);
    /* +28 */ void * unk_28;
};

struct Unk_0803569C
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ Unk_0803569C_14 * unk_14;
    STRUCT_PAD(0x18, 0x22);
    /* +22 */ u16 unk_22;
    STRUCT_PAD(0x24, 0x44);
    /* +44 */ u16 unk_44;
};

EC bool func_080D30C8(void * obj, void * fn); // bx r1：以 r0 为 this 调 fn
EC void func_08031F44(void * self, u32 anim);  // AActorEntity::SetAnim

EC void func_0803569C(Unk_0803569C * self, u32 value)
{
    u16 old = self->unk_44;

    if (value == old)
        return;

    self->unk_44 = value;

    if (func_080D30C8(self, self->unk_14->unk_28))
        return;

    if (self->unk_22 == old && self->unk_22 != value)
        func_08031F44(self, value);
}