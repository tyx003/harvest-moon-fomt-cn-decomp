#define MovingActorBase_ResetMotionCountdown func_080371C8
#include "prelude.h"

// 0x080371C8 (40 bytes: 38 + 2 alignment)
EC void vfunc_10__7AEntity(void * self);

EC void MovingActorBase_ResetMotionCountdown(void * self)
{
    if (*(u8 *)((char *)self + 64) == 0)
        (*(void (**)(void *))(*(u32 *)((char *)self + 20) + 60))(self);

    *(u16 *)((char *)self + 62) = 0;

    vfunc_10__7AEntity(self);
}