/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

i32 func_080B90E0(void *, u16, u16, i32, i32, i32, i32, i32);
void func_080B9168(void *);
void func_080B9230(void *, i32);
void func_080B925C(void *, i32);
void SoundManager_PlaySongById(void *, i32);
volatile short func_0805E5A4(void *, u16);

/* Resolves an encounter between two actors: if both lie in each other's
 * facing cone their roles are swapped, otherwise the sight timer is reset. */
void func_080B8EDC(u8 *p, u8 firstIndex, u8 secondIndex)
{
  u8 *actorA;
  u8 *actorB;
  u8 *statePtr;
  u16 *bx;
  u16 *by;
  u8 *modeBase;
  u16 *ax;
  u16 *ay;
  u8 *radiusPtr;
  u16 *facingPtr;
  u32 offsetA;
  u32 offsetB;
  u32 zero = 0;
  offsetA = firstIndex * 64;
  actorA = p + offsetA;
  actorA[0x88]++;
  actorA[0x89]++;
  if (actorA[0x89] < p[0xB5C])
  {
    offsetB = secondIndex * 64;
    statePtr = p + 0x6C;
    statePtr += offsetB;
    if ((*((u32 *) statePtr)) != 5)
    {
      goto fail;
    }
    actorB = p + offsetB;
    if ((func_080B90E0(p, *(bx = (u16 *) (actorB + 0x8A)), *(by = (u16 *) (actorB + 0x8C)), *((i32 *) ((modeBase = p + 0x74) + offsetB)), *(ax = (u16 *) (actorA + 0x8A)), *(ay = (u16 *) (actorA + 0x8C)), *(radiusPtr = p + 0xB5D), *(facingPtr = (u16 *) (p + 0xB72))) << 24) == 0)
    {
      goto fail;
    }
    if (!((u8) func_080B90E0(p, *ax, *ay, *((i32 *) (modeBase + offsetA)), *bx, *by, *radiusPtr, *facingPtr)))
    {
      goto fail;
    }
    actorA[0x99] = 0;
    actorA[0x9A] = 1;
    actorB[0x99] = 0;
    actorB[0x9A] = 1;
    actorB[0x9C] = 0;
    actorA[0x90] = 0;
    actorB[0x90] = 0;
    func_080B9168(p);
    return;
  }
  else
  {
    u8 *modeBase;
    if (!((u8) func_080B90E0(p, *((u16 *) (actorA + 0x8A)), *((u16 *) (actorA + 0x8C)), *((i32 *) ((modeBase = p + 0x74) + offsetA)), *((u16 *) ((actorB = p + (secondIndex * 64)) + 0x8A)), *((u16 *) (actorB + 0x8C)), p[0xB5D], *((u16 *) (p + 0xB72)))))
    {
      goto fail;
    }
    func_080B9230(p, firstIndex);
    func_0805E5A4(*((void **) ((p + (secondIndex * 4)) + 0x91C)), 2);
    actorB[0xAB] = 1;
    actorA[0x9B] = 1;
    actorA[0x99] = zero;
    actorA[0x9A] = 1;
    actorB[0x99] = zero;
    actorB[0x9A] = 1;
    actorB[0x9C] = zero;
    actorB[0x90] = zero;
    return;
  }
  fail:
  actorA = p + (firstIndex * 64);

  if (actorA[0x89] > 1)
  {
    actorA[0x89] = 0;
  }
  if (actorA[0x88] > 59)
  {
    actorA[0x88] = 0;
    func_080B925C(p, firstIndex);
    actorA[0x9B] = 0;
    actorA[0x99] = 0;
    actorA[0x9A] = 1;
    do
    {
      SoundManager_PlaySongById(p + 0x710, 0xB5);
    }
    while (0);
  }
}
