/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#include "prelude.h"
#include "gbaio.h"

/* 美版 sub_08007CEC（0x08007CEC, 116 B）；CN = US - 0xC。 */

#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))

i32 TilePaletteManager_Unresolved_08007CE0(i32 unused, u32 arg1) {
    u32 *base;
    i32 bit;
    i32 var_r2;
    u32 temp_r0;
    u16 old;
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
            if (((u32)(arg1 << 8) >> 0x10) == M2C_FIELD(ent, u16 *, 4)) {
                var_r2 = 1;
            }
            if (var_r2 != 0) {
                old = M2C_FIELD(ent, u16 *, 2);
                temp_r0 = old + 1;
                M2C_FIELD(ent, u16 *, 2) = temp_r0;
                if (temp_r0 << 0x10) {
                    return arg1;
                }
                M2C_FIELD(ent, u16 *, 2) = old;
            }
        }
    }
    return 0;
}
