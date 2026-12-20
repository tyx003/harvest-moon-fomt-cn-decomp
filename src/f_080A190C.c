#include "prelude.h"
#undef EC

extern u32 func_080A18E0(i32 unused, u32 slot, u32 season);

/* Test the spawn flag of wild-forage slot `slot` for `season` in the save
 * bitfield `bits` (saveData+0x34C8). func_080A18E0 maps (slot, season) to the
 * bit index; the compiler passes our arguments straight through to it. */
i32 func_080A190C(u8 *bits, u32 slot, u32 season) {
    u32 n = func_080A18E0((i32)bits, slot, season);
    return ((*(bits + (n >> 3))) >> (n & 7)) & 1;
}
