// 0x080385A0 -- 逐字节 MATCH（见 ../NOTES.md）
// 20 B: 三元式取 unk_10 != 0 的结果（if/else 会变 beq）

#include "prelude.h"

struct UnkSelf_080385A0
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC u32 func_08038E64(void * self);

EC u32 func_080385A0(UnkSelf_080385A0 * self)
{
    return self->unk_10 ? func_08038E64(self->unk_10) : 0;
}
