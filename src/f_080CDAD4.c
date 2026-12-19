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

M2C_UNK func_080CD0B0(void *);                       /* extern */
M2C_UNK func_080CD5E4();                             /* extern */
M2C_UNK func_080CDFA0();                             /* extern */
M2C_UNK func_080CE4F8();                             /* extern */

void func_080CDAD4(void *arg0) {
    if (M2C_FIELD(arg0, i32 *, 0x8C) != 0) {
        func_080CD5E4();
    }
    if (M2C_FIELD(arg0, i32 *, 0x90) != 0) {
        func_080CE4F8();
    }
    if (M2C_FIELD(arg0, i32 *, 0x94) != 0) {
        func_080CDFA0();
    }
    func_080CD0B0(arg0);
}
