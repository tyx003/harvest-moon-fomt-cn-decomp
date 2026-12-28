/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_UseAxeAcrossMap func_0801CD4C
#include "prelude.h"

typedef struct 
{
  i32 id;
  i32 b;
  u16 c;
  u16 d;
  i32 kind;
} Rec1;
typedef struct 
{
  u8 flag;
  u8 pad[3];
  i32 kind;
  i32 x;
  i32 y;
  u8 ok;
  u8 pad2[3];
} Out1;
typedef struct 
{
  i32 cmd;
  i32 arg;
} Cmd1;
typedef struct 
{
  u8 v;
} __attribute__((packed)) Flag1;
extern u8 D_080F0067[];
i32 D_0800A344(void *, u8);
void D_08009B70(void *, i32);
i32 GetSeason(u8 *);
u8 sub_080A1F04(u8 *, i32, i32);
Rec1 GetForageItem(u8 *, i32);
void func_0801725C(i32, i32, i32, i32, i32, Flag1, u8 *);
inline static Cmd1 *MakeCmd1(Cmd1 *p, i32 id, i32 arg)
{
  p->cmd = id;
  p->arg = arg;
  return p;
}

i32 FarmFieldActions_UseAxeAcrossMap(u8 *object, i32 id, i32 idx)
{
  Rec1 local;
  Out1 out;
  Cmd1 cmd;
  i32 found;
  i32 ret;
  i32 stage;
  i32 normalized;
  u32 r8v;
  u32 table;
  u32 i;
  u32 j;
  u32 work;
  u8 *p;
  Out1 *outp;
  u32 context_id;
  u32 stride=0x2B;
  found = 0;
  if (id == 2)
  {
    i = 0;
    work = (u32) (object + 0x1038);
    table = ((u32) (D_080F0067)) + idx;
    do
    {
      j = 0;
      id = i + 1;
      r8v = i * stride;
      do
      {
        p = (*((u8 **) work)) + 0x9DC;
        ret = D_0800A344(p + ((j + r8v) * 4), *((u8 *) table));
        if (((u32) (ret - 1)) <= 1)
        {
          D_08009B70((*((u8 **) work)) + 0x14, 1);
        }
        /* Preserve this shape for the pinned compiler register allocation. */
        if (j)
        {
          normalized = 0;
          stage = found;
        }
        else
        {
          normalized = 0;
          stage = found;
        }
        if (ret)
        {
          stage = 1 | found;
        }
        if (stage)
        {
          normalized = 1;
        }
        found = normalized;
        j++;
      }
      while (j <= 0x2A);
      i = id;
    }
    while (i <= 0x18);
  }
  else
  {
    r8v = GetSeason((*((u8 **) (object + 0x1038))) + 0x10);
    work = ((u32) (*((u8 **) (object + 0x1038)))) + 0x34C8;
    context_id = r8v;
    j = 0x60;
    outp = &out;
    idx = ((u32) (D_080F0067)) + idx;
    do
    {
      if (sub_080A1F04((u8 *) work, j, context_id))
      {
        local = GetForageItem((u8 *) work, j);
        if (local.b == id)
        {
          outp->flag = 0;
          outp->ok = 1;
          func_0801725C(((i32) (*((u8 **) (object + 0x1038)))) + 0x14, ((i32) (*((u8 **) (object + 0x1038)))) + 0x34C8, j, context_id, *((u8 *) idx), (Flag1){0}, (u8 *) outp);
          found = (((u32) ((-found) | found)) >> 31) | (outp->ok ^ 1);
        }
      }
      j++;
    }
    while (j <= 0x73);
  }
  if (found != 0)
  {
    u32 *method = (u32 *) (((u32) (*((u32 *) object))) + 0x140);
    (*((void (*)(u8 *, Cmd1 *, i32)) (*method)))(object, MakeCmd1(&cmd, 0x3CF, 0), 0);
  }
  return found;
}
