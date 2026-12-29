/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

static inline int busy(void *p)
{
  u8 r = *(i32 *)p != 0;
  return r;
}

void SceneContext_UpdateFrame(void *);
i32 SceneContext_GetDisplayRegs(void *);
void SoundManager_PlaySongById(void *, i32);
void func_080B4018(void *);
void func_080B4024(void *);
void func_080B40D0(void *);
void func_080B5258(void *);
void func_080B707C(void *);
void func_080B82C0(void *);
typedef struct Transfer
{
  void **from;
  void *value;
} Transfer;
static inline void Transfer_init(void **from, Transfer *t)
{
  t->from = from;
  t->value = *from;
}
static inline void *take(Transfer *t)
{
  void *v = t->value;
  *t->from = NULL;
  return v;
}

void **func_080B3F20(void **dest, u8 *obj)
{
  u16 lim[2];
  void *tmp;
  Transfer t;
  void **vt;
  u32 p;
  func_080B4018(obj);
  p = SceneContext_GetDisplayRegs(obj);
  lim[0] = 0x3F;
  *((u16 *) (p + 0x50)) = lim[0];
  func_080B4024(obj);
  SoundManager_PlaySongById(obj + 0x704, 0x21);
  while ((*(obj + 0xB32)) == 0)
  {
    SceneContext_UpdateFrame(obj);
    switch (*((i32 *) (obj + 0xB14)))
    {
      case 1: func_080B40D0(obj); break;
      case 2: func_080B707C(obj); break;
      case 0: func_080B5258(obj); break;
      case 3: func_080B82C0(obj); break;
    }
  }
  while (busy(*((void **) (obj + 0x7A0))))
    SceneContext_UpdateFrame(obj);
  tmp = NULL;
  Transfer_init(&tmp, &t);
  *dest = take(&t);
  if (tmp != NULL)
  {
    vt = *((void ***) tmp);
    ((void (*)(void *, i32)) vt[2])(tmp, 3);
  }
  return dest;
}
