#include "prelude.h"

// 0x08036CFC (160 bytes, two functions)
//   0x08036CFC .. 0x08036D96  the idle-delay tick (154 bytes)
//   0x08036D98 .. 0x08036D9C  `return self->unk_34` accessor (4 bytes)
//
// The countdown at +0x48 is decremented while non-zero, otherwise it is
// re-rolled: a weighted pick over 4 thresholds chooses the animation, and the
// delay itself becomes rand(120) + 120.

struct Unk_08036CFC_Tab
{
    /* +0 */ u8 unk_00;
    /* +1 */ u8 unk_01;
    /* +2 */ u16 unk_02;
};

struct Unk_08036CFC_Tab4
{
    /* +0 */ struct Unk_08036CFC_Tab unk_00[4];
};

extern u8 gUnk_080F0D74[];
asm(".set gUnk_080F0D74, 0x080F0D74");

struct Unk_08036CFC
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
    STRUCT_PAD(0x14, 0x34);
    /* +34 */ u8 * unk_34;
    STRUCT_PAD(0x38, 0x48);
    /* +48 */ u16 unk_48;
};

EC u32 func_0809FDBC(void * p);
EC u32 func_0809E510(void);
EC bool func_08035874(void * self);
EC u32 func_080D099C(void);
EC u32 func_080D0688(u32 a, u32 b);
EC void func_0803569C(void * self, u32 v);
EC void func_08034C48(void * self, void * a1);

EC void func_08036CFC(Unk_08036CFC * self, void * a1)
{
    if (self->unk_10 != 0
        && func_0809FDBC(self->unk_34 + 0x1CD4) != 0
        && func_0809E510() <= 59
        && func_08035874(self))
    {
        u32 v;
        u32 n = self->unk_48;

        if (n != 0)
        {
            v = n - 1;
        }
        else
        {
            struct Unk_08036CFC_Tab4 tab;
            u32 i;

            tab = *(struct Unk_08036CFC_Tab4 *)gUnk_080F0D74;

            v = func_080D0688(func_080D099C(), 100);
            for (i = 0; i < 4; i++)
            {
                if (v < tab.unk_00[i].unk_00)
                {
                    func_0803569C(self, tab.unk_00[i].unk_02);
                    break;
                }
                v -= tab.unk_00[i].unk_00;
            }
            v = func_080D0688(func_080D099C(), 120) + 120;
        }
        self->unk_48 = v;
    }

    func_08034C48(self, a1);
}

EC u32 func_08036D98(Unk_08036CFC * self)
{
    return *(u32 *)((char *)self + 0x34);
}
