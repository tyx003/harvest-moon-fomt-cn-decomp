/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_ConstructWithInputConfig func_080084E4
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E6E0C[];
extern u32 D_080E6E18[];

i32 func_080005D4(i32);
i32 TilePaletteManager_PaletteHandleSet_Init(void *);
i32 TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
i32 TilePaletteManager_TileHandleSet_Init(void *);
i32 TilePaletteManager_TileHandleSet_Destroy(void *, i32);
i32 SceneContext_ConstructWithInputConfig(void *, void *);
i32 SoundManager_Unresolved_08008B5C(void *, i32);
i32 func_0800E4C0(i32);
i32 func_08050A4C(i32, i32, i32, i32, i32, void *, void *);
i32 func_08050C24(i32, i32);

void *func_0805EA90(u8 *object, i32 arg1) {
    u8 spC[4];
    u8 sp10[4];
    i16 sp14[2];
    i16 *cfg;
    i32 alloc;
    u32 zero;
    u16 c0;
    u16 c1;
    u8 *p;

    cfg = sp14;
    c0 = 0x1E;
    c1 = 1;
    zero = 0;
    cfg[0] = c0;
    cfg[1] = c1;
    SceneContext_ConstructWithInputConfig(object, sp14);
    *(u32 *)(object + 4) = (u32)D_080E6E0C;
    *(u32 *)(object + 8) = arg1;
    *(u32 *)(object + 0xC) = zero;
    alloc = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(spC);
    TilePaletteManager_PaletteHandleSet_Init(sp10);
    *(u32 *)(object + 0x10) = func_08050A4C(alloc, 0, 0x1F, 0xF, *(u32 *)(object + 0xC), spC, sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(spC, 2);
    SoundManager_Unresolved_08008B5C(object + 0x14, 1);
    SoundManager_Unresolved_08008B5C(object + 0x18, 0);
    SoundManager_Unresolved_08008B5C(object + 0x1C, 2);
    p = object + 0x6428;
    *(u32 *)p = (u32)D_080E6E18;
    *(u32 *)(p + 4) = zero;
    func_08050C24(*(u32 *)(object + 0x10), 0xB);
    *(u16 *)(object + 0x6420) = zero;
    *(u16 *)(object + 0x6422) = zero;
    *(u16 *)(object + 0x6426) = 2;
    *(u16 *)(object + 0x6424) = zero;
    *(u32 *)(object + 0x642C) = func_0800E4C0(*(u32 *)(object + 8) + 0x1BD8);
    return object;
}
