// 0x08039AE0 -- 逐字节 MATCH（见 ../NOTES.md）
// 16 B: gUnk_080F0F0E[index] (u16 表)

#include "prelude.h"

extern u16 gUnk_080F0F0E[];

EC u16 func_08039AE0(void * self, u32 index)
{
    return gUnk_080F0F0E[index];
}
