/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_GetHandleRefCount func_08007518
#include "prelude.h"

/* 美版 sub_08007524（0x08007524, 84 B）；CN = US - 0xC。 */

extern u8 *D_03000404;

u16 TilePaletteManager_PalettePool_GetHandleRefCount(i32 unused, u32 arg1) {
    u8 *temp_r3;
    i32 var_r3;
    u32 idx;
    u32 idx2;
    u32 var_r0;
    u8 *temp_r1;
    i32 temp_r1_3;

    temp_r3 = D_03000404;
    if (arg1 != 0) {
        idx = (u32)(arg1 << 0x1C) >> 0x1C;
        idx2 = idx;
        var_r0 = 0;
        if (idx <= 0xFU) {
            temp_r1_3 = *(i32 *)(temp_r3 + 0x44) & (1 << idx);
            var_r0 = (u32)((0 - temp_r1_3) | temp_r1_3) >> 0x1F;
        }
        if (var_r0 != 0) {
            temp_r1 = temp_r3 + ((idx2 * 4) + 4);
            var_r3 = 0;
            if (((u32)(arg1 << 0xC) >> 0x10) == *(u16 *)(temp_r1 + 2))
                var_r3 = 1;
            if (var_r3 != 0)
                return *(u16 *)temp_r1;
            goto block_8;
        }
        goto block_8;
    }
block_8:
    return 0U;
}
