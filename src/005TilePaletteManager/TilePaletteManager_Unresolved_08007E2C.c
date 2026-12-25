/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_08007E2C func_08007E2C
#include "prelude.h"
#include "gbaio.h"

/* 美版 sub_08007E38（0x08007E38, 102 B）；CN = US - 0xC。 */

u16 TilePaletteManager_Unresolved_08007E2C(i32 unused, u32 arg1) {
    u32 *base;
    i32 bit;
    i32 var_r2;
    u32 idx;
    u32 var_r0;
    u8 *ent;
    u8 *tbl;
    u32 tmp;

    base = *(u32 **)(MEM_IWRAM + 0x408);
    if (arg1 != 0) {
        tmp = arg1;
        idx = *(u8 *)&tmp;
        var_r0 = 0;
        if (idx <= 0xFFU) {
            bit = *(u32 *)((u8 *)base + ((idx >> 5) << 2)) & (1 << (idx & 0x1F));
            var_r0 = (u32)((0 - bit) | bit) >> 0x1F;
        }
        if (var_r0 != 0) {
            tbl = (u8 *)base + 0x20;
            ent = tbl + ((idx * 8) + 4);
            var_r2 = 0;
            if (((u32)(arg1 << 8) >> 0x10) == *(u16 *)(ent + 4)) {
                var_r2 = 1;
            }
            if (var_r2 != 0) {
                return *(u16 *)(ent + 2);
            }
        }
    }
    return 0;
}
