#include "prelude.h"

// 0x08038534  24 bytes -- factory: new(0x18) + ctor func_080385B4
EC void * __builtin_new(u32 size);

EC void * func_080385B4(void * self, void * owner);

EC void * func_08038534(void * owner)
{
    return func_080385B4(__builtin_new(0x18), owner);
}
