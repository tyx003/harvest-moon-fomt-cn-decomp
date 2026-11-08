// 0x0803DBC4 —— 艾莲（Elli，actor 15）的状态判定函数（66 字节）
//
// 反汇编（ROM 原文）：
//   0x0803DBC4  push {r4, lr}
//   0x0803DBC6  sub  sp, #4
//   0x0803DBC8  adds r1, r0, #0            ; r1 = self
//   0x0803DBCA  ldr  r2, [pc, #16]          ; r2 = pool[0x0803DBDC] = 0x000021CA = 8650
//   0x0803DBCC  adds r0, r1, r2             ; r0 = self + 8650
//   0x0803DBCE  ldrb r0, [r0, #0]           ; x = *(u8 *)(self + 8650)
//   0x0803DBD0  lsls r0, r0, #26            ; bit5 -> bit31
//   0x0803DBD2  cmp  r0, #0
//   0x0803DBD4  bge  0x0803DBE0             ; bit5 == 0 才继续
//   0x0803DBD6  movs r0, #0
//   0x0803DBD8  b    0x0803DBFE
//   0x0803DBDA  movs r0, r0                 ; 对齐填充
//   0x0803DBDC  .word 0x000021CA            ; 8650
//   0x0803DBE0  mov  r4, sp                 ; r4 = tmp
//   0x0803DBE2  adds r1, #16                ; r1 = self + 16
//   0x0803DBE4  mov  r0, sp                 ; r0 = tmp
//   0x0803DBE6  bl   func_0803D1A0
//   0x0803DBEA  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803DBEC  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803DBEE  bl   func_0803D2B8
//   0x0803DBF2  lsls r0, r0, #24
//   0x0803DBF4  cmp  r0, #0
//   0x0803DBF6  bne  0x0803DBFC
//   0x0803DBF8  movs r0, #1
//   0x0803DBFA  b    0x0803DBFE
//   0x0803DBFC  movs r0, #2
//   0x0803DBFE  add  sp, #4
//   0x0803DC00  pop  {r4}
//   0x0803DC02  pop  {r1}
//   0x0803DC04  bx   r1
//
// 前置过滤：`(x >> 5) & 1`（bit5）非 0 直接返回 0。
// 写成 `((u32)x << 26) >> 31` 而不是 `x & 0x20`：后者会生成
// `movs r0, #32; ands r0, r1`，前者才会生成目标里的 `lsls #26`。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803DBC4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    return 1;
}
