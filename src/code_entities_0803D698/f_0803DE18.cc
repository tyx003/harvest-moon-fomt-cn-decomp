// 0x0803DE18 —— 沙夏（Sasha，actor 18）的状态判定函数（88 字节）
//
// 反汇编（ROM 原文）：
//   0x0803DE18  push {r4, r5, lr}
//   0x0803DE1A  sub  sp, #4
//   0x0803DE1C  adds r5, r0, #0            ; r5 = self
//   0x0803DE1E  ldr  r1, [pc, #16]          ; r1 = pool[0x0803DE30] = 0x000021CA = 8650
//   0x0803DE20  adds r0, r5, r1             ; r0 = self + 8650
//   0x0803DE22  ldrb r0, [r0, #0]
//   0x0803DE24  lsls r0, r0, #29            ; bit2 -> bit31
//   0x0803DE26  cmp  r0, #0
//   0x0803DE28  bge  0x0803DE34             ; bit2 == 0 才继续
//   0x0803DE2A  movs r0, #0
//   0x0803DE2C  b    0x0803DE68
//   0x0803DE2E  movs r0, r0                 ; 对齐填充
//   0x0803DE30  .word 0x000021CA            ; 8650
//   0x0803DE34  mov  r4, sp                 ; r4 = tmp
//   0x0803DE36  adds r1, r5, #0
//   0x0803DE38  adds r1, #16                ; r1 = self + 16
//   0x0803DE3A  mov  r0, sp                 ; r0 = tmp
//   0x0803DE3C  bl   func_0803D1A0
//   0x0803DE40  ldrb r0, [r4, #1]           ; a = tmp[1]
//   0x0803DE42  ldrb r1, [r4, #2]           ; b = tmp[2]
//   0x0803DE44  ldrb r4, [r4, #3]           ; c = tmp[3]（复用 r4，必须在 bl 前）
//   0x0803DE46  bl   func_0803D2B8
//   0x0803DE4A  lsls r0, r0, #24
//   0x0803DE4C  cmp  r0, #0
//   0x0803DE4E  beq  0x0803DE54
//   0x0803DE50  movs r0, #4
//   0x0803DE52  b    0x0803DE68
//   0x0803DE54  ldr  r0, [r5, #8]           ; *(u32 *)(self + 8)
//   0x0803DE56  cmp  r0, #0
//   0x0803DE58  bne  0x0803DE66
//   0x0803DE5A  cmp  r4, #2
//   0x0803DE5C  bne  0x0803DE62
//   0x0803DE5E  movs r0, #3
//   0x0803DE60  b    0x0803DE68
//   0x0803DE62  movs r0, #1
//   0x0803DE64  b    0x0803DE68
//   0x0803DE66  movs r0, #2
//   0x0803DE68  add  sp, #4
//   0x0803DE6A  pop  {r4, r5}
//   0x0803DE6C  pop  {r1}
//   0x0803DE6E  bx   r1
//
// 与 0x0803D698（里克）同构，只把前置过滤从 `& 12` 换成 bit2：
// `((u32)x << 29) >> 31`。尾部同样用嵌套写法，让返回 2 的块落到函数末尾。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);

EC u32 func_0803DE18(void * self)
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

    if (*(u32 *)((char *)self + 8) == 0)
    {
        if (c == 2)
            return 3;
        return 1;
    }

    return 2;
}
