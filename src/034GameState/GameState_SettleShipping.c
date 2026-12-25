/* HMcn semantic names: generated ABI aliases */
#define GameState_SettleShipping func_080113EC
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

i32 D_0800B100(i32);                              /* extern */
M2C_UNK D_0800B22C(i32);                          /* extern */
M2C_UNK D_0809A610(i32, i32);                     /* extern */

u32 GameState_SettleShipping(void *arg0) {
    i32 temp_r0;
    i32 temp_r6;
    i32 temp_r7;

    temp_r7 = (i32)(arg0 + 0x54);
    temp_r0 = D_0800B100(temp_r7);
    temp_r6 = (i32)(arg0 + 0x1AA8);
    D_0809A610(temp_r6, temp_r0);
    if (M2C_FIELD(arg0, u8 *, 0x34C5) != 0) {
        D_0809A610(temp_r6, temp_r0);
        M2C_FIELD(arg0, u8 *, 0x34C5) = 0U;
    }
    D_0800B22C(temp_r7);
    return (u32) ((0 - temp_r0) | temp_r0) >> 0x1F;
}
