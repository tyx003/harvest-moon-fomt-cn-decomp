/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
u32 func_080D099C(void);
inline static i32 ScaleRandom(u32 n)
{
  return ((func_080D099C() & 0xFFFF) * n) >> 16;
}

u8 func_080B9998(void *, i32, u32);
i32 func_080B90E0(void *, u16, u16, i32, i32, i32, i32, i32);
void SoundManager_PlaySongById(void *, i32);
inline static u8 *Base(u8 *p, u32 k)
{
  return p + k;
}

void func_080B9584(u8 *p, u32 id)
{
  i32 ids_self;
  u32 ids_other;
  u32 off;
  u32 o2;
  i32 *directions;
  i32 *cur;
  i32 dir;
  i32 r;
  i32 roll;
  u8 *q;
  u8 *q1;
  u8 *peer;
  u32 val;
  ids_self = (u8) id;
  ids_other = (u8) (((((u32) id) << 24) + 0x1000000) >> 24);
  if (ids_other > 1)
  {
    ids_other = (u8) (ids_other - 2);
  }
  else
  {
    ids_other = ids_other - 0;
  }
  off = ids_self << 6;
  do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{directions = (i32 *) (p + 0x74);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{cur = (i32 *) (((u8 *) directions) + off);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  dir = *cur;
  r = (func_080D099C() & 0xFFFF) >> 8;
  q1 = p + off;
  {i32 t=q1[0x93]; i32 lim=((i32) p[0xB5B]) - 1; o2 = off; if (t > lim) goto big;} goto direction_done; big:
  {
    q1[0x93] = 0;
    if (r <= q1[0x8E])
    {
      roll = ScaleRandom(100);
      switch ((u8) func_080B9998(p, ids_self, ids_other))
      {
        case 0:
          if (((u32) (roll - 90)) <= 4)
        {
          dir = (*cur) + 3;
        }
        else
          if (((u32) (roll - 95)) <= 4)
        {
          dir = (*cur) + 1;
        }
          break;

        case 1:
          if (((u32) (roll - 95)) <= 4)
        {
          dir = (*cur) + 2;
        }
        else
          if (roll <= 89)
        {
          dir = (*cur) + 1;
        }
          break;

        case 2:
          if (((u32) (roll - 90)) <= 4)
        {
          dir = (*cur) + 3;
        }
        else
          if (((u32) (roll - 95)) <= 4)
        {
          dir = (*cur) + 1;
        }
        else
        {
          dir = (*cur) + 2;
        }
          break;

        case 3:
          if (((u32) (roll - 95)) <= 4)
        {
          dir = (*cur) + 2;
        }
        else
          if (roll <= 89)
        {
          dir = (*cur) + 3;
        }
          break;

      }

    }
    else
    {
      roll = ScaleRandom(100);
      switch ((u8) func_080B9998(p, ids_self, ids_other))
      {
        case 0:
          if (((u32) (roll - 75)) <= 4)
        {
          dir = (*cur) + 2;
        }
        else
          if (((u32) (roll - 80)) <= 9)
        {
          dir = (*cur) + 3;
        }
        else
          if (((u32) (roll - 90)) <= 9)
        {
          dir = (*cur) + 1;
        }
          break;

        case 1:
          if (((u32) (roll - 10)) <= 9)
        {
          dir = (*cur) + 2;
        }
        else
          if (((u32) (roll - 20)) <= 4)
        {
          dir = (*cur) + 3;
        }
        else
          if (((u32) (roll - 25)) <= 74)
        {
          dir = (*cur) + 1;
        }
          break;

        case 2:
          if (((u32) (roll - 5)) <= 74)
        {
          dir = (*cur) + 2;
        }
        else
          if (((u32) (roll - 80)) <= 9)
        {
          dir = (*cur) + 3;
        }
        else
          if (((u32) (roll - 90)) <= 9)
        {
          dir = (*cur) + 1;
        }
          break;

        case 3:
          if (((u32) (roll - 10)) <= 9)
        {
          dir = (*cur) + 2;
        }
        else
          if (((u32) (roll - 20)) <= 74)
        {
          dir = (*cur) + 3;
        }
        else
          if (((u32) (roll - 95)) <= 4)
        {
          dir = (*cur) + 1;
        }
          break;

      }

    }
  }
  direction_done:
  if (dir > 3)
  {
    do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{dir -= 4;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  }

  *((i32 *) (((u8 *) directions) + o2)) = dir;
  cur = (i32 *) p;
  cur = (i32 *) (((u8 *) cur) + o2);
  if (((u8 *) cur)[0x94] > 1)
  {
    ((u8 *) cur)[0x94] = (dir = 0);
    if ((u8) func_080B90E0(p, *((u16 *) (((u8 *) cur) + 0x8A)), *((u16 *) (((u8 *) cur) + 0x8C)), *((i32 *) (((u8 *) directions) + o2)), *((u16 *) ((peer = p + (ids_other << 6)) + 0x8A)), *((u16 *) (peer + 0x8C)), 16, 0x2000))
    {
      if (((((u8 *) cur)[0x8E]) > 239) && (((func_080D099C() & 0xFFFF) >> 9) > 120))
      {
        if (ids_self == 0)
        {
          if ((*((u32 *) (p + 0x6C))) <= 1)
          {
            p[0x9C] = 0;
            p[0x88] = 0;
            p[0x99] = 1;
            *((u32 *) (p + 0x6C)) = 5;
            goto sound;
          }
        }
        else
        {
          if ((ids_self == 1) && ((*((u32 *) (p + 0xAC))) <= 1))
          {
            p[0xDC] = 0;
            p[0xC8] = 0;
            p[0xD9] = ids_self;
            *((u32 *) (p + 0xAC)) = 5;
            sound:
            SoundManager_PlaySongById(p + 0x70C, 204);

          }
        }
      }
      else
      {
        *((i32 *) (Base(p, 0x6C) + o2)) = dir;
      }
    }
    else
    {
      do{val = *((u32 *) (Base(p, 0x84) + o2));}while(0);
      if ((val == 0) && ((((func_080D099C() & 0xFFFF) >> 9) < ((u8 *) cur)[0x8E]) || (((func_080D099C() & 0xFFFF) >> 9) <= 110)))
      {
        *((u32 *) (Base(p, 0x6C) + o2)) = val;
      }
      else
      {
        *((u32 *) (Base(p, 0x6C) + o2)) = 1;
      }
    }
  }
  {u8 *q2 = p + HZ(o2); q2 += o2; q2[0x94]++; q2[0x93]++;}
}
