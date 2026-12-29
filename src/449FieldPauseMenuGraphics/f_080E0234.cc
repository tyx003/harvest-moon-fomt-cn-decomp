/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
extern u8 D_084A4910[], D_080E6C10[];
extern i32 D_080F1228[];
void *func_080005D4(i32);
void func_08000608(void*);
void TilePaletteManager_PalettePool_Construct(void*);
i32 TilePaletteManager_PalettePool_AllocHandle(void*);
void TilePaletteManager_TilePool_Construct(void*);
void TilePaletteManager_Unresolved_080079F0(void*,i32);
i32 TilePaletteManager_TilePool_AllocHandle(void*,i32);
void TilePaletteManager_TilePool_ReleaseHandle(void*,i32);
void IntrusiveTaskList_NodeDestroy(void*,i32);
void func_0805E410(void*,void*);
void func_0805E568(void*,void*,i32,i32);
}
/* 24-byte list-registered node: links +0/+4, vtable +8 (D_080E6C10),
 * destroyed through func_080098B4(this, 2). */
struct TaskNode { i32 link0, link1; void *vt; i32 w3, w4, w5; TaskNode() : link0(0), link1(0), vt(D_080E6C10), w3(0), w4(0), w5(0) {} ~TaskNode() { IntrusiveTaskList_NodeDestroy(this, 2); } };
/* Tile-pool reference: func_0800787C initializes the shared pool, func_08007B5C
 * acquires a handle, func_08007C30 releases it, func_080079F0 shuts the pool down. */
struct TilePoolRef { i32 pool, id; TilePoolRef() { TilePaletteManager_TilePool_Construct(this); id = TilePaletteManager_TilePool_AllocHandle(this, 2); } ~TilePoolRef() { TilePaletteManager_TilePool_ReleaseHandle(this, id); TilePaletteManager_Unresolved_080079F0(this, 2); } };
/* 0x14-byte animation state, initialized from the parent's resource data
 * (func_0805E568: parent +0, anim data via vtable, index 0, speed arg). */
struct AnimState { u8 d[0x14]; AnimState(void *parent, i32 id) { func_0805E568(this, parent, id, 0x100); } };
/* One archive sprite: 0x34 bytes = tile-pool ref + task node + anim state. */
struct SpriteResource {
    TilePoolRef tiles; TaskNode node; AnimState anim;
    SpriteResource(void *parent, i32 id) : anim(parent, id) {}
    static void *operator new(unsigned long n) { return func_080005D4(n); }
    static void operator delete(void *p) { return func_08000608(p); }
};
/* Owning slot: replaces (and destroys) any previous resource. */
struct SpriteSlot { SpriteResource *res; SpriteSlot() : res(0) {} void set(SpriteResource *n) { if (n != res && res) delete res; res = n; } };
/* Tile-pool reference whose handle is (re)acquired with a chosen count. */
struct PoolRefN { i32 pool, id; PoolRefN() { TilePaletteManager_TilePool_Construct(this); id = 0; } void reset(i32 n) { TilePaletteManager_TilePool_ReleaseHandle(this, id); id = TilePaletteManager_TilePool_AllocHandle(this, n); } };
/* Handle from the shared handle pool. */
struct PoolHandle { i32 a, b; PoolHandle() { TilePaletteManager_PalettePool_Construct(this); b = TilePaletteManager_PalettePool_AllocHandle(this); } };
/* 0x30-byte 7-section archive index (func_0805E410). */
struct ArchiveIndex { u8 d[0x30]; ArchiveIndex(void *k) { func_0805E410(this, k); } };
/* Tail block at +0x70: 0x304 bytes, three pool refs (reset 3), six task nodes. */
struct AuxResources {
    u8 pad[0x304];
    PoolRefN h[3];
    TaskNode ie[6];
    AuxResources() {
        u32 i;
        for (i = 0; i <= 2; i++)
            h[i].reset(3);
    }
};
/* The widget's whole 0x41C-byte resource set: archive index, pool handle,
 * one task node, sprite resource with anim id 7, seven owned sprite slots
 * (anim ids 0..6 from D_080F1228) and the aux block. */
struct SpriteResourceSet : ArchiveIndex {
    PoolHandle m30;
    TaskNode e38;
    SpriteResource *c50;
    SpriteSlot slots[7];
    AuxResources s70;
    SpriteResourceSet() : ArchiveIndex(D_084A4910), c50(new SpriteResource(this, 7)) {
        u32 i;
        for (i = 0; i <= 6; i++)
            slots[i].set(new SpriteResource(this, D_080F1228[i]));
    }
    static void *operator new(unsigned long, void *p) { return p; }
};
/* Placement-constructs the widget's sprite resource set in pre-allocated
 * memory (0x41C bytes from func_080005D4, see func_0803BD0C). */
extern "C" void *func_080E0234(SpriteResourceSet *p) { return new (p) SpriteResourceSet; }
