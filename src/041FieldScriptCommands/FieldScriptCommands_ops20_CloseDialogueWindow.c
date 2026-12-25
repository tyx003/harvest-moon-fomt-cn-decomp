/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops20_CloseDialogueWindow func_08012528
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

M2C_UNK D_08050B00();                             /* extern */
M2C_UNK D_080D7718(void *);                       /* extern */
M2C_UNK D_080D772C(void *);                       /* extern */
M2C_UNK D_080D7740(void *);                       /* extern */

void FieldScriptCommands_ops20_CloseDialogueWindow(void *arg0) {
    void *temp_r4;

    temp_r4 = M2C_FIELD(arg0, void **, 4);
    if (M2C_FIELD(temp_r4, i32 *, 0xAC) != 0) {
        D_08050B00();
        D_080D7740(temp_r4);
        D_080D772C(temp_r4);
        D_080D7718(temp_r4);
        M2C_FIELD(temp_r4, i32 *, 0x9C) = 0xF;
    }
}
