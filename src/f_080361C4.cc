#include "prelude.h"

typedef u32 (*VFn)(void *);

EC u32 func_0809FEC8(u8 * p);
EC u32 func_0809FDBC(u8 * p);
EC u32 func_0809E510(void);
EC u8 func_080349F8(void * p, u32 v);
EC u8 func_08035874(void * self);
EC void func_0803569C(void * self, u32 anim);
EC void func_080356D4(void * self, u32 anim);

// 0x080361C4 (180 字节)
// ANpcEntity 子类的动画选择：对地图片段做一次类型/坐标判断后选动画。
// 结构：p = *(self+52)；p+0x1CD4 的类型 == 19 且 self+4（u16）== 29 时才继续。
//   条件 A：func_08035874(self) 或 p+0x216C 的第 3..4 位 == 1 → 动画 0x6A1；
//   否则：func_0809FDBC 非 0 且 func_0809E510() <= 59 → 走一次虚调用
//   （vtable+0x144 槽，返回 u32，+10 后交给 func_080349F8）→ 动画 0x6AD / 0x6B1。
// 末尾总是 func_0803569C(self, anim); func_080356D4(self, anim2)。
// 注意位域比较必须写成 (((u32)x << 27) >> 30) == 1，写成 (x>>k)&3 会变成 lsrs/ands。


EC void func_080361C4(void * self)
{
    u32 anim = 0x691;
    u32 anim2 = 0x695;
    u8 * p = *(u8 **)((char *)self + 52);

    if (func_0809FEC8(p + 0x1CD4) == 19 && *(u16 *)((char *)self + 4) == 29)
    {
        if (func_08035874(self) || (((u32)*(u8 *)(p + 0x216C) << 27) >> 30) == 1)
        {
            anim = 0x6A1;
        }
        else if (func_0809FDBC(p + 0x1CD4) != 0 && func_0809E510() <= 59)
        {
            void * o = *(void **)self;
            u32 v = ((VFn *)*(void ***)o)[0x51](o);

            if (func_080349F8(p, v + 10))
            {
                anim = 0x6AD;
                anim2 = 0x6B1;
            }
        }
    }

    func_0803569C(self, anim);
    func_080356D4(self, anim2);
}