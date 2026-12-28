/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  void **begin;
  void **end;
} Vec;
extern "C" {
i32 func_0800F04C(i32 *);
void func_0800F274(i32 *, i32);
i32 func_0800F370(i32);
i32 func_0800F614(u8 *);
i32 *func_0800FCBC(u8 *, i32);
void func_0802A56C(void *);
i32 SoundManager_Unresolved_08008CD8(i32);
void SoundManager_PlaySongById(void *, i32);
Vec *func_080D30C8(void *, void *);
}
typedef struct 
{
  void *obj;
  u8 pad[0x34];
  void *f38;
  u8 f3C;
} Self258B4;
extern "C" void func_08025634(Self258B4 *self)
{
  i32 sp0;
  void *chosen;
  Vec *v;
  void **it;
  void **end;
  i32 slot;
  func_0800F274(&sp0, ((i32) self->f38) + 0x54);
  if (((u8) func_0800F04C(&sp0)) == 0)
  {
    slot = func_0800F614(((u8 *) self->f38) + 0x60);
    if (slot != -1)
    {
      *func_0800FCBC(((u8 *) self->f38) + 0x60, slot) = sp0;
      func_0800F370(((i32) self->f38) + 0x54);
      self->f3C = 0x12;
      func_0802A56C(self);
      {
        void *t = self->obj;
        v = func_080D30C8(t, *((void **) (((u8 *) (*((void **) t))) + 0x14C)));
      }
      it = v->begin;
      end = v->end;
      while (it != end)
      {
        if ((u8) SoundManager_Unresolved_08008CD8((i32) (*it)))
        {
          it++;
        }
        else
        {
          chosen = *it;
          goto found;
        }
      }

      chosen = end[-1];
      found:
      SoundManager_PlaySongById(chosen, 0x6B);

      return;
    }
    self->f3C = 4;
  }
  else
  {
    self->f3C = 0;
  }
}
