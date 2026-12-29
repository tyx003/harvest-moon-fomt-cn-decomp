/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC

typedef struct 
{
  u32 ptr;
  u16 count;
} Entry;
typedef struct 
{
  Entry e[4];
} EntryList;
typedef struct 
{
  u16 x;
  u16 y;
  u16 f4;
  u16 f6;
  u16 f8;
  u32 fC;
  u8 f10;
  u8 f11;
  u32 f14;
  u8 f18;
} SpriteHeader;
typedef struct 
{
  SpriteHeader h;
  EntryList list;
} SpriteDesc;
void func_0805E5A4(void *, i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
void func_080D314C(void *, const void *, u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(i32, u32);
i32 SceneContext_GetResourceQueue(i32 *);
void func_0805E6E0(i32, void *, u16, void *);
typedef struct 
{
  u8 bytes[3];
  u8 last;
} __attribute__((aligned(4))) TargetFn;
i32 func_080D30D0(void *, void **, u16, TargetFn);
inline static u32 rd(u32 *p)
{
  return *p;
}

inline static void init(SpriteHeader *h)
{
  h->x = 0;
  h->y = 0;
  h->f4 = 0;
  h->f6 = 0;
  h->f8 = 0;
  h->fC = 0;
  h->f10 = 0;
  h->f11 = 0;
  h->f14 = 0;
  h->f18 = 0;
}

inline static void call(EntryList *out, void **m, u16 k, TargetFn *fn)
{
  func_080D30D0(out, m, k, *fn);
}

/* Build a sprite descriptor for one of an actor's digit slots and enqueue it for drawing. */
void func_080A3050(u8 *actor, i32 x, i32 y, i32 digit, i32 source)
{
  SpriteDesc s;
  EntryList buf;
  EntryList *list;
  Entry *entry1;
  Entry *entry2;
  Entry *entry3;
  u8 *anim;
  void **vtbl;
  void **fns;
  i32 animIndex;
  EntryList *savedList;
  u8 *slots;
  i32 tileOffset;
  i32 count;
  i32 renderer;
  u32 ptr;
  init(&s.h);
  list = &s.list;
  s.list.e[0].ptr = 0;
  list->e[0].count = 0;
  entry1 = &s.list.e[1];
  s.list.e[1].ptr = 0;
  entry1->count = 0;
  entry2 = &s.list.e[2];
  s.list.e[2].ptr = 0;
  entry2->count = 0;
  entry3 = &s.list.e[3];
  s.list.e[3].ptr = 0;
  entry3->count = 0;
  anim = actor + 0xB0;
  func_0805E5A4(anim, digit);
  vtbl = *((void ***) anim);
  fns = *((void ***) vtbl);
  animIndex = *((u16 *) (anim + 12));
  call(&buf, vtbl, *((u16 *) ((*((u8 **) (actor + 0xB4))) + (animIndex << 2))), (TargetFn *) (fns + 4));
  savedList = list;
  func_080D314C(&buf, &buf, 32);
  *savedList = buf;
  s.h = *((SpriteHeader *) (actor + 0xC4));
  s.h.x = x;
  s.h.y = y;
  slots = actor + 0x174;
  tileOffset = TilePaletteManager_TilePool_ResolveHandle(slots, *((i32 *) (slots + 4)));
  s.h.f6 = ((struct 
  {
    u8 pad[0x140];
    u16 a[1];
  } *) actor)->a[digit] + tileOffset;
  switch (source)
  {
    case 0:
    {
      u8 *w = actor + 0x17C;
      s.h.f4 = TilePaletteManager_PalettePool_HandleToIndex((i32) w, *((i32 *) (w + 4)));
    }
      break;

    case 1:
    {
      u8 *w = actor + 0x184;
      s.h.f4 = TilePaletteManager_PalettePool_HandleToIndex((i32) w, *((i32 *) (w + 4)));
    }
      break;

    case 2:
    {
      u8 *w = actor + 0x18C;
      s.h.f4 = TilePaletteManager_PalettePool_HandleToIndex((i32) w, *((i32 *) (w + 4)));
    }
      break;

  }

  s.h.f8 = 1;
  s.h.f18 = 1;
  renderer = SceneContext_GetResourceQueue((i32 *) actor);
  ptr = rd(&s.list.e[0].ptr);
  count = 0;
  if (ptr != 0)
  {
    count = savedList->e[0].count;
  }
  func_0805E6E0(renderer, (void *) ptr, count, &s);
}
