// 0x0803E2F8 —— 霍安（Joan）的状态判定函数，102 字节
//
// 反汇编：
//   0x0803E2F8  push {r4, r5, r6, lr}
//   0x0803E2FA  sub  sp, #12               ; 帧 = tmp[4] + 2 个 u32 临时
//   0x0803E2FC  adds r5, r0                ; r5 = self
//   0x0803E2FE  mov  r4, sp                ; p = tmp（本函数没有前置过滤）
//   0x0803E300  adds r1, r5, #0
//   0x0803E302  adds r1, #16
//   0x0803E304  mov  r0, sp
//   0x0803E306  bl   0x0803D1A0           ; func_0803D1A0(p, self + 16)
//   0x0803E30A  ldrb r0, [r4, #1]          ; a = p[1]
//   0x0803E30C  adds r6, r0, #0
//   0x0803E30E  ldrb r0, [r4, #2]          ; b = p[2]
//   0x0803E310  adds r4, r0, #0
//   0x0803E312  adds r0, r6, #0
//   0x0803E314  adds r1, r4, #0
//   0x0803E316  bl   0x0803D2B8           ; func_0803D2B8(a, b)
//   0x0803E31A  lsls r0, r0, #24
//   0x0803E31C  cmp  r0, #0
//   0x0803E31E  beq  0x0803E324
//   0x0803E320  movs r0, #2                ; return 2
//   0x0803E322  b    0x0803E356
//   0x0803E324  movs r3, #200              ; lim = 200
//   0x0803E326  str  r3, [sp, #4]
//   0x0803E328  ldrb r0, [r5, #16]         ; self[16] 的位域：hi:5 / lo:3
//   0x0803E32A  lsrs r2, r0, #3
//   0x0803E32C  lsls r1, r2, #3
//   0x0803E32E  subs r1, r1, r2            ; hi * 7
//   0x0803E330  lsls r0, r0, #29
//   0x0803E332  lsrs r0, r0, #29          ; lo
//   0x0803E334  adds r1, r1, r0            ; xv = hi*7 + lo
//   0x0803E336  str  r1, [sp, #8]
//   0x0803E338  add  r2, sp, #8            ; r2 = &xv
//   0x0803E33A  add  r0, sp, #4            ; r0 = &lim
//   0x0803E33C  cmp  r3, r1                ; 200 与 xv 比较
//   0x0803E33E  bls  0x0803E342
//   0x0803E340  adds r0, r2, #0            ; 取 &xv
//   0x0803E342  ldr  r0, [r0, #0]          ; m = *p  （= min(200, xv)）
//   0x0803E344  cmp  r0, #1
//   0x0803E346  bhi  0x0803E354           ; m > 1 -> return 1
//   0x0803E348  cmp  r6, #0                ; a == 0 ?
//   0x0803E34A  bne  0x0803E354
//   0x0803E34C  cmp  r4, #2                ; b <= 2 ?
//   0x0803E34E  bhi  0x0803E354
//   0x0803E350  movs r0, #0                ; return 0
//   0x0803E352  b    0x0803E356
//   0x0803E354  movs r0, #1                ; return 1
//
// 要点（本函数是全批唯一一个用「取地址的 ?:」的）：
//   * 自 0x0803E328 起是位域拆分：self[16] = hi:5（bit3..7）+ lo:3（bit0..2），
//     写成 struct { u8 lo:3; u8 hi:5; } 才会得到 lsrs #3 和 lsls/lsrs #29，
//     直接写 (v>>3) 或 (v&7) 会生成 movs/ands，整段不同。
//   * min(200, xv) 不是普通三元式（那会生成 cmp + movs），而是「把两个操作数
//     放到栈上、再按条件选地址」的形态。必须写成取地址的 ?: 才能复现：
//         u32 *pa = &lim;  u32 *pb = &xv;  m = *(lim > xv ? pb : pa);
//     —— 三个变量都必须有（pa/pb 的顺序也不能换），否则 sp+4/sp+8 的槽位会互换。
//   * 条件写 `lim > xv`（不是 >=）：ROM 是 bls（lim <= xv 时保留 &lim）。
#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);

// self+16 处的那个字节：低 3 位 lo，高 5 位 hi
struct Actor
{
    u8 pad0[16];
    u8 lo : 3;
    u8 hi : 5;
};

EC u32 func_0803E2F8(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 a, b;
    u32 lim;
    u32 xv;
    u32 m;

    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    lim = 200;
    xv = ((struct Actor *)self)->hi * 7 + ((struct Actor *)self)->lo;

    u32 *pa = &lim;
    u32 *pb = &xv;
    m = *(lim > xv ? pb : pa);

    if (m <= 1 && a == 0 && b <= 2)
        return 0;

    return 1;
}
