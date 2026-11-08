// 0x0803E5E4 —— 笛克（Dick）的状态判定函数，114 字节
//
// 反汇编：
//   0x0803E5E4  push {r4, r5, r6, lr}
//   0x0803E5E6  sub  sp, #4
//   0x0803E5E8  adds r5, r0                 ; r5 = self
//   0x0803E5EA  mov  r4, sp                 ; p = tmp（本函数没有前置过滤）
//   0x0803E5EC  adds r1, r5, #0
//   0x0803E5EE  adds r1, #16
//   0x0803E5F0  mov  r0, sp
//   0x0803E5F2  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E5F6  ldrb r0, [r4, #1]           ; b = p[1]
//   0x0803E5F8  ldrb r1, [r4, #2]           ; c = p[2]
//   0x0803E5FA  ldrb r4, [r4, #3]           ; t = p[3]
//   0x0803E5FC  adds r6, r4, #0             ; r6 = t（r4 还要留着比较）
//   0x0803E5FE  bl   0x0803D2B8            ; func_0803D2B8(b, c)
//   0x0803E602  lsls r0, r0, #24
//   0x0803E604  cmp  r0, #0
//   0x0803E606  beq  0x0803E60C
//   0x0803E608  movs r0, #5                 ; return 5
//   0x0803E60A  b    0x0803E64E
//   0x0803E60C  ldr  r1, [pc, #12]          ; pool = 8650
//   0x0803E60E  adds r0, r5, r1
//   0x0803E610  ldrb r0, [r0, #0]
//   0x0803E612  lsls r0, r0, #25            ; 单 bit：bit6
//   0x0803E614  cmp  r0, #0
//   0x0803E616  bge  0x0803E620
//   0x0803E618  movs r0, #0                 ; return 0
//   0x0803E61A  b    0x0803E64E
//   0x0803E620  ldr  r1, [pc, #24]          ; pool = 8564 (0x2174)
//   0x0803E622  adds r0, r5, r1
//   0x0803E624  ldr  r0, [r0, #0]           ; u32 @ self+8564
//   0x0803E626  movs r1, #194               ; 0xC2
//   0x0803E628  lsls r1, r1, #11            ; 0xC2 << 11 = 0x00061000
//   0x0803E62A  ands r0, r1
//   0x0803E62C  movs r1, #130               ; 0x82
//   0x0803E62E  lsls r1, r1, #11            ; 0x82 << 11 = 0x00041000
//   0x0803E630  cmp  r0, r1
//   0x0803E632  bne  0x0803E644
//   0x0803E634  cmp  r4, #6                 ; t == 6 ?
//   0x0803E636  bne  0x0803E640
//   0x0803E638  movs r0, #4                 ; return 4
//   0x0803E63A  b    0x0803E64E
//   0x0803E640  movs r0, #3                 ; return 3
//   0x0803E642  b    0x0803E64E
//   0x0803E644  cmp  r6, #6                 ; t == 6 ?
//   0x0803E646  beq  0x0803E64C
//   0x0803E648  movs r0, #1                 ; return 1
//   0x0803E64A  b    0x0803E64E
//   0x0803E64C  movs r0, #2                 ; return 2
//
// 要点：
//   * 与其它函数不同：这个函数先调用 func_0803D2B8，之后才做 self[8650] 过滤。
//   * t 同时留在 r4 和 r6（两次 cmp 分别用 r4 和 r6），按源码写 t 变量即可复现。
//   * (v & 0x61000) == 0x41000 必须是「掩码比较」，不能拆成移位。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803E5E4(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 b, c, t;

    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (func_0803D2B8(b, c))
        return 5;

    // 单 bit 过滤：self[8650] 的 bit6
    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    if ((*(u32 *)((char *)self + 8564) & 0x61000) == 0x41000)
    {
        if (t == 6)
            return 4;

        return 3;
    }

    if (t == 6)
        return 2;

    return 1;
}
