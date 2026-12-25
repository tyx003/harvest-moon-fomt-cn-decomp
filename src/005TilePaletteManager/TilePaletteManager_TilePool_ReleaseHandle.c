/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_080080A8 func_080080A8
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void TilePaletteManager_Unresolved_080080A8(void *arg0, u32 arg1, u32 arg2);

void TilePaletteManager_TilePool_ReleaseHandle(i32 unused, u32 arg1) {
    u32 *base;
    i32 bit;
    i32 var_r1;
    i32 n;
    u16 t;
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
            var_r1 = 0;
            if (((u32)(arg1 << 8) >> 0x10) == *(u16 *)(ent + 4)) {
                var_r1 = 1;
            }
            if (var_r1 != 0) {
                n = *(u16 *)(ent + 2) - 1;
                *(u16 *)(ent + 2) = n;
                t = n;
                if (t == 0) {
                    TilePaletteManager_Unresolved_080080A8((u8 *)base + 0x824, (u32)(*(u16 *)ent << 0x16) >> 0x16, (u32)(*(u8 *)(ent + 1) << 0x1A) >> 0x1C);
                    *(u16 *)(ent + 4) = t;
                    *(u32 *)ent = *(u32 *)((u8 *)base + 0x20);
                    *(u32 *)((u8 *)base + 0x20) = (u32)ent;
                    if (idx <= 0xFFU) {
                        *(u32 *)((u8 *)base + ((idx >> 5) << 2)) &= ~(1 << (idx & 0x1F));
                    }
                    *(u16 *)((u8 *)base + 0x920) -= 1;
                }
            }
        }
    }
}
