#define AirborneRecordEntity_AdvanceFlightAfterBaseHook func_080380B4
#include "prelude.h"

// 0x080380B4  20 bytes -- release child + base update
EC void func_0801FBF4(void * self) asm("vfunc_2C__7AEntityUi");   // AEntity::vfunc_2C
EC void func_08037EA4(void * self);

struct Unk_080380B4
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
};

EC void AirborneRecordEntity_AdvanceFlightAfterBaseHook(Unk_080380B4 * self)
{
    func_0801FBF4(self);
    func_08037EA4(self);
}
