/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*cap;} VecCS;
typedef struct { i16 a,b,c,d,e; i32 f; u8 g,h; i32 i; u8 j; } Rec;
typedef struct {u16 x,y;} Size;
typedef struct {u32 w[2];} RetCC;
void *func_080005D4(u32);
void func_08000608(void *);
void *func_0805E568(void *,i32,i32,i32);
void func_0805E5A4(void *,i32);
i32 SceneContext_GetTransferQueue(i32 *);
u32 TilePaletteManager_TilePool_ResolveHandle(i32,u32);
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
void *func_080D314C(void *,const void *,u32);
void *func_080CFA7C(u32);
void *sub_080D3C0C(u32);
void func_080CFAE4(void *);
void DmaTransfer_CopyMemoryDma3(i32,i32,i32);
void DmaTransfer_FillMemoryDma3(i32,i32,i32);
void func_080C0EF4(void *);
void func_0804E98C(u8,void *,i32);
void sub_0804E7B4(u32,void *,i32);
void func_0804E780(u32,void *,i32,i32,void *,i32,i32);
RetCC func_0804E8BC(u32,u32,i32,i32,i32,i32,i32);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = sub_080D3C0C(bytes); } return p; }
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
static inline void PushC0(EntryCS*r,VecCS*v0,i32 p,u32 val,u32 n,i32 base){VecCS*v=v0;PushBack(v,MakeUp(r,p,(val<<5)+base,n));}
static inline void PushE(EntryCS*r,VecCS*v0,u8*t,i32 d){VecCS*v;i32 data=CF(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=CF(t,u16,4);v=v0;{EntryCS*e=MakeUp(r,a,d,count);PushBack(v,e);}}}
typedef struct {u8 b[32];} Raw;
typedef union {BlockCS block;EntryCS ent;Raw raw;} TmpU;
static inline Rec *init(Rec *p){u8 z=0;p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=z;p->h=z;p->i=0;p->j=z;return p;}
static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void Own(void **slot,void *n){if(n!=*slot)func_08000608(*slot);*slot=n;}
#define NEWANIM(SRC) func_0805E568(func_080005D4(20),CF(p,i32,SRC),0,256)
#define TILE(sl) TilePaletteManager_TilePool_ResolveHandle((i32)(sl),CF(sl,i32,4))
#define VCALL(AN,T,OUTEXPR) {void *root,*vt;u32 idx;u8 *frames;{void*an=AN;root=CF(an,void *,0);vt=CF(root,void *,0);idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);}\
 T=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,CF(frames,u16,idx));func_080D314C(&T,&T,32);OUTEXPR=T.block;}
#define PUSHES(E,F1,SL,F2,PAL) {VecCS*v1=(VecCS *)SceneContext_GetTransferQueue((i32 *)p);u8*f1=p+F1;i32 p1=CF(f1,i32,0);u8*sl=SL;u32 val=TILE(sl);PushC((EntryCS*)&E,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}\
 PushE((EntryCS*)&E,(VecCS *)SceneContext_GetTransferQueue((i32 *)p),p+F2,PAL);
