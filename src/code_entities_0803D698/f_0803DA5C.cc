// 0x0803DA5C —— 克里夫（Cliff）的状态判定函数，226 字节（本批最长的一个）
//
// 反汇编：
//   0x0803DA5C  push {r4, r5, r6, r7, lr}
//   0x0803DA5E  mov  r7, r8
//   0x0803DA60  push {r7}                   ; 只为保存 r8
//   0x0803DA62  sub  sp, #4
//   0x0803DA64  adds r5, r0                 ; r5 = self
//   0x0803DA66  ldr  r1, [pc, #84]          ; pool = 8650
//   0x0803DA68  adds r0, r5, r1
//   0x0803DA6A  ldrb r0, [r0, #0]
//   0x0803DA6C  lsls r0, r0, #25            ; 单 bit 过滤：bit6
//   0x0803DA6E  cmp  r0, #0
//   0x0803DA70  blt  0x0803DAB6            ; -> return 0
//   0x0803DA72  mov  r4, sp                 ; p = tmp
//   0x0803DA74  adds r1, r5, #0
//   0x0803DA76  adds r1, #16
//   0x0803DA78  mov  r0, sp
//   0x0803DA7A  bl   0x0803D1A0            ; func_0803D1A0(p, self + 16)
//   0x0803DA7E  mov  r0, sp                 ; 注意：第 0 字节是从 tmp 直接取的
//   0x0803DA80  ldrb r6, [r0, #0]           ; a = tmp[0]
//   0x0803DA82  ldrb r7, [r4, #1]           ; b = p[1]
//   0x0803DA84  ldrb r0, [r4, #2]
//   0x0803DA86  mov  r8, r0                 ; c = p[2]（放进 r8）
//   0x0803DA88  ldrb r4, [r4, #3]           ; t = p[3]
//   0x0803DA8A  ldr  r1, [pc, #52]          ; pool = 8577 (0x2181)
//   0x0803DA8C  adds r0, r5, r1
//   0x0803DA8E  ldrb r0, [r0, #0]
//   0x0803DA90  lsls r0, r0, #26
//   0x0803DA92  lsrs r0, r0, #30            ; bit5-6
//   0x0803DA94  cmp  r0, #2
//   0x0803DA96  beq  0x0803DAB6            ; == 2 -> return 0
//   0x0803DA98  subs r1, #12                ; 8577 - 12 = 8565
//   0x0803DA9A  adds r0, r5, r1
//   0x0803DA9C  ldrb r0, [r0, #0]
//   0x0803DA9E  lsls r0, r0, #27            ; self[8565] bit4
//   0x0803DAA0  cmp  r0, #0
//   0x0803DAA2  blt  0x0803DAC4            ; bit 置位则跳过下面这段
//   0x0803DAA4  cmp  r6, #1                 ; a > 1 ?
//   0x0803DAA6  bhi  0x0803DAB6            ; -> return 0
//   0x0803DAA8  cmp  r6, #1                 ; a == 1 ?
//   0x0803DAAA  bne  0x0803DAC4
//   0x0803DAAC  cmp  r7, #3                 ; b == 3 ?
//   0x0803DAAE  bne  0x0803DAC4
//   0x0803DAB0  mov  r0, r8
//   0x0803DAB2  cmp  r0, #28               ; c > 28 ?
//   0x0803DAB4  bls  0x0803DAC4
//   0x0803DAB6  movs r0, #0                 ; return 0
//   0x0803DAB8  b    0x0803DB32
//   0x0803DABA  movs r0, r0                 ; 对齐填充
//   0x0803DABC  .word 8650
//   0x0803DAC0  .word 8577
//   0x0803DAC4  ldr  r1, [pc, #16]          ; pool = 8577 (第二份副本)
//   0x0803DAC6  adds r0, r5, r1
//   0x0803DAC8  ldrb r0, [r0, #0]
//   0x0803DACA  lsls r0, r0, #30
//   0x0803DACC  lsrs r0, r0, #30            ; bit0-1
//   0x0803DACE  cmp  r0, #1
//   0x0803DAD0  bne  0x0803DADC
//   0x0803DAD2  movs r0, #5                 ; return 5
//   0x0803DAD4  b    0x0803DB32
//   0x0803DADC  adds r0, r7, #0
//   0x0803DADE  mov  r1, r8
//   0x0803DAE0  bl   0x0803D2B8            ; func_0803D2B8(b, c)
//   0x0803DAE4  lsls r0, r0, #24
//   0x0803DAE6  cmp  r0, #0
//   0x0803DAE8  beq  0x0803DAEE
//   0x0803DAEA  movs r0, #4                 ; return 4
//   0x0803DAEC  b    0x0803DB32
//   0x0803DAEE  cmp  r6, #1                 ; a == 1 ?
//   0x0803DAF0  bne  0x0803DB10
//   0x0803DAF2  cmp  r7, #2                 ; b == 2 ?
//   0x0803DAF4  bne  0x0803DB10
//   0x0803DAF6  mov  r0, r8
//   0x0803DAF8  cmp  r0, #15               ; c == 15 ?
//   0x0803DAFA  bne  0x0803DB10
//   0x0803DAFC  ldr  r1, [pc, #12]          ; pool = 8565 (0x2175)
//   0x0803DAFE  adds r0, r5, r1
//   0x0803DB00  ldrb r0, [r0, #0]
//   0x0803DB02  lsls r0, r0, #27
//   0x0803DB04  cmp  r0, #0
//   0x0803DB06  bge  0x0803DB10
//   0x0803DB08  movs r0, #2                 ; return 2（两处共用）
//   0x0803DB0A  b    0x0803DB32
//   0x0803DB0C  .word 8565
//   0x0803DB10  ldr  r1, [pc, #24]          ; pool = 8564 (0x2174)
//   0x0803DB12  adds r0, r5, r1
//   0x0803DB14  ldr  r0, [r0, #0]           ; u32 @ self+8564
//   0x0803DB16  movs r1, #194               ; 0xC2 << 11 = 0x00061000
//   0x0803DB18  lsls r1, r1, #11
//   0x0803DB1A  ands r0, r1
//   0x0803DB1C  movs r1, #130               ; 0x82 << 11 = 0x00041000
//   0x0803DB1E  lsls r1, r1, #11
//   0x0803DB20  cmp  r0, r1
//   0x0803DB22  bne  0x0803DB30
//   0x0803DB24  cmp  r4, #6                 ; t == 6 ?
//   0x0803DB26  bne  0x0803DB08            ; -> return 2
//   0x0803DB28  movs r0, #3                 ; return 3
//   0x0803DB2A  b    0x0803DB32
//   0x0803DB2C  .word 8564
//   0x0803DB30  movs r0, #1                 ; return 1
//
// 要点：
//   * 第 0 字节的读取必须写 tmp[0]（不是 p[0]）：ROM 是 mov r0, sp / ldrb r0,[r0]，
//     用 p[0] 会少两条指令、整段前移 4 字节。
//   * 第二段是「大条件短路」：源码要把 8577==2 和 (8565 bit4 清零 且 (a>1 ||
//     (a==1 && b==3 && c>28))) 写进同一个 if，才会得到 blt 跳过的形态。
//   * 尾块是 if (mask == 0x41000) { if (t==6) return 3; return 2; } return 1;
//     return 1 必须在函数最末尾（ROM 里 0x0803DB30 在池字后面）。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

EC u32 func_0803DA5C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c, t;

    // 单 bit 过滤：self[8650] 的 bit6
    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = tmp[0];
    b = p[1];
    c = p[2];
    t = p[3];

    if ((((u32)*(u8 *)((char *)self + 8577) << 26) >> 30) == 2 ||
        ((((u32)*(u8 *)((char *)self + 8565) << 27) >> 31) == 0 &&
         (a > 1 || (a == 1 && b == 3 && c > 28))))
        return 0;

    if ((((u32)*(u8 *)((char *)self + 8577) << 30) >> 30) == 1)
        return 5;

    if (func_0803D2B8(b, c))
        return 4;

    if (a == 1 && b == 2 && c == 15 && (((u32)*(u8 *)((char *)self + 8565) << 27) >> 31) != 0)
        return 2;

    if ((*(u32 *)((char *)self + 8564) & 0x61000) == 0x41000)
    {
        if (t == 6)
            return 3;

        return 2;
    }

    return 1;
}
