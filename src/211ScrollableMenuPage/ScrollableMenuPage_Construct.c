/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i16 a; i32 b, c, d; } DmaTransfer;
typedef struct { DmaTransfer *begin; DmaTransfer *end; i32 pad; DmaTransfer *cap; } TransferQueue;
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
static inline DmaTransfer *AllocElems(u32 n) { return n != 0 ? (DmaTransfer *)Allocate(n * 16) : 0; }
static inline DmaTransfer *UCopy(DmaTransfer *first, DmaTransfer *last, DmaTransfer *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline DmaTransfer *UFillN(u32 n, DmaTransfer *first, const DmaTransfer *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(DmaTransfer *first, DmaTransfer *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(DmaTransfer *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(TransferQueue *v, DmaTransfer *pos, u32 n, const DmaTransfer *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    DmaTransfer *new_start = AllocElems(len);
    DmaTransfer *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile TransferQueue*)v)->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { DmaTransfer *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { DmaTransfer *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(TransferQueue *v, const DmaTransfer *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}



extern void *SceneContext_GetTransferQueue(void*);
extern i32 SceneContext_GetTaskQueue(void*),SceneContext_GetDisplayRegs(void*);
extern void *func_080005D4(i32);
extern void *func_0807575C(void*,i32,i32,i32,i32);
extern void func_0804E5C8(u32,void*,i32);
extern void func_0804E718(u32,void*,u32,void*,u8*);
extern u32 func_080D3330(const char*);
extern u8 D_080E6FB8[];
typedef struct {u16 x,y;} WindowSize;
typedef struct {i32 a,b;} WordPair;
static inline WindowSize *mkSize(WindowSize *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void QueueVramUpload(DmaTransfer *e,void *src,i32 size){DmaTransfer_BuildCopyDescriptor(e,(i32)src,(MEM_VRAM + 0x8020),size);}
static inline void Transfer(DmaTransfer *e,void *src,i32 dest){DmaTransfer_BuildCopyDescriptor(e,(i32)src,dest,0x580);}
/* Construct a 22x2-tile text window: set up its tile pool and state, render the
 * string centred in the scratch buffer, then queue its upload to VRAM. */
void *func_0807685C(u8 *p,void *owner,i32 windowId,i32 tilePoolArg,void *text){
u8 unusedPad[8];DmaTransfer transfer;WindowSize clearSize,textSizeEven,textSizeOdd;
i32 textLength,widthTiles,heightTiles;u32 zero;u16 *stateFlag;void *tilePoolMem;i32 sceneResource;u8 *tileBuffer;TransferQueue *queue;WordPair *wordPair;
*(void**)(p+0x5b4)=D_080E6FB8;*(void**)p=owner;
tilePoolMem=func_080005D4(76);sceneResource=SceneContext_GetTaskQueue(owner);
*(void**)(p+4)=func_0807575C(tilePoolMem,tilePoolArg,sceneResource,SceneContext_GetDisplayRegs(owner),(MEM_VRAM + 0xF000));
*(i32*)(p+0x58c)=windowId;stateFlag=(u16*)(p+0x590);zero=0;*stateFlag=zero;
wordPair=(WordPair*)(p+0x594);wordPair->a=zero;wordPair->b=zero;
wordPair=(WordPair*)(p+0x59c);wordPair->b=zero;
wordPair=(WordPair*)(p+0x5a4);wordPair->a=zero;wordPair->b=zero;
wordPair=(WordPair*)(p+0x5ac);wordPair->b=zero;
{WindowSize *z;z=&clearSize;widthTiles=22;heightTiles=2;z->x=widthTiles;z->y=heightTiles;}
func_0804E5C8(*(u32*)&clearSize,p+12,0);tileBuffer=p+12;
textLength=func_080D3330(text);
{i32 x;x=(widthTiles-textLength)*4;func_0804E718(*(u32*)mkSize(&textSizeEven,widthTiles,heightTiles),tileBuffer,x,0,text);}
{void *result=SceneContext_GetTransferQueue(owner);u8 *src=p+12;i32 size=0x580;queue=result;QueueVramUpload(&transfer,src,size);}
{DmaTransfer *cp=&transfer; PushBack(queue,cp);} {void *t=unusedPad;}
return p;
}
