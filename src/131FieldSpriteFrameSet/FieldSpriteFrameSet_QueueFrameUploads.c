/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"

#define FieldSpriteFrameSet_QueueFrameUploads func_0803AA6C
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* func_0803AA6C: sprite frame uploader. For each of the three 0x2C-byte frame
 * entries at self+4+i*0x2C, resolves the entry's tile-slot handle (at
 * self+36+i*0x2C, keyed by the i32 at handle+4) and queues one 16-byte DMA
 * request (Elem) into the transfer queue: copy `count` units of tile data
 * from the pointer at entry+8 to OBJ VRAM 0x06010000 + tileSlot*32. The
 * count is the u16 at entry+0xC, or 0 when the source pointer is NULL. When
 * the queue is full the SGI-style vector below regrows it (len = size +
 * max(size,1), func_080CFA7C/func_080D3378 alloc, func_080CFAE4 func_080CFAE4). After
 * the three chunks it dispatches the palette upload through the owner object
 * at self[0]: vtable slot +0x54 called as (owner, palette word at self+0x14,
 * flag byte self+0x8C, 1). */
typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}


void FieldSpriteFrameSet_QueueFrameUploads(u8 *self, Vec *queue) {
    Elem request;
    u32 i, src;
    u16 count;
    i32 tileSlot;
    u8 *entry, *handle, *tiles;
    void **owner, **vtable;
    for (i = 0; i < 3; i++) {
        entry = self + 4 + i * 44;
        tiles = entry + 8;
        src = *(u32 *)tiles;
        handle = self + i * 44 + 36;
        tileSlot = TilePaletteManager_TilePool_ResolveHandle(handle, *(i32 *)(handle + 4));
        if (*(u32 *)tiles) count = *(u16 *)(tiles + 4); else count = 0;
        DmaTransfer_BuildCopyDescriptor(&request, src, (tileSlot << 5) + (MEM_VRAM + 0x10000), count);
        PushBack(queue, &request);
    }
    owner = *(void ***)self;
    vtable = (void **)*owner;
    ((void (*)(void *, i32, u8, i32))vtable[21])(owner, *(i32 *)(self + 20), self[140], 1);
}
