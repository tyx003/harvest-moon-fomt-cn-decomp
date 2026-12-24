/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC

extern i32 SceneContext_GetInput(void *); extern i16 *SceneContext_GetDisplayRegs(void *); extern i32 SceneContext_GetResourceQueue(void *); extern i32 SceneContext_GetTaskQueue(void *); extern i32 SceneContext_GetEvents(void *); extern void DmaTransfer_FillMemoryDma3(i32,i32,i32); extern void func_08050AC8(i32,i32,i32,i16*,i32,i32,i32);static inline u16 set(u16 *p,u16 v){*p=v;return *p;}void func_080B81F8(u8 *arg0){u16 tmp; i32 z; i32 a,b,d,f; i16*c; *SceneContext_GetDisplayRegs(arg0)=(*(u16 *)&tmp=0x1F40,z=0,tmp); SceneContext_GetDisplayRegs(arg0)[5]=(*(u16 *)&tmp=0x1F45,tmp); SceneContext_GetDisplayRegs(arg0)[6]=(*(u16 *)&tmp=0x1E43,tmp); SceneContext_GetDisplayRegs(arg0)[7]=(*(u16 *)&tmp=0x1D46,tmp); DmaTransfer_FillMemoryDma3(0,(MEM_VRAM + 0xBFE0),0x20); a=*(i32*)(arg0+0x718);b=SceneContext_GetInput(arg0);d=SceneContext_GetResourceQueue(arg0);c=SceneContext_GetDisplayRegs(arg0);f=SceneContext_GetTaskQueue(arg0); func_08050AC8(a,b,d,c,f,SceneContext_GetEvents(arg0),z);arg0[0xDD]=1;arg0[0x9D]=1;}
