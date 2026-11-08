// 0x08039B2C -- 逐字节 MATCH（见 ../NOTES.md）
// 16 B: getter ->unk_34->[0x0C] != 4

#include "prelude.h"

struct UnkSub_08039B2C
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ u32 unk_0C;
};

struct UnkSelf_08039B2C
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ UnkSub_08039B2C * unk_34;
};

EC bool func_08039B2C(UnkSelf_08039B2C * self)
{
    return self->unk_34->unk_0C != 4;
}