// 0x0803E658 —— 玛娜（Manna）的状态判定函数，118 字节
//
// 反汇编：
//   0x0803E658  push {r4, r5, lr}
//   0x0803E65A  sub  sp, #4
//   0x0803E65C  adds r5, r0                 ; r5 = self
//   0x0803E65E  mov  r4, sp                 ; p = tmp
//   0x0803E660  adds r1, r5, #0
//   0x0803E662  adds r1, #16
//   0x0803E664  mov  r0, sp
//   0x0803E666  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E66A  ldrb r0, [r4, #1]           ; b = p[1]
//   0x0803E66C  ldrb r1, [r4, #2]           ; c = p[2]
//   0x0803E66E  ldrb r2, [r4, #3]           ; t = p[3]
//   0x0803E670  adds r4, r2, #0             ; r4 = t
//   0x0803E672  bl   0x0803D2B8            ; func_0803D2B8(b, c)
//   0x0803E676  lsls r0, r0, #24
//   0x0803E678  cmp  r0, #0
//   0x0803E67A  beq  0x0803E680
//   0x0803E67C  movs r0, #5                 ; return 5
//   0x0803E67E  b    0x0803E6C6
//   0x0803E680  ldr  r1, [pc, #12]          ; pool = 8650
//   0x0803E682  adds r0, r5, r1
//   0x0803E684  ldrb r0, [r0, #0]
//   0x0803E686  lsls r0, r0, #25            ; 单 bit：bit6
//   0x0803E688  cmp  r0, #0
//   0x0803E68A  bge  0x0803E694
//   0x0803E68C  movs r0, #0                 ; return 0
//   0x0803E68E  b    0x0803E6C6
//   0x0803E694  ldr  r0, [r5, #8]           ; self->[8]
//   0x0803E696  cmp  r0, #0
//   0x0803E698  bne  0x0803E6C4            ; -> 末尾的 return 2
//   0x0803E69A  cmp  r4, #6                 ; t == 6 ?
//   0x0803E69C  bne  0x0803E6C0            ; -> return 1
//   0x0803E69E  ldr  r1, [pc, #24]          ; pool = 8564 (0x2174)
//   0x0803E6A0  adds r0, r5, r1
//   0x0803E6A2  ldr  r0, [r0, #0]
//   0x0803E6A4  movs r1, #194               ; 0xC2 << 11 = 0x00061000
//   0x0803E6A6  lsls r1, r1, #11
//   0x0803E6A8  ands r0, r1
//   0x0803E6AA  movs r1, #130               ; 0x82 << 11 = 0x00041000
//   0x0803E6AC  lsls r1, r1, #11
//   0x0803E6AE  cmp  r0, r1
//   0x0803E6B0  bne  0x0803E6BC
//   0x0803E6B2  movs r0, #4                 ; return 4
//   0x0803E6B4  b    0x0803E6C6
//   0x0803E6BC  movs r0, #3                 ; return 3
//   0x0803E6BE  b    0x0803E6C6
//   0x0803E6C0  movs r0, #1                 ; return 1
//   0x0803E6C2  b    0x0803E6C6
//   0x0803E6C4  movs r0, #2                 ; return 2（在函数末尾）
//
// 要点：
//   * ROM 里 return 2 在函数最末尾，而 return 1 在它前面，说明源码是嵌套结构：
//     if ([self+8] == 0) { if (t == 6) { ... } return 1; } return 2;
//     写成「if ([self+8] != 0) return 2;」块会被摆到中间，整段错位。
//   * (v & 0x61000) == 0x41000 用掩码比较。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803E658(void * self)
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

    if (*(u32 *)((char *)self + 8) == 0)
    {
        if (t == 6)
        {
            if ((*(u32 *)((char *)self + 8564) & 0x61000) == 0x41000)
                return 4;

            return 3;
        }

        return 1;
    }

    return 2;
}
