// 0x08038C34 -- 逐字节 MATCH（见 ../NOTES.md）
// 24 B: getter unk_0C->[0x50] == 0（必须先取局部指针）

#include "prelude.h"

struct UnkSub_08038C34
{
    STRUCT_PAD(0x00, 0x50);
    /* +50 */ u8 unk_50;
};

struct UnkSelf_08038C34
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ UnkSub_08038C34 * unk_0C;
};

EC bool func_08038C34(UnkSelf_08038C34 * self)
{
    UnkSub_08038C34 * p = self->unk_0C;

    return p->unk_50 == 0;
}