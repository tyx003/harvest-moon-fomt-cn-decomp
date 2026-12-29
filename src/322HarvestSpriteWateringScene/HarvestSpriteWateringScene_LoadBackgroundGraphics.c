/* HMcn semantic names: generated ABI aliases */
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

void DmaTransfer_FillMemoryDma3(i32 a, i32 b, i32 c);
void func_080D07E4(i32 a, i32 b);
void DmaTransfer_CopyMemoryDma3(i32 a, i32 b, i32 c);
i32 SceneContext_GetDisplayRegs(i32 *obj);

void func_080C1038(i32 *obj) {
    vu16 v;
    DmaTransfer_FillMemoryDma3(0, (MEM_VRAM + 0x7FE0), 0x20);
    DmaTransfer_FillMemoryDma3(-1, (MEM_VRAM + 0xF000), 0x800);
    DmaTransfer_FillMemoryDma3(-1, (MEM_VRAM + 0xF800), 0x800);
    func_080D07E4(0x084C5530, (MEM_VRAM + 0xF800));
    func_080D07E4(0x084C573C, (MEM_VRAM + 0xF000));
    func_080D07E4(0x084C5814, MEM_VRAM);
    DmaTransfer_CopyMemoryDma3(0x084C624C, (MEM_PALETTE + 0x20), 0x200);
    *(i16 *)SceneContext_GetDisplayRegs(obj) = v = 0x1640;
    *(i16 *)((u8 *)SceneContext_GetDisplayRegs(obj) + 0xA) = v = 0x1E41;
    *(i16 *)((u8 *)SceneContext_GetDisplayRegs(obj) + 0xC) = v = 0x1F42;
}
