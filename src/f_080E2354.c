/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct SlotNode
{
  u32 color;
  struct SlotNode *parent;
  struct SlotNode *left;
  struct SlotNode *right;
  u32 key;
  u32 value;
} SlotNode;
typedef struct
{
  u32 unused;
  SlotNode *header;
  u32 count;
} SlotTree;
typedef union
{
  struct
  {
    u32 a;
    u32 b;
  } w;
  struct
  {
    i32 y : 8;
    u32 unused : 8;
    i32 x : 9;
    u32 rest : 7;
    u16 tile : 10;
    u16 pad : 2;
    u16 palette : 4;
    u16 other;
  } f;
} SpriteSource;
typedef struct
{
  SpriteSource *begin;
  u16 count;
  u16 pad;
  u32 tiles;
  u32 unused;
  u32 palette;
} SpriteSourceList;
extern u8 D_080FB8FA[];
i32 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
inline static int KeyLess(u32 *a, u32 *b)
{
  int v = 0;
  if ((*a) < (*b))
    do{do{v = 1;}while(0);}while(0);
  return v;
}

inline static SlotNode *FindSlot(SlotTree *t, u32 *key)
{
  SlotNode *best = ((volatile SlotTree *) t)->header;
  SlotNode *n = best->parent;
  SlotNode *sentinel;
  while (n)
  {
    if (!KeyLess(&n->key, key))
    {
      best = n;
      n = best->left;
    }
    else
      n = n->right;
  }

  sentinel = ((volatile SlotTree *) t)->header;
  if ((best == sentinel) || KeyLess(key, &best->key))
    best = sentinel;
  return best;
}

inline static int NodesDiffer(SlotNode *a, SlotNode *b)
{
  u32 v = ((u32) a) ^ ((u32) b);
  return ((i32) ((-v) | v)) < 0;
}
static inline u8 *TileTreeBase(u8 *arg0)
{
  return arg0 + 4;
}
static inline u8 *PaletteTreeBase(u8 *arg0)
{
  return arg0 + 24;
}

/* Build a capped OAM display list from source sprites: offset and cull them,
 * resolve each tile/palette key to a slot, and write the packed records to out. */
void func_080E2354(u8 *obj, u8 *out, SpriteSourceList *source, i32 dx, i32 dy)
{
  SpriteSource sprite;
  u32 tileKey;
  u32 palKey;
  u32 tileBase = source->tiles;
  u32 paletteBase = source->palette;
  SpriteSource *srcRec = source->begin;
  SpriteSource *srcEnd;
  SpriteSource *nextRec;
  u16 srcCount = 0;
  i32 x;
  i32 y;
  i32 tileSlot;
  i32 palSlot;
  u32 shape;
  i32 dims;
  if (srcRec)
  {
    srcCount = source->count;
  }
  srcEnd = srcRec + srcCount;
  while (srcRec != srcEnd)
  {
    sprite = *srcRec;
    x = ((i32) (sprite.w.a << 7)) >> 23;
    x += dx;
    nextRec = srcRec + 1;
    if (x > 239)
    {
      goto next_record;
    }
    y = sprite.f.y;
    y += dy;
    if (y > 159)
    {
      goto next_record;
    }
    shape = (((sprite.w.a << 16) >> 30) * 4) + (sprite.w.a >> 30);
    dims = ((i32) D_080FB8FA[shape >> 1]) >> ((shape & 1) * 4);
    if ((x + (8 << (dims & 3))) <= 0)
    {
      goto next_record;
    }
    if ((y + (8 << ((((u32) dims) >> 2) & 3))) <= 0)
    {
      goto next_record;
    }
    tileKey = tileBase + ((sprite.w.b << 22) >> 17);
    {
      SlotNode *node;
      i32 slot;
      node = FindSlot((SlotTree *) (obj + 4), &tileKey);
      if (NodesDiffer(((volatile SlotTree *) TileTreeBase(obj))->header, node))
      {
        slot = TilePaletteManager_TilePool_ResolveHandle(obj, node->value);
      }
      else
      {
        slot = -1;
      }
      tileSlot = slot;
    }
    if (tileSlot < 0)
    {
      goto next_record;
    }
    palKey = paletteBase + (((sprite.w.b << 16) >> 28) << 5);
    {
      SlotNode *node;
      node = FindSlot((SlotTree *) (obj + 24), &palKey);
      if (NodesDiffer(((volatile SlotTree *) PaletteTreeBase(obj))->header, node))
      {
        palSlot = TilePaletteManager_PalettePool_HandleToIndex(obj + 20, node->value);
      }
      else
      {
        palSlot = -1;
      }
    }
    if (palSlot < 0)
    {
      goto next_record;
    }
    sprite.f.y = y;
    sprite.f.x = x;
    {
      u32 packedTile = (u32) tileSlot;
      packedTile <<= 22;
      packedTile >>= 22;
      sprite.f.tile = packedTile;
    }
    sprite.f.palette = palSlot;
    {
      u32 outCount = *out;
      if (outCount <= 127)
      {
        u8 *outRec = out + (((*out) * 8) + 4);
        *((u32 *) outRec) = sprite.w.a;
        *((u16 *) (outRec + 4)) = *((u16 *) (&sprite.w.b));
        *out = outCount + 1;
      }
    }
    next_record:
    srcRec = nextRec;

  }

}
