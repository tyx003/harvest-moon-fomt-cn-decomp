#include "prelude.h"

// 0x080364FC (68 字节)
// 读 self+52 那个对象 +0x2181 的字节低 2 位，== 1 时把动画从 0x27B 换成 0x293、
// 并把 self+33 的标志从 2 改成 1；两个动画 ID 先各自物化一次（0x27B / 0x27F），
// 第二个在实参位置才从池里取（agbcc 的重物化）。

EC void func_0803569C(void * self, u32 anim);
EC void func_080356D4(void * self, u32 anim);

EC void func_080364FC(void * self)
{
    u32 anim = 0x27B;
    u32 anim2 = 0x27F;
    u8 unk = 2;
    u8 * p = *(u8 **)((char *)self + 52);

    if ((((u32)*(u8 *)(p + 0x2181) << 30) >> 30) == 1)
    {
        anim += 24;
        unk = 1;
    }

    func_0803569C(self, anim);
    func_080356D4(self, anim2);

    *(u8 *)((char *)self + 33) = unk;
}