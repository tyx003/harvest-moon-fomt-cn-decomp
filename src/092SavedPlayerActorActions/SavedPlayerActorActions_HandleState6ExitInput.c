#include "prelude.h"
#define SavedPlayerActorActions_HandleState6ExitInput func_0802D5D8
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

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
M2C_UNK func_0803215C(void *);                       /* extern */

void SavedPlayerActorActions_HandleState6ExitInput(void *arg0, void *arg1) {
    u16 var_r5;

    var_r5 = 0;
    if (arg1 != NULL) {
        var_r5 = M2C_FIELD(arg1, u16 *, 4);
    }
    if ((M2C_FIELD(arg0, u8 *, 0xC3) != 0) || (0x3F3 & var_r5)) {
        func_0803215C(arg0);
        M2C_FIELD(arg0, i8 *, 0x3C) = 0x18;
        if (0x20 & var_r5) {
            if (M2C_FIELD(arg0, u8 *, 0x20) != 2) {
                func_08031F2C(arg0, 2);
            }
        } else if (0x10 & var_r5) {
            if (M2C_FIELD(arg0, u8 *, 0x20) != 3) {
                func_08031F2C(arg0, 3);
            }
        } else if (0x40 & var_r5) {
            if (M2C_FIELD(arg0, u8 *, 0x20) != 1) {
                func_08031F2C(arg0, 1);
            }
        } else if ((var_r5 & 0x80) && (M2C_FIELD(arg0, u8 *, 0x20) != 0)) {
            func_08031F2C(arg0, 0);
        }
    }
}
