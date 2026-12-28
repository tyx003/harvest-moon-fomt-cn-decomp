#define AirborneRecordEntity_GetElevation func_08038100
#include "prelude.h"

// 0x08038100  8 bytes -- leaf getter (i16 at +0x1E)
struct Unk_08038100
{
    STRUCT_PAD(0x00, 0x1E);
    /* +1E */ i16 unk_1E;
};

EC i16 AirborneRecordEntity_GetElevation(Unk_08038100 * self)
{
    return self->unk_1E;
}