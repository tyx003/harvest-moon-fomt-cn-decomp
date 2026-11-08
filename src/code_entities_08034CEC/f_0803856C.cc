#include "prelude.h"

// 0x0803856C  20 bytes
EC u32 func_08038C34(void * arg);

struct Unk_0803856C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC u32 func_0803856C(Unk_0803856C * self)
{
    if (self->unk_10 != nullptr)
        return func_08038C34(self->unk_10);

    return 1;
}
