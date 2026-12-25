/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PalettePool_RetainHandle func_08007464
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_Unresolved_08008BB8 func_08008BB8
#define SoundManager_PlayerStop func_08008BE8
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
extern u8 D_081075CC[], D_081075DC[];
void *func_080005D4(u32);
void TilePaletteManager_TileHandleSet_Init(void *); void TilePaletteManager_PaletteHandleSet_Init(void *); void TilePaletteManager_PaletteHandleSet_Destroy(void *, u32); void TilePaletteManager_TileHandleSet_Destroy(void *, u32);
void TilePaletteManager_TilePool_Construct(void *); void TilePaletteManager_Unresolved_080079F0(void *, u32); u32 TilePaletteManager_TilePool_AllocHandle(void *, u32); void TilePaletteManager_TilePool_ReleaseHandle(void *, u32);
u32 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
void TilePaletteManager_PalettePool_Construct(void *); u32 TilePaletteManager_PalettePool_AllocHandle(void *); u32 TilePaletteManager_PalettePool_RetainHandle(void *, u32);
void TilePaletteManager_PalettePool_ReleaseHandle(void *, u32); void TilePaletteManager_PalettePool_Release(void *, u32);
i32 func_08050A4C(void *, i32, i32, i32, i32, void *, void *);
void func_08050A98(i32, i32); void func_08050BDC(i32, i32);
void SceneContext_UpdateFrame(void *); void SceneContext_InputUpdateKeys(void *);
i32 SceneContext_GetInput(void *); void *SceneContext_GetResourceQueue(void *); i32 SceneContext_GetDisplayRegs(void *); void *SceneContext_GetTaskQueue(void *); i32 SceneContext_GetEvents(void *);
i32 func_08050AC0(i32); i32 func_08050AC8(i32, i32, void *, i32, void *, i32, void *);
void func_08050AE8(i32); void func_08050B00(i32); void func_08050B18(i32, void *); void func_08050B64(i32); void func_08050B70(i32);
void SoundManager_Unresolved_08008BB8(void *, u32); void SoundManager_PlayerStop(void *); void ScreenFade_StartTowardFull(void *, u32, u32, u32);
void func_080B81F8(void *); void func_080BBCBC(void *, void *); void func_080B88F0(void *, u8, u32); void func_080BA6D0(void *, u32); void func_080BB320(void *, u32);
void func_080D30CC(void *, void *, void *); void *func_080D314C(void *, const void *, u32); u32 func_080D3330(const void *);
typedef struct { i16 x, y; u16 palette, tile, priority; } Panel;
void func_0805E6E0(void *, const void *, u16, Panel *);
typedef struct { void *owner; u32 id; struct { u8 q[3]; } e[0]; } Tiles;
typedef struct { u32 state; struct { u8 q[3]; } e[0]; } Lock;
typedef struct { const void *address; u16 count; } Part;
static inline u16 PartSize(Part *p) { return p->address ? p->count : 0; }
static inline void TilesInit(Tiles *t, u32 z) { TilePaletteManager_TilePool_Construct(t); t->id = z; }
static inline void TilesAcquire(Tiles *t, u32 n) { TilePaletteManager_TilePool_ReleaseHandle(t, t->id); t->id = TilePaletteManager_TilePool_AllocHandle(t, n); }
static inline u32 TilesValue(Tiles *t) { return TilePaletteManager_TilePool_ResolveHandle(t, t->id); }
static inline void TilesFree(Tiles *t) { TilePaletteManager_TilePool_ReleaseHandle(t, t->id); TilePaletteManager_Unresolved_080079F0(t, 2); }
static inline void SetWindow(i32 *slot, i32 value)
{
  if (value != *slot)
  {
    i32 old = *slot;
    if (old)
      func_08050A98(old, 3);
  }
  *slot = value;
}
static inline void Append(u8 *dst, const u8 *src, u32 end)
{
  u32 n = func_080D3330(dst);
  u8 *q = dst + n;
  u32 left = 99 - n;
  if (left)
  {
    u32 k = func_080D3330(src);
    if (k > left)
      k = left;
    func_080D314C(q, src, k);
    q[k] = end;
  }
}
static inline void NewDialog(u8 *p)
{
  Lock t1, t2;
  Lock *p2;
  void *res;
  {
    i32 *slot = (i32 *)(p + 0x718);
    res = 0;
    SetWindow(slot, (i32)res);
  }
  res = func_080005D4(4);
  TilePaletteManager_TileHandleSet_Init(&t1);
  p2 = &t2;
  do { TilePaletteManager_PaletteHandleSet_Init(p2); } while (0);
  SetWindow((i32 *)(p + 0x718), func_08050A4C(res, 0, 15, 0, 0, &t1, p2));
  do { TilePaletteManager_PaletteHandleSet_Destroy(p2, 2); } while (0);
  TilePaletteManager_TileHandleSet_Destroy(&t1, 2);
}
static inline void PalNew(Tiles *t) { TilePaletteManager_PalettePool_Construct(t); t->id = TilePaletteManager_PalettePool_AllocHandle(t); }
static inline void PalCopy(Tiles *t, Tiles *o) { TilePaletteManager_PalettePool_Construct(t); t->id = TilePaletteManager_PalettePool_RetainHandle(t, o->id); }
static inline void PalFree(Tiles *t) { TilePaletteManager_PalettePool_ReleaseHandle(t, t->id); TilePaletteManager_PalettePool_Release(t, 2); }
#define PNLZ(z) (*(Panel **)((p + (z)) + 0xAEC + i * 4))

