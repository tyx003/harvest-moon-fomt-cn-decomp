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

i32 func_080005D4(i32);                              /* extern */
i32 func_080C07F8(i32, i32);                         /* extern */

void *func_080C78CC(void *arg0, i32 arg1) {
    M2C_FIELD(arg0, i32 *, 0) = 0x080E7990;
    M2C_FIELD(arg0, i32 *, 4) = func_080C07F8(func_080005D4(0x98C), arg1);
    return arg0;
}
