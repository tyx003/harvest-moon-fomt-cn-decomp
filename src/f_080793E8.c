/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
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

u16 *SceneContext_GetDisplayRegs(void*);i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
void DmaTransfer_FillMemoryDma3(i32,void*,u32);void DmaTransfer_CopyMemoryDma3(void*,void*,u32);
void func_080510AC(void*,i32,i32,i32,i32,i32,i32);
extern void *D_080F97CC,*D_080F97D4;extern u32 D_080F97D0;
#define Set798(r,v,n) (*(r)=(*(v)=(n)))

/* Sets up a selection screen: tilemaps, tileset, palettes and a tile-number grid. */
void func_080793E8(u8 *screen){
struct {u16 temp,pad;u16 buf[1024];} work;
#define temp work.temp
#define buf work.buf
u16 tileId;u32 nextTile;u16 *rowBase;u16 *rowA,*rowB;u8 *selector;i32 col,row;u32 gridValue;
Set798(SceneContext_GetDisplayRegs(screen)+10,&temp,0);
Set798(SceneContext_GetDisplayRegs(screen)+11,&temp,0);
Set798(SceneContext_GetDisplayRegs(screen)+12,&temp,0);
Set798(SceneContext_GetDisplayRegs(screen)+13,&temp,0);
Set798(SceneContext_GetDisplayRegs(screen)+14,&temp,0);
Set798(SceneContext_GetDisplayRegs(screen)+15,&temp,0);
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),32);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE000),0x800);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE800),0x800);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF000),0x800);
Set798(SceneContext_GetDisplayRegs(screen)+7,&temp,0x1c43);
Set798(SceneContext_GetDisplayRegs(screen)+6,&temp,0x1d41);
Set798(SceneContext_GetDisplayRegs(screen)+5,&temp,0x1e42);
DmaTransfer_CopyMemoryDma3(D_080F97CC,(void*)MEM_VRAM,D_080F97D0);
DmaTransfer_FillMemoryDma3(0x30003,(void*)(MEM_VRAM + 0xE000),0x800);
func_080510AC((void*)(MEM_VRAM + 0xE800),0,0,32,3,0,0);
DmaTransfer_CopyMemoryDma3(D_080F97D4,(void*)MEM_PALETTE,32);
*(u16*)(MEM_PALETTE + 0x40)=0x3e0;*(u16*)(MEM_PALETTE + 0x42)=0;*(u16*)(MEM_PALETTE + 0x44)=0x4218;
selector=screen+0x828;
*(u16*)((MEM_PALETTE + 0x200)+(TilePaletteManager_PalettePool_HandleToIndex(selector,*(i32*)(selector+4))<<5))=0x3e0;
*(u16*)((MEM_PALETTE + 0x202)+(TilePaletteManager_PalettePool_HandleToIndex(selector,*(i32*)(selector+4))<<5))=0;
*(u16*)((MEM_PALETTE + 0x204)+(TilePaletteManager_PalettePool_HandleToIndex(selector,*(i32*)(selector+4))<<5))=0x4218;
DmaTransfer_FillMemoryDma3(-1,buf,0x800);
{u16 *bp;tileId=0x2060;row=0;bp=buf;rowBase=buf+1;
loop:
{i32 nextRow;col=0;{u16 *a0=rowBase+row*64;i32 bo=row*2;u16 *b0;do{nextTile=tileId+56;}while(0);do{nextRow=row+1;}while(0);b0=(u16*)((bo+1)*64+(u32)rowBase);gridValue=tileId+28;rowB=b0;rowA=a0;}
do{*rowA=tileId+col;*rowB=gridValue;gridValue++;rowB++;rowA++;col++;}while(col<=27);
tileId=nextTile;
row=nextRow;}if(row<=15)goto loop;
DmaTransfer_CopyMemoryDma3(bp,(void*)(MEM_VRAM + 0xF000),0x800);}
}
