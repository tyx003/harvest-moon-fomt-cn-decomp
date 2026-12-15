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

M2C_UNK func_080007EC(void *, i32);                  /* extern */
M2C_UNK func_080D30CC(void *, i32, i32);             /* extern */

void func_080B3640(void *arg0, i32 arg1) {
    void *temp_r1;

    M2C_FIELD(arg0, i32 *, 0) = 0x080E793C;
    temp_r1 = M2C_FIELD(arg0, void **, 4);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 4), i32 *, 8));
    }
    func_080007EC(arg0, arg1);
}
