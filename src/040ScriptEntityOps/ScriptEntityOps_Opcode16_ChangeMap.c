/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode16_ChangeMap func_080121B0
#include "prelude.h"
/* ABI: D_080D76C0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_080D76C0();

typedef struct __attribute__((packed, aligned(2))) {
    u16 a : 10;
    i16 x:16; i16 y:16;
} Desc122F4;

void _call_via_r3(void *a, void *b, i32 c, void *d);

static inline void initDesc(Desc122F4 *loc,i32 arg1,i32 arg2,i32 arg3){
    loc->a = arg1;
    loc->x = arg2;
    loc->y = arg3;
}
void ScriptEntityOps_Opcode16_ChangeMap(void *arg0, i32 arg1, i32 arg2, i32 arg3)
{
    void *obj4;
    void *p;
    u32 cb;
    Desc122F4 loc;

    obj4 = *(void **)((u8 *)arg0 + 4);
    p = *(void **)((u8 *)obj4 + 0xA8);
    cb = *(u32 *)p + 0xB4;
    initDesc(&loc,arg1,arg2,arg3);
    _call_via_r3(p, &loc, 1, (void *)*(u32 *)cb);
    D_080D76C0(obj4);
}
