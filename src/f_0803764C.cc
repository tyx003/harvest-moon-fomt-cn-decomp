#include "prelude.h"

// 0x0803764C (52 bytes: 50 + 2 alignment)
EC void func_080A13C4(void * out);
EC void SetLocation__12AActorEntityRC13ActorLocation(void * self, void * loc);
EC void SetAnim__12AActorEntityUi(void * self, u32 anim);
EC u32 func_08037680(void * self, u32 i);

EC void func_0803764C(void * self)
{
    u8 loc[8];

    func_080A13C4(loc);
    SetLocation__12AActorEntityRC13ActorLocation(self, loc);

    u32 anim = func_08037680(self, 0);

    if (*(u16 *)((char *)self + 34) != anim)
        SetAnim__12AActorEntityUi(self, anim);
}