#include "prelude.h"

// CN 0x080356D4（56 字节）——与 0x0803569C 同构，只有字段偏移不同（+0x46）。

struct Unk_080356D4_14
{
    STRUCT_PAD(0x00, 0x28);
    /* +28 */ void * unk_28;
};

struct Unk_080356D4
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ Unk_080356D4_14 * unk_14;
    STRUCT_PAD(0x18, 0x22);
    /* +22 */ u16 unk_22;
    STRUCT_PAD(0x24, 0x46);
    /* +46 */ u16 unk_46;
};

EC bool func_080D30C8(void * obj, void * fn);
EC void func_08031F44(void * self, u32 anim);

EC void func_080356D4(Unk_080356D4 * self, u32 value)
{
    u16 old = self->unk_46;

    if (value == old)
        return;

    self->unk_46 = value;

    if (func_080D30C8(self, self->unk_14->unk_28))
        return;

    if (self->unk_22 == old && self->unk_22 != value)
        func_08031F44(self, value);
}