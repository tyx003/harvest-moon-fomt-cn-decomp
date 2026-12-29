/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  u32 owner;
  u32 embedded[2];
  u16 val;
  u16 pad;
  u32 len;
  u8 data[16];
  void *vt;
} A47;
i32 TilePaletteManager_TilePool_Construct(void *);
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
u8 func_080D30CC(void *, i32, void *);
i32 func_080D323C(void *, u8, i32);
extern u8 D_080E7708[];
void *func_080A4178(u8 *p, void **arg1, i32 arg2, i32 arg3)
{
  void **dst;
  void *t;
  void *new_var;
  void *u;
  u32 zero;
  u32 one;
  u16 val;
  u8 z;
  u8 b;
  *((void **) (p + 36)) = (void *)0x080E7708;
  dst = (void **) p;
  *(dst++) = arg1;
  TilePaletteManager_TilePool_Construct(dst);
  t = (new_var = (void *) TilePaletteManager_TilePool_AllocHandle(dst, arg2));
  u = t;
  dst[1] = u;
  val = (((A47 *) p)->val = TilePaletteManager_TilePool_ResolveHandle(dst, (i32) t));
  z = 0;
  zero = 0;
  one = 1;
  b = z;
  ((A47 *) p)->len = zero;
  func_080D323C(p + 20, *((volatile u8 *) (&b)), 1);
  ((A47 *) p)->len = one;
  *((u8 *) (p + 20)) = func_080D30CC(arg1, arg3, *((void **) (((u8 *) (*arg1)) + 0x48)));
  return p;
}
