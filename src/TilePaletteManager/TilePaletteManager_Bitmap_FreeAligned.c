/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Bitmap_FreeAligned func_0800784C
#include "prelude.h"

/* 美版 sub_08007858（0x08007858, 46 B）；CN = US - 0xC。 */

void TilePaletteManager_Bitmap_FreeAligned(i32 *arg0, i32 arg1, u32 arg2) {
    i32 v;

    if (arg2 <= 4) {
        v = *arg0 & ~(((1 << (1 << arg2)) - 1) << (arg1 & 0x1F));
        *arg0 = v;
    } else if (arg2 == 5) {
        *arg0 = 0;
    }
}
