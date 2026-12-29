#define AnimalBehaviorQueries_IsInDirectionalOverrideRegion func_08038F54
// 0x08038F54 -- 逐字节 MATCH（见 ../NOTES.md）
// 60 B: 2 参数区间判定（i32，unsigned 会变 bhi/bls）

#include "prelude.h"

struct UnkSelf_08038F54;

EC u32 AnimalBehaviorQueries_IsInDirectionalOverrideRegion(i32 a, i32 b)
{
    if (b <= 0x38 && a > 0x143 && a <= 0x164)
        return 1;

    if (b <= 0x27F)
        return 0;

    if (a <= 0xF7)
        return 0;

    if (a > 0x118)
        return 0;

    return 1;
}