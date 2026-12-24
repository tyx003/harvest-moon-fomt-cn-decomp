/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Interrupt-guard begin (paired with the end guard inside the callees). */
void SceneContext_SetDisplayFlagAndWait(u8 **);
/* The six phase handlers of the screen; each returns -1 = finished,
 * 1 = advance, or 2/3/4 = jump to another phase. */
i16 func_08094C88(void *);
i16 func_080953A0(void *);
i16 func_08095860(void *);
i16 func_08095DD0(void *);
i16 func_08096D68(void *);
i16 func_080975A0(void *, i32);
/* Destructor/notify dispatch: func_080D30CC(obj, flags, vtable arg). */
void func_080D30CC(void *, i32, void *);
typedef struct 
{
  void ** volatile slot;
  void *aux;
} Transfer949;
/* Runs the screen's interactive phase machine (state i16 at screen+0x33D0,
 * phases 0-7) until one reports finished (-1). Phase 0 init: with the
 * enable byte screen[0x35E] clear it goes straight to phase 3, otherwise
 * it sets up the 8-column grid from the count at screen[0x368] (last row
 * screen[0x367], cursor row/col screen[0x364]/[0x365]) and starts phase 1.
 * Phases 1-5 are func_08094C88/958F0/95DB0/96320/972DC; 6 and 7 run
 * func_080975A0 and alternate. Afterwards *out is cleared and the (always
 * null) owned pointer of the transfer slot is destroyed. Returns out. */
void *func_08094A40(void **out, u8 *screen)
{
  void **vtArg;
  i32 done;
  i16 result;
  struct 
  {
    void *owner;
    Transfer949 tr;
  } loc;
  u32 groupCount;
  u32 leftover;
  volatile Transfer949 *tp;
  i16 *state;
  SceneContext_SetDisplayFlagAndWait((u8 **) screen);
  done = 0;
  tp = &loc.tr;
  do
  {
    switch (*((i16 *) (screen + 0x33D0)))
    {
      case 0:
        if (!screen[0x35E])
      {
        *((i16 *) (screen + 0x33D0)) = 3;
      }
      else
      {
        screen[0x366] = 0;
        groupCount = screen[0x368] >> 3;
        screen[0x367] = groupCount;
        leftover = screen[0x368];
        leftover &= 7;
        if (!leftover)
        {
          screen[0x367] = groupCount - 1;
        }
        screen[0x364] = 0;
        screen[0x365] = 7;
        *((i16 *) (screen + 0x33D0)) = 1;
      }
        break;

      case 1:
        result = func_08094C88(screen);
        if (result == (-1))
      {
        done = 1;
      }
        if (result == 1)
      {
        *((i16 *) (screen + 0x33D0)) = 2;
      }
        break;

      case 2:
        result = func_080953A0(screen);
        if (result == (-1))
      {
        done = 1;
      }
        if (result == 1)
      {
        *((i16 *) (screen + 0x33D0)) = 3;
      }
        if (result == 2)
      {
        *((i16 *) (screen + 0x33D0)) = 1;
      }
        break;

      case 3:
        result = func_08095860(screen);
        if (result == (-1))
      {
        done = 1;
      }
        if (result == 1)
      {
        *((i16 *) (screen + 0x33D0)) = 4;
      }
        if (result == 2)
      {
        if (!screen[0x35E])
        {
          done = 1;
          break;
        }
        *((i16 *) (screen + 0x33D0)) = 1;
      }
        break;

      case 4:
        result = func_08095DD0(screen);
        if (result == (-1))
      {
        done = 1;
      }
        if (result == 1)
      {
        *((i16 *) (screen + 0x33D0)) = 5;
      }
        if (result == 2)
      {
        *((i16 *) (screen + 0x33D0)) = 3;
      }
        break;

      case 5:
        result = func_08096D68(screen);
        if (result == (-1))
      {
        done = 1;
      }
        if (result == 1)
      {
        *((i16 *) (screen + 0x33D0)) = 4;
      }
        if (result == 2)
      {
        *((i16 *) (screen + 0x33D0)) = 3;
      }
        if (result == 3)
      {
        done = 1;
      }
        if (result == 4)
      {
        *((i16 *) (screen + 0x33D0)) = 6;
      }
        break;

      case 6:

      case 7:
        state = (i16 *) (screen + 0x33D0);
        result = func_080975A0(screen, (*state) != 6);
        if (result == (-1))
      {
        done = 1;
      }
        if (result == 1)
      {
        if ((*state) == 6)
        {
          *state = 7;
        }
        else
        {
          *state = 6;
        }
      }
        break;

    }

  }
  while (done != 1);
  loc.owner = 0;
  loc.tr.slot = &loc.owner;
  tp->aux = 0;
  *loc.tr.slot = 0;
  *out = 0;
  vtArg = &(*((void **) loc.owner));
  if (loc.owner)
  {
    func_080D30CC(loc.owner, 3, *((void **) (((u8 *) (*vtArg)) + 8)));
  }
  return out;
}
