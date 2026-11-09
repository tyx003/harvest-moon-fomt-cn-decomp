#include "prelude.h"

// 0x08038C4C（40 字节）—— 指针槽位赋 nullptr 的内联释放版。
//
// 与 0x08038B84 尾部同一段内联模板（operator=(T*)）：
//   if (value != old) { if (old) { Release(old, 2); free(old); } } slot = value;
// 这里 value 是局部量（编译期常量 0 也会被 GCC 当变量走两遍比较）。

struct UnkObj_08038C4C;

struct UnkSelf_08038C4C
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ UnkObj_08038C4C * unk_0C;
};

EC void func_080A41EC(void * p, u32 flags); // 0x080A41EC  Release-ish
EC void func_08000608(void * p);            // 0x08000608  operator delete

EC void func_08038C4C(UnkSelf_08038C4C * self)
{
    UnkObj_08038C4C ** slot = &self->unk_0C;
    UnkObj_08038C4C * value = nullptr;
    UnkObj_08038C4C * old = self->unk_0C;

    if (value != old)
    {
        if (old != nullptr)
        {
            func_080A41EC(old, 2);
            func_08000608(old);
        }
    }

    *slot = value;
}
