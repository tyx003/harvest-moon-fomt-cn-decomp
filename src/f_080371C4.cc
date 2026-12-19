#include "prelude.h"

// 0x080371C4 (4 bytes)
// getter: u16 field at self+0x3C.
EC u16 func_080371C4(void * self)
{
    return *(u16 *)((char *)self + 60);
}