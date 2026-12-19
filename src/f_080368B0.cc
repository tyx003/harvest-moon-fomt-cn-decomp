#include "prelude.h"

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * owner, u32 a, u32 b, u32 c, u32 d, u32 e,
                        bool f);

EC void func_08036848(void * self);

// 0x080368B0: run the update once, then allocate (0x8C bytes) and construct.
EC void * func_080368B0(void * self)
{
    func_08036848(self);

    return func_08032250(__builtin_new(0x8C), self, 5, 0x1B, 1, 0, 0, false);
}