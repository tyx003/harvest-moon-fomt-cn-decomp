#include "prelude.h"
#undef EC

typedef struct 
{
  u32 pad[6];
  u32 tileTable;   /* +0x18: u32 cell words, indexed by map byte */
  u32 mapBytes;    /* +0x1C: one byte per map cell */
  u16 width;
  u16 height;
} A57Data;
A57Data *func_080A40D0(i32);
void func_080A574C(void *, i32);
void func_080A5834(void *, i32, i32);
/* Zero two bytes (the +48..+80 state pairs). */
inline static void Init57(u8 *p, u8 z)
{
  p[0] = z;
  p[1] = z;
}

/* Build the map renderer: resolve the map resource through vtable slot 6 of
 * the provider at renderer+144 (handle cached at +4), expand the byte map
 * through the 32-bit tile table into the cell array at +44 -- or clear the
 * whole 0xF200-byte array when the resource has no map -- then queue the
 * upload (slot 8), select the visible screen pair (screenMode,
 * func_080A574C), set the scroll position (scrollX/scrollY, func_080A5834),
 * mark the renderer ready (+40 = 1) and clear the +48..+88 state bytes. */
void func_080A5198(u8 *renderer, i32 screenMode, i32 scrollX, i32 scrollY)
{
  A57Data *data;
  u32 x;
  u32 i;
  u32 zero;
  const u32 *zeroPtr;
  u32 *first;
  u32 *last;
  u32 y;
  u32 *vt2;
  const u32 *tmpPtr;
  tmpPtr = (void *)(renderer + 144);
  y = (u32) tmpPtr;
  *((i32 *) (renderer + 4)) = ((i32 (*)(void *)) ((u32 *) (*((u32 *) y)))[6])(renderer);
  data = func_080A40D0(*((i32 *) (renderer + 4)));
  if (data->mapBytes && data->tileTable)
  {
    y = 0;
    for (; y < data->height; y++)
    {
      for (x = 0; x < data->width; x++)
      {
        u32 m;
        i = x + (y * data->width);
        m = ((u8 *) data->mapBytes)[i];
        *((u32 *) ((i * 4) + (*((u32 *) (renderer + 44))))) = *((u32 *) ((m * 4) + data->tileTable));
      }

    }

  }
  else
  {
    zero = 0;
    first = *((u32 **) (renderer + 44));
    last = (u32 *) (((u8 *) first) + 0xF200);
    zeroPtr = &zero;
    tmpPtr = zeroPtr;
    while (first != last)
    {
      *(first++) = *zeroPtr;
    }

  }
  ((void (*)(void *)) ((u32 *) (*((u32 *) (renderer + 144))))[8])(renderer);
  func_080A574C(renderer, screenMode);
  func_080A5834(renderer, scrollX, scrollY);
  { u8 z = 0; renderer[40] = 1;
  Init57(renderer + 48, z);
  Init57(renderer + 52, z);
  Init57(renderer + 56, z);
  Init57(renderer + 60, z);
  Init57(renderer + 64, z);
  Init57(renderer + 68, z);
  Init57(renderer + 72, z);
  Init57(renderer + 76, z);
  Init57(renderer + 80, z);
  Init57(renderer + 84, z);
  renderer[88] = z; }
}
