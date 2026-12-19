#include "prelude.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
extern u8 D_081075CC[], D_081075DC[];
void *func_080005D4(u32);
void func_08008364(void *); void func_08007714(void *); void func_0800771C(void *, u32); void func_0800836C(void *, u32);
void func_0800787C(void *); void func_080079F0(void *, u32); u32 func_08007B5C(void *, u32); void func_08007C30(void *, u32);
u32 func_08007D54(void *, u32);
void func_08007130(void *); u32 func_08007374(void *); u32 func_08007464(void *, u32);
void func_080073E8(void *, u32); void func_0800718C(void *, u32);
i32 func_08050A4C(void *, i32, i32, i32, i32, void *, void *);
void func_08050A98(i32, i32); void func_08050BDC(i32, i32);
void func_080087D0(void *); void func_080088C0(void *);
i32 func_080088E4(void *); void *func_08008928(void *); i32 func_08008920(void *); void *func_08008948(void *); i32 func_08008954(void *);
i32 func_08050AC0(i32); i32 func_08050AC8(i32, i32, void *, i32, void *, i32, void *);
void func_08050AE8(i32); void func_08050B00(i32); void func_08050B18(i32, void *); void func_08050B64(i32); void func_08050B70(i32);
void func_08008BB8(void *, u32); void func_08008BE8(void *); void func_08009380(void *, u32, u32, u32);
void func_080B81F8(void *); void func_080BBCBC(void *, void *); void func_080B88F0(void *, u8, u32); void func_080BA6D0(void *, u32); void func_080BB320(void *, u32);
void func_080D30CC(void *, void *, void *); void *func_080D314C(void *, const void *, u32); u32 func_080D3330(const void *);
typedef struct { i16 x, y; u16 palette, tile, priority; } Panel;
void func_0805E6E0(void *, const void *, u16, Panel *);
typedef struct { void *owner; u32 id; struct { u8 q[3]; } e[0]; } Tiles;
typedef struct { u32 state; struct { u8 q[3]; } e[0]; } Lock;
typedef struct { const void *address; u16 count; } Part;
static inline u16 PartSize(Part *p) { return p->address ? p->count : 0; }
static inline void TilesInit(Tiles *t, u32 z) { func_0800787C(t); t->id = z; }
static inline void TilesAcquire(Tiles *t, u32 n) { func_08007C30(t, t->id); t->id = func_08007B5C(t, n); }
static inline u32 TilesValue(Tiles *t) { return func_08007D54(t, t->id); }
static inline void TilesFree(Tiles *t) { func_08007C30(t, t->id); func_080079F0(t, 2); }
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
  func_08008364(&t1);
  p2 = &t2;
  do { func_08007714(p2); } while (0);
  SetWindow((i32 *)(p + 0x718), func_08050A4C(res, 0, 15, 0, 0, &t1, p2));
  do { func_0800771C(p2, 2); } while (0);
  func_0800836C(&t1, 2);
}
static inline void PalNew(Tiles *t) { func_08007130(t); t->id = func_08007374(t); }
static inline void PalCopy(Tiles *t, Tiles *o) { func_08007130(t); t->id = func_08007464(t, o->id); }
static inline void PalFree(Tiles *t) { func_080073E8(t, t->id); func_0800718C(t, 2); }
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
    func_0800787C(&a);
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
    func_08008BB8(p + 0x710, 180);
    done = 0;
    while (F(p, i32, 0xB14) == 3)
    {
      i32 *hs = (i32 *)(p + 0x718);
      i32 ret;
      f7A0 = (i32 **)(p + 0x7A0);
      func_080087D0(p);
      func_080088C0(p);
      old = func_08050AC0(*hs);
      {
        i32 dialog = *hs;
        i32 input = func_080088E4(p);
        void *sprites = func_08008928(p);
        i32 display = func_08008920(p);
        void *queue = func_08008948(p);
        i32 events = func_08008954(p);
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
            func_08009380((u8 *)*f7A0 + 12, 0x889, 1, 1);
            obj = func_08008948(p);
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
              func_08008BE8(p + 0x710);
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
          void *renderer = func_08008928(p);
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
          renderer = func_08008928(p);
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
