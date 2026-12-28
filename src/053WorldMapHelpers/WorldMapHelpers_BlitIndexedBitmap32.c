#define WorldMapHelpers_BlitIndexedBitmap32 func_08016F14
#include "prelude.h"

typedef struct 
{
  u8 width;
  u8 height;
  u8 pad[14];
  u32 *base;
  u8 *data;
} Map17194;
void WorldMapHelpers_BlitIndexedBitmap32(u32 *dest, u32 len, Map17194 *map, i32 x, i32 rowSize)
{
  u8 *data;
  u32 *base;
  u32 w;
  u32 h;
  u32 i;
  u32 j;
  u32 stride;
  u32 nextI;
  u32 *p;
  if (dest == 0)
  {
    return;
  }
  if (len == 0)
  {
    return;
  }
  data = map->data;
  if (data == 0)
  {
    return;
  }
  base = map->base;
  if (base == 0)
  {
    return;
  }
  w = map->width;
  if (((u32) (x + w)) > len)
  {
    return;
  }
  j=x*4;
  dest = (u32 *) ((((u8 *) dest) + j) + ((rowSize * ((i32) len)) * 4));
  p = (u32 *)map;
  h = ((Map17194 *)p)->height;
  i = 0;
  if (i < h)
  {
    stride = len * 4;
    do
    {
      j = 0;
      nextI = i + 1;
      if (j < w)
      {
        {
          u32 *b = *((u32 **) (&base));
          p = *((u32 **) (&dest));
          do
          {
            *(p++) = b[*(data++)];
            j++;
          }
          while (j < w);
        }
      }
      dest = (u32 *) (((u8 *) dest) + stride);
      i = nextI;
    }
    while (i < h);
  }
}
