/* HMcn semantic names: generated ABI aliases */
#define FieldSceneUtilities_SetMapByte58To20 func_0801DB0C
#include "prelude.h"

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

M2C_UNK sub_080A604C(i32);                          /* extern */

void FieldSceneUtilities_SetMapByte58To20(void *arg0) {
    sub_080A604C(M2C_FIELD(arg0, i32 *, 4));
}
