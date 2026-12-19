#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

inline static u32 rb(u32 y)
{
  return ((y & 31) * 64) + MEM_VRAM;
}

void func_0806E884(void *u, u32 block, u32 sx, u32 y, u32 w, u32 h, u16 *src)
{
  u32 ex;
  int new_var;
  u32 ey;
  ex = sx + w;
  ey = h + y;
  if (y < ey)
  {
    new_var = 1;
    do
    {
      u32 x;
      u32 next;
      x = sx;
      next = y + new_var;
      if (x < ex)
      {
        u32 row;
        u32 base;
        u32 mask;
        row = ((y >> 2) >> 3) * 2;
        mask = 31;
        y &= mask;
        base = (y * 64) + MEM_VRAM;
        do
        {
          {
            u32 a;
            a = ((row + (x >> 5)) + block) << 11;
            a += base;
            a += (x & mask) * 2;
            *((u16 *) a) = *(src++);
          }
          x++;
        }
        while (x < ex);
      }
      y = next;
    }
    while (y < ey);
  }
}
