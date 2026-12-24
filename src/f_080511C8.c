/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define SceneContext_ConstructWithInputConfig func_080084E4
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SceneContext_ConstructWithInputConfig(void *, void *);
void SoundManager_Unresolved_08008B5C(void *, i32);
void func_0805E410(void *, u32);
void func_0805E568(void *, void *, i32, i32);
void TilePaletteManager_TilePool_Construct(void *);
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
void TilePaletteManager_PalettePool_Construct(void *);
i32 TilePaletteManager_PalettePool_AllocHandle(void *);
extern u8 D_080E6D58[];
extern u8 D_085270F0[];
typedef struct 
{
  u16 a;
  u16 b;
  u16 c;
  u16 d;
  u16 e;
  u32 f;
  u8 g;
  u8 h;
  u32 i;
  u8 j;
} Block514;
typedef struct 
{
  u16 a;
  u16 b;
} Point514;
inline static void init514(Block514 *p)
{
  p->a = 0;
  p->b = 0;
  p->c = 0;
  p->d = 0;
  p->e = 0;
  p->f = 0;
  p->g = 0;
  p->h = 0;
  p->i = 0;
  p->j = 0;
}

inline static void sprite514(u8 *p, void *r, i32 n)
{
  func_0805E568(p, r, n, 256);
  init514((Block514 *) (p + 20));
}

inline static void point514(Point514 *p, u16 a, u16 b)
{
  p->a = a;
  p->b = b;
}

void *func_080511C8(u8 *o, i32 a)
{
  Point514 pt;
  u8 *r;
  u8 *p;
  u8 *new_var;
  point514(&pt, 30, 1);
  SceneContext_ConstructWithInputConfig(o, &pt);
  *((void **) (o + 4)) = D_080E6D58;
  *((i32 *) (o + 8)) = a;
  SoundManager_Unresolved_08008B5C(o + 12, 2);
  r = o + 16;
  func_0805E410(r, (u32) (u8*)0x082AD1F0);
  sprite514(o + 64, r, 0);
  sprite514(o + 116, r, 1);
  new_var = r + 152;
  p = new_var;
  TilePaletteManager_TilePool_Construct(p);
  *((i32 *) (p + 4)) = TilePaletteManager_TilePool_AllocHandle(p, 4);
  p += 8;
  TilePaletteManager_PalettePool_Construct(p);
  *((i32 *) (p + 4)) = TilePaletteManager_PalettePool_AllocHandle(p);
  *((u16 *) (o + 0x8B8)) = 0;
  return o;
}
