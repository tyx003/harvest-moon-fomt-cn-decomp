#define EggEntity_Construct func_08037A58
#define EggEntity_GetPointBounds func_08037A70
#include "prelude.h"

// 0x08037A58 (44 bytes) -- the ROM symbol covers TWO bodies:
//   +0x00  ctor wrapper (20 bytes + 4-byte literal pool)
//   +0x18  a second, symbol-less body (EggEntity_GetPointBounds, 20 bytes)
// Both must be emitted, in this order, for the symbol to be byte-exact.
EC void __7AEntityP10GameObjectRC8Location(void * self, void * go, void * loc);

EC void * EggEntity_Construct(void * self, void * go, void * loc)
{
    __7AEntityP10GameObjectRC8Location(self, go, loc);
    *(void **)((char *)self + 20) = (void *)0x080E6884;
    return self;
}

EC void EggEntity_GetPointBounds(void * out, u8 * loc)
{
    i32 x = *(i16 *)(loc + 10);
    i32 y = *(i16 *)(loc + 14);

    *(i16 *)((char *)out + 0) = x;
    *(i16 *)((char *)out + 2) = y + 1;
    *(i16 *)((char *)out + 4) = x;
    *(i16 *)((char *)out + 6) = y + 1;
}
