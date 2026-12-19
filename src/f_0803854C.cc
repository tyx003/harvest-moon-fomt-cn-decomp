#include "prelude.h"

// 0x0803854C  16 bytes
EC void func_08038B84(void * arg);

struct Unk_0803854C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC void func_0803854C(Unk_0803854C * self)
{
    if (self->unk_10 != nullptr)
        func_08038B84(self->unk_10);
}
