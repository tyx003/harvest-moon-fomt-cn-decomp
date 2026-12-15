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

i32 func_080D0538(void *arg0, void *arg1) {
    i32 var_r3;

    var_r3 = 0;
    if ((M2C_FIELD(arg1, u8 *, 0) == M2C_FIELD(arg0, u8 *, 2)) && (M2C_FIELD(arg1, u8 *, 1) == M2C_FIELD(arg0, u8 *, 3))) {
        var_r3 = 1;
    }
    return var_r3;
}
