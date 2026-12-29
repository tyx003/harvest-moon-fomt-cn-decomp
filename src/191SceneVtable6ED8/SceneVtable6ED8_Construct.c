/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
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

/* func_0800844C: global init called before every object of this family. */
void SceneContext_Construct();                             /* extern */
/* Layout builder: fills a record (vtable + position pair read from the ROM
 * table at a) used as the source layout for the sprite builders. */
void func_0805E410(void *, i32);                  /* extern */
/* Sprite/animation builder: sets up the object at p from layout a; n picks
 * the layout entry and 0x100 is the scale. */
void func_0805E568(void *, void *, i32, i32);     /* extern */
/* Acquire/release guard pair A (token handed to func_08050A4C). */
void TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
void TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
/* Acquire/release guard pair B (token handed to func_08050A4C). */
void TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);                    /* extern */
void TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
/* Builds the embedded sub-object at +0x134 (args 0, 0x1D, 0, 0 + guards). */
void func_08050A4C(void *, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
/* Sets the +0x134 sub-object's value (0 or 0xB4 = 180). */
void func_08050BDC(void *, i32);                  /* extern */
/* Id-pool record family: func_0800787C inits an 8-byte record, func_08007B5C
 * allocates a node from it (kind selects the pool), func_08007C30 releases
 * the record's current node. */
void TilePaletteManager_TilePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);                      /* extern */
void TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */
/* Node-record family: func_08007130 inits an 8-byte record, func_08007374
 * allocates a node for it, func_080073E8 releases the record's node x. */
void TilePaletteManager_PalettePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_PalettePool_AllocHandle(void *);                           /* extern */
void TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
/* Inits the +0x3bf0 record (kind 1). */
void SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
/* Destructor/notify dispatch: func_080D30CC(obj, flags, vtable arg). */
void func_080D30CC(void *, i32, void *);            /* extern */

