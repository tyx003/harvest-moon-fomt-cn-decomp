/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Event-60 handler of the countdown scene (twin of func_080C331C/func_080BE160):
 * decrement the on-screen counter at +0x90B, redraw it as two digits into the
 * tile buffer at +12 ("0X" when single digit) and queue an 8-tile upload of that
 * buffer to OBJ VRAM. When the counter reaches 0: set state +0x838 to 4 and
 * play song 0xBB. */
typedef struct { i16 a; i32 b, c, d; } UploadRec;
typedef struct { UploadRec *begin; UploadRec *end; i32 pad; UploadRec *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *sub_080D3C0C(i32);
extern void *BuildDmaTransfer(void *, i32, i32, i32);
static inline UploadRec *MakeUpload(UploadRec *e,i32 src,i32 dst,i32 size){BuildDmaTransfer(e,src,dst,size);return e;}
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = sub_080D3C0C(bytes); }
    return p;
}
static inline UploadRec *AllocElems(u32 n) { return n != 0 ? (UploadRec *)Allocate(n * 16) : 0; }
static inline UploadRec *UCopy(UploadRec *first, UploadRec *last, UploadRec *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline UploadRec *UFillN(u32 n, UploadRec *first, const UploadRec *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(UploadRec *first, UploadRec *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(UploadRec *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Vec *v, UploadRec *pos, u32 n, const UploadRec *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    UploadRec *new_start = AllocElems(len);
    UploadRec *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile Vec*)v)->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { UploadRec *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { UploadRec *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline void PushBack(Vec *v, const UploadRec *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}
extern void *SceneContext_GetTransferQueue(void*);
void D_08008C30(void*,i32);
void SoundManager_PlaySongById(void*,i32);
void func_0804E98C(u8,void*,i32);
void func_080D314C(void*,void*,i32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
typedef struct {u16 x,y;} Size;
static inline Size *mkSize(Size*p,u16 x,u16 y){p->x=x;p->y=y;return p;}

void func_080B0140(u8 *self,i32 event) {
u8 text[12]; UploadRec req;
Size sizeClear,sizeHi,sizeLo;
u8 *count;
i32 dec;
u32 zero;
i32 pal;
u8 *digitTiles;
Vec *uploads; Vec *uploads2;
i32 vramSlot;u8 *alloc;i32 size;UploadRec *newReq;
if(event==60) {
count=self+0x90B;
dec=*count-1;
zero=0;
*count=dec;
if((u8)dec==9)D_08008C30(self+0x80C,0x180);
func_0804E98C(*count,text,0);
if(*count<=9){func_080D314C(text+8,((u8*)0x081070AC),3);text[2]=text[0];text[3]=text[1];text[0]=130;text[1]=79;}
func_0804E5C8(*(u32*)mkSize(&sizeClear,4,2),self+12,zero);
{u8 value=*count; digitTiles=self+12;
if(value>9){pal=1;func_0804E780(*(u32*)mkSize(&sizeHi,4,2),digitTiles,0,0,text,zero,pal);}
else{pal=3;func_0804E780(*(u32*)mkSize(&sizeLo,4,2),digitTiles,0,0,text,zero,pal);}
}
uploads=SceneContext_GetTransferQueue(self);
alloc=self+0x888;vramSlot=TilePaletteManager_TilePool_ResolveHandle(alloc,*(i32*)(alloc+4));
size=0x100;uploads2=uploads;newReq=MakeUpload(&req,(i32)digitTiles,(MEM_VRAM + 0x10000)+vramSlot*32,size);
PushBack(uploads2,newReq);
if(self[0x90B]==0){
*(i32*)(self+0x838)=4;
D_08008C30(self+0x80C,0x100);
SoundManager_PlaySongById(self+0x814,0xBB);
}
}
}
