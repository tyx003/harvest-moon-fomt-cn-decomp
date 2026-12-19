// WVFX_TC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/tc_old
#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u64 func_080228CC(i16 *out, i16 *p)
{
    i32 x = p[5], y = p[7];
    out[0] = x - 7;
    out[1] = y - 4;
    out[2] = x + 7;
    out[3] = y + 5;
}
