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

M2C_UNK func_08050B18(i32, i32);                     /* extern */
M2C_UNK func_08050C48(i32, i32);                     /* extern */

void func_080CA3B0(i32 arg0, i32 arg1) {
    i32 temp_r4;

    temp_r4 = arg0 + 0x348;
    func_08050C48(temp_r4, 4);
    func_08050C48(temp_r4, 8);
    func_08050C48(temp_r4, 1);
    func_08050C48(temp_r4, 2);
    func_08050C48(temp_r4, 0x10);
    func_08050C48(temp_r4, 0x20);
    func_08050B18(temp_r4, arg1);
}
