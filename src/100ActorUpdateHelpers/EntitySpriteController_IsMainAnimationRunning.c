#include "prelude.h"
#define EntitySpriteController_IsMainAnimationRunning func_080327F8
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

u32 EntitySpriteController_IsMainAnimationRunning(i32 arg0) {
    i16 temp_r1_2;
    u32 var_r2;
    void *temp_r1;

    temp_r1 = (void *)(arg0 + 0x30);
    var_r2 = 0;
    if (M2C_FIELD(temp_r1, u16 *, 0xE) != 0) {
        temp_r1_2 = M2C_FIELD(temp_r1, i16 *, 0x10);
        var_r2 = (u32) ((0 - temp_r1_2) | temp_r1_2) >> 0x1F;
    }
    return var_r2;
}
