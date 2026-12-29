/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {void *p; u16 n;} Chunk5B;
typedef struct {Chunk5B c[4];} Frame5B;
typedef struct {u16 *data; u32 size; u32 z[0];} Seq5B;
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) TargetFn;
void func_080D30D0(void*,void*,u32,TargetFn);
static inline void call5B(void*out,void*m,u32 k,TargetFn*fn){func_080D30D0(out,m,k,*fn);}
static inline u32 SeqE5B(Seq5B *s,u32 i){u32 off=i*4;return *(u16*)((u8*)s->data+off);}

void *func_080D314C(void*,const void*,u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);
void DmaTransfer_CopyMemoryDma3(void*,void*,u32);
void func_0805E5A4(void*,i32);
void func_0805E4D4(Frame5B*,void*,i32);
static inline u8 **Table5B(u8 *anim){return (u8**)(anim+4);}
static inline u32 Handle5B(u8 *p){return *(u32*)(p+4);}
static inline u32 Index5B(u8 *p){return *(u16*)(p+12);}
static inline u32 Entry5B(u8 *p,u32 i){u8 **table=Table5B(p);u32 off=i*4;return *(u16*)(*table+off);}
static inline void GetFrame5B(Frame5B *out,u8 *anim) {
 void *obj=*(void**)anim;
 void **v=*(void***)obj; call5B(out,obj,Entry5B(anim,Index5B(anim)),(TargetFn*)(v+4));
}
static inline void InitChunk5B(Chunk5B *p){p->p=0;p->n=0;}
static inline u32 ChunkSize5B(Chunk5B *p){return p->p?p->n:0;}
#define ChunkPtr5B(q) ((q)->p)
static inline i32 palget(u8 *a){return TilePaletteManager_PalettePool_HandleToIndex(a,Handle5B(a));}
static inline i32 tileget(u8 *a){return TilePaletteManager_TilePool_ResolveHandle(a,Handle5B(a));}
#define PAL(ch,k) DmaTransfer_CopyMemoryDma3(ChunkPtr5B(ch),(void*)((MEM_PALETTE + 0x200)+(palget(o+(k))<<5)),ChunkSize5B(ch))
#define TILE(ch,k,b,n) DmaTransfer_CopyMemoryDma3(ChunkPtr5B(ch),(void*)((b)+((tileget(o+(k))+(n))<<5)),ChunkSize5B(ch))
#define PAL2(k) { u8 *d; d=ChunkPtr5B(&frame.c[2]); DmaTransfer_CopyMemoryDma3(d,(void*)((MEM_PALETTE + 0x200)+(palget(o+(k))<<5)),ChunkSize5B(&frame.c[2])>>1); \
 d=(u8*)ChunkPtr5B(&frame.c[2])+(ChunkSize5B(&frame.c[2])>>1); DmaTransfer_CopyMemoryDma3(d,(void*)((MEM_PALETTE + 0x200)+(palget(o+(k)+8)<<5)),ChunkSize5B(&frame.c[2])>>1); }
#define HZ(x) ((u32)(x)>>16>>16)
#define TILEH(ch,k,b,n,h) DmaTransfer_CopyMemoryDma3(ChunkPtr5B(ch),(void*)((b)+((tileget(o+HZ(h)+(k))+(n))<<5)),ChunkSize5B(ch))
static inline u32 B5B(u8*p){return *p;}
#define FRAME(a) GetFrame5B(&temp,o+(a)); func_080D314C(&temp,&temp,32); frame=temp;

