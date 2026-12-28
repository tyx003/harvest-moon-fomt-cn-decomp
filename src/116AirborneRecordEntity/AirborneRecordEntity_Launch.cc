#define AirborneRecordEntity_Launch func_08037E80
#include "prelude.h"

// 0x08037E80  28 bytes
struct Unk_08037E80
{
    STRUCT_PAD(0x00, 0x1C);
    /* +1C */ u32 unk_1C;
    /* +20 */ u32 unk_20;
    /* +24 */ u8 unk_24;
    /* +25 */ u8 unk_25;
};

EC void AirborneRecordEntity_Launch(Unk_08037E80 * self, u8 value)
{
    self->unk_24 = value;
    self->unk_1C = 0x150000;
    self->unk_20 = 0x30000;
    self->unk_25 = 1;
}