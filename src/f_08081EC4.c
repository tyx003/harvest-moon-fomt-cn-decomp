/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 w[4]; } GXCmd;
typedef struct { GXCmd *begin,*end,*unused,*cap; } GXVec;
typedef struct { u32 ptr; u16 n; } GXPart;
typedef struct { GXPart p[4]; } GXFrame;
typedef struct { void *obj; u16 *seq; u32 pad; u16 index; u8 rest[6]; } GXAnim;
typedef struct { u16 a,b,c,d,e; u32 f; u8 g,h; u32 i; u8 j; } GXConfig;
extern u8 D_083ED9FC[];
void func_0805E410(void*,void*);
void func_0805E568(void*,void*,i32,i32);
void func_0805E5A4(void*,u16);
void func_0800DB0C(void*,i32);
u16 func_0800DB40(void*);
void func_080D336C(void*,void*,u32,void*);
void func_080D314C(void*,void*,i32);
GXVec *SceneContext_GetTransferQueue(void*);
void DmaTransfer_BuildCopyDescriptor(void*,u32,u32,u32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
void func_0804E81C(void*,u32,i32,i32,i32,i32);
static inline const u32 *GXMax(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *GXAllocate(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0)p=func_080D3378(bytes);return p;}
static inline GXCmd *GXAllocElems(u32 n){return n!=0?(GXCmd*)GXAllocate(n*16):0;}
static inline GXCmd *GXUCopy(GXCmd *first,GXCmd *last,GXCmd *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline GXCmd *GXUFillN(u32 n,GXCmd *first,const GXCmd *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void GXDestroy(GXCmd *first,GXCmd *last){for(;first!=last;first++){}}
static inline void GXDeallocate(GXCmd *p){if(p!=0)func_080CFAE4(p);}
static inline void GXFillInsert(GXVec *v,GXCmd *pos,u32 n,const GXCmd *x){u32 old_size=v->end-v->begin;u32 len=old_size+*GXMax(&old_size,&n);GXCmd *new_start=GXAllocElems(len);GXCmd *new_finish;new_finish=new_start;new_finish=GXUCopy(v->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else{new_finish=GXUFillN(n,new_finish,x);}{GXCmd *l=v->end;GXDestroy(v->begin,l);}GXDeallocate(v->begin);{GXCmd *ec=new_start+len;v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline void GXAppend(GXVec *v,const GXCmd *x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else{GXFillInsert(v,v->end,1,x);}}
static inline void GXAppendB(GXVec *v,const GXCmd *x){if(v->end!=v->cap){if(v->end!=0)do{do{do{*v->end=*x;}while(0);}while(0);}while(0);v->end++;}else{GXFillInsert(v,v->end,1,x);}}
static inline void GXInitPart(GXPart *p,u32 z){p->ptr=z;p->n=z;}
typedef struct { void *vt; u8 *p4, *p8, *pC, *p10, *p14, *p18, *p1C; u16 c20, c22, c24, c26, c28, c2A, c2C; } Sprite;
typedef struct { void *f0; void *f4; u8 pad0[4]; u16 cC, cE, c10; u8 c12; } Sub;
typedef struct { u16 a, b, c, d, e, pad; i32 f; u8 g, h; u16 pad1; i32 i; u8 j; } State;
typedef struct { i32 x; u16 y; } Pos;
typedef struct { Pos a, b, c, d; } Quad;
static inline void InitSub(u8 *a,u8 *b){func_0805E568(b,a,0,256);}
static inline void InitPos(Pos *p, u32 z) { p->x=z; p->y=z; }
void func_08081EC4(void *obj,i32 item,u32 index,i32 row){
    Sprite a;
    u16 mk[2];
    Sub b;
    State c;
    volatile u8 flag;
    Quad t;
    Quad v;
    u8 itm[4];
    u8 z8;
    u32 z32;
    Sub *bp;
    void *m;
    void *vt;
    u16 val;
    void *out;
    GXVec *vec;
    func_0805E410(&a, D_083ED9FC);
    mk[0] = 0; mk[1] = 0; z8 = 0; z32 = 0;
    InitSub((u8 *)&a,(u8 *)&b);
    c.a = z32; c.b = z32; c.c = z32; c.d = z32; c.e = z32; c.f = z32;
    c.g = z8; c.h = z8; c.i = z32; c.j = z8;
    flag = z8;
    InitPos(&t.a,z32); InitPos(&t.b,z32); InitPos(&t.c,z32); InitPos(&t.d,z32);
    bp = &b;
    func_0800DB0C(itm,item);
    func_0805E5A4(bp, func_0800DB40(itm));
    m = b.f0;
    vt = *(void **)m;
    val = *(u16 *)(*(u8 * volatile *)&b.f4 + ((u32)bp->cC << 2));
    out=&v;
    (*(void (**)(void *, void *, i32))((u8 *)vt + 0x10))(out, m, val);
    out = &t; func_080D314C(&v, &v, sizeof(*(Quad *)out));
    t = v;
    {u32 tile;tile=index*2+0x30C;
    {GXVec *got=SceneContext_GetTransferQueue(obj);u32 source=*(u32*)((u8*)&t+8);vec=got;DmaTransfer_BuildCopyDescriptor(&v,source,(tile<<5)+MEM_VRAM,128);}
    GXAppend(vec,(GXCmd*)((u8*)&a+136));
    {GXVec *got=SceneContext_GetTransferQueue(obj);u32 source=*(u32*)((u8*)&t+16);vec=got;DmaTransfer_BuildCopyDescriptor(&v,source,((index>>1)<<5)+(MEM_PALETTE + 0x20),32);}
    GXAppendB(vec,(GXCmd*)((u8*)&a+136));
    func_0804E81C((u8*)*(void**)((u8*)*(void**)((u8*)obj+0x1C)+0x18)+(row<<6)+index*2,(u16)tile,2,2,(u16)((index>>1)+1),32);}
    a.vt = (void *)D_080E4E68;
}
