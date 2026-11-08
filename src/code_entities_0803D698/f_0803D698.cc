// 0x0803D698 —— 里克（Rick，actor 2）的状态判定函数（88 字节）
//
// 反汇编（ROM 原文）：
//   0x0803D698  push {r4, r5, lr}
//   0x0803D69A  sub  sp, #4
//   0x0803D69C  adds r5, r0, #0            ; r5 = self
//   0x0803D69E  ldr  r1, [pc, #16]          ; r1 = pool[0x0803D6B0] = 0x000021CA = 8650
//   0x0803D6A0  adds r0, r5, r1             ; r0 = self + 8650
//   0x0803D6A2  ldrb r1, [r0, #0]
//   0x0803D6A4  movs r0, #12
//   0x0803D6A6  ands r0, r1                 ; x & 12（bit2-3）
//   0x0803D6A8  cmp  r0, #0
//   0x0803D6AA  beq  0x0803D6B4             ; 两位都清空才继续
//   0x0803D6AC  movs r0, #0
//   0x0803D6AE  b    0x0803D6E8
//   0x0803D6B0  .word 0x000021CA            ; 8650
//   0x0803D6B4  mov  r4, sp                 ; r4 = tmp
//   0x0803D6B6  adds r1, r5, #0
//   0x0803D6B8  adds r1, #16                ; r1 = self + 16
//   0x0803D6BA  mov  r0, sp                 ; r0 = tmp
//   0x0803D6BC  bl   func_0803D1A0
//   0x0803D6C0  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803D6C2  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803D6C4  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803D6C6  bl   func_0803D2B8
//   0x0803D6CA  lsls r0, r0, #24
//   0x0803D6CC  cmp  r0, #0
//   0x0803D6CE  beq  0x0803D6D4
//   0x0803D6D0  movs r0, #4
//   0x0803D6D2  b    0x0803D6E8
//   0x0803D6D4  ldr  r0, [r5, #8]           ; *(u32 *)(self + 8)（Npc 的 friendship）
//   0x0803D6D6  cmp  r0, #0
//   0x0803D6D8  bne  0x0803D6E6
//   0x0803D6DA  cmp  r4, #2
//   0x0803D6DC  bne  0x0803D6E2
//   0x0803D6DE  movs r0, #3
//   0x0803D6E0  b    0x0803D6E8
//   0x0803D6E2  movs r0, #1
//   0x0803D6E4  b    0x0803D6E8
//   0x0803D6E6  movs r0, #2
//   0x0803D6E8  add  sp, #4
//   0x0803D6EA  pop  {r4, r5}
//   0x0803D6EC  pop  {r1}
//   0x0803D6EE  bx   r1
//
// 关键点：
//   - self 在整段里都要用（后面的 self + 8），所以固定在 r5。
//   - `c = p[3]` 必须提前读入独立变量，才会在第二个 bl 前用 `ldrb r4,[r4,#3]`
//     （复用 p 的 r4）；直接写 `if (p[3] == 2)` 会变成调用之后再 ldrb。
//   - 尾部必须是嵌套写法：
//         if (*(u32 *)(self + 8) == 0) { if (c == 2) return 3; return 1; }
//         return 2;
//     这样返回 2 的块才会被排到函数末尾（bne 越过整段）。
//     写成 `if (... != 0) return 2;` 提前 return 会得到相反的基本块顺序。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803D698(void * self)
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
        return 4;

    if (*(u32 *)((char *)self + 8) == 0)
    {
        if (c == 2)
            return 3;
        return 1;
    }

    return 2;
}
