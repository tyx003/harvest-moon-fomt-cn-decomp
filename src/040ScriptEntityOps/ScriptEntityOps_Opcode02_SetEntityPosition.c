/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode02_SetEntityPosition func_08011F34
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

i32 _call_via_r1(void **, i32);                     /* extern */
M2C_UNK D_080D7754(void *, M2C_UNK, i32, M2C_UNK, i32, i32); /* extern */

void ScriptEntityOps_Opcode02_SetEntityPosition(void *arg0, M2C_UNK arg1, M2C_UNK arg2, i32 arg3, i32 arg4) {
    void **temp_r0;
    void *temp_r4;

    temp_r4 = M2C_FIELD(arg0, void **, 4);
    temp_r0 = M2C_FIELD(temp_r4, void ***, 0xA8);
    D_080D7754(temp_r4, arg1, _call_via_r1(temp_r0, M2C_FIELD(*temp_r0, i32 *, 0x14)), arg2, arg3, arg4);
}
