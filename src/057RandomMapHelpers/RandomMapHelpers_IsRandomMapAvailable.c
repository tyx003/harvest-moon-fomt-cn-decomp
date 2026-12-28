/* HMcn semantic names: generated ABI aliases */
#define RandomMapHelpers_IsRandomMapAvailable func_08019CCC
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

i32 GetSeason(i32);                              /* extern */
void *GetMapHeader(i32);                            /* extern */
i32 sub_080A5EE8(void *, i32);                      /* extern */

i32 RandomMapHelpers_IsRandomMapAvailable(void *arg0, i32 arg1) {
    if ((M2C_FIELD(GetMapHeader(M2C_FIELD(M2C_FIELD(arg0, void **, 4), i32 *, 4)), u8 *, 0x24) != 0) || ((GetSeason(M2C_FIELD(arg0, i32 *, 0x1038) + 0x10) != 3) && ((sub_080A5EE8(M2C_FIELD(arg0, void **, 4), arg1) << 0x18) == 0))) {
        return 0;
    }
    return 1;
}
