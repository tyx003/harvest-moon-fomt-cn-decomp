/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Item-selection feedback handler: depending on the selected id, fetches the
 * selected record (id 0: record pointer at +0xFC; ids 1-8: rucksack item via
 * the containers at +0x78/+0x100; ids 9+: 2-byte record copied from the list
 * at +0x104, entry from +0x7C), validates it through the tag byte set by
 * SetTag (func_0800DF90), and then either shows the confirm banner
 * (D_08118CB0, state 3) or, on a failed check or empty entry, the error
 * banner (D_08118CCC, state 4, song 199). */
extern i32 D_08118CB0;
extern i32 D_08118CCC;
extern u8 D_080FFA94[];
extern u8 D_080FFA9C[];
i32 func_0800F1E4(void *);
i32 func_0800F238(void *);
i32 func_0800DF90(void *);
i32 func_0800E038(void *);
i32 func_0800F07C(void *);
i32 func_0800F0C8(void *);
void *func_0800BA80(void *, i32);
u32 *func_0800FCBC(void *, i32);
void *func_080CAAF8(void *, i32);
void *func_080CBF1C(void *, i32);
i32 func_080CD994(void *, i32, i32);
void func_080D314C(void *, void *, i32);
void func_08050B54(void *, i32, i32, i32);
void func_08050BBC(void *, i32, void *, void *, i32, i32, i32);
void SoundManager_PlaySongById(void *, i32);
inline static void ShowBanner(u8 *o, i32 z)
{
  func_08050BBC(o + 0x80, D_08118CB0, D_080FFA94, D_080FFA9C, z, z, z);
  *((i32 *) (((u8 *) o) + 0x108)) = 3;
}

inline static i32 IsEntryEmpty(u8 *p)
{
  i32 x;
  x = 0;
  if ((!(*((i32 *) (((u8 *) p) + 4)))) || (!(*((i32 *) (((u8 *) p) + 8)))))
    x = 1;
  return x;
}

inline static void *SetTag(void *p, i32 value)
{
  *((u8 *) p) = value;
  return p;
}
static inline u8 *asBytes(u8 *arg0)
{
  return (u8 *) arg0;
}

void func_0808DF84(u8 *o, i32 id)
{
  long long index;
  struct 
  {
    u32 rec;
    u8 tags[3];
  } scratch;
  void *src;
  u8 *entry;
  i32 emptyFlag;
  i32 kind;
  u8 fail;
  if (id == 0)
  {
    if ((u8) func_0800F170(*((void **) (asBytes(o) + 0xfc))))
    {
      return;
    }
    kind = func_0800F1E4(*((void **) (asBytes(o) + 0xfc)));
    switch (kind)
    {
      case 0:
        ShowBanner(o, id);
        return;

      case 1:
      {
        u8 flag;
        flag = func_0800DF90(SetTag(&scratch.tags[0], func_0800F238(*((void **) (((u8 *) o) + 0xfc))))) ^ 1;
        if (flag)
        {
          goto fail;
        }
      }
        if (0)
      {
        goto fail;
      }
        ShowBanner(o, id);
        return;

      default:
        goto fail;

    }

  }
  else
    if (id <= 8)
  {
    src = *((void **) (asBytes(o) + 0x78));
    entry = func_080CAAF8(src, func_080CD994(o, id, 0));
    emptyFlag = IsEntryEmpty(entry);
    if (emptyFlag)
    {
      return;
    }
    src = *((void **) (((u8 *) o) + 0x100));
    index = func_080CD994(o, id, 0);
    scratch.rec = *func_0800FCBC(src, index);
    if (func_0800F07C(&scratch.rec) == 1)
    {
      {
        u8 flag;
        flag = func_0800DF90(SetTag(&scratch.tags[1], func_0800F0C8(&scratch.rec))) ^ 1;
        if (flag)
        {
          goto fail;
        }
      }
      if (0)
      {
        goto fail;
      }
      ShowBanner(o, emptyFlag);
      return;
    }
    ShowBanner(o, emptyFlag);
    return;
  }
  else
  {
    src = *((void **) (((u8 *) o) + 0x104));
    func_080D314C(&scratch.rec, func_0800BA80(src, func_080CD994(o, id, *((i32 *) (((u8 *) (*((void **) (asBytes(o) + 0x94)))) + 0xbc)))), 2);
    src = *((void **) (asBytes(o) + 0x7c));
    entry = func_080CBF1C(src, func_080CD994(o, id, 0));
    emptyFlag = IsEntryEmpty(entry);
    if (emptyFlag)
    {
      return;
    }
    fail = func_0800DF90(SetTag(&scratch.tags[2], func_0800E038(&scratch.rec))) ^ 1;
    if (fail)
    {
      fail:
      func_08050B54(o + 0x80, D_08118CCC, 0, 0);

      *((i32 *) (((u8 *) o) + 0x108)) = 4;
      SoundManager_PlaySongById(o + 0xc, 199);
      return;
    }
    ShowBanner(o, fail);
    return;
  }
}
