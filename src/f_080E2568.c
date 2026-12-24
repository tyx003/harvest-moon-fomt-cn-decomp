/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_TilePool_Construct func_0800787C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void TilePaletteManager_TilePool_Construct(void *);
void *func_080CFA7C(i32);
void *func_080D3378(i32);
void TilePaletteManager_PalettePool_Construct(void *);

void *func_080E2568(void *arg0) {
    volatile i32 stackpad[4];
    void *p;
    void *q;
    i32 zero;
    (void)stackpad;

    TilePaletteManager_TilePool_Construct(arg0);
    p = (void *)((u8 *)arg0 + 4);
    zero = 0;
    *(i32 *)((u8 *)p + 4) = zero;
    q = func_080CFA7C(0x18);
    if (q == NULL) {
        q = func_080D3378(0x18);
    }
    *(void **)((u8 *)p + 4) = q;
    *(i32 *)((u8 *)p + 8) = zero;
    *(i32 *)((u8 *)p + 0xC) = zero;
    *(i8 *)q = 0;
    *(i32 *)((u8 *)q + 4) = zero;
    q = *(void **)((u8 *)p + 4);
    *(void **)((u8 *)q + 8) = q;
    q = *(void **)((u8 *)p + 4);
    *(void **)((u8 *)q + 0xC) = q;

    TilePaletteManager_PalettePool_Construct((void *)((u8 *)arg0 + 0x14));

    p = (void *)((u8 *)arg0 + 0x18);
    *(i32 *)((u8 *)p + 4) = zero;
    q = func_080CFA7C(0x18);
    if (q == NULL) {
        q = func_080D3378(0x18);
    }
    *(void **)((u8 *)p + 4) = q;
    *(i32 *)((u8 *)p + 8) = zero;
    *(i32 *)((u8 *)p + 0xC) = zero;
    *(i8 *)q = 0;
    *(i32 *)((u8 *)q + 4) = zero;
    q = *(void **)((u8 *)p + 4);
    *(void **)((u8 *)q + 8) = q;
    q = *(void **)((u8 *)p + 4);
    *(void **)((u8 *)q + 0xC) = q;

    return arg0;
}
