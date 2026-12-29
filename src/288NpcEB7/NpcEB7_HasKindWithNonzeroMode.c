#include "prelude.h"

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

u32 func_0809E5C4(void *arg0) {
    u32 var_r2;
    u8 temp_r1;

    var_r2 = 0;
    temp_r1 = M2C_FIELD(arg0, u8 *, 0x14);
    if (((temp_r1 << 0x1C) != 0) && (0x70 & temp_r1)) {
        var_r2 = temp_r1 >> 7;
    }
    return var_r2;
}
