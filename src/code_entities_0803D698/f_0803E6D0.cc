// 0x0803E6D0 —— 班（Ban，联动角色）的状态判定函数
//
// 与 0x0803E080（露）几乎完全相同，只有三个常数不同：
//   偏移      8582 (0x2186)   vs  露的 8583
//   位域      bit5-6 (lsls #25)  vs  露的 bit3-4
//   tmp[3]    == 3             vs  露的 == 0
//
//   0x0803E6D0  push {r4, r5, lr}
//   0x0803E6D2  sub  sp, #4
//   0x0803E6D4  adds r4, r0
//   0x0803E6D6  mov  r5, sp
//   0x0803E6D8  adds r1, r4, #0
//   0x0803E6DA  adds r1, #16
//   0x0803E6DC  mov  r0, sp
//   0x0803E6DE  bl   0x0803D1A0
//   0x0803E6E2  ldrb r1, [r5, #3]        ; t = tmp[3]
//   0x0803E6E4  ldr  r0, [pc, #20]       ; 0x2186 = 8582
//   0x0803E6E6  adds r4, r4, r0
//   0x0803E6E8  ldrb r0, [r4, #0]
//   0x0803E6EA  lsls r0, r0, #25         ; 取 bit5-6
//   0x0803E6EC  lsrs r0, r0, #30
//   0x0803E6EE  cmp  r0, #2
//   0x0803E6F0  bne  0x0803E700
//   0x0803E6F2  cmp  r1, #3
//   0x0803E6F4  bne  0x0803E700
//   0x0803E6F6  movs r0, #1
//   0x0803E6F8  b    0x0803E702
//   0x0803E700  movs r0, #0
//   0x0803E702  add  sp, #4
//   0x0803E704  pop  {r4, r5}
//   0x0803E706  pop  {r1}
//   0x0803E708  bx   r1
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);

EC u32 func_0803E6D0(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 t;

    func_0803D1A0(p, (char *)self + 16);
    t = p[3];

    if ((((u32)*(u8 *)((char *)self + 8582) << 25) >> 30) == 2 && t == 3)
        return 1;

    return 0;
}
