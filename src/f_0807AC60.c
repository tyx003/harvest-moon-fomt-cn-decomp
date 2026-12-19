#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_08051F8C (matched), with its names changed by decomp.wtf */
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

M2C_UNK func_08078C6C(void ***, i32);                /* extern */
M2C_UNK func_080D30CC(void **, i32, i32);            /* extern */

i32 *func_0807AC60(i32 *arg0, void *arg1) {
    void **sp0;
    i32 temp_r1;

    func_08078C6C(&sp0, M2C_FIELD(arg1, i32 *, 4));
    if (sp0 != NULL) {
        func_080D30CC(sp0, 3, M2C_FIELD(*sp0, i32 *, 8));
    }
    temp_r1 = M2C_FIELD(arg1, i32 *, 8);
    M2C_FIELD(arg1, i32 *, 8) = 0;
    *arg0 = temp_r1;
    return arg0;
}
