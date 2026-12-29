// 0x0803A0B4 -- 逐字节 MATCH（见 ../NOTES.md）
// 20 B: gUnk_080F0F32[(i16)index]

#include "prelude.h"

#define AnimatedFieldActor_LookupPhaseOffset func_0803A0B4

extern i16 gUnk_080F0F32[];

EC i16 AnimatedFieldActor_LookupPhaseOffset(void * self, i16 index)
{
    return gUnk_080F0F32[index];
}
