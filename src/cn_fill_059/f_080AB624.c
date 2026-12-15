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

M2C_UNK func_080ABDC0(void *, void *, i32, i32, void *, i32); /* extern */

void func_080AB624(void *arg0) {
    M2C_FIELD(arg0, i32 *, 8) = (i32) (0 - M2C_FIELD(arg0, i32 *, 0x24));
    func_080ABDC0(arg0 + 0x10, arg0 + 0x1C, 0, 0, arg0 + 8, 0);
}
