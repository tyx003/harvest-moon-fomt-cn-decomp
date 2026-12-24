/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct { i16 a; i32 b, c, d; } DmaTransfer;
typedef struct { DmaTransfer *begin; DmaTransfer *end; i32 pad; DmaTransfer *cap; } TransferQueue;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);

static inline const u32 *LargerCount(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *AllocateTransferStorage(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline DmaTransfer *AllocateTransfers(u32 n) { return n != 0 ? (DmaTransfer *)AllocateTransferStorage(n * 16) : 0; }
static inline DmaTransfer *CopyTransfers(DmaTransfer *first, DmaTransfer *last, DmaTransfer *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline DmaTransfer *FillTransfers(u32 n, DmaTransfer *first, const DmaTransfer *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void DestroyTransfers(DmaTransfer *first, DmaTransfer *last) {
    for (; first != last; first++) { }
}
static inline void FreeTransferStorage(DmaTransfer *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void GrowAndInsertTransfers(TransferQueue *v, DmaTransfer *pos, u32 n, const DmaTransfer *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *LargerCount(&old_size, &n);
    DmaTransfer *new_start = AllocateTransfers(len);
    DmaTransfer *new_finish;
    new_finish = new_start;
    new_finish = CopyTransfers(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = FillTransfers(n, new_finish, x);
    }
    { DmaTransfer *l = v->end; DestroyTransfers(v->begin, l); }
    FreeTransferStorage(v->begin);
    { DmaTransfer *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void QueueTransfer(TransferQueue *v, const DmaTransfer *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        GrowAndInsertTransfers(v, v->end, 1, x);
    }
}



void func_080CA5B0(void*);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
void func_080CA670(void*,i32,i32,i32,i32,i32,i32);
void func_080CA6FC(void*,u32,i32,i32,i32,i32);
extern u32 D_08118A44[];
typedef struct {u32 x:8,y:8,rest:16;} TilePositionBits;
static inline TilePositionBits OffsetTileColumn(TilePositionBits *p){TilePositionBits t=*p;t.x+=15;return t;}
static inline i32 TilemapAddress(TilePositionBits *p,u8 *base){i32 row;u8 *a;row=((u8*)p)[1]<<6;a=base+((u8*)p)[0]*2;return row+(i32)a;}
/* Queues an entry's tile and palette data, then draws its tilemap label. */
void func_080CC95C(u8 *renderer,i32 unusedTile,i32 unusedPalette,u32 quantity)
{
 DmaTransfer transfer;
 TilePositionBits position;
 i32 tileSlot,paletteSlot;u8 *handleSlot; i32 sourceAddress;
 TransferQueue *queue;
 u8 *entryState;
 entryState=renderer+0x280;
 func_080CA5B0(entryState);
 handleSlot=renderer+0x29C;tileSlot=TilePaletteManager_TilePool_ResolveHandle(handleSlot,*(i32*)(handleSlot+4));
 handleSlot=renderer+0x2A4;paletteSlot=TilePaletteManager_PalettePool_HandleToIndex(handleSlot,*(i32*)(handleSlot+4));{TilePositionBits *positionCopy=&position;position=*positionCopy;}
 sourceAddress=*(i32*)(entryState+4);
 queue=*(TransferQueue**)(renderer+0x278);
 DmaTransfer_BuildCopyDescriptor(&transfer,sourceAddress,(tileSlot<<5)+(MEM_VRAM + 0x10000),0x80);
 QueueTransfer(queue,&transfer);
 handleSlot=renderer+0x280;sourceAddress=*(i32*)(handleSlot+8);
 queue=*(TransferQueue**)(renderer+0x278);
 DmaTransfer_BuildCopyDescriptor(&transfer,sourceAddress,(paletteSlot<<5)+(MEM_PALETTE + 0x200),0x20);
 QueueTransfer(queue,&transfer);
 position=OffsetTileColumn((TilePositionBits*)D_08118A44);
 func_080CA670(renderer,TilemapAddress(&position,(u8*)(MEM_VRAM + 0xF080)),0x54,2,1,0,32);
 if(quantity>1)func_080CA6FC(renderer,quantity,TilemapAddress(&position,(u8*)(MEM_VRAM + 0xF082)),32,0,32);
}
