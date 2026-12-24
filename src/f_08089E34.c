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
extern u8 D_080FF9F4[];
extern u8 D_080FF9FC[];
i32 func_0800F1E4(void *);
i32 func_0800F238(void *);
i32 func_0800DF90(void *);
i32 func_0800DDE4(void *);
i32 func_0800F07C(void *);
i32 func_0800F0C8(void *);
void *func_0800B82C(void *, i32);
u32 *func_0800FCBC(void *, i32);
void *func_080CAAF8(void *, i32);
void *func_080CBF1C(void *, i32);
i32 func_080CD994(void *, i32, i32);
void func_080D314C(void *, void *, i32);
void func_08050B54(void *, i32, i32, i32);
void func_08050BBC(void *, i32, void *, void *, i32, i32, i32);
void SoundManager_PlaySongById(void *, i32);
inline static void ShowThrowPrompt(u8 *menu, i32 zero)
{
  func_08050BBC(menu + 0x80, D_08118CB0, D_080FF9F4, D_080FF9FC, zero, zero, zero);
  *((i32 *) (((u8 *) menu) + 0x108)) = 3;
}

inline static u8 IsSlotEmpty(u8 *slot)
{
  i32 x;
  x = 0;
  if ((!(*((i32 *) (((u8 *) slot) + 4)))) || (!(*((i32 *) (((u8 *) slot) + 8)))))
    x = 1;
  return x;
}

inline static void *SetTag(void *p, i32 value)
{
  *((u8 *) p) = value;
  return p;
}

/* func_08089E34: shows the "Throw this away?" prompt (dialog mode
 * 3, D_080FF9F4/D_080FF9FC) for the selected entry id of the rucksack menu scene,
 * or "You can't throw this away." (dialog mode 4) plus the error buzz
 * (song 199) when the item refuses to leave. id 0 is the held tool (its
 * record at menu+0xFC), ids 1..8 are the tool panel slots (panel at menu+0x78,
 * records fetched from the rucksack at menu+0x100), larger ids the item panel
 * slots (panel at menu+0x7C); empty slots return silently. The prompt is
 * answered in the menu dialog at menu+0x80 (scene main func_0808A09C case 3). */
void func_08089E34(u8 *menu, i32 id)
{
  struct 
  {
    u32 rec;
    u8 tags[3];
  } local;
  void *panel;
  u8 *slot;
  i32 isEmpty;
  i32 kind;
  if (id == 0)
  {
    if ((u8) func_0800F170(*((void **) (((u8 *) menu) + 0xfc))))
    {
      return;
    }
    kind = func_0800F1E4(*((void **) (((u8 *) menu) + 0xfc)));
    switch (kind)
    {
      case 0:
        ShowThrowPrompt(menu, id);
        return;

      case 1:
      {
        u8 flag;
        flag = func_0800DF90(SetTag(&local.tags[0], func_0800F238(*((void **) (((u8 *) menu) + 0xfc))))) ^ 1;
        if (flag)
        {
          if (1)
          {
            goto cannotThrow;
          }
        }
      }
        if (0)
      {
        goto cannotThrow;
      }
        ShowThrowPrompt(menu, id);
        return;

      default:
        goto cannotThrow;

    }

  }
  else
    if (id <= 8)
  {
    do{do{do{do{do{do{do{do{do{do{panel = *((void **) (((u8 *) menu) + 0x78));}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
 do { slot = func_080CAAF8(panel, func_080CD994(menu, id, 0)); isEmpty = IsSlotEmpty(slot); if (isEmpty) { return; } panel = *((void **) (((u8 *) menu) + 0x100)); local.rec = *func_0800FCBC(panel, func_080CD994(menu, id, 0)); if (func_0800F07C(&local.rec) == 1) { { u8 flag; flag = func_0800DF90(SetTag(&local.tags[1], func_0800F0C8(&local.rec))) ^ 1; if (flag) { cannotThrow: func_08050B54(menu + 0x80, D_08118CCC, 0, 0); *((i32 *) (((u8 *) menu) + 0x108)) = 4; SoundManager_PlaySongById(menu + 0xc, 199); return; } } if (0) { goto cannotThrow; } ShowThrowPrompt(menu, isEmpty); return; } ShowThrowPrompt(menu, isEmpty); } while (0);
    return;
  }
  else
  {
    do{do{do{do{do{do{do{do{do{do{panel = *((void **) (((u8 *) menu) + 0x7c));}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
    slot = func_080CBF1C(panel, func_080CD994(menu, id, 0));
    isEmpty = IsSlotEmpty(slot);
    if (isEmpty)
    {
      return;
    }
    ShowThrowPrompt(menu, isEmpty);
    return;
  }
}
