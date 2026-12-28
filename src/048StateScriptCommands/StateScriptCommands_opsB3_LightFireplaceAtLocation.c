/* HMcn semantic names: generated ABI aliases */
#define StateScriptCommands_opsB3_LightFireplaceAtLocation func_08014568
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

M2C_UNK _call_via_r2(void **, M2C_UNK, i32);        /* extern */

void StateScriptCommands_opsB3_LightFireplaceAtLocation(void *arg0, M2C_UNK arg1) {
    void **temp_r0;

    temp_r0 = M2C_FIELD(M2C_FIELD(arg0, void **, 4), void ***, 0xA8);
    _call_via_r2(temp_r0, arg1, M2C_FIELD(*temp_r0, i32 *, 0x150));
}
