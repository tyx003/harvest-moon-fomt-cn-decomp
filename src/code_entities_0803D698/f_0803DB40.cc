// 0x0803DB40 —— 扎克（Zach，actor 28）的状态判定函数（44 字节）
//
// 反汇编（ROM 原文）：
//   0x0803DB40  push {r4, lr}
//   0x0803DB42  sub  sp, #4
//   0x0803DB44  adds r1, r0, #0            ; r1 = self
//   0x0803DB46  mov  r4, sp                ; r4 = tmp
//   0x0803DB48  adds r1, #16               ; r1 = self + 16
//   0x0803DB4A  mov  r0, sp                ; r0 = tmp
//   0x0803DB4C  bl   func_0803D1A0          ; func_0803D1A0(tmp, self + 16)
//   0x0803DB50  ldrb r0, [r4, #1]          ; a = tmp[1]
//   0x0803DB52  ldrb r1, [r4, #2]          ; b = tmp[2]
//   0x0803DB54  bl   func_0803D2B8          ; func_0803D2B8(a, b)
//   0x0803DB58  lsls r0, r0, #24           ; 返回值是 1 字节，先左移再测
//   0x0803DB5A  cmp  r0, #0
//   0x0803DB5C  bne  0x0803DB62
//   0x0803DB5E  movs r0, #1
//   0x0803DB60  b    0x0803DB64
//   0x0803DB62  movs r0, #2
//   0x0803DB64  add  sp, #4
//   0x0803DB66  pop  {r4}
//   0x0803DB68  pop  {r1}
//   0x0803DB6A  bx   r1
//
// 本函数没有前置过滤，是全组里最短的一个：只把 tmp[1] / tmp[2] 交给
// func_0803D2B8 判定，命中返回 2，否则返回 1。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803DB40(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    return 1;
}
