// 0x0803E750 —— 卡特（Kate）的状态判定函数，100 字节
//
// 反汇编：
//   0x0803E750  push {r4, r5, lr}
//   0x0803E752  sub  sp, #4
//   0x0803E754  adds r5, r0                 ; r5 = self
//   0x0803E756  ldr  r1, [pc, #16]          ; pool = 8650
//   0x0803E758  adds r0, r5, r1
//   0x0803E75A  ldrb r1, [r0, #0]
//   0x0803E75C  movs r0, #124               ; 0x7C —— 多 bit 掩码
//   0x0803E75E  ands r0, r1
//   0x0803E760  cmp  r0, #0
//   0x0803E762  beq  0x0803E76C
//   0x0803E764  movs r0, #0                 ; return 0
//   0x0803E766  b    0x0803E7AC
//   0x0803E76C  mov  r4, sp                 ; p = tmp
//   0x0803E76E  adds r1, r5, #0
//   0x0803E770  adds r1, #16
//   0x0803E772  mov  r0, sp
//   0x0803E774  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E778  ldrb r0, [r4, #1]           ; b = p[1]
//   0x0803E77A  ldrb r1, [r4, #2]           ; c = p[2]
//   0x0803E77C  ldrb r4, [r4, #3]           ; t = p[3]
//   0x0803E77E  cmp  r0, #2                 ; b == 2 ?
//   0x0803E780  bne  0x0803E78A
//   0x0803E782  cmp  r1, #3                 ; c == 3 ?
//   0x0803E784  bne  0x0803E78A
//   0x0803E786  movs r0, #9                 ; return 9
//   0x0803E788  b    0x0803E7AC
//   0x0803E78A  bl   0x0803D2B8            ; func_0803D2B8(b, c)（参数已在 r0/r1）
//   0x0803E78E  lsls r0, r0, #24
//   0x0803E790  cmp  r0, #0
//   0x0803E792  beq  0x0803E798
//   0x0803E794  movs r0, #8                 ; return 8
//   0x0803E796  b    0x0803E7AC
//   0x0803E798  cmp  r4, #1                 ; t == 1 ?
//   0x0803E79A  beq  0x0803E7A6
//   0x0803E79C  cmp  r4, #3                 ; t == 3 ?
//   0x0803E79E  beq  0x0803E7A6
//   0x0803E7A0  ldr  r0, [r5, #8]           ; self->[8]
//   0x0803E7A2  cmp  r0, #0
//   0x0803E7A4  beq  0x0803E7AA
//   0x0803E7A6  movs r0, #1                 ; return 1
//   0x0803E7A8  b    0x0803E7AC
//   0x0803E7AA  movs r0, #2                 ; return 2
//
// 要点：
//   * 这是唯一一个多 bit 掩码的过滤：0x7C（bit2..bit6），所以是 movs/ands，
//     不能套单 bit 的 lsls 写法。
//   * 第二次调用 func_0803D2B8 时参数已经是 r0=b, r1=c，所以没有 adds 搬运。
//   * 尾块是「或」链：t==1 || t==3 || self[8]!=0 -> 1，否则 2。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803E750(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;

    // 多 bit 过滤：self[8650] 的 bit2..bit6
    if (*(u8 *)((char *)self + 8650) & 0x7C)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (b == 2 && c == 3)
        return 9;

    if (func_0803D2B8(b, c))
        return 8;

    if (t == 1 || t == 3 || *(u32 *)((char *)self + 8) != 0)
        return 1;

    return 2;
}
