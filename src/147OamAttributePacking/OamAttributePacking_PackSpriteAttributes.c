#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  u32 w[2];
} Ret;
static inline int inline_fn(u32 arg0, i32 arg1)
{
  return arg0 + arg1;
}

Ret func_0804E8BC(i32 x, i32 y, i32 z, i32 p, i32 q, i32 h, i32 e)
{
  u32 new_var2;
  u32 a,a1,a3,a4,a0;
  u32 b,b1,b2,b3,b4,b5,b6,b7;
  u32 c,c1,c2,c3;
  u32 d, shifted4, shifted5, mask;
  volatile Ret v = {{0, 0}};
  unsigned char new_var;
  b = 0x1000;
  a0 = v.w[0];
  a0 |= b;
  v.w[0] = a0;
  b1 = *((volatile u8 *) (&v));
  b1 = (u8) (b1 + y);
  a1 = (a0 & 0xFFFFFF00) | b1;
  b2 = inline_fn((a1 << 7) >> 23, x);
  b2 = (b2 & 511) << 16;
  a = (a1 & 0xFE00FFFF) | b2;
  c = v.w[1];
  b3 = (c << 22) >> 22;
  b3 = (u16) inline_fn(((unsigned long long) b3) & 0xFFFF, z);
  b3 = (b3 << 22) >> 22;
  c1 = (c & 0xFFFFFC00) | b3;
  d = (c1 << 16) >> 28;
  b4 = d;
  b4 = (u16) inline_fn(b4, p);
  shifted4 = (b4 & 15) << 12;
  mask=0xFFFF0FFF;
  c2 = c1 & mask;
  c2 |= shifted4;
  new_var = (c2 << 20) >> 30;
  b5 = new_var;
  b5 = (u16) inline_fn(b5, q);
  shifted5 = (b5 & 3) << 10;
  mask=0xFFFFF3FF;
  c3 = c2 & mask;
  c3 |= shifted5;
  v.w[1] = c3;
  b6 = (new_var2 = (a << 16) >> 30);
    b6 = inline_fn(b6, e) & 3;
  b6 <<= 14;
  mask=0xFFFF3FFF;
  a3 = a & mask;
  a3 |= b6;
  b7 = inline_fn(a3 >> 30, h);
  b7 <<= 30;
  mask=0x3FFFFFFF;
  a4 = a3 & mask;
  a4 |= b7;
  v.w[0] = a4;
  return v;
}
