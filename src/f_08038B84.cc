#include "prelude.h"

// 0x08038B84（160 字节）—— 工厂：new(0x54) 建对象，初始化后存进 +0x0C 的槽。
//
//   obj = new(0x54)
//   b = *(void**)self->unk_00
//   sub = b->vtbl[28](b)                       <- bl _call_via_r1
//   func_080A4178(obj, b, 6, 27)
//   obj->vtbl(+0x24) = 0x080E546C
//   tmp       = sub->vtbl[3](sub, 0)           <- bl _call_via_r3（sret）
//   obj->+0x28 = sub->vtbl[4](sub, tmp->u16)   <- 同上
//   +0x48 = 1，+0x4C = 0x1200000，+0x50 = 0，+0x51 = 0
//   最后是内联 operator=(T*)（同 0x08038C4C）：value=obj
//
// 虚调用都写成函数指针调用（agbcc 才会生成 bl _call_via_r1/_call_via_r3）；
// 返回结构体的那两次是 sret：r0=目标地址、r1=this、r2=实参、r3=函数指针。

struct UnkRes_08038B84
{
    /* +00 */ u16 unk_00;
};

// 8 字节的返回值（只读第 1 个字段，但 sret 临时量按 8 字节开栈）
struct UnkAddr_08038B84
{
    static void *operator new(unsigned long, void *p) { return p; }
    /* +00 */ UnkRes_08038B84 * unk_00;
    /* +04 */ u32 unk_04;
};

struct UnkObj_08038B84
{
    STRUCT_PAD(0x00, 0x24);
    /* +24 */ void * vtable;
    /* +28 */ UnkAddr_08038B84 unk_28;
    STRUCT_PAD(0x30, 0x48);
    /* +48 */ u8 unk_48;
    STRUCT_PAD(0x49, 0x4C);
    /* +4C */ u32 unk_4C;
    /* +50 */ u8 unk_50;
    /* +51 */ u8 unk_51;
};

struct UnkSelf_08038B84
{
    /* +00 */ void * unk_00;
    STRUCT_PAD(0x04, 0x0C);
    /* +0C */ UnkObj_08038B84 * unk_0C;
};

typedef void *(*Meth1_08038B84)(void *);
typedef UnkAddr_08038B84 (*Meth2_08038B84)(void *, u32);
typedef UnkAddr_08038B84 (*Meth3_08038B84)(void *, u16);

EC void * __builtin_new(u32 size);                        // 0x080005D4
EC void func_080A4178(void * obj, void * owner, u32 a, u32 b); // 0x080A4178
EC void func_080A41EC(void * p, u32 flags);               // 0x080A41EC
EC void func_08000608(void * p);                          // 0x08000608 operator delete

EC void func_08038B84(UnkSelf_08038B84 * self)
{
    UnkObj_08038B84 * obj = (UnkObj_08038B84 *)__builtin_new(0x54);

    void * b = *(void **)self->unk_00;
    void * sub = ((Meth1_08038B84 *)*(void ***)b)[28](b);

    func_080A4178(obj, b, 6, 27);

    obj->vtable = (void *)0x080E546C;

    UnkAddr_08038B84 * dst = &obj->unk_28;
    void ** vt = *(void ***)sub;

    UnkAddr_08038B84 tmp = ((Meth2_08038B84)vt[3])(sub, 0);

    // The virtual call constructs its return value directly in the destination.
    new (dst) UnkAddr_08038B84(((Meth3_08038B84)vt[4])(sub, tmp.unk_00->unk_00));

    obj->unk_48 = 1;
    obj->unk_4C = 0x1200000;
    obj->unk_50 = 0;
    obj->unk_51 = 0;

    UnkObj_08038B84 ** slot = &self->unk_0C;
    UnkObj_08038B84 * value = obj;
    UnkObj_08038B84 * old = self->unk_0C;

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
