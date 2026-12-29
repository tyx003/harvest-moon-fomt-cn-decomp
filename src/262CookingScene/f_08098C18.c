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

typedef struct { u32 w; u16 h; } Piece;
typedef struct { u32 y:8, aff:2, mode:2, mosaic:1, bpp:1, shape:2, x:9, mat:3, hf:1, vf:1, size:2; u16 tile:10, prio:2, pal:4; u16 other; } Oam;
typedef struct { i16 x,y; u16 pal; u16 tile; u16 prio; u32 a; u8 b,c; u32 d; u8 e; } Draw;
typedef struct { Draw d; Piece parts[4]; } DrawAll;
typedef struct { u32 w[4]; } EntryCS;
typedef struct { EntryCS *begin,*end,*unused,*cap; } VecCS;
typedef union { Piece parts[4]; EntryCS ent; } TmpE;
typedef struct { u8 x,y,z,w; } Pos;
extern const Pos D_08118A20[];
i32 func_0805E634(void*);
typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
i32 func_080D30D0(void*,void*,u16,TargetFn);
void *func_080D314C(void*,const void*,u32);
void func_0805E6E0(void*,void*,u16,void*);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);
u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);
u8 *SceneContext_GetResourceQueue(void*);
void *SceneContext_GetTransferQueue(void*);
void *DmaTransfer_BuildCopyDescriptor(void*,i32,i32,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
u8 func_0800EDF8(void*);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u8 pad[0x369]; u8 v[3];} Bits369;
typedef struct {u8 pad[0x2ba7]; u8 v[9];} Bits7;
static inline u32 tileget2(u8 *a,u32 z){return TilePaletteManager_TilePool_ResolveHandle(a,*(u32*)(a+4)+z);}
#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
#define PAL(o) palget(p+(o))
#define TILE(o) tileget(p+(o))
static inline i32 palget(u8 *a){return TilePaletteManager_PalettePool_HandleToIndex(a,*(u32*)(a+4));}
static inline u32 tileget(u8 *a){return TilePaletteManager_TilePool_ResolveHandle(a,*(u32*)(a+4));}
static inline void initpiece(Piece *q){ q->w=0; q->h=0; }
static inline void *pieceptr(Piece *q){return (void*)q->w;}
static inline u16 piecesize(Piece *q){u32 a=q->w;u16 b=0;if(a)b=q->h;return b;}
static inline void draw(u8*p,DrawAll*d){u8 *o=SceneContext_GetResourceQueue(p);func_0805E6E0(o,pieceptr(&d->parts[0]),piecesize(&d->parts[0]),d);}
static inline void Tick(i32 *dst,void *a){*dst=func_0805E634(a);}
static inline void getframe(TmpE *f,u8 *a,u8 *root,i32 off){void *v;void **vt;u32 idx;u8 *data;v=*(void**)a;vt=*(void***)v;idx=*(u16*)(a+12);{u8 **slot;slot=(u8**)(root+off);idx*=4;data=*slot;}func_080D30D0(f,v,*(u16*)(data+idx),*(TargetFn*)(vt+4));}
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *q = func_080CFA7C(bytes); if (q == 0) { q = func_080D3378(bytes); } return q; }
static inline EntryCS *AllocElems(u32 n) { return n != 0 ? (EntryCS *)Allocate(n * sizeof(EntryCS)) : 0; }
static inline EntryCS *UCopy(EntryCS *first, EntryCS *last, EntryCS *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline EntryCS *UFillN(u32 n, EntryCS *first, const EntryCS *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(EntryCS *first, EntryCS *last) { for (; first != last; first++) { } }
static inline void Deallocate(EntryCS *q) { if (q != 0) { func_080CFAE4(q); } }
static inline void FillInsert(VecCS *v, EntryCS *pos, u32 n, const EntryCS *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryCS *new_start = AllocElems(len); EntryCS *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryCS *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryCS *ec = (EntryCS *)(len * sizeof(EntryCS) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline EntryCS *MakeUp(EntryCS *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
static inline void PushBack(VecCS *v, const EntryCS *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline void PushC(EntryCS*r,VecCS*v0,i32 a,u32 val,u32 n,i32 base){VecCS*v=v0;PushBack(v,MakeUp(r,a,(val<<5)+base,n));}
static inline void emit(u8 *p,Oam *o){u8 *q=SceneContext_GetResourceQueue(p);u32 n=*q;if(n<=127){Piece *dst=(Piece*)(q+(n*8+4));dst->w=*(u32*)o;dst->h=*((u16*)o+2);*q=n+1;}}

void func_08098C18(u8 *p,u16 left,u16 right,u8 mode) {
 DrawAll s;
 TmpE tmp;
 i32 i;
 s.d.x=0;s.d.y=0;s.d.pal=0;s.d.tile=0;s.d.prio=0;s.d.a=0;s.d.b=0;s.d.c=0;s.d.d=0;s.d.e=0;
 initpiece(&s.parts[0]);initpiece(&s.parts[1]);initpiece(&s.parts[2]);initpiece(&s.parts[3]);
 Tick((i32*)(p+0x2a0),p+0x270);
 getframe(&tmp,p+0x270,p,0x274); func_080D314C(&tmp,&tmp,32); *(TmpE*)s.parts=tmp; s.d=*(Draw*)(p+0x284);
 s.d.tile=TILE(0x318); s.d.pal=PAL(0x320); s.d.prio=2; s.d.e=1;
 if((i32)(CF(p,u8,0x2a0)<<30)<0) {
  if(piecesize(&s.parts[1])) {
   VecCS*v1=SceneContext_GetTransferQueue(p); i32 p1=s.parts[1].w; u32 val=TILE(0x318);
   PushC(&tmp.ent,v1,p1,val,piecesize(&s.parts[1]),(MEM_VRAM + 0x10000));
  }
 }

 {i32 i1=0;
 do { u32 bit=(left>>i1)&1; i32 next=i1+1; if(bit) { const Pos *tb; const Pos *e; u32 k; u32 hz=HZ(s.d.x); tb=D_08118A20; k=next+hz; e=tb+k; s.d.x=e->x+8; s.d.y=e->y; draw(p,&s); } i1=next; } while(i1<=6);}
 if(left&0xF80) { s.d.x=D_08118A20[8].x+8; s.d.y=D_08118A20[8].y; draw(p,&s); }
 if(mode!=1) {
  {i32 i2=0;
  do { u32 bit=(right>>i2)&1; i32 next=i2+1; if(bit) { const Pos *tb; const Pos *e; u32 k; u32 hz=HZ(s.d.x); tb=D_08118A20; k=next+hz; e=tb+k; s.d.x=e->x+128; s.d.y=e->y; draw(p,&s); } i2=next; } while(i2<=7);}
 }
 if(mode==1) {
  Tick((i32*)(p+0x2d8),p+0x2a8);
  getframe(&tmp,p+0x2a8,p,0x2ac); func_080D314C(&tmp,&tmp,32); *(TmpE*)s.parts=tmp; s.d=*(Draw*)(p+0x2bc);
  s.d.tile=TILE(0x328); s.d.pal=PAL(0x320); s.d.prio=2; s.d.e=1;
  if((i32)(CF(p,u8,0x2d8)<<30)<0) {
  if(piecesize(&s.parts[1])) {
   VecCS*v1=SceneContext_GetTransferQueue(p); i32 p1=s.parts[1].w; u32 val=TILE(0x328);
   PushC(&tmp.ent,v1,p1,val,piecesize(&s.parts[1]),(MEM_VRAM + 0x10000));
  }
 }

  i=0;
  do { if((left>>(i+7))&1) { s.d.x=144; s.d.y=i*16+16; draw(p,&s); } i++; } while(i<=4);
 }
}
