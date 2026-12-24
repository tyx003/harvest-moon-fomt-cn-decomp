/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

/* Inlined C++ vector-of-16-byte-entries machinery (SGI STL _M_insert_aux
 * shape), shared with the other slot-panel files. Elem is one queued copy
 * {pad, src, dst, size word}; Vec is the {begin,end,unused,cap} vector at
 * *(panel+0x278) that owns them. */
typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
/* Heap: func_080CFA7C = allocate (NULL when full), func_080D3378 = blocking
 * allocate (out-of-memory callback + poll), func_080CFAE4 = func_080CFAE4. */
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
/* MakeUploadEntry: fills a 16-byte upload entry {0, src, dst, size}. */
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);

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

/* SlotPanelSetHeld: refreshes the 12-byte held record at panel+0x280
 * {count, gfx, pal} - resolves gfx/pal through the object system from
 * `mode` (its second argument is ignored). */
extern void func_080CA528(void*,i32,u16);
/* SlotRecordGetCount: returns rec->count. */
extern i32 func_080CA524(i32*);
/* UiAddTileBlock: creates a w*h-tile BG map object at map address a1 showing
 * tile `tile` in palette `pal` and links it into the panel's object list. */
extern void func_080CA670(void*,i32,u16,i32,i32,i32,i32);
/* UiAddNumberBlock: creates the quantity-number object (a1 = value). */
extern void func_080CA6FC(void*,i32,i32,u16,i32,i32);
/* D_08118A44: {x, y} = (2, 1) tilemap position of the held-item box. */
extern u32 D_08118A44;
static inline i32 getPal(u8 *q){return *(i32*)(q+8);}
static inline void BuildUpload(Elem *e,i32 src,i32 dest,i32 n){DmaTransfer_BuildCopyDescriptor(e,src,dest,n);}

/* Slot-panel held-item redraw. Refreshes the held record at panel+0x280 for
 * `mode`, then queues its uploads: 0x80 bytes of icon tiles to VRAM tile
 * 0x30 (0x06000600, the held-icon tile slot) and the 0x20-byte palette to BG
 * palette 2 (0x05000040). Draws the held item at its fixed position
 * D_08118A44 = (2,1): the 2x2-tile icon (tile 0x30, palette 2) on map
 * 0x0600F000, the 2x1-tile label (tile 0x54, palette 0) on map 0x0600F080,
 * and the count number at 0x0600F082 when the held stack is greater than 1. */
void func_080CB300(u8 *panel,i32 unusedArg,u16 mode){
Elem entry;
Vec *queue;
u8 *held;
u32 pos;
u8 *posp;
i32 dest,src,row,col;
held=panel+0x280;func_080CA528(held,unusedArg,mode);
src=*(i32*)(held+4);queue=*(Vec**)(panel+0x278);
BuildUpload(&entry,src,(MEM_VRAM + 0x600),0x80);PushBack(queue,&entry);
src=getPal(panel+0x280);queue=*(Vec**)(panel+0x278);
BuildUpload(&entry,src,(MEM_PALETTE + 0x40),0x20);PushBack(queue,&entry);
pos=D_08118A44;posp=(u8*)&pos;
{ i32 row2,col2; row2=posp[1]*64;col2=posp[0]*2;col2+=(MEM_VRAM + 0xF000);row2+=col2;func_080CA670(panel,row2,0x30,2,2,2,32); }
{ i32 row2,col2; row2=posp[1]*64;col2=posp[0]*2;col2+=(MEM_VRAM + 0xF080);row2+=col2;func_080CA670(panel,row2,0x54,2,1,0,32); }
held=panel+0x280;
if((u32)func_080CA524((i32*)held)>1){
u32 count;
count=(u32)func_080CA524((i32*)held);
row=posp[1]*64;col=((u8*)&pos)[0]*2;col+=(MEM_VRAM + 0xF082);dest=row+col;
func_080CA6FC(panel,count,dest,32,0,32);
}
}
