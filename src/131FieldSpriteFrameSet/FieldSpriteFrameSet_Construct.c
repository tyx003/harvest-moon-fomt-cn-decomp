/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"

#define FieldSpriteFrameSet_Construct func_0803A8C4
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  u16 *p;
  i32 x;
  struct{u8 q[3];} z[0];
} Ret0803;
typedef struct 
{
  u32 x;
  i32 y;
} Emb0803;
typedef struct 
{
  u32 w[8];
} Buf0803;
typedef struct 
{
  u32 a;
  u16 b;
  u32 c;
  u16 d;
  u32 e;
  u16 f;
  u32 g;
  u16 h;
  Emb0803 emb;
  u16 w;
} Ent0803;
typedef struct 
{
  u32 len;
  u8 data[16];
} Str0803;
typedef struct 
{
  u32 vt;
  Ent0803 ent[3];
  Str0803 str;
  u8 flag;
} Obj0803;
extern void TilePaletteManager_TilePool_Construct(void *);
extern i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
extern void TilePaletteManager_TilePool_ReleaseHandle(void *, i32);
extern i16 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
extern void *func_080D30C8(void *, i32);
extern u8 func_080D30CC(void *, i32, i32);
extern void func_080D35C4(void *, void *, i32, i32);
extern void func_080D314C(void *, void *, i32);
extern void func_080D323C(void *, u8, i32);
inline static u8 *Str0803_begin(Str0803 *s)
{
  return s->data;
}

inline static u8 *Str0803_end(Str0803 *s)
{
  return s->data + s->len;
}

inline static void fill0803(u8 *b, u8 *e, u8 *c)
{
  func_080D323C(b, *c, e - b);
}

inline static void Str0803_assign(Str0803 *s0, u32 n, u8 *c, u8 *c2)
{
  Str0803 *s = s0; u32 d;
  if (n > s->len)
  {
    fill0803(Str0803_begin(s), Str0803_end(s), c);
    {u8 *cc; u8 *e2 = Str0803_end(s); d = (u32)c2; d = 0; cc = c2; func_080D323C(e2, *cc, n - s->len);}
    s->len = n;
  }
  else
  {
    u8 *ne = Str0803_begin(s) + n;
    fill0803(Str0803_begin(s), ne, c);
    {d = Str0803_end(s) - ne; s = 0; *(volatile u32*)&s0->len -= d;}
  }
  s = 0;
}

static inline Ret0803 *const AsRet(void *p){return (Ret0803*)p;}
void *FieldSpriteFrameSet_Construct(Obj0803 *obj, void **arg1)
{
  u32 *new_var;

  Buf0803 buf;
  u8 sp20[4];
  Ret0803 t;
  u8 *p20;
  void *tp;
  u32 i;
  Ent0803 *e;
  u8 *q;
  u32 *pw;
  void **x;
  u8 *r5;
  pw = (u32 *) obj;
  *(pw++) = (u32) arg1;
  i = 2;
  p20 = sp20;
  tp = &t;
  {
    u32 z = 0;
    e = (Ent0803 *) pw;
    do
    {
      e->a = z;
      e->b = z;
      e->c = z;
      e->d = z;
      e->e = z;
      e->f = z;
      e->g = z;
      e->h = z;
      TilePaletteManager_TilePool_Construct(pw + 8);
      e->emb.y = z;
      e++;
      pw += 11;
      i--;
    }
    while (i != (-1));
  }
  pw = (new_var = &obj->str.len);
  *pw = 0;
  obj->flag = 1;
  *p20 = func_080D30CC(arg1, 0xF, *((i32 *) (((u8 *) (*arg1)) + 0x48)));
  r5 = (u8 *) pw;
  Str0803_assign((Str0803 *) r5, 1, p20, sp20);
  x = func_080D30C8(arg1, *((i32 *) (((u8 *) (*arg1)) + 0x68)));
  for (i = 0; i <= 2; i++)
  {
    u8 *base = ((u8 *) obj) + (i * 44);
    Ent0803 *en = (Ent0803 *) (base + 4);
    {
      i32 id = i + 0x91A;
      u8 *v = *x;
      *AsRet(tp) = ((Ret0803 (*)(void *, i32)) (*((u32 *) (v + 0xC))))(x, id);
      buf = ((Buf0803 (*)(void *, i32)) (*((u32 *) (v + 0x10))))(x, *t.p);
    }
    func_080D314C(&buf, &buf, 0x20);
    *((Buf0803 *) en) = buf;
    {
      Emb0803 *em = (Emb0803 *) (base + 36);
      TilePaletteManager_TilePool_ReleaseHandle(em, em->y);
      em->y = TilePaletteManager_TilePool_AllocHandle(em, 2);
      *((u16 *) (base + 44)) = TilePaletteManager_TilePool_ResolveHandle(em, em->y);
    }
  }

  return obj;
}