static inline void initSprite(void *p,void *a,i32 n){func_0805E568(p,a,n,256);}
static inline void *advance(void *p){return p+0xD0;}
void *func_08069DA4(void *object, void ***slot, i32 arg2, i32 kind) {
    M2C_UNK guardA;
    M2C_UNK guardB;
    i32 scale;
    i32 offset;
    i32 i;
    i32 left;
    i32 left2;
    u32 recIdx;
    void **taken;
    void **leftover;
    void *blk84;
    void *blk9C;
    void *blk9Cflag;
    void *blkB8;
    void *blkD4;
    void *blk110;
    void *layout2;
    void *pool40B0;
    void *pool40B8;
    void *pool40C0;
    void *pool40C8;
    void *recA;
    void *recB;
    void *layout;
    void *tmp134;
    void *initWalkA;
    void *initWalkB;
    void *walkWord;

    scale=0x100;
    SceneContext_Construct();
    M2C_FIELD(object, i32 *, 4) = 0x080E6ED8;
    taken = *slot;
    *slot = NULL;
    M2C_FIELD(object, void ***, 8) = taken;
    M2C_FIELD(object, i32 *, 0xC) = arg2;
    M2C_FIELD(object, i32 *, 0x10) = kind;
    M2C_FIELD(object, i32 *, 0x14) = 0;
    M2C_FIELD(object, i32 *, 0x18) = -1;
    M2C_FIELD(object, i32 *, 0x1C) = 0;
    M2C_FIELD(object, i16 *, 0x20) = 0;
    layout = object + 0x24;
    func_0805E410(layout, 0x082AD1F0);
    layout2 = object + 0x54;
    func_0805E410(layout2, 0x084AE370);
    blk84 = object + 0x84;
    M2C_FIELD(object, i16 *, 0x84) = 0;
    M2C_FIELD(blk84, i16 *, 2) = 0;
    initSprite(blk84 + 4, layout, 0);
    blk9C = object + 0x9C;
    M2C_FIELD(object, i16 *, 0x9C) = 0;
    M2C_FIELD(blk9C, i16 *, 2) = 0;
    M2C_FIELD(blk9C, i16 *, 4) = 0;
    M2C_FIELD(blk9C, i16 *, 6) = 0;
    M2C_FIELD(blk9C, i16 *, 8) = 0;
    M2C_FIELD(blk9C, i32 *, 0xC) = 0;
    M2C_FIELD(blk9C, i8 *, 0x10) = 0;
    M2C_FIELD(blk9C, i8 *, 0x11) = 0;
    M2C_FIELD(blk9C, i32 *, 0x14) = 0;
    M2C_FIELD(blk9C, i8 *, 0x18) = 0;
    blk9Cflag = blk9C + 0x1C;
    M2C_FIELD(blk9Cflag, i8 *, 0) = 0;
    blkB8 = blk9Cflag + 4;
    M2C_FIELD(blkB8, i16 *, 0) = 0;
    M2C_FIELD(blkB8, i16 *, 2) = 0;
    initSprite(blkB8 + 4, layout, 1);
    blkD4 = object + 0xD4;
    M2C_FIELD(object, i16 *, 0xD4) = 0;
    M2C_FIELD(blkD4, i16 *, 2) = 0;
    M2C_FIELD(blkD4, i16 *, 4) = 0;
    M2C_FIELD(blkD4, i16 *, 6) = 0;
    M2C_FIELD(blkD4, i16 *, 8) = 0;
    M2C_FIELD(blkD4, i32 *, 0xC) = 0;
    M2C_FIELD(blkD4, i8 *, 0x10) = 0;
    M2C_FIELD(blkD4, i8 *, 0x11) = 0;
    M2C_FIELD(blkD4, i32 *, 0x14) = 0;
    M2C_FIELD(blkD4, i8 *, 0x18) = 0;
    blkD4 += 0x1C;
    M2C_FIELD(blkD4, i8 *, 0) = 0;
    layout=advance(layout); M2C_FIELD(layout,i16 *,0)=12;
    M2C_FIELD(object, i32 *, 0xF8) = 0x18;
    initSprite(object + 0xFC, layout2, 0);
    blk110 = object + 0x110;
    M2C_FIELD(object, i16 *, 0x110) = 0;
    M2C_FIELD(blk110, i16 *, 2) = 0;
    M2C_FIELD(blk110, i16 *, 4) = 0;
    M2C_FIELD(blk110, i16 *, 6) = 0;
    M2C_FIELD(blk110, i16 *, 8) = 0;
    M2C_FIELD(blk110, i32 *, 0xC) = 0;
    M2C_FIELD(blk110, i8 *, 0x10) = 0;
    M2C_FIELD(blk110, i8 *, 0x11) = 0;
    M2C_FIELD(blk110, i32 *, 0x14) = 0;
    M2C_FIELD(blk110, i8 *, 0x18) = 0;
    M2C_FIELD(object, i8 *, 0x12C) = 1;
    M2C_FIELD(layout, i32 *, 0x3C) = 0;
    TilePaletteManager_TileHandleSet_Init(&guardA);
    TilePaletteManager_PaletteHandleSet_Init(&guardB);
    func_08050A4C(object + 0x134, 0, 0x1D, 0, 0, &guardA, &guardB);
    TilePaletteManager_PaletteHandleSet_Destroy(&guardB, 2);
    TilePaletteManager_TileHandleSet_Destroy(&guardA, 2);
    M2C_FIELD(object, i32 *, 0x138) = 0;
    /* 16-iteration countdown loop with no body (kept by the compiler). */
    i = 0xF;
    do {
        i -= 1;
    } while (i != -1);
    M2C_FIELD(object, i32 *, 0x3920) = 0;
    M2C_FIELD(object, i32 *, 0x3a24) = 0;
    M2C_FIELD(object, i32 *, 0x3ae8) = 0;
    M2C_FIELD(object, i32 *, 0x3b2c) = 0;
    pool40B0 = object + 0x3b30;
    TilePaletteManager_TilePool_Construct(pool40B0);
    M2C_FIELD(pool40B0, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool40B0, 1);
    pool40B8 = object + 0x3b38;
    TilePaletteManager_PalettePool_Construct(pool40B8);
    M2C_FIELD(pool40B8, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(pool40B8);
    pool40C0 = object + 0x3b40;
    TilePaletteManager_TilePool_Construct(pool40C0);
    M2C_FIELD(pool40C0, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool40C0, 2);
    pool40C8 = object + 0x3b48;
    TilePaletteManager_PalettePool_Construct(pool40C8);
    M2C_FIELD(pool40C8, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(pool40C8);
    initWalkA = object + 0x3b50;
    left = 9;
    do {
        TilePaletteManager_TilePool_Construct(initWalkA);
        M2C_FIELD(initWalkA, i32 *, 4) = 0;
        initWalkA += 8;
        left -= 1;
    } while (left != -1);
    initWalkB = object + 0x3ba0;
    left2 = 9;
    do {
        TilePaletteManager_PalettePool_Construct(initWalkB);
        M2C_FIELD(initWalkB, i32 *, 4) = 0;
        initWalkB += 8;
        left2 -= 1;
    } while (left2 != -1);
    SoundManager_Unresolved_08008B5C(object + 0x3bf0, 1);
    M2C_FIELD(object, i32 *, 0x3bf4) = 0;
    switch (kind) {                                 /* irregular */
    default:
    case 1:
        tmp134 = object + 0x134;
block_13:
        func_08050BDC(tmp134, 0xB4);
        break;
    case 2:
        tmp134 = object + 0x134;
        func_08050BDC(tmp134, 0xB4); break;
    case 0:
        func_08050BDC(object + 0x134, 0);
        break;
    }
    recIdx = 0;
    walkWord = object + 0x3b54;
    do {
        offset = (recIdx & 0x7FFFFFFF) * 8;
        recA = (void*)offset + (i32)object;
        recA += 0x3b50;
        TilePaletteManager_TilePool_ReleaseHandle(recA, M2C_FIELD(walkWord, i32 *, 0));
        M2C_FIELD(walkWord, i32 *, 0) = TilePaletteManager_TilePool_AllocHandle(recA, 2);
        recB = (void*)(offset + (i32)object) + 0x3ba0;
        TilePaletteManager_PalettePool_ReleaseHandle(recB, M2C_FIELD(walkWord, i32 *, 0x50));
        M2C_FIELD(walkWord, i32 *, 0x50) = TilePaletteManager_PalettePool_AllocHandle(recB);
        walkWord += 8;
        recIdx += 1;
    } while ((i32)recIdx <= 9);
    leftover = *slot;
    if (leftover != NULL) {
        func_080D30CC(leftover, 3, M2C_FIELD(*leftover, void **, 8));
    }
    return object;
}
