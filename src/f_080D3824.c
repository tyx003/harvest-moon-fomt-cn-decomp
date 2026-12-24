/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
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

M2C_UNK TilePaletteManager_PalettePool_Release(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_Unresolved_080079F0(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK SceneContext_Destroy(void *, i32);                  /* extern */
M2C_UNK func_08050A98(void *, i32);                  /* extern */
M2C_UNK func_080D30CC(void **, i32, i32);            /* extern */

void func_080D3824(void *arg0, i32 arg1) {
    void **temp_r1;
    void *temp_r4;
    void *temp_r4_2;

    temp_r4 = arg0 + 0x54;
    TilePaletteManager_PalettePool_ReleaseHandle(temp_r4, M2C_FIELD(temp_r4, i32 *, 4));
    TilePaletteManager_PalettePool_Release(temp_r4, 2);
    temp_r4_2 = temp_r4 - 8;
    TilePaletteManager_TilePool_ReleaseHandle(temp_r4_2, M2C_FIELD(temp_r4_2, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(temp_r4_2, 2);
    M2C_FIELD(arg0, i32 *, 0x1C) = (i32)(D_080E4E68);
    func_08050A98(arg0 + 0x10, 2);
    temp_r1 = M2C_FIELD(arg0, void ***, 0xC);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(*temp_r1, i32 *, 8));
    }
    SceneContext_Destroy(arg0, arg1);
}
