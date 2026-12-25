/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops12D_StartNpcInteraction func_08016570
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

M2C_UNK D_080A0020(i32, i32);                     /* extern */
i32 _call_via_r1(void *, i32);                      /* extern */
void *_call_via_r2(void **, i32, i32);              /* extern */

void NpcInteractionCommands_ops12D_StartNpcInteraction(void *arg0) {
    i32 temp_r1;
    void **temp_r0;
    void **temp_r0_2;
    void *temp_r0_3;
    void *temp_r4;

    temp_r4 = M2C_FIELD(arg0, void **, 4);
    temp_r1 = M2C_FIELD(temp_r4, i32 *, 0x8C);
    D_080A0020(temp_r1 + 0x1CD4, temp_r1 + 0x11);
    temp_r0 = M2C_FIELD(temp_r4, void ***, 0xA8);
    _call_via_r2(temp_r0, 0x23, M2C_FIELD(*temp_r0, i32 *, 0x38));
    temp_r0_2 = M2C_FIELD(temp_r4, void ***, 0xA8);
    temp_r0_3 = _call_via_r2(temp_r0_2, 0x23, M2C_FIELD(*temp_r0_2, i32 *, 0x40));
    if ((temp_r0_3 != NULL) && ((_call_via_r1(temp_r0_3, M2C_FIELD(M2C_FIELD(temp_r0_3, void **, 0x14), i32 *, 0x28)) << 0x18) == 0)) {
        _call_via_r1(temp_r0_3, M2C_FIELD(M2C_FIELD(temp_r0_3, void **, 0x14), i32 *, 0x20));
    }
}
