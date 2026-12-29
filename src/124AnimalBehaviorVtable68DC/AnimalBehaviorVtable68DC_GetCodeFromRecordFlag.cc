#define AnimalBehaviorVtable68DC_GetCodeFromRecordFlag func_08039488
// 0x08039488 -- 逐字节 MATCH（见 ../NOTES.md）
// 20 B: getter ->unk_34->[0x12] ? 3 : 0

#include "prelude.h"

struct UnkSub_08039488
{
    STRUCT_PAD(0x00, 0x12);
    /* +12 */ u8 unk_12;
};

struct UnkArg_08039488
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ UnkSub_08039488 * unk_34;
};

EC u32 AnimalBehaviorVtable68DC_GetCodeFromRecordFlag(void * self, UnkArg_08039488 * arg)
{
    return arg->unk_34->unk_12 ? 3 : 0;
}