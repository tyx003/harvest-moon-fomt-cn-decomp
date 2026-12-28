#define MovingActorBase_ClearFlag40AfterBaseHook func_080371F0
#include "prelude.h"

// 0x080371F0 (20 bytes)
EC void vfunc_14__7AEntity(void * self);

EC void MovingActorBase_ClearFlag40AfterBaseHook(void * self)
{
    vfunc_14__7AEntity(self);

    *(u8 *)((char *)self + 64) = 0;
}