// 0x08038580 -- 逐字节 MATCH（见 ../NOTES.md）
// 16 B: void release(); 无条件转调 func_08038C4C(unk_10)

#include "prelude.h"

struct UnkSelf_08038580
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC void func_08038C4C(void * self);

EC void func_08038580(UnkSelf_08038580 * self)
{
    if (self->unk_10)
        func_08038C4C(self->unk_10);
}
