/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *DmaTransfer_BuildCopyDescriptor(void *arg0, i32 arg1, i32 arg2, i32 arg3) {
    i32 temp_r1;
    i32 var_r3;
    if ((arg1 != 0) && (arg2 != 0) && (arg3 != 0)) {
        temp_r1 = arg1 | arg2 | arg3;
        if ((temp_r1 & 1) == 0) {
            if ((temp_r1 & 3) == 0)
                var_r3 = ((u32)(arg3 << 14) >> 16) | 0x84000000;
            else
                var_r3 = ((u32)(arg3 << 15) >> 16) | 0x80000000;
        } else {
            var_r3 = 0;
        }
    } else {
        var_r3 = 0;
    }
    *(i32 *)arg0 = 0;
    *((i32 *)arg0 + 1) = arg1;
    *((i32 *)arg0 + 2) = arg2;
    *((i32 *)arg0 + 3) = var_r3;
    return arg0;
}
