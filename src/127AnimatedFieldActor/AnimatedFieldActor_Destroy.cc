#include "prelude.h"

#define AnimatedFieldActor_Destroy func_08039CE4

// CN 0x08039CE4（64 字节）：析构（vtable 0x080E6AFC）。
//   self->[0x4C] = 0x080E6AFC;
//   if (p = self->[0x48]) p->vptr_at_0x24->vfunc[2](p, 3);
//   BaseDtor(self + 8, 2);
//   if (arg & 1) operator delete(self);

struct UnkSelf_08039CE4
{
    STRUCT_PAD(0x00, 0x48);
    /* +48 */ void * unk_48;
    /* +4C */ void * vtable;
};

EC void func_080A41EC(void * self, u32 flags);

EC void AnimatedFieldActor_Destroy(UnkSelf_08039CE4 * self, u32 arg)
{
    self->vtable = (void *)0x080E6AFC;

    void * p = self->unk_48;

    if (p != nullptr)
    {
        void ** vt = *(void ***)((char *)p + 0x24);
        ((void (*)(void *, u32))vt[2])(p, 3);
    }

    func_080A41EC((char *)self + 8, 2);

    if (arg & 1)
        operator delete(self);
}
