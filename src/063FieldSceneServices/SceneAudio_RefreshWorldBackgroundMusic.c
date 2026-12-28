/* HMcn semantic names: generated ABI aliases */
#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#include "prelude.h"

i32 sub_0800E510(i32);
i32 Script_PlayBGM(i32, i32, i32, void *);
i32 _call_via_r1(void *, i32);
typedef struct 
{
  i16 x;
  i16 y;
  i16 z;
  u8 a;
  u8 b;
  u8 c;
} ParamsDB;
void SceneAudio_RefreshWorldBackgroundMusic(u8 *p)
{
  ParamsDB f;
  i32 n;
  i32 k;
  i32 v;
  i32 z;
  i32 m;
  u32 t;
  void *q;
  f.x = 256;
  f.y = 256;
  f.z = 0;
  f.a = 0;
  f.b = 0;
  f.c = 0;
  n = _call_via_r1(p, (*((i32 **) p))[5]);
  t = n - 52;
  if ((t <= 511) || (n == 43))
  {
    if (n != 43)
    {
      if (n > 307)
      {
        n = n - 308;
      }
      else
      {
        n = t;
      }
    }
    else
    {
      n = 9;
    }
    z = f.z;
    {
      ParamsDB *fp = &f;
      v = (-2560) - z;
      n++;
      v *= n;
      fp->z = z + (v / 256);
    }
  }
  m = sub_0800E510((*((i32 *) (p + 0x1038))) + 0x1BD8);
  if (m > 79)
  {
    f.b = m - 79;
    f.c = 3;
  }
  q = *((void **) (p + 0x1054));
  ;
  Script_PlayBGM((i32) q, 1, _call_via_r1(p, (*((i32 **) p))[82]), &f);
}
