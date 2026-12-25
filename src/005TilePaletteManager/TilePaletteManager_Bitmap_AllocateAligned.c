/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Bitmap_AllocateAligned func_080077E4
#include "prelude.h"

/* 美版 sub_080077F0（0x080077F0, 102 B）；CN = US - 0xC。 */

u32 TilePaletteManager_Bitmap_AllocateAligned(u32 *bits, u32 n) {
    u32 value;
    u32 full = 0;
    u32 empty;
    u32 step;
    u32 count;
    u32 mask;

    value = *bits;
    if (value + 1 == 0)
        full = 1;
    if (full)
        return 0x20;

    empty = (value == 0);
    if (empty) {
        *bits |= (1 << (1 << n)) - 1;
        return 0;
    found:
        *bits |= mask;
        return count;
    }

    if (n > 4)
        return 0x20;

    step = 1 << n;
    count = 0;
    mask = (1 << step) - 1;
    do {
        if ((value & mask) == 0)
            goto found;
        count += step;
        mask <<= step;
    } while (mask != 0);

    return 0x20;
}
