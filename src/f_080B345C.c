/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

/* List screen A action (func_080B17C8 family; see the family note in
 * context.h). Acting on the highlighted entry (+0x884) and its slot in the
 * per-entry word array at +0x870: slot 0 = untouched, 1 = selected, other =
 * confirmed. Selects an untouched entry whose state word (+0x848 array) is 1
 * (selectable): clears its halfword at +0x8F0 and byte at +0x906, sets its
 * +0x85C word to 1 and the +0x91F flag, bumps the selection count +0x90D,
 * song 199. Confirms a selected one: slot back to 0, +0x85C word to 2, sets
 * the +0x915/+0x91A/+0x91F/+0x924 flags, song 108. Anything else is a
 * cancel: slot 0, +0x924 flag, and its state word 4->3 or 5->6 (with the
 * +0x91A flag), song 108. Always runs the scroll-release helper
 * func_080B2F10 first, then enters state 3 (post-action delay) and sets the
 * redraw flag +0x929. */
void func_080B2F10(void *);
void SoundManager_PlaySongById(void *, i32);
typedef union HalfB3
{
  u16 h;
  u32 w;
} HalfB3;
inline static i32 *wordB3(u8 *p, u32 o, i32 i)
{
  u8 *b;
  i32 off;
  off = i * 4;
  b = p + o;
  return (i32 *) (b + off);
}

inline static u8 *byteB3(u8 *p, u32 o, i32 i)
{
  u8 *b;
  b = p + o;
  return b + i;
}

inline static HalfB3 *halfB3(u8 *p, i32 i)
{
  u8 *b;
  i32 off;
  off = i * 2;
  b = p + 0x8f0;
  return (HalfB3 *) (b + off);
}

void func_080B345C(u8 *screen)
{
  u8 *w1;
  i32 index;
  i32 off;
  u8 *b1;
  i32 slotValue;
  i32 *slotPtr;
  u8 *slotArray;
  u8 z;
  int o3;
  u32 one;
  func_080B2F10(screen);
  *((i32 *) (screen + 0x844)) = 3;
  {
    u8 *q;
    q = screen + 0x929;
    z = 0;
    one = 1;
    *q = one;
  }
  index = *((i32 *) (screen + 0x884));
  { i32 o0 = index * 4;
  slotArray = screen + 0x870;
  slotPtr = (i32 *) (slotArray + o0); }
  slotValue = *slotPtr;
  off = index;
  if (slotValue == 0)
  {
    if ((*wordB3(screen, 0x848, index)) != 1)
    {
      return;
    }
    {i16 zb[1];    halfB3(screen, off)->h = (zb[0] = 0, z);
    *wordB3(screen, 0x85c, *((i32 *) (screen + 0x884))) = one;
    screen[0x90d]++;
    do
    {
    }
    while (0);
    {
      u8 *q;
      q = screen + 0x91f;
      q[*((i32 *) (screen + 0x884))] = one;
    }
    {
      u8 *q;
      q = screen + 0x906;
      q[*((i32 *) (screen + 0x884))] = zb[0];
    }}
    SoundManager_PlaySongById(screen + 0x814, 199);
    return;
  }
  if (slotValue == 1)
  {
    *slotPtr = 0;
    halfB3(screen, index)->h = 0;
    {
      u8 *q;
      q = screen + 0x915;
      q[*((i32 *) (screen + 0x884))] = one;
    }
    {i32 i2 = *((i32 *) (screen + 0x884));
    i32 o2 = i2 * 4;
    *((i32 *) (w1 = (b1 = screen + 0x848) + o2)) = one;
    *wordB3(screen, 0x85c, i2) = 2;
    {
      u8 *q;
      q = screen + 0x91a;
      q[i2] = one;
    }}
    {
      u8 *q;
      q = screen + 0x924;
      q[*((i32 *) (screen + 0x884))] = one;
    }
    {
      u8 *q;
      q = screen + 0x91f;
      q[*((i32 *) (screen + 0x884))] = one;
    }
    SoundManager_PlaySongById(screen + 0x814, 108);
    return;
  }
  SoundManager_PlaySongById(screen + 0x814, 108);
  {i32 i3 = *((i32 *) (screen + 0x884));
  o3 = i3 * 4;
  *((i32 *) (slotArray + o3)) = 0;
  *byteB3(screen, 0x924, i3) = one;}
  {i32 i4 = *((i32 *) (screen + 0x884));
  i32 *slot = wordB3(screen, 0x848, i4);
  if ((*slot) == 4)
  {
    *slot = 3;
    *byteB3(screen, 0x91a, i4) = one;
  }
  else
    if ((*slot) == 5)
  {
    *slot = 6;
    *byteB3(screen, 0x91a, i4) = one;
  }}
}
