// 0x0803D8D8 —— 莉莉娅（Lillia，actor 1）的状态判定函数（78 字节）
//
// 反汇编（ROM 原文）：
//   0x0803D8D8  push {r4, lr}
//   0x0803D8DA  sub  sp, #4
//   0x0803D8DC  adds r2, r0, #0            ; r2 = self
//   0x0803D8DE  ldr  r1, [pc, #16]          ; r1 = pool[0x0803D8F0] = 0x000021CA = 8650
//   0x0803D8E0  adds r0, r2, r1             ; r0 = self + 8650
//   0x0803D8E2  ldrb r1, [r0, #0]
//   0x0803D8E4  movs r0, #12
//   0x0803D8E6  ands r0, r1                 ; x & 12（bit2-3）
//   0x0803D8E8  cmp  r0, #0
//   0x0803D8EA  beq  0x0803D8F4             ; 两位都清空才继续
//   0x0803D8EC  movs r0, #0
//   0x0803D8EE  b    0x0803D91E
//   0x0803D8F0  .word 0x000021CA            ; 8650
//   0x0803D8F4  mov  r4, sp                 ; r4 = tmp
//   0x0803D8F6  adds r1, r2, #0             ; r1 = self
//   0x0803D8F8  adds r1, #16                ; r1 = self + 16
//   0x0803D8FA  mov  r0, sp                 ; r0 = tmp
//   0x0803D8FC  bl   func_0803D1A0
//   0x0803D900  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803D902  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803D904  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803D906  bl   func_0803D2B8
//   0x0803D90A  lsls r0, r0, #24
//   0x0803D90C  cmp  r0, #0
//   0x0803D90E  beq  0x0803D914
//   0x0803D910  movs r0, #3
//   0x0803D912  b    0x0803D91E
//   0x0803D914  cmp  r4, #0
//   0x0803D916  beq  0x0803D91C
//   0x0803D918  movs r0, #1
//   0x0803D91A  b    0x0803D91E
//   0x0803D91C  movs r0, #2
//   0x0803D91E  add  sp, #4
//   0x0803D920  pop  {r4}
//   0x0803D922  pop  {r1}
//   0x0803D924  bx   r1
//
// 关键点：
//   - `a = p[1]; b = p[2]; c = p[3];` 三个独立局部变量，c 才会被分配到 r4
//     （复用已经死亡的 p），并在 `bl func_0803D2B8` 之前装载。
//     如果直接把 `p[3]` 写进后面的 if，装载会落到 bl 之后，整段错位。
//   - 尾部 `cmp r4,#0; beq .L2` = `if (c == 0) return 2; return 1;`
//     （必须把「返回末尾那块」的条件写成正判断，才会得到 beq 到末尾的布局；
//     写成 `if (c != 0) return 1;` 会生成方向相反的 bne）。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803D8D8(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((*(u8 *)((char *)self + 8650) & 12) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 3;

    if (c == 0)
        return 2;

    return 1;
}
