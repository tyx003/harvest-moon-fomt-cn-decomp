#include "prelude.h"

// 0x080377DC (20 bytes: 18 code + 2 alignment)
EC u32 func_080377DC(void * self, u32 dir)
{
    if (dir == 1)
        return 0x8000;
    return 0;
}