// 0x0803E8B8 —— 塞巴拉（Sebala）的状态判定函数，124 字节
//
// 反汇编：
//   0x0803E8B8  push {r4, r5, r6, lr}
//   0x0803E8BA  sub  sp, #4
//   0x0803E8BC  adds r5, r0                 ; r5 = self
//   0x0803E8BE  ldr  r1, [pc, #16]          ; pool = 8650
//   0x0803E8C0  adds r0, r5, r1
//   0x0803E8C2  ldrb r0, [r0, #0]
//   0x0803E8C4  lsls r0, r0, #27            ; 单 bit 过滤：bit4
//   0x0803E8C6  cmp  r0, #0
//   0x0803E8C8  bge  0x0803E8D4
//   0x0803E8CA  movs r0, #0                 ; return 0
//   0x0803E8CC  b    0x0803E92C
//   0x0803E8D4  mov  r4, sp                 ; p = tmp
//   0x0803E8D6  adds r1, r5, #0
//   0x0803E8D8  adds r1, #16
//   0x0803E8DA  mov  r0, sp
//   0x0803E8DC  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803E8E0  ldrb r0, [r4, #1]           ; b = p[1]
//   0x0803E8E2  ldrb r1, [r4, #2]           ; c = p[2]
//   0x0803E8E4  ldrb r6, [r4, #3]           ; t = p[3]
//   0x0803E8E6  bl   0x0803D2B8            ; func_0803D2B8(b, c)
//   0x0803E8EA  lsls r0, r0, #24
//   0x0803E8EC  cmp  r0, #0
//   0x0803E8EE  beq  0x0803E8F4
//   0x0803E8F0  movs r0, #4                 ; return 4
//   0x0803E8F2  b    0x0803E92C
//   0x0803E8F4  ldr  r0, [pc, #28]          ; pool = 7596 (0x1DAC)
//   0x0803E8F6  adds r4, r5, r0             ; r4 = self + 7596
//   0x0803E8F8  adds r0, r4, #0
//   0x0803E8FA  bl   0x0809E710            ; func_0809E710(self + 7596)
//   0x0803E8FE  cmp  r0, #0
//   0x0803E900  beq  0x0803E918
//   0x0803E902  adds r0, r4, #0
//   0x0803E904  bl   0x0809E718            ; func_0809E718(self + 7596)
//   0x0803E908  lsls r0, r0, #24            ; 1 字节返回值
//   0x0803E90A  cmp  r0, #0
//   0x0803E90C  bne  0x0803E918
//   0x0803E90E  movs r0, #5                 ; return 5
//   0x0803E910  b    0x0803E92C
//   0x0803E918  cmp  r6, #4                 ; t == 4 ?
//   0x0803E91A  bne  0x0803E92A            ; -> return 1（函数末尾）
//   0x0803E91C  ldr  r0, [r5, #8]
//   0x0803E91E  cmp  r0, #0
//   0x0803E920  bne  0x0803E926
//   0x0803E922  movs r0, #2                 ; return 2
//   0x0803E924  b    0x0803E92C
//   0x0803E926  movs r0, #3                 ; return 3
//   0x0803E928  b    0x0803E92C
//   0x0803E92A  movs r0, #1                 ; return 1
//
// 要点：
//   * func_0809E710 返回 int/u32（直接 cmp r0,#0）；func_0809E718 返回 1 字节
//     （调用后 lsls #24）。
//   * ROM 里 return 1 在函数末尾，所以源码要写成
//     「if (t == 4) { ... } return 1;」，不要写成「if (t != 4) return 1;」。
//   * 条件里的 self[8650] bit4 和之前 0x0803DA5C 里用到的 self[8565] bit4 是
//     两个不同偏移，别混。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);
EC u32 func_0809E710(void * p);
EC u8 func_0809E718(void * p);

EC u32 func_0803E8B8(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;
    char *q;

    // 单 bit 过滤：self[8650] 的 bit4
    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (func_0803D2B8(b, c))
        return 4;

    q = (char *)self + 7596;

    if (func_0809E710(q) != 0 && func_0809E718(q) == 0)
        return 5;

    if (t == 4)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;

        return 3;
    }

    return 1;
}
