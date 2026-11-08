// 0x0803EAC4 —— 穆奇（Mugi，actor 4）的状态判定函数（66 字节）
//
// 反汇编（ROM 原文）：
//   0x0803EAC4  push {r4, r5, lr}
//   0x0803EAC6  sub  sp, #4
//   0x0803EAC8  adds r5, r0, #0            ; r5 = self
//   0x0803EACA  mov  r4, sp                 ; r4 = tmp
//   0x0803EACC  adds r1, r5, #0
//   0x0803EACE  adds r1, #16                ; r1 = self + 16
//   0x0803EAD0  mov  r0, sp                 ; r0 = tmp
//   0x0803EAD2  bl   func_0803D1A0
//   0x0803EAD6  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803EAD8  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803EADA  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803EADC  bl   func_0803D2B8
//   0x0803EAE0  lsls r0, r0, #24
//   0x0803EAE2  cmp  r0, #0
//   0x0803EAE4  beq  0x0803EAEA
//   0x0803EAE6  movs r0, #4
//   0x0803EAE8  b    0x0803EAFE
//   0x0803EAEA  cmp  r4, #1
//   0x0803EAEC  bne  0x0803EAFC
//   0x0803EAEE  ldr  r0, [r5, #8]           ; *(u32 *)(self + 8)
//   0x0803EAF0  cmp  r0, #0
//   0x0803EAF2  bne  0x0803EAF8
//   0x0803EAF4  movs r0, #2
//   0x0803EAF6  b    0x0803EAFE
//   0x0803EAF8  movs r0, #3
//   0x0803EAFA  b    0x0803EAFE
//   0x0803EAFC  movs r0, #1
//   0x0803EAFE  add  sp, #4
//   0x0803EB00  pop  {r4, r5}
//   0x0803EB02  pop  {r1}
//   0x0803EB04  bx   r1
//
// 与 0x0803E0BC（巴基尔）的后半段完全一致，但没有 self + 8650 的前置过滤，
// 所以入口处就直接 `mov r4, sp`，并且因为后面还要用 self 而占用了 r5。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803EAC4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 1)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;
        return 3;
    }

    return 1;
}
