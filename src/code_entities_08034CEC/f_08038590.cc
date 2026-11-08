// 0x08038590 -- 逐字节 MATCH（见 ../NOTES.md）
// 16 B: void release(); 无条件转调 func_08038C74(unk_10)

#include "prelude.h"

struct UnkSelf_08038590
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC void func_08038C74(void * self);

EC void func_08038590(UnkSelf_08038590 * self)
{
    if (self->unk_10)
        func_08038C74(self->unk_10);
}
