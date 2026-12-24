/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_RetainHandle func_08007464
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))

i32 TilePaletteManager_PalettePool_RetainHandle(i32 unused, u32 arg1) {
    void *temp_r2;
    i32 temp_r1_2;
    i32 var_r2;
    u32 temp_r0;
    u16 temp_r2_2;
    u32 temp_r1;
    u32 idx2;
    u32 var_r0;
    void *temp_r1_3;

    temp_r2 = *(void **)(MEM_IWRAM + 0x404);
    if (arg1 != 0) {
        temp_r1 = (u32) (arg1 << 0x1C) >> 0x1C;
        idx2 = temp_r1;
        var_r0 = 0;
        if (temp_r1 <= 0xFU) {
            temp_r1_2 = M2C_FIELD(temp_r2, i32 *, 0x44) & (1 << temp_r1);
            var_r0 = (u32) ((0 - temp_r1_2) | temp_r1_2) >> 0x1F;
        }
        if (var_r0 != 0) {
            temp_r1_3 = temp_r2 + ((idx2 * 4) + 4);
            var_r2 = 0;
            if (((u32) (arg1 << 0xC) >> 0x10) == M2C_FIELD(temp_r1_3, u16 *, 2)) {
                var_r2 = 1;
            }
            if (var_r2 != 0) {
                temp_r2_2 = M2C_FIELD(temp_r1_3, u16 *, 0);
                temp_r0 = temp_r2_2 + 1;
                M2C_FIELD(temp_r1_3, u16 *, 0) = temp_r0;
                if (temp_r0 << 0x10) {
                    return arg1;
                }
                M2C_FIELD(temp_r1_3, u16 *, 0) = temp_r2_2;
                goto block_10;
            }
            goto block_10;
        }
        goto block_10;
    }
block_10:
    return 0;
}
