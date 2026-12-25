/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_Unresolved_08008028 func_08008028
#define TilePaletteManager_Unresolved_080080A8 func_080080A8
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  u16 id : 10;
  u16 mode : 4;
  u16 extra : 2;
  u16 active;
  u16 serial;
  u16 pad;
} NodeEnt;
i32 TilePaletteManager_Unresolved_08008028(u8 *);
void TilePaletteManager_Unresolved_080080A8(u8 *, u32, u32);
u32 TilePaletteManager_TilePool_AllocHandle(i32 arg0, u32 mode)
{
  u8 *base;
  u8 *pool;
  u8 *headp;
  u8 *node;
  u8 *p;
  u8 *obj;
  u32 id;
  u32 idv;
  u32 ok;
  i32 index;
  u32 value;
  u32 mask;
  u32 t;
  u32 u;
  u32 result;
  u16 *ctr;
  base = *((u8 **) (MEM_IWRAM + 0x408));
  pool = base + 0x824;
  id = (u32) TilePaletteManager_Unresolved_08008028(pool);
  idv = id;
  ok = id <= 0x3FF;
  if (ok == 0)
  {
    goto zero;
  }
  headp = base + 0x20;
  p = *(u8 **)(base + 0x20);
  node = p;
  if (p != NULL)
    *(u8 **)(base + 0x20) = *(u8 **)p;
  if (node != NULL)
  {
    obj = node - 4;
    index = (obj - headp) >> 3;
    if (((u32) index) <= 0xFF)
    {
      u32 off = (((u32) index) >> 5) * 4;
      *(u32 *)(base + off) |= 1 << (index & 0x1F);
    }
    *((u16 *) (base + 0x920)) += 1;
    ((NodeEnt *) node)->id = id;
    ((NodeEnt *) node)->mode = mode;
    ((NodeEnt *) node)->active = 1;
    ctr = (u16 *) (base + 0x922);
    value = *ctr + 1;
    mask = 0xFFFF;
    if (value > mask)
      value = 1;
    ((NodeEnt *) node)->serial = value;
    *ctr = value;
    t = index << 24;
    u = (((NodeEnt *) node)->serial & mask) << 8;
    result = (t >> 24) | u;
  }
  else
  {
    TilePaletteManager_Unresolved_080080A8(pool, idv, mode);
    goto zero;
  }
  goto done;
  zero:
  result = 0;
  done:
  return result;
}
