#include "prelude.h"

// 0x08038E64..0x08038EC8（100 字节）—— 一个切片里 5 个函数，按地址顺序。
//
// E64  10 B  u32 +0x10 != 0（bool 返回才会是 negs/orrs/lsrs 的位技巧）
// E70  34 B  构造/重置：func_0805E5A4(self+0x30)，再写 +0x44/+0x46/+0x47
// E94   6 B  getter：u8 +0x26
// E9C  18 B  setter：四个 halfword = (x-7, y-4, x+7, y+5)
// EB0  22 B  问一次 func_0800FFB0(+0x18) 是否 == 30
//
// 函数之间的 2 字节对齐填充在 ROM 里是 0x0000（agbcc 的 .align 2, 0 正好也是）。

struct Unk08038E70
{
    STRUCT_PAD(0x00, 0x30);
    /* +30 */ u8 unk_30;
    STRUCT_PAD(0x31, 0x44);
    /* +44 */ u8 unk_44;
    STRUCT_PAD(0x45, 0x46);
    /* +46 */ u8 unk_46;
    /* +47 */ u8 unk_47;
};

struct Unk08038E9C
{
    /* +0 */ u16 unk_00;
    /* +2 */ u16 unk_02;
    /* +4 */ u16 unk_04;
    /* +6 */ u16 unk_06;
};

EC void func_0805E5A4(void * p);
EC u32 func_0800FFB0(u32 value);

EC bool func_08038E64(void * self)
{
    return *(u32 *)((char *)self + 16) != 0;
}

EC void func_08038E70(Unk08038E70 * self)
{
    func_0805E5A4(&self->unk_30);

    self->unk_44 = 1;
    self->unk_46 = 0;
    self->unk_47 = 1;
}

EC u8 func_08038E94(void * self)
{
    return *(u8 *)((char *)self + 38);
}

EC void func_08038E9C(Unk08038E9C * self, i32 x, i32 y)
{
    self->unk_00 = x - 7;
    self->unk_02 = y - 4;
    self->unk_04 = x + 7;
    self->unk_06 = y + 5;
}

EC u32 func_08038EB0(void * self)
{
    return func_0800FFB0(*(u32 *)((char *)self + 24)) == 30;
}

// 切片末尾的 4 字节对齐填充在 ROM 里是 0x0000；agbcc 收尾补的是 0x46C0(nop)，
// 所以这里显式补两个 0 字节。
asm(".byte 0x00, 0x00");
