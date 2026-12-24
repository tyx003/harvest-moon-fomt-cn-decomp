/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {void *p; u16 n;} Chunk59;
typedef struct {Chunk59 c[4];} Frame59;
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) TargetFn;
void func_080D30D0(void*,void*,u16,TargetFn);
static inline void call59(Frame59*out,void*m,u16 k,TargetFn*fn){func_080D30D0(out,m,k,*fn);}

void *func_080D314C(void*,const void*,u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(i32,u32);
u32 TilePaletteManager_TilePool_ResolveHandle(i32,u32);
i32 SceneContext_GetDisplayRegs(i32*);
void DmaTransfer_CopyMemoryDma3(i32,i32,i32);
void DmaTransfer_FillMemoryDma3(i32,i32,i32);
void func_0805E5A4(void*,i32);
void func_080510AC(void*,i32,i32,i32,i32,i32,i32);
void func_0804E3D4(u32,void*,i32,i32,i32,i32,i32);
extern void *D_080F97CC;
extern u32 D_080F97D0;
extern void *D_080F97D4;
extern u16 D_080FA712[];
static inline u8 **Table59(u8 *anim){return (u8**)(anim+4);}
static inline u32 Handle59(u8 *p){return *(u32*)(p+4);}
static inline u32 Index59(u8 *p){return *(u16*)(p+12);}
static inline u32 Entry59(u8 *p,u32 i){u8 **table=Table59(p);u32 off=i*4;return *(u16*)(*table+off);}
static inline void GetFrame59(Frame59 *out,u8 *anim) {
 void *obj=*(void**)anim;
 void **v=*(void***)obj; call59(out,obj,Entry59(anim,Index59(anim)),(TargetFn*)(v+4));
}
static inline void InitChunk59(Chunk59 *p){p->p=0;p->n=0;}
static inline u32 ChunkSize59(Chunk59 *p){return p->p?p->n:0;}
static inline void *ChunkPtr59(Chunk59 *p){return p->p;}
#define REG59(off,val) {i16 *q=(i16*)SceneContext_GetDisplayRegs((i32*)o); *(volatile i16*)&temp=(val); q[(off)/2]=(val);}
static inline void Draw59b(u32*t,u32 pw,u32 g,u32 z,u32 one){func_0804E3D4(pw,t,0,0,g,z,one);}
static inline void Draw59(u32*t,u32 pw,u32 g){func_0804E3D4(pw,t,0,0,g,0,1);}
void func_08059A24(u8 *o) {
 Frame59 frame;
 struct {Frame59 f;u32 extra;} temp;
 u32 tiles[32];
 u16 pair[2];
 i32 i,base,j;u32 zero;
 void *dest;
 InitChunk59(&frame.c[0]);
 InitChunk59(&frame.c[1]);
 InitChunk59(&frame.c[2]);
 InitChunk59(&frame.c[3]);
 GetFrame59((Frame59*)&temp,o+0x358);func_080D314C(&temp,&temp,32); frame=temp.f;
 GetFrame59((Frame59*)&temp,o+0x358);func_080D314C(&temp,&temp,32); frame=temp.f;
 DmaTransfer_CopyMemoryDma3((i32)ChunkPtr59(&frame.c[2]),((MEM_PALETTE + 0x200)+(TilePaletteManager_PalettePool_HandleToIndex((i32)(o+0x608),Handle59(o+0x608))<<5)),ChunkSize59(&frame.c[2]));
 base=0;
 for(i=0;i<4;i++){
 func_0805E5A4(o+0x358,i);
 GetFrame59((Frame59*)&temp,o+0x358);func_080D314C(&temp,&temp,32);frame=temp.f;
 DmaTransfer_CopyMemoryDma3((i32)ChunkPtr59(&frame.c[1]),((MEM_VRAM + 0x10000)+((TilePaletteManager_TilePool_ResolveHandle((i32)(o+0x600),Handle59(o+0x600))+base)<<5)),ChunkSize59(&frame.c[1]));
 base+=(ChunkSize59(&frame.c[1]))>>5;
 }
 DmaTransfer_FillMemoryDma3(0,(MEM_VRAM + 0x7FE0),32);
 DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xE000),0x800);
 DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xE800),0x800);
 DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xF000),0x800);
 {i16 *q=(i16*)SceneContext_GetDisplayRegs((i32*)o);*(volatile i16*)&temp=0x1e40;zero=0;q[0]=0x1e40;}REG59(14,0x5c43);REG59(12,0x1d41);REG59(10,0x5e42);
 DmaTransfer_CopyMemoryDma3((i32)D_080F97CC,MEM_VRAM,D_080F97D0);
 DmaTransfer_FillMemoryDma3(0x30003,(MEM_VRAM + 0xE000),0x800);
 REG59(28,zero);REG59(30,zero);
 func_080510AC((void*)(MEM_VRAM + 0xE800),0,0,32,3,0,0);
 REG59(24,zero);REG59(26,zero);REG59(20,zero);REG59(22,zero);
 DmaTransfer_CopyMemoryDma3((i32)D_080F97D4,MEM_PALETTE,32);
 *(u16*)(MEM_PALETTE + 0x40)=0x3e0;*(u16*)(MEM_PALETTE + 0x42)=0;*(u16*)(MEM_PALETTE + 0x44)=0x4218;
 *(u16*)((MEM_PALETTE + 0x200)+(TilePaletteManager_PalettePool_HandleToIndex((i32)(o+0x618),Handle59(o+0x618))<<5))=0x3e0;
 *(u16*)((MEM_PALETTE + 0x202)+(TilePaletteManager_PalettePool_HandleToIndex((i32)(o+0x618),Handle59(o+0x618))<<5))=0;
 *(u16*)((MEM_PALETTE + 0x204)+(TilePaletteManager_PalettePool_HandleToIndex((i32)(o+0x618),Handle59(o+0x618))<<5))=0x4218;
 {u32 z,one,two; u16 *pp; j=(u32)pair; j=0; z=0; one=1; two=2; pp=pair;
 top: do{
  u32 glyph=D_080FA712[j];
  pp[0]=two; pair[1]=two;
  Draw59b(tiles,*(u32*)pp,glyph,z,one);
  DmaTransfer_CopyMemoryDma3((i32)tiles,((MEM_VRAM + 0x10000)+((TilePaletteManager_TilePool_ResolveHandle((i32)(o+0x610),Handle59(o+0x610))+j*4)<<5)),128);
  j++;
 }while(0); if(j<=19) goto top;}
}
