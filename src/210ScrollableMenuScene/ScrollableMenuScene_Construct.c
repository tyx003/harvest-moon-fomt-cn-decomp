/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_Construct func_0800844C
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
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



typedef struct Fields75 {u16 a,b,c,d,e;u32 f;u8 g,h;u32 i;u8 j;} Fields75;
typedef struct Anim75 {void *obj;u16 *table;u32 a;u16 index;u8 pad[6];} Anim75;
typedef struct Sprite75 {u16 x,y;Anim75 anim;Fields75 fields;u8 flag;} Sprite75;
typedef struct Obj75 {u32 root,vt,state;u32 asset[12];Sprite75 sprites[4];u8 flag;} Obj75;
typedef struct Data75 {u32 w[8];} Data75;typedef struct AV75 {void*d[4];Data75(*bundle)(void*,u32);} AV75;typedef struct Ar75 {AV75*table;} Ar75;static inline u16 seqAt(u16**s,u32 o){return *(u16*)((u8*)*s+o);}static inline Data75 getB75(AV75*t,Ar75*a,u32 id){return t->bundle(a,id);}static inline Data75 frame75(Anim75*c){AV75*t=((Ar75*)c->obj)->table;u32 i=c->index;u16**tp=&c->table;u32 o=i*4;u16*tb=*tp;return getB75(t,c->obj,*(u16*)((u8*)tb+o));}
typedef struct Size75 {u16 x,y;} Size75;
extern u8 D_080E6FA8[],D_082AD1F0[];extern void *D_080F97CC;extern u32 D_080F97D0;extern void *D_080F97D4;extern u16 D_080FB916[];
void SceneContext_Construct(void*);void SceneContext_SetDisplayFlagAndWait(void*);Vec *SceneContext_GetTransferQueue(void*);u16 *SceneContext_GetDisplayRegs(void*);
void func_0805E410(void*,void*);void func_0805E568(void*,void*,i32,i32);
void DmaTransfer_FillMemoryDma3(i32,void*,u32);void DmaTransfer_CopyMemoryDma3(void*,void*,u32);
void func_080510AC(void*,i32,i32,i32,i32,i32,i32);void func_0804E81C(void*,i32,i32,i32,i32,i32);void func_0804E2D4(u32,void*,i32,i32,i32);
typedef struct Half75 {u32 h:16;} __attribute__((packed,aligned(2))) Half75;
static inline Half75* half75(Half75*p,u16 v){p->h=v;return p;}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline u16 getHalf75(Half75 v){return v.h;}
static inline u16 reg75(volatile u16*p,u16 v){*p=v;return v;}
static inline void pos75(u16*p,u16 x,u16 y){p[0]=x;p[1]=y;}
static inline void up75(void*s,void*d){DmaTransfer_CopyMemoryDma3(s,d,64);}
static inline i32 rd75(i32*p){return *p;}
static inline void anim75(Anim75*a,void*asset,i32 seq){func_0805E568(a,asset,seq,256);}
static inline void fields75(Fields75*f){u8 zero;zero=0;f->a=0;f->b=0;f->c=0;f->d=0;f->e=0;f->f=0;f->g=zero;f->h=zero;f->i=0;f->j=zero;}
static inline Size75 *size75b(Size75*a,Size75*b,u16 x,u16 y){a->x=x;b->y=y;return a;}
static inline Size75 *size75c(Size75*a,Size75*xa,Size75*b,u16 x,u16 y){xa->x=x;b->y=y;return a;}
static inline Size75 *size75(Size75*p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void build75(Elem*e,i32 src,i32 dest,i32 n){DmaTransfer_BuildCopyDescriptor(e,src,dest,n);}
typedef struct Part75 {i32 ptr;u16 count;} Part75;
static inline void fromPart75(Elem*e,Part75*p){i32 ptr,n;ptr=p->ptr;n=0;if(ptr)n=p->count;build75(e,ptr,(MEM_PALETTE + 0x200),n);}
static inline void fields75z(Fields75*f,u8 zero){f->a=0;f->b=0;f->c=0;f->d=0;f->e=0;f->f=0;f->g=zero;f->h=zero;f->i=0;f->j=zero;}
static inline void spr75(Sprite75*s,u16 x,u16 y,void*asset,i32 seq){u8 z=0;s->x=x;s->y=y;anim75(&s->anim,asset,seq);fields75z(&s->fields,z);s->flag=z;}
Obj75 *func_08075AD8(Obj75*p,u8 flag){
volatile i16 sh;u8 gap[4];u8 tiles[128];Data75 data;Elem elem;Size75 size;
u16 *coord;void *pal;u8 *dest;u16 *ids;i32 i;Vec*v;i32 value,n;
{void*t=gap;}SceneContext_Construct(p);p->vt=(u32)D_080E6FA8;p->state=0;func_0805E410(p->asset,D_082AD1F0);
spr75(&p->sprites[0],232,24,p->asset,0);
spr75(&p->sprites[1],232,152,p->asset,1);
spr75(&p->sprites[2],232,8,p->asset,2);
spr75(&p->sprites[3],0,8,p->asset,3);
p->flag=flag;SceneContext_SetDisplayFlagAndWait(p);
SceneContext_GetDisplayRegs(p)[5]=(sh=0x1e41);
SceneContext_GetDisplayRegs(p)[6]=(sh=0x1d40);
SceneContext_GetDisplayRegs(p)[7]=(sh=0x3f42);
SceneContext_GetDisplayRegs(p)[4]=(sh=0x1c48);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE000),0x2000);DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),32);
SceneContext_GetDisplayRegs(p)[0]=(sh=0x1f40);
DmaTransfer_CopyMemoryDma3(D_080F97CC,(void*)MEM_VRAM,D_080F97D0);
DmaTransfer_FillMemoryDma3(0x30003,(void*)(MEM_VRAM + 0xF800),0x800);
SceneContext_GetDisplayRegs(p)[15]=(sh=0);
func_080510AC((void*)(MEM_VRAM + 0xE800),0,29,30,3,0,0);
SceneContext_GetDisplayRegs(p)[13]=(sh=488);
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x8000),32);DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0xE000),0x800);func_0804E81C((void*)(MEM_VRAM + 0xE008),1,22,2,0,32);
{u16*r=(u16*)SceneContext_GetDisplayRegs(p);*(volatile u16*)&sh=0xfffc;r[9]=0xfffc;}
pal=D_080F97D4;DmaTransfer_CopyMemoryDma3(pal,(void*)MEM_PALETTE,32);DmaTransfer_CopyMemoryDma3(pal,(void*)(MEM_PALETTE + 0x200),32);
ids=D_080FB916;
/* ABI: ROM parity keeps these 32-bit shifts by >=32; the resulting UB is intentional. */
{i32 i;u8*buf;Size75*sz,*xa,*base;u16 two;i=0;xa=(Size75*)&size;base=(Size75*)((u8*)&size+((u32)xa>>32)+(((u32)xa&1)>>1));for(;i<10;){u16 id=D_080FB916[i];u32 off=HZ(id)+184;two=2;buf=tiles;sz=base;xa=(Size75*)((u8*)sz+((u32)sz>>32));xa->x=two;do{do{sz->y=two;}while(0);}while(0);func_0804E2D4(*(u32*)xa,tiles,0,0,id+(off-184));DmaTransfer_CopyMemoryDma3(buf,(u8*)(MEM_VRAM + 0x2400)+i*128,128);do{i++;}while(0);} i=100; i=101; i=102; i=103; i=104;}
data=frame75(&p->sprites[3].anim);
{Vec*t=SceneContext_GetTransferQueue(p);Part75*pp=(Part75*)&data.w[4];i32 a=rd75(&pp->ptr);i32 n=0;if(a)n=pp->count;v=t;build75(&elem,a,(MEM_PALETTE + 0x200),n);}{Elem*ep=&elem;PushBack(v,ep);} i=100; i=101;
    return p;
}
