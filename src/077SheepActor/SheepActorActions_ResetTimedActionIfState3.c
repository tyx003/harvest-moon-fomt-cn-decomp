#define SheepActorActions_ResetTimedActionIfState3 func_08023F40
#include "prelude.h"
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

M2C_UNK func_08023D44(void *, i32, u8);              /* extern */
i32 func_08023DB4(void *);                           /* extern */
M2C_UNK func_0809B378(void *, i32 *);                /* extern */

void SheepActorActions_ResetTimedActionIfState3(void *arg0) {
    i32 sp0;
    void *temp_r2;

    temp_r2 = M2C_FIELD(arg0, void **, 0x34);
    if (M2C_FIELD(temp_r2, i32 *, 0x28) == 3) {
        sp0 = ((sp0 & 0xFFFF0000) | 0xB4) & 0xFF00FFFF;
        func_0809B378(temp_r2, &sp0);
        func_08023D44(arg0, func_08023DB4(arg0), M2C_FIELD(arg0, u8 *, 0x20));
    }
}
