/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E6B38[];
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

M2C_UNK SceneContext_Destroy(void *, i32);                  /* extern */
M2C_UNK func_08050A98(i32, i32);                     /* extern */

void func_080E1198(void *arg0, i32 arg1) {
    i32 temp_r0;

    M2C_FIELD(arg0, i32 *, 0x6428) = (i32)(D_080E6B38);
    temp_r0 = M2C_FIELD(arg0, i32 *, 0x10);
    if (temp_r0 != 0) {
        func_08050A98(temp_r0, 3);
    }
    SceneContext_Destroy(arg0, arg1);
}
