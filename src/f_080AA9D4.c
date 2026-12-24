/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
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

M2C_UNK DmaTransfer_CopyMemoryDma3(i32, i32, i32);                /* extern */

void func_080AA9D4(void *arg0, i32 arg1) {
    if ((arg1 != 0) && (M2C_FIELD(arg0, i32 *, 0) == 2)) {
        DmaTransfer_CopyMemoryDma3(M2C_FIELD(arg0, i32 *, 0x2C), arg1, 0xB000);
    }
}
