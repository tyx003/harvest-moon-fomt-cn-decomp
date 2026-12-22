#include "prelude.h"

// CN 0x08036694 (196 bytes) -- "pick the animation number" of one NPC family.
//
//   a = 0x7BE, b = 0x7C2   (default animation numbers)
//   if (func_0809FEC8(+0x34 + 0x1CD4) == 25 && +0x04 == 29):
//       if func_08035874(self): a = 0x7D2
//       else: pack bit7 of (+0x34+0x216B) and bit0 of (+0x34+0x216C) into 2 bits:
//             == 1 -> a = 0x7D2
//             else if func_0809FDBC(...) != 0 && func_0809E510() <= 59 &&
//                     func_080349F8(base, ...) -> a = 0x7CA, b = 0x7CE
//   func_0803569C(self, a); func_080356D4(self, b);
//
// The two-bit field straddles bytes 0x216B and 0x216C.
struct __attribute__((packed)) AnimationFlags
{
    u8 bytes[0x216B];
    u32 pad : 7;
    u32 value : 2;
};

struct Unk_08036694
{
    /* +00 */ void * unk_00;
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x34);
    /* +34 */ u32 unk_34;
};

EC u32 func_0809FEC8(u32 v);
EC u32 func_0809FDBC(u32 v);
EC u32 func_0809E510();
EC bool func_08035874(Unk_08036694 * self);
EC bool func_080349F8(u32 a, void * b);
EC u8 * func_080D30C8(void * obj, void * fn);
EC void func_0803569C(Unk_08036694 * self, u32 v);
EC void func_080356D4(Unk_08036694 * self, u32 v);

EC void func_08036694(Unk_08036694 * self)
{
    u32 a = 0x7BE;
    u32 b = 0x7C2;
    u32 base = self->unk_34;
    u32 key = base + 0x1CD4;

    if (func_0809FEC8(key) == 25 && self->unk_04 == 29)
    {
        if (func_08035874(self))
        {
            a = 0x7D2;
        }
        else
        {
            if (((AnimationFlags *)base)->value == 1)
            {
                a = 0x7D2;
            }
            else if (func_0809FDBC(key) != 0 && func_0809E510() <= 59
                     && func_080349F8(
                         base, (u8 *)func_080D30C8(*(void **)self,
                                                   *(void **)(*(u32 *)self->unk_00 + 324))
                                   + 10))
            {
                a = 0x7CA;
                b = 0x7CE;
            }
        }
    }

    func_0803569C(self, a);
    func_080356D4(self, b);
}
