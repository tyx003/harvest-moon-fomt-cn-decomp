/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC

static inline i32 SelectSize(u32 c){i32 size;
        switch (c)
        {
          case 1:

          case 2:
            size = 2;
            break;

          case 0:

          case 3:

          case 4:

          case 5:

          default:
            size = 3;
            break;

          case 6:

          case 7:
            size = 5;
            break;

          case 8:
            size = 4;
            break;

          case 9:
            size = 6;
            break;

        }

return size;}
void TilePaletteManager_TilePool_ReleaseHandle(void *slot, i32 handle);
i32 TilePaletteManager_TilePool_AllocHandle(void *slot, u32 size);
void func_080AB0C4(void *arg0, u32 a, u32 b, u32 c)
{
  u8 *base;
  u8 *e;
  u8 *p;
  u8 *q;
  u8 *tail;
  u32 i;
  i32 size;
  u32 j;
  u32 v;
  i32 h;
  base = *((u8 **) arg0);
  for (i = 0; i < 16; i++)
  {
    e = base + ((i * 8) + 0x368);
    if (e[4] == 0)
    {
      *((u16 *) e) = a;
      *((u16 *) (e + 2)) = b;
      e[4] = 1;
      e[5] = 12;
      e[6] = c;
      v = base[(c * 0x54) + 8];
      tail = base;
      tail = tail + 0x364;
      if (v == 0)
      {
v = SelectSize(c);
        p = (u8 *)c;
        p = (u8 *)((u32)p * 0x54);
        p = (u8 *)((u32)p + (u32)base);
        p = p + 8;
        size = v;
        j = 0;
        tail = base + 0x364;
        q = p + 0x44;
        do
        {
          TilePaletteManager_TilePool_ReleaseHandle(q, *((i32 *) (q + 4)));
          h = TilePaletteManager_TilePool_AllocHandle(q, size);
          *((i32 *) (q + 4)) = h;
          if (((-h) | h) >= 0)
          {
            goto after;
          }
          q += 8;
          j++;
        }
        while (j <= 1);
        p[0] = 1;
        p[1] = 1;
        after:
        base[5] = 1;

      }
      base[6] = 1;
      *tail = c;
      return;
    }
  }

}
