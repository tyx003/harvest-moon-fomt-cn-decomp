#include "prelude.h"

#define AnimalBehaviorVtable68EC_ReturnCode2 func_08039C1C
#define ActorEntityVtable691C_GetActiveBehavior func_08039C20

// CN 0x08039BAC（128 字节）：同 0x08039B3C，位 23 = 1、值为 4；
// 尾部还有两个小函数 func_08039C1C（return 2）与 func_08039C20。

struct UnkOpts_08039BAC
{
    /* +0 */ u32 unk_00 : 16;
    /* +2 */ u32 unk_16 : 7;
    /* +2 */ u32 unk_17 : 1;
    /* +3 */ u32 unk_18 : 8;
};

struct UnkSub_08039BAC
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ u32 unk_0C;
};

struct UnkSelf_08039BAC
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ UnkSub_08039BAC * unk_34;
    /* +38 */ u32 unk_38;
};

EC u32 func_080AB1C0(u32 n);
EC void func_0809BB00(void * self, void * opts);
EC void func_0809BAA0(void * self, u32 value);
EC void func_08032118(void * self, u32 a, u8 b);
EC void func_0801FE58(void * self, u32 value);

EC void func_08039BAC(UnkSelf_08039BAC * self)
{
    if (self->unk_34->unk_0C == 1)
        return;

    UnkOpts_08039BAC opts;

    opts.unk_00 = func_080AB1C0(120) + 240;
    opts.unk_16 = 60;
    opts.unk_17 = 1;
    opts.unk_18 = 0;

    func_0809BB00(self->unk_34, &opts);
    func_0809BAA0(self->unk_34, 4);
    func_08032118(self, 2, 0);
    func_0801FE58(self, 170);
}

// 0x08039C1C (4 bytes)
EC u32 AnimalBehaviorVtable68EC_ReturnCode2(void * self)
{
    return 2;
}

// 0x08039C20 (12 bytes)
EC u32 ActorEntityVtable691C_GetActiveBehavior(UnkSelf_08039BAC * self)
{
    return *(u32 *)((char *)self + 56 + self->unk_34->unk_0C * 4);
}
