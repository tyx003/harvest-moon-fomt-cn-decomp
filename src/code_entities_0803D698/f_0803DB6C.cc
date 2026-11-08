// 0x0803DB6C —— 多特（Dot，actor 20）的状态判定函数（88 字节）
//
// 反汇编（ROM 原文）：
//   0x0803DB6C  push {r4, r5, lr}
//   0x0803DB6E  sub  sp, #4
//   0x0803DB70  adds r5, r0, #0            ; r5 = self
//   0x0803DB72  ldr  r1, [pc, #16]          ; r1 = pool[0x0803DB84] = 0x000021CA = 8650
//   0x0803DB74  adds r0, r5, r1             ; r0 = self + 8650
//   0x0803DB76  ldrb r0, [r0, #0]
//   0x0803DB78  lsls r0, r0, #26            ; bit5 -> bit31
//   0x0803DB7A  cmp  r0, #0
//   0x0803DB7C  bge  0x0803DB88             ; bit5 == 0 才继续
//   0x0803DB7E  movs r0, #0
//   0x0803DB80  b    0x0803DBBC
//   0x0803DB82  movs r0, r0                 ; 对齐填充
//   0x0803DB84  .word 0x000021CA            ; 8650
//   0x0803DB88  mov  r4, sp                 ; r4 = tmp
//   0x0803DB8A  adds r1, r5, #0
//   0x0803DB8C  adds r1, #16                ; r1 = self + 16
//   0x0803DB8E  mov  r0, sp                 ; r0 = tmp
//   0x0803DB90  bl   func_0803D1A0
//   0x0803DB94  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803DB96  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803DB98  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803DB9A  bl   func_0803D2B8
//   0x0803DB9E  lsls r0, r0, #24
//   0x0803DBA0  cmp  r0, #0
//   0x0803DBA2  beq  0x0803DBA8
//   0x0803DBA4  movs r0, #4
//   0x0803DBA6  b    0x0803DBBC
//   0x0803DBA8  cmp  r4, #3
//   0x0803DBAA  bne  0x0803DBBA
//   0x0803DBAC  ldr  r0, [r5, #8]           ; *(u32 *)(self + 8)
//   0x0803DBAE  cmp  r0, #0
//   0x0803DBB0  bne  0x0803DBB6
//   0x0803DBB2  movs r0, #2
//   0x0803DBB4  b    0x0803DBBC
//   0x0803DBB6  movs r0, #3
//   0x0803DBB8  b    0x0803DBBC
//   0x0803DBBA  movs r0, #1
//   0x0803DBBC  add  sp, #4
//   0x0803DBBE  pop  {r4, r5}
//   0x0803DBC0  pop  {r1}
//   0x0803DBC2  bx   r1
//
// 状态 4 / {2,3} / 1 三段：c == 3 时再看 self + 8 是否为 0。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803DB6C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 3)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;
        return 3;
    }

    return 1;
}
