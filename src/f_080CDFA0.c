/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

static inline u32 *MaxCE(u32 *a,u32 *b) { return *a < *b ? b : a; }
typedef struct { struct ElemCE *begin; struct ElemCE *end; void *unk08; struct ElemCE *capEnd; } VecCE;
typedef struct {
    u16 x, y, tile, pal, flag;
    u8 pad0A[2];
    i32 arg0C;
    u8 b10, b11;
    u8 pad12[2];
    i32 mode2;
    u8 b18;
    u8 pad19[3];
} CfgCE;
typedef struct { void *ptr; u16 cnt; u8 pad[2]; } PartCE;
typedef struct {
    PartCE a;
    PartCE b;
    u8 pad10[0x10];
} ResDescCE;
static inline void *PtrCE(PartCE *p) { return p->ptr; }
static inline u32 ASzCE(PartCE *p) { return p->ptr ? p->cnt : 0; }
typedef struct ElemCE { u32 w0, w1, w2, w3; } ElemCE;

void func_0805E634(void *object);
void sub_080D3964(ResDescCE *out, void *res, u16 index, i32 cb);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *object, i32 arg);
i32 TilePaletteManager_TilePool_ResolveHandle(void *object, i32 arg);
void *SceneContext_GetResourceQueue(void *base);
void *SceneContext_GetTransferQueue(void *base);
void func_0805E6E0(void *oam, void *entries, u32 count, CfgCE *cfg);
void DmaTransfer_BuildCopyDescriptor(ElemCE *out, void *src, u32 vram, u16 count);
static inline void F20(ElemCE *out, void *s, u32 v, u32 c) { DmaTransfer_BuildCopyDescriptor(out, s, (MEM_VRAM + 0x10000) + (v << 5), c); }
void *func_080CFA7C(i32 size);
void *func_080D3378(i32 size);
void func_080CFAE4(void *ptr);

