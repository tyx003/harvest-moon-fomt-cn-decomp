#include "prelude.h"

// CN 0x08035E18（180 字节）
//
// 与 0x08035998 完全同构（同一族怪物的另一个 NPC 类）：
//   a = 0x813, b = 0x817（= a + 4）为默认值；
//   状态判据是 12 而不是 3，bit5..6 取 +0x216C；
//   a = 0x827；否则 a = 0x82F, b = 0x833（= a + 4）。
//
// 最后同样把两个动画号交给 0x0803569C（+0x44）和 0x080356D4（+0x46）。

struct Unk_08035E18_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_08035E18_Obj
{
    /* +00 */ Unk_08035E18_Vt * vt;
};

struct Unk_08035E18
{
    /* +00 */ Unk_08035E18_Obj * unk_00;
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x34);
    /* +34 */ u8 * unk_34;
};

EC u32 func_0809FEC8(void * p);
EC bool func_08035874(void * self);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809E510(void);
EC bool func_080349F8(void * p, void * q);
EC u32 func_080D30C8(void * obj, void * fn);
EC void func_0803569C(void * self, u32 value);
EC void func_080356D4(void * self, u32 value);

EC void func_08035E18(Unk_08035E18 * self)
{
    u32 a = 0x813;
    u32 b = 0x813 + 4;
    u8 * p = self->unk_34;

    if (func_0809FEC8(p + 0x1CD4) == 12 && self->unk_04 == 0x1D)
    {
        if (func_08035874(self) || (((u32)p[0x216C] << 25) >> 30) == 1)
        {
            a = 0x827;
        }
        else if (func_0809FDBC(p + 0x1CD4) && func_0809E510() <= 59
                 && func_080349F8(p, (u8 *)func_080D30C8(self->unk_00,
                                                         self->unk_00->vt->unk_144) + 10))
        {
            a = 0x82F;
            b = 0x82F + 4;
        }
    }

    func_0803569C(self, a);
    func_080356D4(self, b);
}