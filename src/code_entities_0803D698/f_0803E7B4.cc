// 0x0803E7B4 —— 凯伊（Kai）的状态判定函数，92 字节
//
// 反汇编：
//   0x0803E7B4  push {r4, r5, lr}
//   0x0803E7B6  sub  sp, #4
//   0x0803E7B8  adds r5, r0                 ; r5 = self
//   0x0803E7BA  ldr  r1, [pc, #48]          ; pool = 8650
//   0x0803E7BC  adds r0, r5, r1
//   0x0803E7BE  ldrb r0, [r0, #0]
//   0x0803E7C0  lsls r0, r0, #28            ; 单 bit 过滤：bit3
//   0x0803E7C2  cmp  r0, #0
//   0x0803E7C4  blt  0x0803E806            ; -> 函数末尾的 return 0
//   0x0803E7C6  mov  r4, sp                 ; p = tmp
//   0x0803E7C8  adds r1, r5, #0
//   0x0803E7CA  adds r1, #16
//   0x0803E7CC  mov  r0, sp
//   0x0803E7CE  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E7D2  ldrb r0, [r4, #1]           ; b = p[1]
//   0x0803E7D4  ldrb r1, [r4, #2]           ; c = p[2]
//   0x0803E7D6  ldrb r4, [r4, #3]           ; t = p[3]
//   0x0803E7D8  cmp  r0, #1                 ; b == 1 ?
//   0x0803E7DA  bne  0x0803E806            ; 否则也跳到函数末尾的 return 0
//   0x0803E7DC  movs r0, #1
//   0x0803E7DE  bl   0x0803D2B8            ; func_0803D2B8(1, c)
//   0x0803E7E2  lsls r0, r0, #24
//   0x0803E7E4  cmp  r0, #0
//   0x0803E7E6  beq  0x0803E7F0
//   0x0803E7E8  movs r0, #4                 ; return 4
//   0x0803E7EA  b    0x0803E808
//   0x0803E7F0  cmp  r4, #0                 ; t == 0 ?
//   0x0803E7F2  bne  0x0803E802
//   0x0803E7F4  ldr  r0, [r5, #8]
//   0x0803E7F6  cmp  r0, #0
//   0x0803E7F8  bne  0x0803E7FE
//   0x0803E7FA  movs r0, #2                 ; return 2
//   0x0803E7FC  b    0x0803E808
//   0x0803E7FE  movs r0, #3                 ; return 3
//   0x0803E800  b    0x0803E808
//   0x0803E802  movs r0, #1                 ; return 1
//   0x0803E804  b    0x0803E808
//   0x0803E806  movs r0, #0                 ; return 0（两处共用，放在函数末尾）
//
// 要点：
//   * 两个 return 0 被交叉跳转合并成函数末尾的一个块，所以源码必须先写成
//     「if (b == 1) { ... }」再把 return 0 放在最后；如果写成
//     「if (b != 1) return 0;」块会被摆到中间，整段错位（本函数踩过这个坑）。
//   * 第一次调用 func_0803D2B8 时 r0 直接装常量 1（b==1 已成立，编译器常量传播）。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803E7B4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;

    // 单 bit 过滤：self[8650] 的 bit3
    if ((((u32)*(u8 *)((char *)self + 8650) << 28) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (b == 1)
    {
        if (func_0803D2B8(1, c))
            return 4;

        if (t == 0)
        {
            if (*(u32 *)((char *)self + 8) == 0)
                return 2;

            return 3;
        }

        return 1;
    }

    return 0;
}
