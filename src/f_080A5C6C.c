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

M2C_UNK func_080A5610(void *, i32, i32, i32);        /* extern */

void func_080A5C6C(void *arg0) {
    i32 temp_r0;

    temp_r0 = M2C_FIELD(arg0, i32 *, 4);
    switch (temp_r0) {                              /* irregular */
    case 42:
        func_080A5610(arg0, 0x0810660C, 0xB, 3);
        break;
    case 43:
        func_080A5610(arg0, 0x0810660C, 0x13, 3);
        break;
    }
    M2C_FIELD(arg0, i8 *, 0x29) = 1;
}
