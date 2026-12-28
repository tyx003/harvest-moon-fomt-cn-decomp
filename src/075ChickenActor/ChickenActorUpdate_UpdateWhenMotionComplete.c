#define ChickenActorUpdate_UpdateBehavior func_08022278
#define ChickenActorUpdate_UpdateWhenMotionComplete func_08022250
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

M2C_UNK ChickenActorUpdate_UpdateBehavior(i32, i32);                     /* extern */
i32 func_08032104();                                 /* extern */
M2C_UNK func_080321C0(i32, i32);                     /* extern */

void ChickenActorUpdate_UpdateWhenMotionComplete(i32 arg0, i32 arg1) {
    if ((func_08032104() << 0x18) != 0) {
        ChickenActorUpdate_UpdateBehavior(arg0, arg1);
    }
    func_080321C0(arg0, arg1);
}
