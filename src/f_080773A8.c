/* HMcn semantic names: generated ABI aliases */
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
typedef struct WindowTilemapBuffer {
    u16 scratch;
    u16 pad;
    u16 map[32][32];
} WindowTilemapBuffer;
enum DisplayRegIndex {
    DISP_REG_DISPCNT = 0,
    DISP_REG_BG1CNT = 5,
    DISP_REG_BG2CNT = 6,
    DISP_REG_BG1HOFS = 10,
    DISP_REG_BG1VOFS = 11,
    DISP_REG_BG2HOFS = 12,
    DISP_REG_BG2VOFS = 13,
    DISP_REG_BG3HOFS = 14,
    DISP_REG_BG3VOFS = 15
};
#define VRAM_BASE    MEM_VRAM
#define PALETTE_BASE MEM_PALETTE

extern u16 *SceneContext_GetDisplayRegs(void *);
extern void DmaTransfer_FillMemoryDma3(i32,void*,u32);
extern void DmaTransfer_CopyMemoryDma3(const void*,void*,u32);
extern void func_080D07E4(const void*,void*);
extern u8 D_084D4DDC[],D_084D529C[],D_084D52BC[];

/* Initializes the field scene's window overlay: resets the BG1-BG3 scroll
 * registers, wipes the window's 4bpp tile areas in VRAM, decompresses the
 * window tile graphics and palette, programs DISPCNT/BG1CNT/BG2CNT, then
 * builds the 16-row by 28-column window tilemap on the stack and copies it
 * to BG1's screen base at 0x0600F000. */
void func_080773A8(void *state) {
WindowTilemapBuffer tilemap;
u16 *reg;
u16 *scratch;
u16 tile;
i32 x,y;
u16 zero;
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG1HOFS; {u16 *t=&tilemap.scratch;*t=0;*reg=*t;}
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG1VOFS; {u16 *t=&tilemap.scratch;*t=0;*reg=*t;}
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG2HOFS; {u16 *t=&tilemap.scratch;*t=0;*reg=*t;}
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG2VOFS; {u16 *t=&tilemap.scratch;*t=0;*reg=*t;}
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG3HOFS; {u16 *t=&tilemap.scratch;*t=0;*reg=*t;}
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG3VOFS; {u16 *t=&tilemap.scratch;*t=0;*reg=*t;}
DmaTransfer_FillMemoryDma3(0,(void*)(VRAM_BASE+0x7FE0),32);
DmaTransfer_FillMemoryDma3(-1,(void*)(VRAM_BASE+0xE800),2048);
DmaTransfer_FillMemoryDma3(-1,(void*)(VRAM_BASE+0xF000),2048);
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_DISPCNT; {u16 *t=&tilemap.scratch;*t=0x640;zero=0;*reg=*t;}
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG2CNT; scratch=&tilemap.scratch; *scratch=0x1D42; *reg=*scratch;
reg=SceneContext_GetDisplayRegs(state)+DISP_REG_BG1CNT; scratch=&tilemap.scratch; *scratch=0x1E42; *reg=*scratch;
func_080D07E4(D_084D4DDC,(void*)VRAM_BASE);
DmaTransfer_CopyMemoryDma3(D_084D529C,(void*)PALETTE_BASE,32);
func_080D07E4(D_084D52BC,(void*)(VRAM_BASE+0xE800));
*(u16*)PALETTE_BASE=zero;
*(u16*)(PALETTE_BASE+0x42)=0x7BDE;
*(u16*)(PALETTE_BASE+0x44)=0x3DEF;
DmaTransfer_FillMemoryDma3(-1,tilemap.map,2048);
tile=0x2060;
for(y=0;y<16;y++){
for(x=0;x<28;x++){
tilemap.map[y*2][1+x]=tile+x;
tilemap.map[y*2+1][1+x]=tile+28+x;
}
tile+=56;
}
DmaTransfer_CopyMemoryDma3(tilemap.map,(void*)(VRAM_BASE+0xF000),2048);
}