static inline TmpU *const AsU(void *q){return (TmpU*)q;}
#define VCALLP(AN,TP,OUTEXPR) {void *root,*vt;u32 idx;u8 *frames;{void*an=AN;root=CF(an,void *,0);vt=CF(root,void *,0);idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);} *AsU(TP)=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,CF(frames,u16,idx));func_080D314C(TP,TP,32);OUTEXPR=((TmpU*)(TP))->block;}
#define VCALLH(AN,T,OUTEXPR) {void *root,*vt;u32 idx;u8 *frames;{void*an=AN;root=CF(an,void *,0);vt=CF(root,void *,0);idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);} {u16 ix=CF(frames,u16,idx);u32 hk=(ix>>16)+24;*AsU((u8*)buf+hk)=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,ix);}func_080D314C(&T,&T,32);OUTEXPR=T.block;}
#define UP1(AN,OUT,F1,SLO,F2,PAL) {BlockCS *out=(BlockCS*)(p+OUT);VCALLH(CF(p,void*,AN),blk,*out)} PUSHES(e,F1,p+SLO,F2,PAL)
#define UP(AN,OUT,F1,SLO,F2,PAL) {BlockCS *out=(BlockCS*)(p+OUT);VCALLP(CF(p,void*,AN),&e,*out)} PUSHES(e,F1,p+SLO,F2,PAL)
#define UPL(AN,OUT,F1,SLO,F2,PAL) VCALLP(CF(p,void*,AN),&e,*(BlockCS*)(p+OUT)) PUSHES(e,F1,p+SLO,F2,PAL)
static inline Rec **Slot(u8 *p,i32 k,u32 K){u8 *b=(u8*)(k*4+(u32)p);b+=K;return (Rec**)b;}
#define SA(K) CF(p,void*,K)
#define SB(K) CF(p,Rec*,K)
#define OWNA(K,SRC) Own((void**)(p+K),NEWANIM(SRC))
#define OWNR(K) Own((void**)(p+K),init(func_080005D4(28)))
void func_080C1100(u8 *p) {
 u8 buf[8];
 EntryCS e;
 TmpU blk;
 Size size1,size2;
 i32 i,j,k;
 DmaTransfer_CopyMemoryDma3(*(i32*)0x080F97D4,(MEM_PALETTE + 0x360),32);
 func_080C0EF4(p);
 {vu16 *q=(vu16*)(MEM_PALETTE + 0x24A);do{*q=*(u16*)(MEM_PALETTE + 0x362);}while(0);q++;do{*q=*(u16*)(MEM_PALETTE + 0x364);}while(0);q++;do{*q=31;}while(0);q++;do{*q=0x675e;}while(0);}
 DmaTransfer_FillMemoryDma3(0,(i32)(p+0x548),8);
 func_0804E98C(p[0x97b],buf,0);
 {vu16 *q=(vu16*)(MEM_PALETTE + 0x240);do{*q=0x3e0;}while(0);q++;do{*q=0x303;}while(0);q++;do{*q=0x4f15;}while(0);q++;do{*q=0x7fff;}while(0);q++;do{*q=0x52f8;}while(0);}
 {u8 *tiles;i32 one;
 sub_0804E7B4(*(u32*)mkSize(&size1,4,2),p+12,0);tiles=p+12;
 one=1;
 func_0804E780(*(u32*)mkSize(&size2,4,2),tiles,0,0,buf,0,one);
 {VecCS*v1=(VecCS *)SceneContext_GetTransferQueue((i32 *)p);u8*sl=p+0x83c;u32 val=TILE(sl);u32 n=256;PushC0(&e,v1,(i32)tiles,val,n,(MEM_VRAM + 0x10000));}
 }
 {u32 *dst=(u32*)(p+0x548);u8*sl=p+0x83c;RetCC r;r=func_0804E8BC(0xc8,8,TILE(sl),2,0,2,1);dst[0]=r.w[0];dst[1]=r.w[1];}
 /* R1 */
 OWNA(0x550,0x520);OWNR(0x554);
 func_0805E5A4(SA(0x550),0);
 SB(0x554)->a=64;SB(0x554)->b=64;
 {Rec *r=SB(0x554);u8 *sl=p+0x844;r->d=TILE(sl);}
 SB(0x554)->c=3;SB(0x554)->j=1;
 UP1(0x550,0x558,0x560,0x844,0x568,(MEM_PALETTE + 0x260))
 /* R2 */
 OWNA(0x578,0x528);OWNR(0x57c);
 func_0805E5A4(SA(0x578),0);
 SB(0x57c)->a=192;SB(0x57c)->b=0;
 {Rec *r=SB(0x57c);u8 *sl=p+0x864;r->d=TILE(sl);}
 SB(0x57c)->c=7;SB(0x57c)->e=1;SB(0x57c)->j=1;
 UP(0x578,0x580,0x588,0x864,0x590,(MEM_PALETTE + 0x2E0))
 /* R3 */
 OWNA(0x728,0x538);OWNR(0x72c);
 func_0805E5A4(SA(0x728),6);
 {Rec *r=SB(0x72c);u8 *sl=p+0x86c;r->d=TILE(sl);}
 SB(0x72c)->c=8;SB(0x72c)->j=1;
 UP(0x728,0x730,0x738,0x86c,0x740,(MEM_PALETTE + 0x300))
 /* R4a */
 {Rec *rec;u8 *sl;
 OWNA(0x5a0,0x52c);
 rec=init(func_080005D4(28));Own((void**)(p+0x5a4),rec);
 rec->a=p[0x8b4];rec->b=p[0x8b5];
 sl=p+0x87c;rec->d=TILE(sl);
 SB(0x5a4)->c=12;SB(0x5a4)->e=1;SB(0x5a4)->j=1;
 }
 /* R4b */
 OWNA(0x5c8,0x52c);OWNR(0x5cc);
 func_0805E5A4(SA(0x5c8),0x91a);
 {Rec *r=SB(0x5cc);u8 *sl=p+0x884;r->d=TILE(sl);}
 SB(0x5cc)->c=10;SB(0x5cc)->e=1;SB(0x5cc)->j=1;
 UP(0x5c8,0x5d0,0x5d8,0x884,0x5e0,(MEM_PALETTE + 0x340))
 /* R5a */
 OWNA(0x5f0,0x52c);OWNR(0x5f4);
 func_0805E5A4(SA(0x5f0),CF(p,i32,0x980)*84+0x42c);
 SB(0x5f4)->a=p[0x8b4];SB(0x5f4)->b=p[0x8b5];
 {Rec *r=SB(0x5f4);u8 *sl=p+0x84c;r->d=TILE(sl);}
 SB(0x5f4)->c=4;SB(0x5f4)->e=1;SB(0x5f4)->j=1;
 /* R5b */
 {void *anim=NEWANIM(0x534);
 Own((void**)(p+0x6a0),anim);
 func_0805E5A4(anim,0);
 for(i=0;i<=4;i++){
  for(j=0;j<=4;j++){
   k=i*5+j;
   {Rec *rec=init(func_080005D4(28));Own((void**)Slot(p,k,0x6a4),rec);}
   (*Slot(p,k,0x6a4))->a=j*16+80;(*Slot(p,k,0x6a4))->b=i*16+40;
   {Rec *r=*Slot(p,k,0x6a4);u8 *sl=p+0x854;r->d=TILE(sl);}
   (*Slot(p,k,0x6a4))->c=5;(*Slot(p,k,0x6a4))->e=1;(*Slot(p,k,0x6a4))->j=1;
  }
  UPL(0x6a0,0x708,0x710,0x854,0x718,(MEM_PALETTE + 0x2A0))
 }
 }
 /* R6 */
 {void *anim=NEWANIM(0x530);
 Own((void**)(p+0x618),anim);
 func_0805E5A4(anim,0);
 for(i=0;i<=4;i++){
  for(j=0;j<=4;j++){
   k=i*5+j;
   {Rec *rec=init(func_080005D4(28));Own((void**)Slot(p,k,0x61c),rec);}
   (*Slot(p,k,0x61c))->a=j*16+80;(*Slot(p,k,0x61c))->b=i*16+40;
   {Rec *r=*Slot(p,k,0x61c);u8 *sl=p+0x85c;r->d=TILE(sl);}
   (*Slot(p,k,0x61c))->c=6;(*Slot(p,k,0x61c))->e=1;(*Slot(p,k,0x61c))->j=1;
  }
  UPL(0x618,0x680,0x688,0x85c,0x690,(MEM_PALETTE + 0x2C0))
 }
 }
 i=1;i=2;i=3;i=4;i=5;i=6;i=7;i=8;i=9;i=10;i=11;i=12;i=13;i=14;i=15;i=16;i=17;i=18;i=19;i=20;i=21;i=22;i=23;i=24;i=25;i=26;i=27;i=28;i=29;i=30;i=31;i=32;i=33;i=34;i=35;i=36;i=37;i=38;i=39;i=40;i=41;i=42;i=43;i=44;i=45;i=46;i=47;i=48;i=49;i=50;i=51;i=52;i=53;i=54;i=55;i=56;i=57;i=58;i=59;i=60;i=61;i=62;i=63;i=64;i=65;i=66;i=67;i=68;i=69;i=70;i=71;i=72;i=73;i=74;i=75;i=76;i=77;i=78;i=79;i=80;i=81;i=82;i=83;i=84;i=85;i=86;i=87;i=88;i=89;i=90;i=91;i=92;i=93;i=94;i=95;i=96;i=97;i=98;i=99;i=100;i=101;i=102;i=103;i=104;i=105;i=106;i=107;i=108;i=109;i=110;
}
