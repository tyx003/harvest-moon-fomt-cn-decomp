/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 *D_03000404;

void TilePaletteManager_PalettePool_ReleaseHandle(i32 unused, u32 arg1) {
    u8 *temp_r3;
    u16 *temp_r1;
    i32 var_r2;
    u32 idx;
    u32 idx2;
    u32 var_r0;
    i32 temp_r1_2;
    i32 temp_r0;
    u16 temp_r0_2;
    u32 off;

    temp_r3 = D_03000404;
    if (arg1 != 0) {
        idx = (u32)(arg1 << 0x1C) >> 0x1C;
        idx2 = idx;
        var_r0 = 0;
        if (idx <= 0xFU) {
            temp_r1_2 = *(i32 *)(temp_r3 + 0x44) & (1 << idx);
            var_r0 = (u32)((0 - temp_r1_2) | temp_r1_2) >> 0x1F;
        }
        if (var_r0 != 0) {
            off = idx2 * 4;
            off += 4;
            temp_r1 = (u16 *)(temp_r3 + off);
            var_r2 = 0;
            temp_r0 = *(u16 *)((u8 *)temp_r1 + 2);
            if (((u32)(arg1 << 0xC) >> 0x10) == temp_r0) {
                var_r2 = 1;
            }
            if (var_r2 != 0) {
                temp_r0 = *(u16 *)temp_r1 - 1;
                *(u16 *)temp_r1 = temp_r0;
                temp_r0_2 = temp_r0;
                if (temp_r0_2 == 0) {
                    *(u16 *)((u8 *)temp_r1 + 2) = temp_r0_2;
                    *(u32 *)temp_r1 = *(u32 *)temp_r3;
                    *(u32 *)temp_r3 = (u32)temp_r1;
                    if (idx2 <= 0xFU) {
                        *(i32 *)(temp_r3 + 0x44) &= ~(1 << idx2);
                    }
                    *(u16 *)(temp_r3 + 0x48) -= 1;
                }
            }
        }
    }
}
