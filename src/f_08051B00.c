/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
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
    new_finish = UCopy(((volatile Vec*)v)->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { u32 cap = len * 16; cap += (u32)new_start; v->begin = new_start; v->end = new_finish; v->cap = (Elem *)cap; }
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
extern void *SceneContext_GetResourceQueue(void*);
extern i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
extern void func_0805E634(void*);
extern void func_0805E6E0(void*,void*,u32,void*);
extern void func_080D314C(void*,void*,i32);
typedef struct { i16 x,y,a,b,c; i32 d;u8 e,f; i32 g;u8 h;} Panel51;
typedef struct {void *p;u16 n;} Part51;
typedef struct {Part51 a,b,c,d;} Blob51;
typedef union {Blob51 b; Elem e;} Temp51;
static inline void InitPanel51(Panel51*p){
p->x=0;p->y=0;p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;
}
static inline void InitPart51(Part51*p){p->p=0;p->n=0;}
static inline Temp51 GetFrame(u8 *o,u8 *a,u32 t){void *res=*(void**)a;void *vt=*(void**)res;u32 idx=*(u16*)(a+0xc)*4;return ((Temp51 (*)(void*,u32))(*(void**)((u8*)vt+0x10)))(res,*(u16*)(*(u8**)(o+t)+idx));}
static inline void Xfer51(Elem *e,void*src,i32 dst,u32 n){DmaTransfer_BuildCopyDescriptor(e,(i32)src,dst,n);}
static inline u32 ResSize(Part51 *r){return r->p?r->n:0;}
static inline Elem *MakeUpload(Elem *e,void *s,i32 d,i32 z){DmaTransfer_BuildCopyDescriptor(e,(i32)s,d,z);return e;}
static inline void PushC(Elem *r,Vec *v0,void *p,u32 val,u32 n,i32 base){Vec*v=v0;PushBack(v,MakeUpload(r,p,(val<<5)+base,n));}
static inline void Draw51(void*root,Part51*r,Panel51*d){void*qq=r->p;u32 m=0;if(qq)m=r->n;func_0805E6E0(root,qq,m,d);}
static inline void SetCH(Panel51*d,u8 h,u32 c){d->c=c;d->h=h;}
static inline void SetCH2(Panel51*d,i32 h,i32 c){d->c=c;d->h=h;}
typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
extern i32 func_080D30D0(void *, void *, u16, TargetFn);
static inline void callF(Temp51 *out, void *m, u16 k, TargetFn *fn){func_080D30D0(out,m,k,*fn);}
static inline void GetF(Temp51 *t,u8 *o,u8 *a,u32 k){void *res=*(void**)a;u8 *vt=*(u8**)res;u32 idx=*(u16*)(a+0xc)*4;callF(t,res,*(u16*)(*(u8**)(o+k)+idx),(TargetFn*)(vt+16));}
void func_08051B00(u8*p){
Panel51 panel;
Blob51 parts;
Temp51 temp;
u8 *q;

void *src;
i32 idx;
u16 n;
void *sink;u32 one;
InitPanel51(&panel);InitPart51(&parts.a);InitPart51(&parts.b);InitPart51(&parts.c);InitPart51(&parts.d);
if(*(i16*)(p+0x8b8)>0){
{u8*a=p+0x40;func_0805E634(a);GetF(&temp,p,a,0x44);}
func_080D314C(&temp,&temp,32);
parts=temp.b;panel=*(Panel51*)(p+0x54);
panel.x=232;panel.y=26;q=p+0xa8;
panel.b=TilePaletteManager_TilePool_ResolveHandle(q,*(i32*)(q+4));
{u8*r=p+0xb0;panel.a=TilePaletteManager_PalettePool_HandleToIndex(r,*(i32*)(r+4));}
{i16 h[1];panel.c=(h[0]=1,one=1);panel.h=h[0];}
{Vec*v=SceneContext_GetTransferQueue(p);void*p1=parts.b.p;u32 val=TilePaletteManager_TilePool_ResolveHandle(q,*(i32*)(q+4));PushC(&temp.e,v,p1,val,ResSize(&parts.b),(MEM_VRAM + 0x10000));}
{void*root=SceneContext_GetResourceQueue(p);void*q0=parts.a.p;void*qq=q0;u32 m=0;if(qq)m=parts.a.n;func_0805E6E0(root,qq,m,&panel);}
}
if(*(i16*)(p+0x8b8)<=31){
{u8*a=p+0x74;func_0805E634(a);GetF(&temp,p,a,0x78);}
func_080D314C(&temp,&temp,32);
parts=temp.b;panel=*(Panel51*)(p+0x88);
panel.x=232;panel.y=152;q=p+0xa8;
panel.b=TilePaletteManager_TilePool_ResolveHandle(q,*(i32*)(q+4))+4;
{u8*r=p+0xb0;panel.a=TilePaletteManager_PalettePool_HandleToIndex(r,*(i32*)(r+4));}
{i16 h[1];panel.c=(h[0]=1,one=1);panel.h=h[0];}
{Vec*v=SceneContext_GetTransferQueue(p);void*p1=parts.b.p;u32 val=TilePaletteManager_TilePool_ResolveHandle(q,*(i32*)(q+4));PushC(&temp.e,v,p1,val,ResSize(&parts.b),(MEM_VRAM + 0x10080));}
{void*root=SceneContext_GetResourceQueue(p);void*q0=parts.a.p;void*qq=q0;u32 m=0;if(qq)m=parts.a.n;func_0805E6E0(root,qq,m,&panel);}
}
}
