// 0x0803E294 —— 安娜（Anna）的状态判定函数，98 字节
//
// 反汇编：
//   0x0803E294  push {r4, r5, lr}
//   0x0803E296  sub  sp, #4
//   0x0803E298  adds r5, r0                 ; r5 = self
//   0x0803E29A  ldr  r1, [pc, #16]          ; pool = 8650
//   0x0803E29C  adds r0, r5, r1
//   0x0803E29E  ldrb r0, [r0, #0]
//   0x0803E2A0  lsls r0, r0, #27            ; 单 bit 过滤：bit4
//   0x0803E2A2  cmp  r0, #0
//   0x0803E2A4  bge  0x0803E2B0
//   0x0803E2A6  movs r0, #0                 ; return 0
//   0x0803E2A8  b    0x0803E2EE
//   0x0803E2B0  mov  r4, sp                 ; p = tmp（注意在过滤之后）
//   0x0803E2B2  adds r1, r5, #0
//   0x0803E2B4  adds r1, #16
//   0x0803E2B6  mov  r0, sp
//   0x0803E2B8  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E2BC  ldrb r0, [r4, #1]           ; a = p[1]
//   0x0803E2BE  ldrb r1, [r4, #2]           ; b = p[2]
//   0x0803E2C0  ldrb r4, [r4, #3]           ; t = p[3]
//   0x0803E2C2  bl   0x0803D2B8            ; func_0803D2B8(a, b)
//   0x0803E2C6  lsls r0, r0, #24            ; 返回 1 字节 -> 截断成 bool
//   0x0803E2C8  cmp  r0, #0
//   0x0803E2CA  beq  0x0803E2D0
//   0x0803E2CC  movs r0, #5                 ; return 5
//   0x0803E2CE  b    0x0803E2EE
//   0x0803E2D0  cmp  r4, #1                 ; t == 1 ?
//   0x0803E2D2  bne  0x0803E2E2
//   0x0803E2D4  ldr  r0, [r5, #8]           ; self->[8]
//   0x0803E2D6  cmp  r0, #0
//   0x0803E2D8  bne  0x0803E2DE
//   0x0803E2DA  movs r0, #3                 ; return 3
//   0x0803E2DC  b    0x0803E2EE
//   0x0803E2DE  movs r0, #4                 ; return 4
//   0x0803E2E0  b    0x0803E2EE
//   0x0803E2E2  ldr  r0, [r5, #8]
//   0x0803E2E4  cmp  r0, #0
//   0x0803E2E6  beq  0x0803E2EC
//   0x0803E2E8  movs r0, #2                 ; return 2
//   0x0803E2EA  b    0x0803E2EE
//   0x0803E2EC  movs r0, #1                 ; return 1
//
// 要点：
//   * 前置过滤是「单 bit」，必须写成 ((v << 27) >> 31) != 0；写成 v & 0x10 会
//     变成 movs/ands，整段错位。
//   * p = tmp 必须放在前置过滤之后，否则 mov r4, sp 会被提前到序言。
//   * 尾块要看 ROM 的分支极性：最后一段 ROM 是 beq→return 1，所以源码要写成
//     if ([self+8] == 0) return 1; return 2;
//     （写成 if (!= 0) return 2; return 1; 虽然语义相同，但块顺序会反过来。）
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803E294(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, t;

    // 单 bit 过滤：self[8650] 的 bit4
    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    t = p[3];

    if (func_0803D2B8(a, b))
        return 5;

    if (t == 1)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 3;

        return 4;
    }

    if (*(u32 *)((char *)self + 8) == 0)
        return 1;

    return 2;
}
