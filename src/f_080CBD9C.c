/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#undef EC

/* Item (rucksack) screen: build the sprite records for the item slots.
 * Walks the slot records at +0x21C (12 bytes each; empty when word0 or
 * word1 is zero) for the slot count at +0x214, decoding each slot's packed
 * position from D_08118A48 ({u8 x, y} in tiles; screen
 * x = (x + 15) * 8, y = y * 8 pixels), resolving the item's OBJ tile slot
 * (func_08007D54 on the 8-byte handle record at +0x2AC + 8*i) and palette
 * index (func_080074C8 on the paired record at +0x2EC + 8*i), and appending
 * the record func_0804E8BC(x, y, tile, palette, 1, 1, isEmpty) builds to the
 * caller's list (u32 count followed by up to 128 six-byte records).
 * Afterwards, if the held-item record at +0x280 is nonempty, one more record
 * is appended at D_08118A44 using the handle records at
 * +0x29C / +0x2A4. func_080CA77C refreshes the slot records first. */
typedef struct
{
  u32 a;
  u16 b;
} SpriteRecordCC;
extern u32 D_08118A48[];
extern u32 D_08118A44[];
i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
void func_080CA77C(void *);
typedef struct{u32 w[2];} RetCC; RetCC func_0804E8BC(u32, u32, i32, i32, i32, i32, i32);
inline static u8 IsSlotEmptyCC(u32 *p)
{
  i32 z;
  z = 0;
  if ((!p[0]) || (!p[1]))
    z = 1;
  return z;
}

inline static void AppendRecordCC(u8 *p, SpriteRecordCC *v)
{
  u32 n;
  n = p[0];
  if (n < 128)
  {
    SpriteRecordCC *q;
    q = (SpriteRecordCC *) (p + ((n * 8) + 4));
    q->a = v->a;
    q->b = v->b;
    p[0] = n + 1;
  }
}

inline static u8 IsHeldSlotEmptyCC(u32 *p)
{
  i32 z;
  z = 0;
  if ((!p[1]) || (!p[2]))
    z = 1;
  return z;
}

inline static i32 GetHeldTileSlotCC(u8 *p)
{
  u8 *q = p + 0x29c;
  return TilePaletteManager_TilePool_ResolveHandle(q, *((i32 *) (q + 4)));
}

inline static i32 GetHeldPaletteIndexCC(u8 *p)
{
  u8 *q = p + 0x2a4;
  return TilePaletteManager_PalettePool_HandleToIndex(q, *((i32 *) (q + 4)));
}

void func_080CBD9C(u8 *screen, u8 *outList)
{
  u32 posByte; u32 mask = 0xffffff00;
  u32 slotIndex;
  u32 *handles;
  u32 *countPtr;
  u32 *slotRecord;
  do{func_080CA77C(screen);}while(0);
  slotIndex = 0;
  if (slotIndex < (*((u32 *) (screen - -0x214))))
  {
    countPtr = (u32 *) (screen + 0x210);
    countPtr++;
    handles = (u32 *) (screen + 0x2b0);
    slotRecord = (u32 *) (screen + 0x21c);
    do
    {
      i32 isEmpty;
      isEmpty = IsSlotEmptyCC(slotRecord);
      if (!isEmpty)
      {
        u32 pos;
        u32 x;
        u32 y;
        i32 tile;
        i32 palette;
        {
          u32 off;
          off = slotIndex * 4;
          pos = *((u32 *) (((u32) D_08118A48) + off));
        }
        x = (pos + 15) << 24;
        pos &= mask;
        x >>= 21;
        y = (pos << 16) >> 21;
        {
          u8 *q;
          u32 off;
          off = slotIndex * 8;
          q = (u8 *) (off + ((u32) screen));
          q += 0x2ac;
          tile = TilePaletteManager_TilePool_ResolveHandle(q, handles[0]);
          off += (u32) screen;
          off += 0x2ec;
          palette = TilePaletteManager_PalettePool_HandleToIndex((u8 *) off, handles[16]);
        }

        AppendRecordCC(outList, (SpriteRecordCC*)({ func_0804E8BC(x, y, tile, palette, 1, 1, isEmpty).w; }));
      }
      handles += 2;
      slotRecord += 3;
      slotIndex++;
    }
    while (slotIndex < (*countPtr));
  }
  {
    i32 isEmpty;
    isEmpty = IsHeldSlotEmptyCC((u32 *) (screen + 0x280));
    if (!isEmpty)
    {
      u32 pos;
      u32 x;
      u32 y;
      i32 tile;
      i32 palette;
      pos = D_08118A44[0];
      posByte = pos;
      x = ((u8) (posByte + 15)) * 8;
      y = ((u8) (pos >> 8)) * 8;
      tile = GetHeldTileSlotCC(screen);
      palette = GetHeldPaletteIndexCC(screen);

      AppendRecordCC(outList, (SpriteRecordCC*)({ func_0804E8BC(x, y, tile, palette, 1, 1, isEmpty).w; }));
    }
  }
}
