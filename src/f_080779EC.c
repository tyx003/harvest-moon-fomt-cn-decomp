#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

inline static u16 *rowptr(u32 bank, u32 y)
{
  return (u16 *) (((u8 *) (bank << 11)) + ((y << 6) + MEM_VRAM));
}

void func_080779EC(void *unused, u32 bank, u32 x, u32 y, u32 w, u32 h, u16 *src)
{
  u32 endx = x + w;
  u32 new_var;
  u32 endy = y + h;
  new_var = endy;
  if (y < new_var)
  {
    u32 xoff = x * 2;
    do
    {
      u32 i = x;
      if (i < endx)
      {
        u16 *d = (u16 *) (((u8 *) xoff) - (-((u32) rowptr(bank, y))));
        do
        {
          *(d++) = *(src++);
          i++;
        }
        while (i < endx);
      }
      y++;
    }
    while (y < new_var);
  }
}
