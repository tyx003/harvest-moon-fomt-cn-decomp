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

u16 *SceneContext_GetDisplayRegs(void *obj);
void DmaTransfer_CopyMemoryDma3(void *src, void *dst, u32 size);
void DmaTransfer_FillMemoryDma3(i32 val, void *dst, u32 size);
void func_080D07E4(const void *src, void *dst);

/* func_08054CD0: one-shot VRAM/palette/display setup for the digging
 * minigame scene (func_08052714). Clears the blank tile (0x06007FE0) and
 * blank-fills the three BG tilemaps at 0x0600E000/E800/F000; decompresses
 * the BG3 tilemap (0x500 bytes) and start of the BG2 tilemap (0xC0) from
 * ROM 0x084BEC40, unpacks two working data blobs to the scene scratch
 * buffer (+0x1D5A), tile data (0x084BEE84) to VRAM 0x06000000, the 256-
 * color palette (0x084BFB2C) to 0x05000000, and the first frame of the
 * streamed gfx buffers at +0x558 (4 x 0x600 bytes cycled to VRAM by the
 * scene loop). Display regs: DISPCNT=0x1E40 (mode 0, OBJ 1D, BG0-3+OBJ+
 * Win0/1), BG1CNT=0x1E41 (pri 1, screen block 0x1E), BG2CNT=0x1D42
 * (pri 2, block 0x1D), BG3CNT=0x1C43 (pri 3, block 0x1C), BG1-3 scrolls 0. */
void func_08054CD0(u8 *scene)
{
volatile u16 regValue; u16 zero;
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),0x20);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE000),0x800);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE800),0x800);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF000),0x800);
func_080D07E4((void*)0x084BEC40,scene+0x1D5A);
DmaTransfer_CopyMemoryDma3(scene+0x1D5A,(void*)(MEM_VRAM + 0xE000),0x500);
DmaTransfer_CopyMemoryDma3(scene+0x1D5A,(void*)(MEM_VRAM + 0xE800),0xC0);
func_080D07E4((void*)0x084BEE30,scene+0x1D5A);
func_080D07E4((void*)0x084BEE58,scene+0x1D5A);
func_080D07E4((void*)0x084BEE84,(void*)MEM_VRAM);
DmaTransfer_CopyMemoryDma3((void*)0x084BFB2C,(void*)MEM_PALETTE,0x200);
func_080D07E4((void*)0x084BFBCC,scene+0x558);
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=0x1E40; zero=0; displayRegs[0]=0x1E40; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=0x1C43; displayRegs[7]=0x1C43; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=0x1D42; displayRegs[6]=0x1D42; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=0x1E41; displayRegs[5]=0x1E41; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=zero; displayRegs[10]=zero; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=zero; displayRegs[11]=zero; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=zero; displayRegs[12]=zero; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=zero; displayRegs[13]=zero; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=zero; displayRegs[14]=zero; }
{ u16 *displayRegs; displayRegs=SceneContext_GetDisplayRegs(scene); regValue=zero; displayRegs[15]=zero; }
}
