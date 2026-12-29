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
} DmaTransfer;
typedef struct 
{
  DmaTransfer *begin;
  DmaTransfer *end;
  i32 pad;
  DmaTransfer *cap;
} TransferQueue;
extern u32 D_08118A48[];
void func_080CA5B0(void *, i32, i32, u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
void DmaTransfer_BuildCopyDescriptor(DmaTransfer *, i32, i32, i32);
void *func_080CFA7C(i32);
void *func_080D3378(i32);
void func_080CFAE4(void *);
void func_080CA670(void *, i32, i32, i32, i32, i32, i32);
void func_080CA6FC(void *, u32, i32, i32, i32, i32);
inline static const u32 *LargerCount(const u32 *a, const u32 *b)
{
  if ((*a) < (*b))
    return b;
  return a;
}

inline static void *AllocateTransferStorage(u32 bytes)
{
  void *p = func_080CFA7C(bytes);
  if (!p)
    p = func_080D3378(bytes);
  return p;
}

inline static DmaTransfer *AllocateTransfers(u32 n)
{
  return (n != 0) ? ((DmaTransfer *) AllocateTransferStorage(n * 16)) : (0);
}

inline static DmaTransfer *CopyTransfers(DmaTransfer *first, DmaTransfer *last, DmaTransfer *result)
{
  for (; first != last; first++, result++)
  {
    if (result != 0)
      *result = *first;
  }

  return result;
}

inline static DmaTransfer *FillTransfers(u32 n, DmaTransfer *first, const DmaTransfer *x)
{
  for (; n != 0; n--, first++)
  {
    if (first != 0)
      *first = *x;
  }

  return first;
}

inline static void DestroyTransfers(DmaTransfer *first, DmaTransfer *last)
{
  for (; first != last; first++)
  {
  }

}

inline static void FreeTransferStorage(DmaTransfer *p)
{
  if (p != 0)
    func_080CFAE4(p);
}

inline static void GrowAndInsertTransfers(TransferQueue *v, DmaTransfer *pos, u32 n, const DmaTransfer *x)
{
  u32 old_size = v->end - v->begin;
  u32 len = old_size + (*LargerCount(&old_size, &n));
  DmaTransfer *new_start = AllocateTransfers(len);
  DmaTransfer *new_finish;
  new_finish = new_start;
  new_finish = CopyTransfers(v->begin, pos, new_finish);
  if (n == 1)
  {
    if (new_finish != 0)
      *new_finish = *x;
    new_finish++;
  }
  else
  {
    new_finish = FillTransfers(n, new_finish, x);
  }
  {
    DmaTransfer *l = v->end;
    DestroyTransfers(v->begin, l);
  }
  FreeTransferStorage(v->begin);
  {
    DmaTransfer *ec = new_start + len;
    v->begin = new_start;
    v->end = new_finish;
    v->cap = ec;
  }
}

inline static void QueueTransfer(TransferQueue *v, const DmaTransfer *x)
{
  if (v->end != v->cap)
  {
    if (v->end != 0)
      *v->end = *x;
    v->end++;
  }
  else
    GrowAndInsertTransfers(v, v->end, 1, x);
}

inline static i32 TilemapAddress(u8 *pairp, i32 base)
{
  i32 row;
  i32 col;
  row = pairp[1] * 64;
  col = pairp[0] * 2;
  col += base;
  return row + col;
}

/* Queues tile and palette transfers, then draws an item entry on the tilemap. */
void func_080CC250(u8 *renderer, i32 entryIndex, i32 tileSource, i32 paletteSource, u32 quantity)
{
  DmaTransfer transfer;
  u32 tilePosition;
  u32 lowByte;
  u32 tableValue;
  TransferQueue *queueCopy;
  u8 *positionBytes;
  i32 tileSlot;
  i32 paletteSlot;
  u8 *handleSlot;
  TransferQueue *queue;
  i32 slotOffset;
  func_080CA5B0((renderer + (entryIndex * 12)) + 0x218, tileSource, paletteSource, quantity);
  slotOffset = entryIndex * 8;
  handleSlot = (u8 *) (slotOffset + ((i32) renderer));
  handleSlot += 0x2AC;
  tileSlot = TilePaletteManager_TilePool_ResolveHandle(handleSlot, *((i32 *) (handleSlot + 4)));
  slotOffset += (i32) renderer;
  slotOffset += 0x2EC;
  handleSlot = (u8 *) slotOffset;
  paletteSlot = TilePaletteManager_PalettePool_HandleToIndex(handleSlot, *((i32 *) (handleSlot + 4)));
  tableValue = *((u32 *) (((u8 *) D_08118A48) + (entryIndex << 2)));
  lowByte = (u8) (tableValue + 15);
  tilePosition = (tableValue & 0xFFFFFF00) | lowByte;
  queue = *((TransferQueue **) (renderer + 0x278));
  DmaTransfer_BuildCopyDescriptor(&transfer, tileSource, (tileSlot << 5) + (MEM_VRAM + 0x10000), 128);
  QueueTransfer(queue, &transfer);
  queue = *((TransferQueue **) (renderer + 0x278));
  queueCopy = queue;
  DmaTransfer_BuildCopyDescriptor(&transfer, paletteSource, (paletteSlot << 5) + (MEM_PALETTE + 0x200), 32);
  QueueTransfer(queueCopy, &transfer);
  positionBytes = (u8 *) (&tilePosition);
  func_080CA670(renderer, TilemapAddress(positionBytes, (MEM_VRAM + 0xF080)), 84, 2, 1, 0, 32);
  if (quantity > 1)
  {
    func_080CA6FC(renderer, quantity, TilemapAddress(positionBytes, (MEM_VRAM + 0xF082)), 32, 0, 32);
  }
}
