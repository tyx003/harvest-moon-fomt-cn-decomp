#define AirborneRecordEntity_SetLinkedPose func_08038108
#include "prelude.h"

// 0x08038108  36 bytes
EC void func_0803812C(void * entity, u32 anim, u32 facing);

struct Unk_08038108
{
    STRUCT_PAD(0x00, 0x08);
    /* +08 */ i32 x_q16;
    /* +0C */ i32 y_q16;
    STRUCT_PAD(0x10, 0x26);
    /* +26 */ u8 unk_26;
};

EC void AirborneRecordEntity_SetLinkedPose(Unk_08038108 * self, i32 x, i32 y, u32 anim, u32 facing)
{
    self->unk_26 = 1;
    self->x_q16 = x;
    self->y_q16 = y;

    func_0803812C(self, anim, facing);
}
