// WVFX_TC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/tc_old
#define RecordBackedActor_GetBounds func_08032770
#include "prelude.h"

u64 RecordBackedActor_GetBounds(i16 *out, i16 *p)
{
    i32 x = p[5], y = p[7];
    out[0] = x - 7;
    out[1] = y - 10;
    out[2] = x + 7;
    out[3] = y + 4;
}
