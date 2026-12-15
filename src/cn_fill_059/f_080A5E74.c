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

void *func_080A40D0(i32);                            /* extern */

i32 func_080A5E74(void *arg0, i32 arg1, i32 arg2) {
    return M2C_FIELD(arg0, i32 *, 0x2C) + ((arg1 + (M2C_FIELD(func_080A40D0(M2C_FIELD(arg0, i32 *, 4)), u16 *, 0x20) * arg2)) * 4);
}
