#define MovingActorBase_SetMovementBounds func_08036FD8
#define MovingActorBase_ClearMovementBounds func_08036FE4
#include "prelude.h"
#include "unknown_types.hh"

// CN 0x08036FD8（40 字节）——一个切片里两个函数：
//   0x08036FD8  10 字节  把一个 8 字节对拷进 self->+0x34/+0x38
//   （2 字节 .align 填充 00 00）
//   0x08036FE4  28 字节  把清零的 Box 写进 self->+0x34
// 两段都只是「8 字节整体赋值」，所以是 ldr/ldr/str/str 而不是 4 个 strh。

struct Pair_08036FD8
{
    /* +00 */ u32 unk_00;
    /* +04 */ u32 unk_04;
};

EC void MovingActorBase_SetMovementBounds(void * self, Pair_08036FD8 const * src)
{
    *(Pair_08036FD8 *)((u8 *)self + 52) = *src;
}

EC void MovingActorBase_ClearMovementBounds(void * self)
{
    // Box(0, 0) 会先在本函数栈上建一个 8 字节临时量（4 个 strh 0），
    // 再整体拷到目标位置；写成 Box(0,0,0,0) 结果一样。
    *(Box *)((u8 *)self + 52) = Box(0, 0);
}