static inline void *allocCS(u32 bytes){void *p;p=func_080CFA7C(bytes);if(!p)p=func_080D3378(bytes);return p;}
static inline u32 *maxCS(u32 *a,u32 *b){if(*a<*b)return b;return a;}
typedef ElemCE EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef VecCE VecCS;
static inline EntryCS *UCopy(EntryCS *first,EntryCS *last,EntryCS *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline EntryCS *UFillN(u32 n,EntryCS *first,const EntryCS *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void DestroyCS(EntryCS *first,EntryCS *last){for(;first!=last;first++){}}
static inline void DeallocateCS(EntryCS *p){if(p!=0)func_080CFAE4(p);}
static inline EntryCS *AllocElemsCS(u32 n){return n!=0?(EntryCS*)allocCS(n*16):0;}
static inline void FillInsertCS(VecCS *v,EntryCS *pos,u32 n,const EntryCS *x){
 u32 old_size=v->end-v->begin;
 u32 len=old_size+*maxCS(&old_size,&n);
 EntryCS *new_start=AllocElemsCS(len);
 EntryCS *new_finish;
 new_finish=new_start;
 new_finish=UCopy(v->begin,pos,new_finish);
 if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}
 else new_finish=UFillN(n,new_finish,x);
 {EntryCS *l=v->end;DestroyCS(v->begin,l);}
 DeallocateCS(v->begin);
 {u32 ec=len*16;ec+=(u32)new_start;v->begin=new_start;v->end=new_finish;v->capEnd=(EntryCS*)ec;}
}
static inline void insertCS(VecCS *v,EntryCS *val){
 if(v->end!=v->capEnd){if(v->end!=0){lblV: *v->end=*val;}v->end++;}
 else FillInsertCS(v,v->end,1,val);
}

static inline void F20V(VecCS *v0, ElemCE *out, void *s, u32 v, u32 c) { VecCS *vv = v0; DmaTransfer_BuildCopyDescriptor(out, s, (MEM_VRAM + 0x10000) + (v << 5), c); { ElemCE *cp = out; insertCS(vv, cp); } }
static __inline__ ResDescCE frameCE2(u8 *base, i32 off, u8 *spr) {
 void *res;u32 *vt;u32 index;u8 **ap;u32 oo;
 res=*(void**)(base+off);vt=*(u32**)res;index=*(u16*)(spr+12);ap=(u8**)(base+off+4);oo=index*4;
 return ((ResDescCE(*)(void*,u16))vt[4])(res,*(u16*)(*ap+oo));
}
static __inline__ ResDescCE frameCE(u8 *base, i32 off, u8 *spr) {
 void *res;u32 *vt;u32 index;
 res=*(void**)(base+off);vt=*(u32**)res;index=*(u16*)(spr+12);index*=4;
 return ((ResDescCE(*)(void*,u16))vt[4])(res,*(u16*)(*(u8**)(base+off+4)+index));
}
static inline ElemCE *FillCE(ElemCE *p,u32 n,ElemCE *elem){ElemCE *q=p;if(n==1){if(q)*q=*elem;++q;}else{u32 count=n;while(count != 0){if(q)*q=*elem;--count;++q;}}return q;}
void func_080CDFA0(u8 *o)
{
    CfgCE cfg;
    ResDescCE rd;
    ElemCE elem;

    ElemCE *e;
    void *srcB;
    i32 one;
    i32 one2;
    i32 spr;
    i32 zero;
    i32 mode;
    u8 *pf;
    u8 *spr50;
    u8 *spr88;
    u8 *obj14;
    u8 *obj4;
    u8 *objC;

    pf = o + 0x80;
    zero = 0;
    one = 1;
    *pf = one;
    *(u8 *)(o + 0xB8) = one;
    cfg.x = zero;
    cfg.y = zero;
    cfg.tile = zero;
    cfg.pal = zero;
    cfg.flag = zero;
    cfg.arg0C = zero;
    cfg.b10 = 0;
    cfg.b11 = 0;
    cfg.mode2 = zero;
    cfg.b18 = 0;

    if (*pf != 0) {
        mode = *(i32 *)((u8 *)*(u32 *)o + 0x88);
        spr50 = o + 0x50;
        if (mode == 3) {
            func_0805E634(spr50);
        }
        rd=frameCE(o,0x50,spr50);

        cfg = *(CfgCE *)(o + 0x64);
        cfg.x = *(u16 *)(o + 0x4C);
        cfg.y = *(u16 *)(o + 0x4E);
        cfg.flag = one;
        obj14 = o + 0x14;
        cfg.tile = TilePaletteManager_PalettePool_HandleToIndex(obj14, *(i32 *)(obj14 + 4));
        obj4 = o + 4;
        cfg.pal = TilePaletteManager_TilePool_ResolveHandle(obj4, *(i32 *)(obj4 + 4));
        cfg.b18 = 1;
        func_0805E6E0(SceneContext_GetResourceQueue(*(void **)o), rd.a.ptr, ASzCE(&rd.a), &cfg);

        { VecCE *vec = SceneContext_GetTransferQueue(*(void **)o);
        void *sB = PtrCE(&rd.b);
        spr = TilePaletteManager_TilePool_ResolveHandle(obj4, *(i32 *)(obj4 + 4));
        F20V((VecCS *)vec, &elem, sB, spr, ASzCE(&rd.b)); }
    }

    if (*(u8 *)(o + 0xB8) != 0) {
        mode = *(i32 *)((u8 *)*(u32 *)o + 0x88);
        spr88 = o + 0x88;
        if (mode == 3) {
            func_0805E634(spr88);
        }
        rd=frameCE2(o,0x88,spr88);
        cfg = *(CfgCE *)(o + 0x9C);
        cfg.x = *(u16 *)(o + 0x84);
        cfg.y = *(u16 *)(o + 0x86);
        
        cfg.flag = one2 = 1;
        obj14 = o + 0x14;
        cfg.tile = TilePaletteManager_PalettePool_HandleToIndex(obj14, *(i32 *)(obj14 + 4));
        objC = o + 0xC;
        cfg.pal = TilePaletteManager_TilePool_ResolveHandle(objC, *(i32 *)(objC + 4));
        cfg.b18 = 1;
        func_0805E6E0(SceneContext_GetResourceQueue(*(void **)o), rd.a.ptr, ASzCE(&rd.a), &cfg);

        { VecCE *vec = SceneContext_GetTransferQueue(*(void **)o);
        srcB = PtrCE(&rd.b);
        spr = TilePaletteManager_TilePool_ResolveHandle(objC, *(i32 *)(objC + 4));
        F20V((VecCS *)vec, &elem, srcB, spr, ASzCE(&rd.b)); }
    }
}
