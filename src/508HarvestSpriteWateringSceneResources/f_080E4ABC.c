/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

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

M2C_UNK func_08000608(void *);                       /* extern */
M2C_UNK TilePaletteManager_Unresolved_080079F0(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */

void func_080E4ABC(void *arg0, i32 arg1) {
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

    temp_r4 = arg0 + 0x58;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4, M2C_FIELD(temp_r4, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4, 2);
    temp_r4_2 = temp_r4 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_2, M2C_FIELD(temp_r4_2, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_2, 2);
    temp_r4_3 = temp_r4_2 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_3, M2C_FIELD(temp_r4_3, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_3, 2);
    temp_r4_4 = temp_r4_3 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_4, M2C_FIELD(temp_r4_4, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_4, 2);
    temp_r4_5 = temp_r4_4 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_5, M2C_FIELD(temp_r4_5, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_5, 2);
    temp_r4_6 = temp_r4_5 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_6, M2C_FIELD(temp_r4_6, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_6, 2);
    temp_r4_7 = temp_r4_6 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_7, M2C_FIELD(temp_r4_7, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_7, 2);
    temp_r4_8 = temp_r4_7 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_8, M2C_FIELD(temp_r4_8, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_8, 2);
    temp_r4_9 = temp_r4_8 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_9, M2C_FIELD(temp_r4_9, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_9, 2);
    temp_r4_10 = temp_r4_9 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_10, M2C_FIELD(temp_r4_10, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_10, 2);
    temp_r4_11 = temp_r4_10 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_11, M2C_FIELD(temp_r4_11, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_11, 2);
    TilePaletteManager_TilePool_ReleaseHandle(arg0, M2C_FIELD(arg0, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(arg0, 2);
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
