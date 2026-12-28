#define MovingActorVtable6658_RefreshPlacement func_08037798
#define MovingActorVtable6658_LookupIdleAnimation func_080377CC
#include "prelude.h"

// 0x08037798 (52 bytes: 50 + 2 alignment)
EC void func_080A1424(void * out);
EC void SetLocation__12AActorEntityRC13ActorLocation(void * self, void * loc);
EC void SetAnim__12AActorEntityUi(void * self, u32 anim);
EC u32 MovingActorVtable6658_LookupIdleAnimation(void * self, u32 i);

EC void MovingActorVtable6658_RefreshPlacement(void * self)
{
    u8 loc[8];

    func_080A1424(loc);
    SetLocation__12AActorEntityRC13ActorLocation(self, loc);

    u32 anim = MovingActorVtable6658_LookupIdleAnimation(self, 0);

    if (*(u16 *)((char *)self + 34) != anim)
        SetAnim__12AActorEntityUi(self, anim);
}