/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 D_080FD090[];
extern u8 D_080FD0B0[];
extern i32 *D_08107DAC[];
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
i32 SceneContext_GetDisplayRegs(i32*);
void DmaTransfer_CopyMemoryDma3(void*,u32,u32);
void DmaTransfer_FillMemoryDma3(i32,u32,u32);
u8 func_0800BD20(void*,i32);
i32 func_0800BF64(void*);i32 func_0800BF7C(void*);i32 func_0800BFAC(void*);
i32 func_0800C028(void*);i32 func_0800C040(void*);i32 func_0800C05C(void*);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
void func_0804E3D4(u32,void*,i32,i32,i32,i32,i32);
void func_0807A2B0(void*,i32,void*);
typedef struct {u16 w,h;} HMSize;
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline i32 TB(u8 *p){return TilePaletteManager_TilePool_ResolveHandle(p,*(i32*)(p+4));}
static inline u32 HMGetSize(i32 w,u16 h,HMSize *p){p->w=w;p->h=h;return *(u32*)p;}
static inline u32 HMGetSizeP(HMSize *p,u16 w,u16 h){p->w=w;p->h=h;return *(u32*)p;}
static inline void F4T(u32 sz, void *t){func_0804E5C8(sz,t,0);}
static inline void DGT(u32 sz, void *t, i32 c){func_0804E3D4(sz,t,0,0,c,0,1);}
#define HMAppend(o,j) {i16 *n; i32 offset;u8 *base; n=(i16*)((o)+0x850); offset=*n*2;base=(o)+0x858;*(i16*)(base+offset)=(j);(*n)++;}
#define CHECK(f,j) if(f(*(u8**)(o+8)+0x1f4))HMAppend(o,j);
void func_080795EC(u8 *o) {
 u8 text[36];
 u32 tiles[32];
 HMSize a,b,c,d;
 u32 i;
 i32 j;
 i32 j1;
 i32 j2;
 i32 index;
 i32 n;
 i32 *table;
 u8 ch; u16 col;
 u16 two; i32 one;
 i32 **tab = D_08107DAC;
 i32 k1;
 u16 *out;
 *(i16*)(o+0x850)=0;
 if(o[0xa57]==0) {
  table=D_080FD090;
  for(i=0;i<8;i++){HMAppend(o,table[i]);}
  if((u8)func_0800BF7C(*(u8**)(o+8)+0x1f4))HMAppend(o,0x4a);
  CHECK(func_0800C028,0x4b)
  CHECK(func_0800C040,0x4c)
  if((u8)func_0800BFAC(*(u8**)(o+8)+0x1f4))HMAppend(o,0xc);
  if((u8)func_0800BF64(*(u8**)(o+8)+0x1f4))HMAppend(o,0x49);
  CHECK(func_0800C05C,0x48)
 }else{
  j=0x4d;
  do{if(func_0800BD20(*(u8**)(o+8)+0x400,j))HMAppend(o,j);j++;}while(j<=0x88);
 }
 n=*(i16*)(o+0x850)+2;
 if(n>10)*(i32*)(o+0x848)=(n-10)<<20;else *(i32*)(o+0x848)=0;
 j1=0;
 one=28;
 do {
  HMSize *pa = &a; a.w=one; pa->h=2; func_0804E5C8(*(u32*)&a,o+0x14,0);
  index=*(i16*)(o+0x84e)+j1;
  if(index>1 && index<*(i16*)(o+0x850)+2) {
   i32 t8;
   i16 *p858;
   t8=(index-2)*2;
   p858=(i16*)(o+0x858);
   *(i32**)(o+0xa5c)=*(i32**)((((i32)*(i16*)((u8*)p858+t8))<<2)+(u32)tab);
   if(**(i32**)(o+0xa5c)) {
    func_0807A2B0(o,**(i32**)(o+0xa5c),text);
    k1 = 1;
    func_0804E780(HMGetSize(one,2,(HMSize*)((u8*)&b + HZ(j1))),o+0x14,0,0,text,0,k1);
   }
  }
  DmaTransfer_CopyMemoryDma3(o+0x14,(MEM_VRAM + 0xC00)+(((*(u16*)(o+0x840)>>4)+j1)&15)*0x700,0x700);
  j1++;
 }while(j1<=10);
 DmaTransfer_FillMemoryDma3(0,(MEM_VRAM + 0x10000)+(TB(o+0x820)<<5),0x700);
 j2=0;
 do {
  text[0]=ch=D_080FD0B0[j2*2+(o[0xa57]&1)*9];
  if(ch==0)goto done;
  text[1]=D_080FD0B0[j2*2+1+(o[0xa57]&1)*9];
  F4T(HMGetSizeP(&c,2,2),tiles);
  two=2;
  col=(text[0]<<8)|text[1];
  DGT(HMGetSizeP(&d,two,two),tiles,col);
  DmaTransfer_CopyMemoryDma3(tiles,(MEM_VRAM + 0x10000)+((TB(o+0x820)+j2*4+HZ(two+j2)+HZ(j2))<<5),0x80);
  j2++;
 }while(j2<=8);
 done:
 out=(u16*)SceneContext_GetDisplayRegs((i32*)o);
 *(u16*)text=0x1e40;
 *out=0x1e40;
}
