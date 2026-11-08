// 0x0803E0BC —— 巴基尔（Basil，actor 10）的状态判定函数（88 字节）
//
// 反汇编（ROM 原文）：
//   0x0803E0BC  push {r4, r5, lr}
//   0x0803E0BE  sub  sp, #4
//   0x0803E0C0  adds r5, r0, #0            ; r5 = self
//   0x0803E0C2  ldr  r1, [pc, #16]          ; r1 = pool[0x0803E0D4] = 0x000021CA = 8650
//   0x0803E0C4  adds r0, r5, r1             ; r0 = self + 8650
//   0x0803E0C6  ldrb r0, [r0, #0]
//   0x0803E0C8  lsls r0, r0, #27            ; bit4 -> bit31
//   0x0803E0CA  cmp  r0, #0
//   0x0803E0CC  bge  0x0803E0D8             ; bit4 == 0 才继续
//   0x0803E0CE  movs r0, #0
//   0x0803E0D0  b    0x0803E10C
//   0x0803E0D2  movs r0, r0                 ; 对齐填充
//   0x0803E0D4  .word 0x000021CA            ; 8650
//   0x0803E0D8  mov  r4, sp                 ; r4 = tmp
//   0x0803E0DA  adds r1, r5, #0
//   0x0803E0DC  adds r1, #16                ; r1 = self + 16
//   0x0803E0DE  mov  r0, sp                 ; r0 = tmp
//   0x0803E0E0  bl   func_0803D1A0
//   0x0803E0E4  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803E0E6  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803E0E8  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803E0EA  bl   func_0803D2B8
//   0x0803E0EE  lsls r0, r0, #24
//   0x0803E0F0  cmp  r0, #0
//   0x0803E0F2  beq  0x0803E0F8
//   0x0803E0F4  movs r0, #4
//   0x0803E0F6  b    0x0803E10C
//   0x0803E0F8  cmp  r4, #1
//   0x0803E0FA  bne  0x0803E10A
//   0x0803E0FC  ldr  r0, [r5, #8]           ; *(u32 *)(self + 8)
//   0x0803E0FE  cmp  r0, #0
//   0x0803E100  bne  0x0803E106
//   0x0803E102  movs r0, #2
//   0x0803E104  b    0x0803E10C
//   0x0803E106  movs r0, #3
//   0x0803E108  b    0x0803E10C
//   0x0803E10A  movs r0, #1
//   0x0803E10C  add  sp, #4
//   0x0803E10E  pop  {r4, r5}
//   0x0803E110  pop  {r1}
//   0x0803E112  bx   r1
//
// 与 0x0803DB6C（多特）的区别只有两处：前置过滤是 bit4 而不是 bit5，
// c 的比较值是 1 而不是 3。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803E0BC(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31))
        return 0;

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
