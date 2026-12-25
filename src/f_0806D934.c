/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
typedef struct { u8 season:2; u8 day:5; u8 rest:1; } SaveBirthday;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E4FC0[];
void *func_080005D4(u32);
void SceneContext_SetDisplayFlagAndWait(void *);
void SceneContext_UpdateFrame(void *);
void SceneContext_InputUpdateKeys(void *);
u8 *SceneContext_GetDisplayRegs(void *);
u32 *SceneContext_GetTaskQueue(void *);
void ScreenFade_StateConstruct(void *, void *);
void ScreenFade_StartTowardZero(void *, i32, i32, i32);
void ScreenFade_StartTowardFull(void *, i32, i32, i32);
void func_0806DFAC(void *);
void func_0806E1B0(void *);
void func_0806E2F4(void *);
void func_0806DCB8(void *);
void func_0806DE08(void *);
u8 func_0806DEE0(void *);
void func_0806DF60(void *);
void func_0806DB94(void *);
void func_0806E4C8(void *);
i32 func_080D0706(i32, i32);
typedef struct FxObj
{
  u32 busy;
  u32 b;
  void *vt;
  u32 record;
} FxObj;
typedef struct FxOwner
{
  FxObj *p;
  FxObj **slot;
  FxObj *saved;
} FxOwner;
typedef struct Birthday
{
  u8 season : 2;
  u8 day : 5;
  u8 pad : 1;
} __attribute__((packed)) Birthday;
void func_080D30CC(void *, i32, void *);
inline static void InvokeSlot(void *p, i32 a, u32 off)
{
  u32 *v = *((u32 **) (((u8 *) p) + 8));
  func_080D30CC(p, a, (void *) v[off / 4]);
}

inline static u8 IsBusy(FxObj *p)
{
  u32 v = p->busy;
  return ((0 - v) | v) >> 31;
}

inline static FxObj *InitFxObj(FxObj *o, void *q)
{
  o->busy = 0;
  o->b = 0;
  o->vt = D_080E4FC0;
  ScreenFade_StateConstruct(&o->record, q);
  return o;
}

inline static void MaskDisplayRegs(u8 *q, volatile u16 *mask)
{
  *mask = 63;
  *((u16 *) (q + 0x50)) = 63;
}

inline static void AttachFx(void *p, FxObj * volatile *a)
{
  u32 *v = *((u32 **) (((u8 *) p) + 8));
  func_080D30CC(p, (i32) (*a), (void *) v[4]);
}

static inline u8 SetDay(Birthday *b, i32 d){b->day = d; return *(u8 *)b;}
/* Modal new-game birthday-pick scene (see the scene-layout note in context.h).
 * Runs a step machine over the dialog system while a heap-allocated effect object
 * shows image 0x889: wait for the intro effect, fade in and run the dialog, and once
 * the dialog finishes pack the picked date {season:2, day:5} (season cursor +0x279,
 * day cursor +0x27a, day wrapping mod 30) into scene+0x278 - the birthday byte that
 * matches the save block's SaveBirthday - show the confirm effect and exit when the
 * last effect is no longer busy, destroying the effect object on the way out. */
void *func_0806D934(void **out, u8 *scene)
{
  volatile u16 mask;
  FxObj *obj;
  struct 
  {
    FxObj * volatile p;
  } handle;
  FxOwner own;
  FxOwner *op;
  FxObj **sptr;
  Birthday bits;
  u8 *dest;
  i32 done;
  i32 season;
  i32 day;
  i32 d;
  SceneContext_SetDisplayFlagAndWait(scene);
  MaskDisplayRegs(SceneContext_GetDisplayRegs(scene), &mask);
  obj = func_080005D4(16);
  handle.p = InitFxObj(obj, SceneContext_GetDisplayRegs(scene));
  func_0806DFAC(scene);
  func_0806E1B0(scene);
  func_0806E2F4(scene);
  {FxObj *h=handle.p;i32 id=0x889;ScreenFade_StartTowardZero(&h->record, id, 1, 1);}
  AttachFx(SceneContext_GetTaskQueue(scene), &handle.p);
  do
  {
    do
    {
      do
      {
        done = 0;
      }
      while (0);
    }
    while (0);
  }
  while (0);
  op = &own;
  sptr = (FxObj **) (&own.slot);
  do
  {
    SceneContext_UpdateFrame(scene);
    SceneContext_InputUpdateKeys(scene);
    switch (*((i16 *) (scene + 0x27c)))
    {
      case 0:
        if (!IsBusy(handle.p))
      {
        scene[0x44] = 1;
        goto advance;
      }
        break;

      case 1:
        func_0806DCB8(scene);
        func_0806DE08(scene);
        if (func_0806DEE0(scene))
      {
        *((i16 *) (scene + 0x27e)) = 0;
        goto advance;
      }
      else
      {
        func_0806DF60(scene);
      }
        break;

      case 2:
        if ((*((i16 *) (scene + 0x27e))) == 2)
      {
        if ((*((i16 *) (scene + 0x280))) == 0)
        {
          switch (*((i8 *) (scene + 0x279)))
          {
            case 0:
              season = 0;
              break;

            case 1:
              season = 1;
              break;

            case 2:
              season = 2;
              break;

            default:
              season = 3;
              break;

          }

          dest = scene + 0x278;
          day = *(scene + 0x27a);
          day <<= 24;
          day >>= 24;
          do{do{bits.season = season;}while(0);}while(0);
          d = day - 1;
          if (((u32) d) > 29)
          {
            d = func_080D0706(d + (season & 4), 30);
          }
          do{do{bits.day = d;}while(0);}while(0);
          do{do{*(Birthday *)dest = bits;}while(0);}while(0);
          scene[0x44] = 0;
          goto advance;
        }
        else
        {
          (*((u16 *) (scene + 0x27c)))--;
        }
      }
        break;

      case 3:
        {FxObj *h=handle.p;i32 id=0x889;ScreenFade_StartTowardFull(&h->record, id, 1, 1);}
        AttachFx(SceneContext_GetTaskQueue(scene), &handle.p);
        advance:
      (*((u16 *) (scene + 0x27c)))++;

        break;

      case 4:
        if (!IsBusy(handle.p))
      {
        done = 1;
      }
        break;

    }

    func_0806DB94(scene);
    func_0806E4C8(scene);
  }
  while (!done);
  own.p = 0;
  own.slot = &op->p;
  sptr[1] = 0;
  op->p = 0;
  *out = 0;
  if (own.p)
  {
    u32 *v = *((u32 **) own.p);
    func_080D30CC(own.p, 3, (void *) v[2]);
  }
  {
    FxObj *h = handle.p;
    if (h)
    {
      InvokeSlot(h, 3, 12);
    }
  }
  return out;
}
