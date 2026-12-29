/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetNewKeys func_080088D4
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

i32 SceneContext_InputGetNewKeys();                                 /* extern */
M2C_UNK func_080C05C0(i32);                          /* extern */
M2C_UNK func_080C06D0(i32);                          /* extern */

void func_080C059C(i32 arg0) {
    i32 temp_r4;

    temp_r4 = SceneContext_InputGetNewKeys();
    func_080C06D0(arg0);
    if (!(8 & temp_r4)) {
        func_080C05C0(arg0);
    }
}
