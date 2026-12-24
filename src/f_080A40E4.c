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
void *func_080A40E4(u8 *p, void **arg1, i32 arg2, u32 *args, u32 count)
{
  void **dst;
  void *t;
  void *u;
  u32 zero;
  u16 val;
  u8 z;
  u8 b;
  u32 i;
  u8 *out;
  u32 id;
  void *hdr;
  u32 *iter;
  *((void **) (p + 36)) = (void *)0x080E7708;
  dst = (void **) p;
  *(dst++) = arg1;
  TilePaletteManager_TilePool_Construct(dst);
  t = (void *) TilePaletteManager_TilePool_AllocHandle(dst, arg2);
  u = t;
  dst[1] = u;
  ((A47 *) p)->val = (val = TilePaletteManager_TilePool_ResolveHandle(dst, (i32) t));
  z = 0;
  zero = 0;
  b = z;
  ((A47 *) p)->len = zero;
  if (count <= 0x10)
  {
    func_080D323C(p + 20, *((volatile u8 *) (&b)), count);
    ((A47 *) p)->len = count;
  }
  iter = args;
  i = 0;
  if (i < count)
  {
    out = p + 20;
    do
    {
      hdr = *arg1;
      id = *(iter++);
      *(out++) = func_080D30CC(arg1, id, *((void **) (((u8 *) hdr) + 0x48)));
      i++;
    }
    while (i < count);
  }
  return p;
}
