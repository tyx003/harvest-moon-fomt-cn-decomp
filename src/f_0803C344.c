/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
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

void *func_080005D4(i32);                            /* operator new */
i32 TilePaletteManager_PalettePool_Construct();                       /* init embedded node */
u32 TilePaletteManager_PalettePool_AllocHandle();                           /* node id query */
i32 TilePaletteManager_TilePool_Construct();                       /* pool singleton init */
u32 TilePaletteManager_TilePool_AllocHandle();                      /* allocate n pool nodes */
M2C_UNK func_0805E410(void *, i32);                  /* init graphic resource holder */
void *func_080D314C();       /* memcpy */
u8 *func_080D323C();          /* memset */

extern u8 D_084E03EC[];
static inline void *romOff(void *s,i32 n){return (u8*)s+n;}
/* Constructor: allocates the 0x35C-byte object and initializes its graphic
 * resources (+0x00, +0x30), embedded nodes (+0x60, +0x2F4), node pools
 * (+0x184/+0x2A8 with 3 nodes, +0x2D0/+0x314/+0x338 with 2), the window
 * config records with vtable 0x080E781C and their enable bytes, a 32-byte
 * template record copied from D_084E03EC+0x3A0 into +0x124, and two
 * zero-filled 32-byte buffers at +0x208/+0x288.  Returns the new object
 * through *out. */
