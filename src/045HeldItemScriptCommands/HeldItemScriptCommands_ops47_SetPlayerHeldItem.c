/* HMcn semantic names: generated ABI aliases */
#define HeldItemScriptCommands_ops47_SetPlayerHeldItem func_08014038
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

void *_call_via_r2(void **, i32, i32);              /* extern */
M2C_UNK _call_via_r3(void *, i32, u8, i32);         /* extern */

i32 HeldItemScriptCommands_ops47_SetPlayerHeldItem(void *arg0, i32 arg1, u8 arg2) {
    void **temp_r0;
    void *temp_r0_2;
    void *temp_r4;

    temp_r4 = M2C_FIELD(arg0, void **, 4);
    temp_r0 = M2C_FIELD(temp_r4, void ***, 0xA8);
    temp_r0_2 = _call_via_r2(temp_r0, 0, M2C_FIELD(*temp_r0, i32 *, 0x40));
    _call_via_r3(temp_r0_2, arg1, arg2, M2C_FIELD(M2C_FIELD(temp_r0_2, void **, 0x14), i32 *, 0x5C));
    M2C_FIELD(temp_r4, i32 *, 0x9C) = 0x19;
    return 1;
}
