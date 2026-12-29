/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#include "prelude.h"
#undef EC

static inline u32 getcoord(u8 *p) { return *(u32 *)(p+0x298); }
extern u8 D_084AE370[];
void TilePaletteManager_TilePool_Construct(void *p);
i32 TilePaletteManager_TilePool_AllocHandle(void *p, i32 n);
void TilePaletteManager_PalettePool_Construct(void *p);
i32 TilePaletteManager_PalettePool_AllocHandle(void *p);
void func_0805E410(void *p, u32 v);
void func_0805E568(void *p, void *q, i32 a, i32 b);
static inline void InitE(void *p, void *q) { func_0805E568(p, q, 0, 0x100); }
typedef struct { u16 a, b; } Pair;
typedef struct { u16 f0, f2, f4, f6, f8; u16 pad; u32 fC; u8 f10, f11; u16 pad2; u32 f14; u8 f18; } Rec;
static inline void initPair(Pair *p) { p->a = 0; p->b = 0; }
static inline void initRec(Rec *p) { p->f0=0; p->f2=0; p->f4=0; p->f6=0; p->f8=0; p->fC=0; p->f10=0; p->f11=0; p->f14=0; p->f18=0; }
static inline void initByte(u8 *p) { *p = 0; }

void *func_080CD1C0(u8 *arg0, u8 *arg1, i32 arg2) {
    u8 *b1;
    u8 *q;

    *(u8 **)(arg0 + 0x00) = arg1;
    *(i32 *)(arg0 + 0x04) = arg2;
    *(i32 *)(arg0 + 0x08) = arg2;
    b1 = arg0 + 0x14;
    TilePaletteManager_TilePool_Construct(b1);
    *(i32 *)(b1 + 4) = TilePaletteManager_TilePool_AllocHandle(b1, 2);
    b1 += 8;
    TilePaletteManager_PalettePool_Construct(b1);
    *(i32 *)(b1 + 4) = TilePaletteManager_PalettePool_AllocHandle(b1);
    q = arg0 + 0x24;
    func_0805E410(q, (u32)D_084AE370);
    initPair((Pair *)(arg0 + 0x54));
    InitE(arg0 + 0x58, q);
    initRec((Rec *)(arg0 + 0x6C));
    initByte(arg0 + 0x88);
    *(u32 *)(arg0 + 0x0C) = getcoord(*(u8 **)(*(u8 **)arg0 + 0x78));
    *(u32 *)(arg0 + 0x10) = getcoord(*(u8 **)(*(u8 **)arg0 + 0x7C)) + 9;
    return arg0;
}
