#include "prelude.h"
#define RecordBackedActor_Construct func_080326C8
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

M2C_UNK func_08031E70(void *, M2C_UNK, void *, i32, i32); /* extern */

void *RecordBackedActor_Construct(void *arg0, M2C_UNK arg1, void *arg2) {
    func_08031E70(arg0, arg1, arg2, 2, (i32) M2C_FIELD(arg2, u16 *, 8));
    M2C_FIELD(arg0, i32 *, 0x14) = 0x080E5C68;
    M2C_FIELD(arg0, void **, 0x30) = arg2;
    return arg0;
}
