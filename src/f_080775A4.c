/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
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
} DmaTransfer;
typedef struct
{
  DmaTransfer *begin;
  DmaTransfer *end;
  i32 pad;
  DmaTransfer *cap;
} TransferQueue;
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

inline static DmaTransfer *AllocElems(u32 n)
{
  return (n != 0) ? ((DmaTransfer *) Allocate(n * 16)) : (0);
}

inline static DmaTransfer *UCopy(DmaTransfer *first, DmaTransfer *last, DmaTransfer *result)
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

inline static DmaTransfer *UFillN(u32 n, DmaTransfer *first, const DmaTransfer *x)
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

inline static void Destroy(DmaTransfer *first, DmaTransfer *last)
{
  for (; first != last; first++)
  {
  }

}

inline static void Deallocate(DmaTransfer *p)
{
  if (p != 0)
  {
    func_080CFAE4(p);
  }
}

inline static void FillInsert(TransferQueue *v, DmaTransfer *pos, u32 n, const DmaTransfer *x)
{
  u32 old_size = v->end - v->begin;
  u32 len = old_size + (*Max(&old_size, &n));
  DmaTransfer *new_start = AllocElems(len);
  DmaTransfer *new_finish;
  new_finish = new_start;
  new_finish = UCopy(((volatile TransferQueue *) v)->begin, pos, new_finish);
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
    DmaTransfer *l = v->end;
    Destroy(v->begin, l);
  }
  Deallocate(v->begin);
  {
    DmaTransfer *ec = new_start + len;
    v->begin = new_start;
    v->end = new_finish;
    v->cap = ec;
  }
}

inline static void PushBack(TransferQueue *v, const DmaTransfer *x)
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

extern void *SceneContext_GetTransferQueue(void *);
extern void func_0804E780(u32, void *, i32, i32, void *, i32, i32);
extern void func_0807A2B0(void *, i32, void *);
extern i32 *D_081082E4[];
typedef struct
{
  u16 x;
  u16 y;
} Size;
typedef struct
{
  u8 pad[0x858];
  i16 ids[256];
} Obj;
inline static Size *MakeSize(Size *p, u16 x, u16 y)
{
  p->x = x;
  p->y = y;
  return p;
}

inline static void QueueDma(DmaTransfer *e, void *src, i32 dest)
{
  DmaTransfer_BuildCopyDescriptor(e, (i32) src, dest, 0x700);
}

typedef struct
{
  u8 pad[0x71c];
  i32 index;
  u8 gap[8];
  u8 active;
  u8 gap2[3];
  u8 **strings;
} TextWindow;
/* Draw the message at strings[index] centred in a 28x2-tile window, clear the window
 * first, advance the index, then queue the scratch buffer as a VRAM tile DMA. */
void func_080775A4(u8 *window)
{
  void *queuePtr;
  int renderMode;
  u8 lineText[33];
  DmaTransfer transfer;
  Size clearSize;
  Size textSize;
  i32 tileBank;
  int renderOffset;
  i32 length;
  i32 i;
  i32 center;
  int unused;
  u8 **entry;
  u8 *text;
  TransferQueue *queue;
  tileBank = ((*((i32 *) (((u8 *) window) + 0x71c))) + 11) & 15;
  func_0804E5C8(*((u32 *) MakeSize(&clearSize, 28, 2)), window + 0x14, 0);
  if (window[0x728])
  {
    {
      i32 index;
      u8 **strings;
      index = *((i32 *) (((u8 *) window) + 0x71c));
 if (0) { }
      strings = ((TextWindow *) window)->strings;
      entry = (u8 **) (((index << 1) << 1) + ((u32) strings));
    }
    if (*entry)
    {
for (i = 0; i <= 30; i++) lineText[i] = 32; lineText[32] = 0;

      length = window[0x728] * 0;
      {
        i32 index;
        u8 **strings;
        index = *((i32 *) (((u8 *) window) + 0x71c));
        strings = ((TextWindow *) window)->strings;
        if (((!tileBank) && (!tileBank)) && (!tileBank))
        {
        }
        text = strings[index];
      }
      while (text[length] & 0xFF)
      {
        length++;
      }

      unused = 2;
      if (length > 0)
      {
        center = (28 - length) >> 1;
        for (i = 0; i < length; i++)
        {
          lineText[center + i] = ((u8 **) ((TextWindow *) window)->strings)[*((i32 *) (((u8 *) window) + 0x71c))][i];
        }

      }
      renderOffset = 0; renderMode = 1;
      ;
      func_0804E780(*((u32 *) MakeSize(&textSize, 28, 2)), window + 0x14, 0, renderOffset, lineText, 0, renderMode);
    }
    else
    {
      window[0x728] = 0;
    }
  }
  (*((i32 *) (((u8 *) window) + 0x71c)))++;
  {
    DmaTransfer *rp;
    TransferQueue *t = queuePtr = SceneContext_GetTransferQueue(window);
    u8 *src = window + 0x14;
    queue = t;
    QueueDma(&transfer, src, (tileBank * 0x700) + (MEM_VRAM + 0xC00));
    rp = &transfer;
    PushBack(queue, rp);
  }
}
