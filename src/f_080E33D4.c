/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
extern u8 D_080E6B38[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 TilePaletteManager_PalettePool_Release(void *, i32);
extern i32 TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);
extern i32 TilePaletteManager_Unresolved_080079F0(void *, i32);
extern i32 TilePaletteManager_TilePool_ReleaseHandle(void *, i32);
extern i32 SceneContext_Destroy(void *, i32);
extern i32 func_08050A98(void *, i32);

void func_080E33D4(u8 *p, i32 arg1) {
    u8 *q;
    i32 *r;
    u8 *o;
    *(i32 *)(p + 0x33D8) = (i32)(D_080E6B38);
    q = p + 0x328; TilePaletteManager_TilePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_Unresolved_080079F0(q, 2);
    q = p + 0x320; TilePaletteManager_PalettePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_PalettePool_Release(q, 2);
    q = p + 0x318; TilePaletteManager_TilePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_Unresolved_080079F0(q, 2);
    q = p + 0x310; TilePaletteManager_TilePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_Unresolved_080079F0(q, 2);
    q = p + 0x308; TilePaletteManager_PalettePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_PalettePool_Release(q, 2);
    q = p + 0x300; TilePaletteManager_TilePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_Unresolved_080079F0(q, 2);
    q = p + 0x2F8; TilePaletteManager_PalettePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_PalettePool_Release(q, 2);
    q = p + 0x2F0; TilePaletteManager_TilePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_Unresolved_080079F0(q, 2);
    q = p + 0x2E8; TilePaletteManager_PalettePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_PalettePool_Release(q, 2);
    q = p + 0x2E0; TilePaletteManager_TilePool_ReleaseHandle(q, *(i32 *)(q + 4)); TilePaletteManager_Unresolved_080079F0(q, 2);
    *(i32 *)(p + 0x128) = (i32)(D_080E4E68);
    r = (i32 *)(p + 0xF8); *r = (i32)(D_080E4E68);
    r -= 12; *r = (i32)(D_080E4E68);
    r -= 12; *r = (i32)(D_080E4E68);
    func_08050A98((u8 *)r - 0x18, 2);
    o = *(u8 **)(p + 0x7C);
    if (o != 0) ((void (*)(void *, i32))(*(i32 **)(o + 0x210))[2])(o, 3);
    o = *(u8 **)(p + 0x78);
    if (o != 0) ((void (*)(void *, i32))(*(i32 **)(o + 0x210))[2])(o, 3);
    *(i32 *)(p + 0x10) = (i32)(D_080E4E68);
    SceneContext_Destroy(p, arg1);
}