void **func_0803C344(void **const out) {
    M2C_UNK zeroBuf[8];
    void **const retPtr = out; i32 off;
    void *obj;
    void *cfg68;
    void *cfg190;
    void *cfg2B4;
    void *cfg2D8;
    void *cfg2FC;
    void *cfg31C;
    void *cfg340;
    void *record1A8;
    void *node60;
    void *pool184;
    void *pool2A8;
    void *pool2D0;
    void *node2F4;
    void *pool314;
    void *pool338;

    obj = func_080005D4(0x35C);
    func_0805E410(obj, 0x084E07CC);
    func_0805E410(obj + 0x30, 0x083ED9FC);
    node60 = obj + 0x60;
    TilePaletteManager_PalettePool_Construct(node60);
    M2C_FIELD(node60, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(node60);
    cfg68 = obj + 0x68;
    M2C_FIELD(obj, i32 *, 0x68) = 0;
    M2C_FIELD(cfg68, i32 *, 4) = 0;
    M2C_FIELD(cfg68, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg68, i32 *, 0xC) = 0;
    M2C_FIELD(cfg68, i32 *, 0x10) = 0;
    M2C_FIELD(cfg68, i32 *, 0x14) = 0;
    cfg68 += 0x18;
    *(u8 *)cfg68 = 1;
    pool184 = obj + 0x184;
    TilePaletteManager_TilePool_Construct(pool184);
    M2C_FIELD(pool184, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool184, 3);
    M2C_FIELD(obj, i8 *, 0x18C) = 1;
    cfg190 = obj + 0x190;
    M2C_FIELD(obj, i32 *, 0x190) = 0;
    M2C_FIELD(cfg190, i32 *, 4) = 0;
    M2C_FIELD(cfg190, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg190, i32 *, 0xC) = 0;
    M2C_FIELD(cfg190, i32 *, 0x10) = 0;
    M2C_FIELD(cfg190, i32 *, 0x14) = 0;
    record1A8 = obj + 0x1A8;
    pool2A8 = obj + 0x2A8;
    TilePaletteManager_TilePool_Construct(pool2A8);
    M2C_FIELD(pool2A8, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool2A8, 3);
    M2C_FIELD(obj, i8 *, 0x2B0) = 1;
    off = 0x2B4; cfg2B4 = obj + off;
    M2C_FIELD(obj, i32 *, 0x2B4) = 0;
    M2C_FIELD(cfg2B4, i32 *, 4) = 0;
    M2C_FIELD(cfg2B4, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg2B4, i32 *, 0xC) = 0;
    M2C_FIELD(cfg2B4, i32 *, 0x10) = 0;
    M2C_FIELD(cfg2B4, i32 *, 0x14) = 0;
    *(i8 *)(obj + (off + 0x18)) = 0;
    pool2D0 = obj + 0x2D0;
    TilePaletteManager_TilePool_Construct(pool2D0);
    M2C_FIELD(pool2D0, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool2D0, 2);
    off = 0x2D8; cfg2D8 = obj + off;
    M2C_FIELD(obj, i32 *, 0x2D8) = 0;
    M2C_FIELD(cfg2D8, i32 *, 4) = 0;
    M2C_FIELD(cfg2D8, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg2D8, i32 *, 0xC) = 0;
    M2C_FIELD(cfg2D8, i32 *, 0x10) = 0;
    M2C_FIELD(cfg2D8, i32 *, 0x14) = 0;
    *(i8 *)(obj + (off + 0x18)) = 1;
    M2C_FIELD(obj, i8 *, 0x2F1) = 0;
    node2F4 = obj + 0x2F4;
    TilePaletteManager_PalettePool_Construct(node2F4);
    M2C_FIELD(node2F4, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(node2F4);
    cfg2FC = obj + 0x2FC;
    M2C_FIELD(obj, i32 *, 0x2FC) = 0;
    M2C_FIELD(cfg2FC, i32 *, 4) = 0;
    M2C_FIELD(cfg2FC, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg2FC, i32 *, 0xC) = 0;
    M2C_FIELD(cfg2FC, i32 *, 0x10) = 0;
    M2C_FIELD(cfg2FC, i32 *, 0x14) = 0;
    pool314 = obj + 0x314;
    TilePaletteManager_TilePool_Construct(pool314);
    M2C_FIELD(pool314, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool314, 2);
    off = 0x31C; cfg31C = obj + off;
    M2C_FIELD(obj, i32 *, 0x31C) = 0;
    M2C_FIELD(cfg31C, i32 *, 4) = 0;
    M2C_FIELD(cfg31C, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg31C, i32 *, 0xC) = 0;
    M2C_FIELD(cfg31C, i32 *, 0x10) = 0;
    M2C_FIELD(cfg31C, i32 *, 0x14) = 0;
    *(i8 *)(obj + (off + 0x18)) = 1;
    pool338 = obj + 0x338;
    TilePaletteManager_TilePool_Construct(pool338);
    M2C_FIELD(pool338, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(pool338, 2);
    off = 0x340; cfg340 = obj + off;
    M2C_FIELD(obj, i32 *, 0x340) = 0;
    M2C_FIELD(cfg340, i32 *, 4) = 0;
    M2C_FIELD(cfg340, i32 *, 8) = 0x080E6C10;
    M2C_FIELD(cfg340, i32 *, 0xC) = 0;
    M2C_FIELD(cfg340, i32 *, 0x10) = 0;
    M2C_FIELD(cfg340, i32 *, 0x14) = 0;
    *(i8 *)(obj + (off + 0x18)) = 1;
    cfg68=romOff(D_084E03EC,0x3A0); func_080D314C(obj+0x124,cfg68,32);
    M2C_FIELD(obj, i8 *, 0x18C) = 1;
    cfg68=romOff(D_084E03EC,0x2A0); func_080D314C(record1A8,cfg68,32);
    M2C_FIELD(obj, i8 *, 0x2B0) = 1;
    cfg68=romOff(D_084E03EC,0x260); func_080D314C(obj+0x1C8,cfg68,32);
    M2C_FIELD(obj, i8 *, 0x2B0) = 1;
    cfg68=romOff(D_084E03EC,0x280); func_080D314C(obj+0x208,cfg68,32);
    M2C_FIELD(obj, i8 *, 0x2B0) = 1;
    func_080D323C(zeroBuf, 0, 0x20);
    func_080D314C(obj + 0x288, zeroBuf, 0x20);
    M2C_FIELD(obj, i8 *, 0x2B0) = 1;
    *retPtr = obj;
    return retPtr;
}
