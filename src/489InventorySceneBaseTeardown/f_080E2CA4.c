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

M2C_UNK func_08000608(void *);                       /* extern */
M2C_UNK TilePaletteManager_PalettePool_Release(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_Unresolved_080079F0(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK SceneContext_Destroy(void *, i32);                  /* extern */
M2C_UNK func_08050A98(void *, i32);                  /* extern */
M2C_UNK func_080CDBEC(i32, i32);                     /* extern */
M2C_UNK func_080D30CC(void *, i32, i32);             /* extern */

void func_080E2CA4(void *arg0, i32 arg1) {
    i32 temp_r0;
    void *temp_r1;
    void *temp_r1_2;
    void *temp_r4;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r5;
    void *temp_r5_2;

    temp_r0 = M2C_FIELD(arg0, i32 *, 0x94);
    if (temp_r0 != 0) {
        func_080CDBEC(temp_r0, 3);
    }
    temp_r5 = M2C_FIELD(arg0, void **, 0x90);
    if (temp_r5 != NULL) {
        temp_r4 = temp_r5 + 0x74;
        TilePaletteManager_PalettePool_ReleaseHandle(temp_r4, M2C_FIELD(temp_r4, i32 *, 4));
        TilePaletteManager_PalettePool_Release(temp_r4, 2);
        temp_r4_2 = temp_r4 - 8;
        TilePaletteManager_TilePool_ReleaseHandle(temp_r4_2, M2C_FIELD(temp_r4_2, i32 *, 4));
        TilePaletteManager_Unresolved_080079F0(temp_r4_2, 2);
        M2C_FIELD(temp_r5, i32 *, 4) = (i32)(D_080E4E68);
        func_08000608(temp_r5);
    }
    temp_r5_2 = M2C_FIELD(arg0, void **, 0x8C);
    if (temp_r5_2 != NULL) {
        M2C_FIELD(temp_r5_2, i32 *, 0x24) = (i32)(D_080E4E68);
        temp_r4_3 = temp_r5_2 + 0x1C;
        TilePaletteManager_PalettePool_ReleaseHandle(temp_r4_3, M2C_FIELD(temp_r4_3, i32 *, 4));
        TilePaletteManager_PalettePool_Release(temp_r4_3, 2);
        temp_r4_4 = temp_r4_3 - 8;
        TilePaletteManager_TilePool_ReleaseHandle(temp_r4_4, M2C_FIELD(temp_r4_4, i32 *, 4));
        TilePaletteManager_Unresolved_080079F0(temp_r4_4, 2);
        func_08000608(temp_r5_2);
    }
    func_08050A98(arg0 + 0x80, 2);
    temp_r1 = M2C_FIELD(arg0, void **, 0x7C);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 0x210), i32 *, 8));
    }
    temp_r1_2 = M2C_FIELD(arg0, void **, 0x78);
    if (temp_r1_2 != NULL) {
        func_080D30CC(temp_r1_2, 3, M2C_FIELD(M2C_FIELD(temp_r1_2, void **, 0x210), i32 *, 8));
    }
    M2C_FIELD(arg0, i32 *, 0x10) = (i32)(D_080E4E68);
    SceneContext_Destroy(arg0, arg1);
}
