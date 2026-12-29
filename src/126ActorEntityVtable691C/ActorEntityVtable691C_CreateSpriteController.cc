// 0x080397C4 -- 逐字节 MATCH（见 ../NOTES.md）
// 44 B: 工厂 new(0x8C) + func_08032250(...,0,8,0,false)

#include "prelude.h"

#define ActorEntityVtable691C_CreateSpriteController func_080397C4

struct UnkSelf_080397C4;

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * owner, u32 a, u32 b, u32 c, u32 d,
                        u32 e, bool f);

EC void * ActorEntityVtable691C_CreateSpriteController(UnkSelf_080397C4 * self)
{
    return func_08032250(__builtin_new(0x8C), self, 2, 27, 0, 8, 0, false);
}