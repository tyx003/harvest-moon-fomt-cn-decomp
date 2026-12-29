/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080CA48C(void*,i32,u16,u32);
void func_080CA528(void*,i32,u16,u32);
typedef struct
{
  u32 zero;
  i32 src;
  i32 dst;
  u32 ctrl;
} DmaTransfer;
typedef struct
{
  DmaTransfer *begin;
  DmaTransfer *end;
  i32 pad;
  DmaTransfer *cap;
} TransferQueue;
extern u32 D_08118A48[];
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

static inline void Make(DmaTransfer *c, i32 s, i32 d, i32 n){ DmaTransfer_BuildCopyDescriptor(c, s, d, n); }
/* DrawItemSlotEntry: draws one slot of the item-grid UI. Resolves the item's
 * graphics from the resource table into a {count, tiles, palette} record (also
 * cached per entry at renderer+0x218+entryIndex*12), looks up where the icon is
 * loaded via the entry's resource handles (OBJ tile slot / OBJ palette slot from
 * the 03000408 / 03000404 pools), queues DMA copies of the 4 icon tiles and the
 * palette into OBJ VRAM (0x06010000+slot*32) / OBJ palette RAM (0x05000200+slot*32),
 * writes the slot's 2x1-tile backdrop (tiles 84-85, palette 0) into the BG tilemap
 * at D_08118A48[entryIndex] (byte0 column+15, byte1 row), and
 * queues the quantity digits (base tile 32) one tile to the right when >1. */
void func_080CBF38(u8 *renderer, i32 entryIndex, i32 resourceTable, u16 itemId, u32 quantity)
{
  i32 record[3];
  DmaTransfer transfer;
  u32 slotPosition;
  u32 column;
  u32 packedPosition;
  TransferQueue *queue2;
  u8 *positionBytes;
  i32 tileSlot;
  i32 paletteSlot;
  u8 *handleEntry;
  TransferQueue *queue;
  i32 entryOffset,dmaSource;
  func_080CA48C(record,resourceTable,itemId,quantity);
  func_080CA528((renderer + (entryIndex * 12)) + 0x218,resourceTable,itemId,quantity);
  entryOffset = entryIndex * 8;
  handleEntry = (u8 *) (entryOffset + ((i32) renderer));
  handleEntry += 0x2AC;
  tileSlot = TilePaletteManager_TilePool_ResolveHandle(handleEntry, *((i32 *) (handleEntry + 4)));
  entryOffset += (i32) renderer;
  entryOffset += 0x2EC;
  handleEntry = (u8 *) entryOffset;
  paletteSlot = TilePaletteManager_PalettePool_HandleToIndex(handleEntry, *((i32 *) (handleEntry + 4)));
  packedPosition = *((u32 *) (((u8 *) D_08118A48) + (entryIndex << 2)));
  column = (u8) (packedPosition + 15);
  slotPosition = (packedPosition & 0xFFFFFF00) | column;
  dmaSource=record[1];
  queue = *((TransferQueue **) (renderer + 0x278));
  Make(&transfer, dmaSource, (tileSlot << 5) + (MEM_VRAM + 0x10000), 128);
  {DmaTransfer *cp = &transfer; QueueTransfer(queue, cp);}
  dmaSource=record[2];
  queue = *((TransferQueue **) (renderer + 0x278));
  queue2 = queue;
  Make(&transfer, dmaSource, (paletteSlot << 5) + (MEM_PALETTE + 0x200), 32);
  {DmaTransfer *cp = &transfer; QueueTransfer(queue2, cp);}
  positionBytes = (u8 *) (&slotPosition);
  func_080CA670(renderer, TilemapAddress(positionBytes, (MEM_VRAM + 0xF080)), 84, 2, 1, 0, 32);
  if (quantity > 1)
  {
    func_080CA6FC(renderer, quantity, TilemapAddress(positionBytes, (MEM_VRAM + 0xF082)), 32, 0, 32);
  }
}
