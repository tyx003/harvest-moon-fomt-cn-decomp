// 0x08038C24 -- 逐字节 MATCH（见 ../NOTES.md）
// 16 B: setter unk_0C->[0x4C]=0x1200000, [0x50]=1

#include "prelude.h"

struct UnkSub_08038C24
{
    STRUCT_PAD(0x00, 0x4C);
    /* +4C */ u32 unk_4C;
    /* +50 */ u8 unk_50;
};

struct UnkSelf_08038C24
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ UnkSub_08038C24 * unk_0C;
};

EC void func_08038C24(UnkSelf_08038C24 * self)
{
    self->unk_0C->unk_4C = 0x1200000;
    self->unk_0C->unk_50 = 1;
}