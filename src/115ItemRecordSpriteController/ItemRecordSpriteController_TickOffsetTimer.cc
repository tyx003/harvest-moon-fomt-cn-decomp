#define ItemRecordSpriteController_TickOffsetTimer func_08037CF4
#include "prelude.h"

// 0x08037CF4  20 bytes
struct Unk_08037CF4
{
    STRUCT_PAD(0x00, 0x54);
    /* +54 */ u8 unk_54;
};

EC void ItemRecordSpriteController_TickOffsetTimer(Unk_08037CF4 * self)
{
    if (self->unk_54 != 0)
        self->unk_54--;
}