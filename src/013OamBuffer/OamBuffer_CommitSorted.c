/* HMcn semantic names: generated ABI aliases */
#define OamBuffer_CommitSorted func_080097AC
#include "prelude.h"
#include "gbaio.h"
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

void OamBuffer_CommitSorted(u8 *arg0) {
    u16 temp_r2;
    u32 var_r5;
    void *temp_r6;
    void *var_r1;
    void *var_r3;
    void *var_r4;

    var_r3 = arg0 + 4;
    var_r4 = (void *)MEM_OAM;
    temp_r6 = arg0 + ((*arg0 * 8) + 4);
    var_r5 = 0;
    do {
        var_r1 = arg0 + 4;
        if (var_r1 != temp_r6) {
            do {
                temp_r2 = M2C_FIELD(var_r1, u16 *, 4);
                if ((temp_r2 & 0xC00) == var_r5) {
                    M2C_FIELD(var_r4, i32 *, 0) = (i32) M2C_FIELD(var_r1, i32 *, 0);
                    M2C_FIELD(var_r4, u16 *, 4) = temp_r2;
                    M2C_FIELD(var_r4, u16 *, 6) = (u16) M2C_FIELD(var_r3, u16 *, 6);
                    var_r3 += 8;
                    var_r4 += 8;
                }
                var_r1 += 8;
            } while (var_r1 != temp_r6);
        }
        var_r5 += 0x400;
    } while (var_r5 <= 0xFFFU);
    if (var_r4 != (void *)(MEM_OAM + 0x400)) {
        do {
            M2C_FIELD(var_r4, i32 *, 0) = 0x200;
            M2C_FIELD(var_r4, u16 *, 6) = (u16) M2C_FIELD(var_r3, u16 *, 6);
            var_r3 += 8;
            var_r4 += 8;
        } while (var_r4 != (void *)(MEM_OAM + 0x400));
    }
}
