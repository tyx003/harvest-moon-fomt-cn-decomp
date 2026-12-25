/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops119_SetNpcInteractionFlag func_08016668
#include "prelude.h"

void *_call_via_r2(void *, i32, void *);
u32 _call_via_r1(void *, void *);
i32 D_0800D038(void *);
i32 D_0800C6B8(void *);
void D_0800D838(void *);
void D_0800CBA0(void *);
void GetContainerSlotPosition(void *, void *, i32);
void D_0800C6D0(void *, void *, i32);
void D_0801FC0C(void *, i32, i32, i32);
inline static void *lookup(void *p, i32 n, i32 off)
{
  return ((void *(*)(void *, i32)) (*((void **) (((u8 *) (*((void **) p))) + off))))(p, n);
}

inline static void *activate(void **slot, i32 n)
{
  void *q;
  lookup(*slot, n, 56);
  q = lookup(*slot, n, 64);
  if (q && (!((u8) ((u8 (*)(void *)) (*((void **) (((u8 *) (*((void **) (((u8 *) q) + 20)))) + 40))))(q))))
    ((void (*)(void *)) (*((void **) (((u8 *) (*((void **) (((u8 *) q) + 20)))) + 32))))(q);
  return q;
}

inline static void positionFixed(void *q, i32 x, i32 y)
{
  if (q)
    D_0801FC0C(q, 2, x, y);
}

void NpcInteractionCommands_ops119_SetNpcInteractionFlag(void *obj, u32 mode)
{
  u8 *p;
  u8 **owner;
  void *q;
  i32 i;
  i32 index;
  struct _PermuterAnon1
  {
    i16 x;
    i16 y;
  } a;
  u8 *new_var;
  struct _PermuterAnon1 b;
  p = *((u8 **) (((u8 *) obj) + 4));
  switch (mode)
  {
    case 0:
      if (!lookup(*((void **) (p + 168)), 44, 64))
    {
 do { q = activate((void **) (p + 168), 44); positionFixed(q, 752, 132); } while (0);
    }
      break;

    case 1:

    case 2:
      owner = (u8 **) (p + 140);
      i = D_0800D038((*owner) + 1520);
      if (i != (-1))
    {
      D_0800D838((*owner) + 1520);
      index = i + 54;
      q = activate((void **) (p + 168), index);
      owner = (u8 **) (p + 140);
      {
        u8 *container = (*owner) + 1520;
        struct _PermuterAnon1 *point = &a;
        void *entity=q; q=point;
        GetContainerSlotPosition(q, container, i);
        if (entity)
        {
          D_0801FC0C(entity, 37, ((struct _PermuterAnon1*)q)->x, ((struct _PermuterAnon1*)q)->y);
        }
      }
    }
      break;

    case 3:
      owner = (u8 **) (p + 140);
      i = D_0800C6B8((*owner) + 1040);
      if (i != (-1))
    {
      D_0800CBA0((*owner) + 1040);
      index = i + 46;
      q = activate((void **) (p + 168), index);
      owner = (u8 **) (p + 140);
      new_var = (*owner) + 1040;
      D_0800C6D0(&b, new_var, i);
      if (q)
      {
        D_0801FC0C(q, 17, b.x, b.y);
      }
    }
      break;

    case 4:
      if (!lookup(*((void **) (p + 168)), 43, 64))
    {
      q = activate((void **) (p + 168), 43);
      positionFixed(q, 382, 82);
    }
      break;

  }

}
