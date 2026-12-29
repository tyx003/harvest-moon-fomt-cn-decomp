/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 D_08118CB0;
extern i32 D_08118CCC;
extern u8 D_080FFA20[];
extern u8 D_080FFA28[];
i32 func_0800F1E4(void *);
i32 func_0800F238(void *);
u8 func_0800DF90(void *);
i32 func_0800DDE4(void *);
i32 func_0800F07C(void *);
i32 func_0800F0C8(void *);
void *func_0800B82C(void *, i32);
u32 *func_0800FCBC(void *, i32);
u8 *func_080CAB0C(void *);
u8 *func_080CAAF8(void *, i32);
u8 *func_080CBF1C(void *, i32);
i32 func_080CD994(void *, i32, i32);
void func_08050B54(void *, i32, i32, i32);
void func_08050BBC(void *, i32, void *, void *, i32, i32, i32);
void SoundManager_PlaySongById(void *, i32);
inline static void ShowQuestion(u8 *o, i32 z, i32 state)
{
  func_08050BBC(o + 0x80, D_08118CB0, D_080FFA20, D_080FFA28, z, z, z);
  *((i32 *) (((u8 *) o) + 0x108)) = state;
}

inline static u8 IsSlotEmpty(u8 *p)
{
  i32 x;
  x = 0;
  if ((!(*((i32 *) (((u8 *) p) + 4)))) || (!(*((i32 *) (((u8 *) p) + 8)))))
    x = 1;
  return x;
}

inline static void *PutArticleByte(i32 value, void *p)
{
  *((u8 *) p) = value;
  return p;
}

/* func_0808B5A0: item screen's "throw away" command for selection id.
 * ids 0..8 pick tool/equipment list entries (o+0x78) which are never
 * discardable; id 9 is the item held in the hands (o+0x100); ids 10+ pick
 * rucksack slots (o+0x7C/o+0x104) via func_080CD994's index mapping. An empty
 * selection does nothing. Protected items (func_0800DF90 false on their
 * Article byte) get the "can't throw away" message, dialog state 2 and the
 * deny jingle; anything else gets the throw-away question dialog, state 1. */
void func_0808B5A0(u8 *o, i32 id)
{
  struct
  {
    u32 rec;
    u8 tags[3];
  } local;
  int cantThrow;
  u8 *slot;
  i32 kind;
  i32 hasId;
  u8 discardable;
  u8 *list;
  if (id <= 8)
  {
    if (id == 0)
    {
      slot = func_080CAB0C(*((void **) (((u8 *) o) + 0x78)));
    }
    else
    {
      list = *((u8 **) (((u8 *) o) + 0x78));
      slot = func_080CAAF8(list, func_080CD994(o, id, 0));
    }
    if (IsSlotEmpty(slot))
    {
      return;
    }
    func_08050B54(o + 0x80, D_08118CCC, 0, 0);
    *((i32 *) (((u8 *) o) + 0x108)) = 2;
    SoundManager_PlaySongById(o + 0xc, 199);
    return;
  }
  if (id == 9)
  {
    if ((u8) func_0800F170(*((void **) (((u8 *) o) + 0x100))))
    {
      return;
    }
    kind = func_0800F1E4(*((void **) (((u8 *) o) + 0x100)));
    if (kind == 0)
    {
      goto showOne;
    }
    if (kind == 1)
    {
      discardable = func_0800DF90(PutArticleByte(func_0800F238(*((void **) (((u8 *) o) + 0x100))), &local.tags[0])) ^ 1;
      if (discardable == 0)
      {
        func_08050BBC(o + 0x80, D_08118CB0, D_080FFA20, D_080FFA28, discardable, discardable, discardable);
        *((i32 *) (((u8 *) o) + 0x108)) = kind;
        return;
      }
    }
    goto bad;
  }
  list = *((u8 **) (((u8 *) o) + 0x7c));
  slot = func_080CBF1C(list, func_080CD994(o, id, 0));
  if ((kind = IsSlotEmpty(slot)) != 0)
  {
    return;
  }
  list = *((u8 **) (((u8 *) o) + 0x104));
  local.rec = *func_0800FCBC(list, func_080CD994(o, id, 0));
  hasId = func_0800F07C(&local.rec);
  if (hasId == 1)
  {
    cantThrow = func_0800DF90(PutArticleByte(func_0800F0C8(&local.rec), &local.tags[1])) ^ 1;
    if ((u8) cantThrow)
    {
      bad:
      func_08050B54(o + 0x80, D_08118CCC, 0, 0);

      *((i32 *) (((u8 *) o) + 0x108)) = 2;
      SoundManager_PlaySongById(o + 0xc, 199);
      return;
    }
    func_08050BBC(o + 0x80, D_08118CB0, D_080FFA20, D_080FFA28, kind, kind, kind);
 do { *((i32 *) (((u8 *) o) + 0x108)) = hasId; } while (0);
    return;
  }
  showOne:
  func_08050BBC(o + 0x80, D_08118CB0, D_080FFA20, D_080FFA28, kind, kind, kind);

  *((i32 *) (((u8 *) o) + 0x108)) = 1;
}
