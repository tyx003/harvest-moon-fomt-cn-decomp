// 0x0803DE70 —— 达特（Dart）的状态判定函数，102 字节
//
// 反汇编：
//   0x0803DE70  push {r4, r5, r6, lr}
//   0x0803DE72  sub  sp, #4
//   0x0803DE74  adds r5, r0                 ; r5 = self
//   0x0803DE76  ldr  r1, [pc, #16]          ; pool = 8650
//   0x0803DE78  adds r0, r5, r1
//   0x0803DE7A  ldrb r0, [r0, #0]
//   0x0803DE7C  lsls r0, r0, #25            ; 单 bit 过滤：bit6
//   0x0803DE7E  cmp  r0, #0
//   0x0803DE80  bge  0x0803DE8C
//   0x0803DE82  movs r0, #0                 ; return 0
//   0x0803DE84  b    0x0803DECE
//   0x0803DE8C  mov  r4, sp                 ; p = tmp
//   0x0803DE8E  adds r1, r5, #0
//   0x0803DE90  adds r1, #16
//   0x0803DE92  mov  r0, sp
//   0x0803DE94  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803DE98  ldrb r6, [r4, #1]           ; b = p[1]
//   0x0803DE9A  ldrb r4, [r4, #2]           ; c = p[2]
//   0x0803DE9C  adds r0, r6, #0
//   0x0803DE9E  adds r1, r4, #0
//   0x0803DEA0  bl   0x0803D2B8            ; func_0803D2B8(b, c)
//   0x0803DEA4  lsls r0, r0, #24
//   0x0803DEA6  cmp  r0, #0
//   0x0803DEA8  beq  0x0803DEAE
//   0x0803DEAA  movs r0, #2                 ; return 2
//   0x0803DEAC  b    0x0803DECE
//   0x0803DEAE  ldr  r1, [pc, #24]          ; pool = 7380 (0x1CD4)
//   0x0803DEB0  adds r0, r5, r1
//   0x0803DEB2  bl   0x0809FEC8            ; x = func_0809FEC8(self + 7380)
//   0x0803DEB6  cmp  r6, #2                 ; b == 2 ?
//   0x0803DEB8  bne  0x0803DECC
//   0x0803DEBA  cmp  r4, #5                 ; c == 5 ?
//   0x0803DEBC  bne  0x0803DECC
//   0x0803DEBE  cmp  r0, #25                ; x != 25 ?
//   0x0803DEC0  beq  0x0803DECC
//   0x0803DEC2  movs r0, #3                 ; return 3
//   0x0803DEC4  b    0x0803DECE
//   0x0803DECC  movs r0, #1                 ; return 1
//
// 要点：p[3] 不使用，所以没有 ldrb [r4,#3]；x 与 25 直接比较（无 lsls），
// 说明 func_0809FEC8 返回的是 int/u32 而不是 1 字节。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);
EC u32 func_0809FEC8(void * p);

EC u32 func_0803DE70(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c;
    u32 x;

    // 单 bit 过滤：self[8650] 的 bit6
    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];

    if (func_0803D2B8(b, c))
        return 2;

    x = func_0809FEC8((char *)self + 7380);

    if (b == 2 && c == 5 && x != 25)
        return 3;

    return 1;
}
