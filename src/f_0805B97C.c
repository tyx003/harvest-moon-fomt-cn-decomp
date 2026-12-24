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

typedef struct { i16 x,y,a,b,c; i32 d; u8 e,f; i32 g; u8 h; } Panel;
typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
typedef struct { void *p; u16 n; } Part;
typedef struct { Part a,b,c,d; } Blob;
typedef union { Blob b; Elem e; } Temp;
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) TargetFn;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
extern i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
extern Vec *SceneContext_GetTransferQueue(void *);
extern void *SceneContext_GetResourceQueue(void *);
extern i32 func_0805E634(void *);
extern void func_0805E5A4(void *, i32);
extern void func_0805E6E0(void *, void *, u32, void *);
extern void func_0805C384(void *, void *, u32, void *, void *);
extern void func_0805E4D4(Temp *, void *, i32);
extern void *func_080D314C(void *, const void *, u32);
extern i32 func_080D30D0(void *, void *, u16, TargetFn);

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
static inline void InitPanel(Panel *p, void *v) { p->x=(i16)(i32)v; p->y=(i16)(i32)v; p->a=(i16)(i32)v; p->b=(i16)(i32)v; p->c=(i16)(i32)v; p->d=(i32)v; p->e=0; p->f=0; p->g=(i32)v; p->h=0; }
static inline void InitPart(Part *p, void *v) { p->p=v; p->n=(u16)(i32)v; }
static inline u32 ResSize(Part *r) { return r->p ? r->n : 0; }
static inline Elem *MakeUpload(Elem *e, void *s, i32 d, i32 z) { DmaTransfer_BuildCopyDescriptor(e, (i32)s, d, z); return e; }
static inline void PushC(Elem *r, Vec *v0, void *p, u32 val, u32 n, i32 base) { Vec *v=v0; PushBack(v, MakeUpload(r, p, (val<<5)+base, n)); }
static inline void callF(Temp *out, void *m, u16 k, TargetFn *fn) { func_080D30D0(out, m, k, *fn); }
static inline void GetF(Temp *t, u8 *o, u8 *a, u32 k) { void *res=*(void**)a; u8 *vt=*(u8**)res; u32 idx=*(u16*)(a+0xc); u8 **pp=(u8**)(o+k); u32 s=idx*4; callF(t, res, *(u16*)(*pp+s), (TargetFn*)(vt+16)); }
static inline void GetF2(Temp *t, u8 *o, u8 *a, u32 k) { u8 **pp=(u8**)(o+k); void *res=*(void**)a; u8 *vt=*(u8**)res; u32 idx=*(u16*)(a+0xc); u32 s=idx*4; callF(t, res, *(u16*)(*pp+s), (TargetFn*)(vt+16)); }
static inline void GetF3(Temp *t, u8 *o, u8 *a, u32 k) { void *res=*(void**)a; u8 *vt=*(u8**)res; u8 **pp=(u8**)(o+k); u32 idx=*(u16*)(a+0xc); u32 s=idx*4; callF(t, res, *(u16*)(*pp+s), (TargetFn*)(vt+16)); }
static inline u32 FrameIdx(u8 *o, u8 *a, u32 k) { u32 idx=*(u16*)(a+0xc); u8 **pp=(u8**)(o+k); u32 s=idx*4; return *(u16*)(*pp+s); }
static inline i32 palget(u8 *a) { return TilePaletteManager_PalettePool_HandleToIndex(a, *(i32*)(a+4)); }
static inline i32 tileget(u8 *a) { return TilePaletteManager_TilePool_ResolveHandle(a, *(i32*)(a+4)); }
static inline i32 RowX(u8 *r) { return *(i16*)(r+2); }
#define W(k) (*(i32*)(o+(k)))
#define HU(k) (*(u16*)(o+(k)))
#define HS(k) (*(i16*)(o+(k)))
#define B(k) (*(u8*)(o+(k)))
#define FRAMEX(bb,aa,kk) GetF(&temp,bb,aa,kk); func_080D314C(&temp,&temp,32); parts=temp.b;
#define FRAME(a,k) GetF(&temp,o,a,k); func_080D314C(&temp,&temp,32); parts=temp.b;
#define DRAW {void*root=SceneContext_GetResourceQueue(o);void*q0=parts.a.p;void*qq=q0;u32 m=0;if(qq)m=parts.a.n;func_0805E6E0(root,qq,m,&panel);}
#define PUSHT(q) {Vec*v=SceneContext_GetTransferQueue(o);void*p1=parts.b.p;u32 val=tileget(q);PushC(&temp.e,v,p1,val,ResSize(&parts.b),(MEM_VRAM + 0x10000));}
void func_0805B97C(u8 *o)
{
 Panel panel;
 Blob parts;
 Temp temp;
 u8 *sel;
 i32 j,k;
 u8 *other;
 u8 *row;
 u16 *scroll;
 i32 y;
 sel=0;
 InitPanel(&panel,sel);
 InitPart(&parts.a,sel); InitPart(&parts.b,sel);
 InitPart(&parts.c,sel); InitPart(&parts.d,sel);
{ i32 i;
 if(B(0x1107)&1) {
  func_0805E4D4(&temp,o+0xE0,0); parts=temp.b;
  panel.x=64; panel.y=64; panel.a=palget(o+0x5F8); panel.b=tileget(o+0x5F0);
  panel.c=2; panel.h=1; DRAW
 }
 if(HU(0x10cc)>0x5C0) {
  i=0;
  do {
   func_0805E5A4(o+0x1D0,i); GetF3(&temp,o,o+0x1D0,0x1D4); func_080D314C(&temp,&temp,32); parts=temp.b;
   panel.x=0x6D8-HU(0x10cc); panel.y=i*24+48;
   panel.a=palget(o+0x5C8); panel.b=tileget(o+0x5C0)+i*4; panel.c=2; panel.h=1; DRAW
   i++;
  }while(i<=3);
 }
 if(!(B(0x1107)&1)) {
  {u32 *dst=(u32*)(o+0x238); u8 *a=o+0x208; *dst=func_0805E634(a);}
  {u32 *dst=(u32*)(o+0x270); u8 *a=o+0x240; *dst=func_0805E634(a);}
  {u32 *dst=(u32*)(o+0x2A8); u8 *a=o+0x278; *dst=func_0805E634(a);}
  {u32 *dst=(u32*)(o+0x2E0); u8 *a=o+0x2B0; *dst=func_0805E634(a);}
  {u32 *dst=(u32*)(o+0x318); u8 *a=o+0x2E8; *dst=func_0805E634(a);}
  if(B(0x10ee)) {
   i32 v=HS(0x117e); k=0;
   if(v<=171) { k=2; if(v>85) k=1; }
   if(HS(0x10e8)!=k) { HS(0x10e8)=k; func_0805E5A4(o+0x320,HS(0x10e8)); }
   else {u32 *dst=(u32*)(o+0x350); u8 *a=o+0x320; *dst=func_0805E634(a);}
  }
  if(HS(0x1104)==24) {
   func_0805E634(o+0x390); func_0805E634(o+0x3C8); func_0805E634(o+0x400); func_0805E634(o+0x438);
  }
  i=0; do {
   u32 off=i*44; if(*(u16*)(o+off+0x112e)>1) switch(i) {
    case 0: func_0805E634(o+0x470); break;
    case 1: func_0805E634(o+0x4A8); break;
    case 2: func_0805E634(o+0x4E0); break;
    case 3: func_0805E634(o+0x518); break;
   }
   i++;
  }while(i<=3);
 }
 i=3;
 do {
  if(HS(0x1104)==24) {
   u32 off; other=0;
   switch(i) {
    case 0: sel=o+0x390; other=o+0x470; break;
    case 1: sel=o+0x3C8; other=o+0x4A8; break;
    case 2: sel=o+0x400; other=o+0x4E0; break;
    case 3: sel=o+0x438; other=o+0x518; break;
   }
   FRAMEX(sel,sel,4) panel=*(Panel *)(sel+20);
   off=i*44; {u8 *rb=o+0x1120; row=rb+off;}
   panel.x=RowX(row)-*(scroll=(u16 *)(o+0x10cc)); y=i*24+60; panel.y=y; panel.c=2;
   panel.a=palget(o+0x638); panel.b=tileget(o+0x628)+({u32 _v=FrameIdx(sel,sel,4)*2; u8 *_b=o+0x8ba; *(u16*)(_b+_v);}); panel.h=1; DRAW
   if(*(u16*)(o+off+0x112e)>1) {
    FRAMEX(other,other,4) panel=*(Panel *)(other+20);
    panel.x=RowX(row)-*scroll+16; panel.y=y; panel.c=2;
    panel.a=palget(o+0x638); panel.b=tileget(o+0x630)+({u32 _v=FrameIdx(other,other,4)*2; u8 *_b=o+0x8c2; *(u16*)(_b+_v);}); panel.h=1; DRAW
   }
  }
  switch(i) {
   case 0: sel=o+0x208; break;
   case 1: sel=o+0x240; break;
   case 2: {u8 f=B(0x10ee); sel=o+0x2E8; if(!f) sel=o+0x278;} break;
   case 3: sel=o+0x2B0; break;
  }
  FRAMEX(sel,sel,4) panel=*(Panel *)(sel+20);
  panel.x=RowX(({u32 off=i*44; u8 *rb=o+0x1120; rb+off;}))-HU(0x10cc);
  panel.y=i*24+60; panel.c=2; panel.b=tileget(o+i*24+0x658); panel.h=1;
  if((i32)(sel[48]<<30)<0) PUSHT(o+i*24+0x658)
  {void*q0=parts.a.p;void*qq=q0;u32 m=0;if(qq)m=parts.a.n;func_0805C384(o,qq,m,&panel,o+(i*24+0x658));}
  if(B(0x10ee) && i==2) {
   GetF2(&temp,o,o+0x320,0x324); func_080D314C(&temp,&temp,32); parts=temp.b; panel=*(Panel *)(o+0x334);
   panel.x=RowX(o+0x1178)-HU(0x10cc)-39; panel.y=76;
   panel.a=palget(o+0x5E8); panel.c=i; panel.h=1; panel.b=tileget(o+0x5E0)+FrameIdx(o,o+0x320,0x324)*4; DRAW
  }
  FRAME(o+0x588,0x58C) panel=*(Panel *)(o+0x59C);
  panel.x=RowX(({u32 off=i*44; u8 *rb=o+0x1120; rb+off;}))-HU(0x10cc); panel.y=i*24+60; panel.c=2;
  panel.a=palget(o+0x5D8); panel.b=tileget(o+0x650); panel.h=1; DRAW
  i--;
 }while(i>=0);
 i=0;
 do {
  u32 off=i*4; u8 *e; {u8 *b=o+0x6B8; e=b+off;}
  if(*(i16 *)e!=-1) {
   i32 k2=i&1; func_0805E4D4(&temp,o+0x50,k2); parts=temp.b;
   panel.x=*(u16 *)e-HU(0x10cc);
   {u8 *c=o+0x6BA; panel.y=*(u16 *)(c+off);} panel.a=palget(o+0x5D8); panel.b=tileget(o+0x5D0)+k2*8;
   panel.c=2; panel.h=1; DRAW
  }
  i++;
 }while(i<=31);
}
 k=100; k=101; k=102; k=103; k=104; k=105; k=106; k=107; k=108; k=109; k=110; k=111; k=112; k=113; k=114; k=115; k=116; k=117; k=118; k=119; k=120; k=121; k=122; k=123; k=124; k=125; k=126; k=127; k=128; k=129; k=130; k=131; k=132; k=133; k=134; k=135; k=136; k=137; k=138; k=139; k=140; k=141; k=142; k=143; k=144; k=145; k=146; k=147; k=148; k=149; k=150; k=151; k=152; k=153; k=154; k=155; k=156; k=157; k=158; k=159; k=160; k=161; k=162; k=163; k=164; k=165; k=166; k=167; k=168; k=169; k=170; k=171; k=172; k=173; k=174; k=175; k=176; k=177; k=178; k=179; k=180; k=181; k=182; k=183; k=184; k=185; k=186; k=187; k=188; k=189; k=190; k=191; k=192; k=193; k=194; k=195; k=196; k=197; k=198; k=199; k=200; k=201; k=202; k=203; k=204; k=205; k=206; k=207; k=208; k=209; k=210; k=211; k=212; k=213; k=214; k=215; k=216; k=217; k=218; k=219; k=220;
    }
