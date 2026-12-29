/* HMcn semantic names: generated ABI aliases */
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
extern void func_080CA5B0(void*);extern u32 func_080CA524(void*);
extern void func_080CA670(void*,i32,i32,i32,i32,i32,i32);
extern void func_080CA6FC(void*,u32,i32,i32,i32,i32);
extern u32 D_08118A44;
static inline i32 GetPaletteSource(u8 *q){return *(i32*)(q+8);}
static inline DmaTransfer *InitTransfer(DmaTransfer *e, i32 src, i32 dst, i32 size){DmaTransfer_BuildCopyDescriptor(e,src,dst,size); return e;}
/* Queues tile and palette transfers and draws the entry's fixed tilemap labels. */
void func_080CB5E4(u8 *renderer){
DmaTransfer transfer;
TransferQueue *queue;
u8 *entryState;
u32 tilePosition;
u8 *positionBytes;
i32 tilemapDestination,sourceAddress,rowOffset,columnOffset;
entryState=renderer+0x280;func_080CA5B0(entryState);
sourceAddress=*(i32*)(entryState+4);queue=*(TransferQueue**)(renderer+0x278);
InitTransfer(&transfer,sourceAddress,(MEM_VRAM + 0x600),128);QueueTransfer(queue,&transfer);
sourceAddress=GetPaletteSource(renderer+0x280);queue=*(TransferQueue**)(renderer+0x278);
InitTransfer(&transfer,sourceAddress,(MEM_PALETTE + 0x40),32);QueueTransfer(queue,&transfer);
tilePosition=D_08118A44;positionBytes=(u8*)&tilePosition;
{ i32 rowOffset2,columnOffset2; rowOffset2=positionBytes[1]*64;columnOffset2=positionBytes[0]*2;columnOffset2+=(MEM_VRAM + 0xF000);rowOffset2+=columnOffset2;func_080CA670(renderer,rowOffset2,48,2,2,2,32); }
{ i32 rowOffset2,columnOffset2; rowOffset2=positionBytes[1]*64;columnOffset2=positionBytes[0]*2;columnOffset2+=(MEM_VRAM + 0xF080);rowOffset2+=columnOffset2;func_080CA670(renderer,rowOffset2,84,2,1,0,32); }
entryState=renderer+0x280;
if(func_080CA524(entryState)>1){
u32 quantity;
quantity=func_080CA524(entryState);
rowOffset=positionBytes[1]*64;columnOffset=((u8*)&tilePosition)[0]*2;columnOffset+=(MEM_VRAM + 0xF082);tilemapDestination=rowOffset+columnOffset;
func_080CA6FC(renderer,quantity,tilemapDestination,32,0,32);
}
}
