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

void func_080D04FC(void *arg0, i8 arg1, i8 arg2, void *arg3) {
    M2C_FIELD(arg0, i8 *, 0) = arg1;
    M2C_FIELD(arg0, i8 *, 1) = arg2;
    M2C_FIELD(arg0, u8 *, 2) = (u8) M2C_FIELD(arg3, u8 *, 0);
    M2C_FIELD(arg0, u8 *, 3) = (u8) M2C_FIELD(arg3, u8 *, 1);
}
