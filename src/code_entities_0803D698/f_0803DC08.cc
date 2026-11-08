// 0x0803DC08 —— 杰夫（Jeff，actor 17）的状态判定函数（84 字节）
//
// 反汇编（ROM 原文）：
//   0x0803DC08  push {r4, lr}
//   0x0803DC0A  sub  sp, #4
//   0x0803DC0C  adds r1, r0, #0            ; r1 = self
//   0x0803DC0E  ldr  r2, [pc, #16]          ; r2 = pool[0x0803DC20] = 0x000021CA = 8650
//   0x0803DC10  adds r0, r1, r2             ; r0 = self + 8650
//   0x0803DC12  ldrb r0, [r0, #0]
//   0x0803DC14  lsls r0, r0, #29            ; bit2 -> bit31
//   0x0803DC16  cmp  r0, #0
//   0x0803DC18  bge  0x0803DC24             ; bit2 == 0 才继续
//   0x0803DC1A  movs r0, #0
//   0x0803DC1C  b    0x0803DC54
//   0x0803DC1E  movs r0, r0                 ; 对齐填充
//   0x0803DC20  .word 0x000021CA            ; 8650
//   0x0803DC24  mov  r4, sp                 ; r4 = tmp
//   0x0803DC26  adds r1, #16                ; r1 = self + 16
//   0x0803DC28  mov  r0, sp                 ; r0 = tmp
//   0x0803DC2A  bl   func_0803D1A0
//   0x0803DC2E  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803DC30  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803DC32  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803DC34  bl   func_0803D2B8
//   0x0803DC38  lsls r0, r0, #24
//   0x0803DC3A  cmp  r0, #0
//   0x0803DC3C  beq  0x0803DC42
//   0x0803DC3E  movs r0, #4
//   0x0803DC40  b    0x0803DC54
//   0x0803DC42  cmp  r4, #2
//   0x0803DC44  bne  0x0803DC4A
//   0x0803DC46  movs r0, #2
//   0x0803DC48  b    0x0803DC54
//   0x0803DC4A  cmp  r4, #0
//   0x0803DC4C  beq  0x0803DC52
//   0x0803DC4E  movs r0, #1
//   0x0803DC50  b    0x0803DC54
//   0x0803DC52  movs r0, #3
//   0x0803DC54  add  sp, #4
//   0x0803DC56  pop  {r4}
//   0x0803DC58  pop  {r1}
//   0x0803DC5A  bx   r1
//
// 尾部三段：c == 2 → 2；c == 0 → 3；否则 1。
// 第二段要写成正的 `if (c == 0) return 3;`（beq 跳到末尾的 return 3），
// 写成 `if (c != 0) return 1;` 会得到方向相反的 bne。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803DC08(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 29) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 2)
        return 2;

    if (c == 0)
        return 3;

    return 1;
}
