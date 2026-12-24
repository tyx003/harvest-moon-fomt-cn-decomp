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

void TilePaletteManager_PalettePool_ReleaseHandle(void *p, i32 v);
void TilePaletteManager_PalettePool_Release(void *p, i32 v);
void TilePaletteManager_TilePool_ReleaseHandle(void *p, i32 v);
void TilePaletteManager_Unresolved_080079F0(void *p, i32 v);
void SceneContext_Destroy(void *p, i32 v);

#define RELEASE_SMALL_HANDLE(o) { u8 *handle = self + (o); TilePaletteManager_PalettePool_ReleaseHandle(handle, *(i32 *)(handle + 4)); TilePaletteManager_PalettePool_Release(handle, 2); }
#define RELEASE_POOL_HANDLE(o) { u8 *handle = self + (o); TilePaletteManager_TilePool_ReleaseHandle(handle, *(i32 *)(handle + 4)); TilePaletteManager_Unresolved_080079F0(handle, 2); }

/* Releases the object's embedded handles in reverse order, then destroys its base. */
void func_080D3430(u8 *self, i32 flags) {
    RELEASE_SMALL_HANDLE(0x6D20);
    RELEASE_POOL_HANDLE(0x6D18);
    RELEASE_SMALL_HANDLE(0x6D10);
    RELEASE_POOL_HANDLE(0x6D08);
    RELEASE_SMALL_HANDLE(0x6D00);
    RELEASE_POOL_HANDLE(0x6CF8);
    RELEASE_POOL_HANDLE(0x6CF0);
    RELEASE_SMALL_HANDLE(0x6CE8);
    RELEASE_POOL_HANDLE(0x6CE0);
    RELEASE_POOL_HANDLE(0x6CD8);
    RELEASE_POOL_HANDLE(0x6CD0);
    RELEASE_SMALL_HANDLE(0x6CC8);
    RELEASE_POOL_HANDLE(0x6CC0);
    RELEASE_SMALL_HANDLE(0x6CB8);
    RELEASE_POOL_HANDLE(0x6CB0);
    RELEASE_POOL_HANDLE(0x6CA8);
    RELEASE_SMALL_HANDLE(0x6CA0);
    RELEASE_POOL_HANDLE(0x6C98);
    RELEASE_SMALL_HANDLE(0x6C90);
    RELEASE_POOL_HANDLE(0x6C88);
    RELEASE_SMALL_HANDLE(0x6C80);
    RELEASE_POOL_HANDLE(0x6C78);
    TilePaletteManager_PalettePool_Release(self + 0x6C74, 2);
    TilePaletteManager_Unresolved_080079F0(self + 0x6C70, 2);
    *(u32 *)(self + 0x6A70) = (i32)D_080E4E68;
    *(u32 *)(self + 0x6A40) = (i32)D_080E4E68;
    *(u32 *)(self + 0x6A10) = (i32)D_080E4E68;
    SceneContext_Destroy(self, flags);
}
