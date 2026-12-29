/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);                      /* extern */
M2C_UNK TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */

void func_080C0EF4(i32 arg0) {
    void *temp_r4;
    void *temp_r4_10;
    void *temp_r4_11;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r4_7;
    void *temp_r4_8;
    void *temp_r4_9;
    void *temp_r5;

    temp_r4 = (void *)(arg0 + 0x83C);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4, M2C_FIELD(temp_r4, i32 *, 4));
    M2C_FIELD(temp_r4, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4, 3);
    temp_r4_2 = (void *)(arg0 + 0x844);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_2, M2C_FIELD(temp_r4_2, i32 *, 4));
    M2C_FIELD(temp_r4_2, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_2, 6);
    temp_r4_3 = (void *)(arg0 + 0x84C);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_3, M2C_FIELD(temp_r4_3, i32 *, 4));
    M2C_FIELD(temp_r4_3, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_3, 3);
    temp_r4_4 = (void *)(arg0 + 0x854);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_4, M2C_FIELD(temp_r4_4, i32 *, 4));
    M2C_FIELD(temp_r4_4, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_4, 2);
    temp_r4_5 = (void *)(arg0 + 0x85C);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_5, M2C_FIELD(temp_r4_5, i32 *, 4));
    M2C_FIELD(temp_r4_5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_5, 2);
    temp_r4_6 = (void *)(arg0 + 0x864);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_6, M2C_FIELD(temp_r4_6, i32 *, 4));
    M2C_FIELD(temp_r4_6, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_6, 5);
    temp_r4_7 = (void *)(arg0 + 0x86C);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_7, M2C_FIELD(temp_r4_7, i32 *, 4));
    M2C_FIELD(temp_r4_7, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_7, 2);
    temp_r4_8 = (void *)(arg0 + 0x87C);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_8, M2C_FIELD(temp_r4_8, i32 *, 4));
    M2C_FIELD(temp_r4_8, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_8, 3);
    temp_r4_9 = (void *)(arg0 + 0x884);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_9, M2C_FIELD(temp_r4_9, i32 *, 4));
    M2C_FIELD(temp_r4_9, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_9, 2);
    temp_r4_10 = (void *)(arg0 + 0x874);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_10, M2C_FIELD(temp_r4_10, i32 *, 4));
    M2C_FIELD(temp_r4_10, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_10, 6);
    temp_r4_11 = (void *)(arg0 + 0x88C);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_11, M2C_FIELD(temp_r4_11, i32 *, 4));
    M2C_FIELD(temp_r4_11, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_11, 5);
    temp_r5 = (void *)(arg0 + 0x894);
    TilePaletteManager_TilePool_ReleaseHandle(temp_r5, M2C_FIELD(temp_r5, i32 *, 4));
    M2C_FIELD(temp_r5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5, 3);
}
