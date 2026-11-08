// 0x0803E55C —— 优（Yu）的状态判定函数，136 字节
//
// 反汇编：
//   0x0803E55C  push {r4, r5, lr}
//   0x0803E55E  sub  sp, #4
//   0x0803E560  adds r5, r0                 ; r5 = self
//   0x0803E562  ldr  r1, [pc, #52]          ; pool = 8650
//   0x0803E564  adds r0, r5, r1
//   0x0803E566  ldrb r0, [r0, #0]
//   0x0803E568  lsls r0, r0, #26            ; 单 bit 过滤：bit5
//   0x0803E56A  cmp  r0, #0
//   0x0803E56C  blt  0x0803E5BC            ; -> return 0
//   0x0803E56E  mov  r4, sp                 ; p = tmp
//   0x0803E570  adds r1, r5, #0
//   0x0803E572  adds r1, #16
//   0x0803E574  mov  r0, sp
//   0x0803E576  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E57A  ldrb r2, [r4, #1]           ; b = p[1]
//   0x0803E57C  ldrb r1, [r4, #2]           ; c = p[2]
//   0x0803E57E  ldrb r4, [r4, #3]           ; t = p[3]
//   0x0803E580  cmp  r2, #2                 ; b == 2 ?
//   0x0803E582  bne  0x0803E5A0
//   0x0803E584  cmp  r1, #30                ; c == 30 ?
//   0x0803E586  bne  0x0803E5A0
//   0x0803E588  ldr  r3, [pc, #16]          ; pool = 8610 (0x21A2)
//   0x0803E58A  adds r0, r5, r3
//   0x0803E58C  ldrb r0, [r0, #0]
//   0x0803E58E  lsrs r0, r0, #6             ; self[8610] >> 6
//   0x0803E590  cmp  r0, #2
//   0x0803E592  beq  0x0803E5A0
//   0x0803E594  movs r0, #5                 ; return 5
//   0x0803E596  b    0x0803E5DC
//   0x0803E5A0  adds r0, r2, #0
//   0x0803E5A2  bl   0x0803D2B8            ; func_0803D2B8(b, c)
//   0x0803E5A6  lsls r0, r0, #24
//   0x0803E5A8  cmp  r0, #0
//   0x0803E5AA  beq  0x0803E5B0
//   0x0803E5AC  movs r0, #4                 ; return 4
//   0x0803E5AE  b    0x0803E5DC
//   0x0803E5B0  ldr  r1, [pc, #12]          ; pool = 8538 (0x215A)
//   0x0803E5B2  adds r0, r5, r1
//   0x0803E5B4  ldrb r0, [r0, #0]
//   0x0803E5B6  lsls r0, r0, #28            ; 单 bit：bit3
//   0x0803E5B8  cmp  r0, #0
//   0x0803E5BA  bge  0x0803E5C4
//   0x0803E5BC  movs r0, #0                 ; return 0（与开头过滤共用）
//   0x0803E5BE  b    0x0803E5DC
//   0x0803E5C4  cmp  r4, #1                 ; t == 1 ?
//   0x0803E5C6  beq  0x0803E5CC
//   0x0803E5C8  cmp  r4, #3                 ; t == 3 ?
//   0x0803E5CA  bne  0x0803E5D0
//   0x0803E5CC  movs r0, #3                 ; return 3
//   0x0803E5CE  b    0x0803E5DC
//   0x0803E5D0  ldr  r0, [r5, #8]
//   0x0803E5D2  cmp  r0, #0
//   0x0803E5D4  beq  0x0803E5DA
//   0x0803E5D6  movs r0, #2                 ; return 2
//   0x0803E5D8  b    0x0803E5DC
//   0x0803E5DA  movs r0, #1                 ; return 1
//
// 要点：
//   * 两处 return 0 共用同一个块（0x0803E5BC），所以第二处过滤写成
//     「if (bit) return 0;」即可，编译器会自动合并。
//   * 尾块 ROM 是 beq→return 1，所以源码写 if ([self+8] == 0) return 1; return 2;
//   * self[8610] 只需要 lsrs #6，没有 lsls —— 因为 u8 只有 8 位，高 2 位就是全部。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803E55C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;

    // 单 bit 过滤：self[8650] 的 bit5
    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (b == 2 && c == 30 && (*(u8 *)((char *)self + 8610) >> 6) != 2)
        return 5;

    if (func_0803D2B8(b, c))
        return 4;

    // 单 bit 过滤：self[8538] 的 bit3
    if ((((u32)*(u8 *)((char *)self + 8538) << 28) >> 31) != 0)
        return 0;

    if (t == 1 || t == 3)
        return 3;

    if (*(u32 *)((char *)self + 8) == 0)
        return 1;

    return 2;
}
