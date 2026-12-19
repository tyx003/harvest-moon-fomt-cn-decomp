#include "prelude.h"

// CN 0x08039B3C（112 字节）：30 位位域包 + 4 次转调。
//   if (self->unk_34->unk_0C == 1) return;
//   opts.unk_00 = rand(120) + 240;   // 低 16 位
//   opts.unk_16 = 60;                // 位 16..22
//   opts.unk_17 = 0;                 // 位 23
//   opts.unk_18 = 0;                 // 位 24..31
//   SetOpts(self->unk_34, &opts); SetVal(self->unk_34, 15);
//   func_08032384(self, 2, 0); func_080200C4(self, 170);

struct UnkOpts_08039B3C
{
    /* +0 */ u32 unk_00 : 16;
    /* +2 */ u32 unk_16 : 7;
    /* +2 */ u32 unk_17 : 1;
    /* +3 */ u32 unk_18 : 8;
};

struct UnkSub_08039B3C
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ u32 unk_0C;
};

struct UnkSelf_08039B3C
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ UnkSub_08039B3C * unk_34;
};

EC u32 func_080AB1C0(u32 n);
EC void func_0809BB00(void * self, void * opts);
EC void func_0809BAA0(void * self, u32 value);
EC void func_08032118(void * self, u32 a, u8 b);
EC void func_0801FE58(void * self, u32 value);

EC void func_08039B3C(UnkSelf_08039B3C * self)
{
    if (self->unk_34->unk_0C == 1)
        return;

    UnkOpts_08039B3C opts;

    opts.unk_00 = func_080AB1C0(120) + 240;
    opts.unk_16 = 60;
    opts.unk_17 = 0;
    opts.unk_18 = 0;

    func_0809BB00(self->unk_34, &opts);
    func_0809BAA0(self->unk_34, 15);
    func_08032118(self, 2, 0);
    func_0801FE58(self, 170);
}
