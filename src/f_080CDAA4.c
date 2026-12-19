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

M2C_UNK func_08050C24(i32, i32);                     /* extern */
M2C_UNK func_080CCE30();                             /* extern */

void func_080CDAA4(i32 arg0) {
    i32 temp_r4;

    func_080CCE30();
    temp_r4 = arg0 + 0x80;
    func_08050C24(temp_r4, 1);
    func_08050C24(temp_r4, 2);
    func_08050C24(temp_r4, 4);
    func_08050C24(temp_r4, 8);
}
