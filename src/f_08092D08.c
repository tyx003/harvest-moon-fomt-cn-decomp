/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SoundManager_Unresolved_08008B5C func_08008B5C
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

i32 func_080005D4(i32);                              /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK SceneContext_Construct();                             /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
M2C_UNK func_08050A4C(void *, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
M2C_UNK func_08093D10(i32);                          /* extern */
i32 func_08094280(i32, i32);                         /* extern */
M2C_UNK func_080CFB50(void *);                       /* extern */
M2C_UNK func_080E3234(i32, i32);                     /* extern */

void *func_08092D08(void *arg0, i32 arg1) {
    M2C_UNK spC;
    M2C_UNK sp10;
    i32 temp_r4;

    SceneContext_Construct();
    temp_r4 = (i32)(arg0 + 8);
    func_08093D10(temp_r4);
    M2C_FIELD(arg0, i32 *, 8) = 0x080E733C;
    func_080CFB50(arg0 + 0x38);
    func_080E3234(temp_r4, 0);
    M2C_FIELD(arg0, i32 *, 8) = 0x080E7224;
    M2C_FIELD(arg0, i32 *, 4) = 0x080E7330;
    M2C_FIELD(arg0, i32 *, 0x1C4) = 1;
    M2C_FIELD(arg0, i32 *, 0x1C8) = func_08094280(func_080005D4(0x4C), arg1);
    M2C_FIELD(arg0, i32 *, 0x1CC) = arg1;
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    func_08050A4C(arg0 + 0x1D0, 0, 0x1D, 0, 0, &spC, &sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(&spC, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x1D4, 1);
    M2C_FIELD(arg0, i8 *, 0x1E0) = 0;
    M2C_FIELD(arg0, i32 *, 0x3E8) = 0;
    M2C_FIELD(arg0, i8 *, 0x3EC) = 1;
    return arg0;
}
