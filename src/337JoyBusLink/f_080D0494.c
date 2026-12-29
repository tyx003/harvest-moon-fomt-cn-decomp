#include "prelude.h"
#include "gbaio.h"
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

i32 func_080D0494(void) {
    i32 var_r2;
    void *temp_r0;

    var_r2 = 0;
    temp_r0 = *(void **)(MEM_IWRAM + 0x420);
    if (M2C_FIELD(temp_r0, i32 *, 0x34) == M2C_FIELD(temp_r0, i32 *, 0x38)) {
        var_r2 = 1;
    }
    return var_r2;
}
