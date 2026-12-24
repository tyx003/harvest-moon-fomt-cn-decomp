/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { void *vtable; i32 f4; } E52EC_Entry;

void TilePaletteManager_TilePool_Construct(void *object);

void *func_080E4A38(E52EC_Entry *t) {
    E52EC_Entry *p = t;

    TilePaletteManager_TilePool_Construct(t);
    t->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    TilePaletteManager_TilePool_Construct(++p);
    p->f4 = 0;
    return t;
}
