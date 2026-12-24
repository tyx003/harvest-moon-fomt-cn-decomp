/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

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
void func_0805E634(void *);
void func_080D314C(void *, const void *, u32);
u32 TilePaletteManager_TilePool_ResolveHandle(i32, u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(i32, u32);
i32 SceneContext_GetResourceQueue(i32 *);
void func_0805E6E0(i32, void *, u16, void *);
inline static u32 rd(u32 *p)
{
  return *p;
}

typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
i32 func_080D30D0(void *, void **, u16, TargetFn);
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

void func_08099E18(u8 *obj)
{
  SpriteDesc s;
  EntryList buf;
  EntryList *p;
  Entry *q;
  Entry *q2;
  Entry *q3;
  u8 *t;
  void **m;
  void **v;
  i32 idx;
  u8 *t2;
  i32 n;
  i32 renderer;
  u32 a;
  u32 off;
  SpriteHeader *h;
  init(&s.h);
  p = &s.list;
  s.list.e[0].ptr = 0;
  p->e[0].count = 0;
  q = &s.list.e[1];
  s.list.e[1].ptr = 0;
  q->count = 0;
  q2 = &s.list.e[2];
  s.list.e[2].ptr = 0;
  q2->count = 0;
  q3 = &s.list.e[3];
  s.list.e[3].ptr = 0;
  q3->count = 0;
  t = obj + 0x238;
  func_0805E634(t);
  m = *((void ***) t);
  v = *((void ***) m);
  idx = *((u16 *) (t + 12));
  call(&buf, m, *((u16 *) ((*((u8 **) (obj + 0x23c))) + (idx << 2))), (TargetFn *)(v+4));
  func_080D314C(&buf, &buf, 32);
  *p = buf;
  s.h = *((SpriteHeader *) (obj + 0x24c));
  h = &s.h;
  h->x = *((u16 *) (obj + 0x360));
  h->y = *((u16 *) (obj + 0x362));
  t2 = obj + 0x2f0;
  s.h.f6 = TilePaletteManager_TilePool_ResolveHandle((i32)t2, *((u32 *) (t2 + 4)));
  { u8 *w = obj + 0x2F8; s.h.f4 = TilePaletteManager_PalettePool_HandleToIndex((i32) w, *((i32 *) (w + 4))); }
  s.h.f8 = 1;
  s.h.f18 = 1;
  renderer = SceneContext_GetResourceQueue((i32 *) obj);
  a = rd(&p->e[0].ptr);
  n = 0;
  if (a)
  {
    n = p->e[0].count;
  }
  func_0805E6E0(renderer, (void *) a, n, &s);
}
