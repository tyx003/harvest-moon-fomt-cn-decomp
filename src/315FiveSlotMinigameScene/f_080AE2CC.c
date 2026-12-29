/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*cap;} VecCS;
typedef struct {i16 x,y;} Pair;
typedef struct {u32 a,b;} Desc;
typedef struct {i32 v[5];} Pos5;
typedef struct {i32 v[10];} Crd5;
typedef struct {i16 a,b,c,d,e; i32 f; u8 g,h; i32 i; u8 j;} Spr;
void DmaTransfer_CopyMemoryDma3(u32,u32,u32);
void func_080AE104(void *);
void DmaTransfer_FillMemoryDma3(u32,void *,u32);
void func_0804E98C(u32,u8 *,i32);

void func_0804E780(u32,void *,i32,i32,u8 *,i32,i32);
Desc func_0804E8BC(i32,i32,u32,i32,i32,i32,i32);
void *func_080005D4(u32);
void func_08000608(void *);
void *func_0805E568(void *,i32,i32,i32);
void func_0805E5A4(void *,i32);
VecCS *SceneContext_GetTransferQueue(void *);
u32 TilePaletteManager_TilePool_ResolveHandle(void *,u32);
void DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
void *func_080D314C(void *,const void *,u32);

void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline EntryCS *AllocElems(u32 n) { return n != 0 ? (EntryCS *)Allocate(n * sizeof(EntryCS)) : 0; }
static inline EntryCS *UCopy(EntryCS *first, EntryCS *last, EntryCS *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline EntryCS *UFillN(u32 n, EntryCS *first, const EntryCS *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(EntryCS *first, EntryCS *last) { for (; first != last; first++) { } }
static inline void Deallocate(EntryCS *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(VecCS *v, EntryCS *pos, u32 n, const EntryCS *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryCS *new_start = AllocElems(len); EntryCS *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryCS *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryCS *ec = (EntryCS *)(len * sizeof(EntryCS) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline EntryCS *MakeUp(EntryCS *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
static inline void PushBack(VecCS *v, const EntryCS *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline EntryCS *UCopyJ(EntryCS *first, EntryCS *last, EntryCS *result) { goto test; do { if (result != 0) { *result = *first; } do { first++; } while (0); result++; test:; } while (first != last); return result; }
static inline void FillInsertJ(VecCS *v, EntryCS *pos, u32 n, const EntryCS *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryCS *new_start = AllocElems(len); EntryCS *new_finish; new_finish = new_start; new_finish = UCopyJ(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryCS *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryCS *ec = (EntryCS *)(len * sizeof(EntryCS) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBackJ(VecCS *v, const EntryCS *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsertJ(v, v->end, 1, x); } }
static inline void PushC(EntryCS*r,VecCS*v0,i32 p,u32 val,u32 n,i32 base){VecCS*v=v0;PushBack(v,MakeUp(r,p,(val<<5)+base,n));}
static inline void PushCJ(EntryCS*r,VecCS*v0,i32 p,u32 val,u32 n,i32 base){VecCS*v=v0;PushBackJ(v,MakeUp(r,p,(val<<5)+base,n));}
static inline void PushE(EntryCS*r,VecCS*v0,u8*t,i32 d){VecCS*v;i32 data=CF(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=CF(t,u16,4);v=v0;{EntryCS*e=MakeUp(r,a,d,count);PushBack(v,e);}}}
static inline Spr *G(Spr **pp){return *pp;}
static inline u32 Sz(u16 *q, u16 x, u16 y){ q[0]=x; q[1]=y; return *(u32*)q; }
static inline void Clr(u16 *sz, u16 w, u16 h, i32 c, u8 *p){ sz[0]=w; sz[1]=h; func_0804E5C8(*(u32*)sz, p+0xC, c); }
static inline void Drw(i32 f, u16 *sz, u16 w, u16 h, u8 *buf, u8 *p, i32 z){ sz[0]=w; sz[1]=h; func_0804E780(*(u32*)sz, p+0xC, 0, 0, buf, z, f); }
static inline void Box(u8 *p, u8 *buf, u16 *s1, u16 w, u16 h, i32 z){ s1[0]=w; s1[1]=h; func_0804E5C8(*(u32*)s1, p+0xC, z); Drw(1, s1+2, w, h, buf, p, z); }
static inline u32 Tile(u8 *q){return TilePaletteManager_TilePool_ResolveHandle(q,CF(q,u32,4));}
static inline void Reset(void **slot,void *n){if(n!=*slot)func_08000608(*slot);*slot=n;}
static inline Spr *NewSpr(void){Spr *s=func_080005D4(0x1C);s->a=0;s->b=0;s->c=0;s->d=0;s->e=0;s->f=0;s->g=0;s->h=0;s->i=0;s->j=0;return s;}
typedef union { struct { EntryCS e; BlockCS r; } a; BlockCS r2; Pos5 pos; } TU;
#define LOADREC(R,TY,SLOT,DST,SRC) { BlockCS *dst_=(BlockCS*)(DST); u8 *an=*(u8**)(SLOT); i32 *vt=*(i32**)*(void**)an;  { u16 off = *(u16*)(an+12); u16 idx = *(u16*)((u8*)*(void**)(an+4)+(off<<2)); R=((TY(*)(void*,i32))vt[4])(*(void**)an,idx); }  func_080D314C(&(R),&(R),0x20); *dst_=SRC; }
typedef struct {u8 pad[0x10]; i16 f;} Ctl;
#define LOADREC1(R,SLOT,DST) { BlockCS *dst_=(BlockCS*)(DST); u8 *an=*(u8**)(SLOT); i32 *vt=*(i32**)*(void**)an; { u16 off=*(u16*)(an+12); u16 idx=*(u16*)((u8*)*(void**)(an+4)+(off<<2)); u32 k_=(idx>>16)+24; ((void(*)(BlockCS*,void*,i32))vt[4])((BlockCS*)((u8*)buf+k_), *(void**)an, idx); } func_080D314C(&(R),&(R),0x20); *dst_=R; }
#define SL(o) (*(void**)(p+(o)))
#define SP(o) (*(Spr**)(p+(o)))
static inline u8 *Fi(u8 *o,i32 i,u32 k,u32 off){u8 *b=(u8 *)(i*k+(u32)o);return b+=off;}
#define ASSIGN(slot,value) {void *v_=(value);void **s_=(void **)(slot);if(v_!=*s_)func_08000608(*s_);*s_=v_;}
#define ASSIGNK(o,i,kv,K,value) {void *v_=(value);u8 *s_=(u8 *)((i)*4+(u32)(o));kv=K;s_+=kv;if(v_!=*(void **)s_)func_08000608(*(void **)s_);*(void **)s_=v_;}
#define S(k) (*(Spr**)Fi(p,i,4,k))
#define S1 (((Spr**)(p+0x6E0))[i])
void func_080AE2CC(u8 *p) {
    u8 buf[8];
    EntryCS e;
    BlockCS r1;
    i32 coords[5][2];
    u16 pa[2];
    u16 pb[2];
    i32 i;

    DmaTransfer_CopyMemoryDma3(*(u32*)0x080F97D4, (MEM_PALETTE + 0x3C0), 0x20);
    func_080AE104(p);
    *(u16*)(MEM_PALETTE + 0x24A)=*(u16*)(MEM_PALETTE + 0x3C2);*(u16*)(MEM_PALETTE + 0x24C)=*(u16*)(MEM_PALETTE + 0x3C4);*(u16*)(MEM_PALETTE + 0x24E)=31;*(u16*)(MEM_PALETTE + 0x250)=0x675E;
    DmaTransfer_FillMemoryDma3(0, p+0x440, 8);
    func_0804E98C(p[0x90B], buf, 0);
    *(u16*)(MEM_PALETTE + 0x240)=0x3E0;*(u16*)(MEM_PALETTE + 0x242)=0x303;*(u16*)(MEM_PALETTE + 0x244)=0x4F15;*(u16*)(MEM_PALETTE + 0x246)=0x7FFF;*(u16*)(MEM_PALETTE + 0x248)=0x52F8;
    Box(p, buf, pa, 4, 2, 0);



    { u32 tile; u32 size; PushBack(SceneContext_GetTransferQueue(p), MakeUp(&e, (i32)(p+0xC), (tile=Tile(p+0x888), size=0x100, (MEM_VRAM + 0x10000)+tile*32), size)); }
    { Desc *dp = (Desc*)(p+0x440); *dp = func_0804E8BC(0xC8, 8, Tile(p+0x888), 2, 0, 2, 1); }

    {
      Reset(&SL(0x4B0), func_0805E568(func_080005D4(0x14), CF(p,i32,0x41C), 0, 0x100));
      Reset(&SL(0x4B4), NewSpr());
      func_0805E5A4(SL(0x4B0), 0);
      SP(0x4B4)->a = 0x40; SP(0x4B4)->b = 0x40;
      {Spr *s=SP(0x4B4); s->d = Tile(p+0x890);}
      SP(0x4B4)->c = 3;
      LOADREC1(r1, &SL(0x4B0), p+0x4B8);
      {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1=p+0x4c0;i32 p1=CF(f1,i32,0);u32 val=Tile(p+0x890);PushC(&e,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
      PushE(&e,SceneContext_GetTransferQueue(p),p+0x4c8,(MEM_PALETTE + 0x260));
    }
    {
      Reset(&SL(0x4D8), func_0805E568(func_080005D4(0x14), CF(p,i32,0x424), 0, 0x100));
      Reset(&SL(0x4DC), NewSpr());
      func_0805E5A4(SL(0x4D8), 0);
      SP(0x4DC)->a = 0xC0; SP(0x4DC)->b = 0;
      {Spr *s=SP(0x4DC); s->d = Tile(p+0x8A0);}
      SP(0x4DC)->c = 4; SP(0x4DC)->e = 1; SP(0x4DC)->j = 1;
      LOADREC(e, EntryCS, &SL(0x4D8), p+0x4E0, *(BlockCS*)&e);
      {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1=p+0x4e8;i32 p1=CF(f1,i32,0);u32 val=Tile(p+0x8A0);PushC(&e,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
      PushE(&e,SceneContext_GetTransferQueue(p),p+0x4f0,(MEM_PALETTE + 0x280));
    }
    {
      Reset(&SL(0x500), func_0805E568(func_080005D4(0x14), CF(p,i32,0x428), 0, 0x100));
      Reset(&SL(0x504), NewSpr());
      ((Ctl*)SL(0x500))->f = 0x100;
      SP(0x504)->a = p[0x8E0]; SP(0x504)->b = 0x40;
      {Spr *s=SP(0x504); s->d = Tile(p+0x8B0);}
      SP(0x504)->c = 5; SP(0x504)->e = 1; SP(0x504)->j = 1;
    }
    { void *a = func_0805E568(func_080005D4(0x14), CF(p,i32,0x428), 0, 0x100);
      Reset(&SL(0x528), a);
      func_0805E5A4(a, 0x91A);
      LOADREC(e, EntryCS, &SL(0x528), p+0x530, *(BlockCS*)&e);
      {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1=p+0x538;i32 p1=CF(f1,i32,0);u32 val=Tile(p+0x8A8);PushCJ(&e,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
      PushE(&e,SceneContext_GetTransferQueue(p),p+0x540,(MEM_PALETTE + 0x3A0));
    }
    { Spr *s = NewSpr();
      Reset(&SL(0x52C), s);
      s->d = Tile(p+0x8A8);
      SP(0x52C)->c = 0xD; SP(0x52C)->e = 1; SP(0x52C)->j = 1; SP(0x52C)->b = 0x40;
    }
    *(Pos5*)&e = *(const Pos5*)0x08107070;
    { i = 0;
      do { u8 *q; u8 *xs; i32 *ap; Spr *s = NewSpr(); void **sl_=(void**)(p+0x6E0)+i; q=p+0x8A8; xs=(u8*)&e; if(s!=*sl_)func_08000608(*sl_); *sl_=s; ap=(i32*)(xs+i*4); s->d = Tile(q); {u16 f1[1]; f1[0]=1; S1->c = 0xD; S1->e = 1; S1->j = f1[0];} S1->a = *ap; i++; } while (i <= 4);
    }
    *(Crd5*)coords = *(const Crd5*)0x08107084;
    { u32 k; i = 0;
    do {
        ASSIGN(Fi(p,i,4,0x550), func_0805E568(func_080005D4(0x14), CF(p,i32,0x42C), 0, 0x100));
        ASSIGNK(p,i,k,0x564,NewSpr());
        S(k)->a = coords[i][0];
        S(k)->b = coords[i][1];
        {Spr *s=S(k); s->d = Tile(p+0x8B8) + i*4;}
        {u16 f1[1]; f1[0]=1; S(k)->c = 9; S(k)->e = 1; S(k)->j = f1[0];}
        i++;
    } while (i <= 4); }
    { u32 k; i = 0;
    do {
        {void *v_=func_0805E568(func_080005D4(0x14), CF(p,i32,0x428), 0, 0x100);void **s_=(void **)Fi(p,i,4,0x618);if(v_!=*s_)func_08000608(*s_);*s_=(void*)((u32)v_+HZ(v_));}
        ASSIGNK(p,i,k,0x62C,NewSpr());
        CF(*(void**)Fi(p,i,4,0x618), i16, 0x10) = 0x100;
        {u32 t4=i*4; S(k)->a = *(i32*)((u8*)&e + t4) + HZ(i);}
        S(k)->b = ({u8 *q_=p+0x8E1; q_+=i; *q_;}) + HZ(i*4);
        {Spr *s=S(k); s->d = Tile(p+0x8C0) + i*4;}
        {u16 f1[1]; f1[0]=1; S(k)->c = 10; S(k)->e = 1; S(k)->j = f1[0];}
        i++;
    } while (i <= 4); }
    { u32 k; i = 0;
    do {
        ASSIGN(Fi(p,i,4,0x6F4), func_0805E568(func_080005D4(0x14), CF(p,i32,0x430), 0, 0x100));
        ASSIGNK(p,i,k,0x708,NewSpr());
        {u32 t4=i*4; S(k)->a = *(i32*)((u8*)&e + t4) - 0x11;}
        S(k)->b = ({u8 *q_=p+0x8E1; q_+=i; *q_;}) - 0x18;
        {Spr *s=S(k); s->d = Tile(p+0x8C8) + i*4;}
        {u16 f1[1]; f1[0]=1; S(k)->c = 11; S(k)->e = 1; S(k)->j = f1[0];}
        i++;
    } while (i <= 4); }
}
