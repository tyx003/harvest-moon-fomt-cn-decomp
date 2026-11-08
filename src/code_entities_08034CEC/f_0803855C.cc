#include "prelude.h"

// 0x0803855C  16 bytes
EC void func_08038C24(void * arg);

struct Unk_0803855C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC void func_0803855C(Unk_0803855C * self)
{
    if (self->unk_10 != nullptr)
        func_08038C24(self->unk_10);
}
