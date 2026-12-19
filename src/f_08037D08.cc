#include "prelude.h"

// 0x08037D08  8 bytes -- leaf setter
struct Unk_08037D08
{
    STRUCT_PAD(0x00, 0x54);
    /* +54 */ u8 unk_54;
};

EC void func_08037D08(Unk_08037D08 * self)
{
    self->unk_54 = 10;
}