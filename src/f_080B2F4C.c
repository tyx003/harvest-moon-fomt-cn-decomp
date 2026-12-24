/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#include "prelude.h"
#undef EC

typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
i32 SceneContext_InputGetHeldKeys(void *);
i32 SceneContext_InputGetNewKeys(void *);
M2C_UNK SceneContext_InputGetRepeatKeys();
M2C_UNK func_080B2F10(void *);
void func_080B345C(void *);
void func_080B35DC(void *);
/* List-screen input: dpad left/right scroll the window (byte +0x8E0, 2 px
 * per frame, clamped to 0x4A..0xA6) through state word +0x844 (0 idle,
 * 1/2 scrolling, 3 = 30-frame delay after an action, counter +0x8FA);
 * releasing the direction (or substate +0x884 == 5) returns to idle via
 * func_080B2F10. A triggers func_080B345C on the highlighted entry only once
 * per press (latch +0x914, re-armed when A is released); Start toggles the
 * screen mode via func_080B35DC. Byte +0x929 marks the layout dirty. The
 * bare func_080088DC() call and the do/while(0) blocks are codegen shape. */
void func_080B2F4C(void *arg0)
{
  i32 state;
  i32 dirHeld;
  i32 held;
  i32 pressed;
  i8 *unusedPtr;
  i8 *scrollPtr;
  i32 unusedVal;
  u32 newDelay;
  i32 zero;
  u32 delayOff;
  u8 scrollL;
  u8 scrollR;
  SceneContext_InputGetRepeatKeys();
  held = SceneContext_InputGetHeldKeys(arg0);
  pressed = SceneContext_InputGetNewKeys(arg0);
  state = *((i32 *) (((i8 *) arg0) + 0x844));
  switch (state)
  {
    case 1:

    case 2:
      dirHeld = 0x30 & held;
      if (dirHeld == 0)
    {
      func_080B2F10(arg0);
      if ((*((i32 *) (((i8 *) arg0) + 0x884))) != 5)
      {
 do { *((i32 *) (((i8 *) arg0) + 0x844)) = dirHeld; *((i8 *) (((i8 *) arg0) + 0x929)) = 1; } while (0);
      }
    }
    else
      if ((0x20 & held) && (state != 1))
    {
      *((i32 *) (((i8 *) arg0) + 0x844)) = 1;
      *((i8 *) (((i8 *) arg0) + 0x929)) = 1;
    }
    else
      if ((0x10 & held) && ((*((i32 *) (((i8 *) arg0) + 0x844))) != 2))
    {
      *((i32 *) (((i8 *) arg0) + 0x844)) = 2;
      *((i8 *) (((i8 *) arg0) + 0x929)) = 1;
    }
      break;

    case 0:
      if ((1 & held) && ((*((u8 *) (((i8 *) arg0) + 0x914))) != 0))
    {
      func_080B345C(arg0);
    }
      if ((*((i32 *) (((i8 *) arg0) + 0x844))) == 0)
    {
      if (0x20 & held)
      {
        *((i32 *) (((i8 *) arg0) + 0x844)) = 1;
        *((i8 *) (((i8 *) arg0) + 0x929)) = 1;
      }
      else
        if (0x10 & held)
      {
        *((i32 *) (((i8 *) arg0) + 0x844)) = 2;
        *((i8 *) (((i8 *) arg0) + 0x929)) = 1;
      }
    }
      break;

    case 3:
      delayOff = 0x8FA;
      newDelay = (*((u8 *) (((i8 *) arg0) + delayOff))) + 1;
      zero = 0;
      *((u8 *) (((i8 *) arg0) + delayOff)) = newDelay;
      if (((u8) newDelay) > 0x1EU)
    {
      *((i32 *) (((i8 *) arg0) + 0x844)) = zero;
      *((i8 *) (((i8 *) arg0) + (delayOff + 0x2F))) = 1;
      *((u8 *) (((i8 *) arg0) + delayOff)) = zero;
      if ((u8)held & 1)
      {
        *((u8 *) (((i8 *) arg0) + 0x914)) = zero;
      }
    }
      break;

  }

  if (((*((u8 *) (((i8 *) arg0) + 0x914))) == 0) && (!(held & 1)))
  {
    *((u8 *) (((i8 *) arg0) + 0x914)) = 1U;
  }
  if ((*((i32 *) (((i8 *) arg0) + 0x844))) == 1)
  {
    scrollPtr = arg0 + 0x8E0;
    scrollL = *((u8 *) (((i8 *) arg0) + 0x8E0));
    if (((u32) scrollL) > 0x49U)
    {
      *scrollPtr = scrollL - 2;
      goto tail;
    }
  }
  if ((*((i32 *) (((i8 *) arg0) + 0x844))) == 2)
  {
    scrollPtr = arg0 + 0x8E0;
    scrollR = *((u8 *) (((i8 *) arg0) + 0x8E0));
    if (((u32) scrollR) <= 0xA6U)
    {
      *scrollPtr = scrollR + 2;
    }
  }
  tail:
  if (8 & pressed)
  {
    func_080B35DC(arg0);
  }

}