void func_080B82C0(u8 *p)
{
  NewDialog(p);
  func_08050BDC(F(p, i32, 0x718), 0);
  {
    Tiles a, b, c, d, e;
    Tiles f, g;
    u32 h, j;
    i32 timer, phase, done, old, i;
    i32 **f7A0;
    i32 *fC4;
    u8 *name;
    Tiles *pb, *pc, *pd, *pe;
    u32 zero;
    TilePaletteManager_TilePool_Construct(&a);
    a.id = zero = HZ(p);
    pb = &b; TilesInit(pb, zero);
    pc = &c; TilesInit(pc, zero);
    pd = &d; TilesInit(pd, zero);
    pe = &e; TilesInit(pe, zero);
    TilesAcquire(&a, 3); h = TilesValue(&a);
    TilesAcquire(&b, 7); j = TilesValue(&b);
    TilesAcquire(&c, 5);
    PalNew(&f);
    p[8] = zero;
    {
      i32 v = F(p, i32, 0xC4);
      name = p + 8;
      fC4 = (i32 *)(p + 0xC4);
      if (v < 0)
        do { Append(name, p + 0x9E, zero); } while (0);
      else
        do { Append(name, p + 0xDE, zero); } while (0);
    }
    timer = 181;
    phase = 0;
    func_080B81F8(p);
    PalCopy(&g, &f);
    func_080BBCBC(p, &g);
    func_080B88F0(p, 0, h);
    func_080B88F0(p, 1, h);
    func_080BA6D0(p, j);
    SoundManager_Unresolved_08008BB8(p + 0x710, 180);
    done = 0;
    while (F(p, i32, 0xB14) == 3)
    {
      i32 *hs = (i32 *)(p + 0x718);
      i32 ret;
      f7A0 = (i32 **)(p + 0x7A0);
      SceneContext_UpdateFrame(p);
      SceneContext_InputUpdateKeys(p);
      old = func_08050AC0(*hs);
      {
        i32 dialog = *hs;
        i32 input = SceneContext_GetInput(p);
        void *sprites = SceneContext_GetResourceQueue(p);
        i32 display = SceneContext_GetDisplayRegs(p);
        void *queue = SceneContext_GetTaskQueue(p);
        i32 events = SceneContext_GetEvents(p);
        u8 *window = p + 0x708;
        ret = func_08050AC8(dialog, input, sprites, display, queue, events, window);
      }
      if (done)
      {
        i32 x = **f7A0;
        x = (u32)(-x | x) >> 31;
        if (!x)
          F(p, i32, 0xB14) = x;
      }
      else
        switch (ret)
        {
        case 0:
          if (phase > 1)
          {
            void *obj;
            done = 1;
            ScreenFade_StartTowardFull((u8 *)*f7A0 + 12, 0x889, 1, 1);
            obj = SceneContext_GetTaskQueue(p);
            {
              void *vt = F(obj, void *, 8);
              func_080D30CC(obj, *f7A0, F(vt, void *, 16));
            }
            if (*fC4 < 0)
            {
              if (F(p, i32, 0xB18) <= 1)
                F(p, i32, 0xB18)++;
              else
              {
                p[0xB32] = done;
                p[0xB30] = done;
              }
            }
            else
              p[0xB32] = done;
          }
          else
            func_08050AE8(*hs);
          break;
        case 3:
          switch (old)
          {
          default:
            func_08050B00(*hs);
            break;
          case 1:
            switch (phase)
            {
            case 0:
              func_08050B18(*hs, D_081075CC);
              phase = 1;
              break;
            case 1:
              SoundManager_PlayerStop(p + 0x710);
              F(p, i32, 0xB40) = done;
              F(p, i32, 0xB44) = phase;
              F(p, i32, 0xB50) = done;
              Append(name, D_081075DC, done);
              func_08050B18(*hs, name);
              func_08050B64(*hs);
              timer = 0;
              phase++;
              break;
            }
            break;
          }
          break;
        }
      if (timer <= 179)
        timer++;
      if (timer == 180)
        do { func_08050B70(*hs); } while (0);
      {
      i32 k;
      for (k = 0; k <= 1; k++)
      {
        if (F(p, i32, 0x84) < 0)
          func_080B88F0(p, 1 - k, h);
        else
          func_080B88F0(p, k, h);
      }
      }
      func_080BB320(p, j);
      for (i = 0; i < 10; i++)
      {
        if (i <= 7)
        {
          void *renderer = SceneContext_GetResourceQueue(p);
          const void *data = F(p, Part, 0xACC).address;
          const void *d2 = data;
          u16 count = PartSize(&F(p, Part, 0xACC));
          func_0805E6E0(renderer, d2, count, PNLZ(((u16)(u32)d2 >> 16) + ((u16)(u32)renderer >> 16) + ((u16)(u32)i >> 16)));
        }
        else
        {
          u8 *actor = p + 0x8A + (i - 8) * 64;
          void *renderer;
          const void *data;
          u16 count;
          PNLZ(((u16)((u32)p >> 16) >> 16))->x = F(actor, u16, 0) >> 8;
          PNLZ(((u8)(u32)p >> 8))->y = F(actor, u16, 2) >> 8;
          PNLZ(((u16)i >> 16))->priority = F(actor, u8, 11);
          renderer = SceneContext_GetResourceQueue(p);
          data = F(p, Part, 0xAA8).address;
          count = PartSize(&F(p, Part, 0xAA8));
          func_0805E6E0(renderer, data, count, PNLZ(((u8)i >> 8)));
        }
      }
    }
    PalFree(&f);
    TilesFree(&e);
    TilesFree(&d);
    TilesFree(&c);
    TilesFree(&b);
    TilesFree(&a);
  }
    }
