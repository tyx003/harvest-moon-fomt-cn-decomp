/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

/* func_080AAE48 (080AB440): flushes queued scene-resource DMA transfers from
 * the 10 resource slots, runs a deferred scene callback, reads the camera position,
 * then draws up to 16 queued effect sprites through the IWRAM renderer at 030004DC. */
typedef struct { i16 a; i32 b, c, d; } SceneDmaTransfer;
typedef struct { SceneDmaTransfer *begin; SceneDmaTransfer *end; i32 pad; SceneDmaTransfer *cap; } SceneDmaVec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);

static inline const u32 *MaxValue(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *AllocateBlock(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline SceneDmaTransfer *AllocTransfers(u32 n) { return n != 0 ? (SceneDmaTransfer *)AllocateBlock(n * 16) : 0; }
static inline SceneDmaTransfer *CopyTransfers(SceneDmaTransfer *first, SceneDmaTransfer *last, SceneDmaTransfer *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline SceneDmaTransfer *FillTransfers(u32 n, SceneDmaTransfer *first, const SceneDmaTransfer *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void DestroyTransfers(SceneDmaTransfer *first, SceneDmaTransfer *last) {
    for (; first != last; first++) { }
}
static inline void FreeTransfers(SceneDmaTransfer *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void InsertTransfers(SceneDmaVec *v, SceneDmaTransfer *pos, u32 n, const SceneDmaTransfer *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *MaxValue(&old_size, &n);
    SceneDmaTransfer *new_start = AllocTransfers(len);
    SceneDmaTransfer *new_finish;
    new_finish = new_start;
    new_finish = CopyTransfers(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = FillTransfers(n, new_finish, x);
    }
    { SceneDmaTransfer *l = v->end; DestroyTransfers(v->begin, l); }
    FreeTransfers(v->begin);
    { SceneDmaTransfer *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushTransfer(SceneDmaVec *v, const SceneDmaTransfer *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        InsertTransfers(v, v->end, 1, x);
    }
}

extern u8 D_030004DC[];
typedef void(*DrawFnAB)(void*,i32,i32,i32,i32,void*,void*,i32,void*);
typedef struct {u32 a,b,src;u16 count;} PartAB;
static inline u32 partSource(u8*q,u32 j){return ((PartAB*)(q+j*32+4))->src;}
static inline u16 partCount(u8*q,u32 j){u8 *t=q+(j*32+12);u32 n=*(u32*)t;u16 c=0;if(n)c=*(u16*)(t+4);return c;}
void func_080AAE48(u8 **owner,void *draw,SceneDmaVec *v){
SceneDmaTransfer transfer;
u8 *scene,*entry,*part,*spriteList,*effect,*tileBase;
void **object;SceneDmaTransfer *pTransfer;
u32 i,j,src,k;
u16 count;DrawFnAB drawFn=(DrawFnAB)(MEM_IWRAM + 0x4DC);
i32 destTile,camX,camY,x,y,depth,which,frame;
scene=*owner;object=*(void***)scene;
if(scene[5]){
i=0;do{
entry=scene+(i*84+8);{u32 active=entry[0];u32 next=i+1;
if(active&&entry[1]){
for(j=0;j<2;j++){
part=(u8*)(j*32)+(u32)entry;src=*(u32*)(part+12);
part=entry+j*8+68;
destTile=TilePaletteManager_TilePool_ResolveHandle(part,*(i32*)(part+4));
{u8 *t;u32 n;u16 c;t=(u8*)(j*32);t+=(u32)entry;t+=12;n=*(u32*)t;c=0;if(n)c=*(u16*)(t+4);count=c;}
DmaTransfer_BuildCopyDescriptor(&transfer,src,(destTile<<5)+(MEM_VRAM + 0x10000),count);
pTransfer=&transfer;PushTransfer(v,pTransfer);
}
entry[1]=0;
}
i=next;}}while(i<10);
scene[5]=0;
}
if(scene[6]){
((void(*)(void*,i32,u8,i32))(*(void***)object)[21])(object,*(i32*)(scene+scene[868]*84+28),scene[852],1);
scene[6]=0;
}
camX=((i32(*)(void*))(*(void***)object)[6])(object);
camY=((i32(*)(void*))(*(void***)object)[7])(object);
k=0;tileBase=scene+848;effect=scene+872;top:do{
if(effect[4]){
u8 *effectEntry=scene+(effect[6]*84+8);
which=effect[5]<=6;
y=*(i16*)(effect+2);depth=32768-y;
x=*(i16*)effect-camX;
y-=camY;
spriteList=effectEntry+(which*32+4);part=effectEntry+(which*8+68);
frame=TilePaletteManager_TilePool_ResolveHandle(part,*(i32*)(part+4));
drawFn(draw,x,y,170,depth,spriteList,object,frame,tileBase);
if(((u32)(u16)(u32)effect)>>16){u32 t=*(u32*)effect;TilePaletteManager_TilePool_ResolveHandle(effect,*(i32*)drawFn);TilePaletteManager_TilePool_ResolveHandle(effect,*(i32*)draw);TilePaletteManager_TilePool_ResolveHandle(effect,*(i32*)object);TilePaletteManager_TilePool_ResolveHandle(effect,*(i32*)scene);*(u32*)effect=t;}}
effect+=8;k++;}while(0);if(k<16)goto top;
}
