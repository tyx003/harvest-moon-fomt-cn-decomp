#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_080D05AC(void *, i32);
i32 func_0804E7F4();
inline static void BlitTile(u8 *base, u32 off, u32 *src0, i32 bg, i32 fg)
{
  u32 *src;
  u32 fill;
  u32 color;
  u32 word;
  u32 evenBits;
  u32 oddBits;
  i32 delta;
  u32 *out;
  u32 *end;
  delta = fg - bg;
  color = bg & 15;
  color |= color << 4;
  color |= color << 8;
  fill = color | (color << 16);
  out = (u32 *) (off + ((u32) base));
  src = src0;
  end = src + 8;
  while (src != end)
  {
    word = *(src++);
    evenBits = word & 0x11111111;
    oddBits = (word >> 1) & 0x11111111;
    evenBits |= oddBits;
    *(out++) = (fill + (evenBits * delta)) + oddBits;
  }
}
inline static void BlitTileB(u8 *base, u32 off, u32 *src0, i32 bg, i32 fg)
{
  u32 *src;
  u32 fill;
  u32 color;
  u32 word;
  u32 evenBits;
  u32 oddBits;
  i32 delta;
  u32 *out;
  u32 *end;
  delta = fg - bg;
  color = bg & 15;
  color |= color << 4;
  color |= color << 8;
  do
  {
    do
    {
      fill = color | (color << 16);
    }
    while (0);
  }
  while (0);
  out = (u32 *) (off + ((u32) base));
  src = src0;
  end = src + 8;
  while (src != end)
  {
    word = *(src++);
    evenBits = word & 0x11111111;
    oddBits = (word >> 1) & 0x11111111;
    evenBits |= oddBits;
    *(out++) = (fill + (evenBits * delta)) + oddBits;
  }
}
inline static void BlitTileC(u8 *base, u32 off, u32 *src0, i32 bg, i32 fg)
{
  u32 *src;
  u32 fill;
  u32 color;
  u32 word;
  u32 evenBits;
  u32 oddBits;
  i32 delta;
  u32 *out;
  u32 *end;
  delta = fg - bg;
  color = bg & 15;
  color |= color << 4;
  color |= color << 8;
  fill = color | (color << 16);
  out = (u32 *) (off + ((u32) base));
  src = src0;
  do
  {
    do
    {
      end = src + 8;
    }
    while (0);
  }
  while (0);
  while (src != end)
  {
    word = *(src++);
    evenBits = word & 0x11111111;
    oddBits = (word >> 1) & 0x11111111;
    evenBits |= oddBits;
    *(out++) = (fill + (evenBits * delta)) + oddBits;
  }
}
static inline u32 *inline_fn(u32 *arg0) { return arg0; }

/* Decodes a glyph into up to four 4bpp tiles and writes them into the
 * tilemap at pixel (x,y); unaligned positions use the fallback path. */
u32 func_0804E3D4(u32 mapSize, void *tilemap, u32 x, u32 y, i32 glyphId, i32 bgColor, i32 fgColor)
{
  u32 glyphTiles[32];
  u32 tileCount;
  i32 hasRightTile;
  i32 hasBottomTile;
  u32 nextRow;
  u32 row;
  u32 tileX;
  u32 tileY;
  u16 width;
  u16 height;
  i32 aligned;
  i32 inBounds;
  u8 *dstBottomRight; u8 *dstTopRight;
  tileCount = func_080D05AC(glyphTiles, glyphId);
  if ((tileCount - 1) <= 1)
  {
    tileX = x >> 3;
    tileY = y >> 3;
    width = (u16) mapSize;
    height = mapSize >> 16;
    if ((tileX < width) && (tileY < height))
    {
      aligned = 0;
      do
      {
        if (!(x & 7))
        {
          aligned = 1;
        }
      }
      while (0);
      if (!aligned)
      {
        goto fallback;
      }
      aligned = 0;
      if (!(y & 7))
      {
        aligned = 1;
      }
      if (!aligned)
      {
        goto fallback;
      }
      aligned = 0;
      if ((tileX + 1) < width)
      {
        aligned = 1;
      }
      hasRightTile = aligned;
      inBounds = 0;
      nextRow = tileY + 1;
      if (nextRow < height)
      {
        inBounds = 1;
      }
      hasBottomTile = inBounds;
      BlitTile(tilemap, ((width * tileY) + tileX) * 32, glyphTiles, bgColor, fgColor);
      if (hasBottomTile)
      {
        BlitTile(tilemap, ((width * nextRow) + tileX) * 32, glyphTiles + 16, bgColor, fgColor);
      }
      if (hasRightTile && (tileCount > 1))
      {
        dstTopRight = (u8 *) ((width * tileY) + tileX);
        dstTopRight = (u8 *) ((((u32) dstTopRight) * 32) + ((u32) tilemap));
        BlitTileB(dstTopRight, 32, inline_fn(glyphTiles + 8), bgColor, fgColor);
        if (hasBottomTile)
        {
          dstBottomRight = (u8 *) (tileX + (width * nextRow));
          dstBottomRight = (u8 *) ((((u32) dstBottomRight) * 32) + ((u32) tilemap));
          BlitTileC(dstBottomRight, 32, glyphTiles + 24, bgColor, fgColor);
        }
      }
    }
    return tileCount;
    fallback:
    func_0804E7F4(mapSize, tilemap, x, y, glyphTiles, bgColor, fgColor);
    return tileCount;
  }
  if (mapSize)
  {
    return 0;
  }
  else
  {
    return 0;
  }
}
