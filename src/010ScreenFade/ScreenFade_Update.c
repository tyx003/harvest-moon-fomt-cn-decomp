/* HMcn semantic names: generated ABI aliases */
#define ScreenFade_Update func_080093B4
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 ScreenFade_Update(u8 **arg0) {
    u8 *f = *arg0;
    i32 temp_r7 = ((i16 *)f)[2];
    if (temp_r7 != 0) {
        u16 temp_r4 = ((u16 *)f)[7];
        i32 temp_r0 = *(i32 *)(f + 8);
        u8 *b;
        if (temp_r0 != 0) {
            i32 var_r6 = 0;
            u16 *var_r2;
            i16 *var_r1;
            i32 var_r0;
            i32 temp_r3;
            if (temp_r0 != 1) {
                if (temp_r0 == 2) {
                    var_r6 = 0xC0;
                }
            } else {
                var_r6 = 0x80;
            }
            temp_r3 = *(i32 *)(f + 0);
            if (temp_r3 != 0) {
                var_r2 = (u16 *)temp_r3;
                var_r2 = (u16 *)((u8 *)var_r2 + 0x50);
            } else {
                var_r2 = (u16 *)&REG_BLDCNT;
            }
            *var_r2 = (*var_r2 & 0xFF3F) | var_r6;
            if (temp_r3 != 0) {
                var_r1 = (i16 *)temp_r3;
                var_r1 = (i16 *)((u8 *)var_r1 + 0x54);
            } else {
                var_r1 = (i16 *)&REG_BLDY;
            }
            if ((u32)temp_r4 > 0xFFFEU) {
                var_r0 = 0x10;
            } else if (temp_r4 == 0) {
                var_r0 = 0;
            } else {
                var_r0 = ((u32)(temp_r4 * 0xF) >> 0x10) + 1;
            }
            *var_r1 = var_r0;
        }
        if (*(u8 *)(f + 0xC) != 0) {
            i32 var_r1;
            i16 *var_r0;
            if ((u32)temp_r4 > 0xFFFEU) {
                var_r1 = 0xF;
            } else if (temp_r4 == 0) {
                var_r1 = 0;
            } else {
                var_r1 = ((u32)(temp_r4 * 0xE) >> 0x10) + 1;
            }
            var_r1 = var_r1 | (var_r1 << 4);
            var_r1 = var_r1 | (var_r1 << 8);
            var_r0 = *(i16 **)f;
            if (var_r0 != 0) {
                var_r0 = (i16 *)((u8 *)var_r0 + 0x4C);
            } else {
                var_r0 = (i16 *)&REG_MOSAIC;
            }
            *var_r0 = var_r1;
        }
        if (temp_r7 >= 0) {
            if (temp_r4 == 0xFFFF) {
                goto clr;
            }
        } else {
            if (temp_r4 == 0) {
            clr:
                {
                    u16 z = 0;
                    *(u16 *)(f + 4) = z;
                    return z;
                }
            }
        }
        {
            i32 r = temp_r4 + temp_r7;
            if (r < 0) {
                r = 0;
            } else if (r > 0xFFFF) {
                r = 0xFFFF;
            }
            *(u16 *)(f + 0xE) = r;
        }
        return 1;
    }
    return 0;
}
