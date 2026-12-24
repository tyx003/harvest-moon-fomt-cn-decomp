/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 ResolveTileSlot(void *, i32);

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
    new_finish = UCopy(((volatile Vec*)v)->begin, pos, new_finish);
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


extern void *SceneContext_GetTransferQueue(void*);
extern void func_0804E5C8(u32,void*,i32);
extern void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
extern void func_0807A2B0(void*,i32,void*);
extern i32 *D_081082E4[];
typedef struct {u16 x,y;} Size;
typedef struct {u8 pad[0x858];i16 ids[256];} Obj;
static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void Transfer(Elem *e,void *src,i32 dest){DmaTransfer_BuildCopyDescriptor(e,(i32)src,dest,0x700);}
/* Render the next scrolling text row and queue its tile transfer. */
void func_0807A0FC(u8 *scene) {
Elem transfer;
u32 unused[4];
Size clearSize,textSize;
i32 row,slot;
u32 mask,scrollShift;
u16 scroll,previousScroll;
u16 *scrollPtr,*previousScrollPtr;
u8 *tiles;
i32 *rows;
Vec *queue;
i32 one;
scrollPtr=(u16*)(scene+0x840);previousScrollPtr=(u16*)(scene+0x842);scroll=*scrollPtr;previousScroll=*previousScrollPtr;
scrollShift=(u32)scroll<<16;
if(scroll>previousScroll){row=(scrollShift>>20)+8;slot=((scrollShift>>20)+10)&15;}
else{row=(scrollShift>>20)-2;slot=(scrollShift>>20)&15;}

func_0804E5C8(*(u32*)mkSize(&clearSize,28,2),scene+20,0);
tiles=scene+20;
if(row>=0){
rows=*(i32**)(scene+0xA5C);
if(rows[row+1]){
func_0807A2B0(scene,rows[row+1],&transfer);one=1;

func_0804E780(*(u32*)mkSize(&textSize,28,2),tiles,0,0,&transfer,0,one);
}}
queue=SceneContext_GetTransferQueue(scene);
Transfer(&transfer,tiles,(MEM_VRAM + 0xC00)+slot*0x700);
PushBack(queue,&transfer);
}
