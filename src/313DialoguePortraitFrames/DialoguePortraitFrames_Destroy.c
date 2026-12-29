#include "prelude.h"
#undef EC

/* identical to sub_08009338 (matched), with its names changed by decomp.wtf */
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

M2C_UNK func_08000608(M2C_UNK *);                    /* extern */

void func_080AD6BC(M2C_UNK *arg0, i32 arg1) {
    func_08000608((void *)*arg0);
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
