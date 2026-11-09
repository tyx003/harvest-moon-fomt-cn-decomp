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
// Byte-exact note: the two byte offsets 0x216B / 0x216C must be reached through
// two DIFFERENT symbols.  Written as plain literals agbcc folds the second one
// into `adds r2, #1` (0x216C = 0x216B + 1); the ROM loads both offsets from the
// literal pool.  `asm(".set ...")` gives each symbol its absolute value, so the
// pool words are already correct in the unlinked object (no relocation).

extern u8 gOff216B_08036694[];
extern u8 gOff216C_08036694[];
extern u8 gOff1CD4_08036694[];
asm(".set gOff216B_08036694, 0x216B");
asm(".set gOff216C_08036694, 0x216C");
asm(".set gOff1CD4_08036694, 0x1CD4");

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
    register u32 off asm("r1") = (u32)gOff1CD4_08036694;
    u32 key = base + off;

    if (func_0809FEC8(key) == 25 && self->unk_04 == 29)
    {
        if (func_08035874(self))
        {
            a = 0x7D2;
        }
        else
        {
            u32 hi;
            u32 lo;

            {
                register u32 offb asm("r2") = (u32)gOff216B_08036694;
                register u8 * pa asm("r0") = (u8 *)(base + offb);
                hi = *pa >> 7;
            }
            {
                register u32 offc asm("r1") = (u32)gOff216C_08036694;
                register u8 * pb asm("r0") = (u8 *)(base + offc);
                u8 byte = *pb;
                lo = byte & 1;
            }

            u32 v = (lo << 1) | hi;

            if (v == 1)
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
