/* HMcn semantic names: generated ABI aliases */
#define FieldSceneUtilities_EnableIndexedMapOverlay func_0801DB60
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

M2C_UNK sub_0809C5E4(i32, i32);                     /* extern */
M2C_UNK sub_080AA880(i32, i32);                     /* extern */

void FieldSceneUtilities_EnableIndexedMapOverlay(void *arg0, i32 arg1) {
    sub_0809C5E4(M2C_FIELD(arg0, i32 *, 0x1038) + 0x34D8, arg1);
    sub_080AA880(M2C_FIELD(arg0, i32 *, 4), arg1);
}
