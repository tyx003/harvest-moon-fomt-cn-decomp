/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
u32 TilePaletteManager_TilePool_ResolveHandle(void *);
typedef struct 
{
  u32 a;
  u32 b;
} Pair;
typedef struct 
{
  u8 pad[8];
  i32 value;
  u8 pad2[4];
} SourceEnt;
typedef struct 
{
  u8 *p4;
  SourceEnt *p;
} PtrPair;
void func_08050D2C(u8 *obj, u8 *list)
{
  struct 
  {
    u32 a;
    u32 b;
    struct 
    {
      u8 q[3];
    } e[0];
  } base;
  Pair sprite;
  u8 *p;
  u8 *q;
  i32 idx;
  i32 i;
  i32 j;
  i32 k;
  i32 x;
  i32 v;
  i32 id;
  i32 nexti; i32 ish;
  i32 nextid;
  u32 count;
  u32 flag;
  i32 i2; u8 *sptr;
  idx = TilePaletteManager_PalettePool_HandleToIndex(*((void **) (obj + 4)), *((i32 *) ((*((u8 **) (obj + 4))) + 4)));
  if (idx < 0)
  {
    return;
  }
  i = 0;
  id = 0x6b;
  do
  {
  ish = idx << 4;
    k = i + obj[0x18];
    if (k > 2)
    {
      k -= 3;
    }
    p = *((u8 **) ((obj + 8) + (k * 4)));
    x = 8;
    nexti = i + 1;
    nextid = id + 0x11;
    i2 = nextid;
    sptr = (u8 *) (&sprite);
    {
      u8 *pp4 = p + 4;
      SourceEnt *ppe = (SourceEnt *) p;
      j = 6;
      do
      {
        
        if (1)
        {
          *((u64 *) (&base)) = 0;
          flag = 0x1000;
          base.a = ((((base.a | flag) & 0xffff3fff) | 0x4000) & 0x3fffffff) | 0x80000000;
          v = ppe->value;
          if (((0 - v) | v) < 0)
          {
            u32 tile = (TilePaletteManager_TilePool_ResolveHandle(pp4) << 22) >> 22;
            u32 m = 0xfffffc00;
            base.b = (base.b & m) | tile;
          }
          else
          {
            u32 m = 0xfffffcff;
            m &= base.a;
            base.a = m | 0x200;
          }
          sprite = *((Pair *) (&base));
          {
            u32 yb;
            u32 m;
            i2 = id;
            yb = (u8) i2;
            m = 0xffffff00;
            sprite.a = (sprite.a & m) | yb;
          }
        }
        ((struct 
        {
          u16 lo;
          u16 x : 9;
        } *) sptr)->x = x;
        sptr[5] = (sptr[5] & 15) | ish;
        count = *list;
        if (count <= 127)
        {
          q = list + ((count << 3) + 4);
          *((u32 *) q) = sprite.a;
          *((u16 *) (q + 4)) = *((u16 *) (((u8 *) (&sprite)) + 4));
          *list = count + 1;
        }
        pp4 += 16;
        ppe++;
        j--;
        x += 32;
      }
      while (j >= 0);
    }
    i = nexti;
    do{id = nextid;}while(0);
    i2 = 0;
  }
  while (i <= 2);
}
