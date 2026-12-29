/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *SceneContext_GetDisplayRegs(void*);
void DmaTransfer_FillMemoryDma3(i32,u32,u32);
void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
void func_080510AC(u32,i32,i32,i32,i32,i32,i32);
void func_0804E3D4(u32,void*,i32,i32,i32,i32,i32);
extern u32 D_080F97CC,D_080F97D0,D_080F97D4;
extern u16 D_080FAA38[];
#define SETR(off,val) {u16 *r=SceneContext_GetDisplayRegs(scene); u16 *t=&l.value; *t=(val); r[(off)/2]=*t;}
static inline u32 PrepGlyph(u16 *hp,u16 w,u16 h,i32 i){u32 c=D_080FAA38[i]; hp[0]=w; hp[1]=h; return c;}
static inline void DrawGlyph(u32 sz,u8 *b,u32 color,i32 one){func_0804E3D4(sz,b,0,0,color,0,one);}
static inline void DrawGlyphZ(u32 sz,u8 *b,u32 color,i32 z,i32 one){func_0804E3D4(sz,b,0,0,color,z,one);}
/* Records-screen display setup. Resets blend/window regs (BLDY is loaded from
 * scene+0x14C), clears the final BG palette block and screen blocks 28/29/30, then
 * sets DISPCNT=0x1E40 (BG1+BG2+BG3+OBJ, OBJ 1D) with BG3CNT=0x5C43 (screen 28),
 * BG2CNT=0x1D41 (screen 29), BG1CNT=0x5E42 (screen 30). Loads the shared tile set
 * (D_080F97CC, D_080F97D0 bytes -> 0x06000000) and BG palette (D_080F97D4 ->
 * 0x05000000), fills screen 28 with tile-3 entries and draws a 32x3-tile rect at the
 * top of screen 29 (func_080510AC). Writes OBJ palette slot 2 colors 0x3E0 / 0x0000 /
 * 0x4218 (0x05000040) and mirrors those three colors into the palette slot resolved
 * from the handle record at scene+0x124 (func_080074C8). Finally bakes a 24-glyph OBJ
 * font: for each i, draws the 1x2-tile glyph of character id D_080FAA38[i]
 * ("0123456789 x" + "GYour medals" - the digits, 'x' and the letters used by the
 * medals/money readout) into a 64-byte buffer (func_0804E3D4) and DMAs it to OBJ VRAM
 * at 0x06010000 + (tile slot from the handle at scene+0x11C via func_08007D54 + 2*i)*32. */
void func_0805D708(u8 *scene){
 struct {u16 value;u8 pad[6];} l; u8 tileBuf[128]; union {u32 word;u16 half[2];} glyphSize;
 i32 z;
 i32 glyphIndex, one, two; u16 colorA[1],colorB[1]; i32 zero;
 SETR(20,0)
 {u16 *r=SceneContext_GetDisplayRegs(scene); u16 *t=&l.value; *t=*(u16*)(scene+332); r[22/2]=*t;}
 SETR(24,0)
 SETR(26,0)
 SETR(28,0)
 SETR(30,0)
 DmaTransfer_FillMemoryDma3(0,(MEM_VRAM + 0x7FE0),32);
 DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xE000),2048);
 DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xE800),2048);
 DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xF000),2048);
 {u16 *r=SceneContext_GetDisplayRegs(scene); u16 *t=&l.value; *t=0x1e40; zero=0; r[0]=*t;}
 SETR(14,0x5c43)
 SETR(12,0x1d41)
 SETR(10,0x5e42)
 DmaTransfer_CopyMemoryDma3((void*)D_080F97CC,MEM_VRAM,D_080F97D0);
 DmaTransfer_FillMemoryDma3(0x30003,(MEM_VRAM + 0xE000),2048);
 SETR(28,zero)
 SETR(30,zero)
 func_080510AC((MEM_VRAM + 0xE800),0,0,32,3,zero,zero);
 SETR(24,zero)
 SETR(26,zero)
 SETR(20,zero)
 SETR(22,zero)
 DmaTransfer_CopyMemoryDma3((void*)D_080F97D4,MEM_PALETTE,32);
 {vu16 *pp=(vu16*)(MEM_PALETTE + 0x40); colorA[0]=0x3e0; *pp++=colorA[0]; *pp++=zero; colorB[0]=0x4218; *pp++=colorB[0];}
 {u8 *q=scene+292;
 *(u16*)((TilePaletteManager_PalettePool_HandleToIndex(q,*(i32*)(q+4))<<5)+(MEM_PALETTE + 0x200))=colorA[0];
 *(u16*)((TilePaletteManager_PalettePool_HandleToIndex(q,*(i32*)(q+4))<<5)+(MEM_PALETTE + 0x202))=zero;
 *(u16*)((TilePaletteManager_PalettePool_HandleToIndex(q,*(i32*)(q+4))<<5)+(MEM_PALETTE + 0x204))=colorB[0];}
 glyphIndex=0;
 {i32 z; z=0;
 do {
  u32 charId; one=1; two=2;
  charId=PrepGlyph(glyphSize.half,two,two,glyphIndex);
  DrawGlyphZ(glyphSize.word,tileBuf,charId,z,one);
  {u8 *q=scene+284;DmaTransfer_CopyMemoryDma3(tileBuf,((TilePaletteManager_TilePool_ResolveHandle(q,*(i32*)(q+4))+glyphIndex*4)<<5)+(MEM_VRAM + 0x10000),128);}
  glyphIndex++;
 }while(glyphIndex<=19);
 }
}
