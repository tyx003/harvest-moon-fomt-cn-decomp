/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode05_SetEntityFacing func_08011FB4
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

M2C_UNK func_08031F2C(void *, i32);                  /* extern */
void *_call_via_r2(void **, M2C_UNK, i32);          /* extern */

void ScriptEntityOps_Opcode05_SetEntityFacing(void *arg0, M2C_UNK arg1, i32 arg2) {
    void **temp_r0;
    void *temp_r0_2;

    temp_r0 = M2C_FIELD(M2C_FIELD(arg0, void **, 4), void ***, 0xA8);
    temp_r0_2 = _call_via_r2(temp_r0, arg1, M2C_FIELD(*temp_r0, i32 *, 0x40));
    if ((temp_r0_2 != NULL) && (M2C_FIELD(temp_r0_2, u8 *, 0x20) != arg2)) {
        func_08031F2C(temp_r0_2, arg2);
    }
}
