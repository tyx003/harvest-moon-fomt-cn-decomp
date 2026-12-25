/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 TilePaletteManager_TilePool_ResolveHandle(i32 unused, u32 arg1) {
    u32 *base;
    u32 idx;
    u32 var_r0;
    u32 bit;
    u8 *ent;
    u8 *tbl;
    i32 var_r2;
    u32 tmp;

    base = *(u32 **)(MEM_IWRAM + 0x408);
    if (arg1 != 0) {
        tmp = arg1;
        idx = *(u8 *)&tmp;
        var_r0 = 0;
        if (idx <= 0xFFU) {
            bit = *(u32 *)((u8 *)base + ((idx >> 5) << 2)) & (1U << (idx & 0x1F));
            var_r0 = (((0U - bit) | bit)) >> 31;
        }
        if (var_r0 != 0) {
            tbl = (u8 *)base + 0x20;
            ent = tbl + (idx * 8 + 4);
            var_r2 = 0;
            if (((arg1 << 8) >> 16) == *(u16 *)(ent + 4)) {
                var_r2 = 1;
            }
            if (var_r2 != 0) {
                return (u32)(*(u16 *)ent << 0x16) >> 0x16;
            }
        }
    }
    return (u32)-1;
}
