// 0x08039AF0 -- 逐字节 MATCH（见 ../NOTES.md）
// 60 B: switch 0..4（跳转表，链接后才逐字节一致）

#include "prelude.h"

#define ActorEntityVtable691C_GetSpeedForBehaviorCode func_08039AF0

struct UnkSelf_08039AF0;

EC u32 ActorEntityVtable691C_GetSpeedForBehaviorCode(UnkSelf_08039AF0 * self, u32 arg)
{
    switch (arg)
    {
    case 1:
        return 0x8000;

    case 2:
        return 0x10000;

    case 0:
    case 3:
    case 4:
        return 0;
    }

    return 0;
}