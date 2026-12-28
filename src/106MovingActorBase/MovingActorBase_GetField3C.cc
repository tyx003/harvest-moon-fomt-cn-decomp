#define MovingActorBase_GetField3C func_080371C4
#include "prelude.h"

// 0x080371C4 (4 bytes)
// getter: u16 field at self+0x3C.
EC u16 MovingActorBase_GetField3C(void * self)
{
    return *(u16 *)((char *)self + 60);
}