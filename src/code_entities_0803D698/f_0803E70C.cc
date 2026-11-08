// 0x0803E70C —— 哈里斯（Harris，actor 14）的状态判定函数（66 字节）
//
// 反汇编（ROM 原文）：
//   0x0803E70C  push {r4, lr}
//   0x0803E70E  sub  sp, #4
//   0x0803E710  adds r1, r0, #0            ; r1 = self
//   0x0803E712  ldr  r2, [pc, #16]          ; r2 = pool[0x0803E724] = 0x000021CA = 8650
//   0x0803E714  adds r0, r1, r2             ; r0 = self + 8650
//   0x0803E716  ldrb r0, [r0, #0]
//   0x0803E718  lsls r0, r0, #26            ; bit5 -> bit31
//   0x0803E71A  cmp  r0, #0
//   0x0803E71C  bge  0x0803E728             ; bit5 == 0 才继续
//   0x0803E71E  movs r0, #0
//   0x0803E720  b    0x0803E746
//   0x0803E722  movs r0, r0                 ; 对齐填充
//   0x0803E724  .word 0x000021CA            ; 8650
//   0x0803E728  mov  r4, sp                 ; r4 = tmp
//   0x0803E72A  adds r1, #16                ; r1 = self + 16
//   0x0803E72C  mov  r0, sp                 ; r0 = tmp
//   0x0803E72E  bl   func_0803D1A0
//   0x0803E732  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803E734  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803E736  bl   func_0803D2B8
//   0x0803E73A  lsls r0, r0, #24
//   0x0803E73C  cmp  r0, #0
//   0x0803E73E  bne  0x0803E744
//   0x0803E740  movs r0, #1
//   0x0803E742  b    0x0803E746
//   0x0803E744  movs r0, #2
//   0x0803E746  add  sp, #4
//   0x0803E748  pop  {r4}
//   0x0803E74A  pop  {r1}
//   0x0803E74C  bx   r1
//
// 与 0x0803DBC4（艾莲）逐字节同构，只有地址不同：
// bit5 前置过滤 + func_0803D2B8(tmp[1], tmp[2]) → 2 / 1。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803E70C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    return 1;
}
