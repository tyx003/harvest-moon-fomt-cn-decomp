#include "prelude.h"

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * owner, u32 a, u32 b, u32 c, u32 d, u32 e,
                        bool f);

// 0x08036914: allocate (0x8C bytes) and construct through func_08032250.
EC void * func_08036914(void * self)
{
    return func_08032250(__builtin_new(0x8C), self, 4, 0x1B, 1, 2, 0, false);
}