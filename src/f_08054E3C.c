/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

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
extern i32 ResolveTileSlot(void *, i32);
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

extern Vec *SceneContext_GetTransferQueue(void *);
static inline Elem *MakeUp(Elem *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}

/* func_08054E3C: repaints the surface strip of the dig-minigame tile
 * buffer (rows 6..17 of the 32-tile-wide map at scene+0x1D5A) for the given
 * wall level and queues it to VRAM 0x0600F000 (0x500 bytes). Rows above the
 * level get the 0x3046/0x3047 tile pair (25 level units per row, walking up
 * from row 17), the level row and the one below get the edge pairs
 * 0x304A/0x304B and 0x3048/0x3049, and rows 6..level-2 the plain 0x3044/0x3045
 * pair. The resulting surface height in pixels ((row*8)+8) is stored at
 * scene+0x22DC for the gameplay logic (scene main func_08052714). */
void func_08054E3C(u8 *scene, i32 level)
{
  Elem e;
  Vec *v;
  i32 row;
  u16 *tiles;
  u8 *colA;
  u8 *colB;
  i32 rowOff;
  u32 height; i32 base;
  u16 tile0A = 0x304A;
  u16 tile0B = 0x304B;
  u16 tile1A = 0x3048;
  u16 tile1B = 0x3049;
  row = 17;
  if (level > 0)
  {
    u16 topTileA = 0x3046;
    u16 topTileB = 0x3047;
 do { tiles = (u16 *) (scene + 0x219E); } while (0);
    do
    {
      tiles[0] = topTileA;
      tiles[1] = topTileB;
      level -= 25;
      tiles -= 32;
      row--;
    }
    while (level > 0);
  }
  height = (row * 8) + 8;
  {
    u8 *h;
    h = scene + 0x22DC;
    *h = height;
  }
  rowOff = row << 6;
  base = 0x1D5E + (((u32)row << 1) & 1); colA = scene + base;
  *((u16 *) (colA + rowOff)) = tile0A;
  colB = scene + 0x1D60;
  *((u16 *) (colB + rowOff)) = tile0B;
  row--;
  *((u16 *) (colA + (row << 6))) = tile1A;
  *((u16 *) (colB + (row << 6))) = tile1B;
  row--;
  if (row > 5)
  {
    u16 fillTileA = 0x3044;
    u16 fillTileB = 0x3045;
    {u32 kk=(row * 64) + base; tiles = (u16 *) (kk + ((u32) scene));}
    do
    {
      tiles[0] = fillTileA;
      tiles[1] = fillTileB;
      tiles -= 32;
      row--;
    }
    while (row > 5);
  }
  v = SceneContext_GetTransferQueue(scene);
  PushBack(v, MakeUp(&e, (i32) (scene + 0x1D5A), (MEM_VRAM + 0xF000), 0x500));
}
