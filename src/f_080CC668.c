/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct 
{
  i16 a;
  i32 b;
  i32 c;
  i32 d;
} Elem;
typedef struct 
{
  Elem *begin;
  Elem *end;
  i32 pad;
  Elem *cap;
} Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
inline static const u32 *Max(const u32 *a, const u32 *b)
{
  if ((*a) < (*b))
  {
    return b;
  }
  return a;
}

inline static void *Allocate(u32 bytes)
{
  void *p = func_080CFA7C(bytes);
  if (p == 0)
  {
    p = func_080D3378(bytes);
  }
  return p;
}

inline static Elem *AllocElems(u32 n)
{
  return (n != 0) ? ((Elem *) Allocate(n * 16)) : (0);
}

inline static Elem *UCopy(Elem *first, Elem *last, Elem *result)
{
  for (; first != last; first++, result++)
  {
    if (result != 0)
    {
      *result = *first;
    }
  }

  return result;
}

inline static Elem *UFillN(u32 n, Elem *first, const Elem *x)
{
  for (; n != 0; n--, first++)
  {
    if (first != 0)
    {
      *first = *x;
    }
  }

  return first;
}

inline static void Destroy(Elem *first, Elem *last)
{
  for (; first != last; first++)
  {
  }

}

inline static void Deallocate(Elem *p)
{
  if (p != 0)
  {
    func_080CFAE4(p);
  }
}

inline static void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x)
{
  u32 old_size = v->end - v->begin;
  u32 len = old_size + (*Max(&old_size, &n));
  Elem *new_start = AllocElems(len);
  Elem *new_finish;
  new_finish = new_start;
  new_finish = UCopy(v->begin, pos, new_finish);
  if (n == 1)
  {
    if (new_finish != 0)
    {
      *new_finish = *x;
    }
    new_finish++;
  }
  else
  {
    new_finish = UFillN(n, new_finish, x);
  }
  {
    Elem *l = v->end;
    Destroy(v->begin, l);
  }
  Deallocate(v->begin);
  {
    Elem *ec = new_start + len;
    v->begin = new_start;
    v->end = new_finish;
    v->cap = ec;
  }
}

inline static void PushBack(Vec *v, const Elem *x)
{
  if (v->end != v->cap)
  {
    if (v->end != 0)
    {
      *v->end = *x;
    }
    v->end++;
  }
  else
  {
    FillInsert(v, v->end, 1, x);
  }
}

extern void func_080CA528(void *, i32, u16);
extern i32 func_080CA524(i32 *);
extern void func_080CA670(void *, i32, u16, i32, i32, i32, i32);
extern void func_080CA6FC(void *, i32, i32, u16, i32, i32);
extern u32 D_08118A44;
inline static i32 getSrc(u8 *q)
{
  return *((i32 *) (q + 8));
}

extern i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
inline static i32 TileDest(u8 *pairp, i32 base)
{
  i32 row;
  i32 col;
  row = pairp[1] * 64;
  col = pairp[0] * 2;
  col += base;
  return row + col;
}

/* Queues the DMA copies that load a sprite's OBJ tiles and palette into VRAM,
 * then writes its tile map entries (count of them) at the tile position in
 * D_08118A44. */
void func_080CC668(u8 *obj, i32 index, u16 flags, u32 count)
{
  Elem req;
  Vec *queue;
  u8 *state;
  u8 *q;
  u32 tile_xy;
  u8 *tile_xy_p;
  i32 vram_dst;
  i32 gfx_src;
  i32 row;
  unsigned long long row_bytes;
  i32 col;
  i32 tile_index;
  i32 pal_index;
  i32 t;
  int tile_shift;
  u32 *pos_ptr;
  u32 pos_lo;
  state = obj + 0x280;
  func_080CA528(state, index, flags);
  q = obj + 0x29C;
  tile_index = TilePaletteManager_TilePool_ResolveHandle(q, *((i32 *) (q + 4)));
  q = obj + 0x2A4;
  pal_index = TilePaletteManager_PalettePool_HandleToIndex(q, *((i32 *) (q + 4)));
  gfx_src = *((i32 *) (state + 4));
  queue = *((Vec **) (obj + 0x278));
  tile_shift = 5;
  DmaTransfer_BuildCopyDescriptor(&req, gfx_src, (tile_index << tile_shift) + (MEM_VRAM + 0x10000), 128);
  PushBack(queue, &req);
  gfx_src = getSrc(obj + 0x280);
  queue = *((Vec **) (obj + 0x278));
  DmaTransfer_BuildCopyDescriptor(&req, gfx_src, (pal_index << tile_shift) + (MEM_PALETTE + 0x200), 32);
  PushBack(queue, &req);
  t = D_08118A44;
  pos_lo = (u8) (t + 15);
  tile_xy = (t & 0xFFFFFF00) | pos_lo;
  tile_xy_p = (u8 *) (pos_ptr = &tile_xy);
  vram_dst = TileDest(tile_xy_p, (MEM_VRAM + 0xF080));
  func_080CA670(obj, vram_dst, 84, 2, 1, 0, 32);
  if (count > 1)
  {
    vram_dst = TileDest(tile_xy_p, (MEM_VRAM + 0xF082));
    func_080CA6FC(obj, count, vram_dst, row_bytes = 32, 0, 32);
  }
}
