#include "prelude.h"

// 0x08037E9C  8 bytes -- leaf getter
struct Unk_08037E9C
{
    STRUCT_PAD(0x00, 0x25);
    /* +25 */ u8 unk_25;
};

EC u8 func_08037E9C(Unk_08037E9C * self)
{
    return self->unk_25;
}