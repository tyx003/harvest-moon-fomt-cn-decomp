/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

M2C_UNK DmaTransfer_FillMemoryDma3(i32, i32, i32);                /* extern */
M2C_UNK func_0804EB50(i32, i32, i32, i32, i32);      /* extern */

void func_080C7F74(void *arg0) {
    DmaTransfer_FillMemoryDma3(0x03FF03FF, (MEM_VRAM + 0xFF8A), 0x28);
    DmaTransfer_FillMemoryDma3(0x03FF03FF, (MEM_VRAM + 0xFFCA), 0x28);
    func_0804EB50(M2C_FIELD(M2C_FIELD(arg0, void **, 8), i32 *, 0x1AA8), (MEM_VRAM + 0xFFB2), 0xA0, 0, 0x20);
}
