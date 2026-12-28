#define PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity func_08016A80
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

i32 _call_via_r1(void *, i32);                      /* extern */
void *_call_via_r2(void **, i32, i32);              /* extern */

void PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity(void *arg0, i32 arg1) {
    void **temp_r0;
    void **temp_r0_2;
    void *temp_r0_3;
    void *temp_r4;

    temp_r4 = M2C_FIELD(arg0, void **, 4);
    temp_r0 = M2C_FIELD(temp_r4, void ***, 0xA8);
    _call_via_r2(temp_r0, arg1, M2C_FIELD(*temp_r0, i32 *, 0x38));
    temp_r0_2 = M2C_FIELD(temp_r4, void ***, 0xA8);
    temp_r0_3 = _call_via_r2(temp_r0_2, arg1, M2C_FIELD(*temp_r0_2, i32 *, 0x40));
    if ((temp_r0_3 != NULL) && ((_call_via_r1(temp_r0_3, M2C_FIELD(M2C_FIELD(temp_r0_3, void **, 0x14), i32 *, 0x28)) << 0x18) == 0)) {
        _call_via_r1(temp_r0_3, M2C_FIELD(M2C_FIELD(temp_r0_3, void **, 0x14), i32 *, 0x20));
    }
}
