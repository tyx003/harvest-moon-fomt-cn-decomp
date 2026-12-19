#include "prelude.h"

EC void func_08034A80(void * self, void * game_object, void * npc, u32 arg_3,
                      void const * arg_4, u32 anim_id, u32 arg_6, u32 arg_7);

// 0x08036B58: constructor of an ANpcEntity subclass (vtable stored at +0x14).
EC void * func_08036B58(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, (void const *)0x080F636C, 0x8D8, 0x8D8 + 4, 0x3FE);

    *(void **)((char *)self + 0x14) = (void *)0x080E5D98;

    return self;
}

// ---- 同一 .o 内的第二个函数（0x08036B94，44 字节）----
EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * owner, u32 a, u32 b, u32 c, u32 d, u32 e,
                        bool f);

// 0x08036B94: allocate (0x8C bytes) and construct through func_08032250.
EC void * func_08036B94(void * self)
{
    return func_08032250(__builtin_new(0x8C), self, 4, 0x1B, 1, 0, 0, false);
}
