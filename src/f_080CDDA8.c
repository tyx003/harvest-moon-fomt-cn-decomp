/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct { i16 a; i32 b; i32 c; i32 d; } DmaEntry;
typedef struct { DmaEntry *begin; DmaEntry *end; i32 pad; DmaEntry *cap; } DmaQueue;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
inline static const u32 *LargerOf(const u32 *a, const u32 *b)
{
  if ((*a) < (*b)) return b;
  return a;
}
inline static void *QueueAlloc(u32 bytes)
{
  void *p = func_080CFA7C(bytes);
  if (!p) p = func_080D3378(bytes);
  return p;
}
inline static DmaEntry *AllocEntries(u32 n) { return (n) ? ((DmaEntry *) QueueAlloc(n * 16)) : (0); }
inline static DmaEntry *CopyEntries(DmaEntry *first, DmaEntry *last, DmaEntry *result)
{
  for (; first != last; first++, result++) if (result) *result = *first;
  return result;
}
inline static DmaEntry *FillEntries(u32 n, DmaEntry *first, const DmaEntry *x)
{
  for (; n != 0; n--, first++) if (first) *first = *x;
  return first;
}
inline static void DestroyEntries(DmaEntry *first, DmaEntry *last)
{
  for (; first != last; first++) { }
}
inline static void FreeEntries(DmaEntry *p) { if (p) func_080CFAE4(p); }
inline static void InsertEntries(DmaQueue *v, DmaEntry *pos, u32 n, const DmaEntry *x)
{
  u32 old_size = v->end - v->begin;
  u32 len = old_size + (*LargerOf(&old_size, &n));
  DmaEntry *new_start = AllocEntries(len);
  DmaEntry *new_finish;
  new_finish = new_start;
  new_finish = CopyEntries(v->begin, pos, new_finish);
  if (n == 1)
  {
    if (new_finish) *new_finish = *x;
    new_finish++;
  }
  else
    new_finish = FillEntries(n, new_finish, x);
  {
    DmaEntry *l = v->end;
    DestroyEntries(v->begin, l);
  }
  FreeEntries(v->begin);
  {
    DmaEntry *ec = new_start + len;
    v->begin = new_start;
    v->end = new_finish;
    v->cap = ec;
  }
}
inline static void QueuePushBack(DmaQueue *v, const DmaEntry *x)
{
  if (v->end != v->cap)
  {
    if (v->end) *v->end = *x;
    v->end++;
  }
  else
    InsertEntries(v, v->end, 1, x);
}
extern DmaQueue *SceneContext_GetTransferQueue(i32);
static inline DmaEntry *MakeDmaEntry(DmaEntry *e, i32 a, i32 b, i32 c) { DmaTransfer_BuildCopyDescriptor(e, a, b, c); return e; }
extern i32 TilePaletteManager_PalettePool_HandleToIndex(i32, u32);
extern void func_080CDD20(void *, i32, i32, i32, i32, i32);
extern void func_080CDC90(void *, i32, i32, i32, i32, i32, i32);

/* Queues a resource palette DMA into the message-window palette slot and
 * lays out three window graphic records. */
void func_080CDDA8(u8 *p)
{
  int zero;
  u8 *unusedA;
  DmaEntry *unusedB;
  struct FrameResult
  {
    i32 pad[4];
    struct
    {
      i32 src;
      u16 count;
      u16 pad2;
      i32 tail[2];
    } info;
  } frame;
  DmaEntry dmaEntry;
  DmaQueue *queue;
  i32 dmaSrc;
  i32 paletteSlot;
  int unusedC;
  u16 dmaCount;
  u8 *paletteQuery;
  void **resource;
  void (*unusedD)(void *, void *, u16);
  u8 *resourceDesc;
  u8 *unusedE;
  i32 *srcPtr;
  int paletteAddr;
  int unusedF;
  void (**unusedG)(void *, void *, u16);
  u8 *unusedH;
  struct
  {
    i32 src;
    u16 count;
    u16 pad2;
    i32 tail[2];
  } *info;
  u32 keyIndex;
  int off84, off86, off4c, off4e, offbc;
  resourceDesc = p + 0x50;
  resource = *((void ***) resourceDesc);
  off84 = 0x84; off86 = 0x86; off4c = 0x4c; off4e = 0x4e; offbc = 0xbc;
  { u8 *vt = *((u8 **) resource); u8 *arr; keyIndex = *(u16 *)(resourceDesc + 12); keyIndex *= 4; arr = *(u8 **)(p + 0x54);
  frame = (*(struct FrameResult (**)(void *, u16))(vt + 16))(resource, *(u16 *)(arr + keyIndex)); }
  queue = SceneContext_GetTransferQueue(*((i32 *) p));
  info = (void *)&frame.info;
  dmaSrc = info->src;
  paletteQuery = p + 0x14;
  paletteSlot = TilePaletteManager_PalettePool_HandleToIndex((i32) paletteQuery, *((i32 *) (paletteQuery + 4)));
  srcPtr = &(*info).src;
  {
    i32 test = *srcPtr;
    dmaCount = 0;
    if (test)
    {
      dmaCount = (*info).count;
    }
  }
  {
    DmaQueue *queueRef = queue;
    paletteAddr = (paletteSlot << 5) + (MEM_PALETTE + 0x200);
    QueuePushBack(queueRef, MakeDmaEntry(&dmaEntry, dmaSrc, paletteAddr, dmaCount));
  }
  zero = 0;
  *((u16 *) (p + off4c)) = 232;
  *((u16 *) (p + off4e)) = 40;
  *((u16 *) (p + off84)) = 232;
  *((u16 *) (p + off86)) = 80;
  func_080CDD20(p, (*((i32 *) (p + offbc))) + 1, (MEM_VRAM + 0xF0F6), 32, zero, 32);
  func_080CDC90(p, (MEM_VRAM + 0xF0F8), 45, 1, 1, zero, 32);
  func_080CDD20(p, 8, (MEM_VRAM + 0xF0FA), 32, zero, 32);
}
