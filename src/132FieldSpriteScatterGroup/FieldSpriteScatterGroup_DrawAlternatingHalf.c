/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
// WVFX_TC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/tc_longcall
/* 0x0803B0FC (US sub_0803B37C, 236 B): fresh port of US src/sub_0803B37C.c.
 * sub_030004DC is an IWRAM function (0x030004DC) and must be called through
 * __attribute__((long_call)); this source therefore selects the patched agbcc
 * variant installed at work/tc_longcall via the WVFX_TC directive above. */
#include "prelude.h"

#define FieldSpriteScatterGroup_DrawAlternatingHalf func_0803B0FC
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void sub_030004DC(i32, i32, i32, i32, i32, void *, void *, i32, void *) __attribute__((long_call));
typedef struct VT3B37C
{
  u8 pad[0x18];
  i32 (*f18)(void *);
  i32 (*f1C)(void *);
} VT3B37C;
typedef struct Rec3B37C
{
  u32 frames;
  u32 unk4;
  u16 idx;
  u8 pad[0x12 - 0xA];
  i16 x;
  u8 pad2[2];
  i16 y;
  u8 pad3[0x1C - 0x18];
} Rec3B37C;
i32 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
static inline u8 *inline_fn(u8 *arg0, int arg1)
{
  return arg0 + arg1;
}

void FieldSpriteScatterGroup_DrawAlternatingHalf(u8 *arg0, i32 arg1)
{
  u32 n;
  u32 half;
  u32 start;
  u32 end;
  i32 sx;
  i32 sy;
  u8 *ents;
  u8 *d0;
  u32 i;
  Rec3B37C *r;
  n = *((u32 *) (arg0 + 0xE8));
  half = n >> 1;
  switch (arg0[0xE6])
  {
    case 0:

    default:
      start = 0;
      end = half;
      arg0[0xE6] = 1;
      break;
      start = 0;

    case 1:
      start = half;
      end = n;
      arg0[0xE6] = 0;
      break;

  }

  {
    void *o = *((void **) arg0);
    sx = (*((VT3B37C **) o))->f18(o);
  }
  {
    void *o = *((void **) arg0);
    sy = (*((VT3B37C **) o))->f1C(o);
  }
  for (i = start; i < end; )
  {
    ents = arg0 + 4;
    r = ((Rec3B37C *) inline_fn(arg0, 0xF0)) + i;
    {
      u16 v = *((u16 *) (r->frames + (r->idx << 2)));
      i32 x = (((r->x - sx) + 8) & 0xFF) - 8;
      i32 y = (((r->y - sy) + 8) & 0xFF) - 8;
      u8 *p = ents + ((v * 40) + 4);
      u8 *q = p + 0x20;
      i32 ret = TilePaletteManager_TilePool_ResolveHandle(q, *((u32 *) (q + 4)));
      void *o;
      do { do { do { do { do { do { do { o = *((void **) arg0); } while (0); } while (0); } while (0); } while (0); } while (0); } while (0); } while (0);
      {
        d0 = arg0 + 0xD0;
        sub_030004DC(arg1, x, y, 0x55, 0, p, o, ret, d0);
      }
      do { do { do { i++; } while (0); } while (0); } while (0);
    }
  }

}
