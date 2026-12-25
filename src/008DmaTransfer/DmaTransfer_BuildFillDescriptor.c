/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildFillDescriptor func_08008F68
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

void *DmaTransfer_BuildFillDescriptor(void *arg0, i32 arg1, i32 arg2, i32 arg3) {
    i32 temp_r1;
    i32 var_r1;
    i32 var_r3;

    if (arg2 != 0) {
        if ((arg3 != 0) && (temp_r1 = arg2 | arg3, ((1 & temp_r1) == 0))) {
            if (!(temp_r1 & 3)) {
                var_r3 = ((u32) (arg3 << 0xE) >> 0x10) | 0x84000000;
            } else {
                var_r3 = ((u32) (arg3 << 0xF) >> 0x10) | 0x80000000;
            }
        } else {
            var_r3 = 0;
        }
        var_r1 = 0x01000000 | var_r3;
    } else {
        var_r1 = 0;
    }
    M2C_FIELD(arg0, i32 *, 0) = 1;
    M2C_FIELD(arg0, i32 *, 4) = arg1;
    M2C_FIELD(arg0, i32 *, 8) = arg2;
    M2C_FIELD(arg0, i32 *, 0xC) = var_r1;
    return arg0;
}
