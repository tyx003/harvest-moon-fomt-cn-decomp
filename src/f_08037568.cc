#include "prelude.h"

// 0x08037568 (20 bytes: 18 code + 2 alignment)
EC u32 func_08037568(void * self, u32 dir)
{
    if (dir == 1)
        return 0x8000;
    return 0;
}