// 0x0803E080 —— 露（Luu，联动角色）的状态判定函数
//
// 反汇编：
//   0x0803E080  push {r4, r5, lr}
//   0x0803E082  sub  sp, #4
//   0x0803E084  adds r4, r0              ; r4 = self
//   0x0803E086  mov  r5, sp              ; r5 = &tmp
//   0x0803E088  adds r1, r4, #0
//   0x0803E08A  adds r1, #16             ; r1 = self + 16
//   0x0803E08C  mov  r0, sp              ; r0 = &tmp
//   0x0803E08E  bl   0x0803D1A0          ; func_0803D1A0(&tmp, self + 16)
//   0x0803E092  ldrb r1, [r5, #3]        ; t = tmp[3]
//   0x0803E094  ldr  r0, [pc, #20]       ; 0x2187 = 8583
//   0x0803E096  adds r4, r4, r0          ; self + 8583
//   0x0803E098  ldrb r0, [r4, #0]
//   0x0803E09A  lsls r0, r0, #27         ; 取 bit3-4
//   0x0803E09C  lsrs r0, r0, #30
//   0x0803E09E  cmp  r0, #2
//   0x0803E0A0  bne  0x0803E0B0
//   0x0803E0A2  cmp  r1, #0
//   0x0803E0A4  bne  0x0803E0B0
//   0x0803E0A6  movs r0, #1
//   0x0803E0A8  b    0x0803E0B2
//   0x0803E0B0  movs r0, #0
//   0x0803E0B2  add  sp, #4
//   0x0803E0B4  pop  {r4, r5}
//   0x0803E0B6  pop  {r1}
//   0x0803E0B8  bx   r1
//
// 要点：偏移是 **8583（0x2187）**，不是 135 —— 池字 0x00002187 容易被反汇编器
// 误读成 `movs r1, #135`（0x2187 恰好是合法指令）。偏移 > 255 才会走池字 + adds 形式。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);

EC u32 func_0803E080(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 t;

    func_0803D1A0(p, (char *)self + 16);
    t = p[3];

    if ((((u32)*(u8 *)((char *)self + 8583) << 27) >> 30) == 2 && t == 0)
        return 1;

    return 0;
}
