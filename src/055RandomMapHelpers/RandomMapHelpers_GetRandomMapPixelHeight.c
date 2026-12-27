/* HMcn semantic names: generated ABI aliases */
#define RandomMapHelpers_GetRandomMapPixelHeight func_08019D7C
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

i32 D_0800BEF4(i32);                              /* extern */
i32 D_0800C540(i32);                              /* extern */
i32 D_0800CE44(i32);                              /* extern */
i32 GetSeason(i32);                              /* extern */
M2C_UNK sub_0803A8B8(M2C_UNK, i32, i32, i32, i32);  /* extern */
void *GetMapHeader();                               /* extern */

i32 RandomMapHelpers_GetRandomMapPixelHeight(void *arg0, M2C_UNK arg1) {
    i32 temp_r5;
    i32 temp_r6;
    i32 temp_r8;

    temp_r8 = GetSeason(M2C_FIELD(arg0, i32 *, 0x1038) + 0x10);
    temp_r6 = D_0800BEF4(M2C_FIELD(arg0, i32 *, 0x1038) + 0x1F4);
    temp_r5 = D_0800C540(M2C_FIELD(arg0, i32 *, 0x1038) + 0x410);
    sub_0803A8B8(arg1, temp_r8, temp_r6, temp_r5, D_0800CE44(M2C_FIELD(arg0, i32 *, 0x1038) + 0x5F0));
    return M2C_FIELD(GetMapHeader(), u16 *, 0x22) * 8;
}
