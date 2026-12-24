/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#include "prelude.h"

/* 美版 HandleToIndex（0x080074D4, 80 B）；CN = US - 0xC。 */

extern u8 *D_03000404;

i32 TilePaletteManager_PalettePool_HandleToIndex(i32 unused, u32 arg1) {
    u32 temp_r4;
    i32 var_r2;
    u32 idx;
    u32 idx2;
    u32 var_r0;
    u16 *temp_r1;
    i32 temp_r1_2;
    i32 result;

    temp_r4 = (u32)D_03000404;
    if (arg1 != 0) {
        idx = (u32)(arg1 << 0x1C) >> 0x1C;
        idx2 = idx;
        var_r0 = 0;
        if (idx <= 0xFU) {
            temp_r1_2 = *(i32 *)(temp_r4 + 0x44) & (1 << idx);
            var_r0 = (u32)((0 - temp_r1_2) | temp_r1_2) >> 0x1F;
        }
        if (var_r0 != 0) {
            temp_r1 = (u16 *)((idx2 * 4) + temp_r4);
            var_r2 = 0;
            if (((u32)(arg1 << 0xC) >> 0x10) == *(u16 *)((u8 *)temp_r1 + 6)) {
                var_r2 = 1;
            }
            result = idx2;
            if (var_r2 != 0)
                goto block_8;
        }
    }
    result = -1;
block_8:
    return result;
}
