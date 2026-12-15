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

i32 func_080E3634(i32, i32, i32);                    /* extern */

u32 func_0809E3A0(i32 arg0, i32 arg1) {
    i32 temp_r1;
    i32 temp_r4;

    temp_r4 = arg0 + 0x38;
    temp_r1 = func_080E3634(arg0, temp_r4, arg1) ^ temp_r4;
    return (u32) ((0 - temp_r1) | temp_r1) >> 0x1F;
}
