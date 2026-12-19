#include "prelude.h"

// CN 0x08035874（28 字节）
//
// 谓词：+0x04 == 0x1D 且 +0x0E（有符号 16 位）<= 55。

struct Unk_08035874
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x0E);
    /* +0E */ i16 unk_0E;
};

EC bool func_08035874(Unk_08035874 * self)
{
    bool ret = false;

    if (self->unk_04 == 0x1D && self->unk_0E <= 55)
        ret = true;

    return ret;
}