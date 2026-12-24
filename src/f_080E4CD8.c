/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E79DC[];
void TilePaletteManager_PalettePool_ReleaseHandle(void *entry, i32 arg);
void TilePaletteManager_PalettePool_Release(void *entry, i32 flags);
void TilePaletteManager_TilePool_ReleaseHandle(void *entry, i32 arg);
void TilePaletteManager_Unresolved_080079F0(void *entry, i32 flags);
void func_080CA600(void *arg0, i32 arg1);

void func_080E4CD8(u8 *arg0, i32 arg1)
{
    u8 *begin1;
    u8 *end1;
    u8 *begin2;
    u8 *end2;
    u8 *it;
    u8 *cur;
    u8 *end3;

    *(i32 *)(arg0 + 0x210) = (i32)D_080E79DC;

    begin1 = arg0 + 0x2EC;
    if (begin1 != NULL) {
        end1 = arg0 + 0x32C;
        if (begin1 != end1) {
            do {
                end1 -= 8;
                TilePaletteManager_PalettePool_ReleaseHandle(end1, *(i32 *)(end1 + 4));
                TilePaletteManager_PalettePool_Release(end1, 2);
            } while (arg0 + 0x2EC != end1);
        }
    }

    begin2 = arg0 + 0x2AC;
    it = arg0 + 0x218;
    if (begin2 != NULL) {
        end2 = arg0 + 0x2EC;
        if (begin2 != end2) {
            do {
                end2 -= 8;
                TilePaletteManager_TilePool_ReleaseHandle(end2, *(i32 *)(end2 + 4));
                TilePaletteManager_Unresolved_080079F0(end2, 2);
            } while (arg0 + 0x2AC != end2);
        }
    }

    end1 = arg0 + 0x2A4;
    TilePaletteManager_PalettePool_ReleaseHandle(end1, *(i32 *)(end1 + 4));
    TilePaletteManager_PalettePool_Release(end1, 2);
    end1 = arg0 + 0x29C;
    TilePaletteManager_TilePool_ReleaseHandle(end1, *(i32 *)(end1 + 4));
    TilePaletteManager_Unresolved_080079F0(end1, 2);

    end3 = arg0 + 0x214;
    end3 += *(i32 *)end3 * 12 + 4;
    cur = it;
    if (cur != end3) {
        do {
            cur += 12;
        } while (cur != end3);
    }

    func_080CA600(arg0, arg1);
}
