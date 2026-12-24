/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {void *p; u16 n;} Chunk;
typedef struct {Chunk c[4];} Frame;
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) TargetFn;
void func_080D30D0(void*,void*,u32,TargetFn);
static inline void callF(void*out,void*m,u32 k,TargetFn*fn){func_080D30D0(out,m,k,*fn);}

void *func_080D314C(void*,const void*,u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);
void DmaTransfer_CopyMemoryDma3(void*,void*,u32);
void func_0805E5A4(void*,i32);
void func_0805E4D4(Frame*,void*,i32);
void TilePaletteManager_PalettePool_ReleaseHandle(void*,u32);
u32 TilePaletteManager_PalettePool_AllocHandle(void*);
i32 func_080D099C(void);
i32 func_080D0688(i32,i32);
extern u16 D_080F9BA4[];
static inline u8 **Table(u8 *anim){return (u8**)(anim+4);}
typedef struct { u8 pad[0x2334]; i32 arr[27]; } Obj2334;
static inline u32 Handle(u8 *p){return *(u32*)(p+4);}
static inline u32 Index(u8 *p){return *(u16*)(p+12);}
static inline u32 Entry(u8 *p,u32 i){u8 **table=Table(p);u32 off=i*4;return *(u16*)(*table+off);}
static inline void GetFrame(Frame *out,u8 *anim) {
 void *obj=*(void**)anim;
 void **v=*(void***)obj; callF(out,obj,Entry(anim,Index(anim)),(TargetFn*)(v+4));
}
static inline void InitChunk(Chunk *p){p->p=0;p->n=0;}
static inline u32 ChunkSize(Chunk *p){return p->p?p->n:0;}
static inline void *ChunkPtr(Chunk *q){return q->p;}
static inline i32 palget(u8 *a){return TilePaletteManager_PalettePool_HandleToIndex(a,Handle(a));}
static inline i32 tileget(u8 *a){return TilePaletteManager_TilePool_ResolveHandle(a,Handle(a));}
#define PAL(ch,a) DmaTransfer_CopyMemoryDma3(ChunkPtr(ch),(void*)((MEM_PALETTE + 0x200)+(palget(a)<<5)),ChunkSize(ch))
#define TILE(ch,a,b,n) DmaTransfer_CopyMemoryDma3(ChunkPtr(ch),(void*)((b)+((tileget(a)+(n))<<5)),ChunkSize(ch))
#define TILE0(ch,a,b) DmaTransfer_CopyMemoryDma3(ChunkPtr(ch),(void*)((b)+(tileget(a)<<5)),ChunkSize(ch))
#define FRAME(a) GetFrame(&temp,(a)); func_080D314C(&temp,&temp,32); frame=temp;

void func_08054FF4(u8 *o)
{
 Frame frame;
 Frame temp;

 InitChunk(&frame.c[0]);
 InitChunk(&frame.c[1]);
 InitChunk(&frame.c[2]);
 InitChunk(&frame.c[3]);
 FRAME(o+0x238) PAL(&frame.c[2],o+0x470);
 FRAME(o+0x270) PAL(&frame.c[2],o+0x480);
 {i32 i,n;
 n=0;
 for(i=0;i<=26;i++){
  func_0805E5A4(o+0x270,i);
  FRAME(o+0x270)
  ((Obj2334 *)o)->arr[i+HZ(i)]=n;
  TILE(&frame.c[1],o+0x478,(MEM_VRAM + 0x10000),n);
  do{n+=ChunkSize(&frame.c[1])>>5;}while(0);
 }}
 do{FRAME(o+0x2A8);}while(0); PAL(&frame.c[2],o+0x490);
 {i32 i,n;
 n=0;
 for(i=0;i<=2;i++){
  func_0805E4D4(&temp,o+0x80,i); frame=temp;
  TILE(&frame.c[1],o+0x488,(MEM_VRAM + 0x10000),n);
  {u32 sz=ChunkSize(&frame.c[1])>>5; do{n+=sz;}while(0);}
 }}
 func_0805E5A4(o+0x2E0,0x91A);
 FRAME(o+0x2E0) PAL(&frame.c[2],o+0x4B0); TILE0(&frame.c[1],o+0x4A8,(MEM_VRAM + 0x10000));
 func_0805E5A4(o+0x2E0,0x91B);
 FRAME(o+0x2E0) TILE0(&frame.c[1],o+0x4A8,(MEM_VRAM + 0x10040));
 FRAME(o+0x318) PAL(&frame.c[2],o+0x4C0);
 o[0x34C]=0;
 FRAME(o+0x350) PAL(&frame.c[2],o+0x4D8);
 if(o[0x2324]==1){
  {i32 i;
  for(i=0;i<=2;i++){
   u8 *b = o + i * 16;
   u8 *h = b + 0x508;
   TilePaletteManager_PalettePool_ReleaseHandle(h, *(u32*)(h+4)); *(u32*)(h+4)=TilePaletteManager_PalettePool_AllocHandle(h);
   func_0805E5A4(o+0x3C0,D_080F9BA4[i+HZ(i)]);
   FRAME(o+0x3C0) PAL(&frame.c[2],h); TILE0(&frame.c[1],b+0x500,(MEM_VRAM + 0x10000));
  }}
  {
   i32 i; i16 x=40;
   for(i=0;i<=15;i++){
    i16 *r=(i16*)(o+0x22E0+i*4);
    i32 d=(((i&1)?(((func_080D099C()>>8)&1)+1):(((func_080D099C()>>8)&3)+4))*24);
    r[0]=x+d; x=r[0];
    r[1]=func_080D0688(i,3);
   }
  }
 } else {
  u8 *q=o+0x4E8;
  TilePaletteManager_PalettePool_ReleaseHandle(q,*(u32*)(q+4)); *(u32*)(q+4)=TilePaletteManager_PalettePool_AllocHandle(q);
  FRAME(o+0x3F8) PAL(&frame.c[2],q); TILE0(&frame.c[1],o+0x4E0,(MEM_VRAM + 0x10000));
  o[0x42C]=0;
  q=o+0x4F8;
  TilePaletteManager_PalettePool_ReleaseHandle(q,*(u32*)(q+4)); *(u32*)(q+4)=TilePaletteManager_PalettePool_AllocHandle(q);
  o[0x464]=0;
 }
 o=(void *)100; o=(void *)101; o=(void *)102;
    }