typedef void (*VF5B)(void*,void*,i32);
typedef Seq5B (*SF5B)(void*,i32);
typedef struct {u16 x:16; u16 y;} E5B;
void func_0805B0D4(u8 *o) {
 Frame5B frame;
 Frame5B temp;
 Seq5B seq,seq2,seq3;
 i32 i,n;
 u16 *q;
 InitChunk5B(&frame.c[0]);
 InitChunk5B(&frame.c[1]);
 InitChunk5B(&frame.c[2]);
 InitChunk5B(&frame.c[3]);
 FRAME(0x1D0)
 PAL(&frame.c[2],0x5C8);
 n=0;
 for(i=0;i<=3;i++){
  func_0805E5A4(o+0x1D0,i);
  FRAME(0x1D0)
  TILEH(&frame.c[1],0x5C0,(MEM_VRAM + 0x10000),n,i);
  n+=ChunkSize5B(&frame.c[1])>>5;
 }
 FRAME(0x208) PAL2(0x660)
 FRAME(0x240) PAL2(0x678)
 if(({u32 c=o[0x10EE]; c;})==0){ FRAME(0x278) PAL2(0x690) }
 else { FRAME(0x2E8) PAL2(0x690) }
 FRAME(0x2B0) PAL2(0x6A8)
 func_0805E4D4(&temp,o+0x50,0); frame=temp;
 PAL(&frame.c[2],0x5D8);
 TILE(&frame.c[1],0x5D0,(MEM_VRAM + 0x10000),0);
 func_0805E4D4(&temp,o+0x50,1); frame=temp;
 TILE(&frame.c[1],0x5D0,(MEM_VRAM + 0x10100),0);
 q=(u16*)(o+0x6B8);
 {i32 k; for(k=0;k<=31;k++){ ((E5B*)q)[k].x=-1; ((E5B*)q)[k].y=(k>>3)*24+64; }}
 FRAME(0x320) PAL(&frame.c[2],0x5E8);
 n=0;
 {i32 j; for(j=0;j<=2;j++){
  for(i=0;i<=1;i++){
   void *obj=o+0x80; void **v; Frame5B *tp=&temp; v=*(void***)obj;
   seq=((SF5B)v[3])(obj,j);
   {u32 ix=SeqE5B(&seq,i); ((VF5B)v[4])((u8*)&frame+HZ(i)+32,obj,ix);}
   func_080D314C(tp,tp,32); frame=*tp;
   TILEH(&frame.c[1],0x5E0,(MEM_VRAM + 0x10000),n,i);
   n+=ChunkSize5B(&frame.c[1])>>5;
  }
 }}
 func_0805E4D4(&temp,o+0xE0,0); frame=temp;
 PAL(&frame.c[2],0x5F8);
 TILE(&frame.c[1],0x5F0,(MEM_VRAM + 0x10000),0);
 n=0;
 {i32 i; for(i=0;i<=3;i++){
  {u32 t=i*2; *(u16*)(({u8*b=o+0x8BA+HZ(i); b;})+t)=n;}
  { void *obj=o+0x110; void **v=*(void***)obj;
   seq2=((SF5B)v[3])(obj,0);
   {u32 ix=SeqE5B(&seq2,i); ((VF5B)v[4])((u8*)&frame+HZ(i)+32,obj,ix);} }
  func_080D314C(&temp,&temp,32); frame=temp;
  TILE(&frame.c[1],0x628,(MEM_VRAM + 0x10000),n);
  n+=ChunkSize5B(&frame.c[1])>>5;
 }}
 FRAME(0x470) PAL(&frame.c[2],0x638);
 n=0;
 {i32 i; for(i=0;i<=3;i++){
  {u32 t=i*2; *(u16*)(({u8*b=o+0x8C2+HZ(i); b;})+t)=n;}
  { void *obj=o+0x140; void **v=*(void***)obj;
   seq3=((SF5B)v[3])(obj,0);
   {u32 ix=SeqE5B(&seq3,i); ((VF5B)v[4])((u8*)&frame+HZ(i)+32,obj,ix);} }
  func_080D314C(&temp,&temp,32); frame=temp;
  TILE(&frame.c[1],0x630,(MEM_VRAM + 0x10000),n);
  n+=ChunkSize5B(&frame.c[1])>>5;
 }}
 FRAME(0x588) TILE(&frame.c[1],0x650,(MEM_VRAM + 0x10000),0);
}
