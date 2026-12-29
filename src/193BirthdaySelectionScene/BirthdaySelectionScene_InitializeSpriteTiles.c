/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 D_080F97D4;
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
void DmaTransfer_CopyMemoryDma3(i32,i32,i32);void DmaTransfer_FillMemoryDma3(i32,i32,i32);
typedef struct{u8 a:6;u8 b:2;}B3F;
typedef struct{u8 a:2;u8 b:2;u8 c:2;u8 d:2;}B3D;
typedef struct{u16 a:10;u16 b:6;}B40;
typedef struct{u8 a:2;u8 b:2;u8 c:4;}B41;
typedef struct{u16 a:9;u16 b:7;}B3E;
static inline u8*Setup(u8*arg0,u8*p30,u8**out){u8*p3C;u8*p28;p3C=arg0+60;DmaTransfer_FillMemoryDma3(0,(i32)p3C,8);
((B3F*)(arg0+63))->b=2;((B3D*)(arg0+61))->d=1;((B3D*)(arg0+61))->b=1;
p28=arg0+40;((B40*)(arg0+64))->a=TilePaletteManager_TilePool_ResolveHandle(p28,*(i32*)(p28+4));
((B41*)(arg0+65))->c=TilePaletteManager_PalettePool_HandleToIndex(p30,*(i32*)(p30+4));((B41*)(arg0+65))->b=3;
*out=p28;return p3C;}
void func_0806E1B0(u8*arg0){
i32 src=D_080F97D4;u8*p30=arg0+48;u8*p28;u8*p3C;u8*end;i32 i,j;
DmaTransfer_CopyMemoryDma3(src,(TilePaletteManager_PalettePool_HandleToIndex(p30,*(i32*)(p30+4))<<5)+(MEM_PALETTE + 0x200),32);
*(u16*)((MEM_PALETTE + 0x20E) + (TilePaletteManager_PalettePool_HandleToIndex(p30,*(i32*)(p30+4))<<5))=0x27F;
p3C=Setup(arg0,p30,&p28);i=0;end=p3C;
for(;i<=7;i++){for(j=0;j<=7;j++){*(u32*)(((TilePaletteManager_TilePool_ResolveHandle(p28,*(i32*)(p28+4))+i)<<5)+(j<<2)+(MEM_VRAM + 0x10000))=0x77777777;}}
((B3E*)(arg0+62))->a=(((i8)arg0[56])<<5)+((((i8)arg0[56])<<1)+2);*end=40;
}
