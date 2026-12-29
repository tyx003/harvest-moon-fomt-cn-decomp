// 0x0803A0C8 -- 逐字节 MATCH（见 ../NOTES.md）
// 28 B: gUnk_080F0F32[((i16)index+0x40)&0xFF]

#include "prelude.h"

#define AnimatedFieldActor_LookupQuarterShiftedPhaseOffset func_0803A0C8

extern i16 gUnk_080F0F32[];

EC i16 AnimatedFieldActor_LookupQuarterShiftedPhaseOffset(void * self, i16 index)
{
    return gUnk_080F0F32[(index + 0x40) & 0xFF];
}
