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
extern void *D_080FAA6C[];
void func_0805F8FC(u8 *obj)
{
volatile u16 h; u16 z;
void **src; u8 *dst; i32 i;
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),0x20);
DmaTransfer_FillMemoryDma3(0x10661066,(void*)(MEM_VRAM + 0xE000),0x800);
DmaTransfer_FillMemoryDma3(0x10661066,(void*)(MEM_VRAM + 0xE800),0x800);
DmaTransfer_FillMemoryDma3(0x10661066,(void*)(MEM_VRAM + 0xF000),0x800);
func_080D07E4((void*)0x084C91C0,(void*)MEM_VRAM);
DmaTransfer_CopyMemoryDma3((void*)0x084CDB7C,(void*)MEM_PALETTE,0x40);
*(u16*)MEM_PALETTE=0x7FFF;
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=7232; z=0; p[0]=7232; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=7747; p[7]=7747; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=7490; p[6]=7490; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=7233; p[5]=7233; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=z; p[12]=z; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=z; p[13]=z; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=z; p[14]=z; }
{ u16 *p; p=SceneContext_GetDisplayRegs(obj); h=z; p[15]=z; }
dst=obj+0x20; src=D_080FAA6C;
for(i=19;i>=0;i--){ func_080D07E4(*src++,dst); dst+=0x500; }
}
