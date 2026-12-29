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

void func_080CFA64(void *arg0, i32 arg1) {
    *(void **)(MEM_IWRAM + 0x418) = arg0;
    M2C_FIELD(arg0, i32 *, 0) = (i32) (arg1 - 0x10);
    M2C_FIELD(arg0, i32 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 8) = 0;
    M2C_FIELD(arg0, i32 *, 0xC) = 0;
}
