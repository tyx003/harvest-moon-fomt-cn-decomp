/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

extern i32 SceneContext_InputGetRepeatKeys(void);
extern void SoundManager_PlaySongById(void *, i32);
extern void func_080B8CE8(void *);
static inline u8 inline_fn(u8 *arg0)
{
  return arg0[0x9C];
}

void func_080BA0EC(u8 *p)
{
  u8 z;
  i32 x;
  u8 v;
  u8 *q;
  x = SceneContext_InputGetRepeatKeys();
  v = inline_fn(p);
  if ((v == 1) && (x & v))
  {
    q = p + 0x98;
    z = 0;
    *q = v;
    if ((*((u32 *) (p + 0x6C))) <= 1)
    {
      p[0x9C] = z;
      p[0x88] = z;
      p[0x99] = v;
      *((u32 *) (p + 0x6C)) = 5;
      SoundManager_PlaySongById(p + 0x70C, 0xCC);
    }
  }
  if (p[0xDC] == 1)
  {
    u32 n = p[0xB3A] + 1;
    p[0xB3A] = n;
    if (p[0xB3A] > (p[0xB5A] - 1))
    {
      p[0xB3A] = 0;
      func_080B8CE8(p);
    }
  }
}
